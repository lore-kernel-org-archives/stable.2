Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231881;
	b=pxSw+OQpkFi/rX2qxwVVQXif8nRL85dbw0PT0GOAG4WP5V03JhpfEcYLOELBE6Y46eRR
	 rk90Qwp5PJQxp4V6Zj03SpFItlMsM8XDvGRGO8b7WvhFlj44JNFYV7RQnSWv8lMgJ+Vin
	 U+7U3Nt8O5uY50GnKlEKxyZ4LE7ym3d33JqmkAn9voU3MMXk9nAeeFRHBXLjtE8AY/VBA
	 3OALj0gXL6KMh1RbfoBnlUp0DytIOIM5KWWq3bfAXwaryWKCQ3lOmhLhmwsmnxj/fO+fl
	 ucWjwItoAmGolhreT75B5E7P5si8mF5Ls/txrFxuaWUjCdJ2NpSjEXyUhYKt9VSpgaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231881;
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
	bh=srYphFdeV5g6ZtOyDbRxvlQW2a5cONEGEOLGTQxM2D4=;
	b=0rK8rzeMwsd0ioF57f7JVwQiga0pX0OxgpOJCx6geyw0K1QX1HIhyvGXUwTSaLrJheTP
	 5KpGWgDRO130FhHT9U+g5qWxuTXXfWinwNKCQH765MmgZMsmKVEKJuOHat64IBvsO10mG
	 tFACgYdnSb/QqqyvfasN8n+UlBL0UlcWUc1HpT5IejGe5eaQ6oMidqMitR5Fg6voGdEsr
	 jcjobQbhyRTRZ2wZeTTIvZP/KWoL6UHowVHhgJ+JbvrMAjqmPKG2EwMTu5vzqEVaQu1oN
	 pPsdRe1O1QuLVMc30OuLb3/Jmn9nunp/XRyaI0wUjaAtoXlftwr/SVfceRSR58+7N0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=woJiQIaD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013043.outbound.protection.outlook.com [52.101.83.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DC8606A31A;
	Wed,  2 Dec 2026 17:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=woJiQIaD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=olvU/emsl0Xy88u6h9o4AAcCI5EI9jmdB7tMsoZ1BFQXGBxAkgHG1B7ngvx/x4pJhswTry0jIMrZ1u43jiigNajwClDHeAm96+XBenLpzPn4hGjd5k/ikV1/tZiIUOy9YZ8AO25V/9teIlMX/1F/bUnPUTqqW6rT1y3BeB7fuT6z9bd0+nsRgrkVU8qVKsMHAhiDiQrp6pHU/aQzmjSybtkMSiAeyKBUnqmcN1aNB8wsNo618u/9ZYCb8c543jNyJmqNt3BUAdIv8/dH+ROe/61mb601zFiAXFntpb/TC14EvrZaBnsIGXBO+5xCnmn96ZA55AwaAQxTp3CfBAHiDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=srYphFdeV5g6ZtOyDbRxvlQW2a5cONEGEOLGTQxM2D4=;
 b=RX+Irqjg+91U6NOgxCxnGLgnBDqcGhUu2x6TR0YvmfUOOlfIbG3hpWyXBUo31vReZrVM79ZG88+hebDvNs8vcdGl0I/DFPWg6aYCYO0zR3T4QuFhaV+hWirNUjFNkJEaA1qXm6TKQM+GYeYthtuqOsn1SrZI6UHOw3ZMVuU15Sm1WLn0A6mL1e/OisV4H9cMHozJYX+WqYi00UfNBmCfTUNmIUFnZuwO2JOcWMvcMqbsKsNJM+UqAgSpNsoZvf2Y/+b6xDofSBb2u83CGTggeae+pvdb7oooF3STKiBZzgRIkec72WUJGoJCcGZ1FAXKtqOOuTwwxkGtfYTfQRJZlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=srYphFdeV5g6ZtOyDbRxvlQW2a5cONEGEOLGTQxM2D4=;
 b=woJiQIaDQKPL3S3iDpCYF7p9XAHk62UHsuFv4Vi5zeIsp9T8G5A/EsJQOSMEyeT00Ub2dqgo+N3fhYFuHTbj9yq84S/wV9BOQlrosKgfXhOovI/jVaT9UqNVu0/jlVdbyLEDNvIMT0WvJ+bJy0/AmjVe/1aA+LcF4kr9tiDijvt6UbV3E8E+T2TZIRl8CqIKst+KzeX8u00NshtOGXSXeGvRVONKX2H2z00M7g6rlScRJ48HG3LLfA0fyAp+6YJWBe6bisP18/xWefUE7Lf96DDPK1iqlKV59HttOMBoYSL0v1SqXEJRduXN97zBqf1RWis3NPiUowtdQKe5EVlAFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8240.eurprd04.prod.outlook.com (2603:10a6:102:1c5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:17:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:17:55 +0000
Date: Wed, 2 Dec 2026 11:17:44 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Shawn Guo <shawn.guo@linaro.org>, linux-gpio@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/12] pinctrl: imx: Validate pin_id in
 imx_pinctrl_parse_pin_mmio()
Message-ID: <axBSuP5mw7BlaeEm@SMW015318>
References: <cover.1796203691.git.lee@kernel.org>
 <3ff7bc09afe8aee89aa7ddc76acd1a0cf4e1dc87.1796203691.git.lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3ff7bc09afe8aee89aa7ddc76acd1a0cf4e1dc87.1796203691.git.lee@kernel.org>
X-ClientProxiedBy: PH8P221CA0021.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::22) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8240:EE_
X-MS-Office365-Filtering-Correlation-Id: e4279f2c-5ed8-4275-e336-08df5098340c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|1800799024|23010399003|7416014|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	QweyesqsWs6amZ+sFadUWgOstlOiHwylhXBhN733u8S5Pen5ID7GRf0w7OnaZoV8fZaX99tUofVXWpexnN4PFbwiT19fpVmNkpaGmKW2mMb/AKkEitAR7REOG+iPGbKFLNmwHbHPX6/VlBYWAHkQX4hQjQbVYSGLtnqiBKNk+IQyEa89U3MbHK4i1xbi7Q93PxRvYP+Yw3FLZZhc+mlaZlJ7Bt8v/vp0dBejm9UHlwZfPfz68Rq0KkP9CnIq+AYz5HyrIA7X+WwFpOdqqakXicJ54a3JfiluCww7zyqcwy3tfdzzL9yB1AIJZz8DrUXe1sZ0CLuh5hLMv5J6bE5YnuJHvLPfIX4BAB53b3qlF+YnnZ56cx3rjR2FFh+REf7Ry0g+XyA86vJEd1ICF0xtBRZLLMtbdWTEmJwI3d/YC3xAK66BtmI85yGRO9i+QPD7s2A/QDI9CO3OyNxK/ruqvUDjJ1dzOtW5P9BLxIloYF4sFyNe4l+NlpdNbFI9hf9s1s+aq0KegfjFnyIwrP2wjUD9pkqfq4jhiK7ByiCPZTYj5sobu0UMgbtjDnnanRdGiSzIRrNT7IeyeXUc6tb3VysO7HNFm2yA92wqwUpXo9E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(23010399003)(7416014)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dZhA0OmsrFDXTxsJhN1sBjlsW+LvZ+M4c/bqx3V0GZlVLQBw9lW4OJmDAGfB?=
 =?us-ascii?Q?0IKy60v7IbJo6nhRcpkv1J26RnkuXaSJw0pYlaX7Rpg3W7MB2f3XTXzfk0OC?=
 =?us-ascii?Q?YQrVSypq73Q9vh0a7kCa7nR6jJ76PYAgiQlHRtN9IvgXvAZeHwDvuUA9FBnl?=
 =?us-ascii?Q?2u3dahVjW6Yz+Ukgw08CVapw8r84lcv2vR90fZ/bdl6bS3c76A1n1vZHtZA8?=
 =?us-ascii?Q?VwFa9wSVffCdEMPqSJrttXuJDrOveeG8xryei8Cu+YWbpbiif/zHPhHOeCR9?=
 =?us-ascii?Q?pCdKnSkaw6eJ3Eo9PqmlvckhpaPXZ8Qbks2bGG9/k5rGxEoYqsM0Tg4btJfo?=
 =?us-ascii?Q?pzUuytAb2+abTu8t+QP3M3E7EV//OnwE5mvJqjAYDEJzY15/Ovj2JM13dMhu?=
 =?us-ascii?Q?vzNLUfxkbBg7DvdXMpkmQ+3G/882xp0XXlxi+x3IHF0fgUcdmg3/yPH387a0?=
 =?us-ascii?Q?YTOJN8OJdVUiQurAoO5G3TbuLzje4+0Q6M1+Q5NSmJFsjEke6UHILq9phgrF?=
 =?us-ascii?Q?1M0QA0zq44gVOTDvJutmEzYP3NYlCFF5xC08hIEE9/bv2/l378hJLjT2t3au?=
 =?us-ascii?Q?AN505Rma51EzEyKDuq0Z0SFc+FZMzvoTRE3g9lOfu14gHuVzIeAklkUh2TlP?=
 =?us-ascii?Q?RaFeUk26K6tnKjcHbZaztVJX6ZyWi2Pu+fBZM6UUyEGMKsakhKu5m5DPnPhi?=
 =?us-ascii?Q?HwJM/tb3/iOMTuA8OGQ5Y0UYdJJ3SefBx4HQ1lUNaRO9emtX7e4JSVFaqxKE?=
 =?us-ascii?Q?lgm5wucXgS7SKfDO2vTWVHWsV7tapanfuiGnXI22TZ2Z8zjuCjIQIAUnxVvS?=
 =?us-ascii?Q?6nGC+1cfah7MuxlaOtELOedVNutF8Cy388+9e2ZPKcvmqB9zOfhrSO7OCSKQ?=
 =?us-ascii?Q?G79m3I+cZgdVMTO3Kv6Fo4sW50Qzgfd6d6mBWSgB2/U3b6VHX5vSpaaNthwZ?=
 =?us-ascii?Q?K66BCtIuN5y1N/gkMeDxJjVnRb6frOcznK83zQDXSMeKJytamRFYNv/kTeX1?=
 =?us-ascii?Q?iQJgdyrRsyW5omEGQRfxc4t8+g9utOdIHlm3yDEBiophZWD4EvH0OY6G8FqC?=
 =?us-ascii?Q?afee8BBJfhisA34zyivN3xUjbqipIWZ1gkt6IUqeIYAgz1ou/qa5/Rb91PbE?=
 =?us-ascii?Q?ZkqmdTwiZxFa/giozCPyIxFN/xKangeubITN0NPzadf13fKCKVioc/q7PmMj?=
 =?us-ascii?Q?hGc+76v1rdhvAv5kcAAgGFzCtwnuCZzgEmXA/XntA+EUopqPc29woP3XWrEd?=
 =?us-ascii?Q?7OhHk8kSf1oZw0L/X24x5/w9pVNuSc0rFDCqbJbI/WNL9ud8MbxQDrYrMTts?=
 =?us-ascii?Q?MMDknxhfPpfsYgde0Lv4m8+PJkss4y0TPme7QyFATiX+7icfS42/uhwyrRz1?=
 =?us-ascii?Q?7HUtpLuJ9rLyUk3QJGYUk5UGsYfgtjUEyNiQcUh4d487SsQcEp+6etlE2SiC?=
 =?us-ascii?Q?tsP/aH69dIkRTieLEV0yoiShosnxiilcaF2fJijEH9I9hL5FpOjUf/3v+sdr?=
 =?us-ascii?Q?YfuIyVVjUDH60JwUL94uNu0TwRN1y9IX8pByL0sQpLpXtUbEzL9nw25rs+tz?=
 =?us-ascii?Q?Zo76ag5aqlq3bgZ6vNTuWxZsp69qawrbiMr9Q6pblEFitl+1v7BZi/Eu6qGQ?=
 =?us-ascii?Q?6XYpDvvjIP6CzNiYxnh2HrmEk3s9/dF11FakuR0lkRN3Y43Mff89VcU8krmO?=
 =?us-ascii?Q?tc4hiMO4p5DWarPpyrJFl3TVXlOI3ulEdFb4K4xPvsEv+FALr/vdV8JkyQkp?=
 =?us-ascii?Q?NULfmMig95i7LglVo6AHWZ1m+MsulFdIaccdbXFsbyYpp0YskZHj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4279f2c-5ed8-4275-e336-08df5098340c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:17:55.0609
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zCnMBJSxU5cIFvDaO3LRJ43FW0u1M/tG5QsxmPKrrHtblO1GHOQ/9iApSfQJuKl/UDGyaMWAjiOgb4R+rx9bumoMRcnf1hflStIdPHpFg6/j8umfrrhQ2B6KuxRP0Zii
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8240

