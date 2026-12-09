Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821077;
	b=Fbz07WXUcJcal1jxK9liX//K6NC06aYz4ifb2WclWP0TKtZe4vvdoudK5L9prncUVOTJ
	 aT55RZc8HVrz4V56kCs7VxkDXD4kaQYoEg71u09zNlDgZso1SQbxi969bzPBA1f5poaUi
	 M6mkgWOW22vX1VEVOxxj179QKRSuiL0Qp2GLrH6vTZ9kCi35ycs3HuBZJhQi0p99FMBGS
	 3iaMeXbsITur3wnx5lF62truAq/xox+RkOWJctbWnl3wA3P2QusJtYrR7abKcMVChaq+e
	 WbxXEfyVnO18irV9S1/9JhmcUht0XV9G9rz6kpwNS0dMOFu1HaSfP0vh6kaxJ+Nnbiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821077;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:From:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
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
	bh=pFA3aiFgsq7fwkZGyQLW292RoPi29u/Y0WUTiLq75xo=;
	b=t2HeBKLbg/OgTcgTpFYKsoCuI+qC51tr9wlojgq56+icoioyK/Rys160ei85QbOdT8Il
	 88saVB0csKTbQbVea6+JdnoilMmHrerQ+mlH7gSC80pD5mF7Z31mLF/cAWy0Y9YjepLKQ
	 fBkr+k43EpksOnUbz63b9tptvVmeTlRFQUdDEp9OSYNuNjL713u3Y/CZPw3m/FOvozo9T
	 VLlkuRJWJjoFTTdM681d6zwlmIStCzKH5xHPsHppBSDayqEyyXw3Ob3gR/171wMPfPAdi
	 /wlukoTYBII/jJ4U4MCpT8HH/YCbgSIskpkkkC+Cbwy4Y+ipnS0dWlfOu/tx/7+zmYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjKaMd2I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF8B606A338
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF8B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjKaMd2I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796821076; x=1828357076;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=pFA3aiFgsq7fwkZGyQLW292RoPi29u/Y0WUTiLq75xo=;
  b=bjKaMd2IQw+Cx7b/wI0wmJlRZ4kc9Yi6z1IACOajxgy/afaiccx3XfaD
   lfLwl4l0WJQhOxq2WPsEQmOhZvbZ6v+1uI2j5xm+D53nLV0nRItKDMrQm
   j3sVJIyJk7YFPJNRF0KOD1H63onBVEip0dw8JimDtLr/IDfb0BHKms+Cs
   AVTMjMjkznfdH/ZW9QGyQytIeWLxaS7NqBcRl6ltMdu9868QHKFpfYp+a
   a4qtW/F7BjsQ211ZT5B5oPDERvOMA8sIB8YgBRt6vdLqHR2RqCWh3501c
   LvcaGj+kDojaUnzm8u6rj2CSLbxdP1eI/JwAwBaklIJYWch1LJypXPa7z
   g==;
X-CSE-ConnectionGUID: ycNSz7BvRUS3SeZMmQEFIg==
X-CSE-MsgGUID: fqjZz0oGQ1iJe3Hzz2BJ3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5713689"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5713689"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:57:56 -0800
X-CSE-ConnectionGUID: yMTkpKGQSO+1H1LgOd5NyA==
X-CSE-MsgGUID: +umWW27zRxuRPTSXIECQFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15399197"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:57:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 04:57:55 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 04:57:55 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.5) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 04:57:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p/gcgyEV3DgIVHk1OxA2DRDutoeO3J+S5M6RXIrNVBkUc0gSLMAUOzNV+FZ1PXg9GJxyU1V61utwGtG8AsR/YxXYi8/HxnjStV76tiFJPmFVdhUXv85t6JMK7LylA9lXos5zFA675srVGU4cOm2MBytm0H4fNL/uBCIU3AsFTEMqFCDp9WVP8bXm7D7PBl/OjvUcUF5+HRzLIZ2lZkAV4NbPGDT9OAggYzaxObWVzbXZPUN+RPMOy06NlwHwTqpXQy+HjN7Jl6q+8mLYhN2sAA7b+axgc4SMLEh9zIKqrilPPu7GhrvIWwlaq6qbxRtgTJ9Qmd+gQM2ClZlfEAZXtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pFA3aiFgsq7fwkZGyQLW292RoPi29u/Y0WUTiLq75xo=;
 b=ZiDaOoMFhpqX13XyCflPLtt9EW3Vl0kxj/KGwI3H4kO81ECZvieTMgsAcQyZZs5Nv76fmKCa9afES6cH6M3ej9XIjypAF8Dj358htgU6OKgCK5S/Ww3F3TSufPFP89QAnuYWDHHfXxRjqPAKGh+qy/ut37sUTb/6Ox/X8ScGYBD/daU44oRmphp6JejK/82rRZqsuxV7z7pM0HFfSSHmtRiLrcITUH952AFzc9USPVFRi/hIRWfwOoINBpFApNygXlunQxnscxA9DGhj9k5SPV6m6UpuiY81j0ZODCBRZ+fKArqm2pkHaU0tIADZ8WeHrXiHkef8OmqghnFiJIgj8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f27) by PH0PR11MB9609.namprd11.prod.outlook.com
 (2603:10b6:510:3b0::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:57:52 +0000
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::5764:cf1b:d552:2b14]) by DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::5764:cf1b:d552:2b14%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:57:52 +0000
Message-ID: <cf38f516-3e4a-43e2-a47d-4e5e37af81d6@intel.com>
Date: Wed, 9 Dec 2026 13:57:48 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling
 acpi_bus_init_power() early"
