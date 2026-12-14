Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270433;
	b=pMgESjiddi29VB4ms3sGyiiiIOCfVNoRSiDe+yQphWyjCuaIcyQB9u41u/rTICeoH4mO
	 b5XAL01eHPTf9ff3cKDP9MJM4cLBY+Ytn+6Wajg4ioAuEBAUtRr5QqQ6KAYEkMDDrkWLI
	 20t7dI8SnZIJzk4DUURsEsUI0Ebk0DVZjZgjqHYTpgCpaxjlzysa0E25QsReU4hbBkQXN
	 vEmZTKtfmul8BXcZfnFmYiqZud8bbKbWDji6muGdxdWcXhLIxc0pxmfZgv9n+3nDn+e7X
	 sHR3zdVIjH22p0JYPXRNrDgb2nWgcBg+NpU6R96VqqScwNA/2t6ubFoT9nQcKEodACA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270433;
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
	bh=7zOwqd+Bc6nZWkKKy7vAVB1SOKFn23J0A15Bdjlhy5o=;
	b=1jJk1rFwtEOvOqbXcFnZdwngGR+58rcbc+8t1iBzXEJ2CS1Qd//5Yrqbd6E/P0nvG9cb
	 LM3IdMYo5nJYwOAb0yOwy79BzZCo2yxVvEs+mY6skQvwNXniuSPrCtbKuybjWqcEo9r4P
	 YC7WUxZiobkNoeNII6sJEYh+eG8wRltgvOIOIe3HJ4+FRmHbo4c9x26kdWtkIJ/neZMSp
	 HZdu4nmW83mfUsXMI+vYSY2Wvs3dHnuA7EJWHny89WAOEknGMYBaC15GoVhFSiIvsrxDr
	 wpiQ4H7/wSTa8h9G1LFA4sBqY6oW5iQSwk4pRcEDeKZLwML6TvdMN7azeo3s+KAUY7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="oe/Id8+L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.8
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010008.outbound.protection.outlook.com [52.101.69.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC916606A31D;
	Mon, 14 Dec 2026 17:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC916606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oe/Id8+L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lkokGokh6D+7gl9Llpo2JK/gyIFLw6B09HqkBfS0Bq94NTzI3Ex9fm/4C95DXKhzYHRhCgNRIQ5S3dmuaeO3o+eD6vJijyU/Ws2UnC/+u+AG9yNZcQIzlyg6f1RBDZDKukk/MjNyCN8AcFKMOv/4fDKUHGjLLEGiNRCY+rEmo4FYGLP9om5GYe4B1vPsAtlcGcQsoItGUhBFkvhmKy0Vm1KJu2qo3JwQnyBYg9k0aOygwApItXgGXbQLcjHf2ZKQ15Kv529NtHdtFGydnzSLzRLv1E7rTNal3ROxD22tY7xu5qSk8yxbRMTjkX9Q6wDubunBm679Xrq9+IlfwncO9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7zOwqd+Bc6nZWkKKy7vAVB1SOKFn23J0A15Bdjlhy5o=;
 b=o61jzt0cjxX3bXTIy0HjE17p2FZ1igHmYABrOkjHeR26QZ/I4k0eZB4Wz73e/pZCxuXTk3WVEI925UisgwghEDsJu70sdcczmaS4skmqbmGtOBAvWFosk0qyKT5dlCXQ4gfwQW4fSpsPYYzwNfUHl+MjDogfICt9Ezrhubt8N3npPLpDwrOOJpcrQqf30NfxLbi2iyoTU15tvSf2Y+vDYNjKAQftdBJMDasUSKEUc8bytlO0bEaykUK0/oc9gW1RXmNoDxBiiShSj1dMK5xaxZyQM/uTRHek7qTlTWHX3bCKcCpk4+Seybp9S1k7SQYAj7kZVAYnXIiq6olVwsu7kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7zOwqd+Bc6nZWkKKy7vAVB1SOKFn23J0A15Bdjlhy5o=;
 b=oe/Id8+LFcsY55lNP6sXcVsulUjIQdK8mPQT9X+pD17BSSyGkbTCygOcYFMIyay2eeSnCYU7z2dVyDTCQKGPSGEu9vh/NJPCoTCs+JUDpcj0nLcXk5q8JnpF8JZOLrCRMeHiRRhtXeJc6uA9mU9DExh2UZhsk+/CtZpmfdW4em2PWT1yzK2c8w15Rq1WuaWeWh7aW/dH2nxxiF64q3+Buqt9s/xv+JR7kYxRYLbdRaad3arfTKP3s79H6FjsaTmjwLToAfM+AQm80MgzZASZQEV7eMhq3O/J49uh5ZiFPlgVVCiVAL1sm3aylK+2fDr1rb/AMrd67HM3vSGLTTJp2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7251.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:47:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:47:09 +0000
Date: Mon, 14 Dec 2026 11:47:00 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Gary R Hook <gary.hook@amd.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 3/9] dmaengine: ptdma: Remove completed descriptor
 under vc.lock in pt_cmd_callback_work()