On Wed, Dec 02, 2026 at 09:29:56AM +0000, Lee Jones wrote:
> imx_pinctrl_parse_pin_mmio() derives *pin_id from mux_reg / 4 or
> conf_reg / 4 and uses it directly to index ipctl->pin_regs[*pin_id] and
> info->pins[*pin_id] without bounds checking against info->npins.  If a
> device tree entry specifies an out-of-range register offset or sets both
> mux_reg and conf_reg to 0 on a SoC without ZERO_OFFSET_VALID (making
> conf_reg == -1 and *pin_id == 0x3fffffff), this results in an
> out-of-bounds memory access.
>
> Validate that *pin_id is less than info->npins and return -EINVAL on
> invalid entries.
>
> Fixes: e16415313c9b ("pinctrl: imx: move hard-coding data into device tree")
> Closes: https://sashiko.dev/#/bug/linux-b67db85c-1fa1-4c97-9932-88c575b568f2
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/pinctrl/freescale/pinctrl-imx.c | 32 ++++++++++++++++++-------
>  1 file changed, 24 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/freescale/pinctrl-imx.c
> index ebcce9aeac8c..0a825f58448f 100644
> --- a/drivers/pinctrl/freescale/pinctrl-imx.c
> +++ b/drivers/pinctrl/freescale/pinctrl-imx.c
> @@ -502,15 +502,16 @@ static const struct pinconf_ops imx_pinconf_ops = {
>  #define FSL_PIN_SHARE_SIZE 20
>  #define FSL_SCU_PIN_SIZE 12
>
> -static void imx_pinctrl_parse_pin_mmio(struct imx_pinctrl *ipctl,
> -				       unsigned int *pin_id, struct imx_pin *pin,
> -				       const __be32 **list_p,
> -				       struct device_node *np)
> +static int imx_pinctrl_parse_pin_mmio(struct imx_pinctrl *ipctl,
> +				      unsigned int *pin_id, struct imx_pin *pin,
> +				      const __be32 **list_p,
> +				      struct device_node *np)
>  {
>  	const struct imx_pinctrl_soc_info *info = ipctl->info;
>  	struct imx_pin_mmio *pin_mmio = &pin->conf.mmio;
>  	struct imx_pin_reg *pin_reg;
>  	const __be32 *list = *list_p;
> +	unsigned int id;
>  	u32 mux_reg, conf_reg;
>  	u32 config;
>
> @@ -527,7 +528,14 @@ static void imx_pinctrl_parse_pin_mmio(struct imx_pinctrl *ipctl,
>  			conf_reg = -1;
>  	}
>
> -	*pin_id = (mux_reg != -1) ? mux_reg / 4 : conf_reg / 4;
> +	id = (mux_reg != -1) ? mux_reg / 4 : conf_reg / 4;
> +	if (id >= info->npins) {
> +		dev_err(ipctl->dev, "Invalid pin id %u in node %pOF\n",
> +			id, np);
> +		return -EINVAL;
> +	}
> +
> +	*pin_id = id;
>  	pin_reg = &ipctl->pin_regs[*pin_id];
>  	pin->pin = *pin_id;
>  	pin_reg->mux_reg = mux_reg;
> @@ -547,6 +555,8 @@ static void imx_pinctrl_parse_pin_mmio(struct imx_pinctrl *ipctl,
>
>  	dev_dbg(ipctl->dev, "%s: 0x%x 0x%08lx", info->pins[*pin_id].name,
>  			     pin_mmio->mux_mode, pin_mmio->config);
> +
> +	return 0;
>  }
>
>  static int imx_pinctrl_parse_groups(struct device_node *np,
> @@ -611,10 +621,16 @@ static int imx_pinctrl_parse_groups(struct device_node *np,
>
>  	for (i = 0; i < grp->grp.npins; i++) {
>  		pin = &((struct imx_pin *)(grp->data))[i];
> -		if (info->flags & IMX_USE_SCU)
> +		if (info->flags & IMX_USE_SCU) {
>  			info->imx_pinctrl_parse_pin(ipctl, &pins[i], pin, &list);
> -		else
> -			imx_pinctrl_parse_pin_mmio(ipctl, &pins[i], pin, &list, np);
> +		} else {
> +			int ret;
> +
> +			ret = imx_pinctrl_parse_pin_mmio(ipctl, &pins[i], pin,
> +							 &list, np);
> +			if (ret)
> +				return ret;
> +		}
>  	}
>
>  	return 0;
> --
> 2.56.1.911.g883d8bcb20-goog
>
>
