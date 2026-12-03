Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331697;
	b=dSdwMq4OgxVQA/kCIfh0ACv/42qTOLJO0GJxR9I7OdqWvm0crzq+yYp8P+emCp4cRnjO
	 js198CFoPfdoRgKWvt9iMnpQPPmi0GyW4fKCKwBK2a7bHY39ZzcWPIC5iVj6Cw3CgfZMs
	 ncZz0qCmlcmgVkiSUvpSBqcvoScvaLf/mra8eRe9LemvvKiyEtGzB8BKrddbD1Hjv1qFv
	 ERrowG6yVKEIxMyoNxOgZDrPnE2hgdysMIYZW6/jUhQjPhiqrdZFGdLhHT0zf+rGMA6Th
	 6Fq3cosuxAGQajvOUKkYp/ny83bYRv3tq05skfI/X0AA/ww/JZeMnOzxmf/Roxs74Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331697;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=fcq5K/bmRzKHRUSkxeVOArnPWqxmTtgW0H0jZMJpyIc=;
	b=pBMBJ9bb81bG+1X49PxjkbW3gL3jFvseZJiaOp9EP2+LNKGIMxY+r1MOYxismUBCIa9y
	 HNh87+AELKrZetAWjUkO6xCfhDR1PsHe0p86yMHAuhFsEQTVMWhMu5Z1YKNLgKRowg/Nb
	 tvfJ8P7f/9vkOaLGhPRiSC5lCbjXawCfFi1g/8VM23YPKYUfdwUT/x4d4eSuQzsuouuMX
	 0bVMEDryZbaDd98FSL3L4Fx6VEWhj22CsKziUKTY2MJlwoa7kZgRwhSza9PvXBk/XbsE0
	 l/H+q/DoO2vw5KtDDjaWxZuZxzpPR5TeckTKpMOTKbeRxs5F32FUhJbakC1z+sEDZ7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gVhdRBjd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C55606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 21:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gVhdRBjd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796331696; x=1827867696;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=fcq5K/bmRzKHRUSkxeVOArnPWqxmTtgW0H0jZMJpyIc=;
  b=gVhdRBjdY5C6G2GgW3257OV3ucGYbMX7IX+d3hM3fhJ1SCPvEVZIZzyP
   LOGqLSh9PQTPaU/Dfxu1Yc/BkHufNNjQTLkVSkuDcONLdzUg5yggNzBws
   ebu1wUTg6lwvMs0UAdtZ/Bq+gwmkasAclGJOVxeh2Wgc/471TTv0A6+my
   WyuGyHoBTnSKBM/yE/50Jtlef9Ozc7v8PMlZBC1Hz8pTwGEg1jgNNzaJC
   ZXWJycroV+99AHkWdwRHh+3wR+xXjftgP3VQ4c6pGkbefJhXXI1+6UbJD
   x21ZZq+dMTzcxaz1hFcYlt9CZgYp1RpE2BG/M9lx9AaP/49cOik1fEJ8f
   g==;
