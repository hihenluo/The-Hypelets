// wagmi.ts

import { createAppKit } from "@reown/appkit/react";
import { WagmiAdapter } from "@reown/appkit-adapter-wagmi";
import { defineChain } from "@reown/appkit/networks";
import { farcasterMiniApp as miniAppConnector } from '@farcaster/miniapp-wagmi-connector'


const hype = defineChain({
  id: 999,
  caipNetworkId: "eip155:999",
  chainNamespace: "eip155",
  name: "HyperEVM",
  nativeCurrency: {
    decimals: 18,
    name: "HYPE",
    symbol: "HYPE",
  },
  rpcUrls: {
    default: { http: ["https://rpc.hyperliquid.xyz/evm"] },
  },
  blockExplorers: {
    default: { name: "HyperEVMscan", url: "https://hyperevmscan.io/" },
  },
});

const projectId = "cd169b99d42633d1d81f5aee613d0eed";

export const wagmiAdapter = new WagmiAdapter({
  projectId,
  networks: [hype],
  ssr: true,
  connectors: [miniAppConnector()],
});

createAppKit({
  adapters: [wagmiAdapter],
  networks: [hype],
  projectId,
  metadata: {
    name: "The hypelets",
    description: "The hypelets ",
    url: "https://hypelets.pages.dev/",
    icons: ["https://hypelets.pages.dev/icon.png"],
  },
  features: {
  },
  themeMode: "light",
});

export const config = wagmiAdapter.wagmiConfig;
