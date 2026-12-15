Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367112;
	b=DYFqqySJb356zoh/YpdcZMaz5TtaT2rr9Gw9m6MLIBRBiqiU/32ILWoVWWAog5ovHwZO
	 bfmEkonj3h7Xjceu1843ccaj6DR503StTWLEZ6B2O2Y/GeSw+vlI3ZrYuL/1os5ZqErJt
	 TvCOee373J3q9ILE903pOlpY0gX8ZQltiwpAmt3nIhlVpbdyE7S4nleDmRsDMZaoNCceh
	 XH0kRLmbCTAwAjfPqnYRR5zCGLQ8VcEdrvRXmF9BG8EhStbUyKjZeRRPYDcZ8cIuJAod4
	 OjaEGtfRrWO8lFrNzatqIOLrcY0n8HaQgul/LXbj0cT8ltVMG5NzRzB1PgsyO0pluDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367112;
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
	bh=uBM/K48jIbQLJhRZeKHDQGuJVKUcCastyHLPceLFZPQ=;
	b=hSDH7kgqPoo5VMse8Edg3BvoJo+6OhwCGKTWB9QLynTtMxH0PUfyT0OhxiCmwb6z0WCa
	 +Qsm3OIz16Iwrj26nLutugvVVZiGDD9KgL5gMVCsk0RK3HxOJWz/q4uYDUXN2+CnW0PLy
	 FhAbq98vGWNf4gcvBx7ymAUTfA/X3nGV1quqSokbmYbhV86cRbOhhxei7LiFzj+JQC8In
	 +n6febaittu9CzPAcfoEG/OqRgsjxz/IkH2jw0D40sKffEyXSB065hYba9LdP4wD+8ccz
	 5HDxIMpeGKXWjxt8wFoYpmTB7Xple69oaBdzkn0xvEG8EutQ222R6ch5aBdjnb+BJVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GgAMV7nw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.47
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013047.outbound.protection.outlook.com [40.107.162.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26346606A31D;
	Tue, 15 Dec 2026 20:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26346606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GgAMV7nw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rMmlv5hyOf+gNst9CNRE8XCVRX1Y3pYYqrdiFh6daa0azSMLNgeIhFhrvNsvK3tc2UBZFhLBoc89t6NQdwuTaHX6+0uPitgglKdwHcCSrjIJ2M0cq6htUWAScXJhss73tYnKK8A0YPSNGxkdo/Kq1pNPR2Jd1l0a0aA0FDhej/vbMIXNRU8+JyVUEkB4cQcNSFx65RXoWwvgihVwk0ZuG+f9o+bato4At49sKrh5sHTKMxkeYRRRTQkhJxiRnAL15odgbYZgs1nP1iyJP/VBMtOa+eX4D9H+bcGRuQODl5Pc3sm2ET148Fte0f5r2rheGKQTyr8Q+fA7+pfvhNn4XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uBM/K48jIbQLJhRZeKHDQGuJVKUcCastyHLPceLFZPQ=;
 b=nMrbFfUlCgQ5/e3axf8onN89Kpu8u3x6zJElyZHISPfDKDnsX0G6GaEd35cu21DYffSL3YKZ4JP2eDDzJVJLCsnTWlxUxRw341TiVfLtZTaG/TvxYlmU4ULyMd+GfPe5EBbbSKoj9+eV3I25Md1AD/+sIW8QI583lM80+Sgoz6XgFFSD1mMzJ8R2g4T16IRy+N6lZ9vJ1OBCCLwur1lACpns44pgv5ecBSbRWajlCHSdaM/juGrvaxMVSHOx46VWwQuz34SpAqIekI5NOqt4LAfjwBAwXAovoh/kQY/Gs9D6RwD6pXGbqusWvuBecXm5RTrPjC2qZPr8fajMI0cbsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uBM/K48jIbQLJhRZeKHDQGuJVKUcCastyHLPceLFZPQ=;
 b=GgAMV7nwkaoP/xce5bMOeu8ABVPNgobn3wfbVxmp0b9zmaMs1ZwSVymJov1GLW+IWaWM2+Oui0B2WdM9o8u7shW2MQ+DODf0JIxwuaso6ncrNmlxR9qYMiruDNKuw3YFwZM4t3t10F/2C3Nk5PEWC6ikXUPH5xOI5dtmAQzPQAF6Hj6nbpphlIjQxAOF1YES3rfOAnK1q0CMBjoo8afDjauuTLSyxOFidPww9g3x8mB8PCr/OI5w7Enz7PUeG+bHRHj0tSh9mbyLIa8HeWH86Si8i7GDZ10bCvXBoAfrj90+rTExgmIZwN4qMZDY9/l4NcuMJdVvNJVVToHcmX27Xw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10391.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:38:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:38:27 +0000
Date: Tue, 15 Dec 2026 15:38:19 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Jingyi Li <jinli@purestorage.com>
Subject: Re: [PATCH v2 2/8] dmaengine: idxd: Fix potential double free on
 probe error path
Message-ID: <ayGlOwUvM-CxbJlR@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-2-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-2-25a4691dfb9e@intel.com>
X-ClientProxiedBy: SJ0PR03CA0124.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10391:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5293fd4e-d931-40c3-8756-08da6797aa67
request-id: 29b6da7e-6941-42f5-d487-08df5aeb5f75
X-MS-Office365-Filtering-Correlation-Id: 29b6da7e-6941-42f5-d487-08df5aeb5f75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|22082099003|18002099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261021135927099003|261022075727099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Wj2vhxPByCnzMEKDe55byIlHsVGkG2QBowCpN2Yie6HXFXfnOInQRTPDemRU4VY7UFNlr9/kGgFmQAe/sBpa66LtRys4YxK1qjg3RNcy1IGjEQjg9zA6JWwwjWs+yc2VZGcacn+sBzTL/B0xJg1dX9Ul1pRSpA5ibK6RHHdgd6dkO3iQkUXDUZfMHjelArYNg06SYGRZoJ8DkbgJKGhCy6iiqzSV2dzXPtbDnPmGJB7qg7jAIPfqK546N607QvlQJNI3B10DSVqm+puxVtB4UCF/3cJeJv76Ls7R9pB1kaf5QT1FZF5EPQ43CNYJ2menCFaixA0z7q6Xb8NhW1TGmruMFO23FkOVFPO872XZvx4OqHhNIpNELZyAQKx7XZ/7PBRtKcUAullWgedtnGluyMdaIBAHtlKzTv9hiQYHz+emYJJekvQd8QvMiPITjb0lPkBil5ZeTmI5YftNoDS3U70Vwnr50zVlgbXlDNaIojgI1t2L9SdR9rAChbw213OzZQJ6VKT4Pe/ZuW9j7YHxan6pWNR8k754iu8J72G483aSe+V3jRmlsDEVpFSN78P3paUDUW6aWZHPwzzK66xbUzrwcbZM4imMVcqtfASY19XPHoAwJWwy+9ZGL1xb/3d0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HBmjtXHTBL3poEpeW6Pqi5OgR9z+qxnxtHyEcTabVywLYftav+m1q9ogswyb?=
 =?us-ascii?Q?riT9BHyJjxrZeOIosflKm8++lnNWbq7OxzYj2O+OpZXYdZpv+5DZBWQF9M5Q?=
 =?us-ascii?Q?AAAAKpQ8wkJclUMgJR1JbScRUtXbT5bW+xwogX9xacf0NhZR7UMkBBwA/BYJ?=
 =?us-ascii?Q?sD8Gm0AaQSUICOe0qgaWrjiBq304cYgqoO0k/Ck0d3hRf/w/tXnar8AeUV5F?=
 =?us-ascii?Q?eFOhH056MtC8o9qn14FCHNxVZ1zn8uC0ipYgBKA6IrNiQMyEye+kaqKjENpz?=
 =?us-ascii?Q?hjzW6uxwDqEv7vULg1t5Z+S7dvKrj/x3jEOKTGwf4kaE5kzgkijoC0BZOfc8?=
 =?us-ascii?Q?4VHpIycEPjlEJGjhXFGDrnpn6uWMzC1ibC7EV5oRi6SnRbMEm6b2aaMHHWl8?=
 =?us-ascii?Q?xjPoSA1T/MwCxVxJL/x/9c/DpqGWHuxdi70mcY50ngrkmQNmw5TcNzLCQI7s?=
 =?us-ascii?Q?qCjSqQmcII5sjvYPVXW7yZI9fvaGiKt2zDgwyzRos4pREaYYnDvSA/vs/Agw?=
 =?us-ascii?Q?ALsc9m240irnOkf9TAO5A2shtJCA03WG0RlOCflBXbq0dZKYTTWzG7xpvkzr?=
 =?us-ascii?Q?+xd4IfgOnfGIogG+2yT5ralpsL6TfurTjqNAL30omN1xhz/LsG8VcSc++npK?=
 =?us-ascii?Q?CqCMPGs5On+HIf75W/jvKh6NPXoz6kun8AI/kXASBeLzGmmHZ8DZUtyv05e5?=
 =?us-ascii?Q?UbvvLkUhOETAvTTJDPvqejLh/cTOwDTwrzzixejPgP5s6Wmy/o9MoFWbnwu2?=
 =?us-ascii?Q?jZ5x3cc2ww2L0X5EOxxmtD0Jut8Nika4UxO3dNj/xACoOpeDVmdjipc02plW?=
 =?us-ascii?Q?I/nbrYC/agqrWnR+IOKR+L46szXoOhA0pmPlZ+B8w5QplFxOE+1Jv1f3ZYZM?=
 =?us-ascii?Q?fSpZzF+6VStx2n2NJzWkOmS35/jyc2wDDDW6AJAsUKMy3SFrfMrvPkMfQ3cT?=
 =?us-ascii?Q?ugnHqyEM+w/TkOSd9IbsVYdjXCfI6lUKkWFqQCWFNGGD61jSmtZNVzsphVO0?=
 =?us-ascii?Q?BIIQ9wqOYujPnELiZ1eQaub3892xHG1NDJLF9+1XOo6xnF1NMopxiGM6MJU1?=
 =?us-ascii?Q?J1ewQ9KnnJ6FOUQ++5CjbJvjEmRBMWC1HReC/GPq6fyAtFbNAR3ydG/M3N3L?=
 =?us-ascii?Q?HNlvB6XYVRC7yYuo3x5IsLFOaGDHlzyEwOJqJiw3ClfVAAfVfky66eqqnf5e?=
 =?us-ascii?Q?LKH598OEnH+wUIJzVyJUR0UOLFqEpQaqyw0mdSRte7fy4ntNnlPEksI1Kadb?=
 =?us-ascii?Q?CORO1iP9BFK2OVVDwz729HMbLn0WeO5Zw+PqYwkiZB2f5arT5qgBIbJqro0Y?=
 =?us-ascii?Q?niMZiVEfohafZRizOXQxXKqfZqGPAcDFJIBbcKfnyyCOMg+fkZZPFgLpto5p?=
 =?us-ascii?Q?Uq5eNvhqlWx2lAC/AW8M0K9AJ+qeG+yrq+uTdp2z7Q6CKD9aHB+AKr5UqrwI?=
 =?us-ascii?Q?92V/HtcWBB+iSN1F9WX+wbkW3A+qYFGTBrJGBHFk2B+DFd2qYH5Bo7tWkhrP?=
 =?us-ascii?Q?g8+CmstU3i4wvudHKPUNxrpoSIqXRFmNvRqmPLUwOwWW3x08vMkn3Q0hj24B?=
 =?us-ascii?Q?NBAuEQMZcYyOVVzAbM5jylLkOh9C2Ei+IiA3/2bF0T6mVSLbLn6audRtiQ+C?=
 =?us-ascii?Q?YJuCN49TdCk7E0Q6eht6tlwiTufuWek+EYl4fIjlnVz1nf2Ddq+POdpuQXM1?=
 =?us-ascii?Q?z9JTGRTg8r5hxnq5ztBdOevlNSxQeGu8CnBIH0VG2SSOEuwL1Z488IrF5j40?=
 =?us-ascii?Q?EbkrbJZWh03vTRR9EYvXGMcWCqCNmeYSG3wsN4A7uv48ZLXKMQY1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29b6da7e-6941-42f5-d487-08df5aeb5f75
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:38:27.7487
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4YRK6I62B22GE7BKgLFkXPWyH07Tnl8AXSOqWhELS2UT1OOwyyd49NOMCpequDVkSIsDAVtThteFW73wWvjUiNoTpqDGms3yB8grCpXh86M7r19OHgIG+vQVVQdapUrF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10391

On Wed, Nov 25, 2026 at 03:49:00PM -0800, Vinicius Costa Gomes wrote:
> On the probe error path, put_device() calls idxd_conf_device_release().
> It frees idxd->wq and the wqs, engines, groups and wq_enable_map arrays.
> idxd_cleanup_internals(), the idxd_clean_*() helpers and the
> idxd_setup_*() error paths free the same objects again.
>
> Commit ec2d428b2e32 ("dmaengine: idxd: fix double free of wq, engine,
> and group structs") removed the duplicate frees of the wq, engine and
> group structs, but left these. Remove them.
>
> Keep flushing the workqueue in idxd_cleanup_internals(). Work queued by
> the misc interrupt uses the registers, which are unmapped before the
> release callback runs.
>
> Fixes: 3d33de353b1f ("dmaengine: idxd: Fix not releasing workqueue on .release()")
> Cc: stable@vger.kernel.org # 6.6.x: ec2d428b2e32: dmaengine: idxd: fix double free of wq, engine, and group structs
> Cc: stable@vger.kernel.org # 6.6.x
> Link: https://lore.kernel.org/all/20260615103932.61828-1-bogdan.codres@windriver.com/
> Tested-by: Jingyi Li <jinli@purestorage.com>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/init.c | 13 ++-----------
>  1 file changed, 2 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 4b827a329756..9aab57a4b13e 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -166,8 +166,6 @@ static void idxd_clean_wqs(struct idxd_device *idxd)
>  		conf_dev = wq_confdev(idxd->wqs[i]);
>  		put_device(conf_dev);
>  	}
> -	bitmap_free(idxd->wq_enable_map);
> -	kfree(idxd->wqs);
>  }
>
>  static int idxd_setup_wqs(struct idxd_device *idxd)
> @@ -245,11 +243,8 @@ static int idxd_setup_wqs(struct idxd_device *idxd)
>  		conf_dev = wq_confdev(idxd->wqs[i]);
>  		put_device(conf_dev);
>  	}
> -	bitmap_free(idxd->wq_enable_map);
>
>  err_free_wqs:
> -	kfree(idxd->wqs);
> -
>  	return rc;
>  }
>
> @@ -262,7 +257,6 @@ static void idxd_clean_engines(struct idxd_device *idxd)
>  		conf_dev = engine_confdev(idxd->engines[i]);
>  		put_device(conf_dev);
>  	}
> -	kfree(idxd->engines);
>  }
>
>  static int idxd_setup_engines(struct idxd_device *idxd)
> @@ -308,7 +302,6 @@ static int idxd_setup_engines(struct idxd_device *idxd)
>  		conf_dev = engine_confdev(idxd->engines[i]);
>  		put_device(conf_dev);
>  	}
> -	kfree(idxd->engines);
>
>  	return rc;
>  }
> @@ -320,7 +313,6 @@ static void idxd_clean_groups(struct idxd_device *idxd)
>  	for (i = 0; i < idxd->max_groups; i++) {
>  		put_device(group_confdev(idxd->groups[i]));
>  	}
> -	kfree(idxd->groups);
>  }
>
>  static int idxd_setup_groups(struct idxd_device *idxd)
> @@ -378,17 +370,17 @@ static int idxd_setup_groups(struct idxd_device *idxd)
>  		group = idxd->groups[i];
>  		put_device(group_confdev(group));
>  	}
> -	kfree(idxd->groups);
>
>  	return rc;
>  }
>
>  static void idxd_cleanup_internals(struct idxd_device *idxd)
>  {
> +	/* Queued work uses the groups, engines, WQs and the registers */
> +	flush_workqueue(idxd->wq);
>  	idxd_clean_groups(idxd);
>  	idxd_clean_engines(idxd);
>  	idxd_clean_wqs(idxd);
> -	destroy_workqueue(idxd->wq);
>  }
>
>  static int idxd_init_evl(struct idxd_device *idxd)
> @@ -459,7 +451,6 @@ static int idxd_setup_internals(struct idxd_device *idxd)
>  	return 0;
>
>   err_evl:
> -	destroy_workqueue(idxd->wq);
>   err_wkq_create:
>  	idxd_clean_groups(idxd);
>   err_group:
>
> --
> 2.56.1
>
