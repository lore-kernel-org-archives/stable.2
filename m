Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661286;
	b=ht9O3zWbyeapo9FDUDuiYkUhw18RM1mhccbF52cKXwwikAMlwlYYbwWzY79eMCXLgX6q
	 ZVdk+/um9OEJUPygL/5vwWKliXwBqTSL+okqZLU3EJL7Fc81hptZ6h2gEBMhDUzqcty64
	 1MmncP4pgOOTE7lkcI3bJVCkJTjeOaJRvF+u70b0Odpor8plsV5NbtlmQcC95QyH89vCY
	 w+xiJfHjog0yDrW49SPlsYc3ymTMhTYvQ92LlOPVDnVOAMs40B7wlRkK+ggajhGV1IFol
	 8uJ8qxj9uC9FSrE7gYOsk+zTgqzdJbLiNiUQ4sK5StWuB8MygISnhXczZb8+3Ndc3Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661286;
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
	bh=WcqSTxU0mDfG0L716OOwm7Au7VobvgO05bbJrqI1lAk=;
	b=QCnOV9lKzaMf2QO3bi8CrfZi+Gc+d7xpl/HNNuZkPIOcPerU47NYMB4itj0pRkT7UHjX
	 gVEvktS5ZLgcESd9gM7CfJRATQl138sayrBktq9dbr6UtAlUiqTGogV9pxowva5hxIjEX
	 MjSxvBQi0NTEdxJ/H5lgl4NIr9Lws45o4/8TQWA+NhGwcd8Wb1dIGEMgu8RRxkCTOo1xb
	 dfjn9EtbZ+Nz3w+W8V5enNHY2AUaRwYjErGSHV2pSMerPjmNFvlZKfiwk7s26PRtd1zXk
	 ZeEK9ZoWF07gNXVa4z5JFPP7k1hPWe+IOfrsIOCcvSAZpDNCLduaO8YUOB0iB2zypzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SDM8AC94;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.23
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013023.outbound.protection.outlook.com [40.107.159.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9C3606A31F;
	Mon,  7 Dec 2026 16:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SDM8AC94
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XFWh9X8561imv/MyOswetY+i39Kq87Y4kto/sELbu/V29DtE1aoP6Ues0W4z8SId1H/+5g5VHxi0oZx8A0nKLotd8F73wFjKbVxAUlfAErtlgSPNdpFvIaS1L2N3Sxy+UaKctdzhpEetGDgXEUuqierzSPtonAtDg3XjO3dABKL4dwHchmJshTPnUdzy3p/jjNuG/dB7kpoZh5RMqFt7/nL2K3KKr3Y2dP1fUStFHXOGcGFW8i6zCnq7U1c5jQTkD0Yb3cBxNG3DEVTCF6sufZH4E62WSmU4YNtyw6FP0ei2DXTFNqUSO+UNKNh9GpOnaj9am99BKwXjlMKgxMWjoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WcqSTxU0mDfG0L716OOwm7Au7VobvgO05bbJrqI1lAk=;
 b=nhH9WCiUPsRFnPdcWWKzwLPUviNC7H9/4C1af+GWs8qNAJvYuwua6otn4eajn5s1upi9EHiB1rwgt3uELpUxCX+DhqUyKMI03qs8xxgjmei0cQ7vSiN8gW0g8eQFyQLDX0StFZc/RaFKY4uTKEd/Egqq5OpAiGRd4wS6QDRDHLPZWpAAakmDcArZm5QZpP426Fq2MnRp7nopPACXB8KJBZ1YcELDOkAt/6103k2TjJKG1TWBp6q3Xzrv2/qwER2gVDGEW2rYqeyuh4ObRP0Of3oLYu2mVARC2u0xeTyku8qlMZiAH2Ha+kN7WiO5AXPadYhxO2iEeWwZpS4cf4o8Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WcqSTxU0mDfG0L716OOwm7Au7VobvgO05bbJrqI1lAk=;
 b=SDM8AC94hC0s4pMOBH/Ba8/bf5a74If2hc1YSp6Thwqb1nXFuXf5c3QDVPbnskEfTm/vsJ1SfWb0YXUG76p1ROg85AMquS9r0l169GtQBj2+y8wiDsSx/FA7eDAsOqT8Gn0BE9xHD2gAQR1bDY+EaakNNMRIUs6bybbkuzuoD3aikhPj0luDuK/17I3i/ECAl6puOWiuSYgVm5UzyeWXwAJGN8Df/z0+fZqy0/2bZknxNliU6zl3fY1kZ57PWiE/DvLgrYwNafzhWJf3lukXEQGt4bBup2T4dnSglITkqiwFYWAC8Q/xpCBjEQaWKoYBDAESuF2q+8P2+siGcKQiqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB9245.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 16:34:42 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:34:42 +0000
Date: Mon, 7 Dec 2026 10:34:32 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 3/3] i2c: imx: return -ENXIO at once when a DMA write
 is not acknowledged
