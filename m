Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796243523;
	b=Ms5LRyy914t6/r3LDlusGyHp9iVg7Zq+PLy2L8Fkr/bz1/WpIaCaqPTw3Fsjef2vIzlr
	 7CBMSCpVps3LdPa47gjw3jH9lUwGNMoNS9dzWZdHtn9dxr3v1/N86wrSaZTMcOUrj4zri
	 ZJ/uUsl/TI8pzX+GjQ4wGb/s+3ckU4grr2Q/2Tj/mi2OepJnOs89Oyyp8V2cSRqxfjQr4
	 aVt7ORJRuMejZNbOAv4tvgqyGXeWunf/3Xr6zpGJRf6a/mjmGkPm63qQwrDB66TKKyJIG
	 Ei23B7Zxx31fnLXF7zf1b3em8Vy9b2Y7Ncr4lNP0TUpiA6Gr2wM3hSIl8rdRKLICGDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243523;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4rrN2SETQ+Nd29hX9CoJHundHpw7Ftsab7lhnWSxArM=;
	b=kOuXRmu++g/8kGXejwYUAQWbGlLb0h9re/hDjiK7A5Xng9WxCFd589/o00RSIHWcYQ/S
	 9j9cJbshr6jsZAtGXve8D2h/dEM/FtEcMpTqnBTclJ1DfQ1qRx3WHlMvjTALnb7OcwdEK
	 TNUq54+ub5QBANXAz3R8jOq1zCskBJcnkUl6DiU2qSenq7ME9evv2zMpCwtEWP7g238Zc
	 GiTJEC33Dgh3irpAKTMOxbuiVcBIOFcAaIXoy/CbQw7nuTaWvFogn97SrCah4rh1Asssf
	 9MFwGrrXjIzI3ZeFDrGiLKZVv1OOKprjRsGm3DVUPCAHu4nAFFGChle+/+bntFgEOKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IDzWnH3S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013041.outbound.protection.outlook.com [52.101.72.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156F6606A322;
	Wed,  2 Dec 2026 20:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IDzWnH3S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VqA9ByyMU0Oeui7FWVzKxIeeIWA+wMXuTB4GLxM1dkvhSO8sAJneEKn7s48UyvgWS1HMRw+Dt0kQSdVfjq6Mg6UQYmv7H7C6VrgIGVDqPcDMZwE23tQd9IZmg2YSYb5utA4bwSZ8++xlMHnsTC9l2cQb+6N2FK5tVJ60icCfTWIT5XPduxFb1B8a7JhXAAamreTuEGZUE5qjkAHZI/3s50m7If0DhlLUdufwulboEo5GYjloxgb+AqLHMENA7egbXqJRxJ5TzVL/iwHnawWpNBNVm3iXP31R1CmDjMWxRYL7NCQsr4u5Ljqv+YHyGVVKbQpz4IdyV4N3zwAFqo21+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4rrN2SETQ+Nd29hX9CoJHundHpw7Ftsab7lhnWSxArM=;
 b=YR4k458s0T+QTfjIKvL9bvvuUGNlaxoAsOKj+jXhbdEo/LxwH4st9IXspRvkKs5CvwEO7eZ9DyAIbJJIG4h2N2jdO7XSBEcylKOCQ/ZjavOjUyKxYSu1LM40ReO8Y3zcAsIIxeJni982Od5RklLJynoB1C/AOR4lMdePk+W43irMiPt1JkzQZzjLmIleZRTqo4hWfhMzt5Hjeh01oTSUoEduOITeLoCDGLSUNba9g4EGIC2DyfxIGP6mRwSWqjd+uv9FVP1ym1D+3OVr6+k/wC95mB7HOh6Uows+Y8g7PNTGNJirNClbd82OXrCLNRo18OHGhEToTEHs3ARNwYidsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4rrN2SETQ+Nd29hX9CoJHundHpw7Ftsab7lhnWSxArM=;
 b=IDzWnH3SMO2n1pNVMr+Wj3AcoCewJyaXmfqNbjz7RQ33CBklUVaNuXUN9BX/qBrSGxUtBIGEJTy9lyUyZkcvxCzpWxPUJOLSabcUeukhaCWX1RT8JX7EK2PtQixGyMgZ3zYokerZwL1b84OzJyk4y7mIoDOxuyI0rkwrWvuJjDh0XWapfdGrCaRdUJg7he36U5WNnaiCrK07P+pQwqBktjTDQd23jvIcIaOTK4mORWiOZwaa7I4j36nI1aNREKdINpgYxsEa6mPWUPIrn9jrUhOltsptUzH8XatQfIKb6IDnmnr1e9lC+tBaw2JmdZS2G6A2pRlXeUJMhkiksKYdoA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11615.eurprd04.prod.outlook.com (2603:10a6:800:2fa::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:32:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:32:00 +0000
Date: Wed, 2 Dec 2026 14:31:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dmaengine: mediatek: mtk-cqdma: fix active
 descriptor lookup in tx_status
Message-ID: <axCANYk_1MctvnZw@SMW015318>
References: <20261202064537.1605363-1-zihengw03@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202064537.1605363-1-zihengw03@163.com>
X-ClientProxiedBy: PH7P220CA0167.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:33b::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11615:EE_
X-MS-Office365-Filtering-Correlation-Id: 07c1c390-6690-44ea-1a66-08df50b35113
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|7416014|376014|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	miB6bgV94iZbLJqPsUKgXPQnt8pJ42AEMzy1ANzEiyMk6PRFoDArgv5Xr5n/Dk0bSc1ZX97iGXbXlzUNBalTo2FptUoWtzjPXAoXvUk4pj69oNoD39vdRDX2An+tBF85wqnq92LHyV2uR3EuwW0AKsWbkg9GiJA4XJMmTnU2i9/MutGdxs1njXTtdF0FoxhgX3KKPCzzLRfz8SPwgZxQDtUlBFInaUqMgMNTw3MppJdYPiM4THN8huI08/H9vUSPZhKWvLmxsuH3R3lJLJvCeltEFilrv4W13B9zeHhAg8OQUMXDFawnG12mt5HYAEcQyNJBb6JaCWdbs95FnrsNGYadXrShCO0ZUCgwLgDz2mvsIZRvoX8Hu5Y3Mm2B7ireKx1TBQwBSf/LBoXvTFWspYru3jgE+OQYcNlFRCEmbun4GxMKRKM92MclE2zRzZTob5TE130FrEf3vN1qiqvc2pK3duUXguG6fhDdcTICngLmx5of55+mvsthT8UfOoQlWyhOMFM9vhF6T1Mpy8LFQLiqenDuywd3kIISr2dSqQ1KM2MCr/gCcNQBFusie7K+0q1x30HogEOkHL8zOtpgHmUfbqBWDSOO2Rjvs+A/VXxxigbssnNbl0yHm/2yfU08
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(7416014)(376014)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yjv2G7nXbrlIEWfUGcQi+MxnIml24v3gNiyPWSk+zN/DKtWbB19Ia+irXwCB?=
 =?us-ascii?Q?4Y1kTfOjSyx0Up3yXBfSBoqUtsvw/W1RvhQXfCWavlyqDWrNv69/a6KdLL5k?=
 =?us-ascii?Q?r4yvHZKQbJdHslVHAJNnHfy0FKk+s4I6SQlHxPctWedo4q/fAsva+ACuFmY6?=
 =?us-ascii?Q?9AJaNr+6zk808NfPJg6IKTiileO4LKW0GZ1eYDIGh+fKphCWe527ArFO6YCO?=
 =?us-ascii?Q?Kyu7e0YuSUKOSK6LL+zxdBr0rR5q0heYcEW1z41W1s5qQrAXC5Lknc6oP1Ld?=
 =?us-ascii?Q?mwppnFnnysWsVpJeYmGE3mKMAv+RN68fT7iFd+VDDFuHXVRQwezhxsao/Wy3?=
 =?us-ascii?Q?HctR1I/7ufx/SIIMb4RnIrqgjWrKETwNcUOTbeNMkdzFobTKRQjNJsgMhts7?=
 =?us-ascii?Q?pHL+4QrNkz/bRatKdTxz+02zw1aUaeKSj7N7FgeQTvLjVmbO1huEgQiIZ1Jf?=
 =?us-ascii?Q?1z5DPt1V/aLcVSn6Oj3TG8I2eG451sT1hqRyUOwOQpUTYwcMqplwJ6ndaanL?=
 =?us-ascii?Q?17NA16s2SE3XiJS/Kg4j9BvukBu8ZEDqTc5kJtD0UmUg0x+fRBGC9Y+6LITv?=
 =?us-ascii?Q?CMiF72yAzyjecnGDAjxaqxyN2SAwWOVQtn3HH/wrQI2HkrzyCoCE6wqUxERo?=
 =?us-ascii?Q?8N/p5D0oiLRTCAL7yeC7Z0x5W61AIggZwD8rsbX99hsI/JxBeIz2hNkhSO96?=
 =?us-ascii?Q?4jdeQrZzlFvOcqJXSzuU3ozzm50/Pp1RfEDeIcQ1qIMOvPsy8Lxyo6iJjHyx?=
 =?us-ascii?Q?SZCM7GONMnxXPWI3lFt31osEaky3cMdON/LphKSHGfAb/UPglLkEYVTLJnP1?=
 =?us-ascii?Q?xiaVtcZBdN3x1p83QxDFiLCrblo107o/TKES4OhTcpVT/HHX8Zm2+NGMGkYL?=
 =?us-ascii?Q?w8tlN2RQHdPuS2e/x78HplIbHGHqPNQP7ySJ83jcJsxvZdSGLroolckRrfsj?=
 =?us-ascii?Q?D4TCCLEM9HdsqkjgbET/2eqs/rHfRAP3T0OPCQsw47ZeEOlnkKt74kiL1Ef8?=
 =?us-ascii?Q?/XSzxcNpMtS/B8KUMDo3ZAfgdC+uPtiXxjVQpZ2UzN7hi9LUOJ4e8oi1h8ws?=
 =?us-ascii?Q?UfUgFzHdstNEw2dM7ULIxnJrkvx/0W2EvP23hFBxAO8mGBpdJebxFymT3y9t?=
 =?us-ascii?Q?G5TK+hhCuYQtx2NJj6wnVc4Kw47cLmDbu8BOLrjfydo65jqEsiPc33ZzWMpu?=
 =?us-ascii?Q?TVwibmu7lwX1o10Vq9gUqA7EQAfSJQ7dWH6afAKibHeuvaPDx2qgupZN/F6F?=
 =?us-ascii?Q?FvWzxy0rMxPM9KvdgtsH/RLoF3kZQSX6FUHSpS9lw9x2s3NQ/eNjarLnHnwP?=
 =?us-ascii?Q?le9hRg7dpUKljpSdZVi8CyQN3c0Tc1sMH1KI2IHavfDZOEomcGd3vt54tNzw?=
 =?us-ascii?Q?cyl77IB8qYNZtNMYDeuuZE+3i3IFXfmtLne5ZcoVSZJPeRdAGQYMJYNSTzat?=
 =?us-ascii?Q?WVZwa6UfH+r2fKZE+brtioAhhMm0hv4yRqdCkqSF59DkkRPlxHfsSNeotAfX?=
 =?us-ascii?Q?G/AjvUvw9icP9x2kXubaLq8ZCltPBb5nF6BSvJIsve390tLES/6jewmSjlMQ?=
 =?us-ascii?Q?RI6mouRfxVjoSX1VdS80rzXbzXVSW///jgo1jz/dQZllToTBasAhZCNLFMil?=
 =?us-ascii?Q?TaQPgy9jxxkswvE3OI2kehzwdVdnWnFiPGqlHxwte8beiYMR/HyZfZZo17UQ?=
 =?us-ascii?Q?Y/fheSN5HEi4QzrMnTKQ/mznof1LF6/J44CMkGSYaQwNbvbaFiZjcVaWkYB/?=
 =?us-ascii?Q?pCzvpRQT1LTc7qG54aluLKEViK9+38syzZA3jI2LUnkk+1tpA5L8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07c1c390-6690-44ea-1a66-08df50b35113
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:32:00.1443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LMIlxMi4ujvFi5utr436VzEp7JDeMJtF6grcIJ7OzotrnZzrfdKrABdGeCs5KSvoZwDHiLJFRtgTdsIaznZpS79Ee3LA1PUsXgzR0uEbn9r35aIuZFjZq4XrNcIalEJv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11615

On Wed, Dec 02, 2026 at 02:45:36PM +0800, Ziheng Wei wrote:
> mtk_cqdma_issue_vchan_pending() links active descriptors onto pc->queue
> via struct mtk_cqdma_vdesc::node, whereas mtk_cqdma_find_active_desc()
> walks pc->queue using struct virt_dma_desc::node.
>
> Because the recovered pointer is shifted inside struct mtk_cqdma_vdesc,
> vd->tx.cookie reads an unrelated field instead of the descriptor cookie.
> In typical runs this fails to match cookie so mtk_cqdma_find_active_desc()
> returns NULL and mtk_cqdma_tx_status() silently reports zero residue,
> which hid the bug; if the misread field happens to match cookie,
> to_cqdma_vdesc(vd)->residue reads past the end of the allocation.
>
> In addition, multiple virtual channels share pc->queue and maintain
> independent per-channel cookies, so scanning pc->queue without checking
> cvd->ch == c can match another virtual channel's active descriptor.
>
> Walk pc->queue as struct mtk_cqdma_vdesc and check cvd->ch == c.
>
> Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
> (slab-out-of-bounds before the fix; 0 KASAN findings after).
>
> Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v2 -> v3:
> - Split the lookup fix and locking fix into two patches (Frank Li).
> - Explain why the wrong list entry type went unnoticed previously
>   (Frank Li).
>
> v2: https://lore.kernel.org/r/20261130134245.1412154-1-zihengw03@163.com
> v1: https://lore.kernel.org/r/20261130103317.1383850-1-zihengw03@163.com
>
>  drivers/dma/mediatek/mtk-cqdma.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
> index a7000608d..758452c5d 100644
> --- a/drivers/dma/mediatek/mtk-cqdma.c
> +++ b/drivers/dma/mediatek/mtk-cqdma.c
> @@ -419,12 +419,12 @@ static struct virt_dma_desc *mtk_cqdma_find_active_desc(struct dma_chan *c,
>  							dma_cookie_t cookie)
>  {
>  	struct mtk_cqdma_vchan *cvc = to_cqdma_vchan(c);
> +	struct mtk_cqdma_vdesc *cvd;
>  	struct virt_dma_desc *vd;
>
> -	list_for_each_entry(vd, &cvc->pc->queue, node)
> -		if (vd->tx.cookie == cookie) {
> -			return vd;
> -		}
> +	list_for_each_entry(cvd, &cvc->pc->queue, node)
> +		if (cvd->ch == c && cvd->vd.tx.cookie == cookie)
> +			return &cvd->vd;
>
>  	list_for_each_entry(vd, &cvc->vc.desc_issued, node)
>  		if (vd->tx.cookie == cookie)
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.43.0
>
