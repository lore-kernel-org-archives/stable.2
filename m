Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320062;
	b=e1XaNv9H27uX/B0cQ+/UX0COaAnEu3t+hKGh+Xa0tmN/Q1bWbHr5282n0dxsSOdH8Pj9
	 rk2/c6clrT9m23p3Qon5yI2nzB43TvZMdQ1onOZNykTj27VCqVGMDf5xpNA291NEgthLn
	 65sDAHwLKDyPAlW7ypayz9XHtewQZeGMsqOHnyMHJYtKqxGyn/OaRlKy1fJmwrRoT4Jzw
	 u/aHzciATnxt4XqrUG9Lr9lfBDDR5OuGk/jy8pykbnkhSe99XSK4i4ng7KBvJaDGARVzH
	 ztgkQ8UxV1Dyx06D1eICa/CGBzrHYSo/jw2cIhkALiME1IiOguoI3HtVuNVJ1uXLWAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320062;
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
	bh=DIdUG73B0+Eguk9k0s8OJZKT2Mi9DK9aVlE6i0IgJws=;
	b=hD0zjMCcdWq8h6NSImbqTOFzGTr0qC3vG9KezuhNBgVjOfiGqnfiOYnqPCh9Nu28N6G3
	 XzMI9PpXgdERyGP0phI3wCtOQ1CUucpZc6qDI6PZ0fgMR96YMk2ZTQlsx8ubNy1StgqMC
	 TsWJ4FtAFdRkKnehQQd+1fTcWA1ABr5Idt1gTZf8V8TA3m9SRpldBmXEoDYnYccn/bv/z
	 5jcZNfeWz3OLaHsi7k2pIUbYwM9oAO/0t1w9zIyuSb7VHeqkO5u7wlh7omGfsdFlUSeNO
	 NgIaxSzJ1sadEWHbnnP1BF5keLgWydwcTle3cADT5K8vOWWnTXn598pYj68b4bYKLxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pid+HJaS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013048.outbound.protection.outlook.com [52.101.72.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901C1606A322;
	Thu,  3 Dec 2026 17:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pid+HJaS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MVrBSYKOUQLPJnH/oBvAlQ096/YT/uZ9QY2dt7SQycs2uzV5KYvPewsuKkRj9fQ0mMZ2Qr/7I7tK1NA4c6jQYnr2QjruWx2RrDSnAF51mpHuD7JbyVZjSPRSRa3Wop5LQnR5OJNGOKM4CTRhtQDk6T+VFF+KZzKaH9sNIhO+pvrATzceOiHLxE90d6rgHCsK0v9sGMsPUthxOWht9mrxo5m8GuWQCMkTLHjVxQa9bXpJQFQEL+actlywEcPzJb39mN+k/1Yt7JcutScfwh8hSE5zf1+TQ+7s0CMoUCuhnvT3GgqqJH9a2L7ASs1147EhNdNHRXCsAYgCDK/QgfndjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DIdUG73B0+Eguk9k0s8OJZKT2Mi9DK9aVlE6i0IgJws=;
 b=p+aXI366tcChlkR528ERt7MfWXczfBFEEf2Bkt93cfTPcRI88Jqicj85Ix8RHKzSwuLwv2mI6YQ61NB9ScIrzxjXDBVl5SFHVlqEhIdntNm7lQbYRWzE08LoESpPJsQR4nX7f5rVbcYgK+zuyzf01nHHJa1Nhtq751UgEI+viFfkgVLr3V/WhmRVerDEMRiBhwz0U8gjOcthVV7FNRKrFtur+p2dfmYkT/8NxgZjjaUjtDgPyevizk3aargq7kxB5xf6BtOu5KpDnt+4V+c+wuoKy3ehiK68gjtwtx6ZimslRDS0fwbzVkatVQsmXcNH/zGOdGAJtQGFPRh26sKAZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DIdUG73B0+Eguk9k0s8OJZKT2Mi9DK9aVlE6i0IgJws=;
 b=pid+HJaS2zjnrdTBwLT+pvFJXEehx8bALs4Dn+YGASTZdNNi9IcxGEH+OMOTxHg2MOkFFhvUEg4IiAncYqEf3IjSsCX0DyY0dGc2EUzQOvyq3DEoklTQZISfqh0JvixCGvSdJQXp5CzYahqkcUqYsJMKq7vcacD5n1/AQqggvfIIhGVchIIC909sL07e5yEx6644srYNd/qllZkIs3jy/RKUJwqJ6RmJWwA/N5qeoy9b7aVxto3LWhPksvKqo+8gttGNKZ7M2bQQO0/XRWcwvpsKdbXAm3pnk+B5hdoIzobD3yUWIbqBpmFml0AtWtsCacJ7jw/S9CHqQuQhoGZwLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10764.eurprd04.prod.outlook.com (2603:10a6:800:271::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:47:38 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:47:38 +0000
Date: Thu, 3 Dec 2026 11:47:28 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 02/10] dmaengine: idxd: detach the user fault
 workqueue under the event log lock
Message-ID: <axGrMOtQhmLe7BXZ@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-3-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-3-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH7P221CA0049.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::32) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10764:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e21cc37-37d7-44f2-ec11-08df51658574
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|7416014|376014|4143699003|18002099003|22082099003|56012099006|261022105027099003|11063799006|10067099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	Uk36h+U1FCoh1JtLw3ZbwsurBINpjfgbiuhuPpwUnM53eqYEmIlWqJ/z//VnBLtkr9cLDlzSujElDJT2OPxanSicUtMS6u9jqSkw3RoRApssl3ygxaxK1I+sRYeSeVssuTsWBHgDFILvvPuBZb++INQ+ni3jfO/wne/CnJ/e3L6Jl9/+I2Vgtp0DyFF687Z0FUKiDFWiIvQH+sujcaPqIxZ7OrldWFEwtg23AhVozuQXpyqKF3/HtglDYk8FEItCJUIbc4sDK0SyGm5rwOpVhYcnj6H6oTw/gUofVJPjz3FZfY8QFSGtG/2fKi+HLSatFbptJ59BlFNSGGLZWtFNUs1oc6D9dn7To+CAxsMcXPQL5s9Qkaz7p2FjXYBipsVr5UQ8OO2ww4ce66ZEHjE4eaJ6uKhKfYiSIps+tsr1VEKihrgegqnPP2XGDgFhGBMJFFQbCSs0mGTgT2U7WTHTftcRpFqlX4axCZe/3IOPxd7YBEv/kAe0GT4VGZv/DqyFu9rVraq/vQJcdlQTegDYPuiky6YF6U5qV3gzrzVoRqaBqJ1qo+CETKgyjFELP8zUa3ZtTvnn5yPACaNoaMSg7rSECDblAyPR085YCFmHg7siYDnwMVIYQrHsTv62A30strOPGsyaDHqkAFLqfzOmKaNnach0T6YBxhPBuSgPJKg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(7416014)(376014)(4143699003)(18002099003)(22082099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CbwVYdi8LkGHfqa6q3UFqbON0p0qTMQ1IkJhhbV7DP+PpBTCNNMU/7yItpkN?=
 =?us-ascii?Q?B3UPRigkXHYdd/3QekVQWHWflQtd8S3nPZLMfbMMK11Wk035kR1SvSqEdYSP?=
 =?us-ascii?Q?kxzF08CWknu92A9GGRPhQeuAekLjCs0e9CbFCMwFsVwQC8t+Cx46D9bV91Hr?=
 =?us-ascii?Q?gzmMS6bRwHOQ0yO7iIAWTjcnizyUtamGaly/h4FXG2e1bRbIZBV02ouguzGB?=
 =?us-ascii?Q?YASZR3xmSOmuQAq0KErUQ/1bUITD4anT7O0S9BacEpXXHVaGlWN6TTIWHnHq?=
 =?us-ascii?Q?mXCIfNN7/rQr+jsMvUc//xrLCgj8T+RiH4aXk4oTjfnf8DbGSy2xAatfepB2?=
 =?us-ascii?Q?7VJ3ceb0C4ykkmm0l/VV1S/i3BYiHle/Zcz0AB9c0YKJeW4mENAR6bGEAJzC?=
 =?us-ascii?Q?OEZkquoJmI3cmQFfjGN0KInVBSTwQ8tujVUcTcXDylh0hDCr0UWr2k+WXZR/?=
 =?us-ascii?Q?nTf/mdK4eK1JroCLszIqMlZUtMAssf2WrX1XxxyuZO/Eq0aMjARNvUa6Dr68?=
 =?us-ascii?Q?oKUMGi78FO0aiQmrrSl197bOrDMJ4Vstk0dX+iRYyoxwL4rtNKnxwT+DBBkk?=
 =?us-ascii?Q?/l+tw/XtWzQBaUUu3ZVaAvzPTzynYMxuNonGC7rLei7D6o5JqfLzKMjXMnFs?=
 =?us-ascii?Q?gdM/neh0sA3lSblpGn5hhkC5h2TAaqaJIq2TGRx/B/FC2KiNZK7sOg4ql77b?=
 =?us-ascii?Q?3nqpKMfarZf4bCnJM3DNvHy45QHZ0ww4INrY+K9FxYmmI6927ytmne42i7gi?=
 =?us-ascii?Q?J1OaqUNX9YJFcJkOG0aCCZ97mtSyfRfZzm/8WBsHMBUUya7VtHCYQL19z8Da?=
 =?us-ascii?Q?neZLs2CNR/1MR0Ut6qMJLdz97BOYk0gtpMXUwYetoh2B4hxlYXXSGlyLM093?=
 =?us-ascii?Q?QwOGtboEwz9PjzDMg1sd8L3uGand9p9RJsQPL225Lh/sf818ul3lo6a0Jbs+?=
 =?us-ascii?Q?T1kxVb9zzvnHMIbk5E3KYCZs4yBELkIndlJQF0ldn2MQJYydkSZ96E11ykrZ?=
 =?us-ascii?Q?pLDOF4wU92x/dMHXIdbl6DpH+QN7j3d2OCJyU7YX8Ufmz/K9WCzybeZziLNi?=
 =?us-ascii?Q?o46Poju/K6QAIvFaRVK8P7qVSFWsqeS7G3HjzUMfyR7VsQn5GM53cHpXJhqm?=
 =?us-ascii?Q?U7afTW9KZisohDKOX02lfai/8Jn6gr7V8xL09Dlkd3r5T94q3TKhqfPrkPP3?=
 =?us-ascii?Q?vM83gyg25RUk6WpohsFvSX0n7I7uwbN1XSpMILoRUgrctNB5DSQa6BjGLzXl?=
 =?us-ascii?Q?+lrAVIgB9jJWGdLd6OeI/+xK8ARDxVIO5hkdTa4IpAzyxbjYkWBBcZ3JgY5S?=
 =?us-ascii?Q?FgUllTKMSw8WBIEGAaYDYpa3dQXl2UxVDSQo6zfruUssduRLwmbuQmD5o9ZU?=
 =?us-ascii?Q?0pwjYnm1g5a/gZdDQrayU5VovJdagj6tzydDTegrwqR0oAoixX+kTyxcARkM?=
 =?us-ascii?Q?ryzKx7YKd96JFVJlc/E0/GboCiruK2FD5NeIMIgFxhxXADAugi4fAEOyZFlx?=
 =?us-ascii?Q?DJ23TOgOqmNieKDX+h0PMSF690iZ9MojboVHCwiQmr6pSisUKC+PInYAmcwd?=
 =?us-ascii?Q?LMGwuAHToSKHFPNGUHmjHbN7g+SIVbXGAoUpEldqSQ7sEX5f9sYeOPojjUV9?=
 =?us-ascii?Q?fSOAWmIjkwLvRmBOC0kmGFnuNrQ4dJxhBfb9ciRQNsjVQlQqvLzOSVKZtqBa?=
 =?us-ascii?Q?OsMrOvGxyM5rsBa4TjMcQh4sl7SKFMXuDh0hbWQJqHHPEuOdbD123/1KHBKa?=
 =?us-ascii?Q?AjXaLp6Ie5slQDMQ1/ma0LAjbfBEoTxPkBxjw4lTUO0vOVoQZhzu?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e21cc37-37d7-44f2-ec11-08df51658574
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:47:38.4529
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1qi8hCzDbC1VMDEKiIeI9OgnmKzJEejritc02Or7Jx5P8GIlICgGeY9jI1KzpZAOKBKNQVAV31Y7ymXRIqs8/IKbxtKZMv4/KU0fNrkcpqkfFsSK3YEgcMXcduls3kl6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10764

