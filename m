Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404988;
	b=VZONQ0S+4coTAm2npcTpXnAdpn4+NMFnpDjF+AQtTyhRkbCobjeGXfF7NJdmrGUtnxSB
	 qh7yzevpVwupRzeM7CMkDcsGLkHZnBsDAy6eSThScufrbBNk+WykCzNUim9mKTQkcPesY
	 KjCg4zlR41H2w0AIHYrLSG16KPkgvqGpKmHEDylqQzoKU0eoVyz6FI1t3otW5P2BhPSkM
	 lZ55o1FP8AVdHMCr9l0dpHt/lTWVgeMxl5ZIkf3pN1KVInilnYnS6iF2TFVjPtsozf1YA
	 DjVLJw776IgqC1rfxYeWWBj2lG/BaiFlhjqdgpBketCohW2dXS7GW7M9jW1ii3GZKmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404988;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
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
	bh=Rgd+a7ed9G6CSyh30dFXbKSNyLy3ya4r8Yw9Zdj3OWQ=;
	b=RcuiLdnTGHpelPnaiI5o0h5VMGQl/7BQ+n9UsXsfp5A8Do3qFJ3FLJNhMRV97AeYQ/cv
	 1nOGHlh1vC3eu0SlJjh0Tqtbe7hOOxAMOKuclEkSb7fLPED97qXu94lPPqU76c/0Sp6PS
	 PcCyvP8QSLixhZQnHDqlbaH9ROuYi2wuJBlI5cCJ9tkyITmLswj5aXZnq6hPmi0h3KBLN
	 sCq9Us7Rxp3tstJNZ3ycvy5m8e9+0qIAP9Srx83IQPLQC+K8VjhAywbcRUSdMNn9ejPZ0
	 fiURQmAqReGWX0vjlIfZ3Tk+ZeqvjknL3rjAfQZt90Mp6mjyO2ecBjCHssB5Bm7wuZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c9T12CaN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991FF606A32C;
	Fri,  4 Dec 2026 17:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991FF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c9T12CaN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796404987; x=1827940987;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Rgd+a7ed9G6CSyh30dFXbKSNyLy3ya4r8Yw9Zdj3OWQ=;
  b=c9T12CaNBVte4c+hXVJf+v/xMu5H5JPJipdhMxXroXPBYKL2JmfBuBL2
   DmJLZ9NoUNUexGj3+xs6L2J6laV0px+QMNLzCydxUs78p3xYU49weuZFV
   SlUSQEbDevpg5kk2f06TXskXySddtOciYeXKf5yepR9mFGtlC2IGrGhMu
   7xrn3NZuCMUX6K6JPdFmAPfMDftoyOJjgFhcbGPY79QRJ9FtjMyvgiY/u
   a++oKpZ6phJ/C0M4m+IGiJ28yDS/OeN5JRiMDZ8c9H5Ah696YNVrMHtD5
   1RXS4ptL7KIjfTLNiKOQLuhcxfQpHZ/KivwXRK1T3pKwFoUf4tHeYDKoE
   g==;
