Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798281966;
	b=EoIcrsLanP034kLnSUPZJONM7loBYHfzTVecTCn2hg3AtNFp1uMkCs9hh7Gw6zQ09M4v
	 lFmydF+1F9+3VVhWSdLJuQc5WyRj52U9U7tEOP8Glh29v5ImD+3kcaTjeEep8kGZydlnK
	 42nc7wEYnnzzAs4VZtviSrhCs4AwjhBN6WZTyjTySTOlT/789Hr7fR36cN4p+eH3kx+AB
	 OdyCfyDy7yRid+q3+mFeJopePtKHHobMDFW3AJdqnunU91kwQagg08g9nGMa6EmHGOxYV
	 i8UvoKdp4Kh7yartF9grIp812IbSTWsh1skqsgzkuWqjmafirCa82duxR6vQtJfaJqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281966;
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
	bh=xvI+UJDA7Pn2j6Vv32W2vxj6WqRo6c4rEMLDKSJ1wwA=;
	b=v4ofpyX4KyvS62iFWoTT/MXT1k+MsWGCenIDlTdBhip52A/RJ49nSl5VhAwBpTL2x1Ec
	 uzfRb2ltT4PzwBw0hYh51EMZ5QRcFykalOrrHbIiV7bnf+fpIkeyNtizq6X9VLO3nzglw
	 9o76JJj3E74dyQOjWp0ZI7EIqL2vQz4Ge8iGK0d9Wy3mOaSDXci/7MiJ5kPXcX4AmFtqt
	 JuF3zS9H9gW2MrHcyTlOQInkke9aVNU/vSkJUatqJQfvH5ovGkanz3pirfpu3OOv2v0EC
	 fMArs/rHlqaMPMLHEJSRbZPCjcDmTSwMEL5jEWj7fOHpXsFZ4fsE+jp3rzJwSKYovTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="hWL/CEQW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.30
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011030.outbound.protection.outlook.com [52.101.52.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD53606A31A;
	Sat, 26 Dec 2026 10:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hWL/CEQW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JkmhcOTurmFEf5nbi/lmt9dtYYKR+kEzUJ88f0+8Ta7WMoH19UvjwRDZJD45CXJCPvlpifsq+9saLf0J5LzdPTy8TVUBIbZjT37n3myqpRM0J9VkB7929y3D3Mis0kiya5kru+EYX7C/IkGe5tIEmp2tzVYSzWbVQ0TN9GtngyNbVHCAHigxbZLJ+x8G5yUrukrOjwg773lTpd+WfgtFyo8O/ue8H1X2VfH+R2OWbLOFehT76TcEX3AMMG7jmy/6HQvJqX56EZoY159Qd4a1gxBN7tZl7NPv9n1p6IIwOoViUECnoPAblzHClagXwO0GoCVHzZmw20b+GB/QCWIC5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xvI+UJDA7Pn2j6Vv32W2vxj6WqRo6c4rEMLDKSJ1wwA=;
 b=Yn/0oExzFKRH5Ul2zxsG/gnYRzCd5qs+zoPeB7O+2ejJAHrjVnMiGTNpDC4GCVrqQHn70ZH+wpcePYlgg0MiMe4Kf+CeHERdOJ+soMsgzl9BCy0zsglEdcH4GCbHBI6uG6a0Z6RUWIEJnWqvknpEGk5oNot5srvArv8crERIHMVGZbQil2ke/4AV3ffEnplq4zPxbG6EZVmY49NL2II6nWjqg/NI1oV4lwp+YDcvpu8oTonhItLEPkGaSPe+PPsWtQZfOM82AJQqwWPls4vcdSzle43UIrZcdvVaNYhy1QHggiBCgoDQ8vavkNsHE2BJ9gId75WV+BZPPSQE77KpJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xvI+UJDA7Pn2j6Vv32W2vxj6WqRo6c4rEMLDKSJ1wwA=;
 b=hWL/CEQW6fhjEU+yvKCqPHpGYTym6Et480zpFinc0fXEAizMiqmthFzLxlLQkc1N5oDL71HHJF6gGbup2kBIndvyGQEJZgXexIocqfFyejf4InjBWYKOuoxM2t3yI4xz03tBGRfL94D43fJKbGaBKBkVwlxHjkah7g8LL3t2v59/8RGelxpD3/ybBcJv7b2XuCV2ARbVWa4FYHbvy97jyJ9wi5s63jZXnciBo3jzKQXpO9Thm6mEHrqbIo0qFrEeR/AlAZR86aV7Un5YTCbCntLkpOrdnf8+IuAqeqVsdVJjA8Z3Tc0LsnsRXG2KVf7apxQ6d8hWjzWpM5GOpKb+Qg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS7PR12MB6045.namprd12.prod.outlook.com (2603:10b6:8:86::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sat, 26 Dec
 2026 10:46:01 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.011; Sat, 26 Dec 2026
 10:46:00 +0000
Date: Sat, 26 Dec 2026 12:45:52 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Cygnus Qiu <eritque-arcus@ikuyo.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, dsahern@kernel.org, andrea.mayer@uniroma2.it,
	willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be,
	carges@cloudflare.com, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: lwtunnel: bound the headroom on input
Message-ID: <20261226104552.GA3362194@shredder>
References: <20261223225613.1998114-1-eritque-arcus@ikuyo.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223225613.1998114-1-eritque-arcus@ikuyo.dev>
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS7PR12MB6045:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c0e39a9-d0d7-44d7-27fd-08df633d6e55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|261223233116899003|376014|7416014|1800799024|5023799004|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003|261021135927099003|261102123227099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	goG8AoJUKGy9u5NmvTz25Y/G8r09gPi5dFF7Uyn0RfF89oIy3tRs9ocfo+yn98bo+5TIHbRfFJXDXcquk5EsT3Vfv94cy9UhKTWa5s4xF0n+1WNY90TGX7QUkEURYKcXxYWHCdC5ETuwfgBdcBzQCnGvFmgIzX7xZHQkIw2xhWdXUq5WsP5Vo12fXmfUlSY8cbfSEVV1vDYSJUWcTO6Exi9Uwapw0Qszl3qx+HzNKTf19U7WJ4rkF8xh4GnRd59NPnHOQo0QY9v3s8dCGIIHOk98bDW+cCL1N5aD0m2Sy6RZkNE+motti2bSf3tUdIrjFhXU3/x3yXtJccum5S4dabc525K18BsQJkeBlZWX3MMdUTwvNrW9Wf4gImsidf2p2Jyl1Vxd+sziEs45BLBuwfZXCtdhBvT6W1kUhKDi9ThdN5nEFHFoKjO3/85ijOg2S3gnSSWIjcXdEGvf66fEKIO5hd8k4rJg8JKDqvq5JyuraYo48ECcGbNegJkol4y/OGH7LjKNIg9oKF3aKOnWFh6XgjPnITWBPlPctugztOGUgrixe1L7o7tUj4IUArzZ4H0wJFGYuplpoJP4/0FI307+6TV0DuBdCscjOEPL2xoC7iFlEy32Rp2a5xcKw90jyOtwYwb8WXVrFFIKeD3YUCt5jd5L1FZb2RLFbn9fTPQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(261223233116899003)(376014)(7416014)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1phHSPJCu5wfHD05mwjvH1JlaykOliDcZkCOxvp5oEaSRM4aiVwdInieqjHG?=
 =?us-ascii?Q?w7h1ikOgzT8IgyUSCeGbAL57jyyKgLyfw8m7vHtfOSsgOAJxsjLlr/jBT4Ga?=
 =?us-ascii?Q?RPVElXynxE4q1HKaCZ6fIUHUdY75fo/L3qq+4gIk2UM0FrhrTVE6E/D027qb?=
 =?us-ascii?Q?z/EzfB4tuUmDPm8LThRiTXcMUYiHPGCJukgX8UzyuTpdaa3PlE0cj/ucb46V?=
 =?us-ascii?Q?oHCnzyc5ddFkpZxGSciUYmZv+4VKIbI6loZP3OTuzAWKYqtmCDmvnFScyrwy?=
 =?us-ascii?Q?XkedLJ0uAREoNKZPTY6Ih1INlIvJQ5kiWuacu6HeHQabbaTGyJX+mZ/T6Wvn?=
 =?us-ascii?Q?xR4MvpdrYDdUsBy7ZrHa81e5euigWAjmner3d8JZg5HnEVPiV0yuGrlz0vub?=
 =?us-ascii?Q?4a1mVMI6uzUg97lWUjuTi49vg/QgyzsCMPhbzZs/s66n77S5zKLCaV7LLyqf?=
 =?us-ascii?Q?uvcOfOVtGW0TDlNyRo5nvSuKbVDCLDmavkR2/9/xbBjVphlF8f954CVqhQtE?=
 =?us-ascii?Q?n2wXMAfS5J7qqHr0oZFTUDgeg4oLQsF8+LKbFYYuQOTABVCv+vWVcFhkD535?=
 =?us-ascii?Q?N4kigJtFrCEmYyOCCF/QC+TcJM0rbwXNyk/EvHEvcuCAhkJjKOyAp7yaMf7x?=
 =?us-ascii?Q?jynH56i+DDU0T2dys0KqYLqc0znJhZIGLsSzaE4oYSisV2x1e1LnCSOHi1ns?=
 =?us-ascii?Q?wZYoKbA8502r1iRRLy7VPXyr+XVYXkJXyb9JcHDqzD+97Q83E75iuhQr+6e9?=
 =?us-ascii?Q?/aYO3wQ9WJ1mYdMMcbsuqd7CWPIYYx/SH3uv+GEOvU7AuDw7t5C3p/NhZB4X?=
 =?us-ascii?Q?tHFb0+pgPZuGVgAMx0VdvsN7xP8nXB8yE1Rf4dtbM/e1/SCAgmUPKXyuXXjw?=
 =?us-ascii?Q?6lhaLsxH66M9XRmXRCKu2nChQsiui1fVkw+HzG2AoXLmOkiEh3I/fAtXH7pT?=
 =?us-ascii?Q?aza40zJyknltB2SIgwfwSCvolCZ0rqCl5KNsc3OQqYX0ZX19KslxfKaV8oyZ?=
 =?us-ascii?Q?omsVjDyV7vT7Pj5tclM8QV/MF9qY4XnOFCr47k/QgD726n/rXf/aeY5EirXe?=
 =?us-ascii?Q?HeDAtMe0X0Trxt0o8Ha87NQMqngIuWGLVlB6p0g4FMxbI3jylMHZe9/ixYo/?=
 =?us-ascii?Q?MtGR4ca8V87IThWbkDFFGgOhrf4vZmSKmiTpXbNpAf5cDDZLXzqcrUtsN4l/?=
 =?us-ascii?Q?XCihcn2uGEXkBCAmVT4WdtYWTs61DZYQI3NklioEC3lYsxB4L0e6YxDEoraK?=
 =?us-ascii?Q?4QpqqrlqJRmO0NufT0dqH5T1QsVCKvOEOEpuBRNJysxr5T/hIuXxVgkx+gM3?=
 =?us-ascii?Q?10epWsyhiM2pmYyiOubGiiACaFmY28gZk9AS77viCTsijs9b7CYZ8QCF8iBF?=
 =?us-ascii?Q?7QMYWchovqp+nIrXfl69kN3nFr4Lcx+llSwu8Fd4XZfAeThdXcHJ2bHg9EM2?=
 =?us-ascii?Q?S6kFDpWp9F4OwxRcYXhHwxL6ykNBxfwOgAqharATAKLIADLuONEFM/lllNwl?=
 =?us-ascii?Q?YLIl9AvZBUJ/t5Iu78MssZM02Yfynw+sePYbxOy//3WGch/+OXdnH//mRqoK?=
 =?us-ascii?Q?zvv9SlAE8BtU7OGDnHChL/+bJmbnQ+kBKymdmX0yPYkGWZU9Ti1chvNc0DFL?=
 =?us-ascii?Q?pnGVfiHePU5cjdR8U0ETg15yMPrA2SnAiEViYZsreGEJayi/NQGGB4Y8+NrP?=
 =?us-ascii?Q?mQ8oDwPhmxn7jx9N20Jhy0wF1DZ1taNEqr4ab+p6kW1f0Rdedvk6GqsnL1dv?=
 =?us-ascii?Q?o1hMlqc4wg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c0e39a9-d0d7-44d7-27fd-08df633d6e55
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 10:46:00.6588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y05Mv3kFGj7ms4cCuEKSwaU09p1cvgmm4+X8kGG0h770BDzxlhhVyJ71kLA+2aNHttlgUnJqDNxQq8pQkRRQRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6045

On Wed, Dec 23, 2026 at 05:56:13PM -0500, Cygnus Qiu wrote:
> lwtunnel_input() can run many times on one packet: SRv6 behaviors strip
> headers and pass the packet to dst_input(), and its route can lead to
> the next behavior. Nothing bounds how much they strip in total, but the
> skb header offsets are 16 bits wide. The recursion limit does not bound
> it either: one pass can strip 24 KiB.
> 
> When an offset wraps, later code computes a negative header offset or
> length, uses it as u32 and moves skb->data out of the buffer, where the
> kernel reads or writes. An unprivileged user can trigger this in a user
> and network namespace, and a remote host can on some SRv6 routers.
> 
> Commit b10c986f1769 ("net: prevent receive header offset overflow during
> decapsulation") added a limit to the receive path, which these packets
> do not pass again. Apply the same limit and drop reason on entry to
> lwtunnel_input(). Since commit 3744b0964d52 ("ipv6: Implement limits on
> extension header parsing") one pass of a built-in behavior strips less
> than 25 KiB, so its offsets stay below 64 KiB; trees without that commit
> need it too. The check belongs here and not in one behavior: several of
> them strip headers, and the packet decides how many passes it takes.
> 
> Found with afb-afl, an LLM-driven kernel audit/repro pipeline; the fix
> and this changelog were drafted with LLM assistance. Tested in QEMU on
> 7.4.0-gc4a6ad67fcaf, 6.18.71-rc1, 6.12.124-rc1, 6.6.166, and 6.1.196
> plus the extension header limit: the packets that panic unmodified KASAN
> builds are dropped in 3 of 3 runs each. Mainline without KASAN drops
> them too. Normal nested packets are delivered. On mainline the srv6
> selftests give the same result with and without the patch: all pass (8
> flavors checks and csum_complete skipped), except 24 of 66 checks of
> srv6_encap_lookup_l3vpn. lwt_dst_cache_ref_loop passes without a
> kmemleak report. A reproducer is available on request.
> 
> Fixes: 140f04c33bbc ("ipv6: sr: implement several seg6local actions")
> Cc: stable@vger.kernel.org # see patch description for 6.1.y

If you need v2, this should be:

Cc: <stable@vger.kernel.org> # 6.1.x: 3744b0964d52: ipv6: Implement limits on extension header parsing

> Signed-off-by: Cygnus Qiu <eritque-arcus@ikuyo.dev>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
