Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289322;
	b=sziY+fy7ri8P0dU3lw1uLf4bTkhtbxSUkVP6jTwNRCtZj9ew8sGSB03DPKOPVSpb4jW2
	 qAYHeFPO0sJnyZGkd9qP01JkNJKJdPwXGVd7xBNuviy0nKH3PXdnW4KibiDBByuY3Wa5+
	 dj187Bxl+WtjnE795zqZXrRLnzqKubTcLQpXxBe8N7tIVzaIm+QDBIijmh9h9icY4BvFb
	 5dGa5FXE4v20HamQrTRYcf9hd+0IK3zpqg80jrN2LTiq/+scRFgaLMQREsQ1jXN8XR6Ga
	 g0gDUEmMrzsrkQ3Hqcs82FJGm9gkuAra+2n7MZsqwEbUPjjPVdADA0+dJo+5q8r2K8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289322;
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
	bh=fTV9r/mSTxPEsyZFqcZLA3DKYyP4pWcfli4t1uXJ258=;
	b=FeufGHQTNv6yKKX/CMRF1m5GCHxdHgKnr+Jki4Gk4ZFE49ulwoPcE3jlKJOW+Qics2Vw
	 2peHn5MOn5rFr7U9ym9ybexVOcZEolRIWeWroWomeN/7KOb0hyA69XUOjg5zOkOXtE3H7
	 4TiTdTQnd1w3kIZa1i0/aeXmiU0v8GBRzczPVeqIruBrtMIt+dFT1n/TNwEsvfV+9QuEz
	 YV1Y1edp2fz1XpcD9VcER8Ofr8GsCZewQXKlabmAKTJirUr2S2u6D5PYupqew7gQXTyC9
	 CEqmvNsAhMb6u+O6vfmrFnM1XtjK45pjEfGB2Cr4fzRWSlhwDaqy73cGfwwQW7aI3Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pfeU1x0V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.17
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010017.outbound.protection.outlook.com [52.101.84.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B9D606A31D;
	Mon, 14 Dec 2026 23:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pfeU1x0V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PFAhqWKaaNwPcF0RfD3c5ykZ5kzOv1uQW1m4FHi0uOqkuSznKh+5i4sYY9crxV6CFXkbLTobi5cuTLdDYL953tgPqoaUIKO7AqirIfcVWoLLa1eqwc+L1X1HnfNZsFEdTmZ+PuSzQKxnjh5MmSlA9qMkCnKdcyz9X4o///560NHmOtTyXXfHT3dgX2SbokUJ8L+z6JaAR/Viq3eibzs+9oETUQWqnlmzdYuJqr/BLVbfyw1w1qAZeHpJbCOi1q9+lMuXhqoJym+QFsxI/gG6eGggRKmIoKSgoPz/u6rGiJEtbkMfuesPlpJm/JAnAaTuha1/5mfelTpiSIRHQ+Vf+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fTV9r/mSTxPEsyZFqcZLA3DKYyP4pWcfli4t1uXJ258=;
 b=xkwk1kseuRvATVwLgVs/s5lgmlyypUHQoMNG1+pPgTyn7IA/vwTSNfjLVDbZk2yELCsNWzk5pH038A1uAZXqzFVOgn5e+SlrGCrdWDevBn4D8cfpwf8ldB8vxTJI7EYRUM1ssyR0rAtPBsfV8sxSmqK6DiElxGxtA1KKx2yImwVYNSePPH0Veu5OoDypr0sXI3lSf1R/19WP8veIXkf7fT7ywj4m/65tTXfTEiBN4odNjhKxfx8U5qpOGqm5yT5+SUpoDsbIUvLWmcnycWSTsrwsqITul3rcx7iaBxEfOHRoU37+293c4Pap+QJbUkLaYH14UsLK3HIlqBoHcOC7nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fTV9r/mSTxPEsyZFqcZLA3DKYyP4pWcfli4t1uXJ258=;
 b=pfeU1x0VKHHcLlAH43IwTL0D3TEpiOJzzBbD8LhufSI/I5LH3YMqhDc1LLeWMZXAzQbXHWM+1rKE3A1/GHyCjqszaEi1VI63YC3AzXpRt2kom1LEh2zqk28SpynDR6FJXRslE1e/jYXNvSUNZrvVByZdX1M1YtnICpV1cnpgDfgL/3CEw+J6kMquCidT6vJX9DournxSEEYeMajzScB5ImTglRfabEgY5aEmi3+4AUbeyGmr7aKKcqIXRFA7CXHlDyp0NoBwBQXYD99EBCBHrpTHpLc4TbcS1ZsuptTh/trcA36RHkFKdQyVCALhX6XaPYz9MtwwrQfjj8JfbNcoRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB9256.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 23:01:59 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:01:59 +0000
Date: Mon, 14 Dec 2026 18:01:53 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Gary R Hook <gary.hook@amd.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 04/11] dmaengine: ptdma: Unmap descriptor in
 pt_do_cleanup()
