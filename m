Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659396;
	b=Sv90TJr/PqaoXQL3xgkeK3q+Gif0kHKawoC9iS9KGgGvt/PlVmd7uaS8WFoXx2OHF21w
	 zRv5rCCl0v5sJqhhoKVGP2IMXQEYSjrlhBwAkzziuw4CgfcadYRn61g8a4a7JIZgN4a6o
	 28rwsL7IB6ntTmpK066h4jAuCs+ogB6zraD9IJz8tgVLnbhjTi9weLjJPcvcNGvdlgKk+
	 6m5u0cbJumvk7F/2khESXf/r6cvfzWSiP+GUldWl9qlcitFPmj75jQhPVduSgR0JYVFl1
	 Q8jhbiwKzLCYY61lK5JqmyoXRLeoGzllv8ZxCExEWMq7io0laQfMVixF/tD+5PRYtFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659396;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=DhmpGFGpSg81bsZV6gAkDCaHcZCynyCnYG6hBcLBbCs=;
	b=3pu8QtQlTNcysgNcEAWyEeBwwTvWoxTKoT+0tgH6e8Bxq7aS8f8Lt5vg+O2IONWRN27Z
	 Lr8ppVPfcro4j6KPzqT2uP3GIPnzggJvPAp14TzjIod/wX/erpDGs2o0bln6aErXLx56X
	 xg5oFmFF3OFKH7tL4gqknO6EKgo3XuBeoed/l3CcleKuLxgYJ1XBLed03psA3xqTVhCeO
	 QeIN3MRKOh6qcp1jJS9NLiiTrbAIRBnn+OZOJiptsQofwOfl4RwKNovTeCmSBGEBos8OL
	 RORILcMPigtpd6cP74Z5ho5TWd9HXOJd4bYBOIEKA85sCVoOLFQwvG1xSm9c5YUeDow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rwbdEa4w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.54
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012054.outbound.protection.outlook.com [52.101.43.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABC9606A31D;
	Mon,  7 Dec 2026 16:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rwbdEa4w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C5LPjOi/RlX66Kp0f29rj6PX6Ld8Pj9a5o1jqb4Iuyw3GcCRGrdXdoYXnRmvOrAVBVZFTFy3cNVjtcLjeC5U+aMeT23gj1TJ/1bgs/uqkxKn/XKcXe1Am8g6cxFw+Qd47NQNHNjDN0o4poKJHWStn2EkaXthHRLCqBnncdnU5QmM6395slnaUjClO1+QMYRzcwcgFhO3ktBEW6UHpA4Fuz2KC9BhI2+KCpQdR3Y6tWDWF3/3RtnZwHOLPQupSfZHcoufcbN2ydDPmssZuQe5kDkzfEo+MJwTDAG1mkPVYyZxOtHKhJi5UwndN6dPLEnaGYL8BbKFkw5rWj4DR1x+Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DhmpGFGpSg81bsZV6gAkDCaHcZCynyCnYG6hBcLBbCs=;
 b=GKFqAO7OY/cJmEiIh4I7/kcUo4eAGYZ7KuURJNAiDeJb+PaT7KsrES1U+EclUqAhzodzEoSAW3zVItj3oKmjLrKOdCGqLkxC6tQzN5jQryaTiLKx9Hix5luSNy+ODfDZ4yNcfrqXYdy3hmMdfUjnB/oTeiBN7gt+tMFExuRd3g5uWR0lhGHRaYP+jw4IZyXhPtiquLLE90OEve8zBHSAXjKddW5SA71MdPysb1Hy0qL6V4JKuP/+VG9pXd0PFR2oEgwma5BBTqYgsiS0nBuRCSS2ZqJsMXZUDH9MilX/rvmdggEiXnyqbQZnOTboRGUzo4ffBJDVkdk/eMH3GZM1pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DhmpGFGpSg81bsZV6gAkDCaHcZCynyCnYG6hBcLBbCs=;
 b=rwbdEa4wLHwF4hZYpzl/5oSmvxv6XJzt1miI3RDLphd/lZnwvswnqFvYdZGtmIeYenJli8nbV1T4LXrWLQqwZ4IoTrwP/73JRz8QSUkL+PzWlsy8zVpT7JzLdZFxZgxqJELwdAeNct4m32qWKhX0jrrgnVahu/5EnOnED8NSW8xEIXNZLtofrKlMNNW6N1Yi/iLNHLSZ5kA08uKPErFy6aKt2ECvhQunj7t59BU+U1p/rlyxatnNwM//18ry1j4ZctBWMW7Ugk3mj1vKcDcrp5EBHyOug0+04f+wzvMLbjOAuuV1w7mSxWW21qN2TeM9JpsRickrvmhha0WQjUfFlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS8PR12MB949492.namprd12.prod.outlook.com (2603:10b6:8:449::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:03:06 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:03:06 +0000
From: Ido Schimmel <idosch@nvidia.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	dsahern@kernel.org,
	horms@kernel.org,
	kuniyu@google.com,
	ozgunkultekin@gmail.com,
	Ido Schimmel <idosch@nvidia.com>,
	stable@vger.kernel.org
Subject: [PATCH net] ipv6: Do not insert a route whose nexthop device left the netns
Date: Mon,  7 Dec 2026 18:01:21 +0200
Message-ID: <20261207160121.679151-1-idosch@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS8PR12MB949492:EE_
X-MS-Office365-Filtering-Correlation-Id: 54e5b3b2-fc02-44ed-1b84-08df547b9497
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|5023799004|11063799006|6133799003|261009223027099003|261021121427099003|3023799007|18002099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	r++XMESWIUlezTepworm5jPuM5BjPru8LBCmL7zS4JGa0vtcVGmNytKr4L8T6Knl53ZlXBPLwa05pMLC9yFJHW4sLJXzlCRWXGqRn/LWEqCJFI4qhqR1gzYo4ra80wPZpT4+2nX6v+ph+VVctNdDb3RtiXeug/57Ib80/chlcwZ3hpCZtGWVVwCnZap/GP9vQzDc3ZWVNWgr56i2XGn+c/Pv7RcKioBaHMl0EYEZ5uH0H3kC3fvIDEsc+LaY2ZOKlt8wn1oeNfM8BOIHVkK44iRJWxgFZ2A4IjrGmORSXeVXNVV9fdqMOoMslj662m1HvkZHIzKh5mz/kiFVGtnUwe8XOkrw98y+fQ3KeMWtVKN6jP66ZWxIT2EWzi/eLx0n6cn63/YEaPEsavRyFz1P7+Xvsf2Aw9GCIg2iXJKHQWPaCfRKcaaWjIQFXIWcedyjbL5Nsc+WpPkLnyF6G5D/8smjVwGeWPimOVs1YM6S/sYDyS4zb2ZxO20c6ueF3bMPqmgI1+kxpcNLDP4v3xDD92Ky/qttMo1TpwEV+BfgY9NuICfQuIvrFDcfSNGSSgIbrn7s+7OAU096uNX4j6dZMSLUFl6Sm61ezBgmRSHACp4b4frmgHBupeQdFVhUYXtg3ODxwAVSXm4GIT83B0QvPdHTFwtifmTCvL5TFu9eaxQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(3023799007)(18002099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eVdrSVJFQ2JGblAzbHo3RUZ6YlV1WE0wcWEyWUN4RmRBOFNKaSswVjBVdjgr?=
 =?utf-8?B?ZFBMeHh1MWdXSWt1ck9EU082cVdLSVRBZmpWdld1OGtmQmFWVWc4L295aUZD?=
 =?utf-8?B?UlNaWThHYmovWW9FQ0pkN2dRbDZTVmlHOGZLb0RweUpDcnJobXdPblJScVc2?=
 =?utf-8?B?QUxYbTRvbHdTbDhpYUpORHBtcEVLZDNuUWdiZnRoNVFiSTlsRTYwNVlvZVlp?=
 =?utf-8?B?dWpsY1lSZUZYR0xibkwxazlteUQ2TW83TXdlTnNqKzJhYWdXcTRxaGtmM3FP?=
 =?utf-8?B?WmFLV3NvQkpjb01JTUNyb3hyUnVyYU9HcXdaTmwyTEx2MUQzOEg2eng3N1Rj?=
 =?utf-8?B?aHNqY2RxbkxGZXBrVVVPQVRGR3R6UjRsZmRlT2xjTG1MQUJIMnBUNzFqcFRx?=
 =?utf-8?B?eFNxTmVHM2tWRGhpS3dPK2dNMmNZa3ZTZ2p0aEtRTWtnNTk2dWZOOWZ1Sk41?=
 =?utf-8?B?Rlp4WHYvQmFUQnU4RHUvUklSbEttRXBqazVpVHI2ZWVmZzNXcUxqWHRQQW11?=
 =?utf-8?B?N0s0NGJOQlhyQU1LV3p0aFVWU0l1WWNiTEswbTg2VVRhc0d2d0dhSzV5dmZU?=
 =?utf-8?B?L20xek85NllWTGgycnpQSUNHWUQ5ZllzdU5NWXN3SGlpZnk3TzJVREt2My9S?=
 =?utf-8?B?UGFyU2NabXcvaVV1QlF2cnp3Qk83VVFFcEY0bHVwamRwME9vK2g0WDJWQURr?=
 =?utf-8?B?dm9iUTdXQnBvdWJGR01tOW9QVmJYZVJiTzUvbktsYTlMQTdwZi9OL3UzR3Zn?=
 =?utf-8?B?TmZFK01yRno2VndPZGE2TFZnWmV1cDdsZ1BqbDBGT1hBRWlFS2xMTk9HU2Zm?=
 =?utf-8?B?VmdVL2FGZTVOc0IwdGE2SmNlMHZPUTNnRGpNVWRRSVI5cUhUL0ZZbXJyeVcv?=
 =?utf-8?B?OFpFd0N4WnU1TkxLeW9ROWtzdjN0SFp2amRUbHZLbkpIN0NsSXo0amZoMGMv?=
 =?utf-8?B?N3lNeUc4OW8zY2lsZWtTc29yU2l0bEk4Q2g4VklmMVFFcVJSMUtGSktpZFJx?=
 =?utf-8?B?YUc1Z1JabU14VUVBaGlKNDhXeU5ic3Z6MUM2eU9kdnJ6Sko4Q0ZVZnRqWmZm?=
 =?utf-8?B?Y012Sm5aZUFwQnVMY015TGxnbC9naDJ3ZGhjNUt3YWRIYWpKckpFUnRtYkQr?=
 =?utf-8?B?WDN3cjNOd2R1NXFOS3g0VXNDZkFwbzF6TTJnTGw4TTh0S2lOWGlYc0dpeW1a?=
 =?utf-8?B?L1grRmk2OWxOeHNOM1ZBVFdaMWNJQUdLR3htYW1yUWtRdnFBZ2VNUlh0dHNo?=
 =?utf-8?B?aFJKU1ROZmhvREhtZzdoNGZGWTc0Mm5tY0M2c3FxNEZ5NUZWU0ZONldZSVhN?=
 =?utf-8?B?UGphZlkxdHdGdWNIbkF4Zk4yV2p3b09TRTYveXg4ZUh2Wng3RVRQQzlnNE5x?=
 =?utf-8?B?aWZJL1YyNk5KUW5WS05YeTVUODVncHBVRkxsRUp3NTBvUGt2Z3J1N3o0K3pU?=
 =?utf-8?B?UG0zUm9ja2w5NGhZU20vVzRpeWU0SmZCQUQrMHh1MDAzUW9pdVZOYy9SZXNt?=
 =?utf-8?B?cFdqYVNpQmdSb25TWDgxb3R1NVlQUWxZK1NDNW1PcDg1NjNmcXRSTlAzTDZT?=
 =?utf-8?B?WkNhYzZXQXg4YUNXQXVBVlZqa2QyVUZ6QkY1RUM0L0MwemVmL29obEk0QkFj?=
 =?utf-8?B?ZHVtR1pEQ3VDSzBvbEJvd3pUVWtVcGsrbkZRb1NmcjFZdkx1L25YRTBiYkFH?=
 =?utf-8?B?Y2JvbGFVSUdQaE0zblJpK01GekErWVIwbkhVRDJuRllBbVF2Q0V2R1RhQjNu?=
 =?utf-8?B?dCsyNHlEa1ZGZFA2c3VYdzhMcTBJa2hFTDdCQWEvOHVvVk8yNzk4cEQrTkpI?=
 =?utf-8?B?VGxFWTVNQ01vMlcvbTJ3Rk0xaGt3Q3dQRlM3QzFkTG9lQ1FMTUxERGNKOXJE?=
 =?utf-8?B?eWJZaUl5V254T09haW51czJSM1QxeTJsanZVb3FrV0dPazFjb1hQVTVubmx5?=
 =?utf-8?B?SG8rWlEwMjVIMWN2YVp2VlB1OXRrSjVNeDhuT3QwekQyU2QxUnJKUHNJZXlx?=
 =?utf-8?B?ajM2emx4cVU1S1ovOVI2bnVRcjY4enIrYVpNUXRtY1FQV2ZvaFRMYWxuMmZj?=
 =?utf-8?B?b1dLYVZGZWhXWWdGMmdNR3dROWRINlpwdCs1VmlPb3YwbCtIL0hlTUxIcFhC?=
 =?utf-8?B?cUhwdTZQNklBa1Btb0R2TjlBTml5OTR4ZWJSc0JBV2VGR1lNRGwyRXY1RUNk?=
 =?utf-8?B?RkFEd25uUnZoS3FnQ0lvOEhjbm90OTR5OFNmSSs2azNwaEl0US9rRnpZakx5?=
 =?utf-8?B?UnhhZGpCZUZIanFiNnRYQWhJYUNPaU10UGVnR2k4VWZLeGJoMDg4T1ZUemdU?=
 =?utf-8?Q?PegxG7Glw7ysU5pujQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54e5b3b2-fc02-44ed-1b84-08df547b9497
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:03:06.2337
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pUoXjbKpascqVfgI7vLxU7c6ecEkJlpi68+fKSSgrc6x2mj0DGwwdjLHdEKLCZGftzEXtt5/ccsoloKunswMTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB949492

Since commit 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in
inet6_rtm_newroute()."), nothing prevents the nexthop device of a route
from being moved to another netns between the time the device is looked
up and the time the route is inserted into the FIB. If the route is
inserted after __dev_change_net_namespace() flushed the routes using the
device from the old netns, the route is left in the old netns pointing
to a device in another netns.

Such a route is never flushed, so the device reference is leaked and
the route's cached dsts can be used after the device's netns is freed.
An unprivileged user can trigger a use-after-free of the freed netns
from its own network namespace [1].

Fix by checking under the table lock that the nexthop device is still
listed in the netns before inserting the route. The device is unlisted
before the routes are flushed and both the flush and the insertion take
the table lock, so either the insertion sees the device as unlisted or
the flush sees the route. Checking dev_net(dev) is not enough as it is
only updated after the routes are flushed.

Do the check in fib6_add() so that it covers all the RTNL-less callers:
RTM_NEWROUTE (single path and multipath), SIOCADDRT and anycast joins.
fib6_add() is called with BH disabled, so dev_get_by_index_rcu() can be
used without rcu_read_lock().

[1]
BUG: KASAN: slab-use-after-free in xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
Read of size 2 at addr ffff88811665af40 by task ip6rt_netns_uaf/155

CPU: 0 UID: 1000 PID: 155 Comm: ip6rt_netns_uaf [...]
Call Trace:
 <TASK>
 kasan_report (mm/kasan/report.c:595)
 xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
 xfrm_lookup_route (net/xfrm/xfrm_policy.c:3355)
 ip6_dst_lookup_flow (net/ipv6/ip6_output.c:1299)
 udpv6_sendmsg (net/ipv6/udp.c:1705)
 __sys_sendto (net/socket.c:2283)
 [...]

Allocated by task 155:
 copy_net_ns (net/core/net_namespace.c:571)
 create_new_namespaces (kernel/nsproxy.c:132)
 unshare_nsproxy_namespaces (kernel/nsproxy.c:234)
 ksys_unshare (kernel/fork.c:3321)
 [...]

Freed by task 59:
 cleanup_net (net/core/net_namespace.c:722)
 process_one_work (kernel/workqueue.c:3497)
 worker_thread (kernel/workqueue.c:3580)
 [...]

The buggy address belongs to the object at ffff88811665a240
 which belongs to the cache net_namespace of size 8320

Fixes: 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in inet6_rtm_newroute().")
Fixes: eb1ac9ff6c4a ("ipv6: anycast: Don't hold RTNL for IPV6_JOIN_ANYCAST.")
Cc: stable@vger.kernel.org
Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
---

Notes:
    Sashiko:
    
    [Severity: Medium]
    Could this membership check use xa_load() on net->dev_by_index to avoid
    a route-update scalability regression under tb6_lock?
    
    Answer:
    
    Index lookups in the XArray are internal to dev.c. The code is using the
    correct exported API. The same lookup is already performed in
    fib6_nh_init(). Moving dev_get_by_index_rcu() to the XArray can be done
    as a separate net-next change.

 net/ipv6/ip6_fib.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index c2ed54d39f9d..79490c86bb9f 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1478,6 +1478,13 @@ int fib6_add(struct fib6_node *root, struct fib6_info *rt,
 	if (!allow_create && !replace_required)
 		pr_warn("RTM_NEWROUTE with no NLM_F_CREATE or NLM_F_REPLACE\n");
 
+	if (!rt->nh &&
+	    dev_get_by_index_rcu(info->nl_net, rt->fib6_nh->fib_nh_oif) !=
+	    rt->fib6_nh->fib_nh_dev) {
+		NL_SET_ERR_MSG(extack, "Nexthop device has been removed");
+		return -ENODEV;
+	}
+
 	fn = fib6_add_1(info->nl_net, table, root,
 			&rt->fib6_dst.addr, rt->fib6_dst.plen,
 			offsetof(struct fib6_info, fib6_dst), allow_create,
-- 
2.56.1

