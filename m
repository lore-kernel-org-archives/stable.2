Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427856;
	b=qh/LvqPsLVQk2V58WaRFhPz/KpbFv9uXj6iRp3jdSYeizmQp+JQ7YhhtzjnyPqgPOASb
	 +ywPNm9mF6gUpuJl83kcrrNsrvA7lS7xSw2ib7gJ7f2YqLxqkcT5/U909r8QyHcKQ/H5I
	 ZYtMeKiasLCDFJYvo4x+5CT8WI4tBQ26Y9iKA4CleSDy2Iag1b4jzFW+St3AJdzjsGh4K
	 Qs6Ei4+NOqv5/sZigQFOKTdqRJ1C9gbAdiwJ/5RGE4+mc1Sn7WIePmGa0Iuw6cRp9bDlW
	 H5Q1gfcl2szS+mkFyycY7LvbNT7hBStzZykeMmcb1KDCmdn0WuGUK4qcqL95vJbNF2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427856;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=/q8mQLhjxzX5tyNqQThmDokEZ/xCOlDJTIPE3hA2AIo=;
	b=2dqdP48Jt9XkUivDRAreXZeUddGWe/XzLVic0tELA+oXAuuuFX9mRWp5tDWEbicksWTe
	 7RFnaY3ZxXyMnIa3K6dClQKQROnfNRdMnJvLqwEiIwWpCg8xzmYSH6AovVgZkmw3kb2CL
	 qEvUzrIjbFMQ7Qmv7uRJBGY8dBHBUnlYe7Kvg+rNJoyKv8QUoWQDE2118DOQs6oMR0PSz
	 n5hDe+2Ja2zL6dKXm56s6kxm0mkVSrqmJid15MySXUBukYu4YVSObR+Us6gsTmU0rOvBg
	 1WgRoFweze4kkTHVn2AWxB6iV1KcAmnuYp0QKc0c/qrzZcESHHtS12aqtVjA5GLwa3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MSZzTZW0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.53
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012053.outbound.protection.outlook.com [40.93.195.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12940606A689;
	Wed, 16 Dec 2026 13:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12940606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MSZzTZW0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wvx6X2YS4hOceGzriHG+h2cI/MHYe8M5OTbKyCJ+bUdO3dgQZbJHAYqkbZkfbIw1CAQFIWQHIwPjIGsQyZ7hksZn/h63w2HUxLADWvCEtLZ2bsbPDCdGgWVAc5U+z/IW1jIVbw3ZTfMXQk4BCK+tKou/iOUl2Fig+AzeDF8J1weQK8BHmLhC0Mv/l/WhvOntvJgzkYt8mAT4WjXqsiUjL7NVaddHvvhoIRZYxzmWIXfwBVCbvDehKB0dHyFPDhoXF1vG6hXNC94TzrBToyN7x1EAZL9yiphya0dq17JoreUd+vsA67uXgydl1A4ornN4VRbG2yu3DET6ZP23fjeDAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/q8mQLhjxzX5tyNqQThmDokEZ/xCOlDJTIPE3hA2AIo=;
 b=EEarK0QmVjs/8fepvr552dPk6CBqkEMqmTTmqbQsyC5nnrgHnZQZPYdb4wQSR+DBbp2lUyINah2WtnF/zWWVjK17supAIpJecoQyPE/C4/5Dl+POpB+1/GrocjJ6/FlCy+7dsUPcaEsUlPFymRSNlWYKeVh8w55hIoGkDh5wHTZ+oC3nS/AToe0B/YTOAfxxejie61W8t+9sO+wCkVDf2ONXFNxXf6xJZYEWsumHQOdwJCxvPyrwAtZQrNRPOMpvykW2MWiEjRxfA2ya/57sfOZjS8R4/rNzvi4IV4XqoEOpMaiYZ6YmM+DXL4bCC47oWXOw/8+0FBKfk/OVbzV0JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/q8mQLhjxzX5tyNqQThmDokEZ/xCOlDJTIPE3hA2AIo=;
 b=MSZzTZW036cfabdBjHx1Un36+zXwFPFQbooxOQ3aQNNeC+TrwCbAxZHFx/nzdyVhNbj888Ks15u4qonDDEEgE4w1Avbj5AQE4aXtPVjkp6ZnkcNXD8Lo5Nw93ML8+aj+/GYuV6POe3P/25SVUNkpR4XwKnMqab6B/6ghe7Xb+SYvBTkBYiC0vabyO8ICBtGrZf5EBkGzFFQDCEFyxdDjBGpx4wMq8XNbfWdhrNlZ25aOwVXMVr17B6NFvMhjgHV2GaFXzYruEHF5tMrlhS1Bf7o87+Sl1KvWXvrd1k6GfdfTJ3ZRrwKtvaxgMqvWl+9qAIoyG418FlvR90UpEnHr3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by IA1PR12MB6284.namprd12.prod.outlook.com (2603:10b6:208:3e4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 13:30:36 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:30:34 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gshan@redhat.com,
	elb12345@hotmail.co.uk,
	yuxiaozhang@google.com,
	michael.bommarito@gmail.com,
	kattamurivamsikrishna17@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/ncsi: validate table sizes in Get Parameters responses
Date: Wed, 16 Dec 2026 14:30:24 +0100
Message-ID: <20261216133024.834659-1-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179717027905.3136.17962750747770288452@kernel.org>
References: <20261209125650.3016989-1-aambrozewicz@nvidia.com> <179717027905.3136.17962750747770288452@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|IA1PR12MB6284:EE_
X-MS-Office365-Filtering-Correlation-Id: 46a15700-8592-4423-4bed-08df5b78c36e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|261028144727099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|11063799006|4143699003|56012099006|10067099003|18002099003|6133799003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	jHuhWJmgfrC0CSDnXnaVjE8FnNAynjflm8gG6Vj9eDZOhUynkWFDOezBz7LZUlJWsNj9oTEDSOmpWJG9xAC5ENHDCc/LsoI5jTtPk87PJ0ZDd4WW55jrLIwmLowC1g7o4/QfvkJrwsUXMEa1nD4RrtaGh3BIDjBbwK/UChVUJ/m1x+NL60t/85RfhBO4DVt+pPTG+dQSicI+nCsPfdu8Z/hPCW4NOvGv2EfTcYx20SzpraNKpzo42ft7h7bStLSxHAWvcDCc1iCZm1Rf9Vm8NY5E5Grzj7hoTrYWbWlvvDVBExSn1AIt0jOWf9w5J9wLHUmabkYKjrvxLLYCGRSA5qkHx6u7kPJK7Av8nRNloe9M+d5//wbLJY0Zp3dHF54TST5xObzbwYh5UcvjhNRBCihcw40agtCUXhth2xwNelwN8EZF+eEJwsMFlLqD1KV9RAnKarsOxH1pB9hfjVSq4IwRHlSMzXMtxA/QfdYuDMWky5T6GH+PKhXVtQlgijKGlb24I+ZG28Fn0FS3YS4N7lQThue6RICOVd8ppPVLQxrivVuwooP4KfjF8WMEYOBeGx+Hyl6s2XAggbkl/hhnFPD2csx4ldADRixwRzv9M05/TuUUNpy57sjshi56e4bhzZyaExgkqQVXoevb1pHbQ1N+iWj7sXpf15hbcnTlzZU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(10067099003)(18002099003)(6133799003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A71q5E1hELZ0y4CH2OxaTyLHsB0PTlYhLKCI0mX8zXS8g5qWrS5mY4zkY5ZV?=
 =?us-ascii?Q?G00m9KTL3Rd7kxxhc2pOSv0BlrA9o9tGNd+R95A7Cg743XcjDDD6wZV3HBW4?=
 =?us-ascii?Q?O6RHIZpfYvoU63IeBGBrTwmlVueK2N82s8clJW0nutyLsw7FHU61X/nqC9LA?=
 =?us-ascii?Q?Sfi2Md0BZyPTj2FubNOFTtMhNbRJJw4XkgHoIWN/Rn0V2Wvmb/Y3yknISJty?=
 =?us-ascii?Q?KyAQduafwVcmpCFTCONvum1wRzBPx1jLaTc32aLTFO9f+iaHyPIddtS+MMzC?=
 =?us-ascii?Q?de+ryKmezvW4+9L0sGIEYbjgZaywV4yOon90oGD4WrwGxz85Yi4K90IqnmwU?=
 =?us-ascii?Q?AqZve1eSZSlezWWUMQ1GWedmLFeV1u4XLJU/Tqb927qxNKMQ1HuxBKZ3iz4b?=
 =?us-ascii?Q?VfBnZzzpCX0y3A28Pq9GMNtz7no4wl1Ctu8Qfy938hT/tBYy7Z3+Wk7al/Ui?=
 =?us-ascii?Q?512DNXKgqEj5RiIwu2z9fXBvFxePRNeC1Anu7kfUhWrv0EJfo5PJ9rHGRDp3?=
 =?us-ascii?Q?cSFV1hmmcdxGqQ/y7Q7LPvie4M9zIgiFAYrPMuFTBbprEOpzzvw0zovxKvtT?=
 =?us-ascii?Q?7hSUZA8qd2iA/NxIJ1BJW0N1R+w1Y7Nk5sWLMHyVCDYq0TjzJCqQ0fJl9Ndp?=
 =?us-ascii?Q?2JfWdItrDWrOS7+mlYj7rNH/B+yOtBFVLag/hSuTki4xo5ci5omi4avoGa7g?=
 =?us-ascii?Q?0mjQrRxNZ5LDkGJu023JBY6DB2OiTin8sTtnaOpFGhrh9oISYrJl5b4gL5GS?=
 =?us-ascii?Q?Sqerv8uWmx6+ghbLKPlCH2p0P3Fk5f1TeuK1khSaprBFOC15zZv3AiuPS13X?=
 =?us-ascii?Q?TAFVjmtE4/kN2b70Ah2auIJywyqH4MSNMS84Fn/Q3RltOGZ0n4MzJ57Es/ci?=
 =?us-ascii?Q?eVtCvmw7v5SOsUvLYfbjNmt3DdNaXC/PioD7Yd3zhElP0V0YKYfhAq+MGJ4i?=
 =?us-ascii?Q?kXVaKgcLt4bSnaC253N3KON2zauq/QFmNhRLRLEl6puGE2aCdp+4MUEu2UZC?=
 =?us-ascii?Q?Vo6aGNT4ishvRWyc7OmLFza+IS1YsT1yjuQmtzB/Xf+rc3CrrzqXu22iD1Ce?=
 =?us-ascii?Q?gvJh60Yh53buypkVyAdFHNHx57UIaPdTFmMujZdwshCvGsmAcXHJDN+mQzJL?=
 =?us-ascii?Q?AjJNs0hPeAsJfbkakgaSRDaVl8vxrcsgGtmOU9OljmnOOViLShjSXaLV0J3x?=
 =?us-ascii?Q?LWbFgWLWMeKRhzqrmIn9VUzr38K/eBpwe9y18cmDVZgQFBIH9RFqYM3E2kes?=
 =?us-ascii?Q?T+HIJ2soQhtIyUr77mkKmlRlixZJOWNJ9eAWZOekm2V40udXoTAFZUGT6KR5?=
 =?us-ascii?Q?n3n4WAEHLRlzccGeqcgEZ/FboG50nrN9yjUzc+304ONcVJ7ZQTDZoyKBmCUX?=
 =?us-ascii?Q?V7hufKEXNhXO1FwSMmSYEOS/JWLkkpT1Ftdvf0TQl0qnPVeSmYw8TmPzus+4?=
 =?us-ascii?Q?5P5T38XKrejUFI0vimMpUiOXMrElALlrfToXZdMqpFqPHS6h0yRUhguyyBYk?=
 =?us-ascii?Q?/frKPyXGLYdG+M+fYk7blGCrjDlqGgcwva1QR0Zp/pN3fUPyXap22+STqKPt?=
 =?us-ascii?Q?l23FN/dCDEvj9nhWyyhbgQsOjoq21nMmtD/Wt0Ve04OXlGNF+zuh9Gdkweee?=
 =?us-ascii?Q?9WXOtfFsiQ7FPN23rea0xHyDXP4inmfisafLrG9mE9WyHixiCRfsmFerSjVH?=
 =?us-ascii?Q?PbXlU30DdJ9YsJYQiEToALMIiRqSYPk7Iek7N7E4i0TVBf42Km3rpsMv+wKl?=
 =?us-ascii?Q?LLCIuYDCog=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46a15700-8592-4423-4bed-08df5b78c36e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:30:34.6190
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rO8TzEsPA/Gp0t1S4H46PTYyLJaXNeeiaqCCM5SRnuQXRze/w2RlkqS/WjUyNR4l3WegwCYHuWFV0MoUMtFDPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6284


On Sun, Dec 13, 2026 at 01:57:59PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Critical] The patch caps the Get Parameters counts at the enable-flag
>   widths (8 MAC, 16 VLAN).

Real, but pre-existing: Get Capabilities stores counts up to 255
against the 64-bit bitmaps, and clear_one_vid(), set_one_vid(), the SVF
and SMA handlers and the netlink dump index by them. I plan to send a
separate fix.

> - [Medium] A short Get Parameters response is still read past its end
>   before the new check runs.

Right, ncsi_validate_rsp_pkt() reads the checksum first, as the notes
say; Yuxiao Zhang's series bounds it. In any v2 I plan to say that only
the handler's reads are bounded.

> - [Medium] net/ncsi: pskb_may_pull() called on shared skb in
>   ncsi_rsp_handler_gp()

ftgmac100, the only in-tree NC-SI driver, receives into linear skbs, so
the pull returns before __pskb_pull_tail(), and skb_might_realloc()
ignores its expand's result. Unsharing belongs in ncsi_rcv_rsp();
Yuxiao's series adds it there.

> - [Medium] net/ncsi: TOCTOU race in unlocked filter checks in
>   ncsi_rsp_handler_gp()

ftgmac100 has one NAPI instance, so its responses are handled one at a
time; the Get Capabilities handler's unlocked table update relies on
that too.

> - [High] This problem wasn't introduced by this patch, but it is the same
>   count-driven over-read the patch fixes for Get Parameters.

Yuxiao's series bounds address_count there.

Adrian
