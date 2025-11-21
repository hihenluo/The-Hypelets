# ✨ The Hypelets --- NFT Fusion Mini-App

Welcome to **The Hypelets**, a next-gen NFT fusion project where your
**Farcaster PFP** transforms into a fully-stylized **AI-generated
Hypelets character** --- and you can mint it as an NFT on **HyperEVM**.

⚡ Powered by AI • 🚀 Built for Farcaster • 🎨 Mintable NFT Characters

------------------------------------------------------------------------

## 🧩 About the Project

**The Hypelets** is an interactive NFT mini-app that: - Fetches your
**Farcaster profile** (FID, username & PFP) - Generates a unique
**AI-styled fusion character** - Signs metadata with a server-side API -
Lets you **mint the result as an NFT** - Shares your creation back to
Farcaster via Neynar + Mini App SDK

This project blends **Web3**, **AI image generation**, and **social
identity** into a futuristic NFT experience.

------------------------------------------------------------------------

## 🛠️ Tech Stack

  Tech                            Description
  ------------------------------- ----------------------------------
  ⚡ **Vite**                     Frontend tooling
  ⚛️ **React + TypeScript**       Modern UI development
  🎨 **TailwindCSS**              Utility-first CSS styling
  🟪 **WAGMI v2**                 Smart contract + wallet handling
  🔮 **Neynar API**               Farcaster identity & PFP
  🧬 **Replicate API**            AI generation
  🌐 **Farcaster Mini App SDK**   Social integration
  🔥 **HyperEVM**                 Blockchain for NFT mint
  ☁️ **Cloudflare Pages**         Deployment platform

Logo file: `/public/icon.png`

Repo: https://github.com/hihenluo/The-Hypelets.git

------------------------------------------------------------------------

## 📦 Clone the Repo

``` sh
git clone https://github.com/hihenluo/The-Hypelets.git
cd The-Hypelets
```

------------------------------------------------------------------------

## ⚙️ Installation

``` sh
npm install
```

------------------------------------------------------------------------

## 🔧 Environment Variables

Create a `.env` file:

    VITE_CONTRACT_ADDRESS=0x....
    VITE_NEYNAR_API_KEY=...
    VITE_REPLICATE_API_KEY=...

------------------------------------------------------------------------

## ▶️ Run the Development Server

``` sh
npm run dev
```

------------------------------------------------------------------------

## 🧪 Contract Flow

-   `useWriteContract` → mint
-   `useReadContract` → check mint status
-   `useBalance` → balance validation modal

------------------------------------------------------------------------

## 🔥 Fusion Flow

1.  Connect wallet\
2.  Fetch Farcaster profile\
3.  AI generates Hypelet\
4.  Mint NFT\
5.  Share on Farcaster

------------------------------------------------------------------------

## 📜 License

MIT License
