Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660317;
	b=GCpjqE9a025DR/B2+KHqutqam6YQ5ZC/UQpBHhVa4VC773mMy0sO3tDoTyZT6deuDZQq
	 JInp5sU9ykjK3I+xBJ6Y3+jxliZLg+s43wR7ByI5SqWw038apcQlxH/C0v52DqEGA2aJA
	 Uvt+VxUh6yP8ppG7xwBvtu9KpJm9ecWLJDx+HPRBNcAkKJ/8GX/+n6ukZvYRxmV9lh1oI
	 iz3bxL9FOvNwsxtIi4SNF7mz7O8WOFP2gpC1MY0ljUko+xCfOCfS+ATnI3r8MFT+2vhu5
	 X8qBXLDsnZEyen28u4C3zjIuBeTvSndEGwAaNtmWioH1J/9iGYKXGKhlBFnEkQQcXNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660317;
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
	bh=ZWS2QqsKwq0ydo89K9kn/W5D00jWdY1JPETGYynH/ZE=;
	b=BmeST94V0M9ReaxoX41t38Bgo0/lfj4L4yDGz9YFydT83cnaeN2zJqIcmZsskkPNhXgs
	 t8j/7K+Ip8OLvOLqsdZvev3n5J/fuFsvun37TqVR/PmsTMd/MOyCjz20XvLuYSS27Dgax
	 koavb3k1N4zJ/VCFnXflcq7LQKNO6WJUHl7ppyGMEKjHK7jmIzXORmE9GxW2fSXwVD792
	 H0dMD3CkIvV925CXGO9u/4bxiG+k8NYoWV2jveTsqMEn8FmW+gTqViLAJo3arnfmKflNS
	 ASr4zX7+Rf+pMtyyT6qoI23tEhTOz/JC54zlEChWDhDdUuTQaHxcm9xapzqaOaBYlKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kt545mgq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.40
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013040.outbound.protection.outlook.com [52.101.72.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6090C606A31D;
	Mon,  7 Dec 2026 16:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6090C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kt545mgq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ep0jRpMuzGEyxsCHjdBOY5FQWCNC92aO3hevPymNbB7jGSeruox8rKgaKEdFqYWjLyXHY+eGAiOqxJuGwsVuZAVS48GSAn7+KA4n23zZjmzQ9+zTpZzKcKNzUU9zt0XXZMRS2PLTjF+Wn8mBr+e0Xk6cuVi8+IATU5T6gaFVxqMgVWYqloMz6Hov+hIuzEGV+TOOG9M+D8ZdlNw7RzfzBH8rF39BlC/jGHAkQzsoMGydIvWrK8mqCzM6Yxw2J30du+7kCxgFy1ReaxbW2u9HVeJ3lYSuKxYxm8IebFbScrc0JPMqW3EIeSzS3hablYS1VqzSAkHD6M1rU1jYML2aag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZWS2QqsKwq0ydo89K9kn/W5D00jWdY1JPETGYynH/ZE=;
 b=dXcx9y2P7uYnoykBTLXo3mLB0tStRaL3OQFNibEGBDXkB1XYN0ZT6URPQ3RROgjxaBHNLJL5gnFmFKmWuF71/Yl8TLZx/lyhtWDehG6wJQysb5F1q8P+jxmBpDTI14MMaOxUV7PA4q5ec+ywxktVLZIw6kuzWSiR4/tZsES5gucSa8HaVQM4lSpiV/AaiZBUtd+qOF3l2xQ2C6+7avLEIjDcx0olRp/mXTwHT/BA3XHSrga5q1gY/Ncr3RgTeiK1CfFZz2/KF20oLoQK/GP7cHZ02sS2l+pORKv4qFtopCHEj9yswGuwpBcAbzhI/X1Kc0QC6as2Wm9kan6CkWGEEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZWS2QqsKwq0ydo89K9kn/W5D00jWdY1JPETGYynH/ZE=;
 b=kt545mgqJ6AdIATB3BVGrqayA0lj9277J/qKCnlUViUNjNZeHz8pGHIKz3SQmmcsz2q2FcTGhOnbHP8WkOMYCy7Jwr5Ew3eY757OGCty/x+AGu+hGDau0nSgBBzTMd8gJzHMS3IjvoU/iUk5jDvir0xznPoMxYavc2+4Oa0XSgFYY5/pVC2qQTd+8Rgn52xaAlRgHfJJtYTD0x11DFUAW5j2l4dPc2J1XnuTDtBYAE7j7qx+POIF+UctoKaB4isppzMabfRUbBFamD3ZV7B7XRNI0xxDb6jC1hu4A4ut7Ko7BFg380fpkGps73TqlZXutREpon5aDY2i21ommGmj+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7764.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 16:18:30 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:18:30 +0000
Date: Mon, 7 Dec 2026 10:18:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: pch_dma: check active_list before
 pdc_first_active() on error
Message-ID: <axbcT6QgFEdIf6Dp@SMW015318>
References: <20261205074529.84411-1-zihengw03@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205074529.84411-1-zihengw03@163.com>
X-ClientProxiedBy: CPBP307CA0014.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::8)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7764:EE_
X-MS-PublicTrafficType: Email
client-request-id: 56bc7810-6128-460d-9750-f28afabdcb91
request-id: 41d3932f-22e3-4588-a579-08df547dbb8b
X-MS-Office365-Filtering-Correlation-Id: 41d3932f-22e3-4588-a579-08df547dbb8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|376014|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	fIEshCaWX5RqGw0QQo78miFazzadClIPYMXeeQR6vIYEXNEv+Shbr4yO0kzQWiOudhOg6ktAmD0d2sIGiErc+mzOZGFrRwCHyWjGAYT8Zapqe8K2HIoIvyStkdXqR/VTe2BG0qDF00W2og1j4IfwwKZ5ae27msHEh5li7hkodORJ+XWbFXatbGhpQs4doKRwU24uU99NyE9FlbgbtN5sfggLbn09CcQsQ7Ge4MtZmO30Y+ConB46Auuw21aw1Zig+6meYXkW7PYefby8chTsiNwj8KpdRs+IBDX9+0O2SA/rJZyhDlQecBXr73XPw+J7temXrolUioOQdFnpY9/l9S5LAJkzQ9fVszApD1ujUBOO6H5oktVpERSF4U2StT0f/Qn2x2eti2dlATl3L9tnTrf7ldba15vUySyKcXEg0EMmFlgZk3i+2LgqrPmAY6rKHAt5z9uDXNlxd9HrhAdP7jdfmkbPkDW3GBscfY91Mc4Y0T2AJOG3k+VdYxFsWbIeKMPy5uVMYxT2VX73q3M/7uS+OSvHwc4vEkFb74BaV34LRl9Yh/gqcP4Gwed92/p9vpKaDzqcojXVsx0st193isXa8JNz1z4P+74/jMfDpWa+Jl6g+9hhfK24nc4eZrN9/g+i3Y1btVMa7ngegg64dyh/0AzF3wsE9zEBW4uhUuc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Snpkn5Eadpal/yX9mhAYceUwCCQnvbhiKtXWZitRR6d6UmAYNYtCQAC3R9Z0?=
 =?us-ascii?Q?HuW6k47U/6pjVukaWYdWVKdYW20NbxAsx0DBa6mwcg0Ay0xhGpm2jtyyh+b/?=
 =?us-ascii?Q?zE6ZNh7qGyHZ7Sc93q9GACCPslmZhSMu6AHezvAIYjMyK+2vdxIorBv0ilmE?=
 =?us-ascii?Q?sBXdba/yIjh2u0Rkd08ob0TfmMWyb9TKf1AbdhcW9ZEJkDexE/D7dceGhCFH?=
 =?us-ascii?Q?x8sOxSgZYfD+Kd1nUVaIUtvTIm/HU2m38wAYn2pU2MAFbm2B1GMLmzMtzMlE?=
 =?us-ascii?Q?bhJKHsERayDoWmllPNVkt4JQF4+40DcC34h27FEW6QS5vu00N5MHxqWFDZ2M?=
 =?us-ascii?Q?VyXrx5MBObakv87GzO1VCVbLgFGhL5YA8e/CCdLAd4SQWIFQAWtS6L35fF9Q?=
 =?us-ascii?Q?sEc12g/IjFEi9ZZEhOpDqUYZa6XUlvs5i8A2H+b+8VlPde01u7kqXl4dDrIu?=
 =?us-ascii?Q?/uYV4Hpe+yYZYFlbNgIGMim/JZq62TTjZVver2xozGfYYX4WtfcaN6upVLbo?=
 =?us-ascii?Q?5f0bX/fvZxbxYJcjOR3/eUW2YZXbYUHIwSOyjxDw32kStrCo/MRvgxPjll4P?=
 =?us-ascii?Q?Tt7otaTRU2yj0Q6VTm2K/F+5qakoD/YF8935hcaxWhb2tQoDmS11r6mAcdMi?=
 =?us-ascii?Q?L3XMLKcYNbrmZZ4uPzaTR97eXOGT95aBDQvVrkVTHLocPvPkt7WlMtX3Z4BD?=
 =?us-ascii?Q?EV1pDM+wfX0OM9dABf7x4uAGMZnhRazF61HqSjamkXySKcyM2TnMGSMpDvnm?=
 =?us-ascii?Q?RbiU2k/v10w/I5jSeG0j+rKJyGh0VnD6+Vu+xeCyGbLWBOOJyMaMaUNMSjsg?=
 =?us-ascii?Q?+6n6qe+2iJcuGB3n2DUz9/j7R4iUEyyfDCJZrE4tOV0Gcw981Z7hTT/GLJHY?=
 =?us-ascii?Q?mI/Cp6esL0q9nVQamq5yDRfKefn5W98Uzd3yt32NMbaRUhCccQtmyhKqFoaT?=
 =?us-ascii?Q?yca85elq1gLk0bvJoN24QZmb5wCZpEmHvzeW8ilXiBwihchhr6yhiBHHrCCt?=
 =?us-ascii?Q?f7o4gIS5j754XLCPV2/fgydVqq7aRwMRyE8FE8H204XnJC9eP4WfPS3EQQAn?=
 =?us-ascii?Q?JGESIm64Fq5jL89O2fq0M7ajzeuALt1zNDEgrkCLl75q9ORH3P2uCm+wcUDY?=
 =?us-ascii?Q?X8uab9zJgL6w/C6PgBv6uDaHW6bDV+WA/gGrnFDL7bDwSDiTzoSMbsNGk6dg?=
 =?us-ascii?Q?fK/C0e6ZuvdqZaiSSEb9AhO4TihMb/KfsIqusV2uEicWvI8VYPALQajjW874?=
 =?us-ascii?Q?fNiJzNL78TleR8sqUwykLx+T1xaHJIY2cO9eobXJTrTi2pmIwlCLdp4NpetM?=
 =?us-ascii?Q?XQukAnpzzv+K/xNkThF8e1h2nwvMzX7S6tpG1MAMbqL+DGTq21NUXQFxo9LX?=
 =?us-ascii?Q?1TyqbIRnQyKIfUheeg13n45/J1ReEUcRSI+viv/CE86s2IalPsrDkBBKYt2P?=
 =?us-ascii?Q?P604B9Jww/uqSXawvin7UaQeOhbfErcirD0EYmfJ7pDGmz3Uwtpd/laVY7kO?=
 =?us-ascii?Q?U0MnuA0EZyl+ZwOjcxVfU2avnk0I6VwU7vWCrq3I0JKPhy9PqVBhFV/qmDfU?=
 =?us-ascii?Q?pyub0QH476kAeycYmatFyRNrhFBjI61jSNGfh3mBZ08++m/PA0UNRqyZMSQr?=
 =?us-ascii?Q?DxqY4rVyWObWGrXnOGoGp/QstF3JtE3eOXmCT6X9yzU5oKb58EaS6Ra16luU?=
 =?us-ascii?Q?pzjJ709OIWtt0hvy0nqZNvrlOsoRZF87suB4wKmqYz9HUi7bcN2ZeQml5+if?=
 =?us-ascii?Q?TbE2CtnunObJXPnoMNrvjTrc+mRnvUd0F3+80pIYFHd3ZhiO/Tfv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41d3932f-22e3-4588-a579-08df547dbb8b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:18:30.6616
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l0y9dah4e5/t0XrRIPWYUTKv3V8DQLU/TZMy2Bzl7UkEoODBAXMdNZ5IkYSFbtsVJrg8IP6KajsTnEiuQwHr9hUrvOgrRgKt7uACT3y05CF+DOkUYf2JpTR3ow9uo4ul
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7764

On Sat, Dec 05, 2026 at 03:45:29PM +0800, Ziheng Wei wrote:
> pdc_handle_error() calls pdc_first_active(pd_chan), which wraps
> list_first_entry() on pd_chan->active_list, without checking whether
> active_list is empty. If active_list was drained before the error
> tasklet runs, bad_desc points to an invalid descriptor derived from the
> list head and list_del(&bad_desc->desc_node) corrupts the list.
>
> Return early in pdc_handle_error() if pd_chan->active_list is empty.
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> Fixes: 0c42bd0e425e ("dmaengine: Driver for Topcliff PCH DMA controller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/pch_dma.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
> index 88baf7ffe..3c897797c 100644
> --- a/drivers/dma/pch_dma.c
> +++ b/drivers/dma/pch_dma.c
> @@ -369,6 +369,9 @@ static void pdc_handle_error(struct pch_dma_chan *pd_chan)
>  {
>  	struct pch_dma_desc *bad_desc;
>
> +	if (list_empty(&pd_chan->active_list))
> +		return;
> +
>  	bad_desc = pdc_first_active(pd_chan);
>  	list_del(&bad_desc->desc_node);
>
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.43.0
>
