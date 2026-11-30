Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796078186;
	b=U118Ve7TKCnki3/SJ6s0yfuC2BwLOTJoHTiTDJbz7Z/tDJLz4UGIlreeAy4/O9pDsSNz
	 rn5oVJzQJRV96EvXwJ5QLuPGbN6K8T4r79Oql5HFKlXRtD1fUE6xyTMRhAq8AR6367y5f
	 8bnheXutTLsJIv/meOSKWLfpPUNgW5Ojb15StovLSg3i24PTIZMFJHfkCBrWnUvcCxK+B
	 7Do3mTMXxlGxzVu9lCEEDGSp7JPIruPK95g1+tYKhnEz+CMeWF0CnymH0YBU6MmPhSxg0
	 0Xw6YVrWqKiiKeC7ctLtCwHFqtAUG13LgMc1EDn/uC7qG9YSv19USf/q/7tEVrFS0/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078186;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=QPbGiPWAynF0gzydQQuS/cX3OST+5aVF1Fdv19mrNsw=;
	b=QofhmN44aoyothcPiyqeTex8PSE6riJfI/jxCfDiOvrrbRnkAXJ4UodjFuv4Zi+go3ZJ
	 MDcYSx8bJhmjuTFlzs13dlEedjxSNdjDNgyIblxiEPAIDk35CZnveHH++7kSxdV+o33kZ
	 st/7uiuQRz/LoKQi3jHQJqIcwEyiApqWrbeBBxzdmvp2oDKN2mQRikTlkT+egKfM+mOBd
	 nuX6LOeNZNdUrCPqTIn+2/yb+NYFytVLgKQIMI2M4q8iUxX7ugCrCjpAlIxW63CkZCf0N
	 0MJx1MnZX5RUSZdvzarr9885TUnR0zwtzMM/CKWLe9SZYBHZkw+oj6i5El41OM6erNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j6qxKWCh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.20
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010020.outbound.protection.outlook.com [52.101.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6343606A31A;
	Mon, 30 Nov 2026 22:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6343606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j6qxKWCh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ry9AfVdYLP65dXLksnkRm/k8OvTOf/wyB7TDXmP+m0AYkCEPH8787PtvzCS9kEGIureiMJtqEeUXHwxkGEwevGErsrMJ7KyHgzBbnP5X8LBEd8NapL/e6c+o/7GkP+vNCrdl3W+MfJZFg6i7I3ycPKCgrzFLhU47/cbPnYbvmgPyo0yR/3ErnZg8dEpZ/iQWvCGhezMFusPszr7K7n/fFXdFQJIupmMlIgR0LzoR4+FDGCkGpdoFjFT77aohlG+wI6fkwG/zWUUwuAhN9eGc16d9h4fW9juPWf9Oat5/iIXbCIvs9d26/FmQDt7byBkR2dUsv/pTLmUaBfXaw/ZldA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QPbGiPWAynF0gzydQQuS/cX3OST+5aVF1Fdv19mrNsw=;
 b=Bt50cgnzqFK6x0knAAufDIu/+/7SaMWFU0Oc0OJ+4Rj7pjVx990Ux9TnHOADYGktK3sruXkYr5TTOjjAleOF6LrvXlcoeLUMODK0YEHpy9HwTjMbbI9EmhSof3webU0HYCcwkVkL22FBTpPLngU+DJBk3CR3ZeuJcTmMGI2HJn1orZ/HfdD91nJWvJqTxe20PjEF8Zfdbb6jBK9e8xvxJiGhomFhW+5ENe+o3sGQ6gjn8KnCdUhk/1K5FtfSsmsL/Il5i2lyciXmsoC587nvpzAVSN1u4ZRUpPTtEo5wWFy6CM6475ZuP36HPvnnOOZBfzXigHkmwy0cQZFn1ryMZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QPbGiPWAynF0gzydQQuS/cX3OST+5aVF1Fdv19mrNsw=;
 b=j6qxKWChw7eJfqBv9omBAi38WPUg6x+i0kNldLLpu4921jw85K+tCIwrqGvVte+NwJOfpqFN8r1ILEg9okdwJArD0IuuU6zaAgHRjXuN+HqcR1gIGWk6Vv+qeqQ6vLX4IJ58HCc7tw+rz3sv0Xc2HIkh60CnDUlXOXzc99d/e3E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN2PR12MB3485.namprd12.prod.outlook.com (2603:10b6:208:c9::22)
 by SN7PR12MB6960.namprd12.prod.outlook.com (2603:10b6:806:260::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:36:20 +0000
Received: from MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9]) by MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9%7]) with mapi id 15.21.0639.012; Mon, 30 Nov 2026
 22:36:20 +0000
