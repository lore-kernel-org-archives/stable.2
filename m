Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760694;
	b=TAn6OzklL2/C2fhXj6iYIBuvoZP+kXzx95rRZApvCWoEwPkt7shuhrim5kNoyMf4NZPF
	 97w0nknpDwSYCCkOf1gxGEE8FnBVX46SJOScIIeZF2lnxscADyApNAXQoR+x+ooprK8SM
	 fBTcVTz05bRr7UyBalgcQtQyBc7PezJOy8xmbhpiqFrAJF6aOUZSSGq5RDoYFYwasSfk4
	 iumkiQaexqwUxLdnQAu69TGHfWU5k2mp3GoMd9TYiq07Oc2JD8ARzVaN1tVumX9RK/gkb
	 S8ChPUaP7l/Z3u92UWobemwRFsFdd2+zjV0FCov0nuMv5Hqci8gLEHWWO9d+SDUOCpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760694;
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
	bh=9zM+IsZs0dl99/MiGC1LBB423+2CYTXQM7cI7+/WA2o=;
	b=5KenJF4IVVPB/kqrgUP56gyjayLeHwcHmjLlZ0G2KWRavBGr+NqqC1pBQzZ3RpMayibR
	 yjmbZ8iMxmceCvOKXBpXlEbnK7XTtZcy0yRueOofksJ6iGANgELzj0kd8HvoZVLskWSXC
	 44nxympXTiooRHdT03iq2h9JwQsNLEB94uDISfRoSZGdxL04+gk2fW0cWwCQ9m43clSme
	 +2EnUKC/Vff+TXafx+qJrKO9rhuAKAUedeQubG54pxZBoinEZ22Ffgr7EpvWQ+ddKTEp+
	 gkPg/l6eOtp7n69qGNfZFnWhl6zjp2sjLgyjqkX+JStSchufQhQoCNKQfB3N0QgRnpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZELMz8xv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADE4606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZELMz8xv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796760693; x=1828296693;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9zM+IsZs0dl99/MiGC1LBB423+2CYTXQM7cI7+/WA2o=;
  b=ZELMz8xv0nHwcW40F9GhA9skx61EDC7/E4tzOtwzw6gtC/QmARGns0XJ
   zFeUHCGKN7od0kalCnmLZDZf/XgV8PKfANQgTRAjsERrR/hsrpjtJUO1n
   Zu0ccMZPAqovmqdupBxwrzDB7CWupvDqoafWoqLxWyqKyL60Wzh8LO51E
   7SFkFely74Lxp3uxb1N5q/jn6RCzT7rzlH+bRpxFz90ogH4W/aa0y/AtK
   U2KPmuRgxyazvX1thqvrHHI1w5wzk9e58Yc1bVlKqgWDibBLjrhfgcJCz
   o2SFrp2bJjaTz8x5DJ+0bxS5PhnIKsx4M6hOBsQQJo/AdTxW89UCqDAdc
   Q==;
X-CSE-ConnectionGUID: PAo4GvU8TLGsyPu7H65bDw==
X-CSE-MsgGUID: JapvCAS3QEKFY3jnG5zTJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5625062"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5625062"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:11:33 -0800
X-CSE-ConnectionGUID: h+wqoYK0TWaCGZYvPchqqA==
X-CSE-MsgGUID: K9HWf8n4QFi3goLAJgxROA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15671126"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:11:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 12:11:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 12:11:32 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.23) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 12:11:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qnnjaIdo4GFiTMPcN0VYaS5kDgaOxHAK+kBXKCYP8qwkiN3ifreDpGwN9kdLtOKvkOiTg4r8771zmqQE60mbzY2IopNk2YXcfk4eMKj3Z0WL/XxjYV5kRyjqHIUF91WBb2WH9LEn0eHjwyH3QCZsonkQX6ODb0NLqjxuPIJ67l6OUWoNnQJvn0n0FlImcKr2dzRR9Tp8M3GBfvfpyv7wPfGQLwe02CETih9kLyF1J7w8xBGR7JKil1c+jDUrG6JWvTktYbFW7EItTRJax7wSknBsZcBrezLkjNIfmEx0jWGZjNW0Xs8+TmcS3U6kPXkucIdMqvGUp6gEOtPVHUKAlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9zM+IsZs0dl99/MiGC1LBB423+2CYTXQM7cI7+/WA2o=;
 b=Xp0fYGXxMvW5a7B78u73jjh4dQ+TUlF6Yk97SSN6OJ4yQVczl5DfL4UmsaAckgZ48pA0ruuOgYTTNEx/+otMfVp2t2EZ1J+vTp78ptOi9gr5IXAIVXQ/djai3IUvgCNIAtY42ehgxnfeEwW0ugMZ3RO/Y8pcnu3Y+DFxjoOc5Lkrow7MkcTej1novVsyAeLM3MPKC5QyYOFMNiydHwfkYaSxerZk7xb8dssegkEh8jLzaMY3HNdUISEHcPacmecixbN6P73fN9NG2Vk3LF8xavUwBl0a7Y6gX7xp2NFF+3YyMr7Fc50ClBQJ2HETEkL+NHqOLi/ftpchUBhk2Q1eUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f27) by CC6PR11MB666330.namprd11.prod.outlook.com
 (2603:10b6:170:20a::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 20:11:30 +0000
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::5764:cf1b:d552:2b14]) by DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::5764:cf1b:d552:2b14%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:11:30 +0000
Message-ID: <c3d35829-a4ae-47d2-a4eb-4f541c2f35c6@intel.com>
Date: Tue, 8 Dec 2026 21:11:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling
 acpi_bus_init_power() early"
