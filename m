Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796074355;
	b=B4gPnacxI9VMs6DySqY91zNawZRiyf2h7Z9K0NqI/FxyZe+oxytCeGNoYl+6YOyphSjA
	 y76H4PvfcjijWKEcqowg2YViI4XJRyzzGVSwpLfmgnVtAnVANUCPkKGWU72AuaIOEtkZY
	 nCiJuR8BTuCv60qx3dV9sk5t6FTaoyFlysb0bkplaRlKd45EF0sCvzV3EdsAX57vGRdnX
	 Ze79JUV0EigeZr/6MhNCD9GqLRrgZqwNFUgHPL3/ciXhWdRufyVF2ohnjVdNGhyZLh9+y
	 SMHBdKKrtqOaom6oL0eApFWh8j27/a1FiMBQ+uSYjvDr/Kh7OhWZ2oGiLmLJoMplMSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074355;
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
	bh=YtmnNcaITGM6jBnwY5hmDe7sxrpohcxLMfUmXkpG+SQ=;
	b=yNWCs5rs2MWHz/z+OfapwBHe8jt4H9gAEtFOdRZsu3Vxr3AvIGHHrl63bagnV4X971rS
	 11S6fN0nQIerGIcpPHk63wEHfcexmj6ZfJIf2PJfj2K4OUVuXTqoGP3oS7I+ZJ1xDBFTn
	 lPcS2QqCOh3ywUSR9jFIMblxfLTDLZTZonkpLlWq4U0kxP7ZTgR+uLcRoqyq7AL4ZTrrN
	 4Bp6ncYqU67OxWZdYDhPaBs6nW3RxuuESVAy1USGrMteNcuWX74McFOMi2OCQ9nGAh+P1
	 8s+XfuaHAIPeQ4Gtoj5mTeFMatUHczNhBjkCCX+CYwIb8vjxNW1lvxaILgR43bAIwtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DRpovNED;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011046.outbound.protection.outlook.com [52.101.65.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE426606A31A;
	Mon, 30 Nov 2026 21:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE426606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DRpovNED
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s1r2lKyS9yh3Ca+QQqxOxZcYa/gKFpCG04lrxz2TH/L9OB2CWjDv+N5U7VWUlPlhLWKCtrszA2pf1Vzscj+lljJQBmm0qcmOJGmrQm9HF9xMTMNYefD2xhRUQW1nMwsOm8+PQlzqLZb3PibNhMS7uiKMYrGDD4ob5YXi5DP1eTCi1ULPFNTO9TYmjJckutKMWGSUGWRAPKINJfwg42ew+Ip+gfTC4z7bGRHfXNocL6yRUjY0B0JIM+2VgPP+Gym/z5flIqLz99vmEMWw1CfBTMclO3DCZcERGz8XiaHk2qCYC5aP+OaZUxHG7eYMJzcBobqsBzmLlo1jpo4/z/chNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YtmnNcaITGM6jBnwY5hmDe7sxrpohcxLMfUmXkpG+SQ=;
 b=MiHSxyP4Fdm4wZdVxS2FNaZvP52D1deOmZyTR/TuwM2ua4Zc1NeTE4b3PgQpMBQY0Lf3HktmHr00Sfh1Y0pfFFybHLlSIwASbhAmSrcPRcji7WP2eMJABkI805/omFCpzIUjbcOUUjY0pH0jK52ZWigRCVZSw9oVd1BICwwNnyUHJSj6/0W5wwqNCNlgigxq+4jSFEmaae2hzjqd4Ym4SHMf9E6A/sqJ6r8WgWyOJDXcpXuQa5gB0K9rv86bmgnfOXbfWkJZ/YfOXa71dlR4tkr7WmdnJkd5s3to3Ld1+nhJkLeuM/hyc7u55FZszfhyl0XFMJonln1I/Tf0aG7L5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YtmnNcaITGM6jBnwY5hmDe7sxrpohcxLMfUmXkpG+SQ=;
 b=DRpovNEDx5eIAVAVfUVp8hiG1krEpObRRspKIljTcCq1c4ucpnxpXjPIOXyzU6pYa9ptW++JOcGUA3Eu6WFktq7jWIaAFq8bIJRsQAwOfj4SZDXLqWk75MdCFcH1ruIp5ESmU4BAzLohfi+nHEGpMLzVHo8wLFMwz1ZOdDmeYsXj2yb16yHgF1b3/4i5f9uGocGgKULXghvTDcN9zZWhsO5sQwW6985VtwaqHShw/vy9ejZaIh5G+EKDMWuAadsKD8LSXiMobax/ZuRqGIT3hif64AvHQZ45PzT2x/cq4KTvSv65nOw9RyTlkTIu6pY0Ua0Kcc5JhjXPJ6frc+g9LA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI9PR04MB671332.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 21:32:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:32:31 +0000
Date: Mon, 30 Nov 2026 15:32:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>, Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/4] dmaengine: idxd: unlink a channel under
 dma_list_mutex before removing it
