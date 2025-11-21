I created an ADO pipeline that used a runtime parameter to select which Ansible playbook to run based on the action needing to be taken against our servers hosting our Ruby applications. Ansible playbooks I created are below





###### **Check status of and restart services playbook**





###### **Patch production application playbook**

1. create a timestamp of the current deployed code that will be used in the case of a rollback
2. create a git tag that includes the timestamp created and saves the tag name to a file
3. pull changes from patch branch (latest patch branch is checked out by default)
4. precompile code
5. stop any needed services
6. bundle install to patch application using new code/dependencies
7. restart stopped services





###### **Patch rollback playbook**

1. Searches for the file that contains the name of the git tag that has application code prior to patch
2. fails if file is not found
3. precompiles assets
4. bundle install to deploy the application using the previous version



###### **Release rollback playbook**

1. get the available releases from the releases dir
2. set the previous release path
3. debug the path to ensure rollback release is available
4. delete the current symlinked directory for the latest release
5. recreate the symlink to point to the previous release path that was set
6. clean up the releases directory (remove un needed release)





###### **MySQL query playbook**

1. query provided as runtime parameter to pipeline gets passed to playbook
2. playbook uses community.mysql.mysql\_query Ansible module to run query



