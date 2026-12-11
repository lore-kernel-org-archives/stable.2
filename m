Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017324;
	b=SzYLe5psFWilPVSQRzrvQoFs3THuOsl3h8GerBBzGz7PAgLvcvF2QB/1XWS6fSvccl5e
	 BlYIIKSZWAlI+fbfMDLSBoWo/RxuSEB6ZfQZk6gcBP8QzjvMwLY7MeHZzHlluXGQvC4l2
	 JuC/85NCWI4/B7lzg0JPU/RvPtRJ1ccPp3jnLVwH4MMDm3kP5yvAYfAYptYVrQuka+MSL
	 JIrTFhB055Y3FLZlBDYsN+nyWYMcQmi0jrVhsR+iBnK5/9sYn/VltCdHDFbCYFfZOb8g1
	 /QD9WllF5PS8ZRtXQ2WQ7JG/Gg5xmcUOyZYMb1h+Kbr/hHIqRDAJ0+Igydo3hEjtdtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017324;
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
	bh=y5z1c7A0IN3E3rpBv5RaceTMmji4oNqHmNnNT5tdBz4=;
	b=RhV5uoGvtsuIqpmfxfi7h6KzmJPfWLdagZ6R1CE7X0YnbhiiT/0fTv+FzP0D2s6D32MT
	 B6ofgI1vqp/ypZ12BgwLzBkAxigqBWZx1+dCqsq6XSBKnKD2jnn2vrihE0l4zaetU2Q8a
	 2Gta9TjPFx8EQofHM8T/oQ6NhqWiCsu32KzinMnZTABjMCWl2XPTJ4Gor57jv3idlF16M
	 fhwumHQh2gCgqtyOMxlJXVqYvH5QRIAJ80cRLlIXqyb4LOvgS62fiv//ezsvxEMsfXxdy
	 iFq4Q3im1EmRaEnAWLeEK1sgigYo1LemVVN+Iw97+xnP8ep+PHcOzt62vuRX6FXmKCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LD7WMZlD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.8
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013008.outbound.protection.outlook.com [40.107.162.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228AD606A31A;
	Fri, 11 Dec 2026 19:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 228AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LD7WMZlD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BpY+UIPX6N5vCKgdDDHPWDhfGsDAOvkDAIjxRZkvjqQxPwG3wQrASfVP/naBz43kUHdxxT0QfDFLAr4FxtJTwVnceW10RIZ5QRmeRsGb17uzSXaBdG18zgFAknKxZF0MF8AG5dV7Wvc8vlQpgqUJTiiSdAuAhovYOqIq+tEOd1VlXv/Yxt712Arj3TBlu8ENaGdJf2CtbRFyTBz4ddhTxuk/hoHpTpMt6nI5c8Ha5yFCwh2nsz80Qxiou5yzszGJdjMbr9zL+/2UJkmVS+wQ1mI4vHQ6XojzTBxX0Qxz16S7UWZWgfAMD1WPUxLlge7ylRQmBhWfJasRzydbr1ktzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y5z1c7A0IN3E3rpBv5RaceTMmji4oNqHmNnNT5tdBz4=;
 b=qAUZ/g+qU2++qryOifs5/m1f6kVH2pb1f0NN0WG6qH1+DmjwnH5OsTYHIKHZszOtkImTSi4gPkEIUjy/BaPEaM8OT35Q69RfOzBSEV7teWf7biIVx8VrG2UR+uYuiGF2PNZhTV7dgA5dxNIR7jApPWC45v35KFssbjqc6b/EGgZ4DR7UoAXjAy9NZhEYW6Oym4qBoM595/xn0jgaIljMnj+ETBlqyb5HbieFoJDXwqw0qXnnwRRYbT2Q3nzGeQI+i5PA0PgFqMv94MjVi/i2EqoXicEd7AQSDfkz4LSlzPH2N7edPR8X05PhqqC6/gmhYpbiNrTQJNC1yV8GSajnsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y5z1c7A0IN3E3rpBv5RaceTMmji4oNqHmNnNT5tdBz4=;
 b=LD7WMZlDnKlO4dz7pqvIvoVyUMYgB/DIn0OAxauOA0QZzAIcMgronOjtt8FuAuae2QNZLfs/GEvAO4ptoN0S786rzEsQyfHJY2hS2ITqsCbBPZvyThE8V2VcbpPW8fT1ZUCbaxx1dkDuV3BZeYizkNs6Bdr/8wvagPWQtI910hQpd4VEWR0oNIGROm7q/mv3KDKzyXYbpJQqBteJrz8u9EELxROGt2iveOJuzGtq02Dg3c8UY2c0aP0VTIOoav6G6e65QnnTaBPkGOv3duT+JzE1pfSpb6HG+7aNqMAz/p0PWSSOmY/OfPsPI3vtj1nCiKCT0b1vxsaOT2Kp5mfmMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI9PR04MB050067.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 19:28:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:28:40 +0000
Date: Fri, 11 Dec 2026 13:28:33 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: mv_xor_v2: fix NULL tasklet on early interrupt
Message-ID: <axxO4UlgvA0I2kAQ@SMW015318>
References: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
X-ClientProxiedBy: CPBP307CA0012.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::7)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI9PR04MB050067:EE_
X-MS-PublicTrafficType: Email
client-request-id: f95f6c26-98a9-4653-b9e5-72088e8bb782
request-id: d2854aa4-9fb2-4859-bb4d-08df57bcf5c9
X-MS-Office365-Filtering-Correlation-Id: d2854aa4-9fb2-4859-bb4d-08df57bcf5c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|5023799004|11063799006|22082099003|18002099003|3023799007|10067099003|56012099006|261021135927099003|261021121427099003|261022075727099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	0Z1otqffFRseyu6sNkN41M4oQTgfR73cVlZ/91qHS7FaBAkoJCrngslhi9qbmExN+g+Dgp1COnHpzsquQJcPsjnwi8yaeYYQTn1RBW95IdWO6rcU1eXk7zqUkfvyCe/Q33SvhNqBA8TTgM/6JyHxP3Ky2T+H0BEXGKrm+61ld0ZLJJm6q2Y48z/i91Hgem41YzKToBbUMlFym4Ioh+O8FFKacLBONTc8JPX7rRqJRLFP72eZxWXeOTUG5bPNfXoT4sapkN/UzVnQxRXqEqAQ4t+J+20+4AKbJZdCEEahDDJURcXW/5qSz4hNofpn5a7VH6wXig18CxzEpDV7A6F8e9iT4hep0Wz9nh9nz2hkq/p3WF/UgqKKmqCFHXD1SgS6m5i4KN5d3KfpTZkVgGCCVBvSs8qxv+aPXikMWHU+PKo5Zo/SvXmvLJgtAx44kz8bVZJOlfdQiJ4/2THs4fuezS0OZcptge/1taPRnCy/R3x9MrArrTd+J6/84tXT6zvkeLHPUb3NYYuzAJd9TvxUJ19Vu+H+Jlx49QKDf07s1UWGkCtgDZko9DvMst8DsdnVUbYfwOChd5hyyyAE52I/kFngbw8733lki8eoHf/V4PjJLzd+wTr/uHGjAStXFSbQmKQiloUoRKGyWuari/kuslNOd2ddnUCSyLLuII+cFP8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(5023799004)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261021135927099003)(261021121427099003)(261022075727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MSGbEFojqM+tvMgFAxzQRZ64IkoKSt7x9R6c0IpZAzUupMm08PCAhzBvsAZX?=
 =?us-ascii?Q?BzAnhRkyVJncxb0VA1Da67rpk+LvKpPRKc/FRxYQLtn15s0z04+CAM1eTLtF?=
 =?us-ascii?Q?yqM9C0Pqy47hIVh3giMjBsWef4pQ2chGBGpCl8Hqp7ZUkBdn9BxTZ3xGefrN?=
 =?us-ascii?Q?xCzYUJmSz70suK4/umgvv4aqo8TxfXlGuCqMsQVCRhS2SupD/UrZ8I2FqA8/?=
 =?us-ascii?Q?Zuajfw1iDnMg6EBoGN4HRJxbYl+Su8qX2q9ok0jQgMfEAIevKoqSUc1U35rF?=
 =?us-ascii?Q?fQ2OR0qAN4HUArDahA9No97eZXRypX+3N6B9grvNpgAQN8YUk+7MKqGDS+z/?=
 =?us-ascii?Q?6kopedPyPmVFSXACT5Oy3c4ftdJA3su9uzURxnfFM9dR7jeLLmrrZyAVLbMf?=
 =?us-ascii?Q?4ASh1OXQo4euo+8/VcW5+Q3aLLdKbeXvv8PD8Gxj0RnyetLvRqPOPkczcL7u?=
 =?us-ascii?Q?iVNrO+F7w7vTIyI/MMaWKlC/CBwRuIht3UTHUwjiIQgYj+itnVdwCZj0sNI4?=
 =?us-ascii?Q?9lCGCS+Ht0+tOIX1fouWcyU0sah9BWmxaFxhU1EzrjTfunC6Te4AjPfP0s8l?=
 =?us-ascii?Q?8V9w+zmrM1b08CWV6o0rThsWJ/YsJclTkwPnFAFBBbh+rmrK+nSAmYtBifLN?=
 =?us-ascii?Q?ZfRtnKQ2YO8iQO66lUVPflz67X8qmQjUNalQ2FnsRIDLJA29HL1Wy+Jixdbv?=
 =?us-ascii?Q?brHYzNxZlWzqWkIJ1hVr0nEdEwYoAn/Hu7YJr5DM7ZKBTbaFXDkA/tc7AZhK?=
 =?us-ascii?Q?BbV7ge5QCnZ5w11qFe/aCsi+NatH1jIvoY2KNDr1T6wfIe9HNPq8X4yZfsE7?=
 =?us-ascii?Q?rj6Dq1bDv5VYQIlFS6PSP8AwjKW97LzYgns2aTszoWVH3QOcJWQXkmsxTBxZ?=
 =?us-ascii?Q?I/bzGsxInqIEYKmMrDj01/981kdbEthD7SiARiF6C34116M/exHPHV6IdQqa?=
 =?us-ascii?Q?+qvsP6lrhzxdwqjU3eyWWMPRm/5PrTZTa396MofY8xYOCaokXNj8FIdauCN9?=
 =?us-ascii?Q?2mkWUxgsJhAoh1JlzjI3OzvGZXj0LS1F2mBmuqo1KCAsYKwBZWJ8TDf4lKri?=
 =?us-ascii?Q?fIJUOglTxOLBx7wNJWoyXTHYJKwgbSUQTwB72kX4vx5RCklN9L0dkfnB9UJO?=
 =?us-ascii?Q?B2jpcFvXKQSbOP/2Iss6QsowUgaUOPkNCSOdMpNg/ORYbIhNK3RbV5FSnZ/y?=
 =?us-ascii?Q?FQoJXVefp51ZfwRZsnuYFkmfHEHpaXwY8d/nIJKKGl6MVsRE6kUrXokbe3FK?=
 =?us-ascii?Q?yR1/V7iFqpZdrDyesuzI49UP6lBSYbtCT2YkxBPFkoqSAhAJTin0ZgFftGhP?=
 =?us-ascii?Q?MMx745S6eYjLiCmMFxUj9keSzvRBO6EGuT4PMCCkrZkz/oI6HBxGxujh4sJI?=
 =?us-ascii?Q?M9bTndJWt9JwKMToSnnpte3tUYaNjXBnFTp4abUPgHdCla8+vQ6pNhyOlQJr?=
 =?us-ascii?Q?96oh7/DGnhSpDDSbe+M3jgOpnZi9Zss3KlHR8/iOj9jfkFHiD39rAq3qlhU3?=
 =?us-ascii?Q?kXt5ufWBbIGGpyadRKCGAvl84jgTz4Vx0huZ/co/2Sse8uAB/Dpg74UMv2Hz?=
 =?us-ascii?Q?3pS4+NnKe98XOKqKLePMTzVJkcdHu06Hia0y/iHiWEcWGw3P7ngxhbTRyM1d?=
 =?us-ascii?Q?vORNpkElDazqa9RKTRnyxVH0hYo8hUc0ysGJS5l7AcpRdnrHNbeHb+9S2NJT?=
 =?us-ascii?Q?avYHoawwBy3MW8pfYZMGN0ACDQMTEtglFsJl7apM4YwWF+m625Ww4lhb3ULj?=
 =?us-ascii?Q?xSWjbVVbLcIK3oDa6MKAdYhmEUy19ztWQcMvWkZNDql4zr0adhw7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2854aa4-9fb2-4859-bb4d-08df57bcf5c9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:28:40.1305
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b7nOU8cfaViirIupOmHuA1kIa2dLNGWcxlQdo070+H08G3OHGgDKpHSix4n/qO3tsSLf3bIyZhZNn0lWuw4139jN9Aq2HA2fttt2LVbPlLbMHFvFIdxjus15GSscHTeY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB050067

On Sat, Dec 12, 2026 at 03:22:47AM +0800, Yuanfu Xie wrote:
> mv_xor_v2_probe() requests the interrupt at drivers/dma/mv_xor_v2.c:757
> and only then sets up the tasklet the handler schedules at :763.
> devm_request_irq() activates and starts the MSI line, so the handler can
> run on another CPU as soon as the call returns, while irq_tasklet is
> still all zeroes from the devm_kzalloc_obj() at :724.  Nothing in the
> driver quiesces the engine before that point.
>
> mv_xor_v2_interrupt_handler() reads DESQ_DONE and calls
> tasklet_schedule() at :294 when the engine reports pending descriptors;
> it consults no software state.  A zeroed tasklet passes both the
> TASKLET_STATE_SCHED test in tasklet_schedule() and the count test in
> tasklet_action_common(), whose use_callback is also false, so the
> softirq calls the NULL func pointer and faults on instruction fetch.
> The fault happens in interrupt context, so the kernel panics with
> "Fatal exception in interrupt".
>
> Request the IRQ after the tasklet, the descriptor rings, the lock, the
> free list and the channel have been set up, right before the engine's
> interrupt messaging and descriptor queue are enabled.  A failed
> devm_request_irq() now takes the free_hw_desq path, which frees the
> coherent descriptor ring and then falls through to free the MSI
> interrupts; the tasklet has not been scheduled at that point.
>
> Fixes: 19a340b1a820 ("dmaengine: mv_xor_v2: new driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Can you combine similar fix to one patch series?

Frank

>  drivers/dma/mv_xor_v2.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> Tested on a v7.3 kernel with KASAN and lockdep, using the driver built
> from an unmodified v7.3 source as an out-of-tree module (CONFIG_MV_XOR_V2
> is bool and depends on ARM64) on an x86_64 QEMU guest.  A fake MSI parent
> domain and a platform device named mv_xor_v2 were used to reach probe();
> its two register windows are pages of reserved RAM, and the test module
> preset DESQ_DONE to pending = 1 before probe() ran.  A kretprobe held
> the probe thread for 3 s right after devm_request_threaded_irq()
> returned and an irq_work injected the interrupt in that window:
>
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor instruction fetch in kernel mode
>  Oops: Oops: 0010 [#1] SMP KASAN NOPTI
>  RIP: 0010:0x0
>  Call Trace:
>   <IRQ>
>   tasklet_action_common+0x187/0x200
>   handle_softirqs+0xf8/0x570
>   __irq_exit_rcu+0xf3/0x150
>   irq_exit_rcu+0xe/0x20
>   sysvec_irq_work+0x70/0x80
>   </IRQ>
>  Kernel panic - not syncing: Fatal exception in interrupt
>
> This reproduced in 3/3 runs on the unmodified driver.  With this patch
> applied the same test completed all 60 injections in 1/1 run, the driver
> bound and probe finished, and the guest shut down cleanly.  The patched
> driver builds with no new warnings with W=1 and with the default options.
> The patch applies to master b3b75d4f18c4 and checkpatch --strict is
> clean; it was not booted on that tree.
>
> A reproducer is available privately on request.
>
> diff --git a/drivers/dma/mv_xor_v2.c b/drivers/dma/mv_xor_v2.c
> index 1920dcd5886e..6b91ab42b3e7 100644
> --- a/drivers/dma/mv_xor_v2.c
> +++ b/drivers/dma/mv_xor_v2.c
> @@ -754,12 +754,6 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
>
>  	xor_dev->irq = msi_get_virq(&pdev->dev, 0);
>
> -	ret = devm_request_irq(&pdev->dev, xor_dev->irq,
> -			       mv_xor_v2_interrupt_handler, 0,
> -			       dev_name(&pdev->dev), xor_dev);
> -	if (ret)
> -		goto free_msi_irqs;
> -
>  	tasklet_setup(&xor_dev->irq_tasklet, mv_xor_v2_tasklet);
>
>  	xor_dev->desc_size = mv_xor_v2_set_desc_size(xor_dev);
> @@ -833,6 +827,12 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
>  	list_add_tail(&xor_dev->dmachan.device_node,
>  		      &dma_dev->channels);
>
> +	ret = devm_request_irq(&pdev->dev, xor_dev->irq,
> +			       mv_xor_v2_interrupt_handler, 0,
> +			       dev_name(&pdev->dev), xor_dev);
> +	if (ret)
> +		goto free_hw_desq;
> +
>  	mv_xor_v2_enable_imsg_thrd(xor_dev);
>
>  	mv_xor_v2_descq_init(xor_dev);
> --
> 2.43.0
>
