Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797031577;
	b=BDm1iNP5ehGOQNKkvvCXg3aK95eyEr1kZc5IEqT+RDbu1Mjxp+dql80z6lJ1WuBdgabq
	 qMvrHkRk5vAazFamoPosaAAElt6VhSTtXEWPxmtVKfG89LM6FjzH8KWTnac1zEIkx2QY2
	 g5DI9TNhIU+RnvOwy0arAiUTeQG08NNLs27Q/Q9VfYeIJbU7Fvzx/MNnpic0x13759wml
	 HYFr1moidRfFY1cf31947SMwZkAxiIABl0ycpSqzNCdr5oosyUGz0pk1KWMAqqUSSzNq8
	 Hw7CNpzNqcxgRIt5iE2dkd0VU7kVzX8GiLJ0yb5mZQDnCxFQ7I64SYl7nHyRgso+lSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031577;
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
	bh=KGpIXWJUGbzbSXWNaVcL1SyS4rOfAXisOkDX9kHAOzQ=;
	b=1+sDt9BYZHtcNdkZl6P9s36R9U4oAC5o4jhogEmteZQ8rCYECcoMDuke0tfMI2O3SFMx
	 Tif4KR5wx7MfWSDG0huGBywIszpw9d3/0hrJSY8oWkMG0zNeJ243qCpvZCpCWShswCa9W
	 COWv3Kj/Prdtkx9wn/vndiuzbVjfm6aCegXMSSPV1VVq7T9v18PFitv6291Fe73+f8R8z
	 9LG4+fb3fPR+nIhBzkViuOMjTgQaGN5wJhMN45JSh+14tf7FuTJKiO94L0jAvzFMiIi+u
	 +A2B0ponWBICfOkU7u5FJxG8c/ycX9tsXZ1V4pU4eCPW8392B7Dt5E4tm0x8bhMQYtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dY5fvjjp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6591606A31A;
	Fri, 11 Dec 2026 23:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6591606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dY5fvjjp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797031576; x=1828567576;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KGpIXWJUGbzbSXWNaVcL1SyS4rOfAXisOkDX9kHAOzQ=;
  b=dY5fvjjp/aYb6Q/DdEYgnfbrwUtU5e4IVap019wPQXp6rdgbSv3CCSU3
   /h7PKvLPQW1SoAq1YZWE5SMH/EEe/nAtsg/+cBEyKHYEEJnRR1c/JcoQE
   21F7RWURwUSCWzhKkv25cJKHIuWx7tDXaP6kpT7sTFkMkayXv3YtMEEGD
   IF8hhRBRDcBqBlYlFgdocU5rI7zEn6/wqFlFUC/AtCZ4L8N8XF/KiUaaz
   k/Gn2DZmy8awdGXewxTDwotUkR4ocuc5lFvDLHIB+MFIqYIHaLpMoqEkT
   l69p/dQuf597lRLOWDrUjT0vr2MPYOFDJrfP03kMt0rKWi7EOeXA4XUIu
   A==;
