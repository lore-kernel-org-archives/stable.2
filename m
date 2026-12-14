Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289462;
	b=EqFU/A0Q6Rg+0FlVnDRWI3B7/mtBw1AUxrk1NNFHNVKQLaTf5CZooYjvmbMwFj0DMeTq
	 rsT1edYIYl17UPq3IX3pYBDqJrbRrxfwprR/SlOsdXuZstQkxqZ80F+ddILOdC2f1n9Nv
	 qCi7CYgGlXshEZIDkrC7f8GJLNQaDAruf9zM44yx9gr64Hj7sQXFRx+SZI1H5BPqGcoPy
	 R5cmBlKPOo+Smr32E9Z09RIh2hZT+rgRNJoVTo2Nr3My7hyjPpkoyw5V/tFy6FjYZgfCI
	 ebhDD7IE0UJ8pRXFcbmZZDBcI9c+LrTajJOovi2igWBIx4UHErIr6Xa0fo5vH6zgDMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289462;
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
	bh=QR89K4V09fUbSwOzvkxDJkTBLgEStvegIjfdLi6IVFg=;
	b=h06b4owvWBU9dIQrSbSPyRONoHxn4ri6Ub8WLVOZm/6hq7p+DoiEMb7Xwhxq1qv8yy6i
	 Eb9u3FPTKCEuaPq8gye3N5mdYuxYYs461fhgnlcGi28dlmwFbcWq23anjJEAAe998OC6C
	 5KAA+mhAV1fAzboxr2rrHM9BQG3lpzc292yY0H2I47Xqrcvx3JO8yNGsaa8zK25sGUBbB
	 l30freOSXjoy0Ge0Oj4Nb1ydczADLwjBjgByfxW3HdpdDJCwD8vAqhERSY9PmuGta3+sm
	 Q5AWai/o9RQG2Z6pAZN1zt4edJa4ajG08sRDoN33TERUSZajaL7vsh2EyEjpcZyr7og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nCQS0k55;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.14
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011014.outbound.protection.outlook.com [52.101.70.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6A4606A31D;
	Mon, 14 Dec 2026 23:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nCQS0k55
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lzoig5poCllATOQ7Vr5d+S/pwuH8HlkRKnWlGrBBvVse4axHw7m0JGb0cdf4PyokMAxa+x7wkXELKS6DZb2tMwC3jzd/yd1kbjecM6e9LYGwmes8L5rCWo1jfoNfQfsnYio5AV+jp9tUjdnYLbBSNkh/T1BZIqNmrsFfGdKoFEAGm8YQ9iIioeqzfCf5nLYj1Ft5sOTEzamRoT9kj++Jf8aoHvXPeQcLaEcUQ6s5VP4bKsjT0kBiCuAiUp3yEUR9/XcfQIlJO43uW+t3G9RKluiFhdUgUNLYpHJmWpANNLICwrK3T/IF/0GPPk3Dm097aHzKYJpZepMjpWJ+0LNyoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QR89K4V09fUbSwOzvkxDJkTBLgEStvegIjfdLi6IVFg=;
 b=NJi2jQAivXGUVieNzKs8gfbzomTH9bGHaVUVATsnO+fk/d/KiBqVAkWqLISzaMF5y64yoZWQ+Ub8fHlObI/yFZ/6r9fML95HaDdl3QGTXgrGgqNOeAzTYk5q4Me5cHsiv4B6g6XtHjmQSKvqPe4gRl93stlR7DNDuRoahoNsSSh104+2CsmADBGb7wb/WS6M5dq0IU4QJ7hPQLhGX/cyT7x9QrVzKMuMATRUYbpxCGIYGZRQXJ/oXVAGUr24PmRWrZJYfXSUbi+eRsDJnyXSSJfykjIBQxSW/EeX1a0g7ZLCK+Yk/sOELGQbEQulrYyt37Edt0C+r+/fRpE6XGOOzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QR89K4V09fUbSwOzvkxDJkTBLgEStvegIjfdLi6IVFg=;
 b=nCQS0k550MaWrQaT1hwfq2RltPruI7Pi5ZmI/c1jAJQvl8NGMFzfx1oIKExMpFm5YtaITxo09F+GV/+nWLoJC9hry0Inf0+iW10ZJ4N1Kb1j9vZDe3mQs8ZBg2jEi/fpx+CBWKl+3Shh+dJhIW+Lx+b1QeTdHePbSPXB+GoUSdYviWYlhuKPBtDWTk68wBEp6U3OHp5WoIJXa1mhsREXRZr/SsHp3GUp7O73vusUvElJVxEClK+2cQMdlSvmjd9o1RHEDEQes4jEugdXii3cpGAfGa1ONB383uL6EhBgnjf5zF2qZyG2qRewjBWEM54zrO6Gfb/Fe0b7xo2RBn6Q0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BR0PR04MB207131.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 23:04:17 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:04:17 +0000
Date: Mon, 14 Dec 2026 18:04:09 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 07/11] dmaengine: arm-dma350: Query
 dma_cookie_status() under vc.lock in d350_tx_status()