X-CSE-ConnectionGUID: qaFjz9anQtKvQpNfZ/rolA==
X-CSE-MsgGUID: I0TaFRm6TUmD3LNkWo+WGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5243028"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5243028"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:01:36 -0800
X-CSE-ConnectionGUID: Qj5Qlu+FSQKxccqvcjB8sg==
X-CSE-MsgGUID: lOr9/3kTTgSYIChUtvGZ2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14480586"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:01:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:01:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:01:35 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.49) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:01:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tFU+F7TjfhDdqmWnOhxiaCc1AY3UMHRAj8WXDN4AAIZ03mbdS+hgPXUtsJBfVYKm6LYPNEvQUDaHNNiQQAeWAKeVHeaKebw7NuAhIjK0I6U/lEQrqXLeou0d3+gq5/n0YTS0ozeQiQy3XErTtdUKbiZu+MIpiWtoLt4s+W+lQ8MO/AAdupFKMg5KU6m5IUmMrmdXVLil0bKFBzQ0YSFVpyevVb94zsVCQ1lBNYcuYvgZ5x52WIxyWfHy/YoiiSG0GGJcGkgv0zme4qHEjSY0CL3VmXXSKowk7ZyWHgpujTmrlQVzvHdLtg5skik6KglrM0UthV8t1ykHHEvkmKg3rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fcq5K/bmRzKHRUSkxeVOArnPWqxmTtgW0H0jZMJpyIc=;
 b=MOGpsYN39oRYhn7RN4EXjjscjv3+NA94JW1txOUW182r7CJHO+E0bWOXwauHzuSve7GXaDdzqPmYZM8KT6TMGxL5qS9kjnFwEmiRzLqOcSearD2F+nVHlpwvUSLaRjjnaBcPjOpIgzpOPeVTZR41YNCtjKJIIuLOJbkyFPQsZS3QVGkd/0Mo/q3xSvGQq73I/i5a90wnMorBXFaXkk0csRN218N9jThSdvGnK5mk8a0+tMGhuJXd/wiM27iqWrJFr9nAdmznX8Y4zqQ27RZL99daPSEcMgZAR2O5m633U6bQDhGrHn++7vw4XYxpgpVO63TSubugZTQBp/7XcN7qCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f27) by SJ1PR11MB6180.namprd11.prod.outlook.com
 (2603:10b6:a03:459::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:01:22 +0000
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::d84d:b037:fcda:b7d3]) by DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::d84d:b037:fcda:b7d3%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 21:01:20 +0000
Message-ID: <1ec43951-e7b0-4168-aa46-f8cd14396cd3@intel.com>
Date: Thu, 3 Dec 2026 22:01:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling
 acpi_bus_init_power() early"
To: Sasha Levin <sashal@kernel.org>, <stable@vger.kernel.org>
CC: <regressions@lists.linux.dev>, Mark H Weaver <mhw@netris.org>
References: <874icvjqzl.fsf@netris.org>
 <2026-12-03-1-daily-reply-0008@kernel.org>
