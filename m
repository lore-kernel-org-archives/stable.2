Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317624;
	b=grOlf2JTX6Q2BiHVtsnfxxug+rLI9Hw0z4CnqPoHAJiytPIx+dVC4jxV5VKTgdy5KPfc
	 YRP2BI3u+WO0+6nvgDS/z+FckotaAuvv9emMBP8HCrlUDPVUS36rRhqWleNYpeSQR4SgG
	 ZoTbO5m4kp4zVl7g/Nen3hDK10142ZVQugAlTK80D/joCeU9i20dMSOvFdXPauyEpLoqX
	 TVaukl7hmp2zdA9bRmSpZyph8qqevwhs8udMUNbqghyFNrNH5ygfauSo8wjneYk63MOKQ
	 gw1j0BdyN17YltDjhVnj5icGMrmlkBlkgymFbD6SCjZGxrGJxRswHOgHaEtYjS0aF4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317624;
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
	bh=nnf+oW+OiKC7ksB/WIw+Zs0IsT+zAxrZUHpsQWFXzEM=;
	b=4S1V0jEVS376ZBcRf9B1AMs+JqYQkw3/Ua5BLgb/v1qS0sJnzN+sPOodjKd2BfM15duW
	 kcUPFgvC5JF4yESAeI21G8sTcfnitJlcB/Ws+muiCKdeb1xuAZgteHN9a8ye/Uz8rLDcM
	 Mt5MZFfZ96yBaJaq9hmt3Ej9lpYocyQMCG/YuYcTeVCIy/9K3TJmvkOKE03c5TXrKf1vB
	 lKjwMRZuhsP5W+gR6BZnhlXXqaIpmTkKY8TXI5/hbaxojtNU9E+wTRJC/FimDadheClds
	 B06ZCiqg7qTV9GYb9xQAHeqJkMGlkQjvjEJUprgoxWt6dQ4zGZlbQ5PbbSroyEF8xDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hRlgXZdb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.24
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011024.outbound.protection.outlook.com [52.101.65.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38468606A322;
	Thu,  3 Dec 2026 17:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38468606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hRlgXZdb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pNp37cYmEExHpFk4m/EpWLW+38uslB/4TjsnTKJKad5F+S65Zafr2Gpjlv5PutNpipXZHbpaQ9T5E7vhnYa+vpoTSfQ50xxpK0THISJen7doU1PANAUquQMrGhxf6/lyOYxEEz1c9Onb7CQ4ZGeutLM+uyWsEwQMp0w/5aW5k5vrh1OQoz2qo6Gc/CD/HZUdBGWeHv97bomf+yHzhmSUDh5SBZnN1bz8xN0CU/TLGmx2eH7XIubltUGAg1hUeZfGA1ldObd9/tZRGbXowOuXd4Dx8BFXiocPEMmyxIdYrKjmkq+5ZGE9WcPU/SZRqHfhsWG+mrC/mIFH4rVsVoyrkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nnf+oW+OiKC7ksB/WIw+Zs0IsT+zAxrZUHpsQWFXzEM=;
 b=maTnwhUfKGMgLmge0z/SCbRNxoRL67sEiQrZaA500fhvTX/RdGcl3p9ijbVlYGRCPOe5FtC904Is2LlaD2CCsnAtzOT340h2ksowoysrkJBNtk9eiKpPGrOnKvg3krXsc6fbDQGdmRQNJpaQZcTMZCjVY7fpsGL/memUlMd2IkHhOJszOEDZRYNhRuZl+/jxCZ/sH2XGWpGP3oRtlOxltk8Kq9BBiaAYpPIsfHyb256MBl1tJka9BRgrhYLnr3Sm1YPMT/war5uQCTp19JIM0C0aDtiuwNBkc+Q6lAEelt3QU/oYP/4foo35cdxladqiyMrx+OI5w+zxc9/FCMfmVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nnf+oW+OiKC7ksB/WIw+Zs0IsT+zAxrZUHpsQWFXzEM=;
 b=hRlgXZdbhyeXueuzF++XAvU11jQT5Rx47uT8qddisG6rf9Lg2aazTNyWRue8/bELUp6xGoF2aUFcCjCij8v3NCLXx5qFuqk/9lQT1eyz9cNZ5Qi9tv3VdYaHVZ/VbXRyt9C2MgkfT9UArKc8UThmImDkulcuxGZseEiL1jbUN+YQN67LII8flJTGgXiiVvwC33BkauhISJt6QTSDs2+1O4Nu2qxlrjELs2NrRXoemGUuNkZ8HCAks43vK8B6KX5OLxbhvrbFhImhBjR4kD3O9xSK/OrC5eQBBF9LHijGArMGo3W2Y55g0X5poBcAkDFmUEzMkmCC6BOSUvac7TSwYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8098.eurprd04.prod.outlook.com (2603:10a6:20b:3ef::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:07:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:07:01 +0000
Date: Thu, 3 Dec 2026 11:06:51 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Orson Zhai <orsonzhai@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: sprd: Fix channel unregistration on remove
Message-ID: <axGhq6AUyZ5CSSIN@SMW015318>
References: <20261203032058.081e844d03ce.sprd-dma@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203032058.081e844d03ce.sprd-dma@gmail.com>
X-ClientProxiedBy: PH7PR13CA0017.namprd13.prod.outlook.com
 (2603:10b6:510:174::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8098:EE_
X-MS-Office365-Filtering-Correlation-Id: 527a209e-317d-469e-727a-08df515fd8f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|366016|1800799024|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	petdmeuKqxWiG3VNnjnI2X4NfyZpC3elrqPHBfe+744CA45bkm9NWvQyu9CvGVaxLlwai+dovChaSG8HkYrY6j7d+1HnaqTtpbNUP6cFuJBA+UKC6kSaXxAHYeYLE5pR6AiyABxFyLUFDPyuFcTBVEXCKFrb2cMYxpY+4lhOaGYZzcM/wsstWRHQFW5nHuyRg1pHfkKnHaA3NSq1FwugY47JwjVeUO+WhfqPCYcgDKrlKI4EgXV8qZXJybK+Xf1tVCMN/uAnbDANDhPCFNDHnjOSaRipLfFcdFKfrN7x+n2olkpqH4lRsDD9FxBiky1cipI8s3u8hbSRirHj3KcmWCVamINgoNoZ1ooqbBn0S58MbMsP+n6RG8mtVX+c+NwUzLakn0IY9eFJips9MRw1LkcE1No2eMCk1Vyvi5S+rbTkUfr61sKRMb1yw0zqO+1VWLNQZ+7N4Jv1fSYhRNa7XfGH0YJeerogalrTdzt5YpA0oeUB5AnnQlmgCZre/EQE9kJIonnQaM0ppRTR+tJ+V+8+t829jCg/8RqA0wy0bLVOyQLZ1efHk6sVIz6t1QE0c/BI/FPGgfxB/Ul5HmXTtbDWfCUuM6Ft9+QqkXGcJMbfzdV9m6ZDIogO6hqZXzzD
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lulAaDJkaD+ye1CZP09Rx4TCZ0UoHUZYS2a16MPgJh3JaJZfKAWSrjOsHNs4?=
 =?us-ascii?Q?OCtp2sNBeWIt/4EZqHNRB9qB20MPejsYIdW1vaz3TVBq9K9u7GP/QYmoH0qS?=
 =?us-ascii?Q?ZobE/EX9slPk/xWPdVRjgeKpox0XuU2N+IeKIbNzRXUx0SP6bO3ZyasV3Ner?=
 =?us-ascii?Q?g/SbEJauIDpU1BCkJxMWEK00X1hFtouDKXDVNbDKwWZrvxeSeEEZhFkiIl95?=
 =?us-ascii?Q?W95cU6dKTZ944XiLiJUK5RrTLDvtN+p7RKzae1j/J8kkuQ7votfLOSVFyidF?=
 =?us-ascii?Q?2YtXfE8omgoKpDncSY9TwPi1U7Vc2L50WZIVe/W9SGSwdao8p5u37S3W8AsD?=
 =?us-ascii?Q?Hpx6VITcljclylC8eqwv/BBQmQv+dDM7WsAqUPNy6idfQ1vDChFW5vX4aMOC?=
 =?us-ascii?Q?XxaVOodW7tjM+Tet8s+v+3oj53fARbRcsO3CKZPLFtS/jLEOvMrHlR0hmatN?=
 =?us-ascii?Q?edJ3c5Kta9UGe8mIxsxxgpsdsuGPQsPu9nLrp4Tv+dqkxlTp2Nd+8+HtwbZD?=
 =?us-ascii?Q?SnM8zK4TuXlERgvAr1o6t1HJMqeLTJN7PzjwHNN7oh/LszfMCYPgBZwOaGOv?=
 =?us-ascii?Q?6qvzWH8sCCsTl6yQgqZ0+iYhXSzTYv5hhW1mxYA3mzo65aKd7xl7k29vWmTD?=
 =?us-ascii?Q?Foj/e0J62gr0aq/hJHi2PQGjmHDLl9QY3Q1qa4dYXL7giup+fAE/poB9Elq6?=
 =?us-ascii?Q?8REWZU9O6/hqLSFm6x1Hu2VxE6iSupIvPBmsOHT1lFc8b70g76FPlbHBcsib?=
 =?us-ascii?Q?RdZ9ScF9upaBNp5BfUIlclPGTcggd9jXry2J3Yr+VJFZlyYbsLr8/CmhWRXn?=
 =?us-ascii?Q?9e0kGhulCpYf+ORWp+f0c9mBeV6BHPgDSZ94dZUVpeUxMgskb08I1kXKnMPq?=
 =?us-ascii?Q?GjRjREirfX78SSsaZ61BSALkh5aT0FDqFeiYquTey3u7x+w2y9dRk+I2xgME?=
 =?us-ascii?Q?7opvH8AwAGRD8y8w7J7uxT0iniM9foRguRlBum0OMsirMFx9atE0CDLIVUuB?=
 =?us-ascii?Q?X/AAXYiRkO8Ffm72CtQQUGu2dK3mNBnPNZ4EvGmt7Rxnzn6+3ST6iU9cq3Uq?=
 =?us-ascii?Q?pH9R7LtY9ITsam+m8TqLwJDPYhCus0VojeiKXU8OBTdOHnkKlwRQx5oHDcKi?=
 =?us-ascii?Q?V+M5FmJwAS3Lz9QULFikRCg+a+kh1ts06IA9MCvh5Eoce2Yn56Wy9x7DxAnx?=
 =?us-ascii?Q?qwhpGjNveqOFYJ/eKsM0vmakJ9fkRJLBsbn1h37J3OB4Ra84FXqf7Kv/+LSD?=
 =?us-ascii?Q?1rgBCgyt5JaJrFSc5bOdDy4d988HXVWAOsbwI0nkVwuF0SRu6E4bK6cjc9vs?=
 =?us-ascii?Q?Lq4Z+0g4l3OFpj2IJXpW4WH9lKs34zZ11VdE9G2wcL+qJHt7DEk2sOUBFPAA?=
 =?us-ascii?Q?/2bF37C4/YyvoEpPDUcpuS+4WLyWUBrgtZ/9wDv8Tk0r/BbG6B+FOAHDeIxx?=
 =?us-ascii?Q?pYiRAmQlPXVP9km3yxiqSH6chW3IPGp/Bnt0laNBBIW1nCcwEVqHwAJIKg74?=
 =?us-ascii?Q?s/7lj5phKp7n8tOMzeAjY7ExDxtD1WlARXfi3s86L4CG/eg/TkSZcSo4Y/j1?=
 =?us-ascii?Q?IhsdE/H3YG0zy6/riLz+ec2R3+d2Dtj4luTTGoFIJn4p6zAxevp9nBv3WsTZ?=
 =?us-ascii?Q?0F72E2wTxym703dpp9Vwyz2QCdxAX/fN23kuMyYAyUkHogp7TcsJiqf693Ll?=
 =?us-ascii?Q?pXCGI8/Jt5TA0n6RzeJmyMfjGLRz/odHZmp95H0hEpato0Dv5Hd7f7OzOIIp?=
 =?us-ascii?Q?ugDltqvFrERiJRgjkMVDUZF2e53qsIaNPZzSZrmRHx2Z2qQGp4WI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 527a209e-317d-469e-727a-08df515fd8f1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:07:01.5722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rHFg9kMZ/C8hFYW6VKR7Pi2+Vrslw7+/XK865v2LHnoITtBBhSk/j82Ejdtb/EJvgG9AWx9IgkEJka2pLyOnbPQ6PygF9hV6cZa4ydhSUmLTNbDUT4uRa2sUjH3CfmxC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8098

On Thu, Dec 03, 2026 at 02:28:09PM +0800, Yige Jiang wrote:
> sprd_dma_remove() deletes every channel from sdev->dma_dev.channels
> before calling dma_async_device_unregister(). The latter walks that
> same list to unregister the channel devices, so it finds none. The
> dma<N>chan<M> devices remain registered and their chan_dev->chan
> pointers are not cleared.
>
> Devres then frees sdev, which embeds each dma_chan. Reading the
> remaining channel devices' sysfs attributes can dereference freed
> memory. The channel devices and their per-CPU counters also leak.
>
> Keep the channels on the list and only kill their tasklets in remove.
> The interrupt has already been freed, so it cannot schedule more
> tasklets. dma_async_device_unregister() can then clear chan_dev->chan
> and unregister the channel devices before sdev is freed.
>
> Fixes: 9b3b8171f7f4 ("dmaengine: sprd: Add Spreadtrum DMA driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20260727210723.200551F000E9@smtp.kernel.org/
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Based on dmaengine next as merged in next-20261201.
> Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1,
> CONFIG_SPRD_DMA=y and CONFIG_COMPILE_TEST=y.
> Baseline and patched objects built without warnings.
> The code changes are the same as in that build.
> No hardware or runtime test was performed.
>
>  drivers/dma/sprd-dma.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma/sprd-dma.c b/drivers/dma/sprd-dma.c
> index 60b3067a009945953b9f971fed34a3e2e628c250..9e485ef0b998ced3a80429ac33100b546423bd1d 100644
> --- a/drivers/dma/sprd-dma.c
> +++ b/drivers/dma/sprd-dma.c
> @@ -1222,7 +1222,7 @@ err_register:
>  static void sprd_dma_remove(struct platform_device *pdev)
>  {
>  	struct sprd_dma_dev *sdev = platform_get_drvdata(pdev);
> -	struct sprd_dma_chn *c, *cn;
> +	struct sprd_dma_chn *c;
>
>  	pm_runtime_get_sync(&pdev->dev);
>
> @@ -1230,11 +1230,8 @@ static void sprd_dma_remove(struct platform_device *pdev)
>  	if (sdev->irq > 0)
>  		devm_free_irq(&pdev->dev, sdev->irq, sdev);
>
> -	list_for_each_entry_safe(c, cn, &sdev->dma_dev.channels,
> -				 vc.chan.device_node) {
> -		list_del(&c->vc.chan.device_node);
> +	list_for_each_entry(c, &sdev->dma_dev.channels, vc.chan.device_node)
>  		tasklet_kill(&c->vc.task);
> -	}
>
>  	of_dma_controller_free(pdev->dev.of_node);
>  	dma_async_device_unregister(&sdev->dma_dev);
>
> base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