Message-ID: <aw3rZp3Oz_ZsOZmn@SMW015318>
References: <20261130195203.1901143-1-daniel1.byrne@intel.com>
 <20261130195203.1901143-4-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130195203.1901143-4-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH1PEPF00013302.namprd07.prod.outlook.com
 (2603:10b6:518:1::11) To AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI9PR04MB671332:EE_
X-MS-PublicTrafficType: Email
client-request-id: 91f9ec6f-ebed-462f-8af4-900eb2cdc696
request-id: 8fbcd1fb-2acd-4f24-0821-08df4f297026
X-MS-Office365-Filtering-Correlation-Id: 8fbcd1fb-2acd-4f24-0821-08df4f297026
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|7416014|56012099006|10067099003|261026121527099003|11063799006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|18002099003|4143699003|22082099003;
X-Microsoft-Antispam-Message-Info:
	MDUMunHbOrsfOE6x1y8dzxheiR6fulzNkxBhx7nYmyruskMG2qSow9vUy14hmugLie8nVxm8IIBacM489Qav+H65blcdTatYouKidmL3Fk875nIslJ8Ip+XuibSjI8uP9VPpMzXJBtORzM2MbKyxkAT7BPdZLPHFCsmmq30BlHlJU9ZYLy8k9sNScjCFA2Pkmc8ao2vIeGBaQhmdPhR7zdDEKHCBqrsCX8b0c2VvxhANdhIoD7vwBt0+IwFY00Qc44m8jdPj4/53dracodp+Z6GoZ3T0kOUx/L64RR3biRZv/G2kKNH1qS0wnIT/DQkbdw+L1Tmu3HODF49DxB2pPSV45Wo2hJv1CTbA2QAz1ed1JJZY4QR1Yl0j/QKgzHLIxWVXLoCQjx0nau3mUNGe8/gKOWvjUNDbJSSlmoW/PIkISqy5kPTTo6HZbA8nuOYJrvPpFfcKEY+ZdOg/9d12Ao3cbxxd5bncxHT5YoN5qtBULidBQig34NC5vVa54U9q+cbnFzcvREdeEytkKbjIkTE+BlvhJImXoNkFTINP3Cyk3wO3v2Hn5nw2h31L9QNqpl1Sza3dOuR5ywZ2H7dlAH5a+L4puot+mLibaIPP0Gq1wl1Thvhs1gN9eqUVPMglazZK3aCXUTbAtOkx8jSfG+cdEI7zFFScZisdpxNBgBw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(7416014)(56012099006)(10067099003)(261026121527099003)(11063799006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(4143699003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mEO7fTFKk4KyFqDH3f0Vi3ztTzUn6FbPcscCd3A/x4LR9g7He/F3cYjC90eD?=
 =?us-ascii?Q?UUzq8ToyyAH79za3u1RtCM7KV9IyR2AScPYvHS37ayah88sEdwjYhXfYhIPJ?=
 =?us-ascii?Q?UkI0xIANxuNxnZdvBX0L6W2x7cGISmV1g9dPG3w4UMrSBh7nZqMLLtdzc6Gl?=
 =?us-ascii?Q?NHMTQ6unntyQY5m0oEPCk4av/fqNiwKnKKAQJnNpHtIqbY0FrArSi7e67rjg?=
 =?us-ascii?Q?C0Yws837OLGOJo7HIjD8IURwgL26R4BmnRI1j0Rg9n8Z4kTe66OlCFeFdW6B?=
 =?us-ascii?Q?ldc80/sUKqDIr1NX10EHjFubAWb1Qv0nveftNNw6dqO0JHUs3bjPmtO01fIN?=
 =?us-ascii?Q?ZTqpQVlPku3/qqYFpLCJhR/6EvbQlBgf7LwfyEW7sOIvdcTlyaFWLkYAcN9R?=
 =?us-ascii?Q?V4A0Om0Sai96oVN90dMQ+wV4SKDhcKhFDMVqBKOp5C0+FahnraKaAf/cpGKn?=
 =?us-ascii?Q?ohZ+2vnJ2gaoPFoCGuDe5i2W+dSHOJ6uQIvbBzuHsN/WbcGNblJdL0g+2MHZ?=
 =?us-ascii?Q?r/b7AjbE7EpXsvdcBffj8qg95eUMB6CEf56fC8890VUhdFR9v3NmZTdVLuIz?=
 =?us-ascii?Q?0zrzfcKg3Klz2p1ncvkdTr+TCdpOVTcTuXDWnxx6O+S2q1+kvnI5IW78A72E?=
 =?us-ascii?Q?TiJJHjYtnp8QveEVwCaUMRwnBgRvFxCszZR74PaCjTACjA3XIjstyejSOEiq?=
 =?us-ascii?Q?k4EDwmwrXlOwrn9WKw325MoDgejfMlHsp+53f7KrQQJqwdVKvXZbNpitd1hs?=
 =?us-ascii?Q?iV5fC4KXl8Xoyyk6myDHU8mhGQBgafDpTGgF+NDsf0bS5BJbIpbqawUS3mbw?=
 =?us-ascii?Q?dlH/cd7/9NZjzHKTRLO1xgzvgr4HIjx+9txV2mmDnPftHWX/AJbCBlTjemyG?=
 =?us-ascii?Q?wGQtUv59dOWQSIQxEX8SXqesRTVFPdEElouzVp/mpSuJZ5A+fzYKkYiQCqBE?=
 =?us-ascii?Q?v7u23dJwGHSIFU1Z4IjTJhLp1bOFwUvkKyQ2/oU2l8DhJRTasoW3D2UtXop+?=
 =?us-ascii?Q?IE0j7abpeWcZ7M2/WN+DqwzKEIFTE26gjSmxboXLZGZvlEw7S9osyMxQzEYl?=
 =?us-ascii?Q?s5OHO0jUwKWV5AUGK1VR94pmUBsm0nkRRHB0Wc+hxeZp6TKILOAM4xK2FOn5?=
 =?us-ascii?Q?uxC4xYu8Dvsd4pNzDv9z+SmeeDBv+4tBzl5nRCxcRHH2Z5qMWXqpSASSZ9b9?=
 =?us-ascii?Q?3kVIp+4Ph9/P/62iqgpuakAfSjBb2yjhSSe/XJKpY71s4/0DnBM+Nj7v0D5Q?=
 =?us-ascii?Q?SM8HpyL7ZBCN7SEoGweDy89kS2srMbIw1z41KhE5grDoLsLBcc0vlw4ujCZw?=
 =?us-ascii?Q?ccgMKYAH8ndjWpz++QoejXRQgWSZFRRXKfZmotrqf7Zdx7OMyrkJfiRBzlXa?=
 =?us-ascii?Q?MUCP9tiNu4gwdNZsychI3n3TwuAitG4GiIOLScGqdNmSJhmHUpXgLqo6xaZA?=
 =?us-ascii?Q?fh15HoUoowvxvb5gQwe4hnE8rzl6zMxP3XgqmR2mSsWzT/YRVkLKzTIIAVHJ?=
 =?us-ascii?Q?7vodKwcOjRZ74eijaAY0CpgWyjpJ6Obq8cZNSi5yE90Dh6iYIyZpzX111N3N?=
 =?us-ascii?Q?Y0d+5aTHEnEdCNa1sMpZVhQMktnvtAAFg/1BUTCf+LnRdK2T3ZI43qIhxuwT?=
 =?us-ascii?Q?jIutrVSvvpLdDqCXehnN66+P/DKCuuzlrSqxbJ5N7GOYO8WbVIe7nMr6vS50?=
 =?us-ascii?Q?p5apTPcL70JWAKr2qsW3DzSTtp6LDMLKGmB1nnP7v3+BA70YU5WlcWDHbOSf?=
 =?us-ascii?Q?x5tbsZX40X4Bw6kAVVIm80lfhFQPKkXXjFbvXVAk2LFKeZC17fjl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fbcd1fb-2acd-4f24-0821-08df4f297026
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:32:31.1275
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CcSzAE1v865H2U74IUpvr35GLM+9qtIb8+7JEV/NqS39f7w/j+YjQrhvGcSZh2hRF05MzGIN5bc9VxZqajhm3vOIs+QTQehS/hQZpZN8yxVBx37cUSF34QHg2AIhu74K
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB671332

On Mon, Nov 30, 2026 at 11:52:02AM -0800, Daniel Byrne wrote:
> The unbind of a work queue unlinks its channel from the dma_device's
> channel list after the core has unregistered the channel, and without
> dma_list_mutex. A channel request walks that list under the mutex and
> may hand out any listed channel without a client, so it can still take a
> channel whose sysfs device is gone and whose idxd_chan the unbind is
> about to free, and the unlocked list_del() races the locked link of
> another queue's channel. The quiesce that precedes the unregistration
> kills the queue's submissions, not the channel's presence on the list.
>
> Add dma_async_device_channel_remove(), the counterpart of
> dma_async_device_channel_add(). It unlinks the channel under the mutex
> first and unregisters it afterwards, which the core can do and the
> driver cannot, since the mutex is private to it. Use it in the unbind.
> After the locked unlink no walker under the mutex finds the channel.
>
> A client that took the channel between the quiesce and the unlink still
> holds idxd_chan across the kfree(). This is a broader lifetime problem
> of a channel unbound under its clients, and is left for the change that
> reworks the unbind for channels that clients still hold.
>
> Fixes: 397862855619 ("dmaengine: idxd: fix dma device lifetime")
> Cc: stable@vger.kernel.org # 5.13+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---
> New in v2.
>
>  drivers/dma/dmaengine.c | 26 ++++++++++++++++++++++++++
>  drivers/dma/dmaengine.h |  2 ++

combine dma_async_device_channel_remove() and _add() to one prepare patch.

Frank

>  drivers/dma/idxd/dma.c  |  3 +--
>  3 files changed, 29 insertions(+), 2 deletions(-)

