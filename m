Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759667;
	b=gcy9D1EKQLqg4Mynho97ecbHN58y8HE5tnplsKjANwWlqqm0mc+Bona1zJSeYR4EzCrN
	 Jw4e5oXwkrngDkcM3GwaVymdnc5ZSK1P+vbaOns8RkKNW3SIPwlp627Q/qdlKDEzE486C
	 ZbdBujBTJhbCBJw69DxdE/sXazeBCteT1VnG5UXgtwhFeOabjebpiH2YX0FasqOqVeCgC
	 hFuCLb0HqJQ8byJludUII6ZigydIuiShFt1sFYCn6lqIWeWcpeR9+B9XxhZyjOOl5m66K
	 kW0qukjavq9ZkXCHo3UgzCmSXDNIEglheYvsOSZY6+fbKg7mcLH6bdMHOpboPEOI/CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759667;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZhjE0uZykN5AcGuapipeGnLLV011xdA/yCcjTyD4jnQ=;
	b=Jsl2n81AW2zOizLj9sA0lfSjXfDKoUWEFv8L/hI1xRrzCqomKUB/uAT7WhJSVLCcjIml
	 7GeKBrR9F4eW+3kS4ZDisfWltYkx3CGQolM+ZZ5QjqxvgmPJIsmuKoSdObXvQ4TDZXOaK
	 8qdQjSgxTWpalv0WVIxzFtW81eRi/jUR994Mw1JjTBUo2Lysz1X4hzbplxObJ0ztzL54x
	 5M+6sMKT36ZWisTAlqZk5qnB4YwJeWPSakRuUdK+urzo09BHOrJ2d4rQG+a3wYpkkTq4s
	 j6a0QS4Hs5A4mLo9o1QrnEO4fF1lxMVavxa5ZDQZr3D4Cog3INpOSrM0OQ27JY9MQiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ky3mmZuU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.69
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013069.outbound.protection.outlook.com [40.107.162.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDBD606A31D;
	Tue,  8 Dec 2026 19:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ky3mmZuU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTLZCXH5RC0phW4iwBllISBedmdemeZCGiXy4+SDOtN2yQj5k+Hd9H8mb6pxMHUE+vxhzci9x2IIQSCLoALPqogIdg1q1sbHr4wGtX9t7dAQQW5yeC3+pZSR9mDwrnZomXfFxMPJr9uTDW8/PY71rzrChayDUqqlyiZt0zNBe533RwXTmxgX+a4g1bHOGNKF5CXmEh2t8XUSF6OjU9/5V58cypvThU7QFfLLH22+I6ZfGQDAVITeUOnO9g3TFdm3zfSnu06Xq6u8XMLhCSz6RqyuAsBTKvk5zhgI0AJg7a4PsOk7DaSgW6JHSQb1B22OIU7wOjMNAWGjdfaqA19YOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZhjE0uZykN5AcGuapipeGnLLV011xdA/yCcjTyD4jnQ=;
 b=KcmguYDUMQqsbVoharWIpKNlhNTvCCuwH6eUIffg7jMOkTOuOg4ppojyelLLF4CoBaKfcM162DsIFdEoWak19Ffdhrv5gNSU0TTCDmgbpOwqXgwcIFdgZIWrKmUeXNFFGej45rP42Z6fT+CZ64pR1gI5Kre3gvJkNpWkWIxlXdIbHkOw61r/VGr6W5mxLr5bivE7nRlplqUI/3puBawwq+wSGqpxHmSnCibhBy+YJXIIZ4l+/xq2T2XwE9hfWe8TRWsyCNg2mC/Pi/FHOwCvcItfcY5ThYMa7t2y6PKtQIBWWHRWhDXBcGkq7hpmgv1vds1NAmwEoAehDOm9zPHIXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZhjE0uZykN5AcGuapipeGnLLV011xdA/yCcjTyD4jnQ=;
 b=ky3mmZuUx/R7HwgBkAYj3zzztltBNncUU5yBKVXCc6dCmv5XUcgFUTPyJkj2c3m3hLgOXH5yqy83vGT8eLH2T/veSfK8e2n3c1JKIaZUTf2KG1TbWVrmVSuzfMWyPQTeCX4MQpHSOG4W5TRNycE5VTde9iPKMrHe14IlE/KmTncqN8UhPczm/F6z6AQUhUtpgbqNevoqG/7IJZMf/DMv7W5ADNOygieYXcHF/GVUaI6b1Krme4SWpurq6c4alcUwVYYgcpVN6+aRurhXr+v0lj3vuZwb424AG85gCPkb4P254688ppDwb8Db49sqxBSHN/4vkdnqOAWEkQo+jXulnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB7585.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 19:54:23 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 19:54:23 +0000
Date: Tue, 8 Dec 2026 13:54:14 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 3/3] dmaengine: mediatek: hsdma: Fix channel
 unregistration on remove
