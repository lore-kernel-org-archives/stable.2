Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270483;
	b=KpjGlLjjKGeRIzZRrQRuggdA3hVxvMZyeGLJeC2jIp0AHjCSZNl8epypekT3jPOTx1ul
	 rCONemvZVavaDDceavaFBBcXjyT73EExL+0foNltG1phvQ1DhkMO7y7LayNSOrUsPPt8s
	 P0dkK1PcOIh7AjOyzSxg/j20UCwbbJJ6CR7OrNf5XeIB0uF+c6fCsj2sunWXln0OqlVcl
	 1ZhT7NGKEdyv1KMxMnH3d2Q1OBvtcMWQJxEj9XkkEF084cqjHkZRpt5Wf3bs+gCoQojqI
	 JVhns6s2nyX3vSsYNIN2dEui+m3JuoQkDJKveNw563AdfAvi4VtTfWXsCj72T/jvfNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270483;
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
	bh=iFrPUgdoBYLbCaodC+F0wCwekis/mimDYE2+8caxl4w=;
	b=dk7BfaLAfibwNJd9O3EZ4nh88vG7HG4Z9xYcXnrWZdUitT2cr5o0DXUfzkxO/NoZw6UF
	 g4V+b0E2WjNdlr6uDFiysAsk6Nj0ixAm92qopeZ0z4DA5t03TD96sscaccg2R79uGFgMD
	 h+bYPp2jof5vofzgFkH5Ov/38Ejw5HJtmWXmuMkMKwin+VOrbsoLtiHPKvQnkgd/655R4
	 Yq9E5xjoat/4R5f9uSvXs0exvZz9DMS0S5fnkaVxUZ4TiehuAlpmBxXE+ctjsmxZArh/S
	 a8Zlbl1xdUhgyQutCPVYV9mNbJm/04+r6gjk0ahPQXgHaS1svnQk7bZOtCGWYrsuARg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nWbkk+Yp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013045.outbound.protection.outlook.com [40.107.159.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4911E606A31D;
	Mon, 14 Dec 2026 17:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4911E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nWbkk+Yp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZegXaJV5xpZDRxGBO99bMDDnstElt3iABb4+biZTmTduTbvBvl79XISEtMJWDzgJjXwb0kyK/jTFoEdCCc73EF/KyYZgTywExCK5QlcmaPdWRERGowdciCkPCtGN5HPx55teH34lPkC5IEO+QC9nUiOIT0gTkNcb96jk5UFHbFn/dIHxmCXutX7LrbmsROVT/E5nggZUz6VguBGEiyDRPqURKteY4hI/491zWc4YI+/HZkVKEEOGCn2lNzA7HUNEnVK49X2mWiP1GqXz68ZkyrU6z0Cog7tUs8tFSaQccuwh+CM6pk72gVSTJXCsLUc+g4DMlvsYfQQCVNefoR345A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iFrPUgdoBYLbCaodC+F0wCwekis/mimDYE2+8caxl4w=;
 b=CtMoZBEcEAPBnbPG0yq2AauyzF3Zt6DJW4/EQ7tRz06F/mD9NAuekZQ2/06PatOMt4oSdrYRVyjO/Cd34DHr0fc/whdIZEzWGS/6tGoJQq+yv0md+TTLKpw6ViPqhpEOPCNelWQBlDyp7TJaT7l2u5h10t4TbnrYYj1Eq8+ztSPYiMhWMIZ6diWdslEvWCn7XOXZ4/8WjpttFUf7mvh89fzaz3gifEJxtgGNr55DUeAvndj6I7005c6Rr6zv5XVeNnPFNt0UA06viZHgCiCGRk/chw4VBZAFH8+3pmiobcG375Tj1lXjoR1w3TYL0wwQtp29N3woyjAA81NgTnlNWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iFrPUgdoBYLbCaodC+F0wCwekis/mimDYE2+8caxl4w=;
 b=nWbkk+YpXIFITsOrwjSCwJjC25PVIcIl4IAIzQFVKrN63SF7/MpE7j0QOFg4TvEETHQLJOaZoPrBC3t4QtxFhPNzgCsxZ+veTwEUW0lUSteRiHHHNJsGgO586KINE97t9d9QbojoSe/tmBtd1TF1JaVquGqEC6Oao2FRd3Keu+FcDsdLRwr8EIoo4ME+2COihMBX8qKoL+5Jl53DMbuPxDNzm69htPpzw7tqhCUb6TmvOcSlY8zH6u2j17wmqEW1L/ElfVFV/TTVe6G2ntPPHBC+kxkObI7O0PT7W6VNI3fBG2MvmH6VEY5G13w1S44EVGEyKO48ksAdk4ar6bvTHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI9PR04MB574041.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:47:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:47:58 +0000
Date: Mon, 14 Dec 2026 11:47:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, linux-amlogic@lists.infradead.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 4/9] dmaengine: amlogic: Destroy free_wq after devres
 DMA device unregistration
