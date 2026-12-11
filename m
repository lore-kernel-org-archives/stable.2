Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999732;
	b=EEc8PSYnyXsmOaPp/8Kww/xLt2JWCgoyfhdniMaWgs/hPff31hyydC5HlkRC6bIPONFX
	 /uQ65mBnsC3J9Vq0T7ltWPfIh7eOL+jUwOfmCaWN8kfed0rtj1k+vKyO7nE6DKkj5FuSa
	 sd1wa/Jo1R414mfrfjS4sSM/aW2y3fL77W41dFqmdFQEYwQJHpGP3ASR3VBrEtkBwCQSj
	 zG9eJ2+aVd0M0Z6UDjvRHor0yol1UEd3ZxqooBd82j/8nZv21RALyyDimPh5Rc5ojZhWi
	 xTcxCwjq+EPepXzpPdMxcliL4YXrAgO4qunf/Y0ol69n3GGQnt/vHXEY9Zfr2IgHh2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999732;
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
	bh=UU81NYAea1C7y+z+Z7NurMhYE8TG1dYbvxHzqXXGnYM=;
	b=h6PYE1PfGaTGcBm1iaXYpTHMsnedbg8SG4dVfzkkJjsH8T9jCeGb7ek0EzjLJYlZf4Oj
	 AtvMupCbkMiYnJn+6pcnUAiZV8sCMBug83h4JtgsZpOgIsZw++DOYGW/y/ESnTw4msdWE
	 jyNzGg5ixGp/AneuB3U0h+mT6XEeSeUvfT1pgQAJb/ex3m/cEJv6RmXLHoZCbG8k9q2Ii
	 l1p/BnkrRbOcZ4DvPzoznmDU4Lm0MH/Y1QYi/3gzKnd7hFmOZAM8jJJl2uGZIu3pJHf65
	 KUpIGjBNe0rvdGUaQXYYvphr4+g2zkd8d6xH9ZRyRp/DJcJpBfWhpwa3SVq5KLsm+oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fcebq6hB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011030.outbound.protection.outlook.com [52.101.65.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4329F606A680;
	Fri, 11 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4329F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fcebq6hB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vpp2lzv9vAIhBwSIhCt7Y8mIdPlzSfr9MH/hf2RtMIarP2Ott4tvVFzz6lrBs9fjmkspvZ5VxuWaOwSKIwU32diT79LJCAYSua2SL15v5+6h1iMZjVzCXNMLS2lg8dilNGNVkPCbHpvXd09QF+eYIpJ4rdHM7775vewX3KBn7UOa8mNfM71BYWN3aUG2RsWAEo3r8WrbeUZGvXrJ7BgJ/SoNn1j0OFB6xVOI/VXgq/mKFw/a2HkgoxQoc7Pg7l1UQSrsMGkPM0VZZ2/9NoalFPzlKKKdPvEQkOl90d/mZwImruskw/HcWu2hbLETU8jQEDjix/bcr0lsjvngX0T1Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UU81NYAea1C7y+z+Z7NurMhYE8TG1dYbvxHzqXXGnYM=;
 b=Akj8Sesx49Pwz7Od6Y+9PaJ4BJcNO8qcO2CdgTVg4X7nTxwwi2zyj+Ht3eJhqj0g1lzeT0ZJX+VBS+br060i4lGM3GB2484g2nBnOWi3hFoSPNuaHbl4AM2Bcg2vl/SOy0RYUHDvnX28dfiajRFkfr747RMYx/2DUV/bIB9uDO+QaVwnxxjhVgqa7Wcv7dt+OngNMKULucyY4IOH6lnnWZiH8IzTGl00OombTVBsdQnt938gCuoiU9inpVzEjpygO0ZGpa588EGf2dt5EdqsoqDHgx7OEL6l1gfGwNIZ3GTNVap66diLL7tolkUDS+wsxK4zblOGgP+K56VzdyRKvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UU81NYAea1C7y+z+Z7NurMhYE8TG1dYbvxHzqXXGnYM=;
 b=Fcebq6hBzUywShRMSBpaN4opwLQgWaL6gK1GhlMv0YNbXzVgCMTDFABYIvysmVFaVCQSo/0wxamL1zysLiSQ2wwcP/LfeQlUui5/ciPXQ34p91mztQPbL+pvlbMvZXjXjHn4T5X8JOObUE6p7g1MMLTaMF8gByyQDGnepN0xboLgQqs/RQ21Meoq8nm2/AhWhMbSA+ul3YT+HgxZXV5pzMgeVLd8so7d3VtKV0jD9JtD2NZMGclGFJPqHf9pu6jKNLdiRez2xTdUXiYblXK2C5oabsiqVppbAG8G3jeEeaY6KTanMB7b8FxD6UhFLNOnxMGrCbT/6YFwANVO3jQcOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB10474.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:35:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:35:27 +0000
Date: Fri, 11 Dec 2026 08:35:19 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Sean Wang <sean.wang@mediatek.com>, dmaengine@vger.kernel.org,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: mtk-cqdma: initialize channels before
 enabling interrupts
Message-ID: <axwKJzdCS4ev1_Pw@SMW015318>
References: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
X-ClientProxiedBy: CPAP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB10474:EE_
X-MS-PublicTrafficType: Email
client-request-id: d2f1a13f-6616-4fed-ae88-63256ef4c49e
request-id: 28b53742-53ad-4383-9e2d-08df5793ffc4
X-MS-Office365-Filtering-Correlation-Id: 28b53742-53ad-4383-9e2d-08df5793ffc4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|22082099003|18002099003|10067099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|56012099006|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	18qJLWWmf/rkYgdpeA7AG+iz2qPOOVYKDBu4+AZoSNRd/urjg3i1OodXv9O/AqaYOGoy80t65R4yUx+tVzNiuRd0b4hHt7sGpXTDJIFi7NI7ZSf0g9MET4T+9RiN5trXdFbaupZm3FQZ9jqCanJj+m+dZNX5pSRx8rzua9AZVM/C2Uybeu8V0KViT1zlQ99eJILytqq6dBmm1ZrCBiq56VfhFD0lMqv7Xsb/lJGoRM4dCc/RSe029DQzX+wPNeNYh8s7+kVs1jEDanIxa3OMegyx98zx/W9S9M9T77y8r2IdLwA1h7dkHhXOScPtOS3lxT1XdZhSRZiJC0lTxH9rDgQOjwL70/KtNA9HshZm/6w4rZXJWSGDMT5ypHMZN3JGX6tuMIRxv0bv6A6qjCXPsxDIIEXFj/UU99KprSWU8oTv+Dd9fBjG7qjbBQga6hKLX7idsVXs+7kPcc1cVRvS97h6DjiJ+TKyewxJT2wmN4CbOxyyAXDcNU+qKTu6yAxVbizcS+NRXLHSGf4l3E45ZJ0yRQUbTMpJAE02eSZucwUKs6o1Ggye33iBc1JNexxAkabG6cMw02Gwmg9ABSXB1jx71Cz1Tk5fHC2JULsx+Pylk8U882DVneWXHsQblGBkNHHqAnXj3l6ovIj4Xi2rgCQmzULK6PzzQ85R/PrlUPM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(56012099006)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KdLyDf7EFZY2FijFM/VKt8eq2A07rJMEV/u41PtGgCETBZuyNyPtTPJfALGB?=
 =?us-ascii?Q?wM4amO9YiQMO7V65nkCILxnrrURUBErpnIed/7wurpmpVbCciLiBRDfa4x8B?=
 =?us-ascii?Q?lrZT9IcxcsNuUdToyN4PShl8vi+4wIeaRnq5HGHs2/uCoKAxQhSImIQvm1DX?=
 =?us-ascii?Q?rz9Sn9iasgfb7dtlxi/BHDMxbDNABC601xDKsY8BUMlxxSvvwFMT+JWDM87z?=
 =?us-ascii?Q?Ueo/CBtriDXHUAqEIPOTUlpiHQFuh60bJqKdFs5fFvS2Ve6zNibTnMTzX0hS?=
 =?us-ascii?Q?KQ/t7nLoFDCEwrnLNhShW60f8gsoltDshnWE+UvhdqNRh47lCEaKKd9mDL7H?=
 =?us-ascii?Q?C3s4bYY9wVYQ7dkQbi97baIU8LafiLu6XaOIDPf9XIADf81zZeUXNW7VGuV2?=
 =?us-ascii?Q?3R26mD4ttVNHYM58UXMe5f/qIjIGFsCXkIO/J5xOAcEciiQ+IvTfbIns0iLM?=
 =?us-ascii?Q?mJHrP6rjnCaSf351/pys7UWEatJBja6Ij0VmZxTJzN518FBbmqMtdgXDjcYR?=
 =?us-ascii?Q?Tgx7tSmeZXobXgC4R1Nuuz8x7auwBluTViF0/fAxUU+vyT4/Eah1uBU3LR00?=
 =?us-ascii?Q?8NZP76MHcMucL90gJit+xeNQbX524V+6HsAZHkHA5JCFcBM/prD7RyjEVx4V?=
 =?us-ascii?Q?8VPITWXe6+4EtH3OyBB91oI12YqrhdhrQi4XFJpW9IbTlAJFL0/Gxb85QLbj?=
 =?us-ascii?Q?d26kjw3n5uO5xfqaCcv/HR+XMi3++USL48HjExhbwL1aoojRhWd3RfPRjrav?=
 =?us-ascii?Q?xJhG21C1Tdt1thY3cGiw5vquc5Psux64Srjr7QEiZOpZavrZhet3vEURZDt/?=
 =?us-ascii?Q?9H80G8cGboSjxlzE3H3DUL+UZLI9tSo2jEG8Pp3Zc/1z1nG8iUFrj9ynk5xN?=
 =?us-ascii?Q?1p2QIKS9aaMGi8E552TgURJJQU5iPBhjWHxc79tmgV7L8fL+n5hn3+aThynu?=
 =?us-ascii?Q?glouHRCMCC1khkbuafIFIpkvEATXWnXKafmGxzxHhxD8JtN4bOgqGKsNlBQu?=
 =?us-ascii?Q?nmqYyG/ricxHsmbxD5JvzRymhQmqIhYB4qsPf+/G4Ag5XGkcEtJnvT5sw7DW?=
 =?us-ascii?Q?PXxyGdxVKO71+N8u4ieo67ru3tqP581Xdl8Ydl2LKglg21pwIabC/tAz01zp?=
 =?us-ascii?Q?nEtKCEb3CY9wHGPmI7F5xUsFxWDFd3o7zx90uiSCsY+nCx4Ctx2YrmFCei07?=
 =?us-ascii?Q?kWcOxUWz61hwjLfp2Puy7OQjAI/shiclqo0ErYUj0PYjXqayFJhvYI5eEKX0?=
 =?us-ascii?Q?ayU6QSFPv2H9G9DqYoCwbAmnpfp9wYSKwW/2x71wePJgQTdxtMhSTHOn27R1?=
 =?us-ascii?Q?MG/DdyjL+pZYxaF2byME25F8NLxP5Tyf9tD7SlN8imvWNX3ncmQC6DNAREzT?=
 =?us-ascii?Q?Wf5Eluk3EHmWlAd9SoTiLxerfmAL+GeUf/UrOGTzmqHjGMMBNi+fIqsSSX26?=
 =?us-ascii?Q?Yt+qCDa1kN2EtAsAiUaznslc+bCDV+q1eR78N9BjH1N2+xYOAML50Vqzt+w8?=
 =?us-ascii?Q?vniDFj4AWSE6NpJcUS2jDrrBu8Mhxf6INGLs4iBfR0T4gvYRHGae5/oeX0nB?=
 =?us-ascii?Q?9GH+0rhESUEllK/AVs+bTOBI+AYF+CoashJ1IFaoQIAmY4MdQt74pFZTPCNg?=
 =?us-ascii?Q?3ix2k82SnPvXjkYvy+rBB/UmE/m0ep0RD12nx+H9Wyc4thBEPMmH6z4/BLE/?=
 =?us-ascii?Q?4Exu6LxuCjLfCYn/NpdQ8/9ns2TX7CQd4ufieL/RhoV5749RvVmyR1rQ1W1T?=
 =?us-ascii?Q?o8e3336WVQevtPnAkPf88UX8C+9po4w8ao7Ym20d49JTKsoHkBmD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28b53742-53ad-4383-9e2d-08df5793ffc4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:35:27.4896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r3+iXE0ZSdMWrr1uqdUaYQUQr840P+m+zDugbOw65qU03tR7GeV8rov1xtk1j29jgqfDaOsxbuobr+bJKwdBY5xtMxidImrHI+Q7EQi7+KDOHf5qdKZcr/ZCCXx+wnYA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10474

On Fri, Dec 11, 2026 at 09:26:07PM +0800, Yuanfu Xie wrote:
> [You don't often get email from yuanfuxie@stu.pku.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> mtk_cqdma_probe() requests the IRQ of each PC inside the channel
> allocation loop. When the first devm_request_irq() returns, the
> remaining PCs have not been allocated yet and the tasklets are only
> set up at the end of the probe. If the interrupt fires in that
> window, mtk_cqdma_irq() dereferences a NULL cqdma->pc[i], or
> schedules a tasklet whose function pointer is still NULL.
>
> Allocate all the PCs and initialize their tasklets first, then request
> the interrupts in a second loop.
>
> The crash seen when the interrupt arrives during the window:
>
>  BUG: KASAN: null-ptr-deref in range [0x60-0x67]
>  Call Trace:
>   <IRQ>
>   __kasan_check_byte+0x14/0x50
>   lock_acquire+0x106/0x2f0
>   _raw_spin_lock+0x31/0x40
>   mtk_cqdma_irq+0xb0/0x1d0 [mtk_cqdma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>
> Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/mediatek/mtk-cqdma.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
> driver bound to a stub platform device (hand-built OF node, virtual
> IRQs, memmap register page). Injecting the interrupt right after the
> first devm_request_irq() dereferences a NULL cqdma->pc[i] in
> mtk_cqdma_irq() (3/3 runs); with this change applied the same
> injection produces no warning and the driver registers. Both the
> unmodified and the patched module build with W=1 without new warnings;
> checkpatch --strict is clean.
>
> diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
> index a7000608ddea..1c96879c0f20 100644
> --- a/drivers/dma/mediatek/mtk-cqdma.c
> +++ b/drivers/dma/mediatek/mtk-cqdma.c
> @@ -824,6 +824,10 @@ static int mtk_cqdma_probe(struct platform_device *pdev)
>                         return err;
>                 cqdma->pc[i]->irq = err;
>
> +               tasklet_setup(&cqdma->pc[i]->tasklet, mtk_cqdma_tasklet_cb);
> +       }
> +
> +       for (i = 0; i < cqdma->dma_channels; ++i) {
>                 err = devm_request_irq(&pdev->dev, cqdma->pc[i]->irq,
>                                        mtk_cqdma_irq, 0, dev_name(&pdev->dev),
>                                        cqdma);
> @@ -868,10 +872,6 @@ static int mtk_cqdma_probe(struct platform_device *pdev)
>
>         platform_set_drvdata(pdev, cqdma);
>
> -       /* initialize tasklet for each PC */
> -       for (i = 0; i < cqdma->dma_channels; ++i)
> -               tasklet_setup(&cqdma->pc[i]->tasklet, mtk_cqdma_tasklet_cb);
> -
>         dev_info(&pdev->dev, "MediaTek CQDMA driver registered\n");
>
>         return 0;
