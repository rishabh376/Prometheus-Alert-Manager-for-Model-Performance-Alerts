# Design Discussion - project-title-prometheus-alert-manager-for

Priya: I think we should integrate Prometheus Alert Manager directly into our existing monitoring stack for real-time alerts. It'll keep things simple and leverage what we already have.

Marcus: Yeah, but that might miss some model-specific nuances. We could build a custom alerting layer to handle those cases better.

Priya: Fair point, but building something custom adds complexity. Let's start with Prometheus and see how it handles our needs. If it falls short, we can iterate then.

Marcus: Sounds good. Just add a TODO for evaluating custom solutions if Prometheus doesn't meet all requirements down the line.