Message-ID: <axbgGIYbzjqMys8T@SMW015318>
References: <20261119134225.265242-1-mehmet.fide@gmail.com>
 <20261119134225.265242-4-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119134225.265242-4-mehmet.fide@gmail.com>
X-ClientProxiedBy: PH7P220CA0109.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB9245:EE_
X-MS-PublicTrafficType: Email
client-request-id: df0d9432-8d3d-4fea-a429-847640f4bd52
request-id: 34ad00f9-aa9e-4148-6ea9-08df547ffec9
X-MS-Office365-Filtering-Correlation-Id: 34ad00f9-aa9e-4148-6ea9-08df547ffec9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|4143699003|11063799006|261009221227099003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Nz9eiUTKAUyAV1tDsKS+DGC1HuVSBohR9woDiHqpIfbpZj4+GV3c7KwJ7HXq5azMnqk/w4hXR5l0utCiwuXQ2aGviI9HA7qEoY1gimpaCiXl+BA73L16IdGyCIW7HODeDf4cN9eZFuNSVnCzV5eMIjAr4zA5oj/xnaK2TCtZL6LGOMox5e8abwK7c9KJ2okhjkDjCSujMjRJbbi4GiYw1AIRxTXxh8gtW7CZ44aOrVDzFdXYUp7yEs7lR67n4+9MJAsT1pkCNo7bKpPnY2r23U06h76dAepYIuljEHODoI/oj5B6/6GNhCpUFFp8XP0Ihhn7/aXDuPsuTT8G4YEekANPI8FcA+2hpMsjm8mUuVGQhONvycaAXLalMXlR8CWi08WfnawxKfmUogHh8pQxwT0onHFHWZlVr/Qt+Jf1FQP/pd875WSFTPOZw+osroHpUcx8bUe4nK9NdfrPCtiABiefM0EB372sVkdhh2pbvk0lYtnIljEDPPWO/5hZkZ7JqNcp1oqYADihtY7W6A4O5eGLfmliU9DmIpNyE3D1dTpk7Eozz8LWU+wbVxx8Ri5z+PBoxtxtZ+bpVs7gzoYnaNegQ4ZKMBTQGDJaeX6U7FZvYIHEr38MmPZc1rfY1p/gvm+BvYfm/LYl5b2zgbbeWgv1NteJ1BlnT2/WFktCkMY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(4143699003)(11063799006)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HZBP1HndaXFFfa8mpzHB0pqUks5isZpdVKy8Imcf88EFEDIH9aeGlMpg20lK?=
 =?us-ascii?Q?6Pjv8l2ivFN9k1ylwWIUyjWAAgkw+HfPvt8SUEI5oAd/fDDOMjbrhwYVexXo?=
 =?us-ascii?Q?5WUXc9KMkiBq/lZGDWdn6AgZ0481zKEHAOje/5DztSziZ9FydUM/CyW2LRus?=
 =?us-ascii?Q?mBeq5F5vx0fn7NdLLHklfKS/Qs+jERDp/KFKsUvt3QVdw8ZFz2ikg9NvC0d0?=
 =?us-ascii?Q?7twsspDgR5P/4ut86cVmPh2F5my/3lX85QtrMV9UrhzgNbshRKp4DnBu5Way?=
 =?us-ascii?Q?neAjKu7f+d2C3T2FbuQf03ZqoHiFXy1ODNYlz3p/jtd890QD3Dhb0xpDRXkb?=
 =?us-ascii?Q?7eV0YpP8B9Hm85krpkuDPRJBjujPUDfEWRlkJCxQW9f8mol7szOw/DMlEbrC?=
 =?us-ascii?Q?kQRwK3kR0a8lnuDlawU6UPvPDfedQzLVAjwv+LvtUquDeLzCGBSf2o5Miziq?=
 =?us-ascii?Q?tMlLyo88cdGFCec4lhggdYOtbbGHWU0YTdgynV3mURgHa6aKdGpiUCng7vAW?=
 =?us-ascii?Q?X2q8K+BoxYbgQ4gTd8fJ1f+A9WGL3Wscepk36YnftXJtg0kAc43hmHhsNSBM?=
 =?us-ascii?Q?oXd3OzhPp+l2THntmx3lKIEJl3qF98MnxO7g84T4YbHl+AFDWThtlKDtprLS?=
 =?us-ascii?Q?MO5+aHP2MymBsKrIOqlDaM5wFxBX6/dV06/ZqsAQzq/qpZqYyjrHAy8Y0o0q?=
 =?us-ascii?Q?W+ut1djounLy3r/fKDy9xBri7kUQ6rXIaNINJ0rCxDIR8Snt7cogd5316Urm?=
 =?us-ascii?Q?hvfQwLgWKD5tdwraPHnyXFnzyQKimUX1mJdMaYRHRxL44ofw5a/Z0AyCv7JJ?=
 =?us-ascii?Q?SaGgRMcDBUXuUXp2HpxpZwl7rPaWUjli0AAn4/WdKSKO+JBohA6+P1qPdxzX?=
 =?us-ascii?Q?IVyCNQVTuKVsLaML7bZSWjuAI64Ir3o2QeKbmEGMIVPxZkZ60uL+BQb/D9xv?=
 =?us-ascii?Q?T54XS1i0AU4eNeYSWP9uRku2nDmDNkOoKmlX8FpgyVqV/VajcnixTPbrYZ0c?=
 =?us-ascii?Q?4ydlMBNj8st4YkRSMlTAD4VKv0jeqJZQV+yr7WFDmb5AlIMVCYd4+34kQ5rR?=
 =?us-ascii?Q?Gtzjv4OTvCDJK8cmiX2V3jJYV5jSoIPqRiRcUd6D4For56G8m5o88ioqwF6H?=
 =?us-ascii?Q?h38yrihktj8CEoMP85uwWj2YqYlLy4l5ZJfAT1PkGekrktH1Inmc0aQwelrK?=
 =?us-ascii?Q?4io3nBdp7VBJsU7OzjA5h90M7Idrmoz6l86il38a2pRaIkTEVorrktOxvWNR?=
 =?us-ascii?Q?+5qYFGFjDbWbWFgmBnYS0E+0dEcv6PfGe4M+HRrI1zyQd0QfjwftwGKPrqH8?=
 =?us-ascii?Q?F3TNCiChn9sEYlubEJT6rVv0wNy2CU3HijW5f8qz+zGJt5I5qy8qcIxle2cA?=
 =?us-ascii?Q?15xJ+C6Sxsk8az+H/yna/hMHpeoPB/CTofIRh0qHfUf9e0twiwJGR4Mrx8S2?=
 =?us-ascii?Q?z61qqpjtBFIjAjfM7GBPUwdtf43ssSyVTvwtH3SWaP+/Yy6gMcWLyl1Xm2Oe?=
 =?us-ascii?Q?uu6EObJAM30/Hi+I5F34jy0CT3Vj+HQMnDSsaB93cqReKOVzrGG76BAvk2ZB?=
 =?us-ascii?Q?MIYAehd80NGHb5ZMKNGlxx1WI3vviupsg7aEOlkBmfoOFBiOnVsxNLpWXxXM?=
 =?us-ascii?Q?34YOITfjxQijNb5k4Oqx51V7DQ0jgg+UWef3eG73yjC+5Ra76Nb+RpG9n000?=
 =?us-ascii?Q?lar2w37E2Q4+5tAvQC+fayzFw3uX5DJD29rz8O1D1684HzHIdVudntCVlO+q?=
 =?us-ascii?Q?tjfWJQIUs/tXP3EbcOm2t8iCaGZCVmQgVt4nCH8VwiRDopn+8is6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34ad00f9-aa9e-4148-6ea9-08df547ffec9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:34:42.3411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: leHKqZ2YgKT+vF9/kdKSaj3S48atJvSii98v12tlMkuvWlABA0ycX5Jnm+AJNyNojwntPjSvAUCBmYrwervIh5IntMVzW4zG2G7PxHJkgYEj8qoPh0wRFgvyBqnZigZO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9245

