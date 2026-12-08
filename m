Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759586;
	b=tg6radlTX5YKdZThWiEfxSHg5OGsAevUXO1YGnj084xDGqbRMogLV/0fqvIDhc9P68Gv
	 P3Nt+WUwA468q0Ss+p3+NPJEEUMbO7YODYNYxh7TQXp+Q/tTzxNVF6PCgiw3MLv/ruz9Y
	 iuyFbezbJt30XJgZDjVdNWkjJDS9ay8BQTeIyjTVYpA2KCSkGLpX3SrT2H9c7RGU/JDeK
	 07PpO+NVnWt9SabmX4n5B26NmceOm8vfhTNeB1NnVEUHBnc7Z05kaZBospDqcDcuv3g7P
	 uye/CcZj92y+Po9J0j9RjJI/aslpuQ0TRf1OiFjNxM8hDyfOuVEiRymVgPVyEJ3hzmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759586;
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
	bh=8X3VX1FNkQKYLpEpvMrb2TFMLI7zVN14Hkiqv/BINto=;
	b=5S7WvFl2zUll6wSYg3kQ/Awx3jknwMGfijQv3IkUb9YooC0A0GwCDBtqNj2TSTu7d7jl
	 hM6llhiG8UR6Ob669xmO2Av0SWgaTDot5eqvcUtEQbLjzSmg1G8oUKEQfDpNC2vLogypQ
	 gceV8yuX6/buxjQ6BnqiCU6eqATWHBT4x7TqEiM5z+Am0eu/j3VPF35DxI1sAkgxcPnxS
	 Qv6D29dKBFDrfjt3t0Gh18zkuKpNEdCB8/HbS230btVEDa1WIagXUvljdrVcTubRihyH/
	 JTLbuTEWO5h8PQpCFxy9ymcTf7H9Jc5yj0+WlbE9oL6MQeKBUzlyhaW5GRELWQ59gIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oipxPvIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.56
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012056.outbound.protection.outlook.com [52.101.66.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AF5606A31D;
	Tue,  8 Dec 2026 19:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81AF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oipxPvIk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JCfMZ8KI2SQarQ3B0RzOTGC5qh/BsvE6swyo7m3kre73ysE+iNluvSlwbQb/7Uzouf1MMb9D/ypSWWoMTSW+vIpw38aT1oKBTN+ZNUrhmmJiWVCw/6eUQAdkpoRd9bznK1wHivnfVf2gCJmZeQ5tYUwxBFSBokHx9cnfKtv0vG9WsM1BZ7pqrYRZVGC0+DQpm0jhycSWCUcpVGFxriRT1nVOGdfmlqSVipvBd1HeLRGFeDX+nfVnFFNJ27CEqRQGY01feQDE9XGbGuKJurzvB1WiGlaWKeEe3iIX83ghBh5XE9InTOgyXSZNWScuoggL9pazC57Y9hUX2Y/UQTIm1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8X3VX1FNkQKYLpEpvMrb2TFMLI7zVN14Hkiqv/BINto=;
 b=Mn7dQYfZXlBVnyeO02fcnfezgAAJLE34WY68BYoiU3C/kIUiEFAPYBjuZDn4fKTod7rcymNfLOCiGEl5hpwRZGJ1d9K0bD+N+YxSNeLanu7tiehGIdrX3z7wqe7UvWw7h5q/+m9F/iuKf7hC6HRUrAH02y5hOIEoVhWOrymukEHXGWW0gN2B/pQxDdNHBE0RaQt8DQPpKHvThhG7R6wZ7Cs945t2pYvpRJQWHyHezUtSc5IAC2hn16UYjjk9qx8h4F0Nu2toI3glwCcHhMEk5tBbGsmmko/0kg4GYjeYx5G9pi2ezqGhxjdKleAv10peav71OQMCuLF9mC1ogePwZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8X3VX1FNkQKYLpEpvMrb2TFMLI7zVN14Hkiqv/BINto=;
 b=oipxPvIk10W/2PeSNiB8QfKIHn6JAEn9GyQSe/Jbk6s6oMj9R66bcOOlo8rZwnseJ7TLV56vwhPt9IK2JCHfZslxtHVXdK3ISEShIUHuo33wOEQ8xVqI3MaoqwjrS4Bae1Ka2rqTKTIVVonnaAKM/QdxgyltvCQ6Um9MUEGWn5ZrYmwWbcAJcFTxcDB24eI2Lztln2vx4NiHdYtLQWkSlVTrjTuLdb+RC08zXTNe+7rltORcNQTMFKDuCLjBNzI06BSRGnI8vzHeYWCfj6s/gsrnNKYOGH+vYjFbltSRJKzp0LJe3hl9CfbfAYXJx9+xdLfdjjoOv3EaQrx3jTN3xQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11422.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 19:52:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 19:52:58 +0000
Date: Tue, 8 Dec 2026 13:52:49 -0600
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
Subject: Re: [PATCH v4 4/4] i2c: imx: return -ENXIO at once when a DMA write
 is not acknowledged
Message-ID: <axhgEVMOQDYU4Dmm@SMW015318>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
 <20261208181036.1795541-5-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208181036.1795541-5-mehmet.fide@gmail.com>
X-ClientProxiedBy: CPBP307CA0014.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11422:EE_
X-MS-PublicTrafficType: Email
client-request-id: d2f3bb6d-3dca-404b-b331-f5a4fd082a0d
request-id: 088ff942-5f39-483d-edde-08df5564db8f
X-MS-Office365-Filtering-Correlation-Id: 088ff942-5f39-483d-edde-08df5564db8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|23010399003|366016|376014|7416014|4143699003|11063799006|261009223027099003|261009221227099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	10ky7MwvMYlOyrshA1mh/3eDlsYO3giQ8sfO6KLgOqDv2ST2AATlSKtccuibjMw65vEGn4cX7AwgNu1gbLNmWrc/JFXJbhgP+8ypFKmWIHTGQNOSwIoipG84hKvAPA8H1jAx8eCi0FpNjUwIM86mNaxic3V3LHqjRc4e9uW1QAgR47GjfqZTVlMGInaxuGxzBUHVDF9lVD6IDUROE74qm2k06qdGmJk8v8Q2WTzE0s8zm4zK5k26pK9WNtFoVeu3hlwTKMnT0n1VK7lKTqcWFQpGlT32yJfU02ZNfU9OMX9Y8MP+SBg7cYeis9zb5CsnFsnibUNCSV2Y3xyiuTNO5/1udDRB0j3VqRLpTBfv13fW+u3KpTpH7Kzcs4dNIbQWtI5DdAmTbsufgs733vR7DJBkViBuASgXJEd9hjCGPm1AlnMvmMKbprRhgqW7ZLoX+hyeeQGa9kT5oRNgAbvBcUaWU9jccxNFjt0iOV9q7IE5ejQwF/fkezl1lZSeLbaa5jnGpZp0IQtZ7FIaqGX37lCt76CoVcz4PnYJURFGEXVpXIX3ajNdHmlUVSdkj7bqAY6nWpAETT3z51BNlV6Ce8r3XeqdyIZXahvv5De/nkhD8n1bFLPzuA1mM2/E7wQeeZYATYWO4OyL/Y5C36IvUz7bRBXXsu2qtj6j2slt1MA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(23010399003)(366016)(376014)(7416014)(4143699003)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ztxtup3rDs315/W3CxtTr48APxBQhpY2ti2jYhnG0A4ydumKnzjmfQFkSiZC?=
 =?us-ascii?Q?+p/xj9STdOfUanH2CWAERtSEsBa3ivEskq+x+U96WFboy77Rc/2oNTywzQbx?=
 =?us-ascii?Q?z5Yapp+YJn+tNpF4QzSxPuwXVPrxFXdIrWmxGIANx+jlfApW0T+vcajwtrWO?=
 =?us-ascii?Q?KJOld+Kj3UIcUzXOfdodkWAtKWOPpmkO++RY0V6tzpDgDb9pFA1j0EQDnx3b?=
 =?us-ascii?Q?uUEPVCGT4atnRN1vumn32Dt64M8dDhhNwwW9zmYyPSPsUaDTqzRt5y/vV5xv?=
 =?us-ascii?Q?3pJTQYh996uzCdA4h6RwNtQchjgjv5hkWi2k4marhhkIJz5mon4UgQQGlz2o?=
 =?us-ascii?Q?D0X2fw5Bc60Cp7vf1l26Jlby2kOr4sQc1BcT07xz2R8kWZKCOFzDpOA9zLEv?=
 =?us-ascii?Q?y8krtbiqOJGgHckIgYzj1d8txbBguU1uRH6q39ijwFQgGOW1gxGufdTmWmwM?=
 =?us-ascii?Q?7+9WlTv79vTC7oJ1hKzVP3Dd3314AE4gwzTq+uQkooFyyvoFaWgSSzL3eShH?=
 =?us-ascii?Q?GE1eqhWuHtGLrAECP+3QrnDR5ObQjY3zLBo5PoqpsKoMm+Za6tHWUjfrYT7s?=
 =?us-ascii?Q?1NlH4dVfl0hACxZQzbICGRFxoUZqOc5RIbrHamhR9CDkjTk+JN8YfKULGB2l?=
 =?us-ascii?Q?FDoqGffhhETnO5ok6CriZ8eR64iPhoEuUdUPVN8rIDwm8/V2KJXRhsfC3nPS?=
 =?us-ascii?Q?+2Hy3fUMJpNXXOg+tgNz3+e4l1x207uL8gzwp9JFJ9Y8jmocPifPXwa2i3bS?=
 =?us-ascii?Q?difvhVbxlsqtHa61nyuksK+1s1j/C7w9uNjNW9dO9ePallGsXOY81YEfMxLV?=
 =?us-ascii?Q?e61DZ8HJAat3cmf2QFteYB6wZWIaTJ8ibch4ei4uMArFJuAdUD2ajSBBTlNE?=
 =?us-ascii?Q?r6sy9Ale1iPeb7ZQlalMkfctxDYKC6VW3gaxfVrBVRNpA7LIy9rOposeyt2S?=
 =?us-ascii?Q?/RCHWysiCiKKBhAzWuak81ZCwnpFMRararMFqZAqX52aIdBvCYg3/hbkbltY?=
 =?us-ascii?Q?LI5Tbnan6dvFv57QcwT5rI+NRrrkqj6oZ3tJEPw90vGTrtGvvJjZNXL2NLA1?=
 =?us-ascii?Q?MgQ420WWqCuYpBrzhNnlr8qGOHj2wb5Fx7Jb+Dgidoo+Sqp0EBdK7cIytpH+?=
 =?us-ascii?Q?9Iof9d+OiEMKzGNeGk+8p/Z7XRmHLizJSQbvg50kznssEQVi+zvW8/A2p/+p?=
 =?us-ascii?Q?5GO8GC05UxemY6uDsQC54ZYt8qZ2CHWamtDIoMUdWtDc5r2/m2Ce0ezbTKHF?=
 =?us-ascii?Q?B0tPGi3ask/Vzscqof8LVgVIDnegnbJHK7nSuNAtC/CeMY2UCzOkytIwwK1K?=
 =?us-ascii?Q?dZMKr5rj2CPJGpXbqwSCkvDxjtC6oC4OQS85QiQsQwY3SgdlnFZwpuSHhkYl?=
 =?us-ascii?Q?Ay4bKjn5vrRwSinKLRatkia+gAwIVwnN0BzjfHt5Mf1TrUMdG/V8m5KrorXm?=
 =?us-ascii?Q?OYbGYR7Q5B7bWCVrMMOFFhqXf8Gq+iYC4csvj4msGaiXgo4ieInOK++xe7sX?=
 =?us-ascii?Q?zEodX3QcWSJol2zXJGT0Be88rVqflszrlfw7kmnA1gwdzDexalmX3neFMwI8?=
 =?us-ascii?Q?i+bk597mbhDl362ohBDJRGWWm/SARtxjwrs3J7b0AYzi7jb3CPkmH1uKxQ/P?=
 =?us-ascii?Q?o8s3nMvcI1gf2YvoPUSPnPTjNJB5XzyCrQmM42Yna6q9wkn0AGjxbHB8x/IH?=
 =?us-ascii?Q?LzPzI4io8eJsrD9w+PXm0kOxBeIdVgb0QyaFQLJSoVayU9EM873Ky+d44WHe?=
 =?us-ascii?Q?yK8FedH/81BHV7C92b/yg0cRZffviw047L5WQOWJuWXug5LrMawB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 088ff942-5f39-483d-edde-08df5564db8f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:52:58.1302
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TKQ5NW0ItfF4We9I3qsbjVAgm1Vm3M0v3uRK3FNmXIa0MhuhmFmrmtetu7PiV3Yjluf1gf5Mz0/RQ7NoUGFkyrtJUhzAVVT+qtnYotwYQ1j9Xu9JH0AZ0P++wSrxGJ5k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11422

On Tue, Dec 08, 2026 at 07:10:36PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>
> A DMA write whose byte is not acknowledged gets no DMA request, so it
> waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
> driven write fails with -ENXIO. Let the interrupt end the wait on a NACK
> while the DMA runs, and check the acknowledge of the last DMA byte
> before the final byte is sent.
>
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index fbfabceb29ac..59aa9240eee5 100644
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
> @@ -1112,7 +1115,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
>  	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
>  }
>
> -static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
> +static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
> +				      unsigned int status, unsigned int ctl)
>  {
>  	/*
>  	 * This state machine handles I2C reception and transmission in non-DMA
> @@ -1123,6 +1127,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
>  	switch (i2c_imx->state) {
>  	case IMX_I2C_STATE_DMA:
>  		i2c_imx->i2csr = status;
> +		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
> +		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
> +			complete(&i2c_imx->dma->cmd_complete);
>  		wake_up(&i2c_imx->queue);
>  		break;
>
> @@ -1190,7 +1197,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
>  		}
>  	}
>
> -	return i2c_imx_master_isr(i2c_imx, status);
> +	return i2c_imx_master_isr(i2c_imx, status, ctl);
>  }
>
>  static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
> @@ -1248,6 +1255,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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