Content-Language: en-US
From: "Wysocki, Rafael J" <rafael.j.wysocki@intel.com>
In-Reply-To: <2026-12-03-1-daily-reply-0008@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0042.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34d::6) To DM3PPF63A6024A9.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f27)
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
X-MS-TrafficTypeDiagnostic: DM3PPF63A6024A9:EE_|SJ1PR11MB6180:EE_
X-MS-Office365-Filtering-Correlation-Id: 3092b2f1-00ee-4eae-501d-08df518094d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: D7C1Z5X+3LQn86ozGI+czpD6irGfHxuuN8rem5xIrdso+mUVCgX/b6RNcUGdm0yBofg26Z4z0B9szfTK53fPxYpWRR5Ydeb0rFpmWTw68yEeiacD4ZbPg/HsmsNSxPlPYHtJRP0QulXrk0I8HKFR9ByNpBqRehU+fL24hIaQ8A8GKAtHRKTOXtdposmBA7llK5o24hqZmZcA8h6jviiY3l0A+Qa6TeZSEeMB3zxK1TgtzrJi0noiiPt86HFoKislGelW2JyRzeptogCTXDbAk5Qk0Ap8fob8xvCBw6a3jeqzkehbPvWnQHSpjNrkFjFBJqzPDIkupu+6gMDNBGqwrO4pZMayrVHx966C/+g6MW/BoBnuxY7BNBV1G1YnnujLYkBrvgPYsxHd8qKQHkdHy3htnzBlEwIZwhY+oGUFb8mn3ARi5xIvzBXMmwNvnCwCRjP1V+lcqspJoUs3plmEbzycjhJn/mr5x8QgNnW1/6wbJ/Dcy8EtG6HIZAJVz9L+76he4mjSjymFIGeVUPRGnh6rux7bRWpnm7z43p7l8VNLvFbzFJbnqvECtKcVPoh4EiYMje2VamPSDk2amPi7feP/OjRmid4sSLcdKyrCvpliV+TOhYTJhbmOIzaCtlVK/q9yr6/FpcoaySeIQsSpWNiCi+cE0fifO/ks3Fpb/os=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF63A6024A9.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWMrNnhzcUdqOEVlYkZZeE55ejBGUDNqM21NY2dVdnhqaGFwTlpLUnFWOThn?=
 =?utf-8?B?WWlrN3d4WnpkRm1VVWFta1F3eG9Td2thY3c0cmpIK3NNNzBiRm9YMU41RGNE?=
 =?utf-8?B?SnZvakNUZXk5YzhvWllJVkZ6U0xWUThDdjFjKzNZRCt6MWNkMzRuYkVwYjl0?=
 =?utf-8?B?TzhKR2Y1SXFRN0p4ZFFRdDc1NnRNV0ViMnhyQ05vaUhOWkdNS2hibDlNNXFT?=
 =?utf-8?B?NHF3WDB0amZ1eGdGU2JFbnZmVHUyQjM2ckhZR1huWWtoOGhCSHV4amI4MHEw?=
 =?utf-8?B?aytBL3RFbDlvSnRLcDlUVXRlU25PVFlSR3p3RloxcU1ybkl2R2xvUjlrYkto?=
 =?utf-8?B?TXAvcThuTTdQRFlTdENLaWhGSk1KUWZQMXhMVzRzWjhKcEZlZkhRMkEyMFZx?=
 =?utf-8?B?dWhaK3hTc2N0MGtOZktFeXJhdE9sbm9iRDFEWU82cjh4N2RiVUtMN0FKM2RV?=
 =?utf-8?B?aGZkelhWQXJRK3FIZ1AzODdUeU41cDZ4bjN0WVdzRHNPcEcyb1phczV6dGJI?=
 =?utf-8?B?ZWRobnJJdUdMc1hYbzhJUi9ScVZYNDVUQ3MzYWpzMjNYR25saVg5QWZ0Tk1k?=
 =?utf-8?B?azZXRmJQS29zSkF0eHkyYXNXOGtiUWdNM1BoRi85NWlkcEwzVzhUc0U5ZlRi?=
 =?utf-8?B?RlZMY0FHRzh0eTVLQ1ZZRG92Sk9UZEJyN09WZUkzZERZVW5ZREhIVm9zZlNl?=
 =?utf-8?B?ZVZTK213UWIwTzlOVFEwdTBDbG44Z21qNEEwdFl5ZERSUCsxalZaRmptODVD?=
 =?utf-8?B?R2FlZitFTDgyaGxtTDgxNmI2dm9hSGVxWTZGcTlIV1BEcDJEdndmb0MzRUc0?=
 =?utf-8?B?L1diMFpnZnNOUWdUQ2VRbWhsd09pMVE3QVVLNWU5bEdhRXNjUWZsczFzbUdM?=
 =?utf-8?B?a2liaTJHWThpdjBkY3A2TXR3RlNadnNITkkvcHo4WlZoL0JHNVo4QkMyZDEx?=
 =?utf-8?B?b0F4NFZWcmZzd2VYOVduaFVLQXRhMDZVZEp1ZDc1ZHZYSnhkY3BYdXZaTmti?=
 =?utf-8?B?T0FMSGVUbjFvdEFQR0dLck1GQmRLdWVmQ2ZLeXgwUHdnQkYwVzJrU0p4S3dY?=
 =?utf-8?B?YUIrQUlxMG4yZlYvQUJta2pHbGpROHJVeUYxM0VUSUJPck45U25Fb2J6MVZZ?=
 =?utf-8?B?OTNpZWhjeU53Q1lTdFQzdFBSekYvNnAyZWJuOWNZMjFGaHBoTmx3NklUR2pv?=
 =?utf-8?B?ZUJXd1FLY1BpUTFRT0JROGJycGtrWkNpZkovSGNOVTJBZWttWEdvMjFLRjBO?=
 =?utf-8?B?VUx3WnlhZ3RsVDRtd3k1cklkM2FJMng2R2FIcXlyOThsWEVhNWd5M1c1bDAw?=
 =?utf-8?B?MC8yK1crSWRrVUVXcGhZeWZlQnFvVWhMQ1h6YVlFRjlIWk5vMUJsTmhmOXNw?=
 =?utf-8?B?NmhjYUQ4MFFRNUtmSzQxdlhJSXgzRXV6MWVaUkJjL29ONGVqQWRHQlF3ankw?=
 =?utf-8?B?dnYwYk4yaGxSTjVXZ0JSaXZPcFlZdXBLWVNtTHI4VnRRMGhROG5zbmJFMXBw?=
 =?utf-8?B?eFI5WUh1U2NUVTF1bGhrTzhBY1JsQjlpV09XY0ZLT3RXcVpvWVhZLytqemEy?=
 =?utf-8?B?WVlsQVUzWnRjSEd4cHFLZzVXM1ptVXp3QmRLQS9DejBNWXpwSWVnVXFwV1Zt?=
 =?utf-8?B?TjFkVTdrTTJRMWNOSnhubDNjbGk1Tk9lWmN1Q09xMDFtcVhWdDZVQzB4aGxE?=
 =?utf-8?B?KzBLeHBmUStVTEZXbGU0Q3BsVFVicHVobWhNWE1zME1idmdqRC8xa0F0dVBP?=
 =?utf-8?B?dy9nWWNTM1ZWdUMrRnJ3TGU0WU01OVViZUQxUlV1dG54SHdJOHZRbk94ODZE?=
 =?utf-8?B?UlFZcDhXaytTY3h0QmhsMXlrZnF1RXgzK1lpdTQ5djc2MTFMODZFcG9ZeTZL?=
 =?utf-8?B?VHduQWJMWXVoV1lXU2ZwekdNWVRyMzRwak1mVHpIUEJOYlpvN3lsSlFlSVFx?=
 =?utf-8?B?Q0pXUHZFVGd3ZzA5UEFKVkN1Mkp5dDVRVXhncXczZFNzNDQ2K1BLQm9Sdk4z?=
 =?utf-8?B?c0hZa2MxV0hPNSsxSlllTXV4L0hyYTJ6WTlRMHk1RjhkY0w5MDdJbVU5M05n?=
 =?utf-8?B?SHhuWld5R2MzdEU3Z0ZqWlN4SEpLTFk3ZFRSczROdDcyaWlUZkJyRFZFWlFt?=
 =?utf-8?B?amoyUEdoNmpxMTlISHZWWUswVEUycW52SmUwR1Y0R1lXeCs0QXhRV2dTTitu?=
 =?utf-8?B?UzArSlhKMk1JYzRwc2ZVWGdDc2dZdGxmdVVOZzdXbDJidmZaaGtyZVBvZTlT?=
 =?utf-8?B?UHE4VUJVanhaTmNNa0dJYnhka2dRVVNWNGx0dnkyUzEyNjNuYnoycXdLbFJC?=
 =?utf-8?B?UEtGK1JVVEcyenNxOXJ4WmFpTVFnbE9LL2dZL0J5cTZLL1EvNGFqa2p5NktY?=
 =?utf-8?Q?tpfic+XuPAtatLLQ=3D?=
