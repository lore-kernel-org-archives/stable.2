Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999790;
	b=4tRec9o9AgHjfIPlGrymbkJ2ipsWOq0b3nv65Icta1As5YLN5uwx38ZIQF433D3iAjAu
	 75pTvdn4/7mpNPjO9YEoUP6W0/AHujpH+GFvBKBFpi0veROJ76aDJ4dCAv19+QI1qz1tk
	 RXNWWOJNr1DekNbtu4eg7sSjq2EhErX7vgn1lWkH0vayxCpMVxMFpeM+ClfmryHcALi8v
	 kwm2vCa3IOpGcxVybSYTGk7wl/1un6VfVD7xb6GgtgGXTLD53XpvWcPvRiK1xSwlGUlkS
	 2wTH3lMeNs9u/Rd0CyRgan6vSa7NAevK47ptZFd+7BRefxk41SUBJEK5tKFYr3qIYDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999790;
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
	bh=fzA+QhGj4L6Ik/UYdCHXsmMIocDzXXTQ0/63qHGKFfc=;
	b=0BxSYpc9mRRyyabAZmFbAKvRoen79BUes+PkLp1EFkbOvjfGn5yf8z3o2S7KupaMHN5q
	 EA6XeuBoIExY4u1KPW7//PsypXAHJIOBunX5G4srI+vU2Sz/KuDr7C5WqeG6udMyEkBTj
	 +t7UUrumvDpe5t56NYN4LoNc+9S/ydWWRQvpl1gh8BdF5KpyOoLnFD6RE6GqY8A3OWtLY
	 gxgQBe0d7iFVIlmVxw1351n1IDTZ04F7nhoj0e7KVi+mKMiOxEE2cwcIAMzx+Dzz0k/1D
	 QONh4Jq4w6Qvy1I7toyqoJ7RPn6vRf5FPd1JHkPtHz+QnHGktnVMHc75O+P910z/XiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rU2Pno8v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.24
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012024.outbound.protection.outlook.com [52.101.66.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C864606A32D;
	Fri, 11 Dec 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C864606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rU2Pno8v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u2b0xomU5u1wsg3Nn5F/GdHygFpRr7/Cvh6LFCuXqS35meYIkwLDNFZoPDHr3jUakWokwgc/PGi9JK2tgDfwPtVGcbfTsv3XTXssBfG94HIJ9zcSMg6by3xtktjSAf382uPbe1rXrT3ijhQizFLWG89/wvmvg38vYxyg1mKOn/GV328tuIZU++vjfzagOyCrLtRBUImGI0J3TEr9DHEUJRx77YzTU5d6HnJw+a6CU74IkD7DrkG+w+d3mlqMwVwvsrzeviZdYmyDxx2P2L9ZoTWVyCHbleqHTQYp9xK1yu1Dtdwqnj0vDJc691b6QIIgI0ZLYvNDrQys4oU89V0fPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fzA+QhGj4L6Ik/UYdCHXsmMIocDzXXTQ0/63qHGKFfc=;
 b=oBN641l4EXqXAXylDehcIbXsTCj0vCrfETWlEtQqmA5FoYmIPge5oyuJnCs1MZ+/MrYTAWhjxpHxoHJJYc6NpvlwPff5qGrDZqyC7AZd3xkExEx1kOiEhmng9I6SOaBfrJQABKtbShpAPdKkouy9+y26Qj7jzIYC5Zw9J0zsSNxkhIw8uGU+z0yBw9/57uFTl+GfwqB/oQKoM/DDUH1mJ+noZ0fMYRCGXZC3cbmoGdw1C39TbSddb0KjzvjU10DpFCaTdSsAfFJMMMnhSPF0PfXvu7y1GQItev4dJrbpHiTCj8bD50r57m2crZhXnIAV5Jx4FpnKwDD4H34qHdL2MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fzA+QhGj4L6Ik/UYdCHXsmMIocDzXXTQ0/63qHGKFfc=;
 b=rU2Pno8v2FcOLXkJqQXBFSOYhcERYnWqulDvAbTws6XtHuOkYivg5X6ol0eTUhht9jRPOGCPlO5IafDbHFRBKgNLwS3cER3ihspLKoZuE4vJkr1AOVVvR1OL9LFBg7jGN/3s2ug7XEylIuzN2U0lI3zrD9jKbHC+Xas6bEeNr5FUXzOKB0OCZx52JD51eSIm0ybIIMcP0fsZ2rVw8l+nSzT6cbNhPIWYe5G29lmvYpcV5c5mCCU68bXjxipnVO4dRcQijG/4zLcp11CEgDWURQy2jks49XuifCXOTUWXZp2VW7faKoDl2/HAOvcTcqPotoCuu/lHfzmuoWzclihhnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9652.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:36:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:36:24 +0000
Date: Fri, 11 Dec 2026 08:36:16 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, dmaengine@vger.kernel.org,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: idxd: initialize perfmon before setting up
 interrupts
Message-ID: <axwKYEs4fcLWf-R7@SMW015318>
References: <20261211132534.1369608-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211132534.1369608-1-yuanfuxie@stu.pku.edu.cn>
X-ClientProxiedBy: CPH0EPF000005F1.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::62a) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9652:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4bdc68a7-417b-40ce-8742-e3f28cf3351c
request-id: 602dafc6-f1e1-4545-c7f7-08df57942178
X-MS-Office365-Filtering-Correlation-Id: 602dafc6-f1e1-4545-c7f7-08df57942178
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|18002099003|22082099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261022075727099003|261022105027099003|10067099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	2BOY/0xmd46U389I/WxD629sMsHsun4CypK8VM1RUBBJUUF9ijWxVgj5H93hKf0wr5RvWHPPUhLQnFCk+L4UzQ4V3cwoO06BUEEVagYkAWgFpvqRasOoKPWAI8EXV9hrSZVfw/6N+t5cij8AO0bCWGFL48Z8QQiDX93h4+MWk3qFIyJdhNaIaD0SNQ3f3dWl9vCEVv3S5ZFaCJOMs8axSqYswF4L2x3m6eRjUCFGDNp3QvV8uEgQzgYPbA1vnDF1wSjQPRB8eGebNFHkPGUy2CXQai6VhrgwoE3EyVdMvPxww+zHQjBCaGzqRCc6scGeQvRwTe9zMy6ao8OT9dUfzYOMpOKj0THftCEEd46gq19XjeWHWIrfS2CweKS+/+/3J2mge0+tNAKjEYK3K1HaYAr9CWZJbYA8j/HXUcW7hGfbWp3LQ2+rqicpfaCd6YsM2s1zD/EJW7XiJjdgmOrKzxmYMCP5Nu3H4pHMAT4rSrjE2H6n6JFe9fEsz6R+QWd5b7PQOVKqW4D6QYf63iU61hOn4g2zbB1ww39cxoQ81XONx3UxpkjBK6SYxLPSzV1GS058D7EoDxaKxEweFyIXulEN7RZG3cgcaoJMWImEYo5oWLsuuj3NVVZuLbLpir5k7uHARrWtz7LFjObd4GlQLdY09jLsWdWyhyRSLrUCMi8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(18002099003)(22082099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261022105027099003)(10067099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ipelC8qutqpeHSOs1Uxa1vR600yURpAUfTjeJYIWpRt1dk9nnADK1h1mUboe?=
 =?us-ascii?Q?Wgdxz6VVOtV1daSUW6xiWyi8Gw1JmNzVQruqIrUOXDD7rZA6TPx2oiA/5Wg5?=
 =?us-ascii?Q?Lh87kTlNqK4Ca9qNpmpi4FCHvJGvWeO4URS1NMsgkn4iBuLn3GQpVR0wKFGU?=
 =?us-ascii?Q?Ij82/vRPXVSQkip+I6Di120DOkyaHQyNKwsWTjb7p8AYJ0NAXEi3qwZyXRbv?=
 =?us-ascii?Q?Oz0j8WEK2BJQa4AqHkDf1BIbFuP6wr0k03ZqXJxbA6TUAKOmwkplQw/R4KoC?=
 =?us-ascii?Q?+MlN3bg2dZc8rtdiXOU7C7HGP+4GI8QoVtrAHrpyz5akBeIdXtJ6Q0qHadwp?=
 =?us-ascii?Q?RTuQd1XrgNnsfA9Xt3ny2sB95TepS214i5t4GmuNEnDrz9a05nyzwR1t3usL?=
 =?us-ascii?Q?dd50tmfTQLb90/LtCjy6umiZIbiq206eTVeu037NgoyGpbWqXVRIY5K+e8pq?=
 =?us-ascii?Q?r4B5uglcOPqOJjuc+qyqhLTBkCMCo+atcbstF9VaRNmczYLN6+naqKCSge+e?=
 =?us-ascii?Q?rGBKAakDoxu4br36Tr6FzAwA6JSDS1rCBH4xRPCgyxFZ1YIsDWbYg+HUrkKE?=
 =?us-ascii?Q?Qv4xwvA69wzFE+d/SUmYI4762a37NMS02gfdKTjibU7NpJZN7XpKWMpOjv3v?=
 =?us-ascii?Q?H8eghzA4qNgpBcyT3bTHMMhlQv6qVuOCdTa1qHlgYQYimp0ObCBbexojmyJ4?=
 =?us-ascii?Q?0k/8w6R2mj4Pr8/nT1M8/2iAXdj4bfU8nACgNpDET+FA1WuMs/ltkGyUIav7?=
 =?us-ascii?Q?vHZU3Z0eGNTxb858Kir+tEGVDSTCon0X7MIHdI/RCaXXrN2GYsbjOiYVN5yE?=
 =?us-ascii?Q?5XXqkb2nsBHfenX12m0TDHHKrgtkBFqIp1Yix1ndc/bZNHVOV9+/PtzIcwZ3?=
 =?us-ascii?Q?QGBwYt6/T7HpYy2sJi8kchqrr4vL2xy+g3vSFvWFZ/La16aScGwdh6SWBHr7?=
 =?us-ascii?Q?Mb98bDP9zki6D7R6pKH8to6W58MZjsUvuVnOFTRxKWcWjMShzJmUPWda7iHo?=
 =?us-ascii?Q?D0clUqM6/R4nDhMo813TGKLXdkSI47gqtKLAFSsNI+SNIvty1gvf3nbe/92p?=
 =?us-ascii?Q?3gWXecuVxjoj158BLscshL0IO/xowSlIBNSLedINI4HL99kO6BvojeRBn6sx?=
 =?us-ascii?Q?Uq6geaWe6Mg3It1muXEM0NIP0otp5xX1vKRWVsseHo/9MJtVv3SzCH4HITRQ?=
 =?us-ascii?Q?jaqNDh9bbctzB1jPQOFUmdVoKdKflRP6gvLeYfpf4aVXY5KNeJdWZNI5c9Aq?=
 =?us-ascii?Q?U4yL9Bte/KBKIeQMrSdKV6NWtv+R7s9XUkICMOVmTgYSUyBaccYz2bCqGnZ3?=
 =?us-ascii?Q?x46AH2DJGAq4XmTfM45B4L+XYbcUsx+39GYpsngVX/GOpp4cY8iM9jkDfQyt?=
 =?us-ascii?Q?adHXvQOJZ1J2X+2zphfXeqBQ+0mxn65W1x8vCYZorkeZ3/0BEQPGq6yh6ZSp?=
 =?us-ascii?Q?ntezMepvsH96VpFzo/ujTV68ZupKUViEfSu00wwUEUIW8KRtCKeqwB0629Sr?=
 =?us-ascii?Q?cd4RuHbkpB2+KoVP8ILt+x7UTyZsEcjHy0ePJKrobROcQONccchBUmkW8QB7?=
 =?us-ascii?Q?GLVMyFh4U+8dCY0BT62Bk+OgG7Mie+Kco8oZA2HQxTbeYvgAZ/IqUY6uEVB5?=
 =?us-ascii?Q?WjFyJ01X0AsPsFjjkLwB3D0QOXs4J2tCTzIxX6qyCDDIlpRUuOo7cn3oWPY9?=
 =?us-ascii?Q?NoF7osrXmkLUneQ7ejkwKxWk7A7I1l7TxcNxlQIFV33CJud7jKJJaVuNWttv?=
 =?us-ascii?Q?+4FFm2tUiW69v+pUOOHtrrVbH+4mZwiIxGve5FNw3qHi1HvQKjgE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 602dafc6-f1e1-4545-c7f7-08df57942178
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:36:24.0507
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5uinxCC7OFT2g4dYTGdS+GgJfYuDG6iFhqTIRa/i9uLj5+gYcfFRX583kPbIQ3Vhcqq/Zi+LOvxs2a36995eQJRKiQJVZRB5M3LHIZuimKybnBvCji8yJoF3DWeVUvhT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9652

On Fri, Dec 11, 2026 at 09:25:33PM +0800, Yuanfu Xie wrote:
> [You don't often get email from yuanfuxie@stu.pku.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> idxd_probe() calls idxd_setup_interrupts() before perfmon_pmu_init().
> The former registers the MSI-X handler with request_threaded_irq(),
> which enables the interrupt immediately. idxd_misc_thread() calls
> perfmon_counter_overflow() when a performance-monitor overflow
> interrupt is reported, and that function dereferences idxd->idxd_pmu,
> which is only assigned by perfmon_pmu_init(). A pending perfmon
> overflow that survives a device reset, or any overflow reported
> during probe, crashes the kernel with a NULL pointer dereference in
> perfmon_counter_overflow().
>
> Initialize the perfmon PMU before the interrupts are set up, and tear
> it down on the error path after that point.
>
> The crash seen when the interrupt arrives during the window:
>
>  BUG: KASAN: null-ptr-deref in perfmon_counter_overflow+0xb1/0x240 [idxd]
>  Read of size 4 at addr 0000000000000410 by task irq/24-idxd-mis/329
>  Call Trace:
>   <TASK>
>   perfmon_counter_overflow+0xb1/0x240 [idxd]
>   idxd_misc_thread+0x525/0xac0 [idxd]
>   irq_thread_fn+0x45/0xb0
>   irq_thread+0x275/0x470
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   </TASK>
>
> Fixes: 0bde4444ec44 ("dmaengine: idxd: Enable IDXD performance monitor support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/init.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
> driver bound to a QEMU virtio-serial-pci device through a dynamically
> added PCI ID and a stubbed register BAR. Injecting a perfmon overflow
> interrupt right after request_threaded_irq() dereferences the NULL
> idxd->idxd_pmu in perfmon_counter_overflow() (3/3 runs); with this
> change applied the same injection produces no warning. Both the
> unmodified and the patched module build with W=1 without new warnings;
> checkpatch --strict is clean.
>
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 4b827a329756..ed7727de97f3 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -730,20 +730,21 @@ static int idxd_probe(struct idxd_device *idxd)
>                         goto err_config;
>         }
>
> +       rc = perfmon_pmu_init(idxd);
> +       if (rc < 0)
> +               dev_warn(dev, "Failed to initialize perfmon. No PMU support: %d\n", rc);
> +
>         rc = idxd_setup_interrupts(idxd);
>         if (rc)
>                 goto err_config;
>
>         idxd->major = idxd_cdev_get_major(idxd);
>
> -       rc = perfmon_pmu_init(idxd);
> -       if (rc < 0)
> -               dev_warn(dev, "Failed to initialize perfmon. No PMU support: %d\n", rc);
> -
>         dev_dbg(dev, "IDXD device %d probed successfully\n", idxd->id);
>         return 0;
>
>   err_config:
> +       perfmon_pmu_remove(idxd);
>         idxd_cleanup_internals(idxd);
>   err:
>         if (device_pasid_enabled(idxd))
