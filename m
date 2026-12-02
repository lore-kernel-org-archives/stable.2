Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204758;
	b=l7mbS2nriS1wOZKc90+ydRBy9znihXjI256fzZ59puD3AdQWSESEFxFnt/uIfb8FpcwN
	 BijkpEOSXcv7xagyuqVdZS6nV+t4Tt63IMOyMTdvhkdhkCq9YHM65cErd4W34t9fyGVQT
	 hw9dFYBx9cwGF7mGCgNckST7bpBrcZJqg7AW7p3NsDTo6vRf5Z8u7/HYGK0CkW+HT03cb
	 AZxjOjs94VJ6WI28vJXlDN7IPQbmvpcEX1hLaWYgd447zf3sItjy5Rl3mYpGTN7e5EWYK
	 FAgJhE5IXQLiQt8jC7AG6TrGUQUHRis9gXqXw1H4WLjCDAmLIYPOEoe0ylbVFLz/IDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204758;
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
	bh=qD20VW53JhmUn8b0utYuwGfnmMbhngtFm7O7LDvB6Ys=;
	b=yTXp9nR0y8/8uSEVQtdoUx7DfC6iO1OV2oAb40hxdF3atn8gTnSEo5IZozgVr6A7Dbix
	 bgS2D1UJ05cFbz/eLWEAjC6tRxv43F4wIortvKqgu+y33NDzJBxOMjtfeWpv1JfYzfD6x
	 X76XwqKCMdPP49fG4tKO/QmdwRNS2C0W4piEeFB8B/KoD/HOu0kU73ByijNcYHVHFZcYZ
	 ETBQQ4wIXWfGpUhYsoA00AEsjM44Cw0p2FnKj+BItyrm/zwGKOijXeRcp6qVvV5LXH4c6
	 bLV8+ihnUWMDNQ7aFkJ9/CuPfU893vuAp5su8ufsjADPEuRbenMKvx/OMrBQwksHJrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cwIAsjpW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.28
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010028.outbound.protection.outlook.com [52.101.201.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E346606A31A;
	Wed,  2 Dec 2026 09:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E346606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cwIAsjpW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rIKmgozNIi2rHjU7u2fQ2+DBNTjO46gCy3U/6qxHCoucwaWYEmipXkewlc7nL8LsrCvdqKBxEFSRvBMLZb9EYVVVs4M3ScizPWYqnWbmKMrpOVUPokbDUA7K8NDjHe5GSD6aNyAZRzGUg9453Mg8ZqNSIoc8wR+DJ/DW/amSjhC+90fzTCAxU7pxT45O/A63Hx3mV/VAmM1LprqO4gcmvunzK4GQd7Wr/T00BRqFnI0nxyWIY6DdX6vcn3P+/1pRNOEMRSIs1Z7tTx81QXOPB670TO7yHwE762eOvGqNifW5zAIrUvp6OKKO7QP2anewPHrSo4Bpid5eSxc/GM2JeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qD20VW53JhmUn8b0utYuwGfnmMbhngtFm7O7LDvB6Ys=;
 b=MpigJEtJmTyedZCfe9j/ZFxblEgjjZAeFXWeWl7HnY/5smDMuvl9CHWYn/hLUDRXts9VO6er03fj2QH3iOUQ4kfM9ogCAuUANSyEPp1gN45zz2S8fA391rypD7y3boVhPkzbHqR/gJyTZI+UdTP9xSur1CZ0cFsBoPnciXAfYLDByNJ5QlA4Zwfe6kZUAkrYR4a8skNmguiUtamCTlHSAOE5BSIAfMKhlteCyRhIOfewdKHlJZ+TlHqGzp2XGYUJOMTdYdEsK3Ez9wMeEFV7tvZ5U1ED6XS7Uj5CGhbuyYKjv7QJLSxoDdHjgp6OiOacpLEhGHT/2xtmjK1mXkzt0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qD20VW53JhmUn8b0utYuwGfnmMbhngtFm7O7LDvB6Ys=;
 b=cwIAsjpW75AjP5WK+kYzlfedJHHopXsmjWaFlgZ7SPoWWGMrxAoQJgDt92glnH9eLNb2SG1ix1sW2VVzw6CzRwDZq2KD/eKsEcfLeulddWS4Y7NlCss+9m9R5e9E+8wzsm4Ytz3+ZO8sFzE/b9CVutL7K7DmDApAEOt7St2uUxNP/c1k5oZzsx63q+UrFaUponKF0ajWsPttOHX0jX/nq90hMHgEW8xyEHzpQZh6yNUV3QIyZQXJXs/nREP6dLujhT+8Y9coHlfmiS31EbWTGCXG3P7jtK2LK6vYJyJAXN0JYVALvqPEmFdCjuVogmkppDnC8B5QsM2zGCK8lDsDnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SACPR12MB803698.namprd12.prod.outlook.com (2603:10b6:806:544::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:45:55 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:45:55 +0000
Date: Wed, 2 Dec 2026 11:45:46 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH net] ipv6: do not wait for a running gc in ip6_dst_gc()
Message-ID: <20261202094546.GA2527559@shredder>
References: <20261201015652.38202-1-willemb@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201015652.38202-1-willemb@google.com>
X-ClientProxiedBy: TL0P290CA0013.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::20) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SACPR12MB803698:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c623c51-2be7-4973-5f45-08df50590f6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|11063799006|260925021911599003|260925021311599003|260925022911599003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	H1aaSlVofd15tqExyZJubbkRmhNCGwd7Qss2PefNhS2MPbgcSxXCPURVtFssuTEJ6Th6VrdZ6GVdsUsKzDCvzjwPH7F0z8oysIEcnXKvHptPDqq7Zd3qo6Rnk0PWnK7ErYte4q7+yKLGR89QpaTzxUH5Tco9MRsIHhoWHIl22DGxRgGB+XXN6g4OFqyVcSa6hfOSk1R0FIhNbIavS3s1FIhoMFxmdRPgXPHGcTka402bMLB0KGEKkVFNuxixoQcCGJZd6I/egmkMs/pA6fL1H8bfPq5miclzGrn8QQrVW4+IwoJCXff3LCbA281JI0y8wwqS2zH4kj/5FH/pfo8HT1gn+aAuO1j3tL1Cj5MxBHJTAQ1j8JTTBP9NtLf5FRPmmyjeKXmcI33WulijWv3ReC8OGrPCXrRoTVqs+yCjQlllbpWs+5fBfONTgDfwRvyN4A45t0ukPi98/HKSmmTV/CSQcWtliNEOAPDsCjEjWFICtkRiallxIYzFZb1jKDVLXeU86rCiB9ZyDC9k0nvdoibgTVBwm4EoBhN8NWxD6jo9Z4NLieZP4SYqrWgM9cxDMR/kS3c/yLDe2heb5ZRCn3A81sCdFU0Nj4qsA0TW3a5HsSBvjHBU49dmAAUrS6p8AF8o54fkSXvMT9vsc6NH2737Ao4O8wfxnwPOjABZZjI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(11063799006)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4o5kkpGQW+6wwTbnBAQLuR4oeSIWW7kOngXQBz2Xlpmx4kvkvvpjGx+Ac3LK?=
 =?us-ascii?Q?7564EuRYmjB3DatwpkBhEeCwUDgHkCRcW7mADDwS7aZsSZ0UMdD10UlnObfZ?=
 =?us-ascii?Q?/A7GZ9ZBdNg1KTRQP/qfSghIwnD8p92ULp2OQfSYsJ3PQLIVOa7tN4xoRVnz?=
 =?us-ascii?Q?CnmQt3E9z9k+hCEsM9A/6Lo8HIKd0BwzOBeACtVPKH9S7u9S0ipuqvsbOquX?=
 =?us-ascii?Q?Zhjnu6XFzTiGLTFmbTx8EVnS7Am9TuOQFadc7mDDt7px5JdmBUFidLuqToEq?=
 =?us-ascii?Q?7bqFre1dG/OOSkhieusqoqGsL0g0MIqLnzKGW6QgJKBtGEr/nYsUvd9FDgyl?=
 =?us-ascii?Q?6mkrDJocRPIZe/7Yjzhsesb8E3g5S1hPBwWN/y3wZC3cUUJd5bK+/f1Qr9im?=
 =?us-ascii?Q?F/SWlLeU0wE0jJk1o2mDxp1EKOBRXhbOnR6MKf4kWSoq2AWYrPhe3YRC0eKJ?=
 =?us-ascii?Q?7aHSdmqzb3W465SN34k3yYaCWv2Mo++OP3m4FsVvM9EvSasdi3O+KRQ2NwPm?=
 =?us-ascii?Q?EuAm4LeCmCIXc/I1CwxwE8IY/uoOVwEvlXmGs+P7+DYsNIiuOuoDvXm+f0kT?=
 =?us-ascii?Q?FWQXtYp5NIGIBQnxOYfI1KZURvM0ykCf9M4aDAJ6xYdjzx8KR38Yr8SCWtDZ?=
 =?us-ascii?Q?5L1dzodl6ASVCuKZTQSmG3vJcu0NXUdZb8ZRlsztMF8lnm2Fx6L/KwYFQwxm?=
 =?us-ascii?Q?CJ/gqcbOpGyB/Uf3/RSiL9F3mQdk7JWmABMKPV0G2+rtTviL1GCU/ZWJA4KK?=
 =?us-ascii?Q?iurXAszLzW5j9f+l4TRnakayAgKJY2iJg4NKd7tZVdfN1UVEGC1wM/y/k+1q?=
 =?us-ascii?Q?b66MZiYK77mYcUuAeWUBhDUINxVmqnvYAJQISZZxoixpH5K/1Y2LW7V4Xf6w?=
 =?us-ascii?Q?H2jc4Y+Myq2IoKsO9j9XMatKzjiVliClR1tYUfQDY30WZPJM2mywUXsuNaEk?=
 =?us-ascii?Q?g+dDdz2hdTCpGka3OtprSCEa/PZQgXCbAXkwGJEQJKt7WZok4+gwVlPvx0JZ?=
 =?us-ascii?Q?6ALhwhm7o7TdaVBONSk5ByyM5TQ36PGr5vJaH2Z1pdMacPlzf6jU/OUkqYB6?=
 =?us-ascii?Q?StueBrP1sw/fc7z35d9rPp1ga4S2x06jrXTPRpJacnVnkudITaNWbnCHoRB5?=
 =?us-ascii?Q?lV+/sMy16zcY/JMAXlrwL+RuCwvK6OWc9DNqkT+b1yei0DzFGNV/C0dvlu8F?=
 =?us-ascii?Q?Z7cJNhioSW0MjO40vUU/P2vhL1HidvvsqylOlBFqA5CDvOVEtLeTyBzaFuLz?=
 =?us-ascii?Q?KaxIhpT3CP+d8R2/+5Y+TA4TnosM5kUrLeAgLl2Hpe6L/aTlvkOP8eaMYRrF?=
 =?us-ascii?Q?EC7g2yHY40FZtWqY2e1eBGdn/zlWhc4TRnHOEpocF1gpOC7ryzUA19swXRMa?=
 =?us-ascii?Q?4+jcs0mxCikkDxAZkY7JzcTOLCfScbwNdWX3euQcds9aE/xjeUf5omiJcdDu?=
 =?us-ascii?Q?b9SZr6xlnhKjCAqylgb3YJ0xbF7xZhhMrP5T2WttNPKrd0ubr05Mc5gbKMwK?=
 =?us-ascii?Q?5iRTxX4TeHpPI7HY7Y9FFViBpN3wDIypiw5KlWl/s/ZGF5OBimlfB3M54bfX?=
 =?us-ascii?Q?yA/H4rw1U+fMVIsIuW0SzV0obz+WwLA9vXshY0gfSQ+/ixo8WesSmgNAPtQg?=
 =?us-ascii?Q?2MluT8OlAZ2NFdjeLsWcs3skc1H7EAZ21Z7NO8u2f78cLH4XWtOfi43FUhVH?=
 =?us-ascii?Q?s0oNvaj05Qjp+fMhTbG0daO924Gt8UAZeRQHSUB1Ahr/PKmU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c623c51-2be7-4973-5f45-08df50590f6f
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:45:55.2495
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZZIiGGk+nvUyqpCRQO9lVnBTtuyEYBN0R8/8Qy7ia/dpBoKoWL44ttruqEZ7JOzUGpxQnSHhapuyjdJZsSw6iA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB803698