X-CSE-ConnectionGUID: j00CnDGbSOCXcbtKIk8SLw==
X-CSE-MsgGUID: 2iOO5LdtSFaSlVKGa8ZMXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6086646"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6086646"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:26:16 -0800
X-CSE-ConnectionGUID: zGMJkHvLQOyj4pdpaXUEFQ==
X-CSE-MsgGUID: /h9n+vobQYq+drkARRJNPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7504030"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:26:15 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:26:15 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 15:26:15 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.71) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:26:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CS7TTSLuXFTNj4cgr78IfpZVlShv00NpwAQ1EOyhWx45XB7UI/6Am88SqvYw7r0uS2USPlYcYNHa/0VtVR/bjChwtFY55M6891Py9zSsTJxMMqmDsSHYngihRAORTid/7QKeAYO1NnFvNNWhmeQHWr15KbzMjix3F3gEUodJjBkUr0kW/c8u2g10+T8MQSFOxE6tvp56s8inoT5e9Yx1FMjCheljF3cr6oSJfzQFuwYfeo/G1Yi61tjQbd+aPgVfBUr6gPN7FlrOAk14ceqvOR5EZuA+cduKpQpL1cLgb9DMdpEChLCdc4mMA7Zhp6A6alyE5HctisVbyE1W4w+Mrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KGpIXWJUGbzbSXWNaVcL1SyS4rOfAXisOkDX9kHAOzQ=;
 b=Fwq0hfWlqFVpKN8e/Z6YGO/sTSstsblX4xPI8kioHMjhcKd5lamzPS5ryDYFNU4m1loOTqa8rX2c30eCIv7jDtberZVjsbrPBMlBbJUjfVbyUD6qyiE0tVk121ChEybAMau0+M0xPUyayDcF8Wvc5QdN6PTIRuSZOuKN++bbqZzwPQm98J0NoFTgK/mZzu9oAdAzhbocNI1Y9xqf8dJh36MR921ycZRWS1eZJa00yXKD3apZFqV4CzCWWVdSO2y2hz4CCc9fDPv0BpxeZdga1Zbjv3tUDvLScEnyIIHkkpitgkshZQ82a/T8hJZQp7jZCeel6ndUG9cQgXoW6Tje0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5) by DM3PPFE94346F35.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 11 Dec
 2026 23:26:10 +0000
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b]) by SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 23:26:10 +0000
Message-ID: <122ee5d7-3d7b-49c4-8161-2a0dcaca1ca2@intel.com>
Date: Fri, 11 Dec 2026 15:26:07 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/6] idpf: ignore Tx timestamp replies once removal
 has started
To: <netdev-bot+sashiko@kernel.org>, <anthony.l.nguyen@intel.com>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <tianxun.ng@bytedance.com>,
	<oss.patchbox@gmail.com>, <luckilystar08@gmail.com>,
	<richardcochran@gmail.com>, <milena.olech@intel.com>,
	<konstantin.ilichev@intel.com>, <stable@vger.kernel.org>,
	<Samuel.salin@intel.com>
References: <20261204194642.3048406-3-anthony.l.nguyen@intel.com>
 <179650363113.3148.2771200929909107480@kernel.org>
