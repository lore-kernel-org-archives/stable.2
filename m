Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270775;
	b=NQMT2kZu9FJmk35DaNkDsQwQFpjc3MqHV4Lkh61GXV7betZ0fj1N6u++2HjhE3X7v5Me
	 H3J/k36OyhJc3QwQ1e71fYvh21+kZYJIYVWExcrkUJOEIVv7UpA55d91/Cey8PXrk8yKK
	 o+tJTCgFbfbqJXv0qNDBNF3MXFYWOACL1k3AF1NI8xqAhHUs3jJFTsLxV0EBBix408d56
	 bkMIgfFkl0MN81/kniPV/+FsZ7VW/fNQFYIh2Q8UMJGdu0u8pp3Ehz2sYciTZMdDJ0w+s
	 ZSgsGnAyoeZJLBC6Pot9xrEllQlhzQu2xUVfMaM0jXMk+GoLod1llnEenXi/1R6hbZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270775;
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
	bh=jwzTCFhN/2swoIJcC3QLS7q3+p9oEnXTxsRb3itcpAM=;
	b=FnLvPK321x01wmsmqeoLNiRhdoiAvWW7Ud/KHCpv/M7TLbHpquUWCzA6ldpvIE1oB99H
	 jLKzlykrsCnMjymPmyvY/gMfz7HIcmjzHN00TTxpSH1rUtyiH9IGs+pNb+/aRl4v7a6Bq
	 EYofHBVrThy1mRCBJUGPub01SWRc1D0dhs2+CwYQzwmEuckwPubkmVjBOYrNbGt5FkBd0
	 SitOzS+1s9VcHrFYIeg3zNSqF2VLu5I9PGePWO9jan1h3gmkWHeUx3qxBLpQevkBFCocD
	 LiSnuRuZk0ODsVlTAhK9GQ+vZMiuNndQrN4/ooBQyIfcyv9gjeHL5P96VImCq4vNU9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lwz1UHTc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011017.outbound.protection.outlook.com [52.101.65.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CCF606A31D;
	Mon, 14 Dec 2026 17:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lwz1UHTc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ju4pjOfTs4YeWiO2djvUYex3jGilYF28KR9VEdWVixdidAxIrZuTA0Qa/q950v3YI6z+6qKHTN/b3qsJKKxdrXk4CCD5qSpG0qtqlx2p30IN/gTMhWPQcrzl9sUC96cUnAcqWQqtX1OjkH1c7AZg3gk2eKd4zW+k3rx34hN7ddEr4U22ga2LKyxdQaxARSBQLCy/Ne3UC7oLo308dxft6iPud96Q70+k0E9DMN1NFHssjmQice1GiNzzwMJ51rqtMTpi2QvO/rc+8e8o+HeTMTPdy7uc9ubE52HEcLQsQa85jKs1sqHkNyM1enwS8ay3DkOvLNRhUfNYIlE1+qexyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jwzTCFhN/2swoIJcC3QLS7q3+p9oEnXTxsRb3itcpAM=;
 b=tIg74CIetJYC4JIoMGy4p1sQ6OD6BenX2oE9G6ay0gtF826OOKGwYVtORu6nJDHqhQyuiQof6pXLopfGdyJ4cBOZm9ItAC7sIKEipS/yAzaoEf3riqAjt0RNjT1MoRqhsuEL7SuNuGhb6j0wGifHhXVDfGQUyhDBMWH8bJsOTjXyBfOegF8mb+T4Tqq8I6yaJvspttkz/0UQrfRercizdkk2zW2wuQCY54jh1qFUdyTlnf1fEGoALzDlgo9Og9DZboWCPhUIBB7YbBy3NH73d+/FUpJ2SaqyxOga48WR4qXlToS78qX3zV4nZISMd2g8kw8nEtmj4GkV07whKHDIqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jwzTCFhN/2swoIJcC3QLS7q3+p9oEnXTxsRb3itcpAM=;
 b=lwz1UHTchtJs4aJDWKe7EnhgRlMR8he0QKDR/V2X8ZoDP/FsfWEcim1zvtUG+2zteVPad7Wf7db7qKeSgp5ns1Io4ugbSJylj8erCF+9tWhyfL4PzcIw1Nx6EpdornZQ3y5tMyFyvihg4u0/Q2CU+Rr8uJfgWT+YrG3o6/9bjg+s+1+z47iGodXpfTMdOVV0Mt7Gqq/RoYmbUyO7yzE07UhzAD/MwIJynxC0Mu6rlNkJikpCeBPEiwLs6zP5h2N+3votLInWgxdBTbjn6RsfE0JNmjnUMw8FQMmajyZIORaR6qmMbzP7G+5ZXGUtXvpdFxRS6cYuS0Se7iNCUdahMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB9205.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:52:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:52:50 +0000
Date: Mon, 14 Dec 2026 11:52:44 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Rosen Penev <rosenp@gmail.com>, Sylvain Munaut <tnt@246tnt.com>,
	Andrey Volkov <avolkov@varma-el.com>,
	Dale Farnsworth <dfarnsworth@mvista.com>,
	Grant Likely <grant.likely@secretlab.ca>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 6/9] dmaengine: bestcomm: Defer publishing bcom_eng
 until initialisation completes