From: "Wysocki, Rafael J" <rafael.j.wysocki@intel.com>
To: Sasha Levin <sashal@kernel.org>, <stable@vger.kernel.org>
CC: <regressions@lists.linux.dev>, Mark H Weaver <mhw@netris.org>
References: <874icvjqzl.fsf@netris.org>
 <2026-12-03-1-daily-reply-0008@kernel.org>
 <1ec43951-e7b0-4168-aa46-f8cd14396cd3@intel.com>
 <c3d35829-a4ae-47d2-a4eb-4f541c2f35c6@intel.com>
Content-Language: en-US
In-Reply-To: <c3d35829-a4ae-47d2-a4eb-4f541c2f35c6@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR06CA0133.eurprd06.prod.outlook.com
 (2603:10a6:803:a0::26) To DM3PPF63A6024A9.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM3PPF63A6024A9:EE_|PH0PR11MB9609:EE_
X-MS-Office365-Filtering-Correlation-Id: 803a4dfc-0c96-467e-c415-08df55f40906
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|11063799006|4143699003|4133799003;
X-Microsoft-Antispam-Message-Info: pj3YzwP8f7nDLQmQ5FKHNQRrFF+2KXu45UkA1uHir8NjQcF053hi0oGMCnDAEKjyz3PZ2Dd7GrtVL63jF6j3wprrk16kh6640NHNWwMjeFSprGDhvN3T+VObUzPL1Di8JUn//eWktz2HOj2XVGypxO5V9cpXEkKR5rudgdcjWLNh+7ExAkaPXxjCKs5XJOAauiyNt32LMlt3V9S/uP3gat3Ju71cgiJbhl4aJSvmlP+0KT4hkM58yZ3kmEjTJi91dWugbZChH1whJlhKqP2dmcFCMmOMe5upP14jUz6SdMtq4iEzT5KsmON0y+y6MalGj3C9weuTj0m95t/15mn4xgjoQFObC+vXrCn0FNEK8JEFW/9ZuTm95s2HNEEl+L8Mqpkc6aw5Q6O/WRR6DoUb4QkX13BKwG0DCMsr/C5nu20w1ri3C0ImQETmwGWv1e3rhCl79i6MdZ9HM0Hy4AYXMp/Z9x9H0wScVz856GVEfibT1HqpZ6UW/POgRD0P9b5c1Dhrk4EyBfwTN7bqz37a3poj/cTni+4PoiqS2mLE5akIqZUpwOCnQQAaHjKm0cpOpzs+oDpjgQIUrh/dFmevrM53ODB3JUlYRPBqroKX7kiRUOhP4oRpKY6CnJc222x/
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF63A6024A9.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(11063799006)(4143699003)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUVIZjBtZG9aSVdnMFJMNHE4ZG1qVWNxR1ArejA0NlcwOUtqS09BN1NJQkYw?=
 =?utf-8?B?SkI0ZURYZS8zWWRjek42d3ZlYXhkL3FFSTFSNmk3dzhUckpXazd3ck1LYk1U?=
 =?utf-8?B?THN0V0VjUzF4bU1BakE3eDEreEV4QmphQmNPMGd3aTBrY3pSS1BQYnB3OERL?=
 =?utf-8?B?ck40YW5POGJQQWs1dTFkUnhGZ2RPUG9uUU1iVzdMUmxhblJ6eTIyc2hyRHNj?=
 =?utf-8?B?YXBqcnV5a2w2cStOSGJmaWdrdVcyOU4rQmlkaWNubE1SQVRudFovcjA2b3hS?=
 =?utf-8?B?T3duejcvS1VGTXErazRqcnhKR3Eyc0hockZvdXNubEFuQlVFWWhaelk0TzJT?=
 =?utf-8?B?dmZxTXljRW11RlJXWTBpYnNaSTE4UkdGNmptNUUrbFBKNEExZG90VEVTaWJy?=
 =?utf-8?B?ckxHNjd4R2FQRjNtUHpyTDY0c0w2NkxoTS9GaTAvRG52MEJMeTRvTjR4SEcz?=
 =?utf-8?B?dXlybUV0LzVQWVZnNG1scEVEbThrNmxUMlJnR2l0RUoyUVo3L2VzY1hnWklB?=
 =?utf-8?B?YmVRYWdBa0tCZk9FRnFrSzZDTkE1V083ckc2di9tTTBhTnRxWXBxT1MzeU42?=
 =?utf-8?B?Rmx3Sk1BWWZTTEFWZ0RIdzFiRUFxdU5ZTjVEVVdCRU4wT29DRlNzK2FvMWN0?=
 =?utf-8?B?NmFTcldrcTVQZ1kwbVVnUVZjaWF5ZnZ5SFl6cWhLVndCeDhXeHdLaENyUWR4?=
 =?utf-8?B?UklyOEN2anMwZTROV2I1ZUZ0TzVlbzRSRG0wYUlXWW0xSG15MFZvVjlhcTJF?=
 =?utf-8?B?UEJEdzVNWGFranlUd3VJeGdTeDR2WEpKYytYaHYyaDdFcStOQmZJWElDQ2Jp?=
 =?utf-8?B?aUp6VFFXbkJFbVlpVWNVS0I4VWkwZUlmQjY2RXpML21KQmVVTjJFVVZ0cDYr?=
 =?utf-8?B?MlNidzRPa0NZUVBNVEhYd281NE9zaG45VnFvRHlFL0M4TURZOGlYdW4zSm0w?=
 =?utf-8?B?Tk4rNTdLdkp4M0ZkNVFvb0FqOUxOei9VYS9LamREMEVYUXAyNU5udkcrZXpO?=
 =?utf-8?B?UnBtVWJKYmNKd3dML3RqSGRmVUQwRythQ1N4ZTI2UURSWFVIcVU2bEY3aEtr?=
 =?utf-8?B?UUd5WTdCQ2JoVlkzTDNFK3c0YmNJRTFkWk4yK2RJQml4SjdCMnNNSWFobW9z?=
 =?utf-8?B?MVhVTFgxY0U5VnZEUDBra3hBQ0ZTR1BCb3QzcXBIV0xqZkJRakZPSmdMTkJt?=
 =?utf-8?B?WGhMT1lsdXZsOVJWN2EvU3ZXN0xYZmdkcTlWVVEzQWtvOG9MQ09icGFvQzdh?=
 =?utf-8?B?WEg4VzNJNDFJUWoyK2pHMVpLbDRkRFdsbHZHM0hWaU9XSmp0T1VIb2xGK3pt?=
 =?utf-8?B?WHo1b21yUDlZQzVFeTh2VWcvL1pVYmdqaWhPc3NJSnNOL3htZ2Q5SWJYSlBi?=
 =?utf-8?B?bnJjK1hLOHM0SVBSM2IwS2M5M2ZlQ1JvQVU4OW4xc29PYjJ5UTFUTmM4UkF4?=
 =?utf-8?B?MjlKUVRGVitRVi9FNk9IRC93Q1NDVFZ1QStEVHFaSHNuZE82TDk0Qzl0VG9B?=
 =?utf-8?B?YTlESStmYVBSMURVRENxWXZJTnlPRHY0Y1NTUFY2aVQ2L2U3c2FGNEExZ1Q5?=
 =?utf-8?B?RFhITDVqeU1mcDdQcU14YzBlc1ZVNnh3RWhZSXVpQmtKNnU4NkJiUGNSU0t5?=
 =?utf-8?B?cHFKWUdYYmtWdVV0eTY5ZDE2YVJQK0YwYVJjV1FBU2dwWmI1MzI3cW91M2tt?=
 =?utf-8?B?OVUrU1E2NzFzMTF5NEVVdnh5SFNaN2c0YXoyekorblpDTm0vbUgrbGNPak56?=
 =?utf-8?B?UHJrWHBXOEdjTFk2MDNBaElxVFNhbTQrY1k5SzNXVXE0YmU1M2FPSW9IdmxJ?=
 =?utf-8?B?QWkzSE1RQlorQlMyYkJnWGVWdkRnb2RIUHZESE5BVmNiWGlFZ0p2elgrb09a?=
 =?utf-8?B?dWEzbHdrOEpJSkZ4V3lzK3lGODYrY2RCZUtLOFBHOTZGU0Y3eWhvUlYxZEVW?=
 =?utf-8?B?UFoyVFZkdlNvUGZzS2wrRHE1NEtGYXU4cjNjTHhvcTdieEdXb1Q5WjlUNHUv?=
 =?utf-8?B?b3lDMVh1WXlDVlNzYm5ORTcrL2wrM3hlS0J3QmNadTc2YzJWZFNaUmR6ZHRW?=
 =?utf-8?B?RlZXOC9KdU04K2MxNko1UmFmRzgwUEhtMnJ4L3N5N1VtZ29Eci9QS2ZIMmc3?=
 =?utf-8?B?YWhuN2tDTFJnYzR1OE9zNjhONTR5eVdwTUdJVDNHRkQzV213ZFNaczkyZjdz?=
 =?utf-8?B?Q2owSmE5NU9SVGZINGE0dGNxRUdmL01WOW1oLy95MFVkZzF6UTkxSi9HMlJy?=
 =?utf-8?B?ZS9WVDBadWJNY2hOSjFJM0hZTmo5Y1pITFRaekNiTThGcmZmRG5uZ2h5L2s5?=
 =?utf-8?B?ZFFKTzFLZ3JkNnV6a0FPUXdDdldvaG1UVDhRcVVlYngxQ0dKTFVweDlML0Z1?=
 =?utf-8?Q?qNacX507GyPDCRL0=3D?=