Message-ID: <ayB1YYWRk0REmTaD@lizhi-Precision-Tower-5810>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-5-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210200719.3541000-5-lee@kernel.org>
X-ClientProxiedBy: CPBP307CA0024.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB9256:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0933a73c-95b5-40a3-b839-6c0ab001bac2
request-id: 5b25864d-4d9f-4620-8b0e-08df5a3641c9
X-MS-Office365-Filtering-Correlation-Id: 5b25864d-4d9f-4620-8b0e-08df5a3641c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|7416014|376014|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Pr/6MZ4031rpkTOacAqGxifkGAH49fa7ivjjWCffZu1wk2bIygcz2wg+V9Ux/R7+43cBLWn9Vtar5/5D8H+r2jRg/hGlDh9wC4IJXEFQBRAMAHjQB9JDvf/ustMKs9pxhYoab+PSxzmanMpQrtFfhvE0Qpn5nImXw+ntVtZPSk7NSkEnrh4c5BHbXZWj2MRRup6XYyJAw+dFYsEiczqSTUyMORru0GtN7YDEgKJYESRxPAvdq4/HDtCJ1M/v+UnhgJ6ccJ6F2vM69MKM/lP+xMj4HlMoL+ozFwVj/AMRyBvV50pN2dZTHiZqUhng/+WjzaN2MLkKi6/7+aSQm1qFgNbP7BTOVYrdW1n9cpIC4joPrrkGK9gJCor3DncJZSxxF1HuzsjA3e/y8dQeihsIIFVBuyv8qYRPxnJLaVTMz7meXLqUzWuukyjANO4l0+f73zrw5smw5aa46swYRmrybsVBrVqhJdUBpUnuoo2GbSMrpdVln17r97FqH+n3+7pF3p13RceUnHUBzaUOy+TqIQOQFldZ/FKo7iyCkPwkoJYM7krwuBSks7Ura6ptVqQKjPWfuHyMwbbX3jdehw0gD8pPqOh9RQhT0+Qct2HdxZQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hwkb310/8wZh4oOT6J8wOuW+tpxnb9j7AtUbSo2D6+GKehYf2TP/UW7vNWmm?=
 =?us-ascii?Q?L28+ffhb/SQID7O+7wEFyPpwiHEjORmcIEjLh+8mImPdxvE0R2ngDFXtkoW8?=
 =?us-ascii?Q?XEfFfXqd+s00QbQqwxy3iDv71eTG9++MEFaZbY/Pw2Z7ZyJfjq3qc8x0cP9u?=
 =?us-ascii?Q?t4oeFj43wI02k2NbJw94sbV6FON414KH1kuXs0QrCVYj6dp8vgjU0JhGHyeo?=
 =?us-ascii?Q?Ywg+2t+1gfKlYTvjBY1IAT/GbJTuGAp03eJ4Bp4VmOa9etn0TtO9yuhtx0f2?=
 =?us-ascii?Q?lsJuecQgg8JQgdTksnRXTWx3FOxRsV7EhD75EcxRDpMkZ5nzdEHjtvuVpXje?=
 =?us-ascii?Q?SgSgH5/WKLafwhE2RB15g/qin3oCux++NiUxYi+zBrOdudgbpq++OEfLrB+A?=
 =?us-ascii?Q?f7m1zpdKPLbD9yNn3mbQlEbef+XjhafUJnee6CxDKZoAEUY9LXQR1drBN5fu?=
 =?us-ascii?Q?gXuvmu8W4JHDmLDl6S0daWB8moN982IxUD9m6CRvHHj7MyENoM4rEokMLLpr?=
 =?us-ascii?Q?XyV1kPTLq1t1DObI4T05PXLNNiZWlj3NtmPiOubWwntTdBTtw4bIjcwyR3Az?=
 =?us-ascii?Q?ULiyrV7IzfBBWrNwhZUs1l/qwvcEbdvY5AtY4SJVccxjcT5eva0NK93Eah4S?=
 =?us-ascii?Q?ZlopFIx+NrSVi/yJjHD9xPAoRIcGwncTDocEeSv5j2RofDtJ+UG9WQ4UMboI?=
 =?us-ascii?Q?hnh2wg1ZcHix3DV2Dq0r2UVaBKEIsY2djAcB2uzB9/3qWmbNofx3N5OIZsvN?=
 =?us-ascii?Q?t+I7fsjcEtqZDadwKpEO0vjZpnRoeQFXLmo8opzynLoJ2C7AtDLwEFddYzr0?=
 =?us-ascii?Q?xFLxfYy7mvaeVdF6pjoVtBL9auYQ/NHK8WwZ6+WWySp5CGHzTNjHxYL2OeFO?=
 =?us-ascii?Q?I/xW0xH/OgvoGZMVBA6P2T6YPn5FCTh2obsKQ2hvHAALDfisjaktwQmZ5sZS?=
 =?us-ascii?Q?6EWnwzeVyVq8GFqMUDYlDkF5y9qahtqpZmB7rFK/VQJyHQtC9t9vlWmrPyfs?=
 =?us-ascii?Q?2+lUatwA+IIc1WV/r5/RVtpOm7z/NhHA7ONIcoqkxjMpOVgSbcNU/dSFUCPs?=
 =?us-ascii?Q?Kma8x3R4BL7hM0hCX8VonXnl1Qas1DwN5hkoPFOPYQg2fwvdDkFIAtrJvpG+?=
 =?us-ascii?Q?JaY9WfcoFMKmYleK1Md55ZMYbnoFDcKEXV7Y6ZtkG/iYZy3U+YWtb/vdjpXp?=
 =?us-ascii?Q?YS9Cz08zYl88Hj4aZPsP0mtOWovAv9pEIfK9byhwkcGCs4idBULs9bjmB7GV?=
 =?us-ascii?Q?Q/sDwfCTFSH+S8Kxr22Ob3pQBgnos6Tvy8lBieliwrXCfJTCKMQdG0cJYEC5?=
 =?us-ascii?Q?BWti75GbCYLLN2n15+PzptlS0kGfunAeL2ytFZ0Mvgh1SS2bB8MV132dRGcj?=
 =?us-ascii?Q?h7nMTr2em90nFM+5uTR3U19fl9K32fXtugqcgQBDW7sA1ErO/3KG9hZG3+3o?=
 =?us-ascii?Q?pc7RQYEJP+owOWKbW/0QnIP5Kwzc2zB1+qJw3N62hyyw84eVDnScT9VLdUlO?=
 =?us-ascii?Q?VlkyEJDuTpCgH0Hkg8QNzL7qtRRbp9yY8slMaGH/TWsr27xT3cWL7w6XHPqc?=
 =?us-ascii?Q?lBMneE7eTDLD0JENVOvdQtrtCnZMK44Z8okLW2TSdRmTRUPJ8OsZ61zyUqtS?=
 =?us-ascii?Q?j5eANMDX+ALKEMhJ/rUWGZPM1Q6jjFrV1ka98EuIBb27Moe8TVk4bEqHTUyN?=
 =?us-ascii?Q?edC4UMXQ8tdbyyJl6s4Gzi6e+d72hekxUfGbQgRkmOe1EEuBIOuGsadNd8Ky?=
 =?us-ascii?Q?jLiddcrhr1YSBwM3E2E84zqghCG3WnuefWx682qUxfg7vKVOlSf/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b25864d-4d9f-4620-8b0e-08df5a3641c9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:01:58.9436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jMUpkkP5yYHdUPy0gwabokqRjrzNUsOl3YYOT4mdAXrD+m/aMWu9vQfkYqQV3mOJo4EdjsryxqRqROQfM4Ajv7gKMd6c3xcgMhLy31DtxcHoYlhQYWGFhvetGUObbd5J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9256