Message-ID: <ayArlFv06PY1nrn7@SMW015318>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-4-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165545.3432049-4-lee@kernel.org>
X-ClientProxiedBy: PH8PR20CA0002.namprd20.prod.outlook.com
 (2603:10b6:510:23c::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7251:EE_
X-MS-PublicTrafficType: Email
client-request-id: 573bd9bf-746c-4dad-8d68-fc38e62fad0a
request-id: a02868cf-adc5-4698-1b7c-08df5a0a4691
X-MS-Office365-Filtering-Correlation-Id: a02868cf-adc5-4698-1b7c-08df5a0a4691
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|19092799006|7416014|22082099003|18002099003|6133799003|56012099006|5023799004|11063799006|4143699003|10067099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	p1l99AzHn7bXKeNs/ZJZCPFhnwL2OqT6MV+DOp+qql6SBAVD3gMMguPkhFTM+4A6nRDh4Vm0ctJbyAi2yukNvatpHzjpFd4SSGhWR1D5Xwc/MvDByEO+OqbINZgvnKVQE4i3RJJgS5+QtqJ8NFUlahEQ0z+/tMxRW22jDdg2aFDdtYeMiWAKcL3XZBlhoVn47v2gKPl6iO2jplMIitj6A8Mf8THY8ijKru5n8BYgFVbOp1C/v87ggV4lV9vfWMNW8+KOvKkuwn0nqyJ5XSg5/DE2r7GJOQ7X8awqJZc3XN4MNSANyh8agp42CCwumBGPJraNFWp1TQpAu1uqTn6YdMZZj7IYDUypufocaXt9IkIQlXlA+cOlN7HOkBHBHjtfFh4TnzhlmfJLS20QhuuEoez9Jdsg1YSvB5jg76UtiFQxOZtWlRKnzP3wTzR0YdSSzfQNw+itqz0/iXmXX/OgQJGexdBuXOH8SXAPuAKQM46Z2e5TSRiG2dIMDjMrUE39iV9LpTmbq+zMTJkAC+kBxdYwD+SvJgXCU0zpyLZSB3QYVkPeWJ9fmHRtGeXNiDhKyQTbJLmCd7JqLdgLsR50m0cGa+CLMjXHarp7JFmw1ac=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(7416014)(22082099003)(18002099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xxMDnEa5Dp4bRfVG44f/CFww2pHns+vDhyx+ZiCHQM209HMvNmhu6kZOYAzb?=
 =?us-ascii?Q?HZsu0hPDTZPil1m7kvfI3KGTzmJ2PONEV3O/0O6c/0gE2VRFcA0eRJyP6mzL?=
 =?us-ascii?Q?1alOn/cOzrZsqHTDU5NbitX0Djt/H0RikR1H7+jxPi5UVm4BysNJfAjgVwhv?=
 =?us-ascii?Q?QL42LSxFp4jXlktRS2lhVEfvyzqYH81yapzVah9G1pBb3XZI/aCYBLhYpBEY?=
 =?us-ascii?Q?JwH4kDTEEcp/ARa+hsywXCW/OecUDYxgZRbqolDjJtV+F6Y9yowzDqFD2HL8?=
 =?us-ascii?Q?tF5bJF4oF9hei9Z6URvWax90Eo/toFsKCR0N+sVp1Al7nfSVtcrQDf/qRf+a?=
 =?us-ascii?Q?4Iedumrsr6QiZ8NaNKHsJpfLPUuPOlYimxfUVZXwKYk38CCeHF4foodnbjxp?=
 =?us-ascii?Q?PKuiFXNCJSjoLnLcq9Ogxmr6AMf4Nnh3ox84/krI0xK8KahZPg0fbwW3Q99H?=
 =?us-ascii?Q?xfeadYww6wx21rKr9Xc8x2QyhjGVaCeRwT9XShYUzQqgWkOJy5rSESqur+QB?=
 =?us-ascii?Q?vH1oY4HnABwnUGVXsRgVVqBDsqGQkLdB4jfMDwdUTZLXCPo03TUgiAqrx1AP?=
 =?us-ascii?Q?TMFmTzAsLffQfVIhJ8DwiphDWFGo+E5HNzZmJ3hqIQ4sfRLcnU0wjw5pRpXW?=
 =?us-ascii?Q?fcHmlH1laTWtxClSImLBFg7ahtwnw/2KxziRLID8NoyUCbs50h7r4Sd6+dzC?=
 =?us-ascii?Q?xWL5mJ0ltjHLquWkUxnifBbCFzziQh4PVUanfWzyD6/399+kXRv+uSZD5mGq?=
 =?us-ascii?Q?BVWlXL31msevpSBVA4rYs3Ll5eoHVgJZSmW7h/atOBDXkKmoxzfW8sD7V8HY?=
 =?us-ascii?Q?L2HUI6SWqibGOCA8Px/f48EjQj2oiJK7jnfdSi5V4oBuyQp4j5G0Ml2QbYrf?=
 =?us-ascii?Q?Hd6xHrfi5rtMAabnJRE4eCdLNFeK86voLEFx1HQyG97N3IN976ii4QfZKdwm?=
 =?us-ascii?Q?mLFIH6jhIT9F6d28A8tVwX8aCUaRaO2+Vzv7tqCDTpWu182zxAKIMrSG7mPv?=
 =?us-ascii?Q?+pL2W0y+F10jBrj3HSbGhTu6loe8Op6Mujn5SQGNDI2VMD1iJ0uzymD3x20u?=
 =?us-ascii?Q?Jd/VOpiy5QEwuijUjSRUSibuhM+XPeQ9pYwupb4P2fN8GdljYneQ+mA/hwXh?=
 =?us-ascii?Q?iiIRevjHUlLElAn9nGT+s+JO6EIt3e9jPhY/+qQQMuuStQNQjuyNK46zi9tm?=
 =?us-ascii?Q?gNTJDhk22LelCpKF3Jnz42tR4E18jHx1gzBgv7sMrUGiaQBZ7GHEZedImx+L?=
 =?us-ascii?Q?IOKe8DW+brKszgY+FaySOMU/XGXXMaSG+dNcgDx1YG4/BeMNe9OqlC4WD1RW?=
 =?us-ascii?Q?hANINj6r4ORkJPecMZ0hAXgGillNj7AEKJSUvS5Y7/M/GoKeny41saTcsTyj?=
 =?us-ascii?Q?YHrOq9wEMhQf0NY/iApaaUMPro99qx28v2RD7hK8LFc7lyMoKSSUv40u2lPv?=
 =?us-ascii?Q?+/vl5lMfnWu/RjazI2amSPoj9vgq8xCgkSdctLJQwgDt99ZLpMNRiRuEqrsK?=
 =?us-ascii?Q?jyXGahLkKRtLiHFBznm7e/o6/7mJdMOzE1CnFmTNMi01ee06Qu52jSY14vRQ?=
 =?us-ascii?Q?qQjSqLFAvYReypasaZks/JNRh1AvbZbq4HDviHI8zH2UKiAmaYXfDrDxJ7BD?=
 =?us-ascii?Q?R56fz0bSDU2JKq2D7znfW9qr6YXUp4y86Amm8wGY4oQ6iAWbnyrTtaJK5pi5?=
 =?us-ascii?Q?F7hsUgalQxgR7s3rsr0sLvnLPO8sjjLpo3issQT8/h1CqmwyDWZwvaUWdnxs?=
 =?us-ascii?Q?7PTk7u6QhjOOd08fMvYv+iPC4OEQrMT1+dvFCJxDOcwXD1G2Ic0I?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a02868cf-adc5-4698-1b7c-08df5a0a4691
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:47:09.2042
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CpgJ2eZppkCLJCAN5Iu7ybb/uGC1Em2O+bpASEgecdzM+Gq/enQX4IEAaq9eTDRT2qLz5toJagWtPE/fYWsOlYm2pG0c3TV1v/MAO7L2vTB0urCGYY3pLk9C5vcsJQRK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7251

On Sun, Dec 13, 2026 at 04:54:43PM +0000, Lee Jones wrote:
> pt_cmd_callback_work() drops chan->vc.lock before calling
> list_del(&desc->vd.node), racing with concurrent virt-dma list
> operations such as pt_terminate_all().
>
> Move list_del(&desc->vd.node) inside the chan->vc.lock critical section,
> matching pt_handle_active_desc().
>
> Fixes: 656543989457 ("dmaengine: ptdma: Utilize the AE4DMA engine's multi-queue functionality")
> Closes: https://sashiko.dev/#/bug/linux-55f1563b-5563-492a-a291-1a5b772ffd42
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> v2 => v3:
>  - Rebase onto latest linux-next (no functional change)
>
>  drivers/dma/amd/ptdma/ptdma-dmaengine.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/dma/amd/ptdma/ptdma-dmaengine.c b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> index dc6ce4a3afa9..5a272682bcd5 100644
> --- a/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> +++ b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> @@ -364,6 +364,7 @@ static void pt_cmd_callback_work(void *data, int err)
>
>  		dma_cookie_complete(tx_desc);
>  		dma_descriptor_unmap(tx_desc);
> +		list_del(&desc->vd.node);
>  	} else {
>  		tx_desc = NULL;
>  	}
> @@ -372,7 +373,6 @@ static void pt_cmd_callback_work(void *data, int err)
>  	if (tx_desc) {
>  		dmaengine_desc_get_callback_invoke(tx_desc, NULL);
>  		dma_run_dependencies(tx_desc);
> -		list_del(&desc->vd.node);
>  		vchan_vdesc_fini(vd);
>  	}
>  }
> --
> 2.56.1.987.g2ec0ab4260-goog
>
