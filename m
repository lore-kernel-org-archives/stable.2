Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797357123;
	b=UB8akueUAMR0ngSIeeJ8W5ps1B6TBh/leNmVdicCbStsp8gjQuf8Rz2/f9W/T6nqN8ac
	 3JO7v73jldyUMCQHGqnPGvg1kQRdd7HnOwn1eGsQWXNr4EVuWyrSFfEA6/8l6TR471/dq
	 mVFH1Wd0bg48P9gLoCyffGQWxlRZ+Pnc+wCgAhxLZzC+MvFNR8kfWdrtkBdWKh0un/E+z
	 C6R2DRA9oW4Kl36TLrm208Oh8/vnQ4cO/rZOax+HVKi/kFyoSi9rOmd5OdPr8dIV3YiXE
	 PRY9dueKN+635sIwo9M3WKoIZl1TrnFcJOrkvZkJqxLJbAWpP3bwii254GMIrAhfD4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357123;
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
	bh=Fc7RRjHGd1KKMC4VJAmRZnFjwhs08UP3jU0VcrvHH5g=;
	b=vyvVEJNbGhnarAIl8Y3u8VNbc5FULs5NQHfbwUaXlBgXWrwwilKKvfmYEmW5cZkrmEun
	 12kACQjFVYRVUZtcyx66Ol5Nn1J/iBCMQv29Yw4LvywTrgGPwlsl3TvvB5PS6M0D1wXDG
	 bpNa26J5OXwRdqwO8nTLXr8WdaBNgd4zezV3ErmA/uUtTp2LxRSd75b7BctsD1Spod7k7
	 BCdYksVcgTkrQtCSzbzddZS7BpM1PovPO7ht2nWzniKp+gBHnTCw/wJP8cXsY2GLR4PMi
	 p+0zBFmMs1ypDItaXfKDf9vKwvu8Q6ECUvN0ej8UPkQB6r6zgWQvV52StXYWBsm+Nxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aTU1PEpC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.2
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010002.outbound.protection.outlook.com [52.101.84.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDCC606A31D;
	Tue, 15 Dec 2026 17:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aTU1PEpC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xGsz8Nt38Tl0W2bnRWDvjB0q5TFRry84LSaLf26mmt7AKe3Myk5LXWGrqKt7yFOKHnjnq37kfUktELACxgILYlWFhfL8w33+tGqQ2KsV/sDZ/dkfJAEQU1F9sKh7nvu2IztaCKl64W1UXUP8QzW17dDnB80wnC1IUxowJyOnjVjewtTQ9bR1FftHxqRoEidXTmFzp82q01Os/iKAW6I621fvV68Oup6DS9f0emsU3/hgJLSJs0OftM2vJTorvf6/400Uts+nu9ftqKmj3DTwInASzOmeWJuMLxL68TzzoCbBdWpQtYxWVRLtNKLkFCH2LBa8ROWuCWBZ4dKDLWNhTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fc7RRjHGd1KKMC4VJAmRZnFjwhs08UP3jU0VcrvHH5g=;
 b=fKozpDHzfgO9MdR+3M+b6kxPY0IU+vkRBWa0r119uBx9J1r41VXpmzcQHEmnFOR207SYXGB4/22ki/Cajd2MvO5uIh1fFy725Yeqw8Lg48h6K7yulW9704nmF0Ny629Rurz7q+xokmo5OvPHqdA5DzaLS5etksJhxSFTm+0YesW8kZkJvscNnZOBuAj/yfq0ziFr/cmZQuU7H2f2a9wIBQRjZ9bzJ1k4u8k/X3iO6Awanr/iZXY5RMA7QCce6T0QPEIlESOZ+45NtZoO009OqHWXZ9fZ/OC2aygWCjokKMlLEaRBBcIVHpqWsPA6AaJ3rDeZXN7j1pIWZ6dIp93S8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fc7RRjHGd1KKMC4VJAmRZnFjwhs08UP3jU0VcrvHH5g=;
 b=aTU1PEpC37z2vagIeBLn5xl5weFelUsozcQDVXdcyAUfpaP9Tke+cRXvLOmwqhazm0fbVJD8kJXyg3mZ8ZUSPf4dPt8A2awKnMdrWgmWXaNvOjoV2fm4OzRmsRsoaY+/9Rtanwl+L+bbEGvQKlMgQ0zY4JvF3c3pYuePvoWE5w5S1EaOxqscH4/3qBOFlGaUJg+nXuBY58L9aIABaN8qkk+gx6MG03zS8zMIZa7jFh3mScu0mjQIhW5M+KhqcpdGr7qc/hnIV1NoK/GLAK/ECPI8aNijGt+9BQBufsCU+vASjNwnSgmgpubLPv1XtNHy0lx+FrmievQyNv1MXtALKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BR0PR04MB317912.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 17:51:59 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:51:59 +0000
Date: Tue, 15 Dec 2026 12:51:53 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Sergey Khimich <serghox@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Sia Jee Heng <jee.heng.sia@intel.com>,
	Baruch Siach <baruch@tkos.co.il>,
	Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v9 5/9] dmaengine: dw-axi-dmac: preserve pending pause
 requests