On Thu, Nov 19, 2026 at 02:42:25PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>
> When a byte of a DMA write is not acknowledged the controller raises its
> interrupt and no DMA request, so i2c_imx_dma_write() blocks for
> DMA_TIMEOUT (1 s) and returns -ETIMEDOUT, where the interrupt driven
> write returns -ENXIO.
>
> Let the interrupt handler end the wait when it sees a missing
> acknowledge during a DMA write, and return -ENXIO. The last byte the DMA
> writes is still on the bus when its completion arrives: look at its
> acknowledge once the byte is out, before the final byte is sent.
>
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-imx.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index fbfabceb29ac..06b082c677a3 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -480,6 +480,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
>  	if (!wait_for_completion_timeout(&dma->cmd_complete,
>  					 msecs_to_jiffies(DMA_TIMEOUT)))
>  		result = -ETIMEDOUT;
> +	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
> +		 (i2c_imx->i2csr & I2SR_RXAK))
> +		result = -ENXIO;
>
>  	if (result)
>  		dmaengine_terminate_sync(dma->chan_using);
> @@ -1123,6 +1126,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
>  	switch (i2c_imx->state) {
>  	case IMX_I2C_STATE_DMA:
>  		i2c_imx->i2csr = status;
> +		if ((status & I2SR_RXAK) &&
> +		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
> +			complete(&i2c_imx->dma->cmd_complete);
>  		wake_up(&i2c_imx->queue);
>  		break;
>
> @@ -1248,6 +1254,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
>  		schedule();
>  	}
>
> +	if (temp & I2SR_RXAK)
> +		return -ENXIO;
> +
>  	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
>  	temp &= ~I2CR_DMAEN;
>  	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
> --
> 2.56.0
>
>