X-Exchange-RoutingPolicyChecked: DmhY+n7PeNAkFJw4ZYLCr6cA+QWF6rGjnGHKkmwwwi5Ouwa73fTEzpuj2qtCQf54XLlkquMcrCU0mAfaRR1JD+DqMOTbDHKfAo5r2VX/efpaf6jqiR717f4h1IcQGuljTI8ql5gZtFQNf2HuhHzVJXniR8uPRnlTCrBS4QvmQJhW+fVvya074uGXtApvA6qLz3bMNBUuzRDF7hNiELL0W4+DJ9XC4l4Fmzfz0ZXU3E/kOiJgLBiy3WQCSuEBGtaJgo/suryLAt11SS3c3T5tsLmG3dRcQNFknqxuDdIRcNByY1xID5Nle2TwkSP58f6AFpbxta0PPd/DhDQ8PDBqLQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 803a4dfc-0c96-467e-c415-08df55f40906
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF63A6024A9.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:57:52.3296
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mZjUe7ZsWt2Edt7p2t14pj7ipbqPNBp644e9h7urV5G4HTvXU4Qfbnt1HamoLstcvnTVkZF3Zekjlubbrw6Y8VxRaVm2P3CVyq2pM19WoNY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9609
X-OriginatorOrg: intel.com