Message-ID: <ayArxZUeXGuIlh6A@SMW015318>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-5-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165545.3432049-5-lee@kernel.org>
X-ClientProxiedBy: PH0PR07CA0042.namprd07.prod.outlook.com
 (2603:10b6:510:e::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI9PR04MB574041:EE_
X-MS-PublicTrafficType: Email
client-request-id: f64fc4ee-88dc-4445-a2cb-8eb807ef3897
request-id: 4b961af7-1d87-4221-6940-08df5a0a63a8
X-MS-Office365-Filtering-Correlation-Id: 4b961af7-1d87-4221-6940-08df5a0a63a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	UXWR1Xn3vF/AnAn8Qlj/SXK/2jyLsj0GZnRXggsYtaQQvkZGAIOGl0dU89DZzhMKQXuS0oKJJMZTXHuFHL3efrkkI5/fKH2y8rTEoqwni5WTrTAR9twUGjxhN/iEjPevCbJPsRWHPMNEzR7SChfc+O2bRbheUGsx3XX5PDNL/CRaiSVaQsGw0Y6m0+8LUggjdHQXcEORUC8/cnwY1PvMgxBIAlLnEnkaHvy5GdzSIqUjhc70NUCNRcCNQOdLKWzgLD1LOmDAve/ZU/pgBkxJSqQKSGkLPUrP8EKO0PPiyBOFEeldagT+Cg0f7VBtYHvTj29PBBv65hgb0/vvr8Ubo7k6rUaOZfoOlutjBeNAMuWXOIwL4ke4tU23K2iHiZQFlAL4S7J7aTPCwXJFPySmw6K+vPa8HphE8IBrT0PJnP773tgyT6ZYnaGTjf5mqtg7+GK2uUeBWdb/7PlHMV+qtXH7Ifx8EpCFK7t+25/XVrcu9x2pnx/Mw+WKkxR698ANXXQHG5sUtXVUUDOOl6tHwBy2X5axIeuC2MEk68MLPxGPpCcOdz3hiPNLVhRVHafUgYrBBO38GNpG1A9HuM/wCmH+3+NkV/UiNaD1qZMRULA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?J4WaTwD6AYjs0lllRHvIYB0goYhDm4v4mrmZMC7S2ot0YBLZGvd3QGTK0Qpv?=
 =?us-ascii?Q?uDRhdMkNbI2eONJrtaQjsFisGpHkghWgoAMG80NsJ5o0NlZDR509qEKXlb3r?=
 =?us-ascii?Q?i4oiqfYx93eaHNncj+LaIEuvguNVsH984kk/oBBwUzoCWcuhrsgr3KgJt+LC?=
 =?us-ascii?Q?eLe5IO/7VaqDkNjgdHGShkRQI451WepEouVG8p4Y/sej0QndTYJkZgEYBsuw?=
 =?us-ascii?Q?6svgBSKGz3lWUoDa5f3El4+AjYsV5a7C6kT6mn8ROXI0vDDJHpwq6EpkAj+T?=
 =?us-ascii?Q?v5D/0Pt0pdvq8fHTLrjHyqf4SPgPla6eJoDlaaWeTlUku1sQd9zVIaW6s/83?=
 =?us-ascii?Q?yFAlkOxMuyUC89zNfhv74LoUYhBo0WkXSqYHmlyfRJHCMRM+XGk3E3dX6O5u?=
 =?us-ascii?Q?ivOpmow058PpOhiCYIZD8wt5O5QTXDqseVTnmasJlAILC3qdGqgmqAP4Uo/3?=
 =?us-ascii?Q?N80P4aaGUbZcQ9pzSKnZ+o+qAX7xw6Zu/o3XZ7TjPnD0q8ZAf7jFGw1y6ow2?=
 =?us-ascii?Q?vZhqbo6TNfR+kTsjhuehFVYT+ShJrCU6sKXp+jak/v52N1swCeFAzRtv0HO5?=
 =?us-ascii?Q?lX/64lKI6RMeRCTiybzPpL7qgAVA493t+0rMKGociTIRVlQqsMraGFRiA4gP?=
 =?us-ascii?Q?t5w+UxNdvzCXbVxYlCyeF0mLl1BuErMoYPJxhJM77FVdozVZEgdnUhBPiFcU?=
 =?us-ascii?Q?LM1boCZYezfcoFaHBWMiRNxGYr+WsgH+Pj7Yr8728CMIlAMWaGHnlsbGb7Td?=
 =?us-ascii?Q?WhF0f4JLLgqu4vWD3gUujiMJdRkg/idEtZf7hLJSOKYVcKba6SIxq3qEd+Nd?=
 =?us-ascii?Q?pS8T4TTTPTjMEdhSBsxrkE0rNHdn11LTlklaeu1WgrCnVb3AdWYRjvUA3gaN?=
 =?us-ascii?Q?UCG7VWmGedBQbH9wha8Pzetc8ZPsvN4JLGCAQDHl3e4yXVyyjyhXq5819jCb?=
 =?us-ascii?Q?LUeXDwIBFSYrzyT0rEVQPrkp5baDbKbE5vVTa6cN+5lS4B2RgbikKOB+ebJv?=
 =?us-ascii?Q?t4o8mEbX+Aue9+7ReZvCib5YyafvDlRY2CQMYyuxTCVl6LdgqLSWJsx9w/jz?=
 =?us-ascii?Q?AeiMF+VZzIscMEWCl1EcDEgXKVlTWVMychXfsf0xE9h9Ba9XfWoTA8RH47OJ?=
 =?us-ascii?Q?QPUMiJev/Zn1XoilB3z7vDoEGzdKLEhyyJK8IaRH9XXzx4oSxbPl9/BRBSzV?=
 =?us-ascii?Q?H6Yws+RY9gK975CfNMl/5Deeu+g79BijrA70nEcDzRX6kooDSJbdV16qRJxk?=
 =?us-ascii?Q?OH2JM1j2a0ojEMWbvuMXdtAJiM7XEOlSlfgJD2WTmnQEX14QPhsaJ+oefzLK?=
 =?us-ascii?Q?VSBJ8c6Tl5NEZUWM3YeV7pmAJxXCmeExJhdSWxZWjgEZ5iSiZv3Hef1MGpmJ?=
 =?us-ascii?Q?aSiKFjDY3VsqFchAu6zl5shMja1pejlafzON/HH3paphN/TKaNIKut9PkQS1?=
 =?us-ascii?Q?qFbD+RFacSYMAxiOd0/3G0McusgJzyJXPFevjvdt2Za4w7zEAvlgoPGuZ6F0?=
 =?us-ascii?Q?Oh+Dc5Fo2bVjZD5NZBk60wM4o4BrEZaXZLys0sPeJa6ovbeRGohoJC3OXAMp?=
 =?us-ascii?Q?2ntwgajMuaegHkLeqN8KEx1RTRLsj5XBqIFz+eL3nW9Dygvnf0d56cRRh6Kc?=
 =?us-ascii?Q?6dEG/aH/jtebFE6GkxTT2WaHSALI4uf97rGNN696tEUM82y614mInYniRCkt?=
 =?us-ascii?Q?DHj/h+b/Aouj5aKSCUdFZXoexCAQyialwioPakf3MADC/JOBGQfFQPFz4m5P?=
 =?us-ascii?Q?h3FGJDzXwxYaotPE0sqPq9BPyZHmfMboTH1RqhgHA9frki4+AMye?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b961af7-1d87-4221-6940-08df5a0a63a8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:47:57.9983
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4zjL8FSrh98YRsZZpAr330DpmQqAqvwgX2vA1q5U+jZxXjNqlC4bxuI2RDwioDIDecZILFeRRJV25ZwGYEwKEDKmlGFFkEp+cY9BeCVgXnfRFVLJzp0KeopzN3KqmKPq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB574041

On Sun, Dec 13, 2026 at 04:54:44PM +0000, Lee Jones wrote:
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

>
> v2 => v3:
>  - Rebase onto latest linux-next (no functional change)
>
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
