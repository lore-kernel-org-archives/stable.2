Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270518;
	b=XdkT2mgIDnjKOOJ3+Mdqg7DkzBoA26ocPrS85pfQHm24PMCk9qpdiHKnpQw73S6pLGvr
	 QJMOuZT2Axax8dgllBjo2Jw54l/RVt6mevoy1n4Zl5CgXi+q+W1M75lKLBNZzzod359YA
	 L3oTUaBs3iE6EYWeFPku0M9SXZ3Slqi1GIzZXvJwWZHqN/iwbVysQ3vR3O2vnIbCQbAwy
	 dswYZAS8lWJ6l4AUzwr6dbGkv04429yExs5PiHmm7IefJK6A6+XkynFdqVRQfOtvA8znm
	 /H6F6t5Wdby2YFeLG+TuGYjF9Uw4huV/PqVCY4ZOWaSNW1ZlIP0Tbv3/ym0dwEwx6Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270518;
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
	bh=d8K4yASvk2IS4pN/ebh3/m/w0yNBRsL2uYpzlnXFPg4=;
	b=P1A0IBw8byQD6MgKO50N3Ei2oLxcRa1slrkeRnyoqAYEDQKIH1Joiq62da6HoWbltWEU
	 KTlovvQAfMB0/QL2nc0sYgosIj8aQj0PDWkXsUlZWhnqhbTgsd3StbfozF0okxzZD9/Fb
	 +GiQk0Qgffu6HGNHtUnjdmIs7Xsd344H4R55+cDpvc6fD8kypHal7muzJxv42566LQ6L9
	 uAWJo7YUjoOWBbBApF4XTKUufDAwQsgT+bdUQaH4bgJvFeFREGuSDogonkQAjK96icJRf
	 FqK9oeI3+WOEQpPpPuiimupBLaKS/zgytyetzxJDaoJ8t7JxZ3pSB4EFIRUmXrQtyng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="aeQK/uc7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013023.outbound.protection.outlook.com [52.101.83.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE84606A31D;
	Mon, 14 Dec 2026 17:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aeQK/uc7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D0z0wvvkoLaekCot2CYhEDnpnHOay7Xkc7QSYbWhA9x+CmgY4RVM9gS//CNc6+B+Z7fI0evS2e/6mSzEQoWlptRYhity7bWzbJpmb7RkHa3g9Ogg/7fj029YHMScJGCFrJ04XXfLEbUA8vtfeHClExDnnuqCeDbvedUlIYFm30CXv9vEpZ0Rs51A47ZhYItqRCoqDZg+LLN/uIeQEqllUxqKzCYPOv1IXBEYWy7kGiYq9rxddukpVJWQJ+UBIOzQrU+2JMhTOgemA/a1DmZ56qFyFihvziqrGK/+qr7e8/pX+rOnGB4tG6gUCgggp/KN4WQ7HY7fFHw6GzWK5ygw5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8K4yASvk2IS4pN/ebh3/m/w0yNBRsL2uYpzlnXFPg4=;
 b=JLf6KVOAS45xeHbSOpWJUEomLZERifThZ70wQRsQCOrA81BVsaSCpo+S0Qrm7T6keTrrmAnnsn31Q0A2HpVWyD2KIqU5sSJF8GKbHqDhfvJmmIoWs5ISQM7zgIDTRlASkIotphvWSNG6Jj+ZzZBlMpKtyNiL4evsIR7FSjargdTyEdin6nkiYfT5Uy5fasmAtHblW8YusvEy6w5KsJCjK4GNdfgT8Jt8lBze24qjWt5JXGEMM0wsG8k/2jri7d7y34NYNZNodYX3rzgnD15eZcTRPEOsLF8Z082Do/D2F1oKn8ArqtRpo91wwN25XBnkoOADUmPOO5lE1dl5+U+4oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d8K4yASvk2IS4pN/ebh3/m/w0yNBRsL2uYpzlnXFPg4=;
 b=aeQK/uc7AWiqXH8CO8gCUEYBHMo1nc12XiVCoEaxnlHxfD9Ul10M7Gorrqi6KEv6PYXCU9JjsNu/3KeI8yZjZEoGNdOeoQxoFH2NwJZROF5Mgnbe7P34gn/9LGYu//Ji9LO04FqGF8N8hUjysNYJc/vRxMhFjWsBnYXlM5R3/wZwW6wXAMO8WwpT1+ua9jZGKzBWgadsa+Ow0qcbpcDBacJZ/pq8xwhFpo3fNAbt8FWlk0XgvcWPMOmMH2Cq5kXKkCxIMUui2BCpHdaUbIisEU5p0XVYIDSpR4iidInFguW/HF8Fys7Li3dRqiPCw0lmWDMs4JtM1TsUOWeJY83dMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8570.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:48:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:48:33 +0000
