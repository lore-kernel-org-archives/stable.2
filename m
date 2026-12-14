Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277247;
	b=ImFFd3NT4syMokP0bUUw6FMUFqKPxAYKk5D48O8N1Ayl3j3w6dteTUXn4pufH9QUhKoH
	 xpTupJ76lspB/J8lQKCYhX3yZZx0mixZf+0gWMpwUX5KMb23cFC98JsIONRlHozK2l3Zp
	 tKFeqm9EXOROxeISm807gqkPieC7QlbfPgTkG+b+FsmJSQRIqyBZJ2UPFSxrfuNWMIUNI
	 0C7HTCwljlnsauzfNCRnmYlDGWFWXQ+hgRRjw18M0yCRd+aLw2aCGTyDfXLNAsEWvFMq8
	 G+MOpo+x/hyuM0hZVgh/morWQNqbldhusF61PIyIucHiggeYym7ms0nQ6q1w2RmxikA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277247;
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
	bh=lsyoXyhrLd/f7o4zezyNXSDLM6Bvvt9d9jQoP2bYYAw=;
	b=S2kBeDXX0PP/Wcme+wLi4zmafgqaOQrl08iR7V/HoEw4WN7idooAgpUx4slO+3ms7xjW
	 wibxAnRHDz4Am+UE/zlnocSrButpXCj/IuaJigJxXr/HixRwcPIY0PjwLvjB8HQmp2xJo
	 wAkzPfEhSjk0RtK0tcCSReipN0NJ208edwaUcTiXMla9T6iveR3yIL6gEnPDdpazNhol3
	 BxQjAv9oofTEDtcTBK4ZJpjegWhqDxwmzp5T6Kx8V9LHy+u6FuIm7GVfGuVT+fg5OmyZT
	 Lz5nLwvfH7AMb7ZV7VeVDXiXp/Qk5iajWCIgUymMPBBgywR3kc/+YGrvGXcW/7HDHIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=km9Zo9Zg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.49
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013049.outbound.protection.outlook.com [40.107.159.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43F4606A31D;
	Mon, 14 Dec 2026 19:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=km9Zo9Zg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yJKOibJQVpSFy1axyhzIfC5SRkHiG6J192wqW/9nwK+t9NQV6gMReOoqPETNzBlr88yQQpk8iL5O3Lt6VEiab3zcyDxjxeSUEbM+X3iu3OgLOezwTndsPnr2M41/LwUwr6wfpFKvMqfDgQ0b/nzq8OqxRhsuLHOGKVnACADL5xyof9+WjvJ8emH9+Ubojg8VN9NQvngjIutgAvaW4yz8g+ZlIuByo3GN7oALCLITHHij3TQVpYAOoSDYgPG0KyxWxdznG1davoHAYIPfjP3EIa+5Y+PxcDPbrLiF72A1rPYTHlRq5wAbnNdsMCncCalFLYWbmGtLfeFJmtyElzr0Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lsyoXyhrLd/f7o4zezyNXSDLM6Bvvt9d9jQoP2bYYAw=;
 b=LrvCYmV+yOw2kfQ6RyYmV8BAbUljx+au2/eDeFQMHv5TSZa3g4QUzUUhqjk1iPErsw9Wz3WdjDo5JiZmZc1m6u6VUS0ACxu84bPourYkJz/bB/gAdvXdJOgEmHVyFGtfPAHtKgle8KI5IPjrd3mA7MJn9MTKCjfVQpF9GMzusmlHvITnnvJDSVg+qP1Uv7M5iem/FjeLJep8N12kkji+wMQ+Kxv1tlOSt5ys6ZusPQGRGY/dZBJ1RC99hnQILOwzkL3gUmfcVUJzDE9EG10VXclq+zmmg/jiaZHvaGFlCH0No4nd0dtAXtyH55O2UqvoLRzTvu7+c0XqckDVbds/Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lsyoXyhrLd/f7o4zezyNXSDLM6Bvvt9d9jQoP2bYYAw=;
 b=km9Zo9ZgmB7xC7HGAyDedlWtW0ZiesVs5/ZunfGnM97IHk/A2ljyXKwdt3mzetMNNDyUdzqi6/+F4Yyp0bz8lP7sNnr3hL6jQJL/XAW5CKnZUgPDJugLD6J/lU5Umc8lgWuX0s+9JEpjn+2+8voZb87uoReGqpPTTyyA1NjQpZeimVSDZB9aCmn4mX1K+TqWlPXO+PNRvbHuv/SvF8BTzMsBGXtaKESVUv7FF9FnXtPC6nRfo85qi900aARUcbd2qqp6LhfSeuxE0PzNJLa9+LlrRSPiPEDzzjHA/qlagrvnpM9lKTxC4f+zmsIClNMz2v4SXeeNewWDgWmC+LsakQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11827.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 19:40:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:40:42 +0000
Date: Mon, 14 Dec 2026 13:40:34 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>, Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/5] dmaengine: idxd: list a new channel only once it
 is complete
