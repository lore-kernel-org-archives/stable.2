Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368996;
	b=grO5oxA0pPPLtB+xhckdV3w8jdDZ4jzAj6qnT2/F9/yhXoC4wMUUU6t+58bEn/IkzhPe
	 FLYBlJ+bSUNld35MdtdUQj8LFzvLTwc+IAUaCUepR3PvcF3ZoQxAcfMzOllmV7fHV8uHf
	 mYQ3tHaLPqwnjRa6d6hTYFALXHpt55/Swo/QLY8y8Nibvay3dqvdS4l2aLJqgiO/TKz1g
	 htljfVG5tZasDVDCN1A2UpNkubEsRdzir/PJD1NHxbRwjZSriZxqOlOqYaXOFdmi791+N
	 PL1N6sF6sY54xK4UJByJgx9FzitjOKg02evbzbGLmvvvqvlAeKxG6SGBqyCBIbDE2og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368996;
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
	bh=7vmW0kmaAL/XoqHn98haOviMqG5ZYAt5P+Wa9IvqV1w=;
	b=quniRnnyWhBxfWC9Q2/qWsIRcqYCdJLlpk8KI+fu36r8Fm52iTxwhgOvN1gYymKIWZrX
	 eSvGGfHRtEI+V5hZv81uCEV/W00QWcWO/p+SFXGzKVcjGLY2ohhqRAL0a+CDyv9lxXmNT
	 e+kkc07FElIYadk5rM1gPp0BVVlG6Tv+oyo2LQbm0T5uHTiCkQMKRI+oKd2xJbuA4vRHM
	 5B/N2AecqJ0C2IkAOu6/ZAx0K43zy8vLvMaMKLZoNgaulvM4s6ZTeXD9R1j8FtxhywGkI
	 UmSsJDzDST1mbw3IhgViOYGiai+ZTP/vGy+yWTglfSaE/RSEir2ZHiibXBxgLLwKoAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NaZZlOiH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.18
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011018.outbound.protection.outlook.com [52.101.70.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998AB606A31D;
	Tue, 15 Dec 2026 21:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NaZZlOiH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lzUmN7bYbM4scvsRKyznl/AE59/O5lOkeD+c/Aoupap4ATA3EFOqsoD0Ufx4cEcB20JQN5Qp9FkVar8fLmkQy2Me9Gg9moftoUmEkDlqQq5KI8Qv2zxqcWk0iei9CrXCJM6n6ZllJVOBW2cdBMUoG4CW58TdYkkHAzQ4X1UyqKXArXodjgTeebNd/zf7sg81P6hPpG5p1aLNNWy36M138nTwU0EA9u3Rhug9411gtObLFhUNvIC8DGqtC+CX+Y0aNz5uG0lzWGX5DShhC9uoAOgKNCN5RO/ZRQwiwpGumSVuXnMumYLR5Pal71cVJXcdv3HUN8jAQZG76I03E/8Ztw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7vmW0kmaAL/XoqHn98haOviMqG5ZYAt5P+Wa9IvqV1w=;
 b=qasu58xPvYxCJQJMyP6fJzuD6wTx5Ft7UaSGbZ+/CvAQ/DXDyIdROymAlemxtpnkd4jEsuTbqPut7Kb55E8D3ywCk2Qa/Onht5lFSGiR+zRZNcWEfbFUoKHYhRQvPdML8pgpSK4Kk+Z8pnMWkVRJeKYwqWNSy9DnhATtjTNub2cS2nr25RSWntV6+vvJEt3zf7lOjRXOVxjWjrQTSfbpH0HCbX3tP4Z78e83rtsHRtYgesG9iWnhr8xVjYZI+Z4d7agH18qMquuNCl+ZNBFBNkK/u7KCMVSgrgYIs9MAMOp7vDeBKmpZmF11gqCW93zM5JAntP6AzHZofhCdmasdZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7vmW0kmaAL/XoqHn98haOviMqG5ZYAt5P+Wa9IvqV1w=;
 b=NaZZlOiHqYojyrkBFxTP+6qtJkJVxO5pAL3puKQkfcWlot2RssNmCUACOkLLtx7Bs6BcI9ZTzrjDNwmCeE3ONHZ8eX+e5QB2oriB/mcZwB7PXunjeAbdKrwqEKxNy+D8XgNkG3FL+73rQeckTjuu5AJrDUhRYfTrpgTWcQYgrd8hk516m1P1GmhjoGOp9dItO1Ha+ETTK0PQwN/pek5VDKUT9s4UPKXarPYXiBQ+2EJsoH2sXTcq3roHqTReeBk290PcWeKAfn2BDeRWwmg+lhunYJyX1XmzmbgseQq+L/HG4qyGadeuTsMDsd+NpQFvDotbnlRYs3BZAg/tFfawOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10501.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 21:09:52 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:09:52 +0000
Date: Tue, 15 Dec 2026 16:09:45 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Wang YuWei <1973615295@qq.com>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: Fix use-after-free on cyclic
 terminate
Message-ID: <ayGsmX56nNvsWpx3@lizhi-Precision-Tower-5810>
References: <tencent_C00D995A9F70206DFD1330DCB1222EEBCB07@qq.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_C00D995A9F70206DFD1330DCB1222EEBCB07@qq.com>
X-ClientProxiedBy: PH8PR21CA0016.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::24) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10501:EE_
X-MS-PublicTrafficType: Email
client-request-id: beff51e6-0e1b-493f-a373-7e4d9ed9bf7f
request-id: 1e2835a6-82c4-4bc3-e82c-08df5aefc309
X-MS-Office365-Filtering-Correlation-Id: 1e2835a6-82c4-4bc3-e82c-08df5aefc309
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|1800799024|23010399003|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261022075727099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	eeXsysIrrICr7NnEIoy3snqYu2RwUQNJ47KelwrA5aG9wXpbKvlXDpZixzB68+XrYQdGM5UsYus0Vzc+v6JbJ66k4OlTj1AOWia/gn0Yz5A+DzjW+6CpGnWub6co73MiVh58KmaSpKlrnWfynV/8+KehkszdsatIdLhY4foLvqVzpoPyvfxIry4CuSDzjKC+n78IjqiIRn/sTUkQZ5VtDie5R/VjsyYBWfO3GAdaftAngpfUMBjYUKYhTpDBliZjG7YBCi1JR2R4aEAs2o3ydVn8Zf3FGfSqMbQSfHZaiX/JxQAHLMl1QlTrdspiOJ2ysXvWGVdPy4g8fCqhNdcDsSE2nIslo18P3Q1fWQ47MKM+2PzPN8qcoZHb/l92fSjm6VinWnyHJuY6At1wz5E+tInGT2ST6RNTJ6ZCvVKDcM0Ovesk9Kyi+J3TDjbA8gqX2smYuCl/gs5gIdCVM+kYBrqPpXOUpgbrLVBvddAYgUV53hlM/q6jAmFDbn1lPJQdo8AkJPg6V1rW+XdMB/AZhMT+aJ5dd3kEAYmQCMyy+WYg3nMbPDakomeZwa2ITa2rhdFEowijDc9QGX3gBr5Xq7vWin/5tJd6XqSNSF4VwzeZLIXrDb+Pk7UOyLq+muJP
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(23010399003)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fwt7E4xOFEzYYopSlHrAnr8FppvfL2Es54kKJ0/EgSss+B6V6awFBdGHWp9z?=
 =?us-ascii?Q?8n1e2NfITJyHIoqCmCbjzNpkkzMfeeUwiZDWkgTvZaGYNsZWFmbY9SdsFPkW?=
 =?us-ascii?Q?SU3TnofitQ4v+o4lcLRFJCXETYhKmjhwh60bubmDoxJqixaz9tog7KbwhRQY?=
 =?us-ascii?Q?sx2U/LWtpZuRcDQ0d7/1VTHlm77Gq1i4HBm2VCqU1INB4/B2WqfIFolysvnO?=
 =?us-ascii?Q?RnxGeHX8/469zJ4Z6YUNexfK0rsjKgdDBclbh99YESJ87a+pvwZz2g8PkEBJ?=
 =?us-ascii?Q?60aKvIv+l8Wd+/zTVXo+EcX90tK7h/YRuOUwgvcFaJ9OcW97Jj6GY9cwnq0m?=
 =?us-ascii?Q?fg8wkDgFAvOhQ6U1ryj6fUXkSK+hC66JxET9QUw29ekLcyrTPsQ5ZFecDiZF?=
 =?us-ascii?Q?5SplvLQP79x+uK4KVnTTjPCCEPNUeEoYFNAKXWp2rNTssSv4ayzpszqstZgr?=
 =?us-ascii?Q?NcmAiQbjQe8x6g94zY06tvVWjEtTHHBefw0PbHEfGqJHB8Y8OQPLTT40z8y7?=
 =?us-ascii?Q?1idTbyG0BZR8oDCnAMPJAAWxkCI+X1cGQDEk5JCyXpFf/Kix1OdU5OVzCQ2C?=
 =?us-ascii?Q?F5cPTYdqqDEpubfoLZGhY/W/XbT5hyysCAanCZO0l7scGpABsJ0aPR2/oNf/?=
 =?us-ascii?Q?X+Et480/EKa24tKol1X0L1mdYe9nQP23L6r2Nx6RnyTP7ZFOPcCNkaMhNVES?=
 =?us-ascii?Q?cIjsHkvL/AoDic0ZnNw/N6t4k0IE6YiDYrTtrj3raOdw+bhOfc5wxwjTj1Yx?=
 =?us-ascii?Q?cTwsKAiez9ieflL7FTIli0qMJ0qQmoorvi5nGWLC2kLuiXRpMLWZCVwWZbOG?=
 =?us-ascii?Q?1VLJqRwmJM3ZHtDQe3vER8ssSIgo9gXWc6R1Czdd7z1CqzR+k6Sn5nWMBR6K?=
 =?us-ascii?Q?b3xjajeWaykp9T93Uz+J+xllkT93iAP76OEtpEapcc2FbzyNdLppGW2Jxb1Q?=
 =?us-ascii?Q?cTMg4wxkwyHp3Sh1qvSHPgUGT3znZrwnH4kBgadb3lU1EfhtbGwQwCtHXVq9?=
 =?us-ascii?Q?QeLqTYtnKbOtWHqop6Izm+SHxKNg32ZCZhm9NKrt0iZ7R7wEWw6ztUyiprGu?=
 =?us-ascii?Q?reZfShcUXLmpwAEt28b5ONfPxVTKLnAV4TmOCWgUzZC9LswCqe43t9Cu/IYC?=
 =?us-ascii?Q?GJTq//273LUWuAzklvuyMxBTbm+1Ql6rp3tspQDUroMhqJ2i8C2LFtvMYgWa?=
 =?us-ascii?Q?hJR0LqRnjajrACX+l0r+drKMi/S0mdNw0G7bB1N+eNV01bBXoRHTGKaD8hUc?=
 =?us-ascii?Q?v6qpjUhrv/8xiUNbYchLYGG94BBT/EwUBcuuu7lWMqps4T+lv1oC3K8LfIl8?=
 =?us-ascii?Q?fnAkgeyJU63nQwohV1kipuQg+JEzVbEhqrkatjXHRfmy6uRVX9ShPCcuhVGj?=
 =?us-ascii?Q?UMXtUavlNwd+MsliM2QLuqPrtKKoyXsYxVPvQtIP05QiEWfmxHAfgYSoQIHn?=
 =?us-ascii?Q?lhl5rwDYQ6p6M9VdQWon5pNJ1skWSyFKfuGtiP3ZEjEXZBQGb/KQJdNMAJyX?=
 =?us-ascii?Q?usVAM5tewlno69Q71JA9vZimjW+cuX47EB33C5tbQhsdpx6u05pnSY50F4C2?=
 =?us-ascii?Q?mB5rtSs5Ka82EMS9njdmcRJm+zqsa4rare/+zPYMgFXIylfPRXjcpCG3xP7W?=
 =?us-ascii?Q?co6epPgnTcUatXaHD24dU730f1aL+2GZgkkrvC+B9Ldfv17fyChSJRXBuJRE?=
 =?us-ascii?Q?64eCWwgWicSzn74s0B1XhuKPfew2SuQFvYu/mOjWqGLDQzKRydWdt/wgx+wH?=
 =?us-ascii?Q?4bhXGG+PO5XMSiKGfnThlUFQsMb/pH2HNB+UUCNWzYjIwuuxbv6a?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e2835a6-82c4-4bc3-e82c-08df5aefc309
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:09:52.6611
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PIzKA6roVb4P6ainId41FgdCAYbMkQ3BD2pCHlWLOAisvjF5jBFZWTjGMGhVdrcrT+0byryI/4YN9m6tlsdJLGEdEnHLz/Hz+6OmjUuZ/vEAnUkmOzKdEtQ3/QWi8rCX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10501

