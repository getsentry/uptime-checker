local gocdtasks = import 'github.com/getsentry/gocd-jsonnet/libs/gocd-tasks.libsonnet';

local region_pops = {
  de: [
    'de',  // main cluster
    'de-west-de',  // uptime-de
    'de-west-nl',  // uptime-nl
  ],
  us: [
    'us-west-or',  // uptime-or
    'us-east-sc',  // uptime-sc
    'us-east-va',  // uptime-va
  ],
  s4s2: [],
};

local checks_stage = {
  checks: {
    fetch_materials: true,
    jobs: {
      checks: {
        timeout: 1200,
        elastic_profile_id: 'uptime-checker',
        environment_variables: {
          GITHUB_APP_ID: '{{SECRET:[devinfra-github][app_id]}}',
          GITHUB_APP_PRIVATE_KEY: '{{SECRET:[devinfra-github][private_key]}}',
        },
        tasks: [
          gocdtasks.script(importstr '../bash/check-github-runs.sh'),
        ],
      },
    },
  },
};

// Helper stages for canary deployment
local deploy_canary_stage(pops) = {
  'deploy-canary': {
    fetch_materials: true,
    jobs: {
      ['deploy-canary-' + r]: {
        timeout: 600,
        elastic_profile_id: 'uptime-checker',
        environment_variables: {
          // k8s-deploy dispatches deployment workflows using GitHub App credentials.
          GITHUB_APP_ID: '{{SECRET:[devinfra-github][app_id]}}',
          GITHUB_APP_PRIVATE_KEY: '{{SECRET:[devinfra-github][private_key]}}',
          SENTRY_REGION: r,
          LABEL_SELECTOR: 'service=uptime-checker,env=canary',
          ARGOCD_ONLY: 'true',
          ARGOCD_SERVICE: 'uptime-checker',
        },
        tasks: [
          gocdtasks.script(importstr '../bash/deploy.sh'),
          gocdtasks.script(importstr '../bash/scale-up-canary.sh'),
        ],
      }
      for r in pops
    },
  },
};

local deploy_primary_stage(pops) = {
  'deploy-primary': {
    fetch_materials: true,
    jobs: {
      ['deploy-primary-' + r]: {
        timeout: 600,
        elastic_profile_id: 'uptime-checker',
        environment_variables: {
          // k8s-deploy dispatches deployment workflows using GitHub App credentials.
          GITHUB_APP_ID: '{{SECRET:[devinfra-github][app_id]}}',
          GITHUB_APP_PRIVATE_KEY: '{{SECRET:[devinfra-github][private_key]}}',
          SENTRY_REGION: r,
          LABEL_SELECTOR: 'service=uptime-checker,env=primary',
          ARGOCD_ONLY: 'true',
          ARGOCD_SERVICE: 'uptime-checker',
        },
        tasks: [
          gocdtasks.script(importstr '../bash/deploy.sh'),
        ],
      }
      for r in pops
    },
  },
};

local scale_down_canary_stage(pops) = {
  'scale-down-canary': {
    fetch_materials: true,
    jobs: {
      ['scale-down-' + r]: {
        elastic_profile_id: 'uptime-checker',
        environment_variables: {
          SENTRY_REGION: r,
        },
        tasks: [
          gocdtasks.script(importstr '../bash/scale-down-canary.sh'),
        ],
      }
      for r in pops
    },
  },
};

local canary_deployment_stages(region) =
  local pops = region_pops[region];
  [
    deploy_canary_stage(pops),
    deploy_primary_stage(pops),
    scale_down_canary_stage(pops),
  ];


function(region) {
  environment_variables: {
    // SENTRY_REGION is used by the dev-infra scripts to connect to GKE
    SENTRY_REGION: region,
  },
  materials: {
    uptime_checker_repo: {
      git: 'git@github.com:getsentry/uptime-checker.git',
      shallow_clone: true,
      branch: 'main',
      destination: 'uptime-checker',
    },
  },
  lock_behavior: 'unlockWhenFinished',
  stages:
    [checks_stage] +
    canary_deployment_stages(region),
}