Content-Language: en-US
From: "Tantilov, Emil S" <emil.s.tantilov@intel.com>
In-Reply-To: <179650363113.3148.2771200929909107480@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0020.namprd03.prod.outlook.com
 (2603:10b6:303:8f::25) To SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5)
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB186312:EE_|DM3PPFE94346F35:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bae0c1d-66ab-48d5-cfcb-08df57de23c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|7416014|366016|376014|10067099003|261009221727099003|261022105027099003|261021123027099003|11063799006|56012099006|261026121527099003|261009223327099003|261102123227099003|261009223027099003|261022075727099003|261021121427099003|261009220027099003|261009221227099003|261028144727099003|5023799004|22082099003|18002099003|261026140227099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: LkQbtAcRdyvCJy5KXCSI21ZyaoB4Pm/gP8G6h+xnc2RddQF30b0HWCfd7WeCRxMMMSCtAdMiP/x/n+RrAcR7O/YEs6SVuDpevwG/GrxktM//kRmIo9uG9wTj2mX2exMGdt2YdJdPF1NNq3gTU4W41vHUyFRn8Kz4v+SyAUvkTYvtj581+9DuFpZuf7KABvn3jlO+5zoWum1psbjKJm6+ZA3roqdqxeyhR9Gx7ZbAlNYDYKioP+SSHpTQaQY26TVB/wGkWYkQfBGteha6/HzmeUeA9bomrdIz4l+aSFKZXIxzOtIMO8wvpuggJ3JQrLXWogNLkcCv9lxMUlZZN7cJ6wHcStgIXljiK8AzMwh2f59t+Z1yh5xYdABHvjDBulXHvr+piikqEWNYowr/loKCmXGN8vH8LXl3VuyB2sxsQB4uqT3OD8tJS9kMB/25m0Vv7IFoMqwYnFEJL1EX//K2P638JoBNz0qHbv39EJA2H9evJnkAvp6VUkVjBCRWm+sbmX64kpNifEOW9UkErtP3X3mbALd9IvKS0nmVt9irbAB86MKs9yiA2rzryxvvDnfwcftn3IFfmIOtOvXISpikmC7dj5RH2C35c2VJXovXpYQv1fWDcFQl8qpdCaN2bg1ejaxAmCUaYpZycBYU++B3L24zSS2Vq7PmaeY14kd8WLI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB186312.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(366016)(376014)(10067099003)(261009221727099003)(261022105027099003)(261021123027099003)(11063799006)(56012099006)(261026121527099003)(261009223327099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021121427099003)(261009220027099003)(261009221227099003)(261028144727099003)(5023799004)(22082099003)(18002099003)(261026140227099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c3JOdks3UFFZNlNEYVpVdjhZRHVFMW8yWGd3aDV6enZrb2pmV094WmNzTnlU?=
 =?utf-8?B?SnZQNjBhMlU4NnpvUzFoRGF0L1ZTOGNWT3lOcDEzREt2aFNIMnR4amVhZitN?=
 =?utf-8?B?ZHdSNFpqU2xaZFA5MVFTN1JsRlRBTDMxcXlzbS9GczJZeVBpM0wzSjB2UnNS?=
 =?utf-8?B?TEM1MEJXeFFXOWdQNDgzNjRzSDhGS2s4RnV6MmFLWHR0QzltUUJuckNPVTli?=
 =?utf-8?B?VHBocFFvR21CUkpYdUFqR3JuM3RNWGo1M2htck1KbXNwSXdzWEFCYzFLc0RS?=
 =?utf-8?B?SDVQOFo4SjNoMmVjTnZaOUt3SWRYallQcXF2RUZGbjRZY0dLZSs5YWhXR0hO?=
 =?utf-8?B?WFlKS1lPSnloK3VJUXNGc3lTSUdwOUp2cmE0dTNHOHdJd1g1aWRKYytWS0d5?=
 =?utf-8?B?S3pielFXRUZHM1VZS3ZXV1R4WS9nQWRkMDMvV0x6Z2p0V0FTN25DZ04xZkV4?=
 =?utf-8?B?Mkpaa0NDYzk3OWxoQkRTYWtiR2htenYrQzVkUjFDS0N3ai9Ec2JQRjNKT0Z6?=
 =?utf-8?B?T3lpaUZ2NS9ZR0hOcUkrMXdoQmVPN0N1M3h0MmIxS3ZWWUNHTE5UdWViS0pJ?=
 =?utf-8?B?bmpsNXUxdjZMRzBHb0ZQS2UydnJkNW5xZG5DeC9za1ZOKzZkK3A3cUVSaDlK?=
 =?utf-8?B?OWsrdUp5eXV1bWMwODcwRnh5c1B1dHBxSXV4MEN6RjFEbFVzWFVYL25UU1g1?=
 =?utf-8?B?Y1ZjdWlqVmFjUzNxRng3M3VET3ZVaGlwL0h3azBlSWR5NThFVmMrRThGbHhF?=
 =?utf-8?B?aHFBM1ljaU1CRmRNaHpMVzlLdmJsaFRLZlpKeFp3TVJRNzhWOTBNSC96eWQ5?=
 =?utf-8?B?R1ZuUzVJZzRzR0lJazhLenBab3BOL29haGJjdzlGYXR3M051R2p0Tzh2ZmdZ?=
 =?utf-8?B?VUFuMXIvMG5NSHA1c2lqenJmMXZPbmpUQVovRWdpeUkwMzY4QXlvcXFwZFA4?=
 =?utf-8?B?V3djVDNNcXVBa3l3Y04wWk1lL0pVc1dIbm91VjM5U0dZamlZQkF4bCtNQ2pM?=
 =?utf-8?B?Y09id2pzcXJNcXJTblFiUUdHTnlUbTA5SW1HNEVTa0FJaTVrZE5lY2Q4Y1Ny?=
 =?utf-8?B?cEN6dTVwYlpnNTdZbkFaRUJzZkIvRlkvdEZOYldSdkZVRjQ2K3hpVk0vQWs5?=
 =?utf-8?B?bWJGOW9nMVJIay9vWlk4TndFYVBnQ2lsdGx3UkRhSlRoMUZGeHowUE1tWmxy?=
 =?utf-8?B?QmRuSUo5ZTEwa0JEUktJbldXeldNTzNoWmlSbVhtejRSUW4wYWg3NjRDWG1w?=
 =?utf-8?B?Y0w1YVFpdUZXOTF0cnRYOHI3eHJSUENRemprUHJ1c0k5akFwNHIwRmdvRmlv?=
 =?utf-8?B?akhyNEMxeUQySkRFYTREWW9zckZrSkplTnFNVXNqMUUzWERHVmZBVy9XUmly?=
 =?utf-8?B?Y3l2SzZLazhPdytCeVgyZmkzME9WRkFNM2dneFBXWkRwd0tmRHRuSHdjRGFF?=
 =?utf-8?B?U3grVzV0cmVycTRUSVpVdTI2R0g5c3k1SWdmQ3ZtWTl1S1ZWbnE2UlAyNjA1?=
 =?utf-8?B?em5tMHpVcjBrNXovQnB5bm1lWTI4S0RwN2hlNVVvQisxTHFWVis4UGg0WXFr?=
 =?utf-8?B?d0ozSUwzVTd6UkxHclBVbm80OUh0U2doeVpBV21oQW5saHBhaWlDSmptTmxl?=
 =?utf-8?B?aENLZlhReTdaUHZxY1ViQ0M1VW45NWxNMDJmWHVqTEh5WXFLQkhRQUpyL0NT?=
 =?utf-8?B?ZTZzTUxyVkVXT1VucW5Bc3ZPTWFHQTR4TE5KN1RKYXp3TFNSNm56M2NlZWdQ?=
 =?utf-8?B?aVQxSlhxMVRXZzhwUTV3Y2lNWFpPVExIeVAxNkMveFp2MVN4bElzMUtLZ1lB?=
 =?utf-8?B?dk1zN2lOZFRDUnRBbjQrd3RTL1BtdkdGV3c1Ti9oeUpBaitFczhzZytINnJO?=
 =?utf-8?B?NzNaY00rWmNpZmhEdXZ1K2tGTXpJbENvcldBY3JxcVlFZ0xKSWpjb3FXQXlO?=
 =?utf-8?B?ZTNBeGtyeG5qR09TcDdiUWFiVkpWV243Y2R5R1E4cjZzbjN2Y2ZKZzhTQmQ5?=
 =?utf-8?B?QWFrd2tYTU14NnRjbGJlTGdNMDcwTXVKbFo1N1IxL1o4TVVQbFQyZWZzRUkz?=
 =?utf-8?B?c2RUT3Rsd05zS2srcTcwUWFBV0svVzFBWDZ2aEVHV2NwNTk2MnJtUVNzRVBK?=
 =?utf-8?B?bGd6and3UUovZmRENkc2L0c2T3RVY0xITEdkeVYyRzNTRzZoUGVGcUJ6Z0Ja?=
 =?utf-8?B?a3ljanRYNUxwaW9yVkNpK1ZjZm5vUmhNN2lPM1Bhc3ZhWDNMbTVLZGhtSjVH?=
 =?utf-8?B?YmVkT1EwcW5od2h3R2NPL2JENHVJK2RHbEFMMTNSOU5QWFR6dGJLNjU1eERD?=
 =?utf-8?B?UGFZd1o4UlZmREVDNGwyeWh5M3M5cmUwRmJjUDRlZDRTSys0SU84UXhBY3k0?=
 =?utf-8?Q?mCgTDLFwtthlAYXA=3D?=