Message-ID: <ayF-OV7FcqkCBE8G@lizhi-Precision-Tower-5810>
References: <20261120-submit-dw-axi-dma-stop-pause-v1-v9-0-48ab58961d6e@gmail.com>
 <20261120-submit-dw-axi-dma-stop-pause-v1-v9-5-48ab58961d6e@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120-submit-dw-axi-dma-stop-pause-v1-v9-5-48ab58961d6e@gmail.com>
X-ClientProxiedBy: CPBP307CA0003.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BR0PR04MB317912:EE_
X-MS-PublicTrafficType: Email
client-request-id: f1a919c0-3a30-4f29-9417-50f548902f71
request-id: 9f00e0c1-7eb7-4cc4-2fbf-08df5ad41df1
X-MS-Office365-Filtering-Correlation-Id: 9f00e0c1-7eb7-4cc4-2fbf-08df5ad41df1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|7416014|376014|1800799024|5023799004|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CZ13IWdjEpwDkaUoekGk2fPFMy9NN0rkLNFi/XBFhVig3LMhn6W/50GGPYmq4LI/6wyYwCpXOerX46OGOAjeGDoUgqSgh7VqLorY5ShTl2xjzCVvd1MST32Xy/kS7qAmvHthVuNCtnk0iGn3VuPfWn7/DkI7SF4s427/Y8Tsp1OReSd/Zt2KGkxh9bVD81xFM6p3rCC1gl7kpqaOtQa6HhJcepUFQVunMMh9PHokTOjJyUaFgV7HQn92mMbwEF9Ee/HkSKv9tH3xLvBwe/oNB+7KSRqlPCGWneMxVPiBATtwsKj/l+Tg7GYa/bJgcf/hL/H00mqp0qVSHdv4paWAY9Ey+TkEXz5L8v6toYYQdwCtIQdtHI6Y15//hxqT1cQ6kolbmN8COfj56ZAhqrljG7yhph2kceNoeOkmXj8N5m1m4xFVzDIfN1sVOQoamabvxVElzU9Ax7KoG3hq07UvIe1xYkOKkmUeQdXF8llZ5TCvVGZI26hisBcrpFwT94S/yyq7MZoKKkTu9kv9lrCxSNtk+FIk+B0qLLZ/vS6rBiIxx5mOEdhe2bsczfuJVrFVNbS5hsiarE+e/TvALl9RLDvnvI5W1efz0UsbfSSvXvxRraVgFqbRGSVxVZlCeJ7z+zV21uiHP35kNtQT0hub9ANwIioUnuPbvNxqT79vdRw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(7416014)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7mEOQrdaGeIyfhUFumwJT1XV29T14hL4GPxVtBWQwLI+qC6E7GhH9Z910lJ/?=
 =?us-ascii?Q?OqLlyS9kLrrJJLksQ0NlIUj4N9iDfLAHjQpiPHXf6VocKN0h7iseVoPS96Ck?=
 =?us-ascii?Q?6XZkzi8sFC0dWmMcATLsDjMF9fe0YZDasNBzH20PzqLBLAbQ+Gn1f6FbsptF?=
 =?us-ascii?Q?G/HqDSB0fFTQrYG+WlTb6LSAxBb7zzJloYaoHUJGwIkeb7/DgBeUk1ZM9utM?=
 =?us-ascii?Q?PAu4lLnwJbFOfgAqEzEulT8i7jG06+0unkyKofAD95AwXU6LD32qWc1/pmsq?=
 =?us-ascii?Q?K03kiEXgd1bXjlpbyEFjsF7RC+ixMXoHdfI9LuQSdMKzLMhvgGQJmgTlaDN2?=
 =?us-ascii?Q?GGsL40KmruVM7ecgW539hU9nc1kFWjMph2zvE079GZqXO8xjDiU9tbH2hLjW?=
 =?us-ascii?Q?+f85hiYAvTET9z8OO7zezQKRWnLLg/XDSiOpq1B1GkxnyV8y5l1CKHVbrrS0?=
 =?us-ascii?Q?gS23BKOHQiQF3keisWbcaVm7oFQsCbVd0c7+6ucYMtcNusBxXOp7k/ZElhIc?=
 =?us-ascii?Q?M9bP8G6t5H8P+8El1FhXTkgjKOngcuB18yvhLg3p5dCOhHmq/n/r2UzwfYsb?=
 =?us-ascii?Q?xXwWru5XKx4E5LcKNuhgfa14d5amZ8cUcTHbgUJVw5lFpAUzPzLZRG7chj+g?=
 =?us-ascii?Q?30PUkbjrwaMfPSrq773ahup+2zw8M1rdDud9/bUJnrohACd3wC3UhGfM5fcA?=
 =?us-ascii?Q?HlBicMI2qyuyisqUo5sRCDYuRW4jQG2xSlBroKlDNIRSPWuz9L88TIgCDKxB?=
 =?us-ascii?Q?+s5Ddlj9NX+ebK/J4YR3JXHDr06zQL8eZaj8SiPkxHn0gjm8c61P13menll8?=
 =?us-ascii?Q?q1s2BH8cBm7tz7dHCKTZMq4x2jimzmN3QwHzzfNdcYrTz5P/LYi5Zm8GNVL1?=
 =?us-ascii?Q?dJk23/mfKWVpWoOqARrNqpcu5JlALjC9VoA0qOLhehyZJFb0V0a9iN8vsyL6?=
 =?us-ascii?Q?VFY52Zc839B/W6PIZAhrwpORulsfFp5YqRw032/iELss3cVWuGVvtAj7T+SS?=
 =?us-ascii?Q?v2iW8VoSkGcOJbD2P5VPBrm1U0/wT7M6NepG2C/HOMfq9SGawsjDZMPLJfAA?=
 =?us-ascii?Q?AR1hUTS9Qxs/0LLlzKw1RFK3gC2VhgXQvMmDEdCsJXr6NFgcysv1DcRruJ6c?=
 =?us-ascii?Q?x6yGxopVr18svwZDv22XNJxPmcxL91xiEV6Fp/P2Zl3G3wJ88mG90hlk4wKs?=
 =?us-ascii?Q?nZ0P1dO1H+9jkGhhITtl4hnKdmAnbreQuivSs39SafmL2TVJjMl9ud6uMvg2?=
 =?us-ascii?Q?lbKPCqe+JqNv0jHxSNk/dGlsyxAlot+tZCXMDwvrTfNI4jVMMUVnNGEGEAE/?=
 =?us-ascii?Q?INzSjC+JUdqahBi+b9T56MBz4eZB/RuB+3BqbzPgJazAYScV5kohVEpU32bR?=
 =?us-ascii?Q?HctdpR1+t1E4bGs74kpXtqmor78avKk2tO+7Sgc50bsM3h/08vDAd3/QGR0Z?=
 =?us-ascii?Q?pZJLENm3S/bsmS9u215RotycbDH5wCLpdWOH2nFSwuNmjMWkRN9mI3YDEwlO?=
 =?us-ascii?Q?QCpBmnMy7baV637ZJ/cJsPawdi+hN8WjQSXI/WaM7ZgaaU7IDUhloBxibs09?=
 =?us-ascii?Q?wka4gfArs88/mT8eU6edevjf9IBinN6I5HDBce/ViqUyLGTDn9z7rIb3CJVR?=
 =?us-ascii?Q?nCuExhW4ZwWXnYbSjqqYh/ohwOVNyAqnYoO2SfrNWHI/YSjDP/dlvExtaZCs?=
 =?us-ascii?Q?C/uhyJpZpvyT6Hz6gM7cJm1fvbcFXbwtUd17tOHX0jpgZNyHZg9FxWoIXSr7?=
 =?us-ascii?Q?MSX7ExSNgoOdPigrQUzbsVH4UCKmBwxycDElTQW4NwEUME1ys52N?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f00e0c1-7eb7-4cc4-2fbf-08df5ad41df1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:51:59.3760
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Br6oiaezZcOwdGLgugZzR/S7a1MD5Ejkr43eaQDWMcQCVZIXU9Oj9gDzixz8nU+6OnMyZ0smD6QDrL5Tc6ZT4rbmrsP0g7o42/9aJ57UT3JnHdMb9Xpb6ciRucIaqTC2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB317912

