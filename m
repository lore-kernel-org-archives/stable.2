Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532777;
	b=g2bL0EF8dZOV4RGZP6DzsGWMmSQR1HhXjfMmpwsLEDsuZzbjQvbM+t5CMxvcbQiwaWFC
	 yHWRNHAjbigc7aDQaFmGh8p/XYn0g67v7mlJBKWSFwm4EawdKtWkrST8F7mVcdY1Vn8uI
	 NyQaEgRu+WiLdJRrmoxp3x7OOistS0ESFng+hNhUO8/2ciaTtvJUJMcQe2XZj0GhW8FOv
	 J/gD5G3Hpn2VzjCyWf4AdJEgqFZiUCYU+LTiFhWBrqih8lw9eh1Gl+Jl3I8vQa0hDPUeF
	 JpJjgf30Ne6V/W0fndPGtFqTEzLoDtU52Cw18VqZWUw7aR8XYVscdIK1/1PF7pjgn9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532777;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=0mFm9MMo0aLo74yp/qwskErh0Y5c29gHaTidqvQZXg4=;
	b=P4bRjk3V1gz/nDtDNSYJPSMOH+wrbNoGJne0kL6/FhOVzN7q6FSTRdN+v3hCApm26c1R
	 9vHO1S70Ta9dQ0ysTdvwSAw4c4SWNWW9cK5W/0jtrA8d8qI/04RjM+bVblzFBmcv+CjLg
	 AD8Fx2CmC2iLqbSDI/YfPZMDR1UK9IYuf+in0EqU+PfD9QGRL8M9KhGRmazNvKZM9gnUM
	 V2v+nkjkXX/hG2kfPsfnniLnhXt5PnRVg29XMoht16EOhpHLwSN+ADDTjOHJEjeJCPgoL
	 o7QfIsZeQnCtzNIK9I4ANV8gh5oM+EQ5pI7fi8nLbp/gGD0OwIeGIy9COyB1yOgZ/PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=uUq4bDXm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.99
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020099.outbound.protection.outlook.com [52.101.191.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C04606A331;
	Thu, 17 Dec 2026 18:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C04606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=uUq4bDXm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xosi6+ke5+YjMrbR2uSfOs79THnt+a7SaVuV8l9njLxYc8w8QVecniVRWvSiValco3i1w1DiN5NTkVghWWNYtfMFlxPSPhSFVsOuTU+AP5omCXDYHeL/bV7f5CykrHPO93FD80oiZUXXF+AEj8uOiURAVmk1CyxfysqN1Xdx9MBFmTM8oEPeIAsi984m+mrRWnkSQE7lRJsD/+VuURMSqjQnVnJR8u+jNUnIif6BBh0W6RtmZHulP5jza1b378UTNFUDAwrjC9Y3PMhSKLEBLkD9EK6Xgso+OClExcxMtJujSaPtesx7M0LZ9KVPON6fRSUszMGKd4sDowtpj+9ucw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0mFm9MMo0aLo74yp/qwskErh0Y5c29gHaTidqvQZXg4=;
 b=QgMTe73FwGKQ1Bty4S+g8O7awuuzJVoLW3YeTZDlt64HWmH1KmtuQQMv7J2IJdstxFEZ54O14nV3BuV3exEGy6HeokpX5IlmAkPLFPyDH6qEyolK/oqdSolKbd34+JzAC1E58YOxvZH/E5ZeWbhlsD6dgnwR2SWHHRvb871p9wQlw//bqn6dQbaWI16EhijfI0wiGm90+boer0paxrT3zrUwVo33wQBidamRbscloc+RtoXvySIuPR+EK9Msy9/VYG9YbhS902s9JQmanI/LLCvANuzS52uqgzWZ2FmgnMEhpwiVMxWoQs+k7kr29Aq81QcjPXiKmR9a842mU+4x8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0mFm9MMo0aLo74yp/qwskErh0Y5c29gHaTidqvQZXg4=;
 b=uUq4bDXmb4tmAT+RscvqruJlvbpA3LzsM2LIk/uox9oqoBjC3zQzV8RF+Ou50YHRWphLt8CH2mDaxwBgRyoSDkJr0PDQ7nk/aFhpPa6g0hi3sF2RzTupPcmCUxIdO+Ggg32EaRJy5q+V59nq4ij+STT4CeG9/cHKMGwN2/c6RoR4qBWudey95IHXXFSPLO2U/NWVciMIwRCeGfX2e8IBZyNTnqWBrZViRgDfx6qf/ADTkBrOPVEPEAppZLADxI2gh+96DGJcLm9izyzwsGf5HgoEeTLPUiOMBs0H1vwTP77oZolHaVuhFciRe8f18ChARr8r/TIaprYASK0Xckbk/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT1PPF76E2509D2.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b08::551) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:39:32 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 18:39:30 +0000
