Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289429;
	b=dW5ZcPdGmf/6NYAj/7R90oQzO4UBN8sN3DLnLfU7VNNGxTPxyG2Ad36QMlUJwugOUjFG
	 8LFbZi00CRKKzM3tyLsCqCMbAf/VqAiJH+1e49UaxvsgW26MzD2VI2nGekRhJehoHNNHT
	 WwZYIoWVD8YnW762DSybF87zczUoHC1RqYdDf7W2CVvC3H48VB5B2zk7MWIrerOng5wS/
	 dQ7xd8SrDW1fznZfjtwcvcsREFyQHvIwT+hGGp42uYVweglGnvkin/qY8/XQS1LeaH5ee
	 GSbh3eVCMgzeFgMPF4x/sVi8d+9mbz2NQg3JXIL5poT/+OuSvH23HYToObq5QI8/4bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289429;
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
	bh=vE7UpLUIccD/eqiSpLYNCBmkJbo4cjBAVYEJF5UzU7c=;
	b=pRLReqp86f+yVCRf4nYcHg6c3T5rGrgcWQtKo0QE7JZVtsAcbzEMHm+o3Wu8uGcQ/KPj
	 GfrSOKG6ETNlJ1CXhl02i8k8xkZHjyVKUkTtL2coR0GRm1F6MJM+9iQBANg3QKZ66kLdR
	 NzRjE2CG4tlf8rgtnneJhp7J4SsyP8Pny5iS05NvxUrs8oXdf921jY0JEK1QpA5XDwNlv
	 C1vgpiCoJkponEEJKe8qoLapdhXUmXc4dBLtZOQIqWn9NUm3pV9mGFWq/e1597fXe5oFP
	 n5ZtIMF5EdYz0xmBvu6Yk3ZR+jVugtW8zOTmz4avjp1CesQmqFjc0/jnIkEKyx6qJDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pCZf1Pcp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011011.outbound.protection.outlook.com [52.101.65.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B315C606A31D;
	Mon, 14 Dec 2026 23:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B315C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pCZf1Pcp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o9RcwdrfkDqqcsJEgI3rkZA2CUc5dEITWbeUis/0FDpF+ov04c2zY4eElbx5LmlIXQR3G/0e/kJGEoAyriMF42Nbs44j0PFPHC77wd4DIz+uRj5bykktDZ6znfrM9n5CjrBSUknby9agMohdKmIIPyUUymVtFCf9iNMhxZU3hT3Y0BB5pK8iSVkxzp7QsQ79UX022uUWXLVC9PL9oLEKwt8WajmYVJ/T8LUiTTPtrbg1CAtCgs0xTCrqB7+/LVtLqQ9AgRoUrjdaLuUB8wshvHGqJ5rMjTWtC+I/oCz8SxlKNMjYrWqwD8HB4Svf5of8j4Q/qUQlO5P7Olds/utr0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vE7UpLUIccD/eqiSpLYNCBmkJbo4cjBAVYEJF5UzU7c=;
 b=Zx8tr5ev0h8oxbTd/RBi2dg8xUwbGfGD3Go8wFIOyY+QCdfa9ujLoOX0MEJAef+ebo+/LGMMtvle6PaaRojvLa0uX+HZ90Pf/bzZNuByGyKb3Yqiej0oX9LIoHkxjJ6QhJmD6+f2e2rLs9er9risn6LqmAYAUEwq4OMwcthSu5RVGk9i+tikAY5JXyNKdz4VkXW9BeuxKlNIX8r528ZDO8P0xsZAx1XrLeT/qEouu3NnC2Hnf6tMqSBb/op9TMTlPfKUMhs+A7d/obfx76/pY42Ig9jXrkqrtAcGBV9k0Jjzp6WECvd+MvJpy9J+fq7l9WxlzlGKbOjqv3MznmfFfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vE7UpLUIccD/eqiSpLYNCBmkJbo4cjBAVYEJF5UzU7c=;
 b=pCZf1PcpU9xuPNC08equkfqmNZgZzfc2k6caFLTsP7A9C56Iu5M0+oL0oq1iDEirc0pbTPFPnJd5bA+Aw/TXfNJm40/B/KlWoJQNQrVKi1PZpxmg3/KJDebTqWMTMTDULiUaQvC+LAL//wDYD4KPfQcHYzHDEIO3Gsy+CYmcZNU+O205Mcni4gEfjvo+zyQHXRM87KYBRL1FK0POq0NKhrLpWDCx7qmdescwPUlG7DzH8dYce8lo9Q5QbGXEWb/DPW3bJ2GQA3hedI0RRBFAD5xZRDTLkOy0GhGXpLvVHFkWfVyvDkL56bBzLbT/Xf9f1UyPdXRqLQazGDqkN/vd2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB11011.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 23:03:45 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:03:45 +0000
Date: Mon, 14 Dec 2026 18:03:38 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, linux-amlogic@lists.infradead.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [RESEND v2 06/11] dmaengine: amlogic: Destroy free_wq after
 devres DMA device unregistration
Message-ID: <ayB1ytYeB6K1yh19@lizhi-Precision-Tower-5810>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-7-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210200719.3541000-7-lee@kernel.org>
X-ClientProxiedBy: PH8P221CA0061.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:349::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB11011:EE_
X-MS-PublicTrafficType: Email
client-request-id: fdfb9407-dc29-4005-b7de-40444174b4cc
request-id: df6e169a-2761-46c5-9cf8-08df5a368123
X-MS-Office365-Filtering-Correlation-Id: df6e169a-2761-46c5-9cf8-08df5a368123
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	o6kXIsQFwY1xz8eOOl61hImgALS1nMdleZYQArfDIxnVQa0QV76PZTZTKSEScBRFDnUNGFpiCccQxZT0sc6ZitWC34ETJw2VEU370EhJ2k8jt7oX27QSVntbk/SM85mHCCjt8nwWTnpSfKVZak7g+mrQeRGA3N5yedDwc22OPUR1nRMV+gY9ArRg7g80nqopumUXccqgRCl3t2e3jJq157exDdpaeN5pvNAmU6eVGpjeA4dPV1jeVUzWOtLo4m2fNtuztsHPiHu0xYNVF5W7lbff62XHMU0TPuefYczGZC0G9E9qlLfZuW9YmTyJiPk4FeEVgCFBamj/7Fyre8sa25WyNUw0W3c61q4H798F7GZsGALatsjDiq199FgcB5aj/KT0+a0MYsnTS0Gre4DGmzHR3KrjcE4mvLvy+9ylq3qEADR96GiZ03yh6jBWIWlEcHdik/2DkX47qSWSivQA21W5ipEYENlhpEYup/hETLibbA4pxqCJ3wZUUEqAiIAXDD+XKoBN4PLfuBFYRIx6eD1k8OcVIcADin1w2306B0cLKneabPR0QzY3hIdPjiinGzTXkCwc+hQLvTVVEfmX9Zc0YVcrsYmSHJAaOgONM6k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MIR7h1Fx19vGpntY2xekz5Z/vL+sdLKcDPYSIFAa0Sk5M/aEFQkQEjxPsLW9?=
 =?us-ascii?Q?WHkkKYzFKF5CzGM94MRmy4Uw+r68kKw7Lh6tgOA2qGDc8slokBA2TvLQxM0k?=
 =?us-ascii?Q?zIsOELEr0wsdhqQMxM5/jpq89+edEQZTLt7MmdwT385jKkrwND9X7xnX6qIp?=
 =?us-ascii?Q?QwTdIqPHb4Np2jX+3pJbK13h2OlMAdA3DqenqHwoEXxMIWNyY8WjZFwdBG2j?=
 =?us-ascii?Q?pCwJASF9uqgMDjRgfWAh8Mmic4SmwulfVIZGRgSPMqj2KoB2UnYeeyoFhuig?=
 =?us-ascii?Q?pfgmgPhXEeTtYcPXEAiXTrweCv+1kf41QGOW4ieUS7Q6YtTJjQ62TEgQjFkZ?=
 =?us-ascii?Q?mJXPYnzcT3ivKHrv8u234joti91zpSgWd1YWN7h5AApTeYWKYdsGo8OQ9ySW?=
 =?us-ascii?Q?q/cy0mW3lb5cNMOTouXrTJhynP0LZrOqToi0DAAOIlWYXi4UXPS1Dc4MsxJV?=
 =?us-ascii?Q?wLw36CqzDjCpp5g3DB9HXonMiYqAz+qmlirv9PSC5otiDp+EvJEC8YXCvC8D?=
 =?us-ascii?Q?AAS6QIebTQMFTZ1Od+fcvhjI8jP9Q3XG8Zr2IR7mwulTtxuF3cXUXlHicybq?=
 =?us-ascii?Q?0hV/iOAo2tC0vlK2+jefysUV6Qn3h7maQQa1DNkjkdvTrL9CcaO56N1Usk7U?=
 =?us-ascii?Q?pDHxOhJHtff0GxSH8i8+7VKDE9FQa4vUtupd9SJ0VyCKdHJkfbqbmb0/Rfop?=
 =?us-ascii?Q?YDCT7+eyAYhn4n/TM6xFklavqUPBRbwTy2zS44696dndFi+3r7Gjb/0m6A/G?=
 =?us-ascii?Q?EgWxyjYP3Ou9vykFaApH2rfr80x5kf/eqhAP3k+uVdTySO8pRHgizwq//0u5?=
 =?us-ascii?Q?2c7gSL4ckAXORIx1awwIjP8R+dpuHZP51t9eudrZ6y9ryDJgGxgDGrKEHSj8?=
 =?us-ascii?Q?fudza/zbG27qqaX8pycrMy4UnHCxtDBf1J9sWTO/50DZAT15cGX7bVOH3za+?=
 =?us-ascii?Q?fE2RfQFO8Wl5AoCnTTr1EvEN7gn2bQNAeCAWp+FCsLMo42BU95uqXgJgTavo?=
 =?us-ascii?Q?yBstLf5x68O0Z4Pinc3dTHNYnDvA6F1jB8AQtny5XZzylxRp42GyfgCmFqh2?=
 =?us-ascii?Q?KW7bMBYnJyIng1+a5X0S5c5i5iVaYwjBnna9xyKyaxLOWh0Pas3XuDSjMiAJ?=
 =?us-ascii?Q?J/wL7JNvuANxLpILwQLO+WjrOMQPDmKinAwyMDjMamnNwHXpzvgBx3qe1SMn?=
 =?us-ascii?Q?SLmidokXDa3swfOK3r0wO4elMfHnu6m0WQ8x3c7OkBVL58Ro77hBWbiDuS2+?=
 =?us-ascii?Q?bA9fzZijHjf++pIIRJ6po1qvIbP5S5MmFc40dua3OEiSCLuvYPAggrt0xeR6?=
 =?us-ascii?Q?NqkRQPuzahqpsJ76ZDRZq2hUeigD+ympkfIfLJXHR7lyZ7tLoCo1vzFUg54f?=
 =?us-ascii?Q?jfu5lT2UdQl4bzxofHl8FJDp0eQosbrbAQDMeoidjK7M7Glf6UXRvaKw4tMP?=
 =?us-ascii?Q?KCDcpE0z7EoyUK6FZwr6SWll9CngTbvq4379owz46OcH9RlONLpgXFkn5tjB?=
 =?us-ascii?Q?13oLTsX9Yq8Kg3JjbOnlAL4LY2US7Gx7wQvbhX4KdAn7OrLyatGtUVOFAVvB?=
 =?us-ascii?Q?mgPxWYhUq8+YKfhCfxlxRZZzoA0s6lLmn5tgtkRjBw9GkbQ765bDSLEuWIUW?=
 =?us-ascii?Q?JygSdXMT2wiuEwSTrskeoI35/SfVZemBdGC7sO/+OJ6UoaLqTGiKpjtkBgsW?=
 =?us-ascii?Q?+HIZtl89taFczx4jrBrYuGXPnTa/hcY5YV3RNkZ3clRcX1lg5v8r220x9w8U?=
 =?us-ascii?Q?LcoiW/MV1P7uOmgX6FcSkFH067NWZQuD2+6i1eKNOjErGTcMZhvR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df6e169a-2761-46c5-9cf8-08df5a368123
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:03:45.2419
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NigbYbRvb+xOuuuYZSJrv30pxJia6NwvVoCLekyPI5clSp89oJkAH3gZAGYHJ2MfkQv1nbacoW6TT0T4IITVKfdwpPCtwhAI4cRiD8MlzUtI2t3WLCF4qGkI4MlHs8Z8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11011

On Thu, Dec 10, 2026 at 08:06:08PM +0000, Lee Jones wrote:
> aml_dma_probe() registers the DMA device with
> dmaenginem_async_device_register(), so dma_async_device_unregister() is
> deferred until devres release after aml_dma_remove() returns.  However,
> aml_dma_remove() destroys aml_dma->free_wq directly, causing
> aml_dma_free_desc() to queue work onto a destroyed workqueue when
> channels and descriptors are released during devres teardown, and early
> error returns in aml_dma_probe() also leak aml_dma->free_wq.
>
> Allocate aml_dma->free_wq with devm_alloc_ordered_workqueue() so it is
> destroyed on probe failure and after dmaenginem_async_device_register()
> unwinds on removal.
>
> Fixes: b84b5197e344 ("dmaengine: amlogic: Add general DMA driver for A9")
> Closes: https://sashiko.dev/#/bug/linux-c216084a-f89a-48d5-bdea-584522d1bdda
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/amlogic-dma.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/dma/amlogic-dma.c b/drivers/dma/amlogic-dma.c
> index 684121d13fca..791bd82743d3 100644
> --- a/drivers/dma/amlogic-dma.c
> +++ b/drivers/dma/amlogic-dma.c
> @@ -620,7 +620,7 @@ static int aml_dma_probe(struct platform_device *pdev)
>  	if (!aml_dma)
>  		return -ENOMEM;
>
> -	aml_dma->free_wq = alloc_ordered_workqueue("aml_dma_free", 0);
> +	aml_dma->free_wq = devm_alloc_ordered_workqueue(&pdev->dev, "aml_dma_free", 0);
>  	if (!aml_dma->free_wq)
>  		return -ENOMEM;
>
> @@ -712,7 +712,6 @@ static void aml_dma_remove(struct platform_device *pdev)
>  		if (aml_chan)
>  			tasklet_kill(&aml_chan->vchan.task);
>  	}
> -	destroy_workqueue(aml_dma->free_wq);
>  }
>
>  static const struct of_device_id aml_dma_ids[] = {
> --
> 2.56.1.987.g2ec0ab4260-goog
>