X-CSE-ConnectionGUID: tDwDa/XGTL22LBOyOAtDlg==
X-CSE-MsgGUID: PmkT5TMTQ+St6jZ7ZuzcDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5315377"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5315377"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:23:06 -0800
X-CSE-ConnectionGUID: 72Q0Iv6URI+ru5fa5PkEFA==
X-CSE-MsgGUID: cog+VcyjSf2S8zjH40XLCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14126223"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:23:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:22:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 09:22:59 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.28) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:22:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UcQAk73eCc76jjBCxjvxSWJe1XVUxaTl4NaBn/XUmFKqZJ0g0plq4ntAxlM9jAVqLxkXDMlKzCWJSNIEkduqoGX/ZW2rjjxqMNtX3EYqMHZYHfm5rnUT5hgzFeRG1BwjsmHifgk05cETLiU+wBsB3SjRynxS27eh5d1ClrKSDySl8uecwBuNA++ai/euMqqXUo+ydIrnSbnKuailpPLTRTn2GH2klMcI1013A3ikdAzXhc6DAo3dJJSLNarDGWiHKM/XoZl3TyV0/gN/VgQwcDT97SFB2+o+0FB08/0gntiGANHiF+wvB0mhcFFHFJV+kZgFvLTvQrr4X8UTblwYCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rgd+a7ed9G6CSyh30dFXbKSNyLy3ya4r8Yw9Zdj3OWQ=;
 b=APEkzU6v+yxJlN4RByJyipwtvwRj8A10lpvEILoxCpvJ7gBh3fRP/7WiTkVdTGoc3lIoA2AynChcRjnBv6zxQ8hWxYaD0TYrEgb4L5BxE0/7v++IeZ11eyrfzsnKFw+/ADx9Y8noSJ7Kx85wphnq9WvN/YW2mByNEZ6e9cnifKyuU12KOwCc+JxGAy87qvrHdYWFPpWFK4WfbmbNKUPRxU7QegZWyxKghQBVxFwWH8zhZA1xDHi9l2rXlFXeuvAMX44+V2QNUgORXGvk3pDpmnJCecJ2rFOhqGZ9Q0+Tq1tc9Qdm+xJ5EB7LiVZx8EeGwiq40GtNf1XLxpa4crWZsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5) by SA1PR11MB8279.namprd11.prod.outlook.com
 (2603:10b6:806:25c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:22:53 +0000
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b]) by SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:22:53 +0000
Message-ID: <17b90ff9-b944-4f80-9d22-8c0b58e9a171@intel.com>
Date: Fri, 4 Dec 2026 09:22:51 -0800
User-Agent: Mozilla Thunderbird
From: "Tantilov, Emil S" <emil.s.tantilov@intel.com>
Subject: Re: [PATCH net 4/6] idpf: keep the mailbox up while tearing down
 vports on shutdown
To: <netdev-bot+sashiko@kernel.org>, <anthony.l.nguyen@intel.com>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <tianxun.ng@bytedance.com>,
	<oss.patchbox@gmail.com>, <richardcochran@gmail.com>,
	<milena.olech@intel.com>, <konstantin.ilichev@intel.com>,
	<stable@vger.kernel.org>, <Samuel.salin@intel.com>
References: <20261125225145.4126333-5-anthony.l.nguyen@intel.com>
 <179573641346.3135.10145335142730257135@kernel.org>