Message-ID: <2befc876-9090-452c-8ab2-0844d7c29dba@efficios.com>
Date: Thu, 17 Dec 2026 13:39:29 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/8] locking/rtmutex: Do not stop the chain walk at an
 owner whose top waiter changed
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com, will@kernel.org,
 boqun@kernel.org, longman@redhat.com, rostedt@goodmis.org,
 clrkwllms@kernel.org, dvhart@infradead.org, dave@stgolabs.net,
 andrealmeid@igalia.com, shuah@kernel.org, juri.lelli@redhat.com,
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
 <20261209165638.570115-5-mathieu.desnoyers@efficios.com>
 <20261210182550.HZ-V5c4C@linutronix.de>
 <6859a50f-a66b-444c-9d3b-5c534ecb8889@efficios.com>
 <20261215155546.yHxHp2Vi@linutronix.de>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261215155546.yHxHp2Vi@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4P288CA0084.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::18) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT1PPF76E2509D2:EE_
X-MS-Office365-Filtering-Correlation-Id: 01118971-0a1c-4877-65a1-08df5c6d1647
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|4143699003|56012099006|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DJiMjPx0ox66SPRfJfUmgWx38iQyPSQf9VVfWAzGkoZCCnDeYfFM0Rlt0gkrV/Xu7uZ60+zygQmDfwFJ+bx01V2iludgSo/g/+8tJGQea+FZK+aKXtEwrHTNUtQXAV2PvRhIolXYEQ2WGoDPMzqliX/0nmNZKCboF5UUIOLyPh1ahjT+LVQILGmGFJ4hzvcXsL08yvLvT8JAEg/HoBI7pRzhC/R4jMgzOeIZAXn6L8yxB3RDVubS9KDIKYypm/arHekGEmH0M2miN5FrqVrmvfORU385uW7mPpSTs3rwK1ZQbyoTm/ZvPaWrZps1fztzj/unaWuJ3TBuBZkHkqgBq1jsIzd2HuTaqdLUqnQL/25GnpkPxsgvtzLt+kxaBJlK1DFncTxLcEMydM6sEEN5cTxcFnxQZnDPAYGRQN/xkD4cAvKMVQjryGzdEjfA0GvOQyj8R6W7ECUzag8QPcQ0qu0CVhGIg2bx2kA3dHDNFP2XZiXlszZF9uFtJXHTtw/SyvJ8DFsbV7s2adoeUcUmgPJPXlh77HwQiJ7ZO+jNKYAIMg+Of1LJpVwIeKFsO32X9NSOiIpA9H1xTMaY4IAzc6npo82m2H7kNDgsr0JNS6E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(4143699003)(56012099006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?djcxU1cyeis0YnBMTUxDRXgvKzllWEwzbmlRV01Ta0JSbTNxa3gweU91R2Yw?=
 =?utf-8?B?N2pFY1J3MXNua1lLUGMrNkFHblVjUEdsY2tQUWVuMkxwV2VuNm1sd1oraTlk?=
 =?utf-8?B?dWY3WVEva2lqVU5FUnJOWFBOZDd6d2JPQzIxcmRZM1Btd09sVUp4L1A4TzFh?=
 =?utf-8?B?ZkxlMVVlUllBNUdFRnNZbWN2MXd2aFFjMFU1T0E3b2w1aUNWa3NUR000RnJ3?=
 =?utf-8?B?WktmSmRpR25zM1VvZmU5cHNPOEpaSFRMT0FQOXIwZ204SUVCVm9HSmNqcEFD?=
 =?utf-8?B?ZUJrMjkwWDduaFBhUm4rY2pqWXZxeTdJZUlkblNUNFNEKzArSVp0LzQ3VDhx?=
 =?utf-8?B?ZVVqSFZ2SU1uNXVIdUkxYjVmWENqMGFWSFV1Z0RHVTRpbGRHMHBxdlVQVUFv?=
 =?utf-8?B?a1ZDTGJib2dtQ1FTcVVSTjlxRVdqN29XQnZPbWl1YUc4TS9yK2NTSXZkaTYv?=
 =?utf-8?B?WUN1aHJTVmFZL1dOOCttUXpwTHEvTWRIYUEyazdaNmFvOG9wdWdTYlE2R3hT?=
 =?utf-8?B?UUMxc3RIelh5RjUzWHVrazk4S3hseFI3bURBbFBOSG1BQ3hrdkNwNFhpT1BY?=
 =?utf-8?B?UU8yR29MM3QzWk9pSnhWcFVZUkFBTVlvRGN0dHdQWktRYWVZb2d4ZW1hb1Qw?=
 =?utf-8?B?UjJac2hwNGFNTjVMZ2c1dDAwRG8yTDhFWWJNb0QvMzB2ZnpDRjNFVWNndk55?=
 =?utf-8?B?blozclFEYWpDd0l4ZTlRcVNVYzVZamxQcFJoTlpFY1JXQ1NOQjNoMFBkclc5?=
 =?utf-8?B?UUZLK1RlYnRjSTBKN3l4WWlWYnZCbUFLNXpzYm1jckVlakdKNkdlWFFEZTdu?=
 =?utf-8?B?QjVFaU9MVkhreWNtaHU3TVNtYys2MG9ObTA4bjRUcEozN0xLNDNHQzFVR2lV?=
 =?utf-8?B?ZGRBMlYxVFRQYkdJMGhnOVNDTVBiOG1TYjVONisxZ3lQRjhCaGVQZ3BVNUhR?=
 =?utf-8?B?QWE3azFPdjVLeXlzMDNyT3EraUZ3bGw3S0tGNTBhRDNYOWJkRlROd0c3dCti?=
 =?utf-8?B?VmtXblRrZUVlSUNScEpHQ2dYK3pYOXFFbDVDcmY0NVFEUGlEZnFybHVyMVlv?=
 =?utf-8?B?bW5ybVlTUWUzUVIrekx0SHA0cHNrSUJXOTYyaTdQQ1Z3cHNnelBqL2VueEJm?=
 =?utf-8?B?VUtDVU03YjNZdlZMUG9hZFFXZ3NDb0NQTEpkRFBlSTlkKytyaXpRcStuSHFH?=
 =?utf-8?B?alpLRlViRW1NSFJtR1ZDSDVnOXNuTm9PNDRiQ1BkQWN1Yy8yR1BzV2VGWHEx?=
 =?utf-8?B?YzhxTHNvaTU1bjgwRzAyT2ZOVFMwblpaZFpwVUJLdlZER2pqT1d3cHF1S1ZO?=
 =?utf-8?B?TkpiRDJlMUhCM3BGWXRSVmFDbDlDQXVGUy9PMFZncllPRDhpU2F5enpoNkNs?=
 =?utf-8?B?MFhOeWZDZFNmeFNZanQ1UVJkLzdLTXdEYW15dlhiSXpkNGYvNXlTSWdqc3Zh?=
 =?utf-8?B?cFovenBDNlV3bUdqQVVxN2tCMktaMmNLWklBL3lRQTJmSkhIaFY3QnhiY0dn?=
 =?utf-8?B?VzUvWFczUlRDRlVQM00vVWcrMDRvaVo1cjkzV0RaRktYVlA1MitXZjZLQTRo?=
 =?utf-8?B?R0tGeEZ1YzRMelFqdkN3V2NqWWtLcHpTQW9aTURVMi9mandQT3pLV3dpTm96?=
 =?utf-8?B?eFNjVDJ3RWh1ZlpFdU9IYzVSUytMNHZScTZLRnhxMFUyMDlkaUhZNzh5ZG55?=
 =?utf-8?B?MmQrZUJ2R25Bd045a29iRTNnNytjM0lNYldyWTdxVXFPZTNidFBNTTRwU2hG?=
 =?utf-8?B?WGh2Y2R2UFIzZnphVVNOTm9sMTcwVEYyUERQYi80ekM4QUwvcG9wZ3hwMnVz?=
 =?utf-8?B?YTMwdkxhc0xFMFkxRkNWdUF4NzZld05GSHF0TTk5RStPa2FrQ3ZBK1hST1R5?=
 =?utf-8?B?TE1pYUQyZVZZOXM2K2pSTDMzaWhNcVE0NEEwUkZNMG1lNXFjOEZSOUNEWVNG?=
 =?utf-8?B?cU9ZUEwrRGNWVVpPWGlwMWVnUnZ5M0FNeTlhTThoRy9IWWZZbTlwVkt2WjVm?=
 =?utf-8?B?VXNCcFdxS3o4elVyL2R0TE1lWWk4OGFScC9TZEMyYVpORWptOFp6b3lCQndy?=
 =?utf-8?B?cnVNMGdrMGVrQUd2cFFIdTNqNFlEeHpkellBUm5qbUswdks2anVUcy9oeHBS?=
 =?utf-8?B?eElKdXh0OVFqUUR3ckE5NjZ4K08yZHlObEkzS0xiZmpKOCtwTjVZSGhEbHlC?=
 =?utf-8?B?eWFpa1g1WlNvY21jYzFiWlE4WUZWb2JPLzZHNWc1TDNpYi8vSWlDTW5Pb3k3?=
 =?utf-8?B?MW1FRGtSSjJ4amZyZVU0RWlCS3dwejZzSGhnMWxMeU80Q2dObktrU0FseXZS?=
 =?utf-8?B?RWhZQy92TVZBZDY5cnFLODVsc1hwN21FUXJ3WEw5ZCtGSm14Tm5aOC9MZXA3?=
 =?utf-8?Q?THHbtaLj15wmTCJyVG0PDLanEuy6qnF+Em/sn?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01118971-0a1c-4877-65a1-08df5c6d1647
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:39:30.5835
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lNZW3jEFM6ZUbO29li6kVRqUirAFSJxvBzaNGVdT4kZEV10cyysSfTPvh7h1ogLMUOvCNaihVhY7vk1kOqjwIsF5CbPwWKStSzFA6woo3i0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT1PPF76E2509D2

On 2026-12-15 10:55, Sebastian Andrzej Siewior wrote:
> Oki. I would like to preserve an optimisation here if possible which it
> looks like. A boost and an additional boost (by adding another waiter
> with a higher priority somewhere in the chain) happens more often than a
> removal. So if we can avoid a full chain walk if not needed for
> correctness that would be win.

The patch keeps that optimisation. I measured it to be sure.

I counted the steps of each walk in rt_mutex_adjust_prio_chain(), with
and without this patch. All owners were SCHED_OTHER. A chain had 2, 4,
8 or 16 owners. Each case ran 1000 times. These cases took the same
number of steps with the patch as without it:

- a waiter that boosts the whole chain;
- a second waiter of higher, equal or lower priority;
- a waiter whose priority is raised with sched_setscheduler().

The second waiter was on the first lock, on a lock in the middle, or on
another lock of an owner in the middle.

The waiters blocked with FUTEX_LOCK_PI, which walks with deadlock
detection on. Each case ran a second time with RT_MUTEX_MIN_CHAINWALK,
which rt_mutex_lock() and the PREEMPT_RT sleeping locks use. A debug
knob made FUTEX_LOCK_PI pass it. The kernel had neither PREEMPT_RT nor
CONFIG_DEBUG_RT_MUTEXES. CONFIG_DEBUG_RT_MUTEXES would turn deadlock
detection on for every walk.

In some of these cases, the removed check stopped the walk. The
rt_waiter_node_equal() check right after it now stops the walk in the
same step. With deadlock detection on, the removed check never ended a
walk. It only stopped the requeueing.

Only the cases which the patch fixes walk further. There, without the
patch, the last owners kept the old priority in every run.

The changelog of the next version will say that the
rt_waiter_node_equal() check stops the walk at the same owner.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
