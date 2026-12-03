Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320199;
	b=XGQL/itOw2cKM65EjUOAvywxTRbfGfAJ6fRqAYTmJennH7DfVLD/y93sLKHIgOf//JtW
	 A0pW3NBJ3CTsXYk2V2Lrtcd5WwOua1CR/1PLgzuiqunpe8hW93qjvOOlasB3d2NfHMenK
	 u0p+gdbPzdYsEb5l4evk171gE6e0Zewi0BsPQhtyKurjXHfftWxv2FAM50EBWMreB5L12
	 7p+DGwwksDwhbwm0THNpsjWH9Hico0wT98Ch6S/GjdGy4vX4yGMzFqM4F7SyEMe7qSgGa
	 rH3X1Qy3Gyf1GjCxXolA2oEH+pqpqZeor8mSsnMwGYX1MsMEG47kprJ4uYpiszqlVtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320199;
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
	bh=s4UCKLnbFZfLcL4vmfjIc27Yd+odc5IKCEbR3MWcaZ8=;
	b=Cs5+GtnZl5u80lD8dMDBeeEvwkNuAXdPQD7jf9VtUs1d9Og0q8SEvDueGcc2y1kXzGcp
	 stAxdYovhcFi+ZF+VPiVtBxoofabILF5SSoeio48/DemNyO0eiMg/Mu9wpcZhwa+5tCaj
	 mUShwlgNikdf9M1P0dp4i8VO4fqpCcrRONY1+iutN7zudPPRlONsas5WlKpT49H/KyL6L
	 xYHqavcCo2HC6R1SeepuAs1KmzPJF7mNseR8p7b2To5gGK8fde61WYoQzUtj+vmrMbX2D
	 UmBaUy76qBGs4eJ1kpcuDswCKfeiZEa6NbG3CYi9JhgatIcEVMihDh4mJTu1yzFgZ/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MvcN6snF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.50
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012050.outbound.protection.outlook.com [52.101.66.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79A9606A32C;
	Thu,  3 Dec 2026 17:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79A9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MvcN6snF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gJbg6AyOJgD+hPKJdouKXSLKjwQarAnZcSzSsPuxFJkqSg7uT+s3QWDFKYyV0xdDxRVylqmFdtHEO3vQJB61ZQ0kPFyQk0dVE/rgrlVJxWhAOsq2TtbguwhURp7Uz9rfhWdW8E/t+/4q6RHTC0+IA2PXBwJDSA2SxNU7BJ1G56/Ml/ekpkVdr8GEuRnKhRkO6Ck2pR/26zBp70XK9fyXM4OpKfq7HTRU2hBhrWwyRA1oGa91J+eKq8PUkvzVcEl2p0Ikx/r01CcOpwFcb3yIMvIT4zkf6uOMzjPAqmyrqSROxyK0IMCF68iGbXbzAadCsmk06JeoaTgP7R+i16gJBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s4UCKLnbFZfLcL4vmfjIc27Yd+odc5IKCEbR3MWcaZ8=;
 b=qNRBHNl0JGBb/pCTQZyddjrVv7VPmukj0cuvyHuCNkwSDKlhV/YaDgjyh/AViFfg/LeD6xW3iETAa5dQ5WH+XstSFmWGgARPWGo30GSVAtTMyfZEd3tlfw9TOdoMqDvBT6QCiqdfggypvGC9rPeAIVCo2MXxWfknyATtJB2tMmQBlxL2oKXS8c7DKYxVa8vD7k4EO7TTjjJoKAoyBzlsLWv9fxYwT4pu7TqhGLNFth4f/yJ+lgTMXCzBqbDHjr0ENv8kvKI19IUbf51g2QDfDAjNlOLvJyY399KE/vmDU0EZZvU1mxTuVNhiFotNiWVHjtXGd9QTEZfVXTY2VUrofA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s4UCKLnbFZfLcL4vmfjIc27Yd+odc5IKCEbR3MWcaZ8=;
 b=MvcN6snFejaGBJx7wRa+p4gWmaedUfZ71+idm/2YujoKe9OPB5zDRrTGTQdtJnpZdmCuPaaqCATR4NqlwfjpJMc5ckMAKuvFI9JbSBM06zjUBIIoGQyt7PpUsqcVJ6OPnthqhmvMc5fnX+VVjwEvljaSkcyGQ7/ceE2PnFZQF67iz4M4wjTOcFSHQTocn3WEb1qcjpZ2Dt7rL7k61HXqVl4l8IYDrXuP8u+3rZJYp8hfnYyiEj0EEEs0Xe1rSLCUiSFCO2KXvFeLff8d9vZp2gn9nGGU0sKRKhgaHdVOalCjhjC4yT9gMu+Rk8XlsGzXKuDIJNHJ+P8taRo3N0YQbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8626.eurprd04.prod.outlook.com (2603:10a6:20b:429::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:49:56 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:49:56 +0000
Date: Thu, 3 Dec 2026 11:49:48 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 07/10] dmaengine: idxd: don't sleep for a descriptor
 in the prep callbacks
Message-ID: <axGrvOtnNUNBW8Yt@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-8-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-8-daniel1.byrne@intel.com>
X-ClientProxiedBy: CPCP307CA0012.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::13)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8626:EE_
X-MS-Office365-Filtering-Correlation-Id: f69ec534-38a6-4064-df0f-08df5165d774
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|19092799006|10067099003|56012099006|5023799004|11063799006|261021123027099003|261022115727099003|261022105027099003|261021133027099003|261021121427099003|261022113327099003|261102123227099003|261021130227099003|261028144727099003|261026130827099003|261026140227099003|261026135527099003|261021135927099003|261026121527099003|261022075727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	AZ3PCShUso9nb9Gp2uD/wxPh/ektUPj2JqXX+M65Tb0jdSzHwHrD5LP411uclS6hBq9poxEoBiYxNuQQTlyaRW+AlYo1M6/suUL1D/2h7wl8W95nstDiHbO7BkZx6RMJlJxc6UpkayLaUhHnJx++QeiahESJ1qMBoXEzPOX73eUf3A91STgYQ8BAJx63eXoLXI/XfFvfR49XPju0MPbVigpglwlCVwvhjArhOm5VJ5H9s6pC2tdFhHoNmcd7vscrR3dNSLdcW4XTATYPA90CLtNY/LYPvRkDy78NKoCl9YU9i7rHKuAtkI4oEgHBDJNuY+n5jdOtyrCxltfdX7hM768axRTyzloARDRsE0nbjRDMn0aOVV9Y+BFdjU1rbRbw7C0HOkP2QKWjdijq6yKd6KBaOOOodDggPRTbsbnqelDEHp2KyEcrz3hSFu39Vpwejl334/Eicikm/B9x3yCI5ujGWppLAyjw1FoOJPyojDOLs5xNFX4XMgiwpho++Qnbv9xoS4q+ELXt7DFYh59Zs7jrsQl/XVBLk6aWDdhBKwckxfpQ8NflKXxBaM2HkSgMHu/jwgSLILHp8saSptp7j0LUJwYVN5291JMvBNztr4/g8f/v/10qQC2UwlvGFutBLW9qGsGO8x/oUklO0cF9UuYRHfdHFJkRn53Q9RJZGQ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(19092799006)(10067099003)(56012099006)(5023799004)(11063799006)(261021123027099003)(261022115727099003)(261022105027099003)(261021133027099003)(261021121427099003)(261022113327099003)(261102123227099003)(261021130227099003)(261028144727099003)(261026130827099003)(261026140227099003)(261026135527099003)(261021135927099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FdRHpdfEL/C0hFsmq+tGITnkii1nljFaqgr4h3caq5GjG5thBpYwzha7dUIM?=
 =?us-ascii?Q?TISWDqYCBYZ6SjcyV5eJN2Z6uX476w01J943xMCzDE58F5sNf+nuazNR125z?=
 =?us-ascii?Q?r+UMav4p7BE6f+BIiG3TNVUA1+yyoQpym3HR5cFgSzwSx6W/2hte+k9R23ZN?=
 =?us-ascii?Q?mh9nunBhCp3Gr/TPI2z3CzNPa9zYAD3CLBzFNg+GAVYvv3F8TQbcyrW2yNPK?=
 =?us-ascii?Q?1P1pfTR2B9kFpmwQy2NzZ1/TiLQZ7gr1lEbPhHp1NQgzoiLH6sGF9Njis+Vd?=
 =?us-ascii?Q?pG04Wm1XUkrf2CRWYCZFXW2JjJN222GGf+aHRDhkE9qsmq+rkfZMgeYyWZcI?=
 =?us-ascii?Q?cD+uqoFK8hTyEIPdnwObDgEkbmvqoClU/SzoBqDN9YiJVVqR5nPYGezBz1KN?=
 =?us-ascii?Q?VhuUpGBfhug1a2+pyfXFUM/4ivx8lcT0BpMD6hVvgWLyU86Mv+Z63wCoM47Q?=
 =?us-ascii?Q?b8oQAKoFF+AsNsZRnEnhl9v1u35CrkTv1mZEmGTlMCQDkNtQkfqvub6542RW?=
 =?us-ascii?Q?AvIVw9mKdgFJga/szCkuPC2ZijXDnIssrVgF/89J95uFvvuxwAxL5CMkgkfm?=
 =?us-ascii?Q?tHRZ08IswQnkjlhi6HiKiQHd/bAbUguZpA+jHW35l/rgQdI/Bp7okSbfp8X8?=
 =?us-ascii?Q?YI1OFtTxIt1cEIH8wsg6OyPPiKQyDWngKMegvKft0THV1X9PqTjiN6/Doxmg?=
 =?us-ascii?Q?Tkuj8beUJX2Nb88TS+/jmY8v7Hu7gU3a3Op3QBKRJXkKoEk/NrzkTtwlOs/p?=
 =?us-ascii?Q?GZL3+LfRuGQ051k91bjyRz4khYdH5eqRh6VYgVIxbLMzd8sqEYgtpsafij5g?=
 =?us-ascii?Q?IiUNDu9K8yOVdLLKdSJrnHC3qNINuEOZp82Mhuro7KdCMPRkqQTDxvNvBtLS?=
 =?us-ascii?Q?pDLV+LtRI+SWy+XXgpBIwEwhiSYRdblaHWa8fc7DtrSmI9ztoirwMxMVCYXe?=
 =?us-ascii?Q?6HefJ2CdhVVEww5ebe6TQMX/lBnOuCWXrxMHjqCNejnW57FDuolEDxyyC2sP?=
 =?us-ascii?Q?3XcTGLyYiHnKYXxCWLyu+rGY23zxC0sliiCl6d3WChRpn9OjNXHc6UiI2mwS?=
 =?us-ascii?Q?97QtdO6Nv4zoDKOYmC09HL+mlDAk9yoxNecyX3wh1avl1Um/TjY2qbcMJDhF?=
 =?us-ascii?Q?xUXTxq6bDh3joQNPafTRABWLv8Ly6j2jmidYeNrolkDpAK+AVjT23xujijRw?=
 =?us-ascii?Q?YoudAez7X76iccJKunupL1joOkXHolykTAPjhTukpa+u1r0Gz+GOd975xE6w?=
 =?us-ascii?Q?rAP7YmpN56LjfyffLrCUUaVcZnLBrXVA/dj37sd2/dLhSNoyCQjv312ahw65?=
 =?us-ascii?Q?KSCdUQ3QtwN17RzmQBs2LXMQBVKsMZukzRgFS81+E8n1NAx+O2xC6Xd80yb/?=
 =?us-ascii?Q?7n2T6WJxt6JjlpyUPYfM/fhJynVkNid0FOkhyS15eP5b+UZqL8CqCe5ge5bz?=
 =?us-ascii?Q?zIJUB5Jg8ppNpfBDx6p0MuSY4ZV5RjrZP2RZ9Z6VznDLT5c7EIj3fcxNa4qg?=
 =?us-ascii?Q?vdjaerv2PaN1g4arYr5HZzaYUfqYEe4WCcqzSUWCth6o1E6Cbuz6DPjCVKD8?=
 =?us-ascii?Q?4Bm3iIeIxUSyKL7YpWNpIzBRTQm9d66Kq2xY1iu3Kbjnm3nsFD8SGUfSRxy+?=
 =?us-ascii?Q?mXE2Q89+1OaXHz3Z6w3nzBUrxsAvwQwzPnvAHrfJhhl0ejEpDDw2BRBdgH7G?=
 =?us-ascii?Q?NRCwbGuon0HG7cLwES0njbNcJFphC3gZoTpZgVE9reMDQypwBqiFme7plQzC?=
 =?us-ascii?Q?LXKMeg24OgHJcXQyYO7bshVSNzEas1RxQgCPirFq4NoK98MHo8Mb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f69ec534-38a6-4064-df0f-08df5165d774
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:49:56.0405
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4i5TgcTUblukjjAc8aFVvKXo7rkwtdAqwjUn+u0aG2hStV21xK5chk1BF0VLRuxxpPzweUVxxgxX2BpaEdJkBg/Slau4fAgfEWqTlqQbQjnLKHVX4jkQVXaW6J746YfT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8626

On Mon, Nov 30, 2026 at 11:47:18AM -0800, Daniel Byrne wrote:
> The dmaengine prep callbacks may be called from atomic context, and
> ntb_transport calls idxd's memcpy prep from its receive tasklet and from
> ndo_start_xmit. Both idxd prep callbacks allocate their descriptor with
> IDXD_OP_BLOCK, which sleeps on the sbitmap wait queue while every slot
> of the work queue is in flight, so a queue pair that outruns the work
> queue schedules in atomic context.
>
> Allocate with IDXD_OP_NONBLOCK and return NULL on an exhausted pool, as
> ioat, plx_dma and mv_xor do when their rings are full. ntb_transport
> falls back to a CPU copy. A polled client needs this as well. Only its
> own query frees a polled descriptor's slot, so a prep that slept for a
> slot while that client held the whole pool would wait on itself.
>
> Clients that can sleep and do not fall back see the change. dmatest
> reports a prep error, sleeps 100 ms and counts a failure when
> threads_per_chan exceeds the queue's descriptor count, which is the size
> of a dedicated queue and the threshold of a shared one. It can also do
> so with exactly as many threads as descriptors, when a thread that its
> callback woke prepares again before the interrupt thread has freed that
> callback's slot. ntb_perf sleeps 10 ms each time it overruns the pool,
> which caps its reported bandwidth at about the pool size times the chunk
> size per 10 ms. iaa_crypto allocates outside the prep callbacks and
> keeps the blocking allocation.
>
> Fixes: 8f47d1a5e545 ("dmaengine: idxd: connect idxd to dmaengine subsystem")
> Fixes: 2112b8f4fb5c ("dmaengine: idxd: add missing callback function to support DMA_INTERRUPT")
> Cc: stable@vger.kernel.org # 5.6+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v2 (was carried by v1 of the polled-status series).
>
>  drivers/dma/idxd/dma.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
> index c116416e10e5..2f68fdad3f16 100644
> --- a/drivers/dma/idxd/dma.c
> +++ b/drivers/dma/idxd/dma.c
> @@ -93,7 +93,8 @@ idxd_dma_prep_interrupt(struct dma_chan *c, unsigned long flags)
>  		return NULL;
>
>  	op_flag_setup(flags, &desc_flags);
> -	desc = idxd_alloc_desc(wq, IDXD_OP_BLOCK);
> +	/* Prep may run in atomic context: fail rather than wait for a slot. */
> +	desc = idxd_alloc_desc(wq, IDXD_OP_NONBLOCK);
>  	if (IS_ERR(desc))
>  		return NULL;
>
> @@ -120,7 +121,8 @@ idxd_dma_submit_memcpy(struct dma_chan *c, dma_addr_t dma_dest,
>  		return NULL;
>
>  	op_flag_setup(flags, &desc_flags);
> -	desc = idxd_alloc_desc(wq, IDXD_OP_BLOCK);
> +	/* Prep may run in atomic context: fail rather than wait for a slot. */
> +	desc = idxd_alloc_desc(wq, IDXD_OP_NONBLOCK);
>  	if (IS_ERR(desc))
>  		return NULL;
>
> --
> 2.43.0
>