Message-ID: <ayAs7JSeeiK_7Asf@SMW015318>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-7-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165545.3432049-7-lee@kernel.org>
X-ClientProxiedBy: CPH2EPF00000141.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::61c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB9205:EE_
X-MS-PublicTrafficType: Email
client-request-id: d6ae77e4-851e-4569-bb43-21b61aede4b0
request-id: a8a13d61-2ad3-4e47-8e67-08df5a0b1224
X-MS-Office365-Filtering-Correlation-Id: a8a13d61-2ad3-4e47-8e67-08df5a0b1224
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|18002099003|261021135927099003|22082099003|10067099003|261021123027099003|260925022911599003|260925021311599003|261021133027099003|261021130227099003|261026135527099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|261026140227099003|261026130827099003|261026121527099003|261009223027099003|261102124527099003|261102123227099003|261102130727099003|261021121427099003|261028144727099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	aihwE5MzM8gA+8tT+ufI+dzo31AsC50k925Y6sVxFMNg9/R0O/w7M6qnwGW2KMkzoHf6dvULseGQrt6mu1PH0vlavarSxCNFN9Bo45AxwwCZnTKAQ2WOg82Gj2KzGjitmEY6dS1J5YGek38u0tbUwtGl06+gI9gz09N5ppB6QyNt/ZIv3wWPh3wx4PVFcRySPLqLsGeqS7WuHJGfJGfq59/h+is7dVy8rF6uXUaKDhPU90mCZhwMC2ta9r+/WfFYV33PUVNubTVBRzhXDPba7JbX+wtFURMo1mzvI8SmWMmYY1Ytia566xTOvar4DL3d52Bq/1FwQv+vGj9ra9sVv7aP9Yf54OlBXlJd2prU03RVokcRJ/QLziSvsgnagcu+HYFOXsgVkOlGE9tGnWZGEASyPR82Z/2Ofo1aMEECiuh5aBtG4kqlUT8p1xlfhN/9W1iRzHeOPiGz6bxnoDJxe32nUwzhtvx5oEjtuWUyXcxxx+m47XFAmibLdkSzmX380OPnHgsJKWaySH66+esbj93qCCpE60ByrJzE+yiYtMTkd92b3daBg5MLRSrzIzly9//7hv8v/rA2yUUROr0LA4NAVxiMEvVEAmW6qfhZ8Ho=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(18002099003)(261021135927099003)(22082099003)(10067099003)(261021123027099003)(260925022911599003)(260925021311599003)(261021133027099003)(261021130227099003)(261026135527099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(261026140227099003)(261026130827099003)(261026121527099003)(261009223027099003)(261102124527099003)(261102123227099003)(261102130727099003)(261021121427099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wbj7r0NWHqk+1YJxS3yvhrKBTWQ1ptZ6GJJ3a30HvZMIWkfvKC6Bdc9evT5v?=
 =?us-ascii?Q?B9SX1xUO19QT1QxBPG8L7a0nSJzta3LG/JWc1TExQH+Ad7f3+R/5fFaHaQKW?=
 =?us-ascii?Q?6/6uisvbMXENxCsPqMP5agob2NnAbJI5pnCG+20WDs5gwXuwOktqq7WyuaNa?=
 =?us-ascii?Q?kWHBDWWJdCCH30d/CfJL8HPnge+GSWvVNAwSR57OLbJ0LmihJHnljrACTEeo?=
 =?us-ascii?Q?+SHyh/ySPGpfRfKC3PbIQVW8CgbHaVczkkgmynScLs3gs+ZVjkpstKbR7oh9?=
 =?us-ascii?Q?UrSrO7xH7zL861Df/YfnNBbraeWgarpCKaFFCX0Q9jPTG8wjPbF1nwCZE+dh?=
 =?us-ascii?Q?PKl8ti9WCLSonElLHgJpk4+b5sB7TxVwKTegJ8awS+ezBox4zcEoIdgfkU8w?=
 =?us-ascii?Q?6RufkTwOau3PZevYCFLhpvQMM/vIJTXAZjpo59tQeHIPqxui2s+c8v/uZwgh?=
 =?us-ascii?Q?RoQgBa4Sl659HJdjRv49Qh7cwzCO5BXB+k1F9gnIQ67KaBg7mWgTRVIhJ4hH?=
 =?us-ascii?Q?IT0NMg/flU+KaMuJ44uonQI6swv7qdDXseSe6uKutvSlMTzoyJ9yL2MhpF+t?=
 =?us-ascii?Q?+x8x5hjs4pqGzz/z7bTLrZAcxTt6+yhErIXAbArET6YPksK4PexahtlccVGz?=
 =?us-ascii?Q?v81GZ/KuJ8tGqnqNiUsKT1j39E+lYxlp3OrMaUr2N+ddWkhWzdGK/+4wSnIR?=
 =?us-ascii?Q?shrC7SoL7lGAATjl+eKqQ2ZGsGpK5/fpDQa4/7Fmy6BCQTui5D4WrbxqfLYX?=
 =?us-ascii?Q?mk4bvpXaXudd7m3FasmuGA7iTXQI7rHbQplqa6Uj8z6uFMrbHKiwHEjQwyHu?=
 =?us-ascii?Q?RjhEiyCtkf8d0CGsEqSflU/oavu7yuup9/Ye/O4tOpt6QCI4MFwrSpQj2dlw?=
 =?us-ascii?Q?cwuYVwcgvC8pbmqicOIY8951coJoHAfKpiZStSj48UI+CyEKzvFnbNlwB4Tj?=
 =?us-ascii?Q?HENlNyD8ugY7f5+uNMA7JzN4ThGQtEdZpPcbVJ3bt40rYSCxSpr6G8PIewSc?=
 =?us-ascii?Q?QqfmHoSPVtNxO0snnFtFXKs4Y11VBwsuv8Ujh1M74QEhcwProO+V4nCH0Zzc?=
 =?us-ascii?Q?1IvsJ1bTIgI6RO8gUl6snCTHqb9JJbIw1qp7BBeaouwELvsSLJ2PEfsNxEmq?=
 =?us-ascii?Q?STPwGM6q9QNDua0ExcpWsxPn/PRdyy5hEBAnKlpwAOtMPEq3AvBRO65DszNO?=
 =?us-ascii?Q?3kxF90X3DdSjqzamdFiFhV8UvzolcfAUINx0qZ5MQtTn1TmIdKZJ3NI2QuNO?=
 =?us-ascii?Q?5jZYwjVzT34YDqQVbwchCyoNTiTxZOyzZwYYX2MatOkECuYfketPrHqWwXLQ?=
 =?us-ascii?Q?DB2S7i7YKLmyZxWVQPymtpbQyoSiLRue9YaHnUzsiIObh/nwJJ88r8gjDVtr?=
 =?us-ascii?Q?FK3a1bQL5jH0Z8WaRrpZgDguEPL+LS04hEKK5dTmtE4CrSQLL7+f4S4pg+9U?=
 =?us-ascii?Q?AwRmFehA5xEMKP7tBP8tJB/1lqDzFwG2QHyXbMx19xpX2wxP4QF9NClHsYYM?=
 =?us-ascii?Q?q9sogFRWNkVDOEaCydufDTt3dfRGa+vq4nPCl+uj5MhGzBsrI2QFL3IvSRss?=
 =?us-ascii?Q?KNxtCzW+mM9DMDabqXJV2vRCMlsL/c4JYOD+gv52LTqxzinN6UtteaN+5kXE?=
 =?us-ascii?Q?yUEuwIeCOWDqIYlBzzsTn4xYmnjWEI9wLKWZt5qzHcy5oG7NIhhLksA6Azxm?=
 =?us-ascii?Q?rUukvOqQbCTN/2vnb4Z0zC/FchvoY76Ckk2aiLVx7KB6RnaJsrySLew4/sbt?=
 =?us-ascii?Q?n0hgEqEQdiJLxj/JdbnV+zGw3Uz+hjL0Fi6QEJWtd15QnuOKWNEd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8a13d61-2ad3-4e47-8e67-08df5a0b1224
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:52:50.6306
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X9cknA6nKYZfn2hi53OFaHxj8svnZMCONEi0dRiT91vhD/KSGCu/pDPkkPs9UgJktpBUzSPGWptznQiGu9tfUY7bjYxZ43SAbPuS5xwkyTxUNZ0I5NwPyEUIUdgx9w+s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9205