X-Exchange-RoutingPolicyChecked: dphP4qiJuYr4tJLY9qC26VeGb+2G0bTnWyQZhDUJM+fMeiX5vKOCnUHtKLZWvh8Q55GbSRqHsLfDe10BLSFyCfRWvt2zHZ03+2Dev1r8csr0mjYUlJ3EL62liCb/9t8uLw+cojZM5aLPzbHk938XXnpHnlQGKYU2twCfey7P5IdhIXOkRwkqXA4lhBbuuDoGbQ0ckR0ys8TTUXAq4YWFyk226DChqPud/c8hB07UoO+FBov5mXeTt0n5jb09/7TuASpgqCzU2jDmVZjHi8AVzMKzm9Earp7nwzuVd2RU3h6IkO2m2Mz6QEvCRCvN6zhvidcT04Z/2v8J0xOwzRgoig==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bae0c1d-66ab-48d5-cfcb-08df57de23c7
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB186312.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 23:26:10.6005
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +mAhOnyntpIo9phfLr3V3aGCCeHCqfUENyPfoVv0zi7xAcLq6OMZfBAHX7+2gu87Wsibg5nv+ghXrSFNndfzHWS64Fg6MttF6HN+k2dwUV4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFE94346F35
X-OriginatorOrg: intel.com



