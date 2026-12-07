Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664801;
	b=EIyJogNN0hhmnYtw69Q0K5szehguPVImleGuhWft7/lqUNHIWm0slhT69+2cHVgfSDCB
	 riNnpAWlDNek79GCNeP4BmKojrEKlizuJasSAyY0+jpi27+FXLJpODTSKanxJaUfZyvP9
	 n9+Y/wPLeIRuKI6lXUj3F6TsIQsY+uercUx+8qssgDBPRND6OwevW6AaIUz0GnQUPE2ma
	 dSORXKwTmR+XjxnElXeTyNbT1V+pKvCPNIoxqil/l8pTvnJX0jd+bk5qH1ZGsc5t1eFL5
	 Yo0gIrf/nbBoVbH1Bvt/CrvMQWRO2E2+M6Xo6zzQdUuOIAqWXx6tBk3Sniju1CHOI0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664801;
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
	bh=9E0ow6VHkBM9uKupznNAwj9Sbl5+AlwsRb+ErWA1nM8=;
	b=jUuca2REDbszKN3rAEX81tTLiXGs19jS0tddik7/aFxKCOSL51t8eAnJ4/5prcuxy2Dn
	 V93ZZj45WRbMTM4tUIysmeVBMG/wbcy98aRbVHK1F0aAj4QoqRRVfS4OwXNycAQuF5Ox8
	 p8k7s4Ch03UlqOezdjWy1ewTzU5LNlPYMUfZW5T4FEIQXme/yNCphelmcphaCcTGL/6mI
	 /sP7VFkB8oTXbdOxhXoBYKi5XAIbUHkCGQcuXA0XSI2U6aMF/gdpox7t9y3qr0Y6J8RRP
	 vklSkcTUol8E0DTgKvh0d2B3v1v+1n+uhQRxY4DpJ6ppFr/3ASG4NQdBQR/UbyckUvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qzNl3ohy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.53
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011053.outbound.protection.outlook.com [52.101.65.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AB0606A31D;
	Mon,  7 Dec 2026 17:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qzNl3ohy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SoaDwKUg9nvWAJGIlSEBuIcs2TsONyKX323QkbP92RbVLUnRDNBvqRfajfpdACVoAJYp5zqy6Waqct/+GiSZfdGLWMWQin6UGF3NVd4KJtUNa1dY/lZQvin7s0hUfkG6hTEszSQcrPB4o374ouxbelQz4Cv8HUWoo6DdbeDnv2kTmEU0Q5TtrgnXd3maU2M3XxuLTnW6BPX+bKbqjcVN3JO791ODWLIpI4SwmYvJzR4Z2OyVnEuZN2/mZt3Er3l0vwwO3iymiAgPBRaElKVYaIH6tImCo/HWtTGhSgaJnQgPCLZc5J3twav1KtpuRpF+i//iAo2JnfTaX7paL7mXqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9E0ow6VHkBM9uKupznNAwj9Sbl5+AlwsRb+ErWA1nM8=;
 b=KdTZja/omp8Itk3+bFOJj/1zC7/o4NiHnGHbmIv9wshShkC1edAHqEJpIz+GgqVnWpDEi3jNx/3iFhqrAoyAHFd+ruHd68betfp3vF8n3XP92yUElp5C8G9U7XKSKc2DicOVucFZqZQdGlSaSgxamycLF2UU2gU95YBQFiA+8ho3HRcvkbhb1GF0v3ndAkK3QcZKvgmTlPsCLziIsxpXJoFRNMTx/vzufpxalI213DXaKVmSqjJQ7OV2Zjxg56PbJmRZURhD2NM/zDnw7m3VhXNxmekiIaUIjjwICVoymXPrHhUtIKaVc7J0rsQv0cFKVKqT8iAHD3W7n6MM8TvQCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9E0ow6VHkBM9uKupznNAwj9Sbl5+AlwsRb+ErWA1nM8=;
 b=qzNl3ohyfOyhWye2seSkAuBhPLbql3xHn9sA4VWjyMOrWs3kgKZDawG9G3UdHMxEvGdmfG7fUCHdY4LKNtxZgxlxji5LpL1x+ktwTzxzSEAdLPYW+KkS3KWntbD4i995Es8iMD6JHhtDpTAhVuMIwBYXBq96yZFK9g+HAYMmoiQ2Odg2RBBLWX2qLoUky3jLGIUfj09TZbRtp2PSsFg0vjFOs8m1a098b94fPi+BP7ZsKzdcZtgxNUkPVnZQ03d8nYtwIXlIvF2qkF+K5PXvq4zEcrV9u99soGy06PceoPSpt9AR6FbryAAn7mPgU45qBi0mKdRgkJjorE+kVAFNPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10501.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 17:33:16 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:33:16 +0000
Date: Mon, 7 Dec 2026 11:33:05 -0600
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
Subject: Re: [PATCH v3 2/4] i2c: imx: wait for a DMA transfer in one helper
Message-ID: <axbt0QAaMwYoo9zY@SMW015318>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
 <20261207172344.3616028-3-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207172344.3616028-3-mehmet.fide@gmail.com>
X-ClientProxiedBy: PH5P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:34a::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10501:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2092e5b0-aad9-499a-ab48-acb31aa20c48
request-id: fea74eec-c902-4694-60ee-08df54882d86
X-MS-Office365-Filtering-Correlation-Id: fea74eec-c902-4694-60ee-08df54882d86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|4143699003|11063799006|261009221227099003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	7k5T+lvIM7gMWyYXxFHCbVlGFeMKZciWZvsSWlcbrewbgYlXddg0yIVXbhuPssrIAorKS8akq87j4ywyEwkrurfgA8SdLwTlwM+HaM+fKHvT1wIqWaQUnP2k7RtHPoLES6wrKI1NdL+3yzScrtvqlgKXWU+cIO6kLrWMfwsJeBTK+EwqCKcaGTLPjmMiEqjfYpboKlabTkhItOzCRHlcgbWdAyQ+ENWalNBJNxBN7SURjPCiqk4TZcDKy3QXIvkwiE757wUGhiS8/8reu4y7QppcCdikukhezOFFmLWmlrx+0QrfzaH1nFSc1zl1odq/YZINONZZzi5ULNe/jF69w6NaBx139lPpFHPbO5WS6VvopYcOimchWlWGK7058nhFJ/rVj1EoOzV6GZVu9Le1aEn7DacsvybCZDQlCIyi8ryCCiUvpzJ05TjgpgKU8YqfRzY0Bb56/aRE6tlbD3E5leLM8hSuwtbnRiHruHgtzhnIsHsm4nppstYW2SvQMKIeZnLMnNojIwljENyQ7SDzLRQC4We5LSZZQB1ejOIaPaxECn5yNA0HARU87f5GpRas3kCOGWS+mz0ERkMqX4QTTAT5to1w8N2YBNJvrh/XggRO6qsPr7S6UoKsBKyO42CiaTHcjoM3pnhlItL5z6qNnVp/rwnJQaZ5J0bZEbjVRUg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(4143699003)(11063799006)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z+iSSP2Zqs6nYqZIDSbOBqzsacu2P6otODnkSUyRpTrkfHLo50qGI8I8SkCr?=
 =?us-ascii?Q?aNHXrgD8HL6oYgJrJSMhF1P0Yfkdc3mGhS/CNKHnGKiMBVft8cw5S3uMqDCW?=
 =?us-ascii?Q?In2aof4jvxn6EoI/L2PBSAYS1y+xQbonkS9smnkey2YzuTSsyWyMEWBqHuYy?=
 =?us-ascii?Q?XGCQLaWpj4ZnaKno0TdXnEIrPuOngiq2A/3BXT163+Ws95mH2xNWWkjmBXvd?=
 =?us-ascii?Q?LC1JI4HAX7/91AGSUvuS5erSknBquxeRZiR4NGBskJEDMAeGj3mXjmEaMIUj?=
 =?us-ascii?Q?GvULbQolARBsI39aDirR2poPKidpnHGL3ewEwPX2aubak8BVwgSLqMjbQzjq?=
 =?us-ascii?Q?srdJXW52WQteTgRpcei45XNoHuCfDymELXPoY6ejz3U2dZavsXRXrG9F7Dvs?=
 =?us-ascii?Q?v1ei/WsT/o27xXfo+34S2a5IV49d3jFYvcDilP48m2z4nK6afaz1MAj+7dtB?=
 =?us-ascii?Q?jJDxckHWBBqTWRuxui0atisWn2EX9FQqnjSLUgl7ZLvC89cpG+rGFnQRbaGs?=
 =?us-ascii?Q?7i2++s3J30zmxSLzOUYfF70EHZo+GhkM2Wh2Cui1PlIdKhv7lnMuLDYjhYHH?=
 =?us-ascii?Q?5LwCGEW/P6vMvckf4oPxHgN2A+VbD7q8ELQjD9LDetpkmGmDDbmfMKgKCIVP?=
 =?us-ascii?Q?GtTpO3VVLoDKDB5l/L6/p6g6saQQRRL3EYeeccEO9zypKSC9fRTY9YRfrZ+D?=
 =?us-ascii?Q?1vMP3MWafrQT3V95b0LoKO7QyQGTFaXO2LcGQHk7HLHqbNZbePBm4nON2L9R?=
 =?us-ascii?Q?rE4oNQqpOzRlA8ih2h29He0jDTpeYKu/OyB8qPcgR23Gg5mD646XZ7dWxbh+?=
 =?us-ascii?Q?DFc+y5ZdYdG9xQaVbZO6twulPU4q/4YoiuoSh7ivw8wo8qy7iBf6mm3XoHGA?=
 =?us-ascii?Q?Kds9SuuCYhz0nbi+i5vn0WrNxNRrDiaz3V4+iA8DqgPtwISvieAOTxi9Pxoj?=
 =?us-ascii?Q?LYDoZs9331fcWlABgsR79feuUO7frwP9rVj2wK+0NX/o88ORZkiGAkyZ/Cky?=
 =?us-ascii?Q?WO9Z9VJqzgxCQiLv9HJT9r0WjjZ4Zl85LU3lgco2r/aIi3KJSOuvsqVlBqhq?=
 =?us-ascii?Q?O6d+vWLfrIxdLvI2OtKbJBSCbFW/d4QLTNXTTqQWcbpFg2zGkaiebM6SmiKG?=
 =?us-ascii?Q?o/sSBe6htvc1zrI1PX8CwQt3TxfHqxeeX6crAIQhd4oba9FIQLq+MMCUmMf6?=
 =?us-ascii?Q?bbY/ZW1QmkpfWDRireYYmT5F0fxf1bL1n5gFG6C60PrmR7nHtgAqzckvEGSE?=
 =?us-ascii?Q?4mby1UFOaBphMZ4J10+Z/g2NzGuQIF9qX9BcqgbzkNWuLAEm3/SHra1/Gkux?=
 =?us-ascii?Q?NeScWa0okxONCXB5IUGXZllpbdSYZo6H+qEHYUUBJnq/WW1hbfcUY0/1HJ3u?=
 =?us-ascii?Q?ETELR9VlLnN35t8V0riF5NVtKwZiZMlWJVCSgDNwGPVaj5wnO/M7jPPEJsf0?=
 =?us-ascii?Q?RGFGmICOprlqXa6x8UdhftsVH9lQ1AeEk4blSElAT+S/Vxe9gZ31awQHA1jF?=
 =?us-ascii?Q?+zjopWEWTOIBWaMoZjSG8szdy7QpIV2aD15SdEdiaY77Xv3YUDxbuUJZNyez?=
 =?us-ascii?Q?2wQGaaae0tXmI3q8XoewmiQmjnjb3xrcLIgP0NJgJ50uSUj/LshBWLmMtckf?=
 =?us-ascii?Q?jBQ77PQOBu5+3jJEOMojPHOlFVAc55ALEDSp1Yx3Z0NFl0PQNtLftKh+pfCH?=
 =?us-ascii?Q?WM00ZWTLMNR1rXM3ZhPdUyeQPjHhVlHg2/Wf5oWGi0MWtplqK/NzAndCzNxc?=
 =?us-ascii?Q?L+o0X5kYVkU/tnJfkvofIL+k+f5MD3GIJg4k7GCDMChjpF9D9y5L?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fea74eec-c902-4694-60ee-08df54882d86
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:33:16.8141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X0GTFOANkk+PWllw7UI5eYCvgZBUHOK5zdthW99aJKru3TmcgT11oyInlQFqYHEHDx7CFdq2UPuI8QXXC1BHli67NJ3mY1daNkbdkQBZwLmuLtsKQqnwp3A3hrTTNpQa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10501

On Mon, Dec 07, 2026 at 06:23:42PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>
> The DMA read and the DMA write wait for the completion of their
> transfer in the same way and terminate it on a timeout. Move this into
> i2c_imx_dma_wait(). No functional change.
>
> Cc: stable@vger.kernel.org

Nit: needn't CC stable

> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
>  1 file changed, 21 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index f20727ffb5ce..d8b4b1df2fa8 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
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