Message-ID: <axhgZqq4X4_oYNF6@SMW015318>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
 <20261209.dma.179674684729.76181.9303558247913646915.3@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.3@gmail.com>
X-ClientProxiedBy: PH7P222CA0023.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::30) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB7585:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3b663058-28de-4c06-85e4-8562914c4fd9
request-id: 07968d41-9f5a-4815-7498-08df55650ea6
X-MS-Office365-Filtering-Correlation-Id: 07968d41-9f5a-4815-7498-08df55650ea6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|7416014|376014|1800799024|4143699003|11063799006|6133799003|261009223027099003|261021121427099003|261021130227099003|261021133027099003|261021135927099003|261021123027099003|22082099003|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026130827099003|261026140227099003|261026135527099003|261022113327099003|261022115727099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BBL9gZ+SACOM+C4LbDkl0oAh8SRpGr5sB8+MtF7grdrSBoGtMXRY50EdWK9/GrbHYeJq4UF3FnxpFDS7RqDie3xZMQbN4Weyl4x9YZFA9niNAHj9LKNh0lFD/yDJ+hMNuNEblsGZY9Tmp1zRxo0oCJOdEkROcZb/Yw6R7NvXH56BCVlsgPfTN2eyi9pfpJU/vPoqSrP7rl26ErheKRHrGywnpF+ZtCsHE67Mj3avocCyABNzOMYFWt4arRS83PVGThyE6+uUtHX0d2u+bXTizN1ub09KOPR8QuYdcUN3tZjU3JSedaBj9M4qLAvKtx65F/h3LthBiJVIC1pohkr9zmXuW/Mo4DetBCqqjKn6hkATlI8sA0iWh/0riMUlXiGsOaFiKWXMKb0MyqwqEftcHg2hgV5LLcV3LRhhy4tiu6kcEYrAed5f9l+sepGHXlu5iTZwjQ78OwLSEddPoSVKROg2UtfKhAFdgxPpvpwai0ndAdTzTU+RCe/TZ5Hg30p19ZKnGBvbq8gUrus2mM/1iAvN/J+vupJZnst1zRW6Q2tWfpwGR0524UG9Yvuv0ksn94MLjuyhwN5Fndpg0IDBe3NibysUYr1wSV0UXDI24G+1rpRk5rb2hJr2BgrWfr8X
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261021135927099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026130827099003)(261026140227099003)(261026135527099003)(261022113327099003)(261022115727099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ViPfoC7k9JPw1K11Hg50ffvnIj2pVuVfEbn7OyeadnFVK7kuOjLKUmyj2xaT?=
 =?us-ascii?Q?wTOBdUPjZxt0JFYPK1dk0/X746qNh1+NqsVxnKF7kw17SUk2kjKNjwRRc72f?=
 =?us-ascii?Q?p6qUSkvQ37RuGYKskK+RRQAmEjRd85DP0lWiF9UnALzx3YFFTmF0PsE7FZqx?=
 =?us-ascii?Q?Ed4F4Tp/lnhwVAk51hPcoZnaLv7ly+pCoy9OaWTS+3eaSXbcHriQ1jI/JaQs?=
 =?us-ascii?Q?QauTwcMWS12pXqbxPbwQVfF5wCcYqEHzWmuKowSnn84uIDOL+lrblM9mIz7r?=
 =?us-ascii?Q?ke/4rhYjXa6/CoUDAciY1wtPuBSd7r1wXuBz7ks5Eo5jezTG6p3ZFiN/mByh?=
 =?us-ascii?Q?tMYHbQJWsgYl7RsM5WwZ1lUxcGdDYsl7gbMuS6yR/a5vFBhSayxmgdTghNcr?=
 =?us-ascii?Q?Q5nPLeiHr77T3p4aksDQQy8mXxgWmlK+yMzksT6fh8/1wYpZzppDDx3caiUn?=
 =?us-ascii?Q?C7XivS37Yi3RAbU3oyUAYKWttDQvRY9O3wgwdGia8kW73m3jpYkCdL+0P1rE?=
 =?us-ascii?Q?/v6X0pVFA21X8exskFhadGVtjK9Wj8o6rXjis4Jfjz/a0dWdD7ZwviJrjVHg?=
 =?us-ascii?Q?k56gElEQ/JJ0iNDPSg6j99HU65kcEMQsnkYpCTDamYFFnikH0jgXcLnCemfx?=
 =?us-ascii?Q?0BlZkn1fB7UacCv42HtHv6+Wua2YIIdPjy9YaO41O6EEF8SRYS6at6GKsE2y?=
 =?us-ascii?Q?mW+W402kgzP93pDPwI7T6t0XiiCun4bOia0cWG4W2HeTiY6sWxiUi/1Jsc/s?=
 =?us-ascii?Q?mcZi+eUkZP3zHNZWYP1N544iVl/f+N0uJ+0J3g+A+xf03jazPMdUv7VsGJkR?=
 =?us-ascii?Q?QD5WgyWWneAXeBIKVgjSoFiYt+krIp5kKgtqhTHZj3l8McZXmYKKJyqXuW6x?=
 =?us-ascii?Q?1+W2B5ITczr2rs9E9M7Dpe9RlXUN5LJ02KJdyGOtcturq4NCYsckc+5PFpih?=
 =?us-ascii?Q?WgyKfcmPWoTovQ3ow3RLQhq7BqbVpMfZUlNQnhAVgwOFf8Ymy5jdKv352NBZ?=
 =?us-ascii?Q?un9BXQMdU9MZ/ehFiwxcMAiYCSIQpizDCvRur/fZhuh7DDN3h8zAjQhU4Ag3?=
 =?us-ascii?Q?nC91uJs/3PpCj8K9azCXuMUhhQLRMOnlMnjH5yLWyHfEGKgtSpzxUu/pC2e2?=
 =?us-ascii?Q?PokX18PyzKhKLTfQw5xJBlpMtf55r3cuNVAdmF1aWYOulMO6/v1dOPIshR4t?=
 =?us-ascii?Q?8hCob35InA2oOLMqv/JXPmrxRAUS6dJ3Uc/4VaXTe98ShkVUSTdtSsMCNI+g?=
 =?us-ascii?Q?OhaFt5Mnnx87uqAQbm8fBo1xlK7MHE1khhRDeT9ZjVLbpyo5F3kQeQLRJSxW?=
 =?us-ascii?Q?PTEH8gNIzLmd/7GLUi1Z5nDFtBnmWiveoE5wAXzkmQhlJTNiNnSFJlAjI6AN?=
 =?us-ascii?Q?V9EUuNd9e3CqzHszk5c/f6qVstDR9dR9HrTauADs6OTd6iOC+ro/TpWb0PZ4?=
 =?us-ascii?Q?x5xPop555GAcKSlGsWOJ1zdL/boUlMKih2I51NPwe58xvxQ/v9y1B67QVbeZ?=
 =?us-ascii?Q?JLQ3znvv5qmu8v7ScO2cfxW/R3fOJv7ydh5XpzCUGsq+8aQYB1QYX+P28eWD?=
 =?us-ascii?Q?CajEpUlBIc/ntIBHSt/zEFPo2yimO1ZmhsTQHhsxngnSwwq0ftDqrpTgTOEv?=
 =?us-ascii?Q?NgKuuke1KN4wy0aeHjfSd6VRxvBKBdjZUeGLNO8PBiFYSazC/npfu69+piXU?=
 =?us-ascii?Q?ak5mWojkLkLQNYtPB8RH0B5y3hxhUAjJ6SuSIirTTaZZ5LiklLxU9kxRRicJ?=
 =?us-ascii?Q?kso6zCbniH5c/HrzbYJ80uB11JYwZcNXveUo0fCeFdQCwoQaaD1S?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07968d41-9f5a-4815-7498-08df55650ea6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:54:23.7950
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NtoezhgNdRrZHHMD3IQiliElDlCF+BOgnXcilsmEQbisqDosE5+mchGZNdhnd983HaPc89S1Ha3N/++CliSZXzEhw2SQt3ajamS90ePrcWd5v9wPFn5g1XUhWYN5MiWb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7585

On Wed, Dec 09, 2026 at 01:40:47AM +0800, Yige Jiang wrote:
> mtk_hsdma_remove() deletes every virtual channel from hsdma->ddev.channels
> and then calls dma_async_device_unregister(), which finds the channels
> only by walking that list. The dma<N>chan<M> devices are therefore never
> unregistered and their chan_dev->chan pointers are never cleared. After
> root unbinds the driver or removes the module, devres frees the channel
> array while those devices stay in sysfs, so any local user who reads
> their in_use, memcpy_count or bytes_transferred attribute reads freed
> memory. The channel devices and their per-CPU counters also leak, and a
> later bind that gets the same dma_ida id fails with -EEXIST.
>
> Leave the channels on the list, so that dma_async_device_unregister()
> unregisters them before devres frees the array, and free the OF DMA
> controller before that, as the probe error path does, so that no DT
> lookup can reach a channel that is already unregistered.
>
> Static refcount analysis identified the problem. An LLM assisted with
> code review and patch drafting.
>
> Fixes: 548c4597e984 ("dmaengine: mediatek: Add MediaTek High-Speed DMA controller for MT7622 and MT7623 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_ARCH_MEDIATEK=y, CONFIG_DMA_ENGINE=y, CONFIG_DMA_OF=y, CONFIG_MTK_HSDMA=y (object only, no new warnings).
> Not runtime-tested.
> Trigger: on MT7622/MT7623, root unbinds mtk-hsdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
> Allen's DMA bottom-half conversion also touches this driver. It changes
> how bottom halves are stopped and leaves channel unregistration order
> unchanged.
> https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com
>
>  drivers/dma/mediatek/mtk-hsdma.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/dma/mediatek/mtk-hsdma.c b/drivers/dma/mediatek/mtk-hsdma.c
> index ad5883cf6165..a75b37db5cb8 100644
> --- a/drivers/dma/mediatek/mtk-hsdma.c
> +++ b/drivers/dma/mediatek/mtk-hsdma.c
> @@ -1030,8 +1030,6 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
>  	/* Kill VC task */
>  	for (i = 0; i < hsdma->dma_requests; i++) {
>  		vc = &hsdma->vc[i];
> -
> -		list_del(&vc->vc.chan.device_node);
>  		tasklet_kill(&vc->vc.task);
>  	}
>
> @@ -1044,8 +1042,8 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
>  	/* Disable hardware */
>  	mtk_hsdma_hw_deinit(hsdma);
>
> -	dma_async_device_unregister(&hsdma->ddev);
>  	of_dma_controller_free(pdev->dev.of_node);
> +	dma_async_device_unregister(&hsdma->ddev);

This two problem.  and use manage API to fix this one

Frank

>  }
>
>  static struct platform_driver mtk_hsdma_driver = {