On Thu, Dec 10, 2026 at 08:06:06PM +0000, Lee Jones wrote:
> When descriptors are freed on abort via vchan_dma_desc_free_list(),
> pt_do_cleanup() frees the descriptor without calling
> dma_descriptor_unmap(), leaking any attached dmaengine_unmap_data and
> DMA mappings.
>
> Call dma_descriptor_unmap(&vd->tx) in pt_do_cleanup() before freeing the
> descriptor.
>
> Fixes: b0b4a6b10577 ("dmaengine: ptdma: register PTDMA controller as a DMA resource")
> Closes: https://sashiko.dev/#/bug/linux-58b8113b-167a-4398-9be2-c2f3cbf73358
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/amd/ptdma/ptdma-dmaengine.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/amd/ptdma/ptdma-dmaengine.c b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> index dc6ce4a3afa9..8e2bb6868158 100644
> --- a/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> +++ b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> @@ -91,6 +91,7 @@ static void pt_do_cleanup(struct virt_dma_desc *vd)
>  	struct pt_dma_desc *desc = to_pt_desc(vd);
>  	struct pt_device *pt = desc->pt;
>
> +	dma_descriptor_unmap(&vd->tx);
>  	kmem_cache_free(pt->dma_desc_cache, desc);
>  }
>
> --
> 2.56.1.987.g2ec0ab4260-goog
>