X-Exchange-RoutingPolicyChecked: kJyieDJbbRNQU5dkuI1fEfN+JsHH81BDgt65X6hayOnFd6E+Yrh7ypkVa99FVMck8eax1rxoHcW0j6P85vQam3QQVZdEr4nntKfRSnB0KdQlEfubR64Wq4hykrRukfaZtFt3BKJKn/NdI5ejlDCtfTbF0LsG2c2GQRPzK3eI+iP1A5L3zMPTKFjXnaR1FlFbC13UZESQAkytM7RTpQZGDU7qK64n1GcL+5bOiu80VeLmnrN2R2djCBbBuBxh81PYOm4l8/V9vXoDaIV31TZr+Y6oTJVEBAyPOIVUZcBn/VbtxI4YJThItBQzlwcXHn2o47Z77ZxzYjLc+8K28TH/HA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3092b2f1-00ee-4eae-501d-08df518094d6
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF63A6024A9.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:01:20.7822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BXB2sJ/P/Qmu3fasSVJTmHaIbIb6h86ga56XbwNoo8tOaCZxTT90wIUx1w/XhtsNvFfUhzUSMPK6k+rYajSth700vMX4FTzAQQQaT8zeIqs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6180
X-OriginatorOrg: intel.com

On 12/3/2026 2:47 PM, Sasha Levin wrote:
>> Git bisect between v6.12.118 and v6.12.119 indicates commit 4c20b872f666
>> "ACPI: scan: Stop calling acpi_bus_init_power() early" as the first bad
>> commit.  Reverting that commit on top of v6.12.119 or v6.12.120 fixes
>> the problem.
> b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent
> devices") fixes that commit and is queued for the next 6.12.y release.
> Could you test v6.12.120 with that fix applied, and current mainline as
> well?
>
> Rafael, does this need anything beyond that fix?

I'm not aware of any other issues related to "ACPI: scan: Stop calling 
acpi_bus_init_power() early".