On Mon, Nov 30, 2026 at 11:47:13AM -0800, Daniel Byrne wrote:
> The event log walk tests wq->wq and queues fault work on it, and the
> drain of a closing context's PASID tests it and drains it, both under
> evl->lock. The user driver's remove destroyed the workqueue without that
> lock, so a walk could queue on a workqueue being destroyed. The probe's
> error path destroyed it without clearing the pointer, so a later drain
> found a dangling one. That happens when a context's file stays open
> across an unbind, a rebind's probe fails after it created the workqueue,
> and the file then closes.
>
> Detach and destroy the workqueue under evl->lock, in one helper that the
> remove and the probe error path share, and clear the pointer in both. A
> walk or a drain that finds it gone knows that the fault work it would
> have waited for has run.
>
> The probe attaches the workqueue and sets the type under the same lock,
> so that a walk sees them together.
>
> Fixes: c40bd7d9737b ("dmaengine: idxd: process user page faults for completion record")
> Cc: stable@vger.kernel.org # 6.4+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v2: idxd_user_drv_probe() creates the workqueue into a local and stores
> wq->wq and the IDXD_WQT_USER type together under evl->lock, the lock
> they are detached under, so that a walk sees the two together; the
> message gives the sequence that leaves a drain with the dangling pointer
> (a file kept open across an unbind, a rebind whose probe fails after it
> created the workqueue, then the close) and no longer says that a walk
> finds it; Fixes and Cc: stable tags added.
>
>  drivers/dma/idxd/cdev.c | 42 ++++++++++++++++++++++++++++++++++-------
>  drivers/dma/idxd/irq.c  |  5 ++++-
>  2 files changed, 39 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
> index 82b07cf942ef..50cd2e3f342d 100644
> --- a/drivers/dma/idxd/cdev.c
> +++ b/drivers/dma/idxd/cdev.c
> @@ -592,11 +592,33 @@ void idxd_wq_del_cdev(struct idxd_wq *wq)
>  	put_device(cdev_dev(idxd_cdev));
>  }
>
> +/*
> + * The event log walk tests the fault workqueue and queues on it, and the
> + * drain of a closing context's PASID tests it and drains it, both under
> + * the log's lock, which neither the probe nor the remove otherwise takes.
> + * The workqueue is therefore detached and destroyed under that lock. A
> + * walk or a drain that finds it gone knows that its work has run.
> + */
> +static void idxd_user_wq_destroy_fault_wq(struct idxd_wq *wq)
> +{
> +	struct idxd_evl *evl = wq->idxd->evl;
> +
> +	if (evl)
> +		mutex_lock(&evl->lock);
> +	wq->type = IDXD_WQT_NONE;
> +	destroy_workqueue(wq->wq);
> +	wq->wq = NULL;
> +	if (evl)
> +		mutex_unlock(&evl->lock);
> +}
> +
>  static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
>  {
>  	struct device *dev = &idxd_dev->conf_dev;
>  	struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
>  	struct idxd_device *idxd = wq->idxd;
> +	struct idxd_evl *evl = idxd->evl;
> +	struct workqueue_struct *fwq;
>  	int rc;
>
>  	if (idxd->state != IDXD_DEV_ENABLED)
> @@ -629,13 +651,22 @@ static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
>  		goto wq_err;
>  	}
>
> -	wq->wq = create_workqueue(dev_name(wq_confdev(wq)));
> -	if (!wq->wq) {
> +	fwq = create_workqueue(dev_name(wq_confdev(wq)));
> +	if (!fwq) {
>  		rc = -ENOMEM;
>  		goto wq_err;
>  	}
>
> +	/*
> +	 * Attached under the lock it is detached under, so that a walk sees
> +	 * the workqueue and the type together.
> +	 */
> +	if (evl)
> +		mutex_lock(&evl->lock);
> +	wq->wq = fwq;
>  	wq->type = IDXD_WQT_USER;
> +	if (evl)
> +		mutex_unlock(&evl->lock);
>  	rc = idxd_drv_enable_wq(wq);
>  	if (rc < 0)
>  		goto err;
> @@ -653,8 +684,7 @@ static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
>  err_cdev:
>  	idxd_drv_disable_wq(wq);
>  err:
> -	destroy_workqueue(wq->wq);
> -	wq->type = IDXD_WQT_NONE;
> +	idxd_user_wq_destroy_fault_wq(wq);
>  wq_err:
>  	mutex_unlock(&wq->wq_lock);
>  	return rc;
> @@ -667,9 +697,7 @@ static void idxd_user_drv_remove(struct idxd_dev *idxd_dev)
>  	mutex_lock(&wq->wq_lock);
>  	idxd_wq_del_cdev(wq);
>  	idxd_drv_disable_wq(wq);
> -	wq->type = IDXD_WQT_NONE;
> -	destroy_workqueue(wq->wq);
> -	wq->wq = NULL;
> +	idxd_user_wq_destroy_fault_wq(wq);
>  	mutex_unlock(&wq->wq_lock);
>  }
>
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 7ae73bb39548..65f3e389113c 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -339,7 +339,10 @@ static void process_evl_entry(struct idxd_device *idxd,
>  			 * alone. A kernel WQ, or a user WQ whose cdev driver
>  			 * is not bound, has no cdev workqueue and no user
>  			 * contexts, so queueing could only warn and drop the
> -			 * record. Note it and move on.
> +			 * record. Note it and move on. The user driver
> +			 * detaches the workqueue under evl->lock, which this
> +			 * walk holds, so the one tested here is the one
> +			 * queued on.
>  			 */
>  			if (!is_idxd_wq_user(wq) || !wq->wq) {
>  				dev_warn_ratelimited(dev,
> --
> 2.43.0
>
