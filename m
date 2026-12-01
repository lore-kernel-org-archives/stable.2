Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156564;
	b=VLbWIUqs+2wGp9JjMiLF/4Y3b1+o5LJ+SNvaWUpSZPYEH4BtJWc9B+8viDarcQtl9Xpj
	 WFqExQOtk4ON0YCV+rLMyQuEhUPvC4PmeZ0c6sVPrzkpK/rF2iQggzO7Sal2R9Ekyzpbq
	 ljHhN+elHwY+UJDRj15oMakyj3oq3US3U1IrGlp8hNKLaEUUf9qkZTGrks8OHIgDLtcen
	 PfEXVRV0pJq5+8bGZxrGpYrMPPGnLupXTV/jEZ/s7fP2JosgNs11WVbYPZ4BClHGM3NmD
	 HsiWRUzLKsJNKtLTIQQj1dF2foakWN2iDbhpguqTJFO+I8mA+l2Sw17NEvW1Xfy9N6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156564;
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
	bh=hbwoZ4fmAJgOnAQ6ljIFEwp6MG9ngUDp30K8UJqVjX4=;
	b=3NFGHGq6jCW333Am2S0R4U1U6rzDY3N+vs5h1eOhHApxMFcTTSRiOb9TktViTtgxHp63
	 dKhsdYS+KBeHVbeCHXB/p2E+gQEn99hBHCTObPn39116TLmPkzfhC6hzzl8U/WbrOJlOT
	 IpCjtENyEJ0s+3MGADaiZjq91f4OB5ZYJ0r5NF348LoA51OK1F0kWEe0sigkwUIz17Uvm
	 EFWNmzsKKFJwMD+c7vZIppU0s7xc1g3Ps3gP1+lfyAnko/Du6YHlV001xtDaNq51klUUo
	 Th2FU+RUVqQFvh+UnL9lqtqwvcoy3xiiPA9egF3Dj7yfLBqM6LtSrXKrmkVGcibFnMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AZ6yLEaJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.56
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013056.outbound.protection.outlook.com [40.107.162.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C86606A31A;
	Tue,  1 Dec 2026 20:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AZ6yLEaJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zEu/PIRBpSYq+mzFhprbDmAsvT7GRLTkCRqSsfq9e/e/qyhFg5+SyEWaoeH0YtyJzVTVt7Re2v6c/m9P3oJNzQPO7SYR6Fi7nO+DRVIS5CzruzHmlP/KX6OZOcaLTysADmuPc6OIplCWnMmhl7sYspeH/iJVQD+NtCCbKulTKYEjCVtb3MVhBnEnkbpvtPVWvQUxySYjSV6g3IItqpt9NPXSgwfXG0resrkELx6DUCHW1YFN1aRf/gyz87fgEhfCCkICA/Znw6LlOIUPP5MZsxtaWJz5jUn60/IdX6a2UqYO1cEaM8zo/UNnQbLw68IMCRdOgw88R5cBJmY4ERZGeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hbwoZ4fmAJgOnAQ6ljIFEwp6MG9ngUDp30K8UJqVjX4=;
 b=tBtTvVQ710WW77yeWEeOMslz+g1QTgb+D+SjEMoEbCTbjixs+MXZZid+OTcGIO2ph3eeDxmQFaC6YZOKbDq3UtDk/ClaAQJxDI0WVRijBNlzMyM9WP5k0R7quYwsjnnluC+CQSDLjM8kALlk495S9MwsEujbbojI9yieKqtHnFnwQiUUrf+Md3rdwJDbpXjuXz4PF9PwxwbHJhS5iYLN5EGfQt9lgeXsgSX7JIl8QvULGlHFpQfeo/wZ3vNpHBTF2UaIWZRcbTQhlNh/gqQxeHg/SQHnApL4sX3sb2B+DdNtRAiAtcVFfd4KXuzpSDKKuIMtcTIgFMCn/M273C3/EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hbwoZ4fmAJgOnAQ6ljIFEwp6MG9ngUDp30K8UJqVjX4=;
 b=AZ6yLEaJvO8q45YKomyLuR2r3r/6wZoD5L1imA78Ri/41rVo1Cn/k3RTZMGp7Hw21wOoFyw2Yxdeter7gHqBHHoTZkvRF48neZmCXcyP2pQ0tMCb+P4rglHhjsuw/5xLZUbLdg76RucmPI3m9UfpMPD8Sl7PpF5Og4brVFixHmBAqooaEeh1Mx5h1DRMTRFXontmNCZs6ZWzsWVJonVw1eRJu6JNbtrGWxjlMRxw6pfh5eDik7I7rcck6oURiXza0og5wX02Gjbbz2QzZp55e0gTgP/POYWaoFltStXETE9btdDwC6c4ssvlfy+PrQ984TMhZSwP9D2pmlxht0xYeA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB10327.eurprd04.prod.outlook.com (2603:10a6:150:1e2::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:22:38 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:22:38 +0000
Date: Tue, 1 Dec 2026 14:22:29 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: tomasz.unger@yahoo.pl
Cc: Vinod Koul <vkoul@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Frank Li <Frank.Li@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	dmaengine@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dmaengine: bcm2835-dma: Add missing
 of_dma_controller_free()
Message-ID: <aw8shaBlA8yq07PD@SMW015318>
References: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
 <20261129-bcm2835-dma-of-dma-free-v3-1-cdb1c9a32b55@yahoo.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-bcm2835-dma-of-dma-free-v3-1-cdb1c9a32b55@yahoo.pl>
X-ClientProxiedBy: PH7P221CA0026.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB10327:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a97df11-f703-4f4b-90fb-08df4fe8d823
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|19092799006|10067099003|4143699003|261021123027099003|11063799006|56012099006|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	MhDB6lCyq2dn2BlfaSwxT2uKh1KMno9JKIiIuW5cc9mCcOvvX8ZYLAyFrFmYs+Gq37UhpdjIwPnd2mNcPv9sODQ5Ra23awG9jaxLLD3PcfStQgHzGrisveNkRkuBkdEQgKnbI3pHbSyQOkuHh7cGqCKLGd7oVBjxNERnp5zPAJ0h/7C6B0Gjr9Z4pk99U+F527w4nhGDM1jfI0Oq37OiEOt4lJJiiFh8+I8EBsvy7jTP33inMaTCLCbxw/KHvD/Xsy8dYPfHIge9/b9AZi1rf1ogADpuG7010LcGZHMcrLBQsQWc/iInNDgr4lB24MohAI9QL9u/9lfCB1AZB+KEsGQdIx91Jyl6+PjD+EgshOfQYHQxkSa4Wr6pVdqa4t8EsauVj8sqFNfNmB6mwfNEPLMHivffHXpV0Xk2BovSnocbkwWWyhhEDWAVbuoZhjxjikBEvVhB1/v0G7Ddge8ZNiM3Itv79toAbbrDWIuKHUYEOQ58Y0NmiekeM+mnl2J7a+PSWe0eXx9waWv6RoFvE+9jpu/NmYCeNBmA50MTw0DkDnj4giIUYYRVU2bH1nKuqhSUEs+EOJyK74ft/IC5oTLQ4toZjkne+8NdYTWQDrkkyVyZl/IzpYVwxrAEEegwKof/fyeN3pLIGNfZ4pu8rFxbe7SxA+Iq6zNQvKBUowg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(19092799006)(10067099003)(4143699003)(261021123027099003)(11063799006)(56012099006)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3xn7kEB6IDpZ73F3EYqrM6RHYUIhFTPwYvBF/EMYwmrIrnLFk/WjujE3n431?=
 =?us-ascii?Q?x70L3UlX8pbBD7YEjel76SaJxnK9PIPbw9fHBvrDnUgMFV3w8ebz8046K0+7?=
 =?us-ascii?Q?hWb7X8Xq430Z1BFn1zOxJ57RFPxN+N1rZfdrA5a4EfLbUvMXr+S4PusdauuE?=
 =?us-ascii?Q?KPgBe9hECI/+ObpATGT+CA1BUm5ICpfQ2QBwuK0sU8PK/QCHzawPXiBX2VmJ?=
 =?us-ascii?Q?I47GDyXjKFNyGIhorcya8b/cc8JXiBFal12VM/ypnfVoGAlpUfEl4Y1fo0W2?=
 =?us-ascii?Q?8x3cGe7t2YWClLbSYGZ4a4usaP1rpsyMp391g29yHXZL8obPRLvALNIWsf53?=
 =?us-ascii?Q?FNW3FU0Auyz+oKt7DXb55XX8BTxwCbELaRjn4QH0sL6T8VhlXqpyoAmZb2aT?=
 =?us-ascii?Q?W2qOXAv4TJ1YDrI25VncgRTxY0Um6pXdJoIswkfFKfKle3OMINWbLLiZQLPT?=
 =?us-ascii?Q?ZIQdfDfR0cw2yl9y9YQAfvLL64s1BQsmsxChUsgnneVbHuUwhLL0pDqsuEKF?=
 =?us-ascii?Q?zrrJZDg9Tjp8uQDeYDd6iVcIhJYmhGpEE+u0+wzbAiLNJFheGYwWqtEZBER2?=
 =?us-ascii?Q?JcbYa/iSgOER477o/rScDmD4/pUQd/9OHGB0Dn4DJDtqgvhPtyDx8v7fXqPp?=
 =?us-ascii?Q?JhwsxgMJcuZvqCQI8+Exf2ASbztmJtn6iP1PnDqOSzTryZ7owvj4o1XfKxNJ?=
 =?us-ascii?Q?Ti8PU/SQCmb/wqPCJW/E2GvaF0EeP4gypoTNkyXg6N0Vo6Pqczj/oJA+7bVN?=
 =?us-ascii?Q?VpOI9oY+4sPtwp7IuWUcZMU2pKjoUHZxyFyi3Ul+I3lFG9CTo9Fk/xrD6bHX?=
 =?us-ascii?Q?hDLsW3EwSc2s8Jo14VNBO2yLhOMrGK1EDi7LmPzxpyblfykisCQSc40S7hjk?=
 =?us-ascii?Q?gy7nyfmDsaA4lW2ikR7zOhSpuVCdZuFx4bQErVGBCaGogfnqU01IDHjJP1LB?=
 =?us-ascii?Q?K/xEfaSc26iIOYPtDKbqJI5VPopxG+fFEzL2vkhRrkvESPVvHw7Ek6aMLA2F?=
 =?us-ascii?Q?Q2n+eG0n7nJ6YiaFiM+blJvyflt6GGEr2lcx8czfi9g0k3yeYJotaFq1pCn9?=
 =?us-ascii?Q?r+ifQ98qnRtZIUE+gggJB0MwK2PMO1dzHIREcP5KWia0RS6ww/M3wIdKnyDe?=
 =?us-ascii?Q?jVIGSIbHb9eKUI94mqmtqMvrrXpuNWBMkkxZQMJTDGK/WbaPlu+TtdFwYLwA?=
 =?us-ascii?Q?CPWJjxyxmZ5Qo+9aEazagsJL1sJ3bfRA5Y29J/KpAvmOfVHWUB5SBQ2eSByu?=
 =?us-ascii?Q?DwWrAxuuA+JlabbHyBzkD30vx5wFw9eNt1VdbQNIlAPiqoNhqeZcFak0cmFS?=
 =?us-ascii?Q?H4ZZVVBOJ9drRAxhTkq+FrvGOi2bRAXXRLYbub7maXO2f30HM94knbnwyqn2?=
 =?us-ascii?Q?MB12RrpbIrkdmHIgev/RJqgLwDRRMK2m1Bnpktin7PwUIahOHNXgMFOHtxkU?=
 =?us-ascii?Q?RYgZ272Uqi9voHgoT2kEp7hVrF95LjLyM1kIZZODRPKcUSaOXVbbVskQzoP5?=
 =?us-ascii?Q?Gp+bLVnWGU3PO50FVnGJxtlqlYw5bGVvVxmwfgkGQowgav35MmNOYMIfg5i+?=
 =?us-ascii?Q?BGEDqYbR+VKb4ze8sYx6FUUHFlLtQl1T0pXae93I7BIWrNCAaxg3lYTrGk8h?=
 =?us-ascii?Q?A6KOt64SGaiN0RC+Q4F1bxs0c2JZNrxpE047S5y4NBRL2raM/ORVx4UUmC2j?=
 =?us-ascii?Q?N2b4vqCGtGFq+lFrndxh2r8V9CQZtjqtjK1D3VLwpgSdyEhLANBwRppzTfBP?=
 =?us-ascii?Q?MsWnRrxSuDmhWzA3oCWctsp6KaNo6nKuDWOu3OsI0C3rkQSmjbR1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a97df11-f703-4f4b-90fb-08df4fe8d823
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:22:38.9116
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mUbAhRlqUrm9rC+qxhLq7nq9+K6fKMMnYAs1qLlorLGN/4onlv6bvKRUT5jQTUTVPPq/DPrpL4v8OCweg0XSUHA+oWRGhg2//WyAfJkkkhgbBsrU3+jv0SqLRsrHWolw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10327

On Sun, Nov 29, 2026 at 09:01:40PM +0100, tomasz.unger@yahoo.pl wrote:
> From: Tomasz Unger <tomasz.unger@yahoo.pl>
>
> bcm2835_dma_probe() registers the controller with
> of_dma_controller_register(), but of_dma_controller_free() is never
> called, neither when dma_async_device_register() fails nor in
> bcm2835_dma_remove().
>
> The entry stays on the global of_dma_list and keeps a pointer to the
> driver data, which is devm-allocated and freed when the device is
> unbound. The next DMA channel request for this node is passed to
> bcm2835_dma_xlate() with the freed structure and, depending on what
> that memory holds by then, either fails or crashes. As the stale entry
> is found first, this still happens after the controller has been bound
> again.
>
> On a Raspberry Pi 4 Model B, unbinding vc4 and the DMA controller and
> then binding vc4 again results in:
>
>   Unable to handle kernel NULL pointer dereference at virtual address
>   0000000000000018
>   Call trace:
>    find_candidate+0x64/0x210 (P)
>    dma_get_any_slave_channel+0x64/0xd0
>    bcm2835_dma_xlate+0x24/0x48
>    of_dma_request_slave_channel+0x178/0x2a8
>    dma_request_chan+0x20c/0x380
>    snd_dmaengine_pcm_register+0xa4/0x2a0 [snd_soc_core]
>    devm_snd_dmaengine_pcm_register+0x60/0xc0 [snd_soc_core]
>    vc4_hdmi_bind+0x4d4/0x8e8 [vc4]
>
> Free the controller on the probe error path and in remove. In remove,
> do it before unregistering the DMA device, so that no channel can be
> requested through the node while the device is going away.
>
> Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 06d830d36882..cf29d897450e 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -1011,13 +1011,15 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  	if (rc) {
>  		dev_err(&pdev->dev,
>  			"Failed to register slave DMA engine device: %d\n", rc);
> -		goto err_no_dma;
> +		goto err_of_dma;
>  	}
>
>  	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
>
>  	return 0;
>
> +err_of_dma:
> +	of_dma_controller_free(pdev->dev.of_node);
>  err_no_dma:
>  	bcm2835_dma_free(od);
>  	return rc;
> @@ -1027,6 +1029,7 @@ static void bcm2835_dma_remove(struct platform_device *pdev)
>  {
>  	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
>
> +	of_dma_controller_free(pdev->dev.of_node);
>  	dma_async_device_unregister(&od->ddev);
>  	bcm2835_dma_free(od);
>  }
>
> --
> 2.56.1
>
