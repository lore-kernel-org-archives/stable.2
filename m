Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997565;
	b=KRAcqOsh5efhY6uGDFdz49il2DguFd/TSY2oFOhAE4dVr8kr5YBNP9pzctt/RLxcJYgr
	 ig125iGaSNX27X5NXN0Slr0+RC2EBYjWMWJ/xhZuk7Pl2qocsmrdOfgxshBwe9rkJZtc/
	 RrSnFS+3uV4oLIxbVHmyy0uvJ9t3X76kY8fLka/u/vRKs41V9AMBxb+sa9a4gq8BAcUVb
	 b8c7hnqcIZTCilSqYBUycKTefTTY0GkeBbe8kzoAf0S8pEqpAQE8R/fPkHX7IFryaS3Us
	 g+25yQkKvVrTSKa0j+Lp6CYljzauySuFg1Hq9aEEAxsEynQLysbyqdjk9XkW5zXBLOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997565;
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
	bh=oBVRY0mU3PNrjhB6TCxUiKFLMuc86CC/rRYKLBWXXrc=;
	b=JrqIs6mJd+OtnMGxFa5ei27RuRGhX4k8FSY4jRjgjEtV+6pPR7UwYIYPEqIV1udeISm/
	 UfEdJ3vyNx6xpljWrcoaFb304sejkuum+USqZSbcwSTuHCM35dgyDGGjw4cobG582iTO7
	 Y/3SIWyZVkkV4U9vmvdTYNRwIVy+5add510lbupq5LVeSK6GO5Nkr0pDOWJoIJWggxxPN
	 oNApVDm/M7hpPz401Ky5toQc/wZyEEfM4MboIBi3BbEXcpePJLHaugDe8xas2Ws74MVmn
	 K4w+1mmIstJb1KzDoHISoglHN/rHJBEhc2tcH7NoQlKo9NQ8gcRzrpbKbabVcNVwOpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=fTzAZuhr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.97
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022097.outbound.protection.outlook.com [40.107.193.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF34606A31D;
	Fri, 11 Dec 2026 13:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=fTzAZuhr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SrwFSdAuXw7DeSysqZcrYYIuHI3z+4WDnUNBllyhL+TptPXHpvu0x1DgIGiVy8iKcy4ZB2TzZQmMXBWjZq0EcqdaNjFsIBqaix8ZSuonx96GoNFzCgS0fSHTKFkWh1vpF+k5NKP64WRxMnDXCynPi+E20p7gTaF4pgGZBVI1UU6Z+Bb/88fRzzG6gwej4wB7EsYQlFZZhHkWnDEAjnO5H8ISdtTIzKDgYhwEQl6zujpQb2ug7nt4pHj0TBV6D5kHy1QSAWrNsUdFCaYoOMcIzgStQcoB8HI1nHaw/QSwUhEMTAyl06eU46EysMjf70uiMllnxeijIdYMXHbEkwRDyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oBVRY0mU3PNrjhB6TCxUiKFLMuc86CC/rRYKLBWXXrc=;
 b=cl6482HMQwhFHCdTgfnOSS+6VqkKNweLx1yhsiEPYozej+nogUcJZ+ym2o5B4jE1hOcL7pYvT1uIzraTu87OsQW/BMkO7hsqGlS+IxSU3LYOTq78fOhwAWm3jR0z2Dajey1SPphDnDCxY0zti9JpFN7mzsVr46yVQOgYftfETF4SeYmASI9ehKiHDeP3hB1uIGr+H0OENQYrImgVTKV10hMh1kve2ai2Sj1/ZI5V8ge7QNMY3lQ7K4aLxwoZFyT5EpcvZGknk9QG5nWOS8doCS2z8RFIRoDbpBKRNRXjIUYkV4rlIPBZWDvA7VyRhqGzeQfA0MgBvwvr1+xBmK2ajQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oBVRY0mU3PNrjhB6TCxUiKFLMuc86CC/rRYKLBWXXrc=;
 b=fTzAZuhr2Zr7lHPvoi0TgvrLZwETaoaB2VYgi35Zh6f0iotYj/3WlNNOAG/DucNnFg4b5N2ljGFdSdPpPz+UjHrtHbvgxlswMiVgqoNQHjz1OJTxOO3GZFP+L4jiYI3UNRchxNjLWpRRAwHmdbZCUdihwhfnVAxZ2UO8BzUZItZMLpP2f8ECxYQtdeFqy3IPOwJ0vH7mMuz+4YfxWzSiq1x/rjjQn29pZLWf6MJSNj1COJgWwjmnm4s24B50NI06NyKtETXZMZ1RW+ZPijtSgdadkNH7/V363Jy1hwYLffj+BKgaKjxN7efHZQ66yo3oBNZ6/EJWLXfCN647/Onvnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQBPR01MB10859.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8f::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 13:59:20 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 13:59:20 +0000
Message-ID: <6859a50f-a66b-444c-9d3b-5c534ecb8889@efficios.com>
Date: Fri, 11 Dec 2026 08:59:19 -0500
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
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261210182550.HZ-V5c4C@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT1PR01CA0089.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2d::28) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQBPR01MB10859:EE_
X-MS-Office365-Filtering-Correlation-Id: 80516ad1-ad31-43fd-4c59-08df578ef454
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|18002099003|22082099003|261028144727099003|261022075727099003|10067099003|261009223027099003|261026121527099003|261026140227099003|261022105027099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	K+stxvmgsUCo+/kfwNHNBEEVUXKY1HQhhxtFLonpAkRMFsKp49oCjSkYRGbLzkVPjknfDR+rdCd1S0ak9TkRhA5ByT8oeCA87obqhCCtNk0SGYtkIr2P1XZzTHx5AS6SlCVqRKeRf2UYCL6KfzlhxqiC+xE/Yg2zGl7gbO6Lus6FCDfjtimWxcqW0hcx5S50h7xoOVG+T+ahyBZb3WEe6uSPSvISduiakld5YAf+h2pHicxOMmD2KlfyGqHigqY8LIauMCHve7+aIr3CxScfF96JZHrEsee9P+hx+q9XbbDgIbI6T06S1uvlciupBEdO7+r03eW5qq90VHYKV7gxSWFxqLjdRgEI/5nHQaj5lTn+98lhFRbA3E68u6VNrugwqyH16vY3N0bGdpl9Pjcd0VEc5VoCg7RvquzWJd3z21OR7rvPlbmcNPtV109yOuuzyOp9qh5EHUCZAJYnCSD+LjxFZvD9smaczc6/C3KBOb5OMLUebTmBMgXBYQmPD8aQTD8HgIn7v6EnFP2izxG5cqg8coDyrKopA/NKCLx+mfzzw9+ZsBd1uCGoIXFLwz089JO+HGAEEYtVHuWIbIZnJ220aomfBR9v3mzTlkTNDcU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(10067099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022105027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bVhaMFNmQ2ZjejFqSzVHK09MSW5JbjY3MEtUbVJPNDZOaFNKTWRESlo0cmd4?=
 =?utf-8?B?VlNVNmRLNUxSVENFVzdCckV2WG50MjU3VXpBWHNKWHVIWlpUczRuWm5CTndL?=
 =?utf-8?B?aXluWWd2di9JaStKTEJkRnFEM3dPRC9LQngxcUNvam9yWFk4ZnU4MHFWOEhp?=
 =?utf-8?B?QmJJR2lPVjRPSTlRVHRMZk9wcFJuMkUwazErRm5UYnEyOFZOOHhhT2V3Witw?=
 =?utf-8?B?ZFlETnNvamlmMFpyUnZyYk12dU9MRjV3Y2orMjVieEF0Z1g1UEtjRlVLTzJT?=
 =?utf-8?B?Y1cvUXlZcCtJem0xNTFVNWhqNjY4cENVK2prbW5ya0VOaThJdkdNQ1FNMzF3?=
 =?utf-8?B?Wlh3ZVhkRjdtSkVuaHlGMWo4TDZENGZNUVZJTzN5YUF5THU5TTdFc0M3OS90?=
 =?utf-8?B?SjQ5NmNYUGJtck5zT1dPbVhDS25NNmJmV1VTQ29BNHd1V3p6L2dmVVJGcS9I?=
 =?utf-8?B?UGRCQzRGYkFob1BjajZMMExkVHM1MkJ4bWQ3QzdSOVh4bGc5RnFpKzhoOVht?=
 =?utf-8?B?bnRqNVowUUUzUUxzeC9jelgvSG5mY2hnUXRia3pueW00NzhlRExtcmc2Z3lm?=
 =?utf-8?B?M3JFVmNXZlcrQmpZckJkRndOYm91T3IwZnQ4R0ZrTTYwNGdmK1VZcHpEbHEz?=
 =?utf-8?B?eVpXbXRFMi84OTNhVTFWYlE2NkZPUEZrK0NQeTF3SHh3OWhHU3oybzEvOCtR?=
 =?utf-8?B?WS9KU2NPanR2dXlRNGYvNjUwSmltb1E2Tm8zWVNjZWhUMXJGYkEwd2g0NkFY?=
 =?utf-8?B?QXhESnVZbzBibWNHa2JPMXVtOHFyWE9mN2Q2WVZ4bFRBUDlibmFaWE5DeDVN?=
 =?utf-8?B?WmxMaTRSeU80U1UveU9Ld0gxYjNSQ055dUZBaUx0SzdoU1dZb1E3U2Jsb3hz?=
 =?utf-8?B?c1ZuVElqN1hpa2JoUVhxUUdkVDJhRitRYlk4TFoxV25mVE9McGFWVVRlRUQx?=
 =?utf-8?B?NG1BS1l1aWZBT0g3QlA1clo0K24zeG9LdC9NVVVOeHpFcHRPYU1aNy82cmZq?=
 =?utf-8?B?ZTl6bEV5TGg1QUZJR3l5Y0x5Q3VnNE5kMVpWR05WdGFEUXg3dHp2UURyczM4?=
 =?utf-8?B?cE96bWNIQXd3Yk0rdUlPRk9uUGpHL2Zxc0FyWVZBVXNxV2FsN01Ib2UrSTJD?=
 =?utf-8?B?YkQwMGs0MnM4OTZtRUhVdlZ3ek04YVVwdGw2NGZKNmQ5Qm5WdTh3dC9wZXlP?=
 =?utf-8?B?U1pSSGxML3o2aXJUV3h4QXhYK0IxZTgwbnoxV1dXM0xwOUUwU2dHeHJORmNR?=
 =?utf-8?B?eXppNlJJbXVGWXJEbFkyZ0FrNGdsOFBKVUxqdmFxY0I3dzhUVng2MTFNMzVz?=
 =?utf-8?B?OU5YMm9FODlURGFoMVkrWldnTUhEeHBGendOTHZuVDZMUEkxWGVvT0cwSWNy?=
 =?utf-8?B?aEpnd3IyNFhERXI2eStsZmgxenJhWlc4TlpvbE9aem5laEpwYnJBcFpjc2FB?=
 =?utf-8?B?ZGp3WUtNeEoybVQxOWkvb3RKd0Jnd0hOVmMyR1dQZ3dSdWJlRHovTzZhVVhC?=
 =?utf-8?B?MWU1MVNnSmlQMlVaVUc4ekQ5a3JFTldxdkYvNVVETFl2RjZuaVZzWDhYYkJs?=
 =?utf-8?B?elZoWTMweGdDc1hBeFNXbmN0L3ROVjVtRzEyM3ZNRUpkQ2daMFNXRHU5UVV1?=
 =?utf-8?B?THFYSGducTFjUXVrblNNS1FpNmtQcVovR01qUFhwdUVYUlEyUWFLVVYxUVpG?=
 =?utf-8?B?RkE4T1U0eXREMkU5b0J6dzNSN2RsOXB4a3pob3BQS3dlRTRrTndUYWd1OXEz?=
 =?utf-8?B?TnVadmN3THRFSThHbjZRYlUxeTlZY3AvQ1JadWZLb3FYUVhkVXdrS1VtVXpG?=
 =?utf-8?B?a1ErWitCM1Z4UlJSSjRmZG51Mk5KQ29lNWJ5ZytrR1VZY1lsZUxVdXZIWGZo?=
 =?utf-8?B?ak5HSUt5ZWJod0JnM09zQ2liZlgxZVAwODFjNWtGakNueFhtZnU5QWVORG44?=
 =?utf-8?B?STB5ODJZOHhUQ25iVUtNOGVxQjY0andnenlJK1c0RURISHdxSjhramhST2Rl?=
 =?utf-8?B?TU1xdXN0M1Y4eUNQd1FsalhRRHF5Nm91b0JiY3NLc1krVEpFQUZaSC9LcE9s?=
 =?utf-8?B?K0Ywd0VGdTFtMUNBcWh0aWpBZk9ZR0dQMGd5WmF5QWpxdTR2VVROTlpCd3Uv?=
 =?utf-8?B?TVU0MnNMY0ppL1diTERHUUFZeFZIVUpvcUIrUlp2amxibktJNjRHdTM5MDhY?=
 =?utf-8?B?YVNjT3EvVmJaeGdZeDRpT2Zrd294bkkrZ3dVc0F6QnV2ekZHckZxcmhneFVC?=
 =?utf-8?B?QmU3eVB6OXRZOEczNzNsSW1ZVlBWVFY4Q2ljWnErMWNGV2E0QU9GVVA3NG94?=
 =?utf-8?B?bFdQTWFJTFQxc2dMZkNRbTJmWkxUQzVTdkpYZis5dGcrNjRWY3h3NDVWbGNX?=
 =?utf-8?Q?6bCrf98pkfQoS92DnF7TzEtWHseBKcaF6dxOU?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80516ad1-ad31-43fd-4c59-08df578ef454
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:59:20.6927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gf18B2EsmAQTx0UiVx5I4BCzcw0nTZnJhAb8aDqu2GMTLTJd4BjpoUymtfBYiMShCVbo7wL3j9Jkf159U+s+k8QBZPhcYCaENxTbpOnRTok=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR01MB10859

On 2026-12-10 13:25, Sebastian Andrzej Siewior wrote:
> On 2026-12-09 11:56:33 [-0500], Mathieu Desnoyers wrote:
[...]
>> For example, O and M are SCHED_OTHER tasks. W is a SCHED_FIFO 50 task,
>> and Z a SCHED_FIFO 20 one. At the start:
>> - O holds L2.
>> - M holds L1 and L1', and waits on L2.
>
> Why is there L1'? Is this because it is the lock M already owns?

M owns both. The same setup as a graph. A task points to the lock it
waits on, and a lock points to its owner:

    W (FIFO 50) -> L1' -> M -> L2 -> O
                          ^
                          |
    Z (FIFO 20) -> L1 ----+

The bug needs W and Z on two different locks of M. W is
the only waiter of L1', so it stays the top waiter of L1' when it drops
to SCHED_OTHER. Z on L1 is then the top pi waiter of M. So the check
stops the walk at M. If Z waited on L1' too, the requeue of W would put
Z first on L1', and the walk would go on to O.

The next version will rename L1' to L3. Its changelog will show the
setup as this graph, and say why the walk stops at M. The test comments
will show their chains the same way.

[...]
>> Then another task switches W to SCHED_OTHER. The walk from W gives M
>
> "switches" as in sched_setscheduler(). We don't have the same problem if
> M stops blocking on the lock due to a timeout and removes itself from
> the queue. Right?

Yes, sched_setscheduler() on W, as in the case top_waiter_moves
(patch 8).

Right, not in this example. If M times out, O loses its only waiter.
If W times out, remove_waiter() adjusts M itself, and the walk which it
starts at M skips the check there.

But a timeout can hit the check one owner further up the chain. This is
the chain of the new test. W and L3 have other roles there. M, O and P
are SCHED_OTHER tasks, and W waits with a timeout:

    W (FIFO 50) -> L1 -> M -> L2 -> O -> L4 -> P
                                    ^
                                    |
               Y (FIFO 30) -> L3 ---+

M, O and P run at 50. When W times out, the walk from M lowers O to 30,
the priority of Y. M is still the top waiter of L2, but Y is now the
top pi waiter of O. So the walk stops at O, and P stays at 50 instead
of 30.

The next version will add this case as top_waiter_moves_timeout. It
fails without this patch and passes with it, with and without
PREEMPT_RT. The changelog of this patch will also say that a timeout
can hit the check.

> The important part is that the priority of O and M should drop to 20.
>
>> the priority of Z, 20, and stops at M. O keeps running at 50 until it
>> releases L2.
>
> So why does it stop at M?
> It stops because it is no longer the highest one in the chain and as
> such it makes no sense to traverse further as it would make no change
> _or_ did not make change which would have to be reverted now. Therefore
> it makes no sense to continue and this is considered an optimisation. In
> this case however the priority changed and therefore we are no longer
> highest one.
> Is this the only case that causes this? I'm wondering if adding and
> removing is not effected by this, couldn't we just make the whole walk
> in this priority-change case and on every boost?

Yes, it is an optimisation. 67792e2cabad gives its reason: once the
waiter is not the top pi waiter, "there is no change at all". That
holds when the walk raises a priority. The top pi waiter of the owner
then has at least the same priority. It does not hold when the walk
lowers a priority. The new top pi waiter of the owner can then be on
another lock, like Z on L1, and the priority of the owner drops.

So adding a waiter is not affected, because it only raises priorities.
A priority change and a removal are.

The patch removes the check for all walks. The next check still stops
the walk when the waiter of the owner on the next lock already has the
priority of the owner. Where the old check was right, the priority of
the owner did not change, so the next check stops at the same owner. A
full walk would requeue at every lock, even when no priority changes.

>> It runs ahead of real-time tasks of priority 21 to 49
>> meanwhile.
>
> That last sentence is a bit odd and could be probably removed.

Agreed. The next version will drop it. What matters is that O keeps 50
when it should drop to 20.

[...]
> So the commit in Fixes: seems to have the same logic. That part  was
> reworked in commit 67792e2cabadb ("rtmutex: Avoid pointless requeueing
> in the deadlock detection chain walk") it points out it as an
> optimisation to not follow the whole lockchain if it makes no sense from
> priority point of view.

Yes. Since 23f78d4a03c5, the check stops the walk when deadlock
detection is off. 397335f004f4 ("rtmutex: Fix deadlock detector for
real") and 67792e2cabad only changed what it does when deadlock
detection is on. So the Fixes: tag stays on 23f78d4a03c5.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
