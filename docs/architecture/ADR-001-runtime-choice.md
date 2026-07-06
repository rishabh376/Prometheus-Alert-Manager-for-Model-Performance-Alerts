# ADR-001: Runtime choice

## Architecture Decision Record: Kubernetes over Serverless for Prometheus Alert Manager

### Context
We need to deploy a Prometheus Alert Manager that sends real-time alerts to data scientists when model accuracy drops below the threshold of 95%. The team is comfortable with Kubernetes and has experience running it in production.

### Decision
We chose to use Kubernetes with Horizontal Pod Autoscaler (HPA) over serverless options like Fly.io / Render or AWS Lambda.

### Consequences

#### Good
- **Control Over Resources**: Kubernetes allows us to have fine-grained control over resource allocation, which is crucial for maintaining performance and cost-effectiveness.
- **Scalability**: HPA can automatically scale the number of pods based on load, ensuring that alerts are processed in real-time even during peak loads.

#### Bad
- **Complexity**: Managing Kubernetes infrastructure adds operational overhead compared to serverless solutions.
- **Initial Setup**: Requires more time and effort for initial setup and configuration, which might delay deployment.

### Alternatives Rejected

1. **Fly.io / Render Serverless**:
   - **Why Rejected**: While serverless offers ease of use and automatic scaling, it lacks the control over infrastructure that Kubernetes provides. Also, our team's familiarity with Kubernetes makes this a more suitable choice for us.
   
2. **AWS Lambda**:
   - **Why Rejected**: Similar to Fly.io / Render, AWS Lambda is a good option but doesn’t offer the same level of resource management and monitoring capabilities as Kubernetes. Additionally, integrating with existing Prometheus ecosystem on Kubernetes would be smoother.

In summary, while serverless options are attractive for their simplicity, the need for precise control over resources and the team's existing expertise in Kubernetes make it the preferred choice for this project.
