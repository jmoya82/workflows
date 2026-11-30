<p align="right">
<a href="https://github.com/oreolag/cli/tree/main">CLI</a>
</p>

<h1 align="center">
  Workflows
</h1>

<!-- docs:workflows_readme_intro:start -->
```workflows``` is the community workflow repository for [Oreol CLI](https://github.com/oreolag/cli/tree/main)-based clusters. Each workflow provides reproducible, ready-to-use environments and execution pipelines for popular HPC, ML, and AI frameworks, enabling researchers and engineers to easily deploy and run accelerated applications on heterogeneous on-premises hardware.

Using ```odev``` GitHub integration, users can easily share workflows with the community and contribute to an open ecosystem of reusable software for modern accelerated computing platforms.
<!-- docs:workflows_readme_intro:end -->

<!-- docs:workflows_readme_first_workflow:start -->
## Creating Your First Workflow

Create a workflow to bring together the steps your application needs, such as creating a project, building code, programming devices, and running or validating results.

```bash
odev create workflow --name my_first_workflow
```

On first use, `odev` asks permission to fork `oreolag/workflows` into your GitHub account, or reuses your existing fork. If you haven’t authenticated with GitHub CLI, run `gh auth login` first.

Create a project using your new workflow:

```bash
odev create my_first_workflow --name my_first_project
```

Then run it with:

```bash
odev run my_first_workflow --name my_first_project
```

The generated workflow provides a starting template that you can customize with your application’s commands.
<!-- docs:workflows_readme_first_workflow:end -->