On 12/8/2026 9:11 PM, Wysocki, Rafael J wrote:
>
> On 12/3/2026 10:01 PM, Wysocki, Rafael J wrote:
>> On 12/3/2026 2:47 PM, Sasha Levin wrote:
>>>> Git bisect between v6.12.118 and v6.12.119 indicates commit 
>>>> 4c20b872f666
>>>> "ACPI: scan: Stop calling acpi_bus_init_power() early" as the first 
>>>> bad
>>>> commit.  Reverting that commit on top of v6.12.119 or v6.12.120 fixes
>>>> the problem.
>>> b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent
>>> devices") fixes that commit and is queued for the next 6.12.y release.
>>> Could you test v6.12.120 with that fix applied, and current mainline as
>>> well?
>>>
>>> Rafael, does this need anything beyond that fix?
>>
>> I'm not aware of any other issues related to "ACPI: scan: Stop 
>> calling acpi_bus_init_power() early".
>
> Actually, I was wrong, please see
>
> https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com/ 
>
>
> I think that dropping both 4c20b872f666 and b91ad39f29ce from 6.12.y 
> is the way to go as they turn out to depend on additional changes in 
> behavior present in the mainline.

That is, unless you are planning to pick up commit

f043083843ca PCI/PM: Restore BARs after powering up during enumeration

(with dependencies) which would also make the issue go away AFAICS.