Message-ID: <ayBGMvMByTpi_e4m@SMW015318>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
 <20261211152138.597608-4-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211152138.597608-4-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH8PR05CA0013.namprd05.prod.outlook.com
 (2603:10b6:510:2cc::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11827:EE_
X-MS-PublicTrafficType: Email
client-request-id: 05fc338a-0cde-463a-a118-0f45c6866cef
request-id: c70517d4-235e-45ee-d438-08df5a1a23d7
X-MS-Office365-Filtering-Correlation-Id: c70517d4-235e-45ee-d438-08df5a1a23d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|19092799006|18002099003|22082099003|10067099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZhPwBGwZpm+n5ubs+Ld9LCCCiGUkqo04eEFSu+foWatlRK9Fs+Xy7DJx5QMTdTA+KbYQHVF2A8JDIzgm+fhTkuitlPRVXzvBrQDCqakVrgTjSZcMJSsJZfI8bfUoXWVuaQCfV4geb+k5Vwky6qXIOsv79+wdVPaSdBuZgnlB2MRtZ7rTN2z29UNIuc9AuOmafR43W609/uw95nbC/2gaMv4yzA2MMylerqDFhlF1uYnoqYzbue7RmvnljhQ4fK+DApZ/8w6LJ7bz0spObZu9CM0otAdK4PuIQh/2HLnEgsXC7vfhgYSWmiPbPwt5tCGQs4of/3iE5z5qF8lNqloGZHfl8zIs4oYiOmpkhmeQzUT81g3KkJbk4Ww4opiIfK0kz4eLocwVUTifyEU3NEH0eT4NHvCm27WM04NJikruEa2NDWqdrjnfOq18/gv4xRQKgz+k6MQ2SkXiq3nmqANLi7lVEDOJPlj+vN/Bv1sO5IkCrdfjTXf769p2UPHxv9fFzLg1m0scK4yTX9dK4SIAaBEjtKEc26VJV65KVkWUN/yeTp/g0qXgEH2nZ6L8lgiF8HGIw2fMWS8uwlC7xsq/HL0UaBJGJjgP9SkMWs7CZjZl9ERmYAiNAWF/eH0hwGe/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MTD0T7ASLMjwM+DpBWJoQc19EpwK22T0e4oSnLmiduSfRQKxes0vt7d64lE1?=
 =?us-ascii?Q?mBJH0rbPrcTEpHrwNHMPU8HKn9wkojHDf8P6IX6/i77KLn7n7O5SZe1MDwkB?=
 =?us-ascii?Q?D8pWzGWxg4HbVm07ycl5ewfhGBteIbSruw8HwKz7rHsa2VUS0G2S54JpOf1U?=
 =?us-ascii?Q?pqJUNFYmgdLj8QGjMPI85ZicjoWqZJ/eLwBhSDtgU5xI0pzwIS/ibSymkpkA?=
 =?us-ascii?Q?rOpmGtdalxdXW1SGLFTRyJPYp5VyeDFsMD/m7mM1Ehj6A6nVV/0zWXGXhthZ?=
 =?us-ascii?Q?ct0C+VWcXYMAJd7EStlfeaYSfC+WSbSsHUdSDn0lGpG2R9Ur+X7fbsvniceg?=
 =?us-ascii?Q?KMSWZJaYbWO9yJ/vU72pHv7iDjIV5RnU77YNnOhNOQwk1fT6/JvuRud59zQs?=
 =?us-ascii?Q?/QvXWzsF/dtYwKTFfDw5q+38lIjvWdFqVqmkYQBDhl4o0x6sTJFFuQSuThjZ?=
 =?us-ascii?Q?SfL46zfVwuk6lF+jygqRPPCkxbHTNTTbV6VJNhOdb3gMSTzoZpCYBZRmNh45?=
 =?us-ascii?Q?vUfhu1RzJk1wtgcTz6Yt4nkz3lot5OPQKA/INwo09MBalYU/YUl+tsueB61a?=
 =?us-ascii?Q?R41k2qQherFSt0R2bRiyey2q4QV3NvahfEApfBLfp3g02FEfzDWCv1mA9OC2?=
 =?us-ascii?Q?MtCxaGPITk3hvC6vIjxaAgkyXdbnvqvtrsoBqMfSs6GVCyA+NjWIrnb4iJOF?=
 =?us-ascii?Q?zeSGdLL3S2kQ1pqr+qb49HN/RsgprpSqf1LNXOiY5PNaaU/ut3N4TbPx0m9E?=
 =?us-ascii?Q?cJ7oGcnzmlM6u8AMe1F8ggzQEsLhnYGN15xKTEpVjOFUZ4CUZwfxePIGZopc?=
 =?us-ascii?Q?KF/yaRm95DOn7K0H/Ude6C/QwdyWvD18rhHy84ZrkeX0Ifh2qlxlF2GWY0hw?=
 =?us-ascii?Q?FKUoSpJOGLel9+yYALdFysPzIaeyrp9ekFeXIs8BGoxkKJa/2Wo1GBwileOp?=
 =?us-ascii?Q?2rgl8bTtQYNLezuBBL/HGrU6vuFp7+0AS7jnCXK2IwgjYY8vBLYS1xAUmJ8B?=
 =?us-ascii?Q?AzjPsLk/ZHA+c/qyRClB78U4oqHw7AZJPlXvGM+Hbmp8m+nt/4vQh3H5K52r?=
 =?us-ascii?Q?bS/SO40LRSvjbH11V/YtQ3Cty8R571sb8tPm+e8m/VyUh2kOmaskxXHpQVDd?=
 =?us-ascii?Q?9ovQjfSXXOXY2SrEa2XHQGoxIwV1pXfaIKN+Y9kHHdeNerMEIx7k5xl6ZAuF?=
 =?us-ascii?Q?eRpst6mGF7F32IADNyYD30b4sefGyAs0skMBYRPgV1Hc8Aa2y8h5zMx12nOI?=
 =?us-ascii?Q?JdwojwpvZv9K7U415w23aSR/A3MrgotObS1LJoYTeNsmADA0rqkFwsxgS9jM?=
 =?us-ascii?Q?gTCfgfYVneBnvXG9nbcj705o/aWkYZCnUUzQnYONPOUjE/+HbJ+bBKvcG0Kt?=
 =?us-ascii?Q?CAq0r6t0kxibc626ViGsr20bk0QSqxigE+zgGOiWMnCVjtSIQg0GaEYVZZyf?=
 =?us-ascii?Q?4gobXJ6hbEAlGZ7qc+gEVO9Inl2IcJhpsodWPJlivVH8H1gJcy8W10WgzI9E?=
 =?us-ascii?Q?YQcABbGoi+lvwjVnQDrd5GdGFdOvuDa54ogo2ikI5T3hpKZQO4CPLRoN9VHS?=
 =?us-ascii?Q?bPHDj5KMUFfBjEDpOxjdOIzKBOt6KqxWEkCcvBR+wtSB0HJNXr1W6J9UEPYT?=
 =?us-ascii?Q?FnAPZ699Ea411r+E6UO57J1JipQcQMhwoj/LLeOJS0Pb5B50MRaQuJ0BJXmt?=
 =?us-ascii?Q?ys6FztQ2+Zqw08DHo4VP0+K+al4q6ZbOm41gVoG3jjsCdrLg30Lfrw7unPPs?=
 =?us-ascii?Q?Nwl7dJCyx+pn1gfm+1t3dNPoJr76xd1P6PY4YX2W67VQrChHBjr5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c70517d4-235e-45ee-d438-08df5a1a23d7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:40:42.8961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iuFniU3yp9RblmTdfur76mCKtPbtjKv7zykVbd/Rk5rc1iA2Vsrq/IcEWru99XYe1GK93HgBIV0Ui6vvV6MrrI5afe7ZO6lUCP86uQGB8uRFtEsnQ8ZrT7Vl1ykocJZU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11827

On Fri, Dec 11, 2026 at 07:21:36AM -0800, Daniel Byrne wrote:
> idxd_register_dma_channel() links a new channel into the dma_device's
> channel list before it registers the channel, and sets the channel's
> work queue only after that. The dma_device is registered when the device
> is enabled, before any of its work queues, and a channel request walks
> the channel list of every registered device under dma_list_mutex and may
> hand out any listed channel without a client. A request that runs while
> a work queue is being enabled can therefore take the half-built channel,
> and the allocation callback dereferences its NULL work queue with
> dma_list_mutex held. After that every channel request and release hangs.
> The link runs without that mutex as well, so it races the walkers.
>
> When the registration fails, the channel is unlinked again before it is
> freed, since "dmaengine: idxd: Remove channel from list on registration
> failure" [1]. Until then it is on the list like any other, where a
> request can take the channel that is about to be freed, and the unlink
> runs without the mutex as the link does.
>
> Use dmaengine_device_channel_add(), which registers a channel and only
> then links it into its device's list, under dma_list_mutex. The driver
> sets the channel's work queue and initializes its descriptors before the
> call, so a request finds the channel complete or not at all, and a
> channel that failed to register is never listed. An enable whose
> registration fails still fails, and has nothing to unlink, so drop the
> list_del() that [1] added on the error path.
>
> The unbind still unlinks the channel without the mutex. That is fixed
> separately.
>
> The hang is reachable since v5.13, where the channel became an
> allocation of its own whose work queue is set after the channel is
> listed. So this is for stable too.
>
> Fixes: 8f47d1a5e545 ("dmaengine: idxd: connect idxd to dmaengine subsystem")
> Fixes: 397862855619 ("dmaengine: idxd: fix dma device lifetime")
> Cc: stable@vger.kernel.org # 5.13+
> Link: https://lore.kernel.org/r/20260709062303.4167624-1-ruoyuw560@gmail.com [1]
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v3: the core helper moved to the patch before this one and is called
> dmaengine_device_channel_add() (Frank Li). This patch only converts idxd
> now. The idxd change is the one of v2's patch 2. The last paragraph of
> the changelog gave the wrong reason for v5.13 and is corrected.
>
> v2: dma_async_device_channel_add() is declared in
> drivers/dma/dmaengine.h, next to dma_async_device_channel_register() on
> the new base, instead of include/linux/dmaengine.h; the helper itself is
> unchanged. idxd_register_dma_channel() drops the list_del() that
> "dmaengine: idxd: Remove channel from list on registration failure"
> added to its error path, since a channel that failed to register is
> never listed. The message describes the failed registration as it is
> after that patch, with a Link to it, and no longer describes the -EEXIST
> id reuse; of the unbind's unlink without the mutex it now says that this
> needs a core helper, where v1 pointed at a later rework of the unbind.
>
>  drivers/dma/idxd/dma.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
> index f2c03f3cf192..ca73fb81849f 100644
> --- a/drivers/dma/idxd/dma.c
> +++ b/drivers/dma/idxd/dma.c
> @@ -278,7 +278,7 @@ static int idxd_register_dma_channel(struct idxd_wq *wq)
>
>  	chan = &idxd_chan->chan;
>  	chan->device = dma;
> -	list_add_tail(&chan->device_node, &dma->channels);
> +	idxd_chan->wq = wq;
>
>  	for (i = 0; i < wq->num_descs; i++) {
>  		struct idxd_desc *desc = wq->descs[i];
> @@ -287,15 +287,20 @@ static int idxd_register_dma_channel(struct idxd_wq *wq)
>  		desc->txd.tx_submit = idxd_dma_tx_submit;
>  	}
>
> -	rc = dma_async_device_channel_register(dma, chan, NULL);
> +	/*
> +	 * The dma_device is registered already, so a channel request may
> +	 * take the channel as soon as it is on the device's list. The core
> +	 * links it only once it is registered, and everything a client
> +	 * reaches through it is set up by then. What follows serves the
> +	 * unbind, which cannot run before this probe returns.
> +	 */
> +	rc = dmaengine_device_channel_add(dma, chan, NULL);
>  	if (rc < 0) {
> -		list_del(&chan->device_node);
>  		kfree(idxd_chan);
>  		return rc;
>  	}
>
>  	wq->idxd_chan = idxd_chan;
> -	idxd_chan->wq = wq;
>  	get_device(wq_confdev(wq));
>
>  	return 0;
> --
> 2.43.0
>