On 12/5/2026 12:47 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] This patch closes only one of the paths that use the Tx
>    timestamp trackers after they are freed on remove (and, once the later…
> 
> --
> 
> idpf: ignore Tx timestamp replies once removal has started
> 
> When IDPF_REMOVE_IN_PROG is set, this patch makes idpf_vc_core_deinit()
> wait for mbx_task to finish before releasing the PTP state. It then queues
> mbx_task again right away, so replies to synchronous transactions are still
> handled during vport teardown. It also makes
> idpf_ptp_get_tx_tstamp_async_handler() return early once
> IDPF_REMOVE_IN_PROG is set.
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> index c89783966bae3..348c7875134ad 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> @@ -3262,8 +3262,18 @@ void idpf_vc_core_deinit(struct idpf_adapter *adapter)
>>   
>>   	/* Avoid transaction timeouts when called during reset */
>>   	remove_in_prog = test_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
>> -	if (!remove_in_prog)
>> +	if (!remove_in_prog) {
>>   		libie_ctlq_xn_shutdown(adapter->xnm);
>> +	} else {
>> +		/* The transaction manager stays up for the teardown below, so
>> +		 * async replies can still arrive. Wait for a mailbox task that
>> +		 * may be running an async callback; callbacks that run later
>> +		 * see IDPF_REMOVE_IN_PROG and leave the state released below
>> +		 * alone.
>> +		 */
>> +		cancel_delayed_work_sync(&adapter->mbx_task);
>> +		queue_delayed_work(adapter->mbx_wq, &adapter->mbx_task, 0);
>> +	}
>>   
>>   	idpf_ptp_release(adapter);
>>   	idpf_deinit_task(adapter);
> 
> [Severity: High]
> The mailbox async handler is gated now. Are other users of the Tx
> timestamp trackers still live at this point?

Yes, and this predates the series. idpf_ptp_release() has run before
idpf_deinit_task() since 8d5e12c5921c ("idpf: add initial PTP
support"), and xmit, the Tx completion and the Tx timestamp work have
used the trackers since 1a49cf814fe1 ("idpf: add Tx timestamp flows"),
both in v6.16. On remove and shutdown the vports are only stopped
later, in idpf_deinit_task(), so all three can still reach the
trackers after idpf_ptp_release() frees them. This patch doesn't widen
that window: the only wait it adds is for a running mbx_task, before
idpf_ptp_release(), while the trackers are still valid.

> 
> idpf_ptp_release() still runs before idpf_deinit_task(). NAPI and xmit for
> the vports are stopped only later, in:
> 
> idpf_deinit_task()->idpf_vport_dealloc()->idpf_vport_stop()
> 
> Neither idpf_remove() nor idpf_shutdown() closes or detaches the netdevs
> before this. So the datapath can still be running while
> idpf_ptp_release_vport_tstamp() does this:
> 
> 	cancel_work_sync(&vport->tstamp_task);
> 	...
> 	kfree(vport->tx_tstamp_caps);
> 	vport->tx_tstamp_caps = NULL;
> 
> Only the vport pointer is cleared. Each txq->cached_tstamp_caps, set in
> idpf_vport_init_fast_path_txqs(), still points at the freed object.
> 
> On xmit, idpf_tx_tstamp()->idpf_ptp_get_txq_tstamp_capability() reads
> txq->cached_tstamp_caps->access. idpf_ptp_request_ts() then does:
> 
> 	spin_lock(&tx_q->cached_tstamp_caps->latches_lock);
> 
> 	head = &tx_q->cached_tstamp_caps->latches_free;
> 	...
> 
> Can this take the lock and move list entries in freed memory?

It can take the lock there. This is pre-existing: idpf_tx_tstamp() and
idpf_ptp_request_ts() are unchanged since 1a49cf814fe1, and the series
doesn't touch them. idpf_ptp_get_txq_tstamp_capability() reads ->access
from the freed object, then idpf_ptp_request_ts() takes latches_lock in
it. Whether it moves entries depends on what the memory holds by then.
The release empties latches_free before the kfree(), so if the object
is untouched, idpf_ptp_request_ts() finds the list empty and returns
-ENOBUFS. If the memory has been reused, it runs list_del() and
list_add() on whatever the new owner keeps there.

> 
> On Tx completion, idpf_tx_clean_bufs() calls idpf_tx_read_tstamp() for an
> skb that has SKBTX_IN_PROGRESS set:
> 
> 	tx_tstamp_caps = txq->cached_tstamp_caps;
> 	spin_lock_bh(&tx_tstamp_caps->status_lock);
> 	...
> 		tx_tstamp_status->skb = skb;
> 		tx_tstamp_status->state = IDPF_PTP_REQUEST;
> 		...
> 		queue_work(system_dfl_wq, txq->tstamp_task);
> 
> Doesn't this write into the freed tracker? It also queues tstamp_task
> again after the only cancel_work_sync().

Yes to both, and both are pre-existing: 1a49cf814fe1 added
idpf_tx_read_tstamp() together with that cancel_work_sync(). This path
needs no xmit after the release: an skb sent before it keeps
SKBTX_IN_PROGRESS when the release flushes its latch. Its completion
then takes status_lock in the freed object, writes skb and state into
the first slot still marked free, and queues tstamp_task. NAPI keeps
running until idpf_vport_stop() disables it.

> 
> If tstamp_task runs again, idpf_tstamp_task()->idpf_ptp_get_tx_tstamp()
> has no NULL or IDPF_REMOVE_IN_PROG check:
> 
> 	tx_tstamp_caps = vport->tx_tstamp_caps;
> 	head = &tx_tstamp_caps->latches_in_use;
> 
> 	size = struct_size(send_tx_tstamp_msg, tstamp_latches,
> 			   tx_tstamp_caps->num_entries);
> 
> Would this oops on the NULL tx_tstamp_caps?

Yes, at the struct_size() line, which reads num_entries through the
NULL pointer. Pre-existing: idpf_ptp_get_tx_tstamp() has had no check
since 1a49cf814fe1. Past that point, the send would also read the NULL
adapter->ptp in idpf_prepare_ptp_mb_msg(), as GET_VPORT_TX_TSTAMP is a
PTP opcode. That dereference is pre-existing too, from 5a27503d3862
("idpf: add mailbox access to read PTP clock time").

This patch makes the requeue that leads here less likely, not more:
the release doesn't reset tx_tstamp_status[], and with replies
dropped once removal starts, slots used in that time never return to
the free state, so a completion after the release is less likely to
find one.

> 
> Nothing cancels tstamp_task again before
> idpf_vport_dealloc()->idpf_vport_rel() frees the vport. Could a late run
> also reach the freed vport through container_of()?

Yes, if the work is still queued when idpf_vport_rel() frees the vport.
Pre-existing as well: since 1a49cf814fe1, tstamp_task is embedded in
struct idpf_vport and only cancelled in idpf_ptp_release_vport_tstamp().
The workqueue would then be handling freed memory too. A run that comes
earlier hits the NULL dereference above instead. Both need the requeue
above, so this patch makes them less likely, not more.

> 
> The commit message describes the bug as code that "reads
> vport->tx_tstamp_caps and takes its lock after
> idpf_ptp_release_vport_tstamp() may already have freed it". The new
> comment says later callbacks "leave the state released below alone".

The commit message is about the reply handler, which is what the patch
fixes. That race is pre-existing on remove: the handler came with
1a49cf814fe1, and remove has kept the mailbox up during the teardown
since 137da75ba7259 (v6.14). Shutdown used to shut the mailbox down
first; the last patch changes that, which is why this patch comes
first. The comment does read broader than the change, as only the Tx
timestamp callback checks the bit; the other two async callbacks don't
touch the released state.

> 
> The xmit, Tx completion and tstamp_task paths reach the same object in the
> same window. The later patch in this series sets IDPF_REMOVE_IN_PROG on
> shutdown, so shutdown would be exposed to these paths too. This code is

Shutdown is exposed without this series as well, in every release with
Tx timestamping, since the order does not depend on
IDPF_REMOVE_IN_PROG. The window was short there: shutdown has shut the
mailbox down first since 4c9106f4906a (v6.15), so the teardown messages
failed at once. The last patch makes shutdown behave like remove, and
the window as long: the teardown messages, including the
DISABLE_QUEUES marker wait, are now sent and waited for.

> also unchanged at the end of the series. The order is still
> idpf_ptp_release() and then idpf_deinit_task(), cached_tstamp_caps is
> never cleared, and idpf_ptp_get_tx_tstamp() has no check.

Right, the series leaves them alone, and all three predate it: the
order is from 8d5e12c5921c, cached_tstamp_caps and
idpf_ptp_get_tx_tstamp() are from 1a49cf814fe1. Stopping the vports
first also makes the other two safe, as the queues holding
cached_tstamp_caps are gone and nothing can queue tstamp_task again
before the release cancels it.

Across the series, only the last patch lengthens the window, on
shutdown as above. The link event patch closes one way xmit could
restart during the stop: a link-up event could call
netif_tx_start_all_queues() after netif_tx_disable(), as IDPF_VPORT_UP
is only cleared at the end of idpf_vport_stop().

> 
> To trigger this, HW Tx timestamping has to be enabled (SIOCSHWTSTAMP) and
> SO_TIMESTAMPING traffic has to be flowing when the device is removed or
> shut down.

SIOCSHWTSTAMP is not needed, which is also pre-existing:
idpf_tx_tstamp() has never checked tstamp_config.tx_type since it was
added in 1a49cf814fe1, so a socket requesting
SOF_TIMESTAMPING_TX_HARDWARE is enough on a vport with Tx timestamp
caps.

> 
> Would it work better to quiesce Tx first, or to release the trackers only
> after idpf_deinit_task() has stopped the vports?
> 

Quiesce first: stop the vports in idpf_vc_core_deinit() before
idpf_ptp_release() on remove and shutdown, as a hard reset already
does through idpf_detach_and_close(). The order predates the series:
8d5e12c5921c put idpf_ptp_release() before idpf_deinit_task() when PTP
had no per-vport state, and 1a49cf814fe1 then added data path users of
the trackers it frees. Releasing the trackers after idpf_deinit_task()
does not work, as it does not just stop the vports, it frees them, and
with them the only pointers to the trackers. The PTP aux worker also
walks adapter->vports[], so it has to be cancelled before they are
freed.

This patch is still needed with that fix. The Tx timestamp work can
send VIRTCHNL2_OP_PTP_GET_VPORT_TX_TSTAMP while the vports are being
stopped, and since the transaction manager stays up until the vports
are destroyed, the reply can be handled after idpf_ptp_release(). Only
the IDPF_REMOVE_IN_PROG check in the callback covers that.

In short, the issues this review is reporting are valid, but not caused 
by this patch. We will look into posting separate fixes to address them.

Thanks,
Emil