Message-ID: <c04e0e7a-7ba9-41d5-bb5d-9b75b47f13e4@amd.com>
Date: Mon, 30 Nov 2026 14:36:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/2] ionic: limit TSO segments to the minimum Tx
 ring size
To: netdev-bot+sashiko@kernel.org
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, leitao@debian.org,
 eric.joyner@amd.com, abhijit.gangurde@amd.com, stable@vger.kernel.org,
 nikhil.rao@amd.com
References: <20261117-b4-ionic-tso-max-segs-v2-2-f9792566c5d5@amd.com>
 <179528952688.3135.14288832479047375578@kernel.org>
Content-Language: en-US
From: "Rao, Nikhil" <nikhirao@amd.com>
In-Reply-To: <179528952688.3135.14288832479047375578@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0001.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::6) To MN2PR12MB3485.namprd12.prod.outlook.com
 (2603:10b6:208:c9::22)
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
X-MS-TrafficTypeDiagnostic: MN2PR12MB3485:EE_|SN7PR12MB6960:EE_
X-MS-Office365-Filtering-Correlation-Id: 356b0570-266e-449c-93d4-08df4f325b05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003|261021135927099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	aXGUAAF51CbGzzC6wSKsX8YVZGLxO7bAWk/nGtHM037pnQtKRgndtB9OzE2/LZo5orx0lPbNYCWQU/YH7yPpLH5wBW5kU34bdcNek6URIMkOQK4XSJ1AyABf55xu0BrSg7Rpy2+UAZrzUbg+iO95vAdIb05XeeSp/BlGCWA3Dov5ODjDflgQoOOzxaJYjtQk0DLFEhQ2d1w6Q5/5mfWbHlzGflAYAz1b460hjXpEO2v+g1/TFeUj0SG0r1SbDMiRISqNEOJrdEHxpSLcka+uIh7IO2w6Wz5hwf5B/LSqXBuYnOigb7qihTy6WYBcKDrAr9ckN3CnKgTp6Yoqc/l1wvmvkLbFVrZvGULo7Nif9TtB7t1mWw4GVKAwpOJQGNGOQ4WM7H/XY5lknX87+7z9F2dgyz5F3ETzMn0uCpoCN3GJ0d1+FUirYHjsnRVt5nxeYzXGpDDgHd01rWmuq4MXhz8fmPSIgpor9QdUMZOLd9O6cMDGNOO3J1Es0Bx0QKJKDSD7tzweKElgsh20t9PPzP/AU0+yKTezRph0+Q7OAaI775dAZP15TsxliKEVkl+AKGXlXzRWQBeNuntXKv7upHWGXkuiKvWewB816xHuZGZaM1Ns3LGWTt7lGsSwHxcF445qmw3tUXSniEwtxLIInsJVkibIrPVR0X+eeDYkF8o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR12MB3485.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWx2KzVzd2t2Vm53L1E2MGZPbGhLSlJVNDZMY3diZ2MyMzAxMitONFlDbmFy?=
 =?utf-8?B?MUVqOWFaY0N3TWc2YmVyWFRBS0ErT2ZyaFI4bXduNWVtQ0tUSW12VDFWT2lS?=
 =?utf-8?B?QVFsSWZpbnB4NGNOZWlJb29JQjJnVGFVVmZMa3YxZjNzRkQwdFFudnFvbUtM?=
 =?utf-8?B?aTNHLzdUNzUvRm9DT0R4QTg5RTF6ZVFQbWRWaGFpMWhSeHZYcWRJWWtJOE41?=
 =?utf-8?B?UWEyV1ZVRXpKb29xbTk2NXhzUndRM0tyRDVxS1g5Nm1QME9Vd2w0WHhDRmht?=
 =?utf-8?B?TUtuQ1lFdURwQUoyVlFFYm1hZ2xCTkRoZytkTkRyWkFRREc5NENjQVpPM0pU?=
 =?utf-8?B?aFdvaklVNkJ3NUJTaURySHJra2FGUlh1N3djbXFSWm5KYUg3UktLcml5U2NI?=
 =?utf-8?B?bEJ4SnJYTGc3SmlUVXBZU080anBQaHcrK0N3TGxTc3lwTkZSTS9MdHpZQll0?=
 =?utf-8?B?ckRSc09vZHNpazAvbFBYdEhBTFYxN2ZqcStYdHQyODB6UWRCVmJMbkFTNEt1?=
 =?utf-8?B?MVYyZ0Ewa1NyeHVjKzhDN1R2WG53Mmx1cWhVNkZPY1NsaFdJYUNhYThkZUNs?=
 =?utf-8?B?RVRDZEhuelA5SERzNVJ6UUdLbXVvSUpxb2JXTlE1RmY3Nm9rWUE2Ris5akFJ?=
 =?utf-8?B?NG42cHhyWGNVMVd3MEVTRUtKVVVpSUdURWRPc0UvUGxPS1MvdXg5MHRuaE55?=
 =?utf-8?B?ejVKT0F0LzhXM1hsRS90alRNWFVjdUlVYmorVmJpeXhYZ0dZdmdlKzJCclpJ?=
 =?utf-8?B?RFhUT1U1VFZrY2ZnZlhmTVNEb3AzVEwraTVZU1RJMUdiejVxbURwK1RaVUNs?=
 =?utf-8?B?OUlscGhia2VCVUNHQlhZK1lPTFo4N2dUeEtTWTRnN0NkblhFZCtKT1Bhcmhi?=
 =?utf-8?B?azgwYjEzMmZFcTMxMVVXSzZIbWphM0U2M1NDaGwvaWhyM0hNSDRFQXNWTmx0?=
 =?utf-8?B?YndKM3JsYkpJTUlzZnpCV1ZXamFRSXBPWTlKTXBZWlJvKzJFdGlXWGFTSmg1?=
 =?utf-8?B?aDlaZHNQUGlDYmtoMTVNNFVRcE0xbkRYVlZOdlozTFJvMXQyWFdKbFFPV290?=
 =?utf-8?B?cHp0czBQUE02K0h6am41Q3NZRjg2WXlGSUdZcjRpWXFoM3YwYldtUFh0Tnl2?=
 =?utf-8?B?TS81Y0FWQW9aSTNFNXZvQm1uTFlkNWNLZVJIQ0drKysvWHZSa3NKM2lMWGVQ?=
 =?utf-8?B?YTA3TkRPaEk5b25VcW5sUFFZUlJHMEdFR2tCMkxKVXdLdFRjdkZIeDVjZ0VR?=
 =?utf-8?B?N055aTk1WFBGSGFzRmQ5V1l2WWpOQnV2V2gweUdaQTk5SWlZaVFla0J5Y1c2?=
 =?utf-8?B?SjZiblNQUWsrZGV0bEFUc0JHWC9CTjJhWE5YZkNZZTllSFRxQUlmUHpiQ1cv?=
 =?utf-8?B?cjFLaXgvUmsrVmlVTzFxVVpWeVNackJqejRGbFJuVEJOdXRvM1d5ZjA4c2kr?=
 =?utf-8?B?bzNyYzdIbzc2eUZabUw1QXVRL2kvdXZVZ3dVSk1YUE5LOG9pQXN0QjFWcjVw?=
 =?utf-8?B?NE45RFM1UGUvMzBnQTA0MnpCTUJjZldGalhiKzJXb3k5Wmh6MHVOTjA2Rmc1?=
 =?utf-8?B?K0s2cXdXcXBUNkxvcjdiTWkxcno4a090NUhFKzNVNHgrTGRZZFUycktJREtR?=
 =?utf-8?B?eHE0OWE5UkdldzlieDhiSEFzNmdUdnNkMzRSZU5HZnpxa0xBSy9maW1aL25o?=
 =?utf-8?B?ckwzUkUvZXZ0TlhsMWd0aXBxOFlUY0xZWGJRT1V2ejkzb3dNc21pUzVrN2s0?=
 =?utf-8?B?eTlwd2EzS2ZHZDVoOEYySCtjOFdNUEYvekY5d3BLRnZEL2tlRjVpdlVNb0E2?=
 =?utf-8?B?dElQWWZha0ZKMVdpc240YWxZMW5xNWd2ai9PME5oQVRPQmE2dFgvMFNPd0VC?=
 =?utf-8?B?MWdOOHV6MEZwcnlUVndCbWxaQ1pHQzdZUjhGcUVyTlEwek1OL1U2dTZIbElR?=
 =?utf-8?B?SXQ3TXVONUdnMy9RUzYwckhoMTNlcStiMG5kOEs5NTBXSU1PdlQ4RHFyWXRQ?=
 =?utf-8?B?eUhOUUpmalpuUUd6Z3NPWW0yZnlWZ2gwZWpmY29JK2ZadTdjZ2ZVU09xUDJJ?=
 =?utf-8?B?ZFEwTFlxdFhKUmtKZjc4cDJUVDhWb3dBWG0wV3JPbXF1ZmwyU2swd1owU0x4?=
 =?utf-8?B?VHFMNDdiTU9mUEo1UStIbTM3cFk0RlhkTnRLeExjT2I2bzdJQ09hZnJTTzZD?=
 =?utf-8?B?TVhMeUc3SS9Udkx6OGc2eEIybDRTR0NqZ3RmbXJ5eXJOVkYwNVpZdTArN2dp?=
 =?utf-8?B?UFBvclJVanAxZ0pML3l3UTViUU0rcnJxN0h1NnhuTXBDV0NpOEMzYXdyMUVj?=
 =?utf-8?B?c2pvd3FFN1ZmTm5lZXBTRi9wZThXZG12R0I1R3VPRWUyTkxpYmNQUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 356b0570-266e-449c-93d4-08df4f325b05