Content-Language: en-US
In-Reply-To: <179573641346.3135.10145335142730257135@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0248.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::13) To SA3PR11MB186312.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB186312:EE_|SA1PR11MB8279:EE_
X-MS-Office365-Filtering-Correlation-Id: 09a04111-9a2b-42b4-22da-08df522b3a8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|6133799003|22082099003|261009220027099003|18002099003|261009221727099003|261102123227099003|261026140227099003|56012099006|5023799004|10067099003|261009221227099003|261022105027099003|261009223027099003|261021121427099003|11063799006|261022075727099003|261009223327099003|261021123027099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 0wQkEm/TIyDWR4HXdhMuW9TYX5fMBYK66bjdZmqq8gDqwaz0Z81VJ+YQ/ATrZx4R0Cpe3w9Zf2N6mdKUpl0w335tzKH7VCJcimKHXlgWANk9C99IS+TgWm9l+5zjH+OOkLoKEBirVjZME/LCsc7NjHLkWOlGhzuFb9o7bMfU05JNfDUV4mcH4clkhLv64dN4EdXUTvOeVfptE4vh+3YiAvXAyeTmW/T2ed38L7PE41fWP9NerOYXNGZJlZOXQ7OR+lWEQeNTMj2uQM+DwD2wXeVQagFC4w3Auf0YPkEyFU0j8stmVtRLMQ3lxQaHVfQBfjyGqGkyWY/hg6Z4euN6z23ytOdXz0wOpkMpwSTGH8nDCiRTsJQWAGPcIIBi8S/g54udu12zvK8v0ZeefqZjqPeuA0bC/lW5F15FKsqrVijFkJA1Hl2SS1tyvJMkzoHZucP6LJ7fjo9RbORdBcBYuqZziBakVFOLoaHazwz3J/LBrgLBJeofbMpeH2ulNT15Dc5bCXpagZ93JhQksBFgueehTPfasCMvtXEgdLMXJh2CwFzW3mbk3KQGx6aOzsmuyekTh0Wog51N7l5ZZzfJ6XAP8bepjMqt5v0caEYWdeQbz7L1dcBKGeLbptavq3971LykBRVOXYYuYpWxEk/M2VxtbJvpZMJFk9NCXNMc+6M=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB186312.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(6133799003)(22082099003)(261009220027099003)(18002099003)(261009221727099003)(261102123227099003)(261026140227099003)(56012099006)(5023799004)(10067099003)(261009221227099003)(261022105027099003)(261009223027099003)(261021121427099003)(11063799006)(261022075727099003)(261009223327099003)(261021123027099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2k3amJoMURxT25OTGVFcC9FQ2xwQWdLT2JXQWJFdERxeWRMOCtwLzU3NDFC?=
 =?utf-8?B?czlaVUU4bDBwUHJYb2IvWGxNcE1qZk44eVovRWdCTk85Z201aU1sWUJVTFlV?=
 =?utf-8?B?RHk3WG9XTDdpeHpiSVRvbW9VMHA5SW9CNGF0TDRIVVp5ZVF3SGU3ai90d3ds?=
 =?utf-8?B?R1p4cUloNWd4WEs2OWJRaHFTUFV2dThBN2JYcGJlZGx2T0dBbU8vczRpMzJH?=
 =?utf-8?B?TEtNZTBSV0JKR09JRkRNVi9mNXNMUDVCWGhlYS9iYzVxYTVOdjVxOXBDTnE4?=
 =?utf-8?B?SjZPTzArbm5DRWpJdVFraUd2NHhKaFZlNGxDeWhleWlDN2FKVE1QV1phUGVm?=
 =?utf-8?B?bGZWTEpRcnM4bzc3RS8rN1RnOHBORHlvbUQzWlZoUmtrcVBUdlpxdFZlNG42?=
 =?utf-8?B?cVpNZmE1dHRsLzl3bWFvMUNDSG9uKzFveEljVFQrNmFQbmhnbVZpLzgrckhI?=
 =?utf-8?B?LzhUVFRyOWdXUlVXcWRHMGFRRTdpUGNOa2FBekFnL1lYdDZ0R3NwNjBVam9j?=
 =?utf-8?B?Nm1GdVovSFhLd3oxejh2UEw2Sy8vanpKVkduTzZYbk1GZUFRNFZ4R0lHSGZ1?=
 =?utf-8?B?TG90UEpPNU9PZ1FpTUJzQThTbzh1TWp1RmNvYTNkSkpiWDVJWFJQY3ZzWWJQ?=
 =?utf-8?B?NklHNlovaktCbldKOEdtbkkrN2hyNENvWUpUbW1HMEJpODc3d3JoSlNjbW9k?=
 =?utf-8?B?NlUyKzFUTXRkR3hrUTdySHI3MnRBaFZzdThXZERLenBmQ1FLd0lNdStJZ2VK?=
 =?utf-8?B?YTF5NEpmMmNEVUFJdHMveVZiclhEY21oNlFNUm1zT0Y1TU1JYnFNVTVURDZH?=
 =?utf-8?B?Skl5VGI3aVh0a3YxUnVkS2tjWUNUUXdBeXRmV1VZaVE3bjhyenJuaXZRdUll?=
 =?utf-8?B?UjhxQlRwL3pReU1yQytrK0wweXhLNG04MzdkZmFzV2lRVCs0RWhaLy9qbVlx?=
 =?utf-8?B?VWdsbklYUTFNQVVXSDFVYlpSUndGRXhlUHRvbkdIK1ZUWm84b2xQelpBangx?=
 =?utf-8?B?czVWMVdQMzNsekdONzVyS0NscEd3S1F6VjI2OUdjZnZtSUF2L3htRDBYdlBI?=
 =?utf-8?B?U3F6bmhxWWxESTJZbVUwWlRyTVcrd2V0UThja0RnM2RhL0xiR3UyVU5QMFZq?=
 =?utf-8?B?V2RWdWg1UC9rMk04dWhubW1MUzJhejVYYWowYlpWQVJvamlqdytkVDVJUVU0?=
 =?utf-8?B?OGVhUTROb2NIanFlaklXc04yRk1hOE9pemNZVW1TTXpLN0tibFBFajZ2cys3?=
 =?utf-8?B?dlhNVTZVTm9VWUpnNVNXaVNWdkcrRWpmNndtNU96MmtTRkFtSk9KSmlsU3lj?=
 =?utf-8?B?c2hpQ25SenR1bkhyYk5MRFJxY3NYN1pjTnU5MndPS2cvWFdmVStRdVUrZDFo?=
 =?utf-8?B?U1NIZENZVm9EKzBaV2FlY3R2SmE0eFVLKzl0cktzUjlGRmFtTE9FbU1tWU44?=
 =?utf-8?B?N0o5c2tKM0p4UjZISnFVMWR2UzlCWVk3MURRM29DdGlYQlluWVkzMmtFVUxN?=
 =?utf-8?B?Y3BZRGxTUVk4a0hJRmZuTFNUaElFUjJLMCtFSzRyZ2xubDgrU2M4Wmc4ckRk?=
 =?utf-8?B?KzFoV2ZSZ096STN1TjlTRzI3UFhlcEpJdk9vS3IwOFI3WUw4VmN4V2hOSmV3?=
 =?utf-8?B?QTBIdW81UDNmcHpSdUUvSVQ5QkpURDVtSzNUMTdVTzFxamR0eXpKcUo0UXZE?=
 =?utf-8?B?NW5PeVNIdmRZMGhxRkZOY09VOEkwd3MvbVZKNEo1Yk0xYnB6dGowSFRLYW0v?=
 =?utf-8?B?REt5ZjhCUDJabHB1aHpCdVlxUEhMWXpuWWprenh2UWhnbXh0S0pDTVZibGxX?=
 =?utf-8?B?TDNSS24vNmd2aENrSWR0dE9lS1FjVzVPQkpHWnZzcFFoVkk5L0U0eS9yRDFk?=
 =?utf-8?B?RnB1ZUtnSE4rbEtLV1JxaG1hbk5sSmpsUU82Vk1iWnJtTWtKa3NTNThnaXFF?=
 =?utf-8?B?bWhZWHRHM1JKZDBWZlVpb1l3d1VCS3kzazlqN1BFdjhFbStjN0lKL1BOWENU?=
 =?utf-8?B?WXdMajB4VlhjSm16UlJVNW9wZG83Q01vamx0Wk5jNG1qYmxJNGhQdDRpOEVs?=
 =?utf-8?B?L2xxUkFweUFGeHNkK0tnT3haNDdIampHekdUaHpCWkhEY21ValpqK25KQ3JS?=
 =?utf-8?B?OGE5aXUrd0tuK2RkREZtN3hNY0RIMnRzVUFLRUE4K0R0dEtJaFpVNno3NXdC?=
 =?utf-8?B?RVVJZStZNGtUajFYQzFWRThVWmt2dkhRRVNteGpkeHRqMDA2Vjg2NTE2WmJU?=
 =?utf-8?B?cTcvYit2T3NqalBJV0ZUS04zK2VpZEJ3TUZoWTh1cmVSS3kwVWZhL0didUl3?=
 =?utf-8?B?ejFRN09XMnUySWFZQmN5Z0J3K2hMSk9XMDlxSTRGUHFYY2Q5eUV0YVdjYWFR?=
 =?utf-8?Q?avQisShBxlaNAQNo=3D?=
X-Exchange-RoutingPolicyChecked: me1npY3ZzvcMFNhLYtEYx7kWnuNx+m53Us9SPX6U/cLAWcrBIEZeeCon4P6Gp2HlQU58lN+7SJwK4vvvSHxf71Vp5wLTSVtiZODgudbGexf/+5lk3UBYhNGUOeldBNCXQuBLv1Ff07rZDDG18neJNAzljkIQoQ+ihRfZUhZuYG0odhGICF9N4I/UuWCUHBxzvaRNQPwf+nkx0xByKRzx7G9+jf3LYG+okmSbPjf/Q3O2JNcIRCQUdbEyQ7SEr49fEWQNoJyD9aFfdMxwvZ/GixQ6kmWEyDU3EqEzrBGnyWqAKUX6GGbgrUjmk7+gOMY5iYW6SyVD8LLkELhk6Vgb9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09a04111-9a2b-42b4-22da-08df522b3a8d
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB186312.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:22:53.0522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RXYVtmNUTDylSEqA8rkgscmDyS5UobsoaeXnHaSBqjP5nUvwujhtybFRlCZdB5F/nv3oQjVwqx8k6rREobL0IZ3+7sxfdqFSwXtYNPO10Vo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8279
X-OriginatorOrg: intel.com



On 11/26/2026 3:40 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 3 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix still misses its target when the control plane is slow
>    but alive.
> - [Medium] During shutdown, idpf_wait_for_marker_event_set() computes
>    wait_all as false, because vc_xn_timeout_ms is 500 or 0, below…
> - [Medium] The 500 ms cap and the sticky zero apply to the whole adapter,
>    but idpf_shutdown() shortens the timeout before every other mailbox…
> - [Medium] The shutdown path can now free the mailbox rings while a
>    control-plane reply is still pending, and the mailbox queues stay…
> - [Low] The new kernel-doc for idpf_send_mb_msg() in
>    drivers/net/ethernet/intel/idpf/idpf_virtchnl.c says -ETIMEDOUT is…
> - [Low] The struct idpf_adapter kernel-doc for @vc_xn_timeout_ms
>    (drivers/net/ethernet/intel/idpf/idpf.h) says the field is "set to 0…
> 
> --
> 
> idpf: keep the mailbox up while tearing down vports on shutdown
> 
> This patch sets IDPF_REMOVE_IN_PROG at the start of idpf_shutdown(). The
> vports are then torn down while the virtchnl transaction manager is still
> up, so the device is told to disable and destroy them before reboot. Each
> teardown transaction is capped at 500 ms through a new
> adapter->vc_xn_timeout_ms, later synchronous sends fail at once after a
> capped one times out, and after one SW marker is missed the remaining
> marker waits of that vport are skipped.
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
>> index f214023095ee7..533b069d97f94 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf.h
>> +++ b/drivers/net/ethernet/intel/idpf/idpf.h
> 
> [ ... ]
> 
>> @@ -635,6 +635,8 @@ struct idpf_edt_caps_ilog2 {
>>    * @asq: Send control queue info
>>    * @arq: Receive control queue info
>>    * @xnm: Xn transaction manager
>> + * @vc_xn_timeout_ms: Upper bound for each Xn transaction timeout, shortened
>> + *		      on shutdown and set to 0 once a shortened one timed out
> 
> [Severity: Low]
> This isn't a bug, but is this description accurate for async transactions?
> 
> The only code that writes 0 is in idpf_send_mb_msg(), and it runs only
> when the synchronous libie_ctlq_xn_send() returns -ETIMEDOUT.
> 
> Async transactions with resp_cb set also get the shortened cap through
> min_t(). Examples are the MAC filter, promiscuous and PTP Tx timestamp
> async handlers. For those, libie_ctlq_xn_send() returns 0 right after
> posting. Their timeout is reported later through resp_cb, which never
> touches vc_xn_timeout_ms.
> 
> The idpf_send_mb_msg() kernel-doc says "synchronous". Should this one say
> it too?
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
>> index 129bccaa6baa8..21be83dc82b1b 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_main.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
>> @@ -194,8 +194,18 @@ static void idpf_shutdown(struct pci_dev *pdev)
>>   {
>>   	struct idpf_adapter *adapter = pci_get_drvdata(pdev);
>>   
>> +	/* As in idpf_remove(): keep the event task from being requeued, and
>> +	 * destroy the vports while the mailbox is still up.
>> +	 */
>> +	set_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
>>   	cancel_delayed_work_sync(&adapter->serv_task);
>>   	cancel_delayed_work_sync(&adapter->vc_event_task);
>> +
>> +	/* Bound the teardown transactions started from here on, so that an
>> +	 * unresponsive control plane costs a single timeout. A reset or a
>> +	 * transaction that is already running keeps its own timeouts.
>> +	 */
>> +	WRITE_ONCE(adapter->vc_xn_timeout_ms, IDPF_VC_XN_SHUTDOWN_TIMEOUT_MSEC);
> 
> [Severity: Medium]
> Can a transaction that has nothing to do with the teardown pick up the
> 500 ms cap here and latch vc_xn_timeout_ms to 0?
> 
> Only serv_task and vc_event_task are cancelled before this write.
> init_task and stats_task are cancelled later, inside idpf_deinit_task():
> 
> idpf_deinit_task() {
> 	cancel_delayed_work_sync(&adapter->init_task);
> 	...
> 	cancel_delayed_work_sync(&adapter->stats_task);
> 	...
> }
> 
> idpf_init_task() never checks IDPF_REMOVE_IN_PROG. Any message it sends
> in this window, such as idpf_send_create_vport_msg(), gets the 500 ms cap.
> 
> In idpf_statistics_task(), the new test_bit(IDPF_REMOVE_IN_PROG) check
> and the READ_ONCE(adapter->vc_xn_timeout_ms) in idpf_send_mb_msg() are
> separate reads. A worker can pass the bit check before set_bit() and then
> read the timeout after this WRITE_ONCE(). That GET_STATS is then sent with
> the 500 ms cap.
> 
> If either of these times out, idpf_send_mb_msg() writes 0. Once
> cancel_delayed_work_sync() returns in idpf_deinit_task(), every vport
> teardown message (DISABLE_VPORT, DISABLE_QUEUES, DEL_QUEUES,
> DESTROY_VPORT) then fails at once and nothing is sent.
> 
> The commit message says "A request it already has waiting ... keeps its
> own timeouts". Does that also hold for a stats worker that is past the
> flag check but has not read the timeout yet? What about init_task, which
> has no flag check at all?
> 
>>   	idpf_vc_core_deinit(adapter);
>>   	idpf_deinit_dflt_mbx(adapter);

Not from init_task. It is queued only by idpf_vc_core_init(), from
vc_event_task, and by itself while it creates the default vports.
idpf_init_hard_reset() does not return until init_task clears
IDPF_HR_RESET_IN_PROG, and idpf_shutdown() waits for vc_event_task 
before lowering the cap, so init_task has sent its last message by then.

A stats worker past the flag check can send one more GET_STATS with the
cap, as can any other sender still running; the commit message refers to
requests that are already waiting. That sets the cap to 0 only if the CP
takes longer than 500 ms to answer, the slow CP case below.

> 
> [Severity: Medium]
> Can the mailbox rings be freed here while the control plane still owes a
> reply, with the mailbox queues still enabled in hardware?
> 
> Before this patch, libie_ctlq_xn_shutdown() ran first on shutdown, so no
> teardown message was ever posted. Now the messages are posted with a
> 500 ms cap, and once one times out the rest fail right away. The code then
> reaches idpf_deinit_dflt_mbx() almost at once:
> 
> idpf_deinit_dflt_mbx() {
> 	...
> 	if (adapter->xnm) {
> 		libie_ctlq_xn_shutdown(adapter->xnm);
> 		idpf_mb_clean(adapter->asq, true);
> 		libie_ctlq_xn_deinit(adapter->xnm, &adapter->ctlq_ctx);
> 	}
> 	...
> }
> 
> libie_ctlq_xn_deinit()->libie_ctlq_deinit()->libie_ctlq_remove()->
> libie_ctlq_dealloc_ring_res() frees the ARQ and ASQ descriptor rings and
> the ARQ buffers.
> 
> Nothing in libie/controlq.c ever clears the len/enable or base address
> registers; libie_ctlq_init_regs() is the only place that writes them.
> idpf_remove() calls trigger_reset(adapter, IDPF_HR_FUNC_RESET) before
> idpf_deinit_dflt_mbx(), but idpf_shutdown() does not.
> 
> If the reply to the timed-out request arrives late, could the device write
> a descriptor and payload into the freed ARQ memory, or read a freed ASQ
> send buffer?

This was already the case prior to this patch and this patch narrows it: 
requests already in flight are now waited out, and with a CP that 
answers within the cap every teardown reply arrives before
idpf_deinit_dflt_mbx(). Only a CP slower than the cap can leave a reply
outstanding, the trade-off described below. Resetting the function on
shutdown would be a separate change.

> 
>>   
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> index 854eb1f1ada4c..e7a8ccbc35857 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> @@ -195,20 +195,32 @@ static void idpf_prepare_ptp_mb_msg(struct idpf_adapter *adapter, u32 op,
>>    * Cleanup the mailbox queue entries of the previously sent message to
>>    * unmap and release the buffer.
>>    *
>> + * The transaction timeout is capped at adapter->vc_xn_timeout_ms. Once a
>> + * synchronous transaction with a shortened timeout times out, later ones
>> + * fail at once instead of waiting again.
>> + *
>>    * Return: 0 if the request was successful, -%EBUSY if reset is detected
>> - *	   or Tx control queue is full, other negative error code on failure.
>> + *	   or Tx control queue is full, -%ETIMEDOUT if a shortened transaction
>> + *	   already timed out, other negative error code on failure.
> 
> [Severity: Low]
> This isn't a bug, but this text ties -ETIMEDOUT only to the early-fail
> case where nothing is sent.
> 
> The function also passes back -ETIMEDOUT from libie_ctlq_xn_send() when
> the transaction it just sent gets no reply in time. That can happen with
> any timeout, including the default 60 s.
> 
> Should the doc mention both meanings, "message never sent" and "message
> sent, no reply"?
> 
>>    */
>>   int idpf_send_mb_msg(struct idpf_adapter *adapter,
>>   		     struct libie_ctlq_xn_send_params *xn_params,
>>   		     void *send_buf, size_t send_buf_size)
>>   {
>> +	u32 timeout_ms = READ_ONCE(adapter->vc_xn_timeout_ms);
>>   	struct libie_ctlq_msg ctlq_msg = {};
>> +	int err = 0;
>>   
>> -	if (idpf_is_reset_detected(adapter)) {
>> +	if (idpf_is_reset_detected(adapter))
>> +		err = -EBUSY;
>> +	else if (!timeout_ms)
>> +		err = -ETIMEDOUT;
>> +
>> +	if (err) {
>>   		if (!libie_cp_can_send_onstack(send_buf_size))
>>   			kfree(send_buf);
>>   
>> -		return -EBUSY;
>> +		return err;
>>   	}
> 
> [ ... ]
> 
>> @@ -219,10 +231,15 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
>>   	xn_params->xnm = adapter->xnm;
>>   	xn_params->ctlq = xn_params->ctlq ? xn_params->ctlq : adapter->asq;
>>   	xn_params->rel_tx_buf = kfree;
>> +	xn_params->timeout_ms = min_t(u64, xn_params->timeout_ms, timeout_ms);
>>   
>>   	idpf_mb_clean(xn_params->ctlq, false);
>>   
>> -	return libie_ctlq_xn_send(xn_params);
>> +	err = libie_ctlq_xn_send(xn_params);
>> +	if (err == -ETIMEDOUT && timeout_ms < IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC)
>> +		WRITE_ONCE(adapter->vc_xn_timeout_ms, 0);
> 
> [Severity: High]
> Can a control plane that is slow but still alive leave the device in the
> same state this commit sets out to fix?
> 
> The first synchronous transaction that takes longer than 500 ms during
> shutdown sets vc_xn_timeout_ms to 0 for good. From then on, every
> idpf_send_mb_msg() takes the new early return above. Nothing is posted to
> the ASQ, nothing is logged, and nothing resets the value.
> 
> idpf_vport_stop() ignores these return values and frees the rings anyway:
> 
> idpf_vport_stop() {
> 	...
> 	idpf_send_disable_vport_msg(adapter, vport_id);
> 	idpf_send_disable_queues_msg(vport);
> 	idpf_send_map_unmap_queue_vector_msg(adapter, rsrc, vport_id, false);
> 	...
> 	idpf_vport_queues_rel(vport, rsrc);
> 	...
> }
> 
> idpf_deinit_task() tears the vports down one after another. A single
> timeout on an early vport, for example on DISABLE_VPORT, also suppresses
> DISABLE_QUEUES, DEL_QUEUES and DESTROY_VPORT for that vport, plus the
> whole teardown of every later vport. The device keeps those queues enabled
> over freed rings.
> 
> If DISABLE_QUEUES itself is the one that times out,
> idpf_send_disable_queues_msg() returns before the marker wait:
> 
> 	err = idpf_send_ena_dis_queues_msg(vport->adapter,
> 					   &vport->dflt_qv_rsrc,
> 					   vport->vport_id, false);
> 	if (err)
> 		return err;
> 
> 	return idpf_wait_for_marker_event(vport);
> 
> The rings are then freed while the CP may still be processing the request
> and writing markers into them.
> 
> The commit message measures the slowest transaction (DEALLOC_VECTORS) at
> about 300 ms on an idle system, against the 500 ms cap. It accepts an
> incomplete teardown only for a control plane that dies.
> 
> Would a larger cap, a cap that does not stick at 0, or an overall time
> budget for the teardown avoid this?

Yes, if it takes longer than the cap to answer one teardown message: the
rest of the teardown is then skipped. That is no worse than before this
patch, when none of these messages were sent on shutdown. A larger cap, 
a cap that does not stick at 0, or a time budget would each let a CP 
that does not answer hold up the reboot longer, which is what the cap 
bounds. 500 ms is above the slowest transaction measured (~300 ms). 
Since the goal here is to both send the messages to the CP and not hog 
the shutdown process should the CP becomes unresponsive, or is just not 
there at all, this patch seems like a decent compromise on both sides.

DEL_QUEUES is not sent on shutdown, only after a soft reset sets
IDPF_VPORT_DEL_QUEUES.

> 
>> +
>> +	return err;
>>   }
>>   
>>   /**
>> @@ -372,6 +389,11 @@ static int idpf_wait_for_marker_event_set(const struct idpf_queue_set *qs)
>>   	struct net_device *netdev;
>>   	struct idpf_tx_queue *txq;
>>   	bool markers_rcvd = true;
>> +	bool wait_all;
>> +
>> +	/* On shutdown, once one marker is missing, don't wait for the rest */
>> +	wait_all = READ_ONCE(qs->adapter->vc_xn_timeout_ms) >=
>> +		   IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC;
>>   
>>   	for (u32 i = 0; i < qs->num; i++) {
>>   		switch (qs->qs[i].type) {
>> @@ -381,7 +403,8 @@ static int idpf_wait_for_marker_event_set(const struct idpf_queue_set *qs)
>>   			netdev = txq->netdev;
>>   
>>   			idpf_queue_set(SW_MARKER, txq);
>> -			idpf_wait_for_sw_marker_completion(txq);
>> +			if (markers_rcvd || wait_all)
>> +				idpf_wait_for_sw_marker_completion(txq);
> 
> [Severity: Medium]
> What happens to markers that are late rather than lost on the queues that
> are skipped here?
> 
> During shutdown, wait_all is false for the whole teardown, because
> vc_xn_timeout_ms is 500 or 0. Once one Tx queue misses its
> IDPF_WAIT_FOR_MARKER_TIMEO window, the remaining Tx queues of the vport
> are never polled. Their SW_MARKER bits stay set and their completion
> queues are not drained.
> 
> idpf_vport_stop() then carries on and frees the completion rings, while
> DESTROY_VPORT is sent only later from idpf_vport_rel():
> 
> 	idpf_vport_intr_deinit(vport, rsrc);
> 	idpf_xdp_rxq_info_deinit_all(rsrc);
> 	idpf_vport_queues_rel(vport, rsrc);
> 
> Before this patch, each queue got its own wait, so markers that arrived up
> to N times the marker timeout late were still consumed before the rings
> were freed.
> 
> If a remaining marker arrives late on a completion queue other than the
> one that was polled, can the device write it into a completion ring that
> has already been freed? The commit message describes the shortcut as
> intended, but it does not cover late markers.

Before this patch shutdown sent no DISABLE_QUEUES at all: the 
transaction manager was shut down first, idpf_send_disable_queues_msg() 
returned before the marker wait, and the rings were freed with the 
queues enabled. On every other path vc_xn_timeout_ms stays at the 
default, wait_all is true and nothing changes.

The rings are freed after a bounded wait on every path, and a marker 
later than that wait lands in a freed ring. On shutdown the wait is 
shorter on purpose: a CP that writes no markers costs one marker timeout 
per vport instead of one per queue (32s for 64 queues).

> 
>>   			markers_rcvd &= !idpf_queue_has(SW_MARKER, txq);
>>   			break;
>>   		default:
> 
> [ ... ]
> 