On Tue, Nov 10, 2026 at 09:16:49PM +0800, Wang YuWei wrote:
> dma_chan_terminate_all() frees all descriptors but leaves vc->cyclic
> pointing at the active cyclic descriptor. If a period interrupt has
> already run vchan_cyclic_callback() and the vchan tasklet has not run
> yet, the tasklet later reads the callback from the freed descriptor:
>
>   CPU0                                  CPU1
>   axi_chan_block_xfer_complete()
>     vchan_cyclic_callback(vd)
>       vc->cyclic = vd
>       tasklet_schedule()
>                                         dmaengine_terminate_sync()
>                                           dma_chan_terminate_all()
>                                             vchan_get_all_descriptors()
>                                             vchan_dma_desc_free_list()
>                                               -> vd freed
>                                           dw_axi_dma_synchronize()
>                                             tasklet_kill()
>   vchan_complete()
>     vd = vc->cyclic          <- freed
>     cb = vd->tx.callback     <- garbage
>
> tasklet_kill() waits for the scheduled tasklet rather than cancelling
> it, so dmaengine_terminate_sync() does not close the window. Any cyclic
> user can hit this, e.g. ALSA via pcm_dmaengine. It was found with an
> out-of-tree 8250 driver that runs UART RX as a cyclic transfer, where
> closing the port crashed in the tasklet:
>
>   Unable to handle kernel execute from non-executable memory
>   lr : vchan_complete+0xbc/0x23c
>
> The window is normally only as long as it takes the tasklet to run, but
> it grows when the tasklet is delayed under heavy interrupt load, which
> is how it was hit here.
>
> The active descriptor stays on desc_issued in this driver. Take it off
> and pass it to vchan_terminate_vdesc(), which clears vc->cyclic under
> vc.lock, as other virt-dma drivers do in terminate_all().
>
> Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wang YuWei <1973615295@qq.com>
> ---

