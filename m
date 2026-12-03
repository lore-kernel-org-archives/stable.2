Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796330206;
	b=somcKk5yZVxYty3qWMr0DOV/Qtq8U0C/xYdRBRlQfvbWxA67lgZTtUf45EKvWLwwD4NJ
	 CUORGVQaslciddKwHplAtTrj8uQYjcD8DX/p3entUKh3zcQiZho+zna/NmfFxcFEOWaT4
	 +pAqCfKGjDtoUrmHg7vvWwMHQWpZJoQqehuATcOVMZmF+yw7ew1qjkNqayttT78FM/m2q
	 iLCgms+l2A5IooaqqmlSJxgiPOsPG44H0PpAkmObx5gDMNKsCPOLbro+C24hthsJ1FX4e
	 fcHtrnk1O1CxcQbRH9Y3Pd0NVVDzPu7GzedS1Wy8vfv42FYPp3a9wACtA1uxhB1vebw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330206;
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
	bh=sWn+uxN+LnRxJ1Mm7Iq0MsCVGuTHfKGmWg3Nzgl6338=;
	b=E0EPwJm/8wy5rtDRfHiXznqiIchM+ak+a2DFr16Foo5ZK4nPNtvhG4lplCInaSB3UYtJ
	 O0EbVPPGTpq4I9kuPbsvpj1D0ZExc9y1bRKXHfnO3/4iKvcBxLgvhR6tRpH6DW3bFfhBk
	 +XUq7A0hLNCnabhFCnLlEAX5LJRWl/GiXfpu9k8q6AlpZCoQBvxrvz0yglgI2nyB1meuf
	 r1rinX3KjpWP0Rr0eZL8YIqd31+oXYCSW4N3hfJUlRDcJkbwZxsxtG4xktFagGMwALYQF
	 252Oz2ZhAbxvF58oCNzwbC93rPpVNQ4HtwZg1hf8hrYYScBelwFHo1fh9ioIhz6XgaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uJzb60g6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013067.outbound.protection.outlook.com [40.107.162.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC87606A322;
	Thu,  3 Dec 2026 20:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC87606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uJzb60g6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qlc16MfxYQt7qiS16rEj4qe7XXO4V7J19uHBIwpNIm/HFr90hn4cVFoFDocG7TeNxLrodG/yJHu+BSAvkN2KbKdkw6MiSoL94HEojz0brMVChg7yyUwQtJ6XkuqGG0PDsj+7+AAnhqjoOHrEWiAEOG/WehN3+m/OLe+rK7JJAt0iv2KYo4Rghoy6lNSuBRdObANj9UdSnA6HFSUSFLum4kyo0mJzPACZDq0yoexMMx/fvhksAko7HX5xOP7NhC1l0Y83nHrz68QDtpesQpqvO5fxjhFMMu8xWDpwgAuQKMiUnJmF19iK7/8Li5UslyIa5S6q3I7r1TetHFPCEoM6vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sWn+uxN+LnRxJ1Mm7Iq0MsCVGuTHfKGmWg3Nzgl6338=;
 b=c1yZvwx+K+909xiX2l2dqamMNv6sslcFBdsK7N198Llg67tgil0fU0gTx5JgIizWROwc7ybUoXpaRr9QfRfde0d12B5y+Ic9S3we2gV+4dWLOYHlcCERyiyRr34lYSEDUY8CT0iE2wWmdnzmhiTW0WCLy3Qo4WKmBuvtwuygFNR2CgHaCT+y6IODvZg7iZ2Ccjn/SaFcschNusfGYjoujSjlaIx2mVdGg1w4xr23tMN9eahoYX2zqLEy6+/b5qg7fBE1vO1O46c1XHsjI2e7ghDTvg1uYPIOiShFPhvB23LhDqAqrgYjWkDIaAyK+EZ723AuULtJECv3olACLJTEZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sWn+uxN+LnRxJ1Mm7Iq0MsCVGuTHfKGmWg3Nzgl6338=;
 b=uJzb60g6Sc1nfyiXst2wBx2MRy2SY+NyVg3VlwEJSwYGCCtzg/YresrEUj89I5ksy7868CqFtcK6xlyEwDz39g36h6PfcxpEHLD5H/zYD6em+v/+a35AOAs3HSyomyG8WImLVaoVg+8NYxmotaiRKTFySAVTSQs9nhEqX+93IVoKxTVTuGMcutobIKeCamoz6Rbew5K0Tu9Q8N+17ejLCKFwFpDT8Kp9e6vCV89GskNryuoSeqn2GrCrs5g7r2GSFd/RkqmKNgKGD6WvmnTbxg9LZAKN2nVHbgN5G2Y5oFzi/fCT01jZAz0E976+8i2r89gjAQPaQD9uaJKtjCDUgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI3PR04MB018611.eurprd04.prod.outlook.com (2603:10a6:800:375::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:36:42 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 20:36:42 +0000
Date: Thu, 3 Dec 2026 14:36:31 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Carlos Song <carlos.song@nxp.com>, Gao Pan <pandy.gao@nxp.com>,
	linux-i2c@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/10] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after
 freeing in lpi2c_imx_dma_xfer()
Message-ID: <axHSz6dmMZlkYSjO@SMW015318>
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-2-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203183214.1939736-2-lee@kernel.org>
X-ClientProxiedBy: PH7P220CA0129.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:327::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI3PR04MB018611:EE_
X-MS-Office365-Filtering-Correlation-Id: 87738731-59ea-409e-a2af-08df517d23d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|19092799006|261028144727099003|261102123227099003|56012099006|10067099003|261026140227099003|11063799006|261021121427099003|261021123027099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	DYL9r4GtDqDIGSfizpGquzxhPrbyl/gO/zzmlDvv0QXuZIYdmGrwEYbJZtmljNksUUhuX1pfPUVUCN0XGfRxfwj2ztFwcdOaIaiR1X3ZzbhJs/573HEO7wijobuZZiTXDeCzIsqrAbVjv0IuavBhlHG276F/aavpYBbi3TaC9/el0Q6SB5ug2VC8m9bm1Qi/rZ48HotGNXDTy/BIVxx2a74YhGP9OCCKVotNp2H0yjSD0qX4OsvB36sBdzvtDjvRpk1I48Hy2sE/3REJEQAKdineAnY8hnbKc4Yq3ZSl7JBaGiktWS7eKydJHWloYAxPMkP3sptpVVE1KNYEXsqVJUV2yGlUJC0Nzj8Tcw3jcqkU0927+TZMth/F6jK3nErUqRttV69gWMykk8y9m3A4rC61DTyjRGWoJTpujpylWM+VfsODtq4wlMjwNfrqTyBhRwdcFjCnIeIUHqQstE3hZgZpT1o/yEIxyuC4JrmjkLfq1r+/OGrQzmYRipa/BNnpaBFM+31yQTbcEfg9EKA688JVvEXisiZ8PyPNbJIFMW2QNZ/qdXagR+NtAlykg0A+oGDJo4fi64kZ3bNDEpqOxUVQPBGnpDe6NzcpF+LE4hU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(19092799006)(261028144727099003)(261102123227099003)(56012099006)(10067099003)(261026140227099003)(11063799006)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HVJynzsPcrLRv37nvWgi9+IJObgTyAf88fIo0rLcLe8ezkLZLyB0Ww9sfz4S?=
 =?us-ascii?Q?P3ovxp3t/WbCCzi21tZ30OP2fWf73hfONcnETd6x8Vd/p6K9lPGNGoD2ReHn?=
 =?us-ascii?Q?ErxHKndoJUBkcB+jfO/M2B3A0v1JF2qzfLNBPAKJUjNZxXRTvFOsyvCNdJW3?=
 =?us-ascii?Q?OcF4637DG9sfG5gC+NLJcUiQOZUT+FL1rkoj3c3H10Ajt7W6dKzQATrrB4Wi?=
 =?us-ascii?Q?zRYHLqFq7MW3KQYPbKFwqSOlz+0FzEHboC8T7aS1HGtUMBePW8ANnK2owPVc?=
 =?us-ascii?Q?/hOuRhANo1WonEFPwFiI88ClTmt5JxFCJ0DjwbREJsMiBLfs+RGrkqSbjsyb?=
 =?us-ascii?Q?S8a/tw7BhcEX3ZoJ2EIGC9BPRMuI+mpuU4oQAOYLkcuk8UDcJrfhOnauPtGH?=
 =?us-ascii?Q?Ge2/MkIR25SW/fNSnRU4NUSSF8NzAw2GF7e5wall52OdMwS8f4w1WgIKaGBT?=
 =?us-ascii?Q?CAlmpWdVo+Gd9nAE8kR0NU6ibFxWsKNeCucforiSHEeh1YDxqY5Qb6KWYSjc?=
 =?us-ascii?Q?OBgsN/UXkFibdtge+TC1CBm79/V5lz5+rvjPIkDai4YvuEurIURN9ETs7P9c?=
 =?us-ascii?Q?q/wGeUtRS8j2xvEcFlC8+9ZZkf5tfYyn+q3bs3YkmF1fdte5Mbdlre6uD1xm?=
 =?us-ascii?Q?SsY9wkaX/L4r3vbr9Y3TUcL1Tp2EKAGieiJwDVJsiaiYapLissFQ9TnxUobc?=
 =?us-ascii?Q?tMSfsRTgDiWJC4VGBFhtfQLIBug8PrG5o7oivZ2su5OWi/rLZfRk/S7GbC3m?=
 =?us-ascii?Q?jQsw/JY5cYs0q0lrl1oaL9UeZgEj3lYEUEjybZbvPW2QXVNlXx8Vv29WnwZH?=
 =?us-ascii?Q?HRIvsO56fp+GUDC17pYxvZfmamXIi3hDYOjFsO3p8ZsjtuuB2X5JUcAvv7Ew?=
 =?us-ascii?Q?Juz20ZgvnUi+LyS4H6WB52AOaPA4aqJkDHAg3xjkwvi/IKN96GphAccYoDec?=
 =?us-ascii?Q?oPzfkWS7dELIcTeAIicuAob6z3KUEepUkX2kZHEGJK986exPGHHiaiwlhKCL?=
 =?us-ascii?Q?RABUD59gwFeHGP2wG5Qr4wyeAg623ugfDjALAcrMvoX1egRqETnrnFzG7SC+?=
 =?us-ascii?Q?fv/c4loy69+krhwNhKqLUwjI+swvFOGACWTw1LT6JE9OnZkUklPtKhzIAe8r?=
 =?us-ascii?Q?UkGLuOr7mXXTgiqoy8cm+goFOI2HCxXTkmq4Xu+67Tz4uL7lP56WKYx/gx1N?=
 =?us-ascii?Q?zs5a1cEn1ewOuhVb+amSB4UF18KmTfIgnGzqO387NJgzaThNgiaUbZk+cl2I?=
 =?us-ascii?Q?WzDUpA6+TcsnOrN467cyu4B6qTD+wXEJDtHVMCJDAXlVIrgSs9am+OCFaqp6?=
 =?us-ascii?Q?JvA81YjP7SwM9TCQnjVsdBTdyk4Q0psZkkYfFJEHbf5z4jkewxOQSxs/LJPN?=
 =?us-ascii?Q?ZuKRu1g3de947Y68Eovco8enUEnn6placaUp0W4R227DsLL04JSR5nzS9qDw?=
 =?us-ascii?Q?xj7bKw8+el4bkQDwnfrR45jgiKhHJnbf1AKSljr+8+oSpwDI/jYclCMwZqHh?=
 =?us-ascii?Q?dN3h3Tm2JQ0RnYB8unUjv3ANVwMS+aWTABbB+RTD4ZXU3LrBFecAd7p4YMpE?=
 =?us-ascii?Q?qC94eSR+yVmjCFFssqamnHH4V45RxOiInS3jmmltEqfSs1MTiv6h8OgjTB2a?=
 =?us-ascii?Q?kK06wrrUFyppn9VTG0da65sceSNkkWI2LKtAspm4cF1K6889kzXpDvBXeiC5?=
 =?us-ascii?Q?XsugvjAOkeHM98oxOP/zyIeFuS4wgDscmEtwVhRYS1r7vu4xc8QqC5z1ICY3?=
 =?us-ascii?Q?cm7MvF8adRLv1dQmX3SJcmkWOBUgSaAg9JndeGYrsbQc71wDfRsx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87738731-59ea-409e-a2af-08df517d23d8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:36:42.6138
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /s+CBOCOfduvexmSGD7VwjLnWPefhdMtfEH9fDkZZ+hEUukhLQNmv0NoXOndY24sqvWe/kZjHDvVmrdjxAOmhDJmCk5ZbFhO8m4lcPlzXp+fGQjy7O+X7WX8+J3b+9bQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR04MB018611

On Thu, Dec 03, 2026 at 06:31:05PM +0000, Lee Jones wrote:
> lpi2c_imx->dma persists across transfers.  On a DMA read, the
> disable_dma path frees dma->rx_cmd_buf without clearing the pointer.
> If a subsequent DMA read fails in lpi2c_dma_config() or
> lpi2c_dma_submit() before lpi2c_imx_alloc_rx_cmd_buf() runs, the
> cleanup path calls kfree(dma->rx_cmd_buf) a second time on the stale
> pointer.
>
> Reset dma->rx_cmd_buf to NULL immediately after freeing it.
>
> Fixes: a09c8b3f9047 ("i2c: imx-lpi2c: add eDMA mode support for LPI2C")
> Closes: https://sashiko.dev/#/bug/linux-17d925e1-8c99-4efb-a920-2c90ce2b53b5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-imx-lpi2c.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/i2c/busses/i2c-imx-lpi2c.c b/drivers/i2c/busses/i2c-imx-lpi2c.c
> index ecf2bed01b29..f911b3b7367e 100644
> --- a/drivers/i2c/busses/i2c-imx-lpi2c.c
> +++ b/drivers/i2c/busses/i2c-imx-lpi2c.c
> @@ -1097,8 +1097,10 @@ static int lpi2c_imx_dma_xfer(struct lpi2c_imx_struct *lpi2c_imx,
>  	/* Disable I2C DMA function */
>  	writel(0, lpi2c_imx->base + LPI2C_MDER);
>
> -	if (dma->dma_msg_flag & I2C_M_RD)
> +	if (dma->dma_msg_flag & I2C_M_RD) {
>  		kfree(dma->rx_cmd_buf);
> +		dma->rx_cmd_buf = NULL;
> +	}
>
>  	if (ret)
>  		i2c_put_dma_safe_msg_buf(dma->dma_buf, msg, false);
> --
> 2.56.1.911.g883d8bcb20-goog
>
>