Date: Mon, 14 Dec 2026 11:48:27 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 5/9] dmaengine: arm-dma350: Query dma_cookie_status()
 under vc.lock in d350_tx_status()
Message-ID: <ayAr64b59oDSGx1V@SMW015318>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-6-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165545.3432049-6-lee@kernel.org>
X-ClientProxiedBy: CPH0EPF000005EC.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::636) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8570:EE_
X-MS-PublicTrafficType: Email
client-request-id: 97126ff8-147e-4faf-bb69-9f6af90c2211
request-id: 4fc05068-4ef3-4e9f-c707-08df5a0a7902
X-MS-Office365-Filtering-Correlation-Id: 4fc05068-4ef3-4e9f-c707-08df5a0a7902
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Tjfmmx5PJxPlwVqIe2o1rmvwPhZZ8ERK/3FWx3SagbFqyBq79Ir1n70kgMvGPmtogzu8OzEuoEi4uHFq/ZRs2MYOPORosxZV+WGWTk6z4uwDJEU3ckLCQFORqUCJ33r3OD6d4g5rBFV1XVzKWLPF1dwvwHRLgZoERpssNSzZ36mSSt9a0+K4EQoKHAk4BFKCGMz9bZHLpXlx9fi7Z03ilH4QpBykHfk5oLdpNSPc5urdkfQLQh3ojEV+ps9iOO42jB7rG1WnMqE2cQKKczrcELWzdDgzMKsRvF8rsDoiC75iHlV7D/+C3gj2Vkh07bdHPfhaujZAZYiIovPf4oegz115v0KTnofcr8joIHh1DrtC45/tZF1GnvFMcxXWULOWC0u0kK84BnASSyqTLPFBlameYYtduQCUe3ZqHgH3dLp7MLsWVWco+5Nke3xChjWHfsMz+ZYNh8lqls484AvBvOnJTU6SBQHCbj+4BlXadWc6FrU5I1C1DRCXCnavijr4iqsZCx3jLbVm8WV8IJGP9cCK/W0jojwZqcRK0Xd7M39c1gke6Ecq1l9+wC5nrOchqSCub/eR5PloUGti1g1SXb79lEJpMiSE0t9IMBcHNFs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2eMV+z0XUmzDE1Gn1XDxnvUQYN3xg1fvUiYbVqIsjDYgsaqrvi+ZXqIzLJ5b?=
 =?us-ascii?Q?TBsYbOCN5JY3GlL6aMSbXIpK3JfuqahrszAVC207z188AFh6kyskw6dOFRtR?=
 =?us-ascii?Q?9PWRdwykEdKjJnTaIhuamrW0cQkOcpiMoqWIKk3wCWDQUCANMPm0x/6Ote7N?=
 =?us-ascii?Q?mGZf2IodG5oiQtRIH5UZ2pCROiUNPlVh7oMU0TlZlqhoJ5aGYvQCIzifGHkC?=
 =?us-ascii?Q?m21wuU8jYtE3+09ht98v9kA/wqiJFVH03R9Mrzopw0aaXgqpnctgIsoq7Ekz?=
 =?us-ascii?Q?rMoRS849sKdjmx7GHNDCvPWC9KuySMBabb1um2qXFxV0y9YFpkW00fQpDUZB?=
 =?us-ascii?Q?58KbMMzF6YyxJlfEoyvig5UpDymW60zkzfV7cNlbagklyDelTHYoL0ty/krW?=
 =?us-ascii?Q?IAJ1kgRSUZDVN0oMSSwyB+yDEhoPjF+N2lhkFYXO8bg6mFwVftSbeh0qJqEN?=
 =?us-ascii?Q?izw+gm0nBIdT/ClXSSBd/9jjok3bpfqp5W6B0TqKe4It0NwZOcb9Lw/2601B?=
 =?us-ascii?Q?gxE21k1HRuwlYrB9cwb3h9ARmYn352vhzOKcdoXpxoyIQb61CtTsoSkAQdyn?=
 =?us-ascii?Q?kAoSMFd3AmDFJZ6TgtlaF8AzqUsciuQrwcNHeF7+N5fczvpm/lTVdNXEitc/?=
 =?us-ascii?Q?O75DOy+jJtt6tgLXreDlIom3ky3h40TjXXoRUlKkLnYyozy33vZ1wpW1SHUj?=
 =?us-ascii?Q?WXiRZRzX9U+zNSREwYx5FiRw4qleuAqZqGWslGiG0GujUsVt6Qfl06jejoDk?=
 =?us-ascii?Q?PaGY2gCWOqBjKorlP/1Yyf/lS/qj2BxVFzrAFqQ49WqlWjKq2v90AIR2vXpd?=
 =?us-ascii?Q?K8sIjNIGg+zSN3qtIFGtAbti4uuobCf6nw4hoYFyUm4BL2/ttQSrJcP7yxYX?=
 =?us-ascii?Q?RDxkje77rZUpKWlnU11CjZlZXp/TmOz7Lki5EuHwqLJJgqVxQxJozxB4olBx?=
 =?us-ascii?Q?EDwp6L/GMJ/mWQOnSinzGSfgyHa/brxcPrimo4Kj9vBxNyX/C9BKMe55QvT5?=
 =?us-ascii?Q?GzrpI4kHhwu8D8+sbmUiDyIqSPKnXZjTnBVmY1IYaJtkzAjC3NrJSO4o5fF9?=
 =?us-ascii?Q?pCIKOjrTkeDSL2bw5/CFxcG/D+BZd301t2qmTpOO2zht+a7naM5pIDH+raL4?=
 =?us-ascii?Q?eh7jwaEURan66nnCtDpjXYMjjraModfb4qKpyUph47V/I9vx29InZiHSM012?=
 =?us-ascii?Q?GzczgnFVxMcRyMjtIC5oLmHDI4W7HVPFPuAC8ckvZ4arY0l74I4ihHQjbkl0?=
 =?us-ascii?Q?iqv9u9vPIbwOEOO0Spd5dZimlIVYhhxJ9GCu9lGZYBSgEj0kdD7SELbOtoWh?=
 =?us-ascii?Q?ueStog6d9Ov4RvYz/415jTt2NOH9DlAe4z0e8dsgj6eQm9O9NEB2r6/L06CL?=
 =?us-ascii?Q?poIw4WFSKZeBPtlRuFjjZjiYDijen3w6rz/zlK0AJAXpr090XsGNuoCtL1kE?=
 =?us-ascii?Q?3UXokherpxjsZ/gFpCvt7Nfjy8cUaTf/n+uoP5rVJV6CgHAWS9IokWsdtVx1?=
 =?us-ascii?Q?xl3vPagCf24QBO5rpaMiIdYR6WTmxmAet6XqJS54omXYRKmKreKdOWFn8LyT?=
 =?us-ascii?Q?+pIscJ3ALMelzzcKHHiqbMqnnxKK69wdPqZKz5bTO4+1imNmnVn3sqLLNBaO?=
 =?us-ascii?Q?XSG+cB8fzmJQDrQOBDLcFYcGdHn0hurvQGwxjVnzT47/tWqsmFrADv7/ulU1?=
 =?us-ascii?Q?IlshczKnU6EPaeT4U1aRh7m8869hxz0UVtLL9av8gjQRm7diPb9nW6RhkOHq?=
 =?us-ascii?Q?rdqVYqTdseRY+nFy33//KsC3cTWyNWD+dAZAtnG9NmeqFoXocSVv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fc05068-4ef3-4e9f-c707-08df5a0a7902
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:48:33.8387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: weRSWzbgWF7/l2cdiSwMQeou4Nnw4rscigLSeLWHibYdtRAEcl3h2E/ckAbfnosO+09LJFrZH/Xm+j4/R/iFJpzYRFI+GZ8fq/JJzymu3RZgUEfTfoPAIvJJG4gu+ibs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8570

On Sun, Dec 13, 2026 at 04:54:45PM +0000, Lee Jones wrote:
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

>
> v2 => v3:
>  - Rebase onto latest linux-next (no functional change)
>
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
