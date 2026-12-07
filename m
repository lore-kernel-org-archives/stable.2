Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661009;
	b=uVPfvFQDZGOftkfhdQT4LLe+8V2QSaErRjt07i3rH/K/stnes0Fv/IfGphDC520MuiHM
	 IwaQJ3wCmMHd77cBldhBKM97GWA6hNZHQKg1xhKKJ7LuzpcC6EgfE3fhm8u3FYIkNE15b
	 AL8B0D2MVADjz9QpmuyLAF0ds0q/0yQhJvFGjAq7De1ZzbZsVhj9kBQzktbDb7qnfyhSF
	 lpcnt5MPLkzJKg9xjW4KyoQmAkmTnEWxmHlNH5z097WWbHJTShM4cYjVt8rGrSOITQEK0
	 41X4jKsK07koE+tzrd9b8aG4EWyKg+MfzKOSAVEHtUlUu8MvPCYHR6rFsBY0yug19YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661009;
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
	bh=U4zGhGM/nXUCuD11NxTYsOnMJ/cnrKcO2HjrlfgtN+w=;
	b=mSekmbgzYuBwiEitvbs4viRefeOanljtnZxPYLT0wDsMvmFkitkcDlN2tbSWu37iPaQA
	 rgoUlCvyAQfl9bofwcVVxw8ERF5zb2x66hkxR4N6HysyWk4zkH9IQdk3tzDK8uCAJO1dv
	 uv32Rf7q2vUhw7+LD1AncJPT6v5cDL0591JUm2wnqdYrlMlPeOTpC1Bj9+MIgL7EWzBP1
	 emHyAkQBzx0UNJY2rdQXpgZuSA9whkFTIEL387ELgW5roN5azecvViEyMVU8s7JsANYTU
	 PLTtkTOgRe3b0snqHCvYqWC1vV2C4qAEJ7JY/kqs8h1Y5hZTUHaRBbIbRaTwhA69KcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GYFN2fLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.52
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010052.outbound.protection.outlook.com [52.101.69.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5B5606A332;
	Mon,  7 Dec 2026 16:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5B5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GYFN2fLZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TMWeKJO4QMXQJMYLjUYlE9mjXy+BBPkF83jwtHcD3FgHYQLkMnKmoNe7xK5nbNqrq3D8TJUHjj5xWyIHIROjjKeZlQ2MZaEu5P9H8hnQEWKjn2KKzoUYAB84Pi23obq8t97IjsXTRbRp2GbCihACCxaeccVLYDyYPf669mhUdyTEsa8IOmOHShSJcSNCipWbWQEigtKPi7kaYgAE2mWVXVwRpcmfZmi2Vo3tX3RAjAyP0Ij6BzPjX7xdWXu/kBAbKXR8kCHT/B0EFwqb5jsS8icOiIerDyM65/bVDTXboWZbqq8tNjsbcJYrFehBxAxGWmfVXUlGq54IxabHD10nsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U4zGhGM/nXUCuD11NxTYsOnMJ/cnrKcO2HjrlfgtN+w=;
 b=jj7NNXfTgvUanPSfj6bq9sC68U6+MK5fA67mc92uoH7ZcwJgzrt8O+xIZjIezGclzWgNmNON+NZESdG0rfxCPDcHPXUeRCettrfSLpx3ff/cY1csM8dwp2Gs+xRBxWZjhCx0I7CxKPUt/yl2MxloFI9k9ie3J1JtzlCGRfo1NPwgakcv88TdhCJ6xztOgAt3Lea6LJInC4qmaxc4FAG/GRLSXT4URze0Ja2U/latFlSghbsubTtIIOD/aj9eqA944N2HVdXq/RuLnRZlYWmLaGJhIMCj7BzQBWm3D/PTXurjZncPzQ40/OLEt2kPTspCuDke+HsDZpdW74p1PgVH2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U4zGhGM/nXUCuD11NxTYsOnMJ/cnrKcO2HjrlfgtN+w=;
 b=GYFN2fLZlXj0dBk7H93OzvnPm9GSx47sd7I5lOM+FsDSsUvvGsCVFskyygwecUIRd8V6QBuJncj/3a5o5tcaxq2Z8uUcJDdC48ZzVohFMiCvqEtU2s95cKTM+9bgrjXhUOkMS1W9V2SXYYNoVgPrgcNFD96rCQJdyAznjNl/deFnEYMYfVk5FUDmskUK47odGAarEA4EQZOzuxMLk6Dt7bcldSJBY7vFzSiJ+od29TZUi5cLc/rds+vWqRd0EAbRnXTa1AAsZfaUwpG2Bz1k8Uze0cD2A6UVB5Ab7G2XyfMVAlENht3Gx1puUeI5cZEB4UwbGeLex45H1XXkh6OAvw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB12121.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 16:30:06 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:30:06 +0000
Date: Mon, 7 Dec 2026 10:29:57 -0600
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
Subject: Re: [PATCH v2 2/3] i2c: imx: unmap the DMA buffer when a transfer is
 terminated
Message-ID: <axbfBYgaTqIhRzrX@SMW015318>
References: <20261119134225.265242-1-mehmet.fide@gmail.com>
 <20261119134225.265242-3-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119134225.265242-3-mehmet.fide@gmail.com>
X-ClientProxiedBy: CPBP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB12121:EE_
X-MS-PublicTrafficType: Email
client-request-id: 54f25a8a-58de-4104-a599-7b4c7c1fdf9b
request-id: c74bb8d5-d204-4557-4c92-08df547f5a21
X-MS-Office365-Filtering-Correlation-Id: c74bb8d5-d204-4557-4c92-08df547f5a21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009221227099003|261009223027099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	c9d+bGI2qdKbQLzYoJz5hH0hKwgFzlMkVu15Ka6Ittxl/86c9UcsiWps+J7plW6/khHPuJpfikvNRFrfzePoU+OVuY+yiiSdTbL4sY0S/uIG88UIv8VaRRORnLrGUyEUl8TWm2qi4vepqGY89EzN9lJ2xo0x8AzxIl+/OvFzCO06thDhLfQtWo4lyYRUCfPh2az3OiMa8JxQqHTBZhWs8+Zii+rT34lTY/aSBKHk8pAyKn5NrQO0TxMBpDHDEEqVaf9+sGkR6TMGpXYfm16gAmXA6K2qJKQz16rTFfAZ7NoG6ywXqkdlumLdHgS1sNVJmrMN0vP+uE4q6y0PMbjVqgtmKCuEdVG18/HHsdyOl8aruNZHK2UgZm83OhZE9cJC4Ev61x+4GFMZF8cpIXh4pSZpIaj6C7PfSjWRxPq0qJxLXG6cKR5ZV1eTP0/gFr2osFsVlFvGeSE557ITTg/DsVfumzq6lr7uYYL7trv/XSslWr/7C5e3eMYdqlC8LykHfiQyNydhuO8FiJNqzZqsz2PBp2ld2SrtxGwz0njz/B8UAKOaAGS003aLb6a1ntntkP+RJKdEfQGyes1aAcmjSBjVOQ4h3cNdMhB2q1loJu2Q5He3jT3zs1/e3ycD6ou/57t8JU7LIAShEq7sKoRz9NS7EUy6JMQrzZUO17vHdtw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009221227099003)(261009223027099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zrxT4nAhgrduT18/tajLOqyRJRwgProwcVke19JSkHmZBUbvjB2T/efEKP/6?=
 =?us-ascii?Q?0RI67r/kEDLQBRNvJUf0X7/4VFIbO/79KglJ6jUAWSJWGlB+nrLI9wJfGkg4?=
 =?us-ascii?Q?p9y8/zuoYZrbBx/i3KJC35zINWl0y/zWsjmNCCuUL1ZckFd3OWP8ha0BJNIW?=
 =?us-ascii?Q?byr0LfTcB9wrNLZRJ8NDFYeYrOgSOE+EHYzu+HqNhNSLYhiCNN5T5EXpTUvZ?=
 =?us-ascii?Q?dSLKrHhPcj+ytn3jhs5yXEL58auuZdZpS4HjD0vCg/DNTB61iaIrzftByvJL?=
 =?us-ascii?Q?sakrQTE/LYdszfForL1x7ZciSGt9vUWxWOOJB+TXcb7lEHXbSvKppbDPtmac?=
 =?us-ascii?Q?Kg0W1bZ4vOtYOFnu7cZmobRth+bGbupy5xvEyN1cmSe1UskUpjxBaTox/koZ?=
 =?us-ascii?Q?+guks/blcfF8nhcGE+LSkdoKaa7CB/AiJaidCTMbGE4XvVO5MxjXl4ENXRmw?=
 =?us-ascii?Q?VjHO+l3Os3x6q/p41UTovG+qGVgKH5BqMK2ZhPqcwqtiPXZNwFNLSX0c5wxc?=
 =?us-ascii?Q?CPJurmMvC+8h3tEGQYeWDr/JR3p8Lw7Zj1KtLKitv6z+W7Xw5nj64YZmJaod?=
 =?us-ascii?Q?LUeSKFo3IJJPY8hK6hlhXIggsJJddxSUXwAJVPVVSumHyQSwFhuB+hManJCx?=
 =?us-ascii?Q?8S338E+L6B9zViWFUfeH+U2otJr85cesVShDKu54jPHirAHhpF1cQAoXkT1S?=
 =?us-ascii?Q?RKzDnSQV2rPqcp8UUmB0lfj+UkpbdAyRqdzU60fohvA8MkIJcJ1Sq9i//mAy?=
 =?us-ascii?Q?o4YFbCS7S2F+5ee6alubEuWvrN1RvyWAvgG4FSJZwuodhvLorg3jfDtwhRbS?=
 =?us-ascii?Q?6WcAGcGtf6JmKJvI/rMmm6d56zicOmGGwkVcB+wJ44D7HbnHCxexW3yyKRd9?=
 =?us-ascii?Q?lJsk+uf/opqI/aJ7f+a6h6k2iIk9u2fV772wFkWOK4MJzV9Rv1ax5dwlyb+M?=
 =?us-ascii?Q?Yv8C+/J3C2ViPxM/TWkEz0QAzddUHxfvd7R985ZuEBB/suqLSWesHftwByKM?=
 =?us-ascii?Q?WR/5GBN7DQv8VJlfxQVOFLY06ak+/CZl+GvitWBNqmcZyaoS7KpiatgP882I?=
 =?us-ascii?Q?x1UlwNZUvDk1vHtOePHn7MItvnoIxYcH82/ScOxP1pVLw6Ix3C7oZpiWy+Qp?=
 =?us-ascii?Q?loUA5L7hNIUDefi2toPVR9DDoVd9o0lS2GP3qbZ874XpyhzTu7npQQ+UEW7Z?=
 =?us-ascii?Q?UiLNNwSBgQbGcpFWgRe9rM8aniMHp606j+3rEXUMxCsjjIYdoeb2yzBKc/TY?=
 =?us-ascii?Q?XKYF4jCf2FkJXqbGUfh3JZD6SSDTvfqVUxeHL8ULk32SAeH4cbs18T9Tseju?=
 =?us-ascii?Q?tjTbBvlpvDeFPPROm/UGBcxiAWqcKCFbPy/BEDP31UFf7f7YfhmpB8YDx2gT?=
 =?us-ascii?Q?wDyReuwMDjTDj/W7aIUkvaajXyS5HI3ZU4lVVOeNaeLNef50RT4Y91h4K3mN?=
 =?us-ascii?Q?AcXfEE43mrghpMU4SXCiZerNctF3JK2nRVhOrF7jowWwRTwJr8sqwCYdA3x+?=
 =?us-ascii?Q?OnIB1+O3laQOz1KqqjgCQVbFi4cTY5UbJ5CEv58Vwr0yKDQcza07MXMk5789?=
 =?us-ascii?Q?RWBpFfE5mGsThFTsjc9m2QpRciRqPMqxdK6AZd13e7Ww8EDkWdJwczRUHdWV?=
 =?us-ascii?Q?qzmeEqrgT3277MzBrmWttE59VXhsCa6JgGkbLYfhNG6tacpgqtJAbqwwwlEJ?=
 =?us-ascii?Q?GVlz7vqla/cC9P0H9C8RVOlMfZb0vocmAFoW86CJIC3CebShiRyHTCO6UftJ?=
 =?us-ascii?Q?zpwovBhwvxQ7nN/yY9NYk7qI5SFyOU7TLWY7KXz+4fE8rYwsSByc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c74bb8d5-d204-4557-4c92-08df547f5a21
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:30:06.2392
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QOszjz53VA5T5DYVRTsZFww6ocQQKbYrCmAIHQsArbMvVdkoYJfNIsRtByjqub7FQj3yGKJMEDd2ivfRBIirBC6QcLW4nlicd2Tt1RI3TAY7+CUABulRPpvF3aVhqsbu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB12121

On Thu, Nov 19, 2026 at 02:42:24PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>
> The buffer of a DMA transfer is unmapped in the DMA completion callback
> only. When the wait for the completion times out the transfer is
> terminated, the callback does not run and the mapping is never released.
>
> Unmap the buffer where the transfer is waited for, after the transfer
> has completed or has been terminated.
>
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
>  drivers/i2c/busses/i2c-imx.c | 41 ++++++++++++++++++++----------------
>  1 file changed, 23 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index f20727ffb5ce..fbfabceb29ac 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -469,11 +469,26 @@ static void i2c_imx_dma_callback(void *arg)
>  	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
>  	struct imx_i2c_dma *dma = i2c_imx->dma;
>
> -	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
> -			dma->dma_len, dma->dma_data_dir);
>  	complete(&dma->cmd_complete);
>  }
>
> +static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
> +{
> +	struct imx_i2c_dma *dma = i2c_imx->dma;
> +	int result = 0;
> +
> +	if (!wait_for_completion_timeout(&dma->cmd_complete,
> +					 msecs_to_jiffies(DMA_TIMEOUT)))
> +		result = -ETIMEDOUT;
> +
> +	if (result)
> +		dmaengine_terminate_sync(dma->chan_using);
> +	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
> +			 dma->dma_len, dma->dma_data_dir);

