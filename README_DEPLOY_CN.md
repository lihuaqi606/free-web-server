# Render + Cloudflare Pages 部署说明（小白版）

## 1) 把代码传到 GitHub

在 PowerShell 里执行：

```powershell
cd C:\free-web-server
git init
git add .
git commit -m "init fullstack deploy files"
```

然后去 GitHub 新建一个空仓库（不要勾选 README），再执行：

```powershell
git remote add origin 你的仓库地址
git branch -M main
git push -u origin main
```

## 2) 部署后端到 Render

1. 打开 [https://render.com](https://render.com) 并用 GitHub 登录  
2. 点击 **New +** -> **Web Service**  
3. 选择你刚才的仓库  
4. Render 会自动读取 `render.yaml`，直接确认部署  
5. 等待完成，拿到后端地址（例如 `https://free-python-backend.onrender.com`）

## 3) 修改前端里的后端地址

编辑 `frontend/index.html`，把：

`https://your-backend-name.onrender.com`

改成你真实的 Render 地址，然后提交并 push：

```powershell
cd C:\free-web-server
git add frontend/index.html
git commit -m "set real backend url"
git push
```

## 4) 部署前端到 Cloudflare Pages

1. 打开 [https://dash.cloudflare.com](https://dash.cloudflare.com) 登录  
2. 进入 **Workers & Pages** -> **Create application** -> **Pages**  
3. 选择 **Connect to Git**，选你的 GitHub 仓库  
4. 构建设置：
   - Framework preset: `None`
   - Build command: 留空
   - Build output directory: `frontend`
5. 点击部署，得到前端公网地址

## 5) 验证是否成功

- 前端地址打开后看到“Cloudflare Pages 前端”
- 页面显示“后端正常”
- 后端接口直接访问：`你的Render地址/api/health`
