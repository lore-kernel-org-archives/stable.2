Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797784425;
	b=Hqd4hI/abvvJlCyw9hqi59O4uBAQcWJ3aNQ0lZaVtcHTO18QDZOCz7JO7krWiTcfusvO
	 EKXMYhdczPW+jfjd29PZmE22zykRzbzIkeDmOSdplkBlBGAbN/wn/+cJ6hoQs9zZyha8p
	 4xnZ4lEKEYybvZjquuvN2okdFiC6PeHoDFff1q9VpfQsrxao3/+UrOHQZXfQktFWR4ttM
	 aM1kUgKHS9o57J2Mz6WZz28J1ddqpY7sExzJju9+KP1TNldxsMyr+hmxnjstLA49BakmV
	 4LAYu4r1S/nnA995pAhwcXPJrWozEwyh7rMz8T+K2lgtX0GLeOC+FiUduH6ceJDvQhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784425;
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
	bh=7dOvW1TZd0ocxGItYgmZnOxIAeclebL/vtJrTUYN8gw=;
	b=fwf6LrkgBA5tTvHVYtVxG3aeYp73O2rrzCrXZbNETzRoXZ/VudjtZ4cyoD3G+COkPJ+L
	 mDcU+Nggm96g9obnmvJcLj0f6OiRlHKs6LcQSMlQac6dYp2cHQscMvZoUJPxlMGovChIc
	 UKFDqhj1NqZrXsfRgplOtN0NannZfPifJk5fUs+uOqXE2DTYTWXIXoDt/HUvQdpksg+cC
	 ReiCJ36lgeOkf2bYG4Gtm7EP1kSHk3d1vJFG+gzNVXDXqC3P3cItF5bVmQ3keh6ioOxzR
	 W7T6HiVhV9dSSPYyKFbblvwnGS+xwHdk8nbLR1fHMFV6Eh4E0GRr976wY+t2LXO4r7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WVt8EsDF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.32
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010032.outbound.protection.outlook.com [52.101.56.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18C5606A31A;
	Sun, 20 Dec 2026 16:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WVt8EsDF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xtXehhqG+eZkWjpsj18jpoulNbhL4DLVyTYcxXEiM0UiH4v2KxrKZvXJNMQJkeX7SoB083U6FNcux5zhY1/3Gp0edkBrbHrJPO/eo+JG8IclQtMBHkbGjP1dEQai+KaDq+1QfghwbqEngOIcIXUAIPaJLP22uejJdeAMPbiXGzw/mgdk1Y268LYcdkeSKXwwKLpWDmHjHW1JaglVyiqUw/xslBWYdev+WxW1cWQgHFE8qoDVwzY8aRAlv2JE+pPAGy2fPW2kO5CvufNeLRb05fnIqZsOB3N3zWPR0KD8/eI+eXvLqeO+jweONw5R6mqRLEHiOo0REsISo5yDr6sQHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7dOvW1TZd0ocxGItYgmZnOxIAeclebL/vtJrTUYN8gw=;
 b=TOvimF9sGMkpZLoa7gUDDGrR15O6TMoZhbYR3TzAbhL5goyXtphzo74A1YAI3wiTyG38ATh8rrI9wc/Liqn6xyLwUcIx1V56c80IfVVkp8zowq6nnpCzxTtq90JTZQdbQ5nE58Gl9bhR1ZMDux0ozIuXESnH3co5Qvn3ojZhNC7ZO5CTfoDGhKoSIg3VS/38VuJkyMA29Kjv3CLPfG3FLmMr2x0VhsHYitwy1IjlnI66ELHZBwDAaB5+9jOxllpS41I2n6J6NjMYeIXvXgI5u5B6rrdYVNVRi5KljJk+vkk2o+dtURoK2WmSCF4W/hex/WV3oDv1ITpLGV3mj1vEAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7dOvW1TZd0ocxGItYgmZnOxIAeclebL/vtJrTUYN8gw=;
 b=WVt8EsDFNksuWaoc+YLXBI2JeuiW8rP0fiEI7psrZbyLOEkPioUSOXrnSRy0oWkHmSW8prwG3BOAc0dKPxl4facawvUsFdT6YkFRrGz7BnieEccFU1LKsS/VDajUqbOw98feV34DM/Fp0Ga1EP3qYC/XVVmbLHbi+s0uUB/fVZqK3nBPfJ0IxAqbuNGHIzAHyCo+C0NOcx6FOUYuICDrPIkf9u6M6S+hsKCIpZytMx2UVJbkI4OB4+ue7nN79dXEDG3y2QRqWdz7PHb11owAZFQzVhL3SOS/0kzSj0fk5VA8JRcw/OTKbBNiGeMqhzjIkpC/fThhGYdHAHD8XhBuVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CH0PR12MB8532.namprd12.prod.outlook.com (2603:10b6:610:191::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sun, 20 Dec
 2026 16:33:36 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 16:33:36 +0000
Date: Sun, 20 Dec 2026 18:33:28 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Weiming Shi <bestswngs@gmail.com>, razor@blackwall.org,
	daniel@iogearbox.net
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Subject: Re: [PATCH net] net: neighbour: reject invalid skb network offset
 before __skb_pull()
Message-ID: <20261220163328.GC473753@shredder>
References: <20261220132659.75794-4-bestswngs@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220132659.75794-4-bestswngs@gmail.com>
X-ClientProxiedBy: TL2P290CA0026.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::13) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CH0PR12MB8532:EE_
X-MS-Office365-Filtering-Correlation-Id: a9bf2b50-f0ef-4b3e-d407-08df5eb6fef9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026140227099003|260925021911599003|260925021311599003|260925022911599003|261021135927099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	4kqCJsGJEYpkUvqPjmK7+hjjticcgmNkNHyekAZKdrh664/TIV5AmEoCCusGQ8L+AfPwUW3zzAgZQR8vnwFX/PrHz+7xNS7ABPlWF6u9DihSr5CqZ6yueCtNNhDrfaI3MM6MA4UuBmlVukRZ8/BOozvWK5B+L9oqCsxcvtgYH0f5gTaMorGhdSATwmkuG+A2WoO6u2iHB9RWyxC5Ag1SYDsXfqIh7gVCCpBOhuQtcFV3+WKOdfMtm57DSU0kF3TlGTXOO6Od6zb8Z5fEf1koDwDrHoyhtn7XjCtObhLDfpuBhoYNePey8wStX796bw1sEEDAji2cuib6AcCwDQkLST2aJJDP59/9A75OXAzqZHxmImUIpQcFOCPnZFNfH6ZAPPCdLFXgYU3l+6nAMy5J67PxlvWXAy2YmxBKZYGIH1jiKinnRzZ+iNkdKeSZ/KAHWc5X3ECEuFkNwiqf6B1WbsYJb40hnrx8n4fI/RmKOibRCxbpL+R4YKWQtbbadlyTbATzcT0o9K7k4O1Hz/BRT+KmoQZcslPSsEFQCQJPHbJn6HrGFXLFunCnmW03kQ/ofFuGrqgsWZME54b7ICC2Cpy79dDvh9KC6QTDN8I3k5pWWvmx3G16rfZLcMXQIEUP1h62FDvJrSXMQIqmKkrOlmhyfTsHa7tSJtpi9/8raJc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026140227099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021135927099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VMMW/r5oRuR2WzscDkSt2Y9TJgwuOlB1jdlZIiHH4ygWNd0pq1DdpdUGlBb3?=
 =?us-ascii?Q?cY12d6tINMawbglJkeR5KId/52kv+OeohrlmiTZYNl7fVFUxruxbIx+g9L1Q?=
 =?us-ascii?Q?LQ/ZrpagVCLCA++aOG9esQDW9F736cadcQW8oH2NG1HPc2bIDKwMz0Yw/9Wa?=
 =?us-ascii?Q?2w/ygq1mlCqZzc8QlcLz9prCrTAO45wU/3UPanxGf4glwNpgPbWddKgbS8a/?=
 =?us-ascii?Q?Cdd0NkrALqdcCUs+f2L58g+s389890twuXq7dK3zrsMqmscyMOR25AlwxpeE?=
 =?us-ascii?Q?wGXSoM5oU32xVDCkumQwLQyRF3M+L5bWSMzzlqkwi2uDtCdqqzcIfo0qx4JU?=
 =?us-ascii?Q?6NQXQ7LKx00XQRX6mylPKywiHtyYK1rcXs/8BECKE1eb0dYdq1eNGCKSScSd?=
 =?us-ascii?Q?X9zc71cGP9/EogOGJuM5YIGTWdRZ0sJpqGY2bMQ/gsg2pKHGal/XCWNH1QnB?=
 =?us-ascii?Q?vA7TR5GdoAoiH5M9vuxAewSmDgSZvnjgYhe01tYXQQLkES1df1eVWKJPHxYh?=
 =?us-ascii?Q?HVj7ZzpC/85fyzLrXgKO4swhvFiNrzQhxdvsf+U06Wzoa51W7sIm19tZYyvM?=
 =?us-ascii?Q?vZT38b68zF4UBcDmU8vashZOren3PtnAuKHbNnZ5oT9hq+wbVvtB1Kn5xVOV?=
 =?us-ascii?Q?H3bEZW/bmW9yvFynBmz+gYeBsJyrWTcpoS19+sOGI1Es4DrjdmaFVGB9f3Jt?=
 =?us-ascii?Q?Zi3HxzGJKIOFzi8AdmFDdeM5mQZwjophH7RgtrRY5njopyJsPm/bG7TTqZZx?=
 =?us-ascii?Q?XRq9xQJchoQiFrmzN7VvcZpkFeo0mouU8nMJN91tw6lijHALI/CxIgrAiV3A?=
 =?us-ascii?Q?5/9lY96MNzfzXEEkYA0Lt4ICDBuJk1YycZA+4Hvj4BFGAM0TSvLe/6MBuMo8?=
 =?us-ascii?Q?sr9vjR0GYxSnXcp7OVoD3zWSldTUNARxxgFl/5O2yfxw1sV6j9BWMfq+kXCB?=
 =?us-ascii?Q?fe/Jt5DuV8ARsOZXQ4FWt3e7NFHX7JqNF1nbp4wENNRHauUW//d+Cx1oP70N?=
 =?us-ascii?Q?DwaVasTGAguQrwREv9zV/AizUQceklMntLTm7myai8NUUMx3D5MtzqnYf/lu?=
 =?us-ascii?Q?oHI6umepvrgBdzrOOSNPDDm1f0y382n29P7batwKKBvwEmAFfePcW4CIoIIk?=
 =?us-ascii?Q?8b2btbY7XA5kNfwk24jkppMszx1CVoy4w1OtIMEp32Cxqf+YaCDi9oKThdML?=
 =?us-ascii?Q?oGkxioCEnfed7jZg6fP4tkMJdfNDBcngM+jRbs6O2sF05cLB2Xw0yUIMbJ3Y?=
 =?us-ascii?Q?0Ge0BRZTb/ZKz0T3VIqWsNC9FFNIdUv55SuFubqi/yf8XM2rsOP5Krhoz8lV?=
 =?us-ascii?Q?6EAE0kvz2c1BdbHcOlXoDwMlxlhS8s7kvIHiIcTuthrgq7pbPKwZCEt/F/FT?=
 =?us-ascii?Q?gDZeLtul28WojsMSa6F6sh5+mLjMGme/rXi2LZ2GjLDOi0uM13NEjaZgW2gi?=
 =?us-ascii?Q?zCsYGJ8EdAtbi3XXjYR5bQfBaRd8LWAczEHZc14fij2P5qGrLK8psmiuW1tZ?=
 =?us-ascii?Q?mDCL85B5Yr3xAqHTrj/862lRpYdsYrihlg9B2lU1x2GnAJMPj8E6iyqmSWpY?=
 =?us-ascii?Q?acN/qpMNRmcIKh44DNYKfmsUD/mRRGapvAO/uoJkEMnhJvXNDZoBYqNCY8lJ?=
 =?us-ascii?Q?YjwI3bSMNmMREk5P0yaCbgoR50d3gFD1Pvotb4Pe7x1q6WP2ZHXSRgpo9jFn?=
 =?us-ascii?Q?a/KqsNGYU1rF3gjCIP0TodsgCBk7YCIqMGURcTuOtIAMONNu?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9bf2b50-f0ef-4b3e-d407-08df5eb6fef9
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 16:33:36.5791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pC/mUgXlTU0DZAbiZF6nlZbEZoIv0zDhDf7j9yHKbCVtYmcAOqFgLAmhFgmovihclIQAleB/5FbTSvxuQYAXdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8532

On Sun, Dec 20, 2026 at 05:27:02AM -0800, Weiming Shi wrote:
> neigh_resolve_output() and neigh_connected_output() pass
> skb_network_offset(skb), a signed int, directly to __skb_pull(), which
> takes an unsigned int length. When LL_RESERVED_SPACE(dev) exceeds
> U16_MAX (for example on a netkit device created with
> IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
> skb_reset_network_header() truncates the 16-bit skb->network_header
> offset, leaving skb_network_offset(skb) negative (-65536). __skb_pull()
> converts that to 0xffff0000 and moves skb->data ~4 GiB past skb->head
> before dev_hard_header() writes the link-layer header out of bounds:

It's a known problem:

https://lore.kernel.org/netdev/20260804115240.GA1035024@shredder/

IP tunnels were fixed by commit 6b222adeb934 ("net: cap advertised IP
tunnel headroom") and netkit is what remains. Please limit
IFLA_NETKIT_{HEAD,TAIL}ROOM in the netkit policy instead of adding
checks to the data path. Daniel / Nik can probably come up with
reasonable limits.

The fix should then have:

Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")

> 
>   BUG: unable to handle page fault for address: ffffed1040930001
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:eth_header (net/ethernet/eth.c:86)
>   Call Trace:
>    neigh_resolve_output (net/core/neighbour.c:1632)
>    ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
>    ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
>    ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
>    udp_send_skb (net/ipv4/udp.c:1212)
>    udp_sendmsg (net/ipv4/udp.c:1494)
>    __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
>    __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   Kernel panic - not syncing: Fatal exception
> 
> Validate that skb_network_header(skb) lies within the linear data region
> before pulling in neigh_resolve_output() and neigh_connected_output(),
> dropping malformed skbs with -EINVAL and SKB_DROP_REASON_NEIGH_HH_FILLFAIL
> (device paths that allow oversized headroom need their own fixes). Found
> with LLM-assisted review, reproduced on an unmodified kernel in QEMU, and
> tested against IPv4/IPv6 reproducers and tools/testing/selftests/net
> neighbour and FIB selftests.
> 
> Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
> Cc: stable@vger.kernel.org
> Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
>  net/core/neighbour.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/net/core/neighbour.c b/net/core/neighbour.c
> index ae2db3912454..fe6e485f709c 100644
> --- a/net/core/neighbour.c
> +++ b/net/core/neighbour.c
> @@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
>  
>  /* Slow and careful. */
>  
> +static bool neigh_network_offset_valid(const struct sk_buff *skb)
> +{
> +	const unsigned char *nh = skb_network_header(skb);
> +
> +	return skb->data >= skb->head && nh >= skb->data &&
> +	       nh <= skb_end_pointer(skb) && skb->len >= skb->data_len &&
> +	       (size_t)(nh - skb->data) <= skb_headlen(skb);
> +}
> +
>  int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
>  {
>  	int rc = 0;
>  
> +	if (unlikely(!neigh_network_offset_valid(skb)))
> +		goto out_kfree_skb;
> +
>  	if (!neigh_event_send(neigh, skb)) {
>  		int err;
>  		struct net_device *dev = neigh->dev;
> @@ -1627,6 +1639,8 @@ int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
>  			neigh_hh_init(neigh);
>  
>  		do {
> +			if (unlikely(!neigh_network_offset_valid(skb)))
> +				goto out_kfree_skb;
>  			__skb_pull(skb, skb_network_offset(skb));
>  			seq = read_seqbegin(&neigh->ha_lock);
>  			err = dev_hard_header(skb, dev, ntohs(skb->protocol),
> @@ -1655,6 +1669,10 @@ int neigh_connected_output(struct neighbour *neigh, struct sk_buff *skb)
>  	int err;
>  
>  	do {
> +		if (unlikely(!neigh_network_offset_valid(skb))) {
> +			err = -EINVAL;
> +			break;
> +		}
>  		__skb_pull(skb, skb_network_offset(skb));
>  		seq = read_seqbegin(&neigh->ha_lock);
>  		err = dev_hard_header(skb, dev, ntohs(skb->protocol),
> 
> base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
> -- 
> 2.56.1
> 