Actaully, your patch have two part, first part add helper i2c_imx_dma_wait()
to avoid duplicate code.

the second part to move dma_unmap_single() to these helper funcition.

Please use two patch to do that

Frank

> +
> +	return result;
> +}
> +
>  static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
>  					struct i2c_msg *msgs)
>  {
> @@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
>  					struct i2c_msg *msgs)
>  {
>  	int result;
> -	unsigned long time_left;
>  	unsigned int temp = 0;
>  	unsigned long orig_jiffies = jiffies;
>  	struct imx_i2c_dma *dma = i2c_imx->dma;
> @@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
>  	 * The first byte must be transmitted by the CPU.
>  	 */
>  	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
> -	time_left = wait_for_completion_timeout(
> -				&i2c_imx->dma->cmd_complete,
> -				msecs_to_jiffies(DMA_TIMEOUT));
> -	if (time_left == 0) {
> -		dmaengine_terminate_sync(dma->chan_using);
> -		return -ETIMEDOUT;
> -	}
> +	result = i2c_imx_dma_wait(i2c_imx);
> +	if (result)
> +		return result;
>
>  	/* Waiting for transfer complete. */
>  	while (1) {
> @@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
>  			struct i2c_msg *msgs, bool is_lastmsg)
>  {
>  	int result;
> -	unsigned long time_left;
>  	unsigned int temp;
>  	unsigned long orig_jiffies = jiffies;
>  	struct imx_i2c_dma *dma = i2c_imx->dma;
> @@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
>  	if (result)
>  		return result;
>
> -	time_left = wait_for_completion_timeout(
> -				&i2c_imx->dma->cmd_complete,
> -				msecs_to_jiffies(DMA_TIMEOUT));
> -	if (time_left == 0) {
> -		dmaengine_terminate_sync(dma->chan_using);
> -		return -ETIMEDOUT;
> -	}
> +	result = i2c_imx_dma_wait(i2c_imx);
> +	if (result)
> +		return result;
>
>  	/* waiting for transfer complete. */
>  	while (1) {
> --
> 2.56.0
>
>
