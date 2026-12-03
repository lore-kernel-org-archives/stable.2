Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320176;
	b=ahgij+Dp8RpvJX27dyF+ytf5CEbiqemV8hEU7JRtcZJF9miyNb6OKUfw5Ba+cg6xH9Uk
	 Wa6a2k/5eWiwPCAZcndv8LuSNpxgsDqpzkgWxhcGcIDR/9uKbFNOJd893OBTP5+LclUsE
	 w6Q6UzrSQKdAXkd4aCOD6dzJ33op7h82bUHB5ll2HAnz0xwYR2HPKVftBHwGqLHiFjI3C
	 nHsY0iMk+3cAJm+BGubQxrPi3IzGKdF0WE7od0yvYBmtmO6Zt7/jZZDjFpuEgm4YiL7el
	 rpD006CfU4aT7YGxwGz8UnMRx+CDmHZPGwBqhMf1HTz1nU5LIcbDFE9SuuU8OFRcBlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320176;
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
	bh=POcjAuzjYMaZGLYrjbUFRPhil+EzF9r65w92U1wrgVo=;
	b=v+a95UbP+zoK8FOa7/1IwHHFrAie2+FAcrg1Em6mCpLvPJwOK/3lqYtbmMEJk90b7UXA
	 4ob9CdJke0HCA9QJTH9AY7f7nQduSgHUrnax1RlZF0MjYHr1C3Xkc/AcqqhjpKhPoynkA
	 G2L5A9Q4BGUAH3lO9q620jf5O6k8AYzMjtvI8f+4xI0FCoijyg50dAlxsaFkeh+Xenqig
	 bHDmE9OSO5UHaoBfhnOLEc9bsdP7fmLmOi1V2gT3sMGlSqvz7sOuAsbeEzZRcvljGx1W1
	 cdholfR1W4xuSNAHVznK33LS5PlZf3oPA2hLby0IcNRwFSSNi10n+BSPFX2bf+tNeVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DumNrU2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.43
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012043.outbound.protection.outlook.com [52.101.66.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDBC606A68D;
	Thu,  3 Dec 2026 17:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDBC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DumNrU2m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a2hMiSzsnOZ4Aq/noHc1cO3lXzgk7m3BFPhWlTRp1u1uuTbfby7ohXyCrUGxS2ruubxsAhiqwASApO7LcHX5dJz66nOymWk4CZMwwqx67/gnY/yJLXQyPDBNukwBMZPtu0F/PaZmw1r/n1meM6444ZAOu/FkNxeVNntCLDgJQy3yzq8bwPAGSrMdntmxXB6DxHz+GZMV5smXw2cHZ2BdiWYMPNiXcxKFT9ZhAtMnR6phuLT1q6anplLemB84JA8QV+lSmVmx0Zxotro8reth4kmAfvC8PwTGs3cEJGqHskgnbuHA5mYn+GUPhmAXFDKru3Ekr5vVmUdcFrxQSYT2WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=POcjAuzjYMaZGLYrjbUFRPhil+EzF9r65w92U1wrgVo=;
 b=qw1v5IcAr69WF9jPLy26I5uP5MbQl2Rj86Kfi7SvdpP4CFukfA5YRipA8PXl7usDfxIgm4/cQdVlZthwrvTyGhsyPz0Dc4gK+vrTCNuZDSUnxs+FgdlD70VDxTtG3pyiLm9siv7NCFC38SesInjTRm+uz915h+y0Unfs3zbBzU16E+kN+92lA7e192Ld0eujlEY+pvQ7XdgzCQA+uazjbAwnNNpJPldjy1vpOYdG+tSV7baUvXXDtaHtuVqbpGu0pOxgRuIhXFNQcK5LDn95awlfOY4RxuQnlKja2ltBO/tpPH+RmtAcgcubvXpUc3LdAnvhv8uCa28RVlgcUEKjag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=POcjAuzjYMaZGLYrjbUFRPhil+EzF9r65w92U1wrgVo=;
 b=DumNrU2mnwDsKSFBB68qQ408B4SiPtEX3jhGBFLuo8xbz5/vX4RJUXxJpMUyR2iT86AAWsgiNkIGsjo6WhtWKym7ZohYqtSTrGR9CppEEKmCTyCyS56iir3jWe3kJccjzIQX+WRcSCe3q9e9JPQqnp3JL5yTfs38XSNCEUMAfNN7Ih6SP8E8+Rn8U58PEYGGDxRuwFxmW/ANbXXzlbWAIcByYVDxCadkpAI+sq3enJ4Udi4d7yaeZM1lK/pGa28NX4kfD0uF0PbCmtCNVOsg/y906XnCmWw5n/Szub+7v+dn6K8XHAuhdst+M3+UL68u3FTSOdDOfUNWfk/q3NTukg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8626.eurprd04.prod.outlook.com (2603:10a6:20b:429::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:49:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:49:33 +0000
Date: Thu, 3 Dec 2026 11:49:26 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 06/10] dmaengine: idxd: read GENCFG before clearing
 the event log enable
Message-ID: <axGrpsyARtaOWzqU@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-7-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-7-daniel1.byrne@intel.com>
X-ClientProxiedBy: CPBP307CA0009.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8626:EE_
X-MS-Office365-Filtering-Correlation-Id: 171d64b9-7f47-4756-db08-08df5165c9c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|19092799006|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261102123227099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	DDPYjkgegO8F1OCrK+Vpm1cgdBgKnMEwxd4UrOnOjACsXpUyJGrBQYqC7vg84yyUdz+ZQKktd/XksFZEgTmLV1wRlGBdZCePtbO0KbbtV5ABFyEucKZ7jhMdMEKioK3Ysx+vt7DUrQNd17qQNRL+DW35Uw6kjs+CsLHCoBn5PaVa/gnpkpOXuAcYOD7oiCAukM3oKi5YAQ/ECd0WzLbELqhb8JgxyyBn7A/aYDnODRxyWK67mu/Era+Nwr069iDB2uC5KgiTgUxiRwk3/NNBjyQMm9XZWZT+n3m8uzE8R5wsjtzl1+gjBuS/SlCdHOND1W86Y7eBc/BO81GrJaHlA30ymmCR6WKQs0SbFDRB3aaxvJQLsmd9ZsjzmHBa5YaMCow82G68Uxti65GsKUTGgztUhZ5dAJf2+pY1cljqM/JzPCBPewzdjDbJaDhHpM0ZERxfYo9Ojl68BGPOIWMm2++LnUBKOWaRxpgAJLzxa/FVi2Q3EulE3JdLkdeRcIHNwr/bELAHgGPvIG1tInS6JlQj7SFJenCFToY62G2PSbP6YOu9FiNEup2iYYOILwYXpIeUAR3GvwsZpYkiiNnA8sUUqxgifw9/C9tHdARi/Oy+bQoIb0BTeD7uPc3pi01zjmGy2dZcSfGfwv75d9DLaY7NBA9zdQt6roCpbVgjE8w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IyrtyE+qZ0pA2YnJ0tniHr1puvuU+XBzPKsYmWqFERB2A/mQqJag269jUjmK?=
 =?us-ascii?Q?I3xOaHfHXTvbTuS8+qjeI6wpTDSfk7jiRYc0isAXDrBNTMTOjwFbjkoeuBUu?=
 =?us-ascii?Q?IOIpxJNU77iZMLrhtHGjmxEfbSSiN8f2RDEdLxvpMVMP/gWUS7p6bH8o4w1H?=
 =?us-ascii?Q?0qBOzJkUEXTfJh6XJ7z9LKWOz2bWFETuUBzlRkSKpq9/UgxTcWyXhvTWVCom?=
 =?us-ascii?Q?HUpZsfbwUB8FiSVmzlhYz+MLThrVxjU7Z207TMpXAq6Jd4s78rM70+0dqqb9?=
 =?us-ascii?Q?UrL4LQS+ZEpQhDdgnw24ttRYqKhAddhGqWBOQs5WWXKN4jC9MJaqYP6/SiJy?=
 =?us-ascii?Q?lqIAysDfxSRw2ygk3i6sw0wNeVdfPtdl6OHh8uqJjJJ8HH2fKlOEa2bUV5rZ?=
 =?us-ascii?Q?fMdc7u5DEex0OpBVA1+gb38HjWARVjvGZlF+h5NfRAt/ro+1E4gMrkwUyw7h?=
 =?us-ascii?Q?OJ/b7PkWzRSDS7uOkYiTRDbLpBABP17+wW0pUYp25q+oAdQBQtFZ8j46PyWp?=
 =?us-ascii?Q?pb2qApNIzumGbOefCSINU1qqSyI/tu8HT30LSSHyZErxX5sK+1BaddM+uij8?=
 =?us-ascii?Q?ieVuWb22ZNUybd8bNYkGrMSfJkr7yKAZes4fxwEnEBkdTALxC77MVc6logY+?=
 =?us-ascii?Q?cJEIoxNiVUrl0tgrCI68gSPSh5y8bIiTb/YZdNIgoyhV5v8kt+jhADlool4j?=
 =?us-ascii?Q?yyOxrdVRCRQIO3rWgMDmhVthtAR5mdBcwZydAvtL6dxS3iiiZfXPnoxJ9ZtY?=
 =?us-ascii?Q?IopAiSlBvpWRuGKh7610VZOCIj70hwB9O1tcc5uq8lK1gRGb60sB3jUvkhxS?=
 =?us-ascii?Q?7ais5BAM6fGBRxG4ND7pOG9brhfOO6qrIGSvfbtEGKifFlJiAV2RwVAoogg9?=
 =?us-ascii?Q?tM0FZaUToJjRoDX5StbEn3cxS8XYADErCN0KRVJKr8c86wGksInZum86DMeH?=
 =?us-ascii?Q?Hs9sgrKOsMhjgVnkM02alWAM6+K4qLJmWoiFqyspn/X5m0PfWGvaLxBmOAvg?=
 =?us-ascii?Q?gwiqDzjTp9DFLxAz8jZKjL121nlMXFT+AF9ykj9Eo76Q8hoXOCCuV47b0GQi?=
 =?us-ascii?Q?v8+dYxJyRvrGro+obOzuaWNgHr1rj8LPfPhchNgpdqc0xXkQXe8Yajo3ds4T?=
 =?us-ascii?Q?wsjXYSrHJEU/gvhGiDA3MVoYKboVBRJmAgM6DqdEKHKvN/W0BL00q8gq4FE4?=
 =?us-ascii?Q?ZZFivqLZ1vReisLpi0DPcbMLSz3nrsfEfZai/UcbDw5cdvHXsLcgiKBDeXw+?=
 =?us-ascii?Q?+/Bi1mfGNy+suMiR9JFGaEPBjHJ22JNR7TtPO5Pxpfz6uE0Ka5CitAyrVyAG?=
 =?us-ascii?Q?U9T29BMXrBzGiDTEFCIP+uWQ7T0Zn4J2pALMK2keth3n9o9kecPr4TlI42K7?=
 =?us-ascii?Q?87pX+mdx6AV6FxgOM03dgjsYG/oa6suc8L1y9cbT2roY7MzCO7s8Z45S+wXX?=
 =?us-ascii?Q?72hPiZw4GNAgW75s5Dk6TGt270tmtjTr5RIwVartWKUQOUA/spRYEzpnLZEW?=
 =?us-ascii?Q?ndyb97lqSD32qxD4qVLPMDSadi+rRUbZKLrvWniZw1YfX8xXO7E6/EVplRGO?=
 =?us-ascii?Q?gaiLkTZ1g+8fgPwhVhFNW3+bxSpyL4qHSJOGC/O6Jj8uObWJZBFCtKkpJXV/?=
 =?us-ascii?Q?YsswYoGHpkBkU85KbEDfqMz3gciMAVz25Kz/sx8IDAOlNWCJnKGMKbC8l/re?=
 =?us-ascii?Q?3JlL7hrlcj9yjR/4QGSCMgosITEFBqHb1gRyJaarmCYFKqkG1Ri7gm6izPmY?=
 =?us-ascii?Q?Cg6PYBsPBvg7UH4WfeIQb68vG4TqK3cigrF3+zF8Nae3d8X13A28?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 171d64b9-7f47-4756-db08-08df5165c9c1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:49:33.0588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6GdcD8kxNMhbSR59HacC1Bo9RVPqBlRgTKsDguyPK1iau6XCVFwo4tMiPf/HNSqAOziUEPYo5kTGluSJW/kswxpnA7XtbbFbeeeYaYt5iahYIztPHVLzJvaohZBZK72u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8626

On Mon, Nov 30, 2026 at 11:47:17AM -0800, Daniel Byrne wrote:
> idxd_device_evl_free() clears the event log enable in a GENCFG value it
> never read. The other 31 bits it writes back are whatever the stack
> held, whereas the setup path and the GENCTRL update three lines below
> read the register first. Every unbind of the device driver, and both of
> its probe error paths, therefore program an arbitrary read buffer limit
> and arbitrary reserved bits. The limit is rewritten on the next enable
> only when one was configured, so with the default of none the arbitrary
> one stays in effect until the next device reset. The read was dropped
> with the evl_en test on the remove path when the log's memory leak was
> fixed.
>
> Read the register before changing the bit.
>
> Fixes: ee66bc295783 ("dmaengine: idxd: Fix leaking event log memory")
> Cc: stable@vger.kernel.org # 7.0+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v2.
>
>  drivers/dma/idxd/device.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 131138483b87..83665f7d8d6f 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -835,6 +835,7 @@ static void idxd_device_evl_free(struct idxd_device *idxd)
>  		return;
>
>  	mutex_lock(&evl->lock);
> +	gencfg.bits = ioread32(idxd->reg_base + IDXD_GENCFG_OFFSET);
>  	gencfg.evl_en = 0;
>  	iowrite32(gencfg.bits, idxd->reg_base + IDXD_GENCFG_OFFSET);
>
> --
> 2.43.0
>