On Fri, Nov 20, 2026 at 12:13:55PM -0700, James Hilliard wrote:
> dma_chan_pause() clears SUSPENDED even when polling times out. Hardware
> can set that status after the last poll, and the unconditional clear then
> discards an acknowledgment the caller never observed. Another channel's
> interrupt can also consume the status because the shared IRQ handler
> clears every channel's status before taking its lock.
>
> Leave SUSPENDED to the pause and resume paths. The channel latches the
> status for polling but does not enable its interrupt signal, so leaving
> the bit set does not assert the IRQ. Track the suspend request separately
> from its acknowledgment so a timeout can be followed by either a pause
> retry or a resume. Wait for acknowledgment before clearing the hardware
> request, since hardware ignores an earlier clear. If that wait also times
> out, return -EAGAIN with the request still pending.
>
> A completed transfer is also quiescent, but its completion handler may
> still need to advance a cyclic descriptor. Defer that restart while a
> pause is pending, and resume it without reprogramming the first LLI.
> Track the active descriptor until its completion handler runs so that
> resume and issue_pending cannot restart a completed cyclic segment or
> reissue a completed noncyclic descriptor while its IRQ is pending.
> Start queued work after the active descriptor is retired, respecting the
> pause request.
>
> Clear stale suspension status at the start of a new descriptor rather
> than at each cyclic restart. Reset the software state after successful
> termination and when allocating a channel for a new client.
>
> Store the lock-protected pause flags as bitfields in existing padding.
>
> Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 99 ++++++++++++++++++++++----
>  drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  8 ++-
>  2 files changed, 91 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> index 8c115d20728b..99b648d4ca76 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -482,6 +482,8 @@ static void axi_chan_block_xfer_start(struct axi_dma_chan *chan,
>  	irq_mask |= DWAXIDMAC_IRQ_SUSPENDED;
>  	axi_chan_irq_set(chan, irq_mask);
>
> +	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
> +	chan->desc = first;
>  	axi_chan_enable(chan);
>  }
>
> @@ -490,6 +492,9 @@ static void axi_chan_start_first_queued(struct axi_dma_chan *chan)
>  	struct axi_dma_desc *desc;
>  	struct virt_dma_desc *vd;
>
> +	if (chan->desc || chan->pause_requested)
> +		return;
> +
>  	vd = vchan_next_desc(&chan->vc);
>  	if (!vd)
>  		return;
> @@ -544,6 +549,10 @@ static int dma_chan_alloc_chan_resources(struct dma_chan *dchan)
>  		pm_runtime_put(chan->chip->dev);
>  		return -ENOMEM;
>  	}
> +	chan->desc = NULL;
> +	chan->pause_requested = false;
> +	chan->is_paused = false;
> +	chan->cyclic_restart = false;
>  	dev_vdbg(dmaengine_chan_dev(dchan), "%s: allocating\n", axi_chan_name(chan));
>
>  	return 0;
> @@ -1088,6 +1097,8 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
>  	vchan_cookie_complete(vd);
>
>  	/* Try to restart the controller */
> +	chan->desc = NULL;
> +	chan->cyclic_restart = false;
>  	axi_chan_start_first_queued(chan);
>
>  out:
> @@ -1135,11 +1146,18 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
>  			}
>  		}
>
> -		axi_chan_enable(chan);
> +		if (chan->pause_requested) {
> +			chan->is_paused = true;
> +			chan->cyclic_restart = true;
> +		} else {
> +			axi_chan_enable(chan);
> +		}
>  	} else {
>  		/* Remove the completed descriptor from issued list before completing */
>  		list_del(&vd->node);
>  		vchan_cookie_complete(vd);
> +		chan->desc = NULL;
> +		axi_chan_start_first_queued(chan);
>  	}
>
>  out:
> @@ -1161,6 +1179,8 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
>  	for (i = 0; i < dw->hdata->nr_channels; i++) {
>  		chan = &dw->chan[i];
>  		status = axi_chan_irq_read(chan);
> +		/* Leave suspension status for the pause and resume paths. */
> +		status &= ~DWAXIDMAC_IRQ_SUSPENDED;
>  		axi_chan_irq_clear(chan, status);
>
>  		dev_vdbg(chip->dev, "%s %u IRQ status: 0x%08x\n",
> @@ -1200,6 +1220,12 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
>  			dw_axi_dma_set_byte_halfword(chan, false);
>
>  		vchan_get_all_descriptors(&chan->vc, &head);
> +
> +		axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
> +		chan->desc = NULL;
> +		chan->pause_requested = false;
> +		chan->is_paused = false;
> +		chan->cyclic_restart = false;
>  	}
>
>  	if (ret) {
> @@ -1215,16 +1241,49 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
>  	return 0;
>  }
>
> +static bool axi_chan_is_suspended(struct axi_dma_chan *chan)
> +{
> +	if (axi_chan_is_hw_enable(chan))
> +		return axi_chan_irq_read(chan) & DWAXIDMAC_IRQ_SUSPENDED;
> +
> +	/* A completed transfer cannot acknowledge a new suspend request. */
> +	axi_chan_disable(chan);
> +	return true;
> +}
> +
> +/* A timed-out request can still be acknowledged. */
> +static int axi_chan_wait_for_suspend(struct axi_dma_chan *chan)
> +	__must_hold(&chan->vc.lock)
> +{
> +	bool suspended;
> +	int ret;
> +
> +	if (chan->is_paused)
> +		return 0;
> +
> +	ret = read_poll_timeout_atomic(axi_chan_is_suspended, suspended, suspended,
> +				       2, 40, false, chan);
> +	if (ret)
> +		return -EAGAIN;
> +
> +	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
> +	chan->is_paused = true;
> +	return 0;
> +}
> +
>  static int dma_chan_pause(struct dma_chan *dchan)
>  {
>  	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
>  	unsigned long flags;
> -	u32 status;
>  	int ret;
>  	u64 val;
>
>  	spin_lock_irqsave(&chan->vc.lock, flags);
>
> +	chan->pause_requested = true;
> +	if (chan->is_paused || !axi_chan_is_hw_enable(chan))
> +		goto wait;
> +
>  	if (chan->chip->dw->hdata->nr_channels >= DMAC_CHAN_16) {
>  		val = axi_dma_ioread64(chan->chip, DMAC_CHSUSPREG);
>  		if (chan->id >= DMAC_CHAN_16) {
> @@ -1251,17 +1310,11 @@ static int dma_chan_pause(struct dma_chan *dchan)
>  		}
>  	}
>
> -	ret = read_poll_timeout_atomic(axi_chan_irq_read, status,
> -				       status & DWAXIDMAC_IRQ_SUSPENDED,
> -				       2, 40, false, chan);
> -
> -	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
> -
> -	chan->is_paused = true;
> -
> +wait:
> +	ret = axi_chan_wait_for_suspend(chan);
>  	spin_unlock_irqrestore(&chan->vc.lock, flags);
>
> -	return ret ? -EAGAIN : 0;
> +	return ret;
>  }
>
>  /* Called in chan locked context */
> @@ -1295,6 +1348,8 @@ static inline void axi_chan_resume(struct axi_dma_chan *chan)
>  		}
>  	}
>
> +	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
> +	chan->pause_requested = false;
>  	chan->is_paused = false;
>  }
>
> @@ -1302,15 +1357,31 @@ static int dma_chan_resume(struct dma_chan *dchan)
>  {
>  	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
>  	unsigned long flags;
> +	int ret;
>
>  	spin_lock_irqsave(&chan->vc.lock, flags);
>
> -	if (chan->is_paused)
> -		axi_chan_resume(chan);
> +	ret = 0;
> +	if (!chan->pause_requested)
> +		goto out;
> +
> +	/* Hardware ignores resume until the suspend request is acknowledged. */
> +	ret = axi_chan_wait_for_suspend(chan);
> +	if (ret)
> +		goto out;
> +
> +	axi_chan_resume(chan);
> +	if (chan->cyclic_restart) {
> +		chan->cyclic_restart = false;
> +		axi_chan_enable(chan);
> +	} else {
> +		axi_chan_start_first_queued(chan);
> +	}
>
> +out:
>  	spin_unlock_irqrestore(&chan->vc.lock, flags);
>
> -	return 0;
> +	return ret;
>  }
>
>  static int axi_dma_suspend(struct axi_dma_chip *chip)
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> index 3c86e5d468ea..b18c9880711a 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> @@ -42,6 +42,12 @@ struct axi_dma_chan {
>  	void __iomem			*chan_regs;
>  	u8				id;
>  	u8				hw_handshake_num;
> +
> +	/* Protected by vc.lock. */
> +	bool				pause_requested:1;
> +	bool				is_paused:1;
> +	bool				cyclic_restart:1;
> +
>  	atomic_t			descs_allocated;
>
>  	struct dma_pool			*desc_pool;
> @@ -50,8 +56,6 @@ struct axi_dma_chan {
>  	struct axi_dma_desc		*desc;
>  	struct dma_slave_config		config;
>  	enum dma_transfer_direction	direction;
> -	/* these other elements are all protected by vc.lock */
> -	bool				is_paused;
>  };
>
>  struct dw_axi_dma {
>
> --
> 2.53.0
>