From: "Wysocki, Rafael J" <rafael.j.wysocki@intel.com>
To: Sasha Levin <sashal@kernel.org>, <stable@vger.kernel.org>
CC: <regressions@lists.linux.dev>, Mark H Weaver <mhw@netris.org>
References: <874icvjqzl.fsf@netris.org>
 <2026-12-03-1-daily-reply-0008@kernel.org>
 <1ec43951-e7b0-4168-aa46-f8cd14396cd3@intel.com>
Content-Language: en-US
In-Reply-To: <1ec43951-e7b0-4168-aa46-f8cd14396cd3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR01CA0044.eurprd01.prod.exchangelabs.com
 (2603:10a6:803::48) To DM3PPF63A6024A9.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM3PPF63A6024A9:EE_|CC6PR11MB666330:EE_
X-MS-Office365-Filtering-Correlation-Id: d6384aeb-8a5c-42a5-c5e8-08df55677296
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|22082099003|18002099003|4133799003|56012099006|261026140227099003|261028144727099003|261026121527099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: adHTSl/GSswd8+GOjJmRtWT9LQ3eSIUtHpsDXShiv0+/DQTeRECslk61YueJ0tA1MkQTg4ZgtkAF7Lb/kiP9j+EQnAXZ0/LyirOkhf0sAeffRIn6uJ3We/3dEJbB5yWMfDo9IWZhpzUGeJlMka/SnmeVNUHycOKurDZWf5T//2B8XmR4o1CTgcUF02kj6OaEHn+cXZIRaQC+XlVkZfWGhiqnitwYq+gE9gmkOJlvMAEkNhsqW8reA0wueXLCyoWqqYYfcUxbWAmW82lK6uB1pyBKQZewjJPUhiwmmMz8I3Oi0Tne25AFAnBxGZvcb6+c//2/OG3ief4dmbYAxHPsWKkWx+EO4tzgKzwQbxN3054h978ft8kNvd5puT3ILfzgiA35EpLz795BebvSt7ZUAgLEHzIvqfBFleZ0fRPuzku8+JUnQZPq8NVePqD22zRWqlnbKwMuUoybnsczzvJCfRME2jsMb6KovkJN9OJL/asweib9ygCOm/yEdgPuf8p3knJ06q6syVoTUqeKbIfh+krO6t4t+zzEAVlIvpUaI6nbVDI7/J1oTiZppiYCY1zOOrAPftL254mnrpjpwT1QbtwQpO/iqx+M8OJqYvdXaJYgLk38kGEh0BS7PdwfVRcS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF63A6024A9.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(4133799003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUZuazZTb3RhMWIwNlFxVTcwUXZNUFI5RVFGT21WWk5MdUlKTlVJQVdDbFJo?=
 =?utf-8?B?R0Jjc3g2T2s5K2locTNyTndUOVdFdnRSU0U5NHc3cks5QkJXeHQyV0VQQ2tn?=
 =?utf-8?B?dDBwRi9ONjBVSHMrZllPYmZrTE9ZdGtnY0tzTlpobWpJVTdXRWRVSHhRcnFn?=
 =?utf-8?B?S2tITmpLbVRnY1F4aTBnbk5iU1ppYmxqZGtNKy9PTk4ydnk1RlJldTJ1SkJX?=
 =?utf-8?B?Uy9FU2tVdHZMaWpIejE0bUpvcFR5bVZ3NTFhaXptZHVPSVdBY3pyVFRVN1Nn?=
 =?utf-8?B?SEdRbHRjZnowRWEzbGZNb0xnWDVvVTdZZ3ZKMExDcDhyUm1vUnExUFYwNGlU?=
 =?utf-8?B?T3RvT2pPVk9lWitXK3I3NWtKcmdvQUtzUnpnKzV5QkNtUUx3WGRad0JQTmxS?=
 =?utf-8?B?bUdxYW9aaDhEdXA1b1Vjem1PaGV2cGN3OFBXd2p6MFNxVStjUWNPTkx0bVla?=
 =?utf-8?B?Q3pFdEQwNkZQa2tsd1pJckFNQmk4cm5NV29TR1FDeVdNOG4xL0k5Wk84TjE2?=
 =?utf-8?B?UmNWZkUyMFVJVU5ob0pQaGEvdWxBVksvVnF6Ykg1YkVkL2pRTlNFRzVMMGdT?=
 =?utf-8?B?MGRwVThVenFvYlJBVFJ6TmcwWm5zUmNCV01KcWV1RUNWUGxsOU5LVE01S0Ji?=
 =?utf-8?B?TFRKdCt4K0tpcnBMdWExeG80U2cyRFpUMTZTTHhrUVlPYmlMSGhSRmIvMERu?=
 =?utf-8?B?YyszdnZCMDlYeU5IQ0REVmtGN0RsM0paUlhFdU0ycU50WDZ4WVYyUEZUY01i?=
 =?utf-8?B?UnlwNTIyWGoxVkdiZXNJME41VFh5d3BnbUZGek1NTW91ZmViYTUvK2wvbHNo?=
 =?utf-8?B?VzZyMUZXYTVGeHRkNGFML3VzT01oTjgweWtFV0dyUlg0UG5vWlVnQk1GR3FU?=
 =?utf-8?B?cDJYWGRJS2dxcUtFOFcwWGZLSlV6eE9RVlpIVmRxM012NnpoVVgzRXFFaUxV?=
 =?utf-8?B?Mm0yZk8rTS8zRS8wbUlyalRuWU1KM244Zk1sQzBhQm0zNmNMaUM1SHN3cGh1?=
 =?utf-8?B?RVpRK1gxWFhTZDhFTnlra0hVcnpZVE1GeVFEbkVJSXE1RjRoTTQxME1ieWRa?=
 =?utf-8?B?d0ZMT3hvc1dlMWU3MEd6SGFKM2M5ZzFlTmY3MTc5R05udEp6ZWxBclFqcHph?=
 =?utf-8?B?b25xRU9uRWNxSDFjNmdBVTV4T1dNeDVvcFQ4NlJ0UWo1bDdjZmlRam1NSHdH?=
 =?utf-8?B?eDNUU2FNTE4weG8yVFdNN1JJVGlUd0pjbFFrTkoxYStFN1dlSWEyQUtlTWY3?=
 =?utf-8?B?UjZtTnpvdHdWNzJRcTQxLy9tdGtENllUSGtYYkFlRmxDZFBISkppVFBGMzVt?=
 =?utf-8?B?S2p4d1VCaE8wY0pjUWhUa2wyKzB6QUlWSTRkNS9yd29RSitUbmduQnAveXpV?=
 =?utf-8?B?bEl0SUtOcHBINkNvOTYrKzdmTGhDOStpaUIrQU84cC8wRHdTM2owbjVPeHpO?=
 =?utf-8?B?TDJSRlpiVHBvR3Y2VnNNN0RyUithYzRLRUEzOTR1Njc0ekJQWWlaY3orcDY3?=
 =?utf-8?B?MExGbmFXZUxEZzIzUUMrdEF6OFpvZ2ptOXEzaUE2aGkxYzN0djh6NkhqcEJu?=
 =?utf-8?B?YzRTSEhyZ0JNKy9MVFM3d1RlR2NhWWFYTk5TZWRjTCtHcDZ1NnpobnY5NVBK?=
 =?utf-8?B?QU1jVUhIYi9yVGpSZHV2TUlMMlFZdCtvV01YRGRMTG02TkNxTVNaRE12ZEEw?=
 =?utf-8?B?UnJMRGlrNTBkclhlRTBObzVYTjNBbXRmZ3RhVzB2NmE0Q3VlUytXMU9pdGVO?=
 =?utf-8?B?MXRWb1ZYeEJoeDE3ZHgrMDBGR1FHMWxNTjhKblVJN0g5bjNKOU9Nbys0aWZo?=
 =?utf-8?B?Z0tmaWNhMjNha3NTYWV3STBDTlN3aXFMZnoxU284R3pXRDFLU29qYWF4Uncv?=
 =?utf-8?B?MmdIUmFpTVJnTS9QeEJXSEpMSXdDSGlVTEJnZURkbDhCTUZoS2hZaWJJMGdV?=
 =?utf-8?B?WHNTS0ZLUjZkdlFWc0RLTkpjaTBMS0IrTkVrL0hxTXJmWCtIbEJTSUVsbGJ0?=
 =?utf-8?B?L0VPeE1KRUx5VkZ2akJBQzZDN2hOOUEwYUVSR2RpVE9wZE1LbUg1aXRJTkJq?=
 =?utf-8?B?QVVzeDA4MTlxSSs0bkRzbk5iVlhIMGVGYzRHbmtmNnh1N1V2enpMaFdabnpW?=
 =?utf-8?B?MVo3dnFKV0V2emtlaGMwd1JRcXArMm5NTkJHTFZwbjRMNjB1N2pYNUs1Qm85?=
 =?utf-8?B?RTFFNysweGY2QzdGVnJRNDZvTXVIRmlmYzV2SVFSU1AxY0l0ckZ4c2RjT21D?=
 =?utf-8?B?a1JpbTc0UEV4OVdBcnZjOGllWmZmZm1WUlp3WXBhdlZ0K3FGUHB0anZzeTJy?=
 =?utf-8?B?T2s2N0N5UkxxRStFZ2FLUnJ2UDdnKzU2WS9ocHVZaHdYOTlyZVB1aXkwc00w?=
 =?utf-8?Q?UMuKftkHmDHBmeUI=3D?=