On Sun, Dec 13, 2026 at 04:54:46PM +0000, Lee Jones wrote:
> mpc52xx_bcom_probe() assigns the newly allocated struct bcom_engine to
> the global bcom_eng pointer before calling bcom_engine_init().  A
> concurrent call to bcom_task_alloc() can observe a non-NULL bcom_eng
> pointer before its spinlock, prefetch control, and task descriptor
> table are initialised.
>
> Initialise the engine via a local pointer (disabling prefetch directly
> on eng->regs), publish bcom_eng with smp_store_release() only once
> initialisation has completed, and pair it with smp_load_acquire() in
> bcom_task_alloc().
>
> Fixes: 2f9ea1bde0d1 ("[POWERPC] bestcomm: core bestcomm support for Freescale MPC5200")
> Closes: https://sashiko.dev/#/bug/linux-0a202799-4946-44bf-b035-fbb2e329e666
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

This patch is okay, but not sure why need global variable bcom_engine.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> v2 => v3:
>  - Disable prefetch directly through eng->regs->PtdCntrl before
>    smp_store_release(&bcom_eng, eng) instead of calling
>    bcom_disable_prefetch() afterwards
>  - Pair with smp_load_acquire(&bcom_eng) in bcom_task_alloc()
>  - Drop Frank Li's v2 Reviewed-by following the code change
>
>  drivers/dma/bestcomm/bestcomm.c | 91 ++++++++++++++++++---------------
>  1 file changed, 51 insertions(+), 40 deletions(-)
>
> diff --git a/drivers/dma/bestcomm/bestcomm.c b/drivers/dma/bestcomm/bestcomm.c
> index 310792ccd748..1573679e75df 100644
> --- a/drivers/dma/bestcomm/bestcomm.c
> +++ b/drivers/dma/bestcomm/bestcomm.c
> @@ -45,30 +45,37 @@ EXPORT_SYMBOL_GPL(bcom_eng);	/* needed for inline functions */
>  struct bcom_task *
>  bcom_task_alloc(int bd_count, int bd_size, int priv_size)
>  {
> +	struct bcom_engine *eng;
>  	int i, tasknum = -1;
>  	struct bcom_task *tsk;
>  	int irq;
>
> +	/*
> +	 * Pairs with smp_store_release() in bcom_engine_init() to ensure
> +	 * engine fields are visible before accessing them.
> +	 */
> +	eng = smp_load_acquire(&bcom_eng);
> +
>  	/* Don't try to do anything if bestcomm init failed */
> -	if (!bcom_eng)
> +	if (!eng)
>  		return NULL;
>
>  	/* Get and reserve a task num */
> -	spin_lock(&bcom_eng->lock);
> +	spin_lock(&eng->lock);
>
>  	for (i=0; i<BCOM_MAX_TASKS; i++)
> -		if (!bcom_eng->tdt[i].stop) {	/* we use stop as a marker */
> -			bcom_eng->tdt[i].stop = 0xfffffffful; /* dummy addr */
> +		if (!eng->tdt[i].stop) {	/* we use stop as a marker */
> +			eng->tdt[i].stop = 0xfffffffful; /* dummy addr */
>  			tasknum = i;
>  			break;
>  		}
>
> -	spin_unlock(&bcom_eng->lock);
> +	spin_unlock(&eng->lock);
>
>  	if (tasknum < 0)
>  		return NULL;
>
> -	irq = platform_get_irq(bcom_eng->pdev, tasknum);
> +	irq = platform_get_irq(eng->pdev, tasknum);
>  	if (irq < 0)
>  		goto err1;
>
> @@ -107,7 +114,7 @@ bcom_task_alloc(int bd_count, int bd_size, int priv_size)
>  err2:
>  	kfree(tsk);
>  err1:
> -	bcom_eng->tdt[tasknum].stop = 0;
> +	eng->tdt[tasknum].stop = 0;
>
>  	return NULL;
>  }
> @@ -268,7 +275,7 @@ static u32 fdt_ops[] = {
>  };
>
>
> -static int bcom_engine_init(void)
> +static int bcom_engine_init(struct bcom_engine *eng)
>  {
>  	int task;
>  	phys_addr_t tdt_pa, ctx_pa, var_pa, fdt_pa;
> @@ -280,55 +287,59 @@ static int bcom_engine_init(void)
>  	var_size = BCOM_MAX_TASKS * (BCOM_VAR_SIZE + BCOM_INC_SIZE);
>  	fdt_size = BCOM_FDT_SIZE;
>
> -	bcom_eng->tdt = bcom_sram_alloc(tdt_size, sizeof(u32), &tdt_pa);
> -	bcom_eng->ctx = bcom_sram_alloc(ctx_size, BCOM_CTX_ALIGN, &ctx_pa);
> -	bcom_eng->var = bcom_sram_alloc(var_size, BCOM_VAR_ALIGN, &var_pa);
> -	bcom_eng->fdt = bcom_sram_alloc(fdt_size, BCOM_FDT_ALIGN, &fdt_pa);
> +	eng->tdt = bcom_sram_alloc(tdt_size, sizeof(u32), &tdt_pa);
> +	eng->ctx = bcom_sram_alloc(ctx_size, BCOM_CTX_ALIGN, &ctx_pa);
> +	eng->var = bcom_sram_alloc(var_size, BCOM_VAR_ALIGN, &var_pa);
> +	eng->fdt = bcom_sram_alloc(fdt_size, BCOM_FDT_ALIGN, &fdt_pa);
>
> -	if (!bcom_eng->tdt || !bcom_eng->ctx || !bcom_eng->var || !bcom_eng->fdt) {
> +	if (!eng->tdt || !eng->ctx || !eng->var || !eng->fdt) {
>  		printk(KERN_ERR "DMA: SRAM alloc failed in engine init !\n");
>
> -		bcom_sram_free(bcom_eng->tdt);
> -		bcom_sram_free(bcom_eng->ctx);
> -		bcom_sram_free(bcom_eng->var);
> -		bcom_sram_free(bcom_eng->fdt);
> +		bcom_sram_free(eng->tdt);
> +		bcom_sram_free(eng->ctx);
> +		bcom_sram_free(eng->var);
> +		bcom_sram_free(eng->fdt);
>
>  		return -ENOMEM;
>  	}
>
> -	memset_io(bcom_eng->tdt, 0x00, tdt_size);
> -	memset_io(bcom_eng->ctx, 0x00, ctx_size);
> -	memset_io(bcom_eng->var, 0x00, var_size);
> -	memset_io(bcom_eng->fdt, 0x00, fdt_size);
> +	memset_io(eng->tdt, 0x00, tdt_size);
> +	memset_io(eng->ctx, 0x00, ctx_size);
> +	memset_io(eng->var, 0x00, var_size);
> +	memset_io(eng->fdt, 0x00, fdt_size);
>
>  	/* Copy the FDT for the EU#3 */
> -	memcpy_toio(&bcom_eng->fdt[48], fdt_ops, sizeof(fdt_ops));
> +	memcpy_toio(&eng->fdt[48], fdt_ops, sizeof(fdt_ops));
>
>  	/* Initialize Task base structure */
>  	for (task=0; task<BCOM_MAX_TASKS; task++)
>  	{
> -		out_be16(&bcom_eng->regs->tcr[task], 0);
> -		out_8(&bcom_eng->regs->ipr[task], 0);
> +		out_be16(&eng->regs->tcr[task], 0);
> +		out_8(&eng->regs->ipr[task], 0);
>
> -		bcom_eng->tdt[task].context	= ctx_pa;
> -		bcom_eng->tdt[task].var	= var_pa;
> -		bcom_eng->tdt[task].fdt	= fdt_pa;
> +		eng->tdt[task].context	= ctx_pa;
> +		eng->tdt[task].var	= var_pa;
> +		eng->tdt[task].fdt	= fdt_pa;
>
>  		var_pa += BCOM_VAR_SIZE + BCOM_INC_SIZE;
>  		ctx_pa += BCOM_CTX_SIZE;
>  	}
>
> -	out_be32(&bcom_eng->regs->taskBar, tdt_pa);
> +	out_be32(&eng->regs->taskBar, tdt_pa);
>
>  	/* Init 'always' initiator */
> -	out_8(&bcom_eng->regs->ipr[BCOM_INITIATOR_ALWAYS], BCOM_IPR_ALWAYS);
> +	out_8(&eng->regs->ipr[BCOM_INITIATOR_ALWAYS], BCOM_IPR_ALWAYS);
>
>  	/* Disable COMM Bus Prefetch on the original 5200; it's broken */
>  	if ((mfspr(SPRN_SVR) & MPC5200_SVR_MASK) == MPC5200_SVR)
> -		bcom_disable_prefetch();
> +		out_be16(&eng->regs->PtdCntrl,
> +			 in_be16(&eng->regs->PtdCntrl) | 1);
>
>  	/* Init lock */
> -	spin_lock_init(&bcom_eng->lock);
> +	spin_lock_init(&eng->lock);
> +
> +	/* Ensure all engine fields are visible before publishing bcom_eng */
> +	smp_store_release(&bcom_eng, eng);
>
>  	return 0;
>  }
> @@ -361,6 +372,7 @@ bcom_engine_cleanup(void)
>
>  static int mpc52xx_bcom_probe(struct platform_device *op)
>  {
> +	struct bcom_engine *eng;
>  	struct device_node *ofn_sram;
>  	struct resource *res_bcom;
>  	void __iomem *regs;
> @@ -392,32 +404,31 @@ static int mpc52xx_bcom_probe(struct platform_device *op)
>  	}
>
>  	/* Get a clean struct */
> -	bcom_eng = kzalloc_obj(struct bcom_engine);
> -	if (!bcom_eng) {
> +	eng = kzalloc_obj(struct bcom_engine);
> +	if (!eng) {
>  		rv = -ENOMEM;
>  		goto error_sramclean;
>  	}
>
>  	/* Save the node */
> -	bcom_eng->pdev = op;
> -	bcom_eng->regs = regs;
> -	bcom_eng->regs_base = res_bcom->start;
> +	eng->pdev = op;
> +	eng->regs = regs;
> +	eng->regs_base = res_bcom->start;
>
>  	/* Now, do the real init */
> -	rv = bcom_engine_init();
> +	rv = bcom_engine_init(eng);
>  	if (rv)
>  		goto error_sramclean;
>
>  	/* Done ! */
>  	printk(KERN_INFO "DMA: MPC52xx BestComm engine @%08lx ok !\n",
> -		(long)bcom_eng->regs_base);
> +		(long)eng->regs_base);
>
>  	return 0;
>
>  	/* Error path */
>  error_sramclean:
> -	kfree(bcom_eng);
> -	bcom_eng = NULL;
> +	kfree(eng);
>  	bcom_sram_cleanup();
>
>  	printk(KERN_ERR "DMA: MPC52xx BestComm init failed !\n");
> --
> 2.56.1.987.g2ec0ab4260-goog
>
