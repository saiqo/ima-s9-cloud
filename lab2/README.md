# Lab2


### Consignes :

- Re-use the code from Lab 1
- Variabilize your code to make the following parameters configurable:
    - Image to use
    - Container memory
    - Priviledged or not
    - Number of containers to spawn (container names to generate)
    - Port to use as starting point (i.e: if defined as 3000, the first container should be reachable on 3000, the next one on 3001, then 3002…)
- Turn your terraform code into a terraform module that you will commit on a github repository
- Pair with a classmate, create a new repository and try to use the module created by them by referencing it from GitHub

Bonus :
- Pour chaque nginx container créé, afficher le hostname de votre container docker sur la page d'acceuil du server nginx
- Mettez de la validation sur vos tf vars

### Comment utiliser le repo en tant que module : 
```
module "containers" {
  source               = "github.com/saiqo/ima-s9-cloud//lab2"
  container_image      = "nginx:latest"
  container_memory     = 256
  container_privileged = false
  container_number     = 3
  container_start_port = 3000
  container_name       = "test-web"
  container_internal_port = "80"
}
```