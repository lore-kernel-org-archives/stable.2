Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541537;
	b=InwWNUtziHKBZdz+LKSmjPhGfQVxZVtoDx3nCQGyXZ3/i+9DjEVmQfdMqD5ySa/Y1Cue
	 YQRr8Vd0aFoViWmYrf0YszT/e0DBRyNcyRTfd3825BMMHpoFJ1H1bOOLFIgcS4vm/MjJH
	 6kFenG1RUnedFICAuFA9WGCBbWagqcZTIwYdMp2LeVCzUq1eWPupBIKpymPOZQ7r0O8Gj
	 NBsHu7zWsVDZDljBa6kd0yHs6NGXEwm+5RXgr2Me2qLva84Ov2XhbwwGDrMUXp0/7QIp6
	 tRw4MvOcfTWbkGoMTf/RGY8oMV3tQwEuTV/VGAMRxfA1blc5WxEuuKvub3yn9PHLXOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:To:CC:
	 References:Subject:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=BVYkHxSpN1gTJlt5RqRiwafk2rRMWX7Xg31WEmNwdp4=;
	b=ASWlSuGjDYL8FZecEZ8k1BFqg6oc5qhzDsKgitSjPYPPwZyO9SjuVgl0u5YcwPBDpNRv
	 eSW8cyUPRmqr984WqNfA9ffO1dIALyOcRIixu6T+o9L1U7wb1KzqSna0gif71AhfLPOco
	 y5Oi0dwLs9af/Y3UJ2CFM49hBllx0EIFDQC2WiQyb18VoaTE0FKK3ORDINyhCnChDkm2V
	 olOfnT2K10/fSOAgoIzTt3CwsMDOUnu776EzrRkfjNTYJ0iho+JrY0fNpF1egex1t3GFc
	 np7dT4z2WWpe6ByDG6MYApnmWW9Qaf8IZHhfkqOg97lWexWdZZGGpKJatE3Gxn2LBZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzKFr8CA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC21606A31D;
	Thu, 17 Dec 2026 21:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzKFr8CA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797541537; x=1829077537;
  h=message-id:date:to:cc:references:subject:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=BVYkHxSpN1gTJlt5RqRiwafk2rRMWX7Xg31WEmNwdp4=;
  b=EzKFr8CAjeKTNH1w66MNhkXk93cs/BXxfdSOpCGWhsggqdINedyxiguG
   vvLOJQYV5mKtQ/9PAkGMwV3wa+j3sbT5fhSmlPGt15sml/oEiZa9epZMS
   EbqMYBRHv19OngwVBqs0PjG6cAW5egaJcl51T/K0x1L0boISmx38mZxlA
   t6i+HB2FVJfvMgfWcB047MJydJrmG7iLHWrBNlBbPfhwcEDIYRs8a5gO3
   3osle7E8ugLOczdASUX4z38IDslM1gZmaTa+tVfQI1qezdpGKKabmvHE4
   Eqir528txrauECslbvttvsvQw6rW7wXBLFoqgUQxxqJisimnFYkXcTB/1
   w==;
X-CSE-ConnectionGUID: Q0tm6R4fQAOFgDWeGXPh5w==
X-CSE-MsgGUID: vTY607l7SfOOQFya5GN3rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6578014"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6578014"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 13:05:37 -0800
X-CSE-ConnectionGUID: nmJL/e1RSiuM0FOhYbmDoA==
X-CSE-MsgGUID: XnpGGFqiRkmoVkqYml/oFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18036867"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 13:05:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:05:34 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 13:05:34 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.31) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:05:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X8hpfWPesnrgUgckg992uF6ofpD0vlk1qbrZ1W2hCHLqLP+DmZT1QTQZ8jOUNfllg4GPwDtGtLlwaH6MMrSj17ioi64lT4CFCyMWlt4r8Ihh0PWN8QJEy2YKKbM237ZmEYdpRKKhasAl1pAaHQxusRorAqecD8/7DoBjPAZAR+VOnS3Cs93onwkdIg4fas6g6FIv86+iup3zljh7hsfgSkM0kxAN3j5r6ovVy7Y7KCInufMikzEy3+eMHixuMbxQRXYg9fcbbaA4sZor1kG2HIjZgAZulrZxwNNFF7UwH0ATp/Sxux6EjE0nSk99G4mKmGrHs3KTV+1RifWByYvDJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BVYkHxSpN1gTJlt5RqRiwafk2rRMWX7Xg31WEmNwdp4=;
 b=ARgwbMs5C9pCeXRwx2iEzz9a5Uxu7Dd35cIQRNtGtjJGz189ouSK+kDDACwtux8RTV/7bMQ3yca6wQYBxopem4nXHDragqN2P2864H4ajkaEbRIghZ/tUeqYbbrynVK2iRa4rvq7DDqG1+fQJ9bso+394ykf6oqpyIa0sBl+rL7t2nC0j9sxBAygikeGpVMwJ6b90GcsyT5B/Xb5bShSLq5c2XRziVI1nfCL9BbKl5XzmLpRCtvj/k0s/j4CyloprDnVInniXX485qEC4mhSmHukK+BPvYLUiUC1C51jGh+YmVizgw4M+wgwU2r+nAee6uUEBI/Kau6bu2nimDmWsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LVUPR11MB9812.namprd11.prod.outlook.com (2603:10b6:408:39c::15)
 by IA3PR11MB8988.namprd11.prod.outlook.com (2603:10b6:208:57d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 21:05:32 +0000
Received: from LVUPR11MB9812.namprd11.prod.outlook.com
 ([fe80::fea7:8ea:193d:bd2e]) by LVUPR11MB9812.namprd11.prod.outlook.com
 ([fe80::fea7:8ea:193d:bd2e%7]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 21:05:32 +0000
Message-ID: <3f7b24c8-b7e1-4104-b037-3f5cedb4bd5d@intel.com>
Date: Thu, 17 Dec 2026 13:05:29 -0800
User-Agent: Mozilla Thunderbird
To: <kor8821@gmail.com>
CC: <aleksander.lobakin@intel.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>, <przemyslaw.kitszel@intel.com>,
	<stable@vger.kernel.org>
References: <20261125113237.48372-1-kor8821@gmail.com>
Subject: Re: [PATCH iwl-net v3] ice: reject an out-of-range CEE DCBX
 priority-group ID
Content-Language: en-US
From: "Ertman, David M" <david.m.ertman@intel.com>
In-Reply-To: <20261125113237.48372-1-kor8821@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P222CA0023.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::28) To LVUPR11MB9812.namprd11.prod.outlook.com
 (2603:10b6:408:39c::15)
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
X-MS-TrafficTypeDiagnostic: LVUPR11MB9812:EE_|IA3PR11MB8988:EE_
X-MS-Office365-Filtering-Correlation-Id: 68fe1bbe-c8e6-4c03-00fd-08df5c817c81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: RBwj0dzseUScQYvdVfdJMkDY3sIZYV/zIGPjHq76kzOR5dcgzxIS/vwprsFoUt/iz3DEZdJgd+ZB9zERpHBNc6cNo8Dy3NA/1qwB9krr7lX/nWLhieRRIDfplWy9bHoPob8VrfqawngXQ6hVGzZhBT0Z8dXgM8gxr/9+WvhzcgxI1C6dmLi4Jo8kplygaL7bF/3+jtrZ8pZ0WfPhIA21aPigYd/gEH5RKEU2ajymrncBOH2NJMsQEEKxJ9FUjEysvCau1sjdhxosCyiZZOCkTSU5XXAWt5zbsgJD/zKpNmguuNs0yp32eRUQERK5b7P0H7N8sOocIWqRqeBAULIPLF+VSKQpVMhWYr2llctDfXz52u3ut6CJZAlP0rg4OH5EF4Ux8LEjsS66qCd60xo0VLrk4/2458RRO8jYJ2joXlblAD7aaNEjtsK4QDdXs6fAlPv8QdjfpQ7W8QVUGG1iFhl4SF6H8OcWPBQUmc5+qxriU+NHJ2swJjPCluA1VeIve7wA580StCdOMbnM5pf9e+uUAuBPAGp7ErcVJz53PmsFcIa9lTIzgQ36w77DcvvTgf3WGVH4z9dVvjksfOXtd1w2Jl4bJDpkHQm3yh7v+TwQjexYBL/dxXN8VK30hb86m/7i1RvNOcx9rAyRlAoHq55eyRJtIc2/C3CEMIwwgoU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVUPR11MB9812.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T3k2Z004TndJL1lWUFVabnFNUE44TG40NmRtM1BnRzBIUk5vck42dWZNNTNw?=
 =?utf-8?B?SkZGcUNpbmJsNUVFNWhOak1aM1BOVG5VRkFobTRRSHhWMTh6Znhzdm5BNER1?=
 =?utf-8?B?R1Q5bmdtUTR1QS9FcGpsMllKZGIwTmJGUm9LNFNVTGVsQm9BNUNSL2dUcWlF?=
 =?utf-8?B?VC9VTWw1WGdmZlVBSlJVdkNuSVpnSWZXelVVZnR5RU9wK2NvTU5OZUE5NFVX?=
 =?utf-8?B?b1dMZUd2L3ZRUUJING4rUkZQUERhcmt4cTF0TlVtbHJiWGkvTlRkQVJGbVo2?=
 =?utf-8?B?VVNQcmkvcHN4Zzc3WlhOVTUrSHhZMWpFUWpSaGtTUThMZTFxb1hManpXV1JG?=
 =?utf-8?B?VUkxYnF0RnEwdkF4RS94VWFvb3VyQXB2cFIvdWx2Qmk0dTlPd3NFVFhpZzlD?=
 =?utf-8?B?anRCUDcvZyswTkY3eGR0RHJKbnRWZ2lOU3paNVBjQlVKN3llM0lMcnZsaEpV?=
 =?utf-8?B?bFlIWkpBeUs3eXVjeVRKTkE3VXl6TWIvSVl5NWJmRmJxQS9NZVdQYjJKeXAy?=
 =?utf-8?B?RHVxdUszVGE1SGRobkVqQzVVMjE3R3A0Y1UxQzNON3M4c0gzYzVUdHNCMnFi?=
 =?utf-8?B?cUlPU2MvRGd0cFRYaUFoS2w4eC9Fd1RsZlk5eDduVmNaTm14L3lFMUpidi9L?=
 =?utf-8?B?MDVGMmZSZGpyZk5lODFaRFhMb1JOVy9rVXRwWWZMdTZyRld3WVlGMm9lV2pE?=
 =?utf-8?B?dUIyUW1SVUk2dS9tRG5zOExtMEFKY1B6SDd1aWJ3Skc2emFTU2tUTGFwZ0l3?=
 =?utf-8?B?aHMxcFU3YmI5ZDhJaUwyZE9rZTVNajFZVlpEZjYwU3g1RytDSjB2MFg5MVZx?=
 =?utf-8?B?RDMzUUlTZURQNlMwWmZ2SlJVZFlRZE5GTTBvMkhBWmxpbm9TYU9KWHFvNko2?=
 =?utf-8?B?VmpOR3QyUXVkTTdFUk1PbHEyeEZEVmdKNU5hclQ4MS9pckd2dElwdkUyclRz?=
 =?utf-8?B?dmxHaVk5ckFOV210ZGNMdE5aTHB2aEg3eSsxVldmd0E2bVJ2UW02b2dvNDYy?=
 =?utf-8?B?RWJCOExueFNON1pLOFRqQVAwRXc2ejZ2Q2xVWmsyekJ0dStJSjRaSWx1dEFw?=
 =?utf-8?B?RjM4TlZkMkd4TXQxVmtKeWdaNHlVZjYrMnZQQlR2VHFsbnlwaldIQWpHTEtG?=
 =?utf-8?B?SGFYcGV5OXRwMEVNOFhadlYrcHAvaHUyNDFpTGF1WkZKdjhuUWVYWnBtcm9v?=
 =?utf-8?B?WXpXNzY1cjRPdTl2RmEzV25rNjZHMzBSK0xRWUxDSTJEZXJhcXVJZXFoUlUx?=
 =?utf-8?B?QnFsMmpLMWovUUtnN3FZLzBlN1pLOE90M0d1ZjBqMFNpKy9ZUlpsVEswVlZC?=
 =?utf-8?B?YkRjb2UxOW1LdzVYaTNvb3JSNEFZbVZtL280NVlmclFpR3FxajFudU9acTVH?=
 =?utf-8?B?UjVMS0dDbXJaQUVDQm56MnJQY1VWQ0hNWXdYNEEvbGgyK3cwK1BvT2gwTUNk?=
 =?utf-8?B?YWRDcDZJcEFwaGsya1UrRlh3cHpPclJnc3g1eWtHL0MwUFdrcTNINklERTZW?=
 =?utf-8?B?RzF6UVdYdkpFRUZVSkg3cGd5RUxMK2JLaVFMWnlXREc0b1RYRWk0Q2xzUFRp?=
 =?utf-8?B?VnhUT2twc2RVc2Era0xkZWFDdzFoTHNBODRzNjdMRDVsZzh5aldNMzFNdlBI?=
 =?utf-8?B?NndCeWZJbXVaZVZ0Z3psNVE5Uzd5ZzlKRVdtWDBPT3BtYnk0SW9DM2FxTC9y?=
 =?utf-8?B?cllvN0tzaTl6dmtRZXZVcHoxVnozQjVrSlgyekVzS3o5a0UyOFRzZDBHRzYy?=
 =?utf-8?B?d2ZqTDhOSjYyMkptOHg0Uy9aa1Zja0ZVTHZvZERaWko0NGVWdnVPU0VRcUZl?=
 =?utf-8?B?MGJhWjJKbnlUYVBLMXVxOXdVVlNCWk92ME5mYm93a05QeS85d2NhZklZUWVo?=
 =?utf-8?B?QnFjeDJIQ1ZjREJXeXU3Sk9ueUpyaUdFNHRad0drTUlNS3dRSVlJRGlqbjRx?=
 =?utf-8?B?MzhzS0NHOXo0SFVqdDBPYXlSUldEamNqQkNrUm4rMzNLVE1CMmJPTm5GUERC?=
 =?utf-8?B?TnpXUEd4bjBzV3FpU3RFNHV5NnhRanczNGhZdnhkdC9pTUNwakJNMWRPTjNW?=
 =?utf-8?B?WisraHhJR3N6NFJJM1M4bGlTZ2FEN3RUek1DMmNtRllGSXZhQlkvdTlFSS9z?=
 =?utf-8?B?NVhBblpIMmE3eERibmFKaWN4dVQwR25hRHUvdWlJMGpjeEhIaU1URUptZ3ZX?=
 =?utf-8?B?U0ZFUjNmbFFlYVBJekxqWk01b2N5ZGpxbU5pdmVORG5sMXBIZ3dyNDBjMTNh?=
 =?utf-8?B?amswMnVrU1paQXc5SjhsWkEwVnJ4dE4yWGpkOE1EV3phQVN3Ui8yKzhIU0Fj?=
 =?utf-8?B?dFRxZzRibWJmbS9MVUFLOEY5T29JSS9XRkFWMGxyNjMrUFZRdFUwVEkrVWRo?=
 =?utf-8?Q?BnOD+BlX+WOjA6FE=3D?=
X-Exchange-RoutingPolicyChecked: bX6sWI4yBm/p/V1fxW9htwvZI7o7smgNnI5XSmg5T80awFw4pIMbHdU4pzN6VKJLBuco5HCgPpZBogRhqmVrUxXr7+2YE8qTjzfZAZyJzEC6HcVG+dZLOqOkeu5cPRp+YSejxsFX/scYyqhBZ2OKBUQ0l/jMl77U66yfeZpAJSsKVLLyupWZ3ML3VnyOkLBcLsvGtY2vxQTVJUvYFAzhcGA9fFggMc30FnjCRVjniPTON2LGP2l1EcCM4F3kqAmHgQkdr1ceahlT9aKMy9B3JIZAEpj0bSlAcR5zUy7dGEBdRwd/pgWkzUH5c9doLZYfMcv/4Hb/OnNgPQv+3xZ1tA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 68fe1bbe-c8e6-4c03-00fd-08df5c817c81
X-MS-Exchange-CrossTenant-AuthSource: LVUPR11MB9812.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:05:32.0891
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uHeqI5XrOOWJtNO6vvIjAgcifV8F0QzMEgxjzTdzL+JieEoYAUJQYk6r/6Ll5vIUifx8tCcBW2/i4v/XHMrlrWbxceCqSQhdA92VMrHU0eQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8988
X-OriginatorOrg: intel.com




On 11/25/2026 3:32 AM, Minseok Kim wrote:

...

 >   @@ -403,10 +432,16 @@ ice_parse_cee_pgcfg_tlv(struct 
ice_cee_feat_tlv *tlv,
 >       ice_for_each_traffic_class(i) {
 >           etscfg->tcbwtable[i] = buf[offset++];
 >   -        if (etscfg->prio_table[i] == ICE_CEE_PGID_STRICT)
 > +        if (etscfg->prio_table[i] == ICE_CEE_PGID_STRICT) {
 > +            /* Strict priority is carried by tsatable[].  The
 > +             * sentinel is not a traffic class, so replace it
 > +             * instead of leaving it for consumers to index with.
 > +             */
 > +            etscfg->prio_table[i] = 0;
 >               dcbcfg->etscfg.tsatable[i] = ICE_IEEE_TSA_STRICT;
 > -        else
 > +        } else {
 >               dcbcfg->etscfg.tsatable[i] = ICE_IEEE_TSA_ETS;
 > +        }
 >       }
 >         /* Number of TCs supported (1 octet) */

TLVs are only sent to the driver from the FW when the FW's LLDP agent is 
active (FW DCB Mode).  In this situation, the internal SW struct values 
are only used for reporting.  But this change arbitrarily sets the User 
Priority "i", that was supposed to be unrestricted, to be mapped to 
Traffic Class 0.