X-MS-Exchange-CrossTenant-AuthSource: MN2PR12MB3485.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:36:20.6234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mui4BZkhmzK3PAGh2iqkMTp9kU5/7y+diQz+q7IE92gZgspACWS+5vCbLbz4y2gQiRXTpIP7gfyIuTsQfM3SPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6960


On 11/21/2026 11:32 AM, netdev-bot+sashiko@kernel.org wrote:
[...]
> Is this limit enforced on every path that reaches ionic_start_xmit()?

No, and it is not ionic specific. I reproduced both paths on net/main
with ionic:

    - AF_PACKET with PACKET_QDISC_BYPASS and PACKET_VNET_HDR, sending a
      60 KB TCP frame with a 39 byte gso_size
    - a tcx egress program that IPIP-encapsulates the same frame with
      bpf_skb_adjust_room()

In both cases the skb reaches the driver with gso_segs still 0, gets
past the gso_max_segs check, and causes a Tx timeout and queue reset.

Counting the segments of such skbs in gso_within_dev_limits() fixes
both in my test.

Jakub, do you want this fixed in the core? The first path needs
CAP_NET_RAW, the second a BPF program, and nobody has reported it, so
I'd send it to net-next unless you prefer otherwise.


> Would it make sense to ring the doorbell before returning
> NETDEV_TX_BUSY?

Yes. I reproduced it with a 128-entry ring by forcing xmit_more on a
small frame ahead of a 127-segment TSO skb: the queue stops until the
watchdog resets it. Ringing the doorbell before returning
NETDEV_TX_BUSY fixes it. It needs a near-minimum ring and the
doorbell to be deferred at that moment, so I'll send the fix to
net-next.

Thanks,
Nikhil