It is not urgent, wait for
https://lore.kernel.org/dmaengine/20261119-submit-sun4i-dma-callback-lifetime-v1-v3-1-3935aef58db9@gmail.com/

use new vchan API to fix this problem

Frank

> Tested on the v6.1 based vendor kernel on the hardware where the crash
> was seen; build-tested only on mainline (arm64, W=1).
>
>  drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> index 7520c78f5..4d41c7538 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -1182,6 +1182,7 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
>  {
>  	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
>  	u32 chan_active = BIT(chan->id) << DMAC_CHAN_EN_SHIFT;
> +	struct virt_dma_desc *vd;
>  	unsigned long flags;
>  	u32 val;
>  	int ret;
> @@ -1202,6 +1203,17 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
>
>  	spin_lock_irqsave(&chan->vc.lock, flags);
>
> +	/*
> +	 * The active descriptor stays on desc_issued. Hand it to
> +	 * vchan_terminate_vdesc() so that a cyclic callback still pending in
> +	 * the vchan tasklet is dropped before the descriptor is freed below.
> +	 */
> +	vd = vchan_next_desc(&chan->vc);
> +	if (vd) {
> +		list_del(&vd->node);
> +		vchan_terminate_vdesc(vd);
> +	}
> +
>  	vchan_get_all_descriptors(&chan->vc, &head);
>
>  	chan->cyclic = false;
> --
> 2.34.1
>