Message-ID: <ayB16esf0g4TH6g5@lizhi-Precision-Tower-5810>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-8-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210200719.3541000-8-lee@kernel.org>
X-ClientProxiedBy: PH0PR13CA0025.namprd13.prod.outlook.com
 (2603:10b6:510:343::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BR0PR04MB207131:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6e0fe3b0-2fe3-4d54-a540-4fd92e2f6dda
request-id: 7f9cdd48-3292-4fdd-aa20-08df5a369476
X-MS-Office365-Filtering-Correlation-Id: 7f9cdd48-3292-4fdd-aa20-08df5a369476
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|7416014|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	p4q/Ox57yOnnIEDIfaVoIty2qnUHl0OrT6VXmrsTfiedwNn3a8Qihljhi3E2a6kkZKcb9LrAYemj1sgdHBp+VMLjgJnI+8aKnR+V5BUZNbjP08/gMouHqQiiBGn/gnDy9xlo2QPgAuWGRuU2LnJeTsXZUJPIJLjFl5nbQlEBOvWNs03GKka9ymSmqwBXHC0GygxL52QDST73ccxsNE8orTDER6ZpOTcKeK4HNm/O6jMobdtsSNRVD0BoeO8RbR4JeChAJ7Y0h1ZDGEeU2OOlbxL/NRV22sEQCAOjRfPnywDdXfDpO6AwXEV/RWhQvSLg+nWJH/wSmsKs71Ww9EBrUDdJtS+LqMbqLhLTtcZrsV9UQNCGXM8W0ZOQNxvLr0hxN+Yd9aNFfCw+bW6jD5RnrzTGaCGylyUoL3H8ei9Nt5wcT2WFeMVtWMVIaPKO6BZFK3ezkvZ1f/Kpbkw38nl6aQpZwBB+CXmaXDBIVF+lLo8cgudykUJE1GccIRUvBnYOS4PVBvwFjkY/S45ttAMyZ6tNLrZ8co5alUOQ0OLKJ44umsUKQkOe7Gbmg2Jx5shE8Veg3EQSbmZI3BhxcAWyxDMCPqOPYeX7xU6qVLlVX0g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(7416014)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qfPEiPVmP3/lb2T+26rLTvwf5+QaUtieo+zWxFJ5VuYcKoaqz/Ig3O9QXdEb?=
 =?us-ascii?Q?fmxRYNRzwXU2Gqo0N75rimPUTwcJtQlt7get+yJH4PrefSQkZKvHDkQ6Svl4?=
 =?us-ascii?Q?yIMD5QAJ3cm65qhgTogE7coGOC93hYa+CxfvwxPV5uO3ZSvy1K/3hmJaa3h0?=
 =?us-ascii?Q?kZZOEvgsfg2/sJ7rDisRdM7zmw9tILHkDZMgcHn31odQUe5UL6dnE7j4UM9t?=
 =?us-ascii?Q?XeMyPB7PBZx2sVwN9pZVXUvfgp6iruau4fFnRyFn400OVwX81sMpu1e1wWba?=
 =?us-ascii?Q?KpX7Cw9vpAHBOBYybOVKahpL7/vA1O10z5SSbuYpLdyjx9yV4OSCogFYw/wT?=
 =?us-ascii?Q?s2jiP5xOPZacntwtp3gyRwn44BGAkDmcoBuoBYBB6eDrZaEVmtZzQBYkvlDU?=
 =?us-ascii?Q?YFOIYSvH5M3vZFkK2geNCsx8wkvRMATJpIxV3OL+ghf2U65fSCTtZYYmcgqg?=
 =?us-ascii?Q?pZhJrVtaN2bMr1aZHrdwAR4TN85UcTYfdz29afCPLmr/4Yzt9xkqFWRt2LEm?=
 =?us-ascii?Q?qK1OtCce25dYgANJt23oi1Xk+84W5dgHvoH5zIpyExGpUkckrxBV/t6nmuXg?=
 =?us-ascii?Q?VVzTxX4vm6jr3rAUOEulFrz9of1138iHcFt5EgIulFLqdZJiuH7OfrpgSCxn?=
 =?us-ascii?Q?fJGY4TmNfrZucGPg0qjzakgo32SxX3i2PQT6Ci/WrbWzyG/FC14MHXf6RZLg?=
 =?us-ascii?Q?A7oa4irwvoq3IgUlHmGXVoppzIF9pF8GpvEq7BmyP2fJWfZb4vPtonybSOpq?=
 =?us-ascii?Q?MWUiIX7oMMs7pwXoizEdD5otrnoZOremiZd8CWLh0+PTjqxsIyAA3T5ehBhW?=
 =?us-ascii?Q?qk2yxmvZyD+VZxlp0zYR7eXm2obPyROLtuC3E4lMOy2YbzmDXtHPbbwYZakQ?=
 =?us-ascii?Q?Yg/4BRnTy2FwRP49M4DTiN33qu9KELkYjtSaLqqUzosW42gPrx+Dy+w9V4Ez?=
 =?us-ascii?Q?ar0VEPAA3Pp0mmnM3kHsoRKCaltUEKKqf4jZtGMBqZX4902ZVYHkfxu7YPGA?=
 =?us-ascii?Q?xUrckgFWZ+LWFYOu1Hr25HBvWOtirtTsI2ZEzjW9J2YLZ0g51a7AXmQRvT1K?=
 =?us-ascii?Q?nbnZHfYxfspTwaFJYr66D3XntUEzLi757xWj1NenEWI7ImUUH+MOGk5ePBnL?=
 =?us-ascii?Q?SuveXNMB+iI8q6zuTtMuwe1TV1eBg3XWvDJWQcowyrXvL2n7I9Cm6zKXURJU?=
 =?us-ascii?Q?pviAZWjZ6tc/bjXGbxjOecQ2ElYs8PIIrEDpE6j2fwkWCe+FAEG4ThUhkicZ?=
 =?us-ascii?Q?CgECc5hapB49uxa6NCudvDojw6GSCOWeRGLmEowteo1qt5HNqS7vDpPrqm6i?=
 =?us-ascii?Q?tP6pswDx/FvMASc8UVXMfBfHpJ3YooTsnHSrpzojFZnduLy3qvsmLweObeOo?=
 =?us-ascii?Q?dfSv/WyWVBDPYDM+meEHTE1XFMh3dIXnukCuC4ymb9AS7IJafnV3lZ6DOV7J?=
 =?us-ascii?Q?Y64h5QEHCXKXwmic/Pti+PR+D+6F+Bql15e+sa71Ebkbj9RZLcTZfrkp6aqL?=
 =?us-ascii?Q?56csDnYvUZEZLJiyNbe1KH9c/hA/FkzmPaGMEOCky6KyYt5fW+lgqSIjpfOy?=
 =?us-ascii?Q?fYkeLiZrCeLKGSuRFfSD1kIdv7WW5CFMVp1DtwtSN9Cvv2O9jKIJXMRLsbKf?=
 =?us-ascii?Q?0zIgnmaoPWPRlPfaAuLQngUfJCbT2fhIB78Q8xVBo+UR9Ow1zItb47oDlFcn?=
 =?us-ascii?Q?u62gbRomXMO3rXigKMRA8D+Zvo6Ht95RihZapTJjPk+/VN0Jjrjs4jUX0wUj?=
 =?us-ascii?Q?Imx1+HXzwzXIVKUnFJMILh6s1tNliljVhmrKYIjeg3oTGId0Ns6N?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f9cdd48-3292-4fdd-aa20-08df5a369476
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:04:17.6016
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1F/1flHSZzXA4XutWlHEEE7WxbmIlalRE88mity+VwaJakh2Nj7FAUz5QNCU6rxMVqk0sPpqagfJC4iZKAdJjS/aGWwWzdwv7Gk/LCYOyogAgF3WV1HPSTMc4XZKrXEd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB207131

On Thu, Dec 10, 2026 at 08:06:09PM +0000, Lee Jones wrote:
> Calling dma_cookie_status() before acquiring dch->vc.lock in
> d350_tx_status() races with d350_irq() completing the active descriptor
> and starting the next queued transfer, causing d350_tx_status() to
> observe a stale DMA_IN_PROGRESS status and falsely return DMA_ERROR.
>
> Move the dma_cookie_status() call inside the dch->vc.lock critical
> section.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Closes: https://sashiko.dev/#/bug/linux-524816d7-ed1c-4f2b-b4c3-65a7e8bb45a3
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/arm-dma350.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 9bef78c2df81..9166ad65ddff 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -381,9 +381,8 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  	unsigned long flags;
>  	u32 residue = 0;
>
> +	spin_lock_irqsave(&dch->vc.lock, flags);
>  	status = dma_cookie_status(chan, cookie, state);
> -
> -	spin_lock_irqsave(&dch->vc.lock, flags);
>  	if (cookie == dch->cookie) {
>  		status = dch->status;
>  		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
> --
> 2.56.1.987.g2ec0ab4260-goog
>
