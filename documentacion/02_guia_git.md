# Guía de Git y GitHub – SISGETIBAR (GA7-220501096-AA1-EV05)

## 1. Instalar y configurar
```
git --version
git config --global user.name  "Tu Nombre Completo"   # con comillas
git config --global user.email "tu_correo@ejemplo.com"
git config --global init.defaultBranch main
git config --list
```

## 2. Git local
```
git init                          # crea el repositorio local
git status                        # estado de los archivos
git add .                         # prepara todos los cambios
git commit -m "mensaje"           # confirma
git log --oneline                 # historial
```
Ramas y fusión:
```
git branch
git checkout -b feature/crud-producto
git add .
git commit -m "feat: ..."
git checkout main
git merge feature/crud-producto
git branch -d feature/crud-producto
git diff
```

## 3. Git remoto
```
git clone https://github.com/Nama80/Programa-Git.git
git remote -v
git push origin main              # subir
git pull origin main              # traer cambios
```
**Autenticación:** GitHub no acepta la contraseña de la cuenta. Crea un *Personal Access Token*
(GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic), permiso `repo`)
y úsalo como contraseña cuando `git push` la pida.

## 4. Equivalentes en NetBeans
- Team → Git → Initialize Repository / Clone
- Clic derecho en el proyecto → Git → Add / Commit
- Team → Git → Branch/Tag → Create Branch / Switch / Merge
- Team → Git → Remote → Push / Fetch / Pull