X-Exchange-RoutingPolicyChecked: HTn3xxmKipxNqaPLr3RkJ+o35CapK/qwJ32Nad8qtwptA+pPAG+8JZgHurxt6m/oYcLYPZK3IVRx2v6hpGC4I1ir4y5qUzNPK3oZoP3WRZ33Z4Cmb01+z4ozhSjBuKATCyQ+M2ngKSpNizPuyocZBzzD/gy4DnTSzN10qvgW/Wl5BWPRDccHDimGLHs3ZwdmznZpg6hW91JACJeqvd23MGf6JTjrXk4zsbJXq5ixTFRb5NLBBed+FI2q3WWSuFwXvWM73g8l46LDVITv7ishSUbJzwJWdG//iteqxzh+xjOGaC3jzA0pZ6wbSu8P1aNZ9SXJIaI6EFcgY2+Q20f7FQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d6384aeb-8a5c-42a5-c5e8-08df55677296
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF63A6024A9.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:11:30.3898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: imG8Sc1BX5ns3hmNAKYPRPofBwBT5lqyfhdpvP0b1ldUYFmBiAaZhCF3POaHI4RqFHxFw1hv2i79oOTjgRrL6kVxhvHdJOijEOxY4qPE87s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR11MB666330
X-OriginatorOrg: intel.com


On 12/3/2026 10:01 PM, Wysocki, Rafael J wrote:
> On 12/3/2026 2:47 PM, Sasha Levin wrote:
>>> Git bisect between v6.12.118 and v6.12.119 indicates commit 
>>> 4c20b872f666
>>> "ACPI: scan: Stop calling acpi_bus_init_power() early" as the first bad
>>> commit.  Reverting that commit on top of v6.12.119 or v6.12.120 fixes
>>> the problem.
>> b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent
>> devices") fixes that commit and is queued for the next 6.12.y release.
>> Could you test v6.12.120 with that fix applied, and current mainline as
>> well?
>>
>> Rafael, does this need anything beyond that fix?
>
> I'm not aware of any other issues related to "ACPI: scan: Stop calling 
> acpi_bus_init_power() early".

Actually, I was wrong, please see

https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com/

I think that dropping both 4c20b872f666 and b91ad39f29ce from 6.12.y is 
the way to go as they turn out to depend on additional changes in 
behavior present in the mainline.