On Mon, Nov 30, 2026 at 08:55:51PM -0500, Willem de Bruijn wrote:
> From: Chris Mason <mason@kernel.org>
> 
> With more than net.ipv6.route.gc_thresh cached routes, CPUs that
> allocate an IPv6 route while the route garbage collector runs can stall
> for as many gc runs as there are CPUs waiting, with bottom halves
> disabled.
> 
> While more than net.ipv6.route.gc_thresh cached routes exist,
> dst_alloc() calls ip6_dst_gc(), which starts a gc run, fib6_run_gc(),
> unless the last one ended less than gc_min_interval ago. A gc run holds
> fib6_gc_lock with bottom halves disabled, and sets ip6_rt_last_gc, the
> time at which the last gc run ended, only at its end. But ip6_dst_gc()
> tests ip6_rt_last_gc before it takes the lock, so each CPU that passes
> the test during a gc run spins for the lock and then starts a gc run of
> its own.
> 
> Commit 2ac3ac8f86f2 ("ipv6: prevent fib6_run_gc() contention") in v3.11
> fixed this contention, which it reported as soft lockups on a
> high-traffic router with many processors, by having ip6_dst_gc() only
> try the lock unless the number of entries exceeded max_size. Commit
> 14956643550f ("ipv6: slight optimization in ip6_dst_gc") in v3.16 made
> ip6_dst_gc() wait for the lock again in all cases, on the premise that
> the number of entries always exceeds max_size at that point. That does
> not hold once gc_min_interval has passed since the last gc run.
> 
> The fix used here is to give ip6_dst_gc() a variant of fib6_run_gc(),
> fib6_try_run_gc(), which returns at once if another CPU holds
> fib6_gc_lock, and repeats the test of ip6_rt_last_gc under the lock.
> 
> Found and fixed with an LLM; reproduced on an unmodified kernel with an
> LLM-generated reproducer in a 16-CPU KVM guest. Verified with the
> reproducer and IPv6 route selftests (fib_tests.sh, fib_nexthops.sh).
> 
> Fixes: 14956643550f ("ipv6: slight optimization in ip6_dst_gc")
> Cc: <stable@vger.kernel.org> # 6.18.x: 12eddc685744: ipv6: annotate data-races around sysctl.ip6_rt_gc_interval
> Cc: <stable@vger.kernel.org> # 6.18.x
> Signed-off-by: Chris Mason <mason@kernel.org>
> [willemb: add lockdep_assert_held() and WRITE_ONCE() on ip6_rt_last_gc,
>  expand commit message]
> Signed-off-by: Willem de Bruijn <willemb@google.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
