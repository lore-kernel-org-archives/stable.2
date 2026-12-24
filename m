Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131354;
	b=Sm/iF1gkKtQ0KHlIzsbegM20HzstKazBuVg6gmK5vy/fwXYOOdXx/JE0p3oK/MzeKd++
	 i/rCe02XdxqP/97yANi14vjKTN0zzzVbXbhSoED3arjyUzYiI46QQuJgIqk2j0pRZ/q0B
	 lcQMuIw/qHGlVFa9xPPrY0C2R0dbN4oLSWFKa88Q/vO192WK8LuHAG2EnIB1lea3uwh7p
	 H8Q45j0FyrcdIVrnBIFEN2nt7dM33OwGb8d4Im3b+Cx03rkWYFA0vN1lzzNf4cCs7KN3S
	 o4salv16zHbd+c9avU83Kzr43PjFrg9+j2wusx/Z/C8slon3Qaf1SFqgfiZGJ7sDDqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131354;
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
	bh=bA4oRqAVSPBNSvvjeZwd4NQsPymYG1bROhsrtR0yusE=;
	b=TqqciMNKF1pWVpaL3nScshQ/fIPd0n9JaElV5QP5N7BqjmvJ7o+X2dqLNxfxBCbp7ef2
	 lGmjaC2+8ATvuNSg2IZtb2L8o60ORVIbVIqP4vzFJ2f9u4e8GZU6Ia4cpII9wiHi/ffq3
	 CbUkwtMoZRzmf2+0q6xXlsmaYu2+OZLkQWSmp/9H0XIuIUsuKX05DeHtopsTL12mRIMuE
	 jfWoz36qL3WPNx7gS9WPJo04ERVGZ85fO5pNUf/1FqU9Nnx4hDBmlqgLFUakhG/PqAmgw
	 gi62cZAyYKBs5oAVZOnfJLbfM/J1sVGGKdgU2ex8pHUYoA0qe/feLXU3aOKFN9TMM/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J94KyFPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.43
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010043.outbound.protection.outlook.com [52.101.85.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AB1606A31A;
	Thu, 24 Dec 2026 16:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94AB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J94KyFPE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JzZCEGCFH/D8Y/ZPgMEjIQo7jgoTxDLFeP3P45IVF03rZDm2lDI8LtaPqQsq4LAlwSWEmyB7rWkP+2/QUQeefEzoV4Uz+M/78Xjalf/l0psvNw+WZJhSs5xmjnswx8hcb7p0lSctr+14XaJQgZsSpkejzoKHZx0Zt1ZmaPt/eDdzbsMXrp38J+CrR8/ssYW0Nmrx2i7qPeiVqq+II+zXccVgnFvh3RylP4fmCG3t4AdM3N94RExfE/KUidROec/1gblFwC2Q8BtMZ0sTQoim7JdcVoglvnd1+4jrrtwH/FgzYKFma/wfWTdJI9E2JosyOO7k0XXDemjpSFntm0d+DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bA4oRqAVSPBNSvvjeZwd4NQsPymYG1bROhsrtR0yusE=;
 b=Ez+/Hw4btwJuI7XrjY/EEvVGlU1J2Vmzi8dYe/+6ZfYACGENnU8OeF94y7JP3Rkv34y4coUSJA0cPmHjlCE2UUdpRgl/Dk03+P8LZNgGm9Dgk3+Hnum28TqOVD5yUl4pA6miwT27j0iWJb7jeht/c97mFL5wxVDPtmiYykNCwpPPl/m/gDjENQKVUaN2GkXQdF/sv9S36Dt/orF9sA627E/oItR7T2Thze5Lw7rOC12kXmC0ImsFvSvD0exZicgun3Imj8NBkIjyyDTLW7A1QjhKF5yNjl79xGB81Q3D7aBM7QfRqVJoZsqeT7rOYWGPjWkh1aq1ieJdds8cmq8IpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bA4oRqAVSPBNSvvjeZwd4NQsPymYG1bROhsrtR0yusE=;
 b=J94KyFPECznmMxB+XhPyv2F0FgtUfh452UuR+Fz3MQMaoYJh5AvugwONeeUHqokd6xN22IdDrwxuJHtYz6HVtsLgHr+6xg09EmKc8nqvRGsLDE8r67v7hL/gJ4yDr+rCk9MvKGntqOCHGdQcrXaUddxnPOmd3CupwAmYrA2CJXlYHKPvdopZVI+vdnjlhUFOSFIV0XMbX8GlDPn9pFYI4R+PJ/1y85b5MfzL9gUtFvvwDWbFiDH9zM+tqGjAR8pbm8g1LHN2jRP7FbO1G/AcYINfG/t+zsWgnDwzcrWwoUbO1l3St8BBXw8Mv2cgdRxNJRsG1OeWsfMVPnRdfAX5fA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY0PR12MB628325.namprd12.prod.outlook.com (2603:10b6:930:130::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 16:55:50 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 16:55:50 +0000
Date: Thu, 24 Dec 2026 18:55:42 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: miaomingc@proton.me
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	David Ahern <dsahern@gmail.com>, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net 1/2] ipv6: match only unicast routes in
 addrconf_get_prefix_route()
Message-ID: <20261224165542.GA2673981@shredder>
References: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me>
 <20261217-fix-ipv6-prefix-route-type-v1-1-069e2edcc502@proton.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-fix-ipv6-prefix-route-type-v1-1-069e2edcc502@proton.me>
X-ClientProxiedBy: TL2P290CA0030.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::16) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY0PR12MB628325:EE_
X-MS-Office365-Filtering-Correlation-Id: 683eb3a6-bbca-470e-1588-08df61dec3b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|261021135927099003|261022075727099003|261022115727099003|261026121527099003|6133799003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	0X/FpcWbPkGee3qWQlI0sRXt6P+t6BBq8taSMPurrUX8kP8ywy+rrfmRD7Rd10kyL2br1aqKHrGRJqO04pvk5wPh57uUEbd8J+RbFcmSUvGxjCb2jwQEgcO2kqaYg5altJXUj9cG2kQhN5D/BOLZtBeQlorm4Kj4HF4OlYb6HtU36I+uD86bp2Pzbnu1tKnFmxq6KuPgFt6Ft5rfoA1AUPJ/I8RWKeo6dl/QTqe3m0lAolU2urA546tYEzCga35OI8DuvxIdxyr98s1fQXBF1WqjD243lGv2xvGAVEcExXXa7yk/NLV1vl9i6LKeQZx8kNVk+zWm3zT+6hhRl59r1R7GMNw1+uPkS3ZSLc0fv6HaZ8eDnIMlAKsW5t3zlEUWkHfg3a3VqNSC8z7wLIIjAviU+ME8kWIq+si2qyAfIyBZOlPSJxbTRk2lSMPqG19q0xmRXMirl1ECLLHQD0C1p1DMXUR/cInEtA3D0K0Yw4uzvLiuCM5xjxWSiKCFPX9bDtDpxUxki2R4LfiP/RmnglEVCYN6I7S9QHmu5Xxr5uefRuAWBW6bxcYV4nmmcMZPAnVkTfNcDK0PrN1UvVhZc7E9JTPIKwa5JXzcKne+LmUtfj0tMt5HA8eltlMD0FFeRxFI87bJqSPnZD83ijOWd01WI9qSjRuIZc5+YkXuztU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021135927099003)(261022075727099003)(261022115727099003)(261026121527099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xNSW97wllX19JLSx/P55p7tyvCl7DF8asShPVj8kG3qs75Ddo9RlMxwv2l9+?=
 =?us-ascii?Q?R622e2pdkoWTfIoXwERV7uIQmafAmKOdxtyjfrgSWh/GC8ibis44X9OaSSMg?=
 =?us-ascii?Q?Vd0+bLI922pq1BezleQK3RamRowXJVAN7o0qf50aZJYUZPf17VzFyaTWOWs0?=
 =?us-ascii?Q?7YACZQQ/k1hf3FPRZsXhaBzIYdklYSF4QkUf2Eg767NXdANBvMZMrQxmsvMw?=
 =?us-ascii?Q?VwohDmQihHSAqLlumE0ZaSSoSSY/yxytcDtfbmXH/cKGba4Mf3rsqaAIn5vI?=
 =?us-ascii?Q?IrUznoBsWNiz+2j6TGvh/89i70z2SEg3hQkm+iq2j9cDg9VCDooGngOX8AA5?=
 =?us-ascii?Q?0427ZlHt/u1jhl7o8KHSBcJX9sohf5XQEFLsqGIBwkPDi8if05XoPAdELmDA?=
 =?us-ascii?Q?2g9m+Zpg2ChsWCxSfyIbFgEFGb/FHhGJCu9GuqjaafPTmImVomFyAMPXWbI8?=
 =?us-ascii?Q?9PWYnuJCLgXEJ6NTpP05LWRyzmg5ATR+ccvXhxmBBgG7YR5dKRGT88lVWbc/?=
 =?us-ascii?Q?G3oMsMhDlVsXQJsHu/rzlZ6a3HOWZeuj/186lcPfqABKsBYOFpd86Lo3uH/x?=
 =?us-ascii?Q?OutPVmGME5HK8BPfXVzGcoKRwGPcU2vQpzrMdf4EXSMDP/KIVBNoj8RYjs7j?=
 =?us-ascii?Q?Yjibrz9gy2BKbHyjPDXOperKVuCqS/t0sdh0fbXBUi1RT/0GCg7Gl5wu7cxl?=
 =?us-ascii?Q?+rJ7m831/vc9LiuHLpopPvmQ0BbGbC80wH6RMja0ja/P6jpq637Pk8gkXUO3?=
 =?us-ascii?Q?bXsJyo2ZI+igwhkgTw61vx9tVq2cDfgpPzClRdxKwzM86Lae9e0ZmnFuR5FP?=
 =?us-ascii?Q?NedYGl6cO3L8T1p6ryA1Ay1MM9Hqp7VvDLCSgswaPYPT4Q+GiyClbvkppm1b?=
 =?us-ascii?Q?1sDsKii5MLUUuipmgI3GP2D7+uOkB0CLHWa5Y5Cvmbd+CuO/UkB8d+Mm5f31?=
 =?us-ascii?Q?DF3rwiMf9DCmKXjDb+ARDUyU7SfQTJAhpPWMqLBcNnmV2WUri3RO6HuUSiXJ?=
 =?us-ascii?Q?QcF5guDM8RkC1Fw2sC97mrHH49qkFrrZZoaIq/NJlnVpqiqgn8CHBIzzvWrN?=
 =?us-ascii?Q?elrkmI4ohCIokEzwc7x38DmiVnCfBN7e2NNHNp1kWYb07AM724MWiex/pmby?=
 =?us-ascii?Q?vH2wAjvbpLXxrVtLoi5YerYqS3orhRdo3Xh5r7qt1Sa/QZ/AX7g7D3MiFFS3?=
 =?us-ascii?Q?k82vTLOYfnuc7HAUsUS/pC0ExNIU58AKUvdEmgGLv5MH5eJXKoxmh8vRXZlJ?=
 =?us-ascii?Q?I+dS2/xMLW7YT+Omb8kduyQU/FP6SneTdJVD6eSa/v3lCuIPu2QMdZR8Iutv?=
 =?us-ascii?Q?dfh6K6XMsCXrGsvb745ZeEa0vNZIztQZiv9hMgI7ejSzL4PXAwv7eIKYL8OX?=
 =?us-ascii?Q?BOYG68k/zArPtYe5Hu/T5f4nY0v6tRyqsuOaZwR82+7pRIxsjaTZJieYLdYV?=
 =?us-ascii?Q?V5ULp0caua9QSqJLE/iL1z9ZITVPGAm/izpIobSuZW8f0FJ5EbaLR14i+PBT?=
 =?us-ascii?Q?TMbhHBaENGwg1dpdZMyyH1qUq+nZpxJJTElubsLRIq3dvOcU3ENKCHBxmsA/?=
 =?us-ascii?Q?P5UWwD4VH6jYMrhei/4b/n6HwnLAmA38tw30Vy6WMgVxFbV3MWAgG3//wuIY?=
 =?us-ascii?Q?0nrc6cn+4SPmagsk+MzqUf16pYqPb/SRKUPmnhrJYiS1DFubok/TBAtFhYAU?=
 =?us-ascii?Q?DpY/8VBVksGV0Jm4cf63qA0D3hmly2msyBXPBOmgYgc+8EbrisQohlHB9HhD?=
 =?us-ascii?Q?RTFQ5TXchQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 683eb3a6-bbca-470e-1588-08df61dec3b3
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 16:55:50.5218
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1XisMrTi6N0b96cIA7jocUdGnUxckMlnk24g9mfcDC32Ptljg/Uyqnc+m0ClHNozjmDe8XmYP23NkzE27W0Rig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY0PR12MB628325

On Thu, Dec 17, 2026 at 01:36:34AM +0800, MiaoMing Chen via B4 Relay wrote:
> From: MiaoMing Chen <miaomingc@proton.me>
> 
> Investigating Magic DNS timeouts in Rayfish revealed that assigning
> the same IPv6 /128 to a TUN device twice removed its local route.
> The address stays configured but incoming packets no longer get
> delivered locally.
> 
> On a kernel with CONFIG_IPV6_MULTIPLE_TABLES disabled, reproduce
> this in a fresh network namespace with:
> 
>   ip link set lo up
>   ip link add d0 type dummy
>   ip link set d0 up
>   ip -6 addr replace 2001:db8::1/128 dev d0 nodad
>   ip -6 addr replace 2001:db8::1/128 dev d0 nodad
>   ip -6 route get 2001:db8::1 from 2001:db8::2 iif d0
> 
> The lookup selects d0. The local and prefix routes share a table
> and, since the commit below, a device. The local route comes first
> with metric zero. modify_prefix_route() mistakes it for the prefix
> route and deletes it when comparing it with the default metric of
> 256. A VRF puts both routes in the same table too.
> 
> The same lookup can delete a subnet-router anycast route when
> removing a peer. Skip non-unicast entries so the search can reach
> the route type installed by addrconf_prefix_route().
> 
> Reproduced in QEMU/KVM on unmodified kernels without fault injection.
> With the fix, the lookup returns a local route. The new fib_tests.sh
> prefix route test and the address metric test passed with single and
> multiple tables, including the VRF cases in the new test. Codex
> assisted with analysis, implementation and testing.

This paragraph can be moved under the '---'

> 
> Fixes: 4832c30d5458 ("net: ipv6: put host and anycast routes on device with address")
> Link: https://github.com/rayfish/rayfish/pull/309
> Cc: stable@vger.kernel.org
> Signed-off-by: MiaoMing Chen <miaomingc@proton.me>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
