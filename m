Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796040160;
	b=jiOkT9gc+bU5Ok8Pdt5/GhlD/RDlSMkIXlDlcjsFFyGGom1X5GNfwxqwJv1pK3C9lJsg
	 nKrzJqOI6yLe7XQKpAp0Rjvh+ZSEwPZEwv2NxEf2CM/xhMFKr9vycQWQdB/UT2tOXAPUj
	 9OZwFDBOO7mY0nNSiXpm+cBPuet8wsX8Dth2pQRBV1hPDH35sxye5Vy/jeF+UEsBRk2dp
	 iltZFa34GmH8WOuJVYHWGjUwcddfKDuJGaWEKMvJeh/5l0AAoAmTAyeBdpCLxc1V5U5yq
	 1MLSUOB4NiPBtx+RZFc4bMAsZXM71z7rVyYlZjmbNaPnAdkrs+rSmYeX3fzT/gSmzsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040160;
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
	bh=mdFcRbaaTqlI40onl8pbe36r8q5Jt4oq6ObnTtlza7U=;
	b=W5rYoWcrUFidbq9a3p3tTNPLf2hmWUsX9X41CXChJC9TLYnNViXmCmhpkux6gpQWSPVH
	 Qbl2hIbvkTX4u9Md04I1uhqyJHEnOj1NrcSvxtQ+ih0T5sshNJkv/NokWyoW6jKav+v1P
	 glKb6ckUdxSnY9BZwVymRKHVmn0KXLyEexL+1TVhaw18gYPZOlNWwncgoHZdAbSI0VXee
	 q37//t5RMJLcYFamLr+LGew9mbZGcjUY+mQ4G6Ol6VWxA8gaZuQavTdfjDGml7yvTRL/j
	 0HdUecYuLKOszy3ASOierulBw9FmxefB28FpQm+iJKuIdO2OvuIRS3z8C2t/41dV3cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dhn+Ird6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F805606A31C;
	Mon, 30 Nov 2026 12:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F805606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dhn+Ird6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796040159; x=1827576159;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=mdFcRbaaTqlI40onl8pbe36r8q5Jt4oq6ObnTtlza7U=;
  b=Dhn+Ird67MgP2+1wQM+ffLNgc1nnRaBDdy7fY4JqMYOzMJp8Q5ecLYjD
   3Z7hTOW8AeqfjVwigbWeZ41dEOqUGXzBpaW4Xlg2z0UOzY+rQvVsnErSh
   OjMQfu3ItLIcEZYA3ZLLSuVi0Og/LZI2TPlxr4Aw6q5f5EEubV2ysX1sK
   X3GQcJknKai6HIzlXV43cgbgRvlMUFo1im4oHV37WCKKZL8WlviqDfxJB
   pXK+BfX6tNv0BRzoRkBusKe7N9Xlqvbtai/aYNIqyoRKqvNHr6Sldwgbb
   hID4ryQBYKLhDWyUlKlBLj91Wn3CjCYFOW7O0sq/xV1XvjdHqIOlcISqB
   g==;
X-CSE-ConnectionGUID: oH1aNMG5Q/KGLxKsfj0Qww==
X-CSE-MsgGUID: hGZP4dDQT3m8Aa7zHG3f/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4798601"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4798601"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:02:39 -0800
X-CSE-ConnectionGUID: 38uB4OncQHuhhZD+DwF4BQ==
X-CSE-MsgGUID: mrz7NXyRS9Gc+fko5n9xhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14603694"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:02:39 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:02:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 04:02:38 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:02:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y3P9H8HJrXltHlEWe586cQloYpCj26NuF8COiZ3XeehpJZSj4Plu+U4M9oViNrh7gS7ZQ2tn+o5UJDlusfDgzWkdkq9fL8rQszdNRMNoxBMnDGo8uBELOfHNtctQiX+i1OxcPLgMRZrxSkGdG+iUQyJP/8+yJqgeLtX1IYRWDhX5t1JqCheWkHZ4x8SjbxoeSPO8dIpdMupQ13CJwPjakjtMdJezW9fxnZxQkcOhmRUEb3KtNlrKByoQOMmuZKrrqXsTaK2rNyiQArqxm7Ka6DFjDeP0yKRK9p4w4QBw003B75k/abixkz+vshW1h0zJJr+rfvSVI3tKiqBBWEe/Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mdFcRbaaTqlI40onl8pbe36r8q5Jt4oq6ObnTtlza7U=;
 b=Bqjo9VAlZ2Qek0L7dT3UV+O6NYpjdEr/L9dNYBBWe1FsqfLeQasW/ZfUdSjQCf0G0g47HJL4of5vcItXEV0OcI0l56zPJodlRTsg7bqHQORAQW6AxhJEYvxLrBWy1cPa6ZCh9sZBtZ7X/eybj0HTOynx3f7ySgB9EwOkdOiDg6E1/eOHQrMcIN9xE8WyqKQn5oefu+SFKWTBupV3HL5ufRNb1heVVN5e+zQ65e+hSscN9Jw7iqTPZZEs91G7K5xUA6Z7DALXzBEu14Tnp82qlcY/nzsabiYG6W/V9oebRhTDdcbOzVahYO5OdPx5q7n7H6qD5ZOUL+8bPwOa8O29kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by IA1PR11MB6169.namprd11.prod.outlook.com (2603:10b6:208:3eb::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:02:35 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 12:02:35 +0000
Message-ID: <7bb2db5b-dc6f-4b49-aa19-b8508b6428d6@intel.com>
Date: Mon, 30 Nov 2026 13:02:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: Intel: atom: Fix double unlock in
 sst_register_dsp()
To: <arina.kharlamova@mbzuai.ac.ae>
CC: <linux-sound@vger.kernel.org>, <stable@vger.kernel.org>, Liam Girdwood
	<liam.r.girdwood@linux.intel.com>, Peter Ujfalusi
	<peter.ujfalusi@linux.intel.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Kai Vehmanen
	<kai.vehmanen@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, bui duc phuc
	<phucduc.bui@gmail.com>
References: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA1PEPF00005B8B.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::63c) To PH0PR11MB4952.namprd11.prod.outlook.com
 (2603:10b6:510:40::15)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|IA1PR11MB6169:EE_
X-MS-Office365-Filtering-Correlation-Id: ecd38a50-cc19-4edb-a0d1-08df4ed9d243
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: NGGJHuOcb7OgelT/25gt5DblrnhywVJR3JbwQuqlazI1HgJaqBeWQ8XKIaEPO7Tg4MwOH+8ZtZ1JqEC2EFH7QDMT4IxSMOHhAAwGs1JQSO4tCbRaTo2Tababrf8O08RsGCnveEq5yteyDSN+7LMA1/c3S7B++v2utrNKuHAKBTjC0liknT7cyjkvzX3nyGooVsGC/mzUyEFsK5L67wCH+KTitWswa5h8zCStGT+UocQrnpiJc5x1CNC1M+ZPuWtJqCOWKoN2U8ZX77XCrIHuvJqMyEg1aioIop/Q22IzE/wqN/l0cUCL6yaYtppcSW72IRPIjh1JvpXkqSARG7IJgr3ApJR6MqPOdK2i8fJmNm9IMyyGHFCqJLsvb/PwYguqdSLTvIphe7oEn5GSy+LNq6QLFvDX+TMRRx/mBAAdsmE07mjsDJLyJiifyFQymoxicZ6A8yOXw/Utz2jns14ljUBbRSQ7/1gtOr4s5noEuqZdHmCkERz4PF1CFLGpYetMXxjZeEV+FpWvcSsuWOH1LN9dGDviwfcZ3O+Q+9NwZ4P+ExMkOVZou9jeeE6DJLtqpCN8PEviJBCHxjqPZH4O/LnUXssbwgJdFbsuLPpfVJrdbbqZO0a4KlVkb+YXU9Wp0suAnetIbr+Wd8wKm4n39t/SK0Qm6Fz1eBYbQUk7QHY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGNDNGVWcWd2VHVSUmsyUkdOT29aRWRDTnJOTDQ1RWJ2dGNONDQ3MGFFcFdN?=
 =?utf-8?B?Z3ptdVJLU1AvUUhOeU1kNGV5Qlh5akxZanBqdWRubU5lZGxTelljZXJTNjBj?=
 =?utf-8?B?bTJLOGphWVdBRlkzdzRuZ1dmTkIzYzBrMVV6VVFkaEMyV0FXUUxSWUp6WUkz?=
 =?utf-8?B?V2F6NmY5cHV2MnkvQmt1ZEl6R28zQXd4MnVpUEFob3VPc0hGMHA5T0J4dFg1?=
 =?utf-8?B?OTR5TkFQc3VGcGo0SXlYSitNQkNRdXNDSkk4NHhoSmZ1MlhiWnNRdHJXWmRm?=
 =?utf-8?B?cUF2b1pmbE9qS3BnMlQzSmkxU0FSakJmd2tOaXZXSFNRVnlwUzg1V2FTVFlk?=
 =?utf-8?B?M3RCZ1VXQmFGa2JlU05yNVFoakMxWnVxaHFIVEFPLy9QSGxsTkQwbGlxL2NU?=
 =?utf-8?B?UzdJYnM4T01DdzM1TjRraDVHejVhRFBlODVqSElJem9ZamRyWDlpSi9NOERH?=
 =?utf-8?B?ZGIzeVR3NFBGclVNL3lWTVowTEVoMk5SSHRvWmU2SzB1cHQxaFRzWUVZQVlM?=
 =?utf-8?B?S05raFNkeWMybWFzdldNbDB3cHB3SE9QY2FHVEJCa0t6TGZTKy9HMFp5eDll?=
 =?utf-8?B?MmdZNVVkK2J2VmVDSUYvSlJFaEtvQ2tPWldtVmsxbzZ3dlIxTEdpcWU0Nll1?=
 =?utf-8?B?SjliTnVpUWIySzhoOUNzWHdNdGRPT1BOclVCMnpSKzAzU1hvLzBVakxlYTJX?=
 =?utf-8?B?VllEVFB1dHZZUzF1OVBCRktKVzNxd1RuWld2bzMvV1BQVmZxck44aU9SL3ZQ?=
 =?utf-8?B?NjJuRGFocjU2Q3dNem9jaVhDc0hkY2RuaEZHTHRyUzFOOGhOZVl4Ymt6eGFz?=
 =?utf-8?B?YkpKckUxYjZzdHROVEdqL0tXMTBvbmd0T0tVN3pCR1JMcTFSQVRqTjYwaE8r?=
 =?utf-8?B?STdnQi9tSDV4UzNZckU0djBpQldubVpuNzBEM1NtVW5nZzV4QVJUaTB5blQy?=
 =?utf-8?B?Y3FiL3dyOHdPQUlxMUhrT2hMVVVDNytwajdaOVQ5OVhuc3RLWHhxSnR5ZUdH?=
 =?utf-8?B?TnpZYS9lZERJYkRHQ3BsU0lZWFYrT1JzS2laYW9NL2c5ZTlMK0NBT2N5MzBB?=
 =?utf-8?B?RmJ5K29PNFRmV2RSWkZFUERaUzljZlNndjV6b1VpSXNiN24va1VpTUZpNkwy?=
 =?utf-8?B?ZDdUenFVMDQyUTBpZG95aUJFbGNpSkNFQXBwNkNScXlCUDRMbzNUVGhxZy8x?=
 =?utf-8?B?ZlM0V2ZMTGt6R3dLWW90QTlPa0VyZDErYUR3cjUvUE80WGNMNUNRS1dUTnR0?=
 =?utf-8?B?U2V1cUhrdDR5RmhrZjUxellPNktKNDFMUnVvcGxOc1VBWEkrdlhmcGVGbTBI?=
 =?utf-8?B?UEFxU081YkV0MEVTd1ZQNHZkYkVHcjl0Tlp2USs5OGIzZFc3VnFhUkNBbTVF?=
 =?utf-8?B?SzVnRkpoeWxhZWpualBlRXNUK0FSa1dsNnYwM25kYUFuL2FLbkE1aFoxbWkz?=
 =?utf-8?B?dG0vVHllS2l5b2tNWldJZ0tsYjY2d25rWG1SaXZ5VjRTNTFJa2pJenpFVzEw?=
 =?utf-8?B?WFg5ekpQNGkrL1hBS0MrdmxZUDJzRzUwd3VucFVGWEFYNHlQUFhMeEhOdzJ6?=
 =?utf-8?B?OHZianRuWG95V3hXSjNnbWV2b1ZYS0Z4S0ZDalNFTUtGRGdxWlZCYjZwRkg2?=
 =?utf-8?B?Y0VKaFkrcWdGbWhrWmxIVnJjWmpFSVBnUWdRU25YNTFoT09rRTdQME9FcnpZ?=
 =?utf-8?B?UDJqSEhnbFRJeTczYi9VWG43MnNxa2czZlJPWDFKV2l3TzR6RUxvVVdoVUxS?=
 =?utf-8?B?SzFsZUsyWVRVcEhaR3NESzdUZVpDeTIxQ1RMMFFvcmpWYnNKeE5wSS9sTjlF?=
 =?utf-8?B?bXhJV295QU5Va2t1YWNWKzJmNlQ2SXdwOGh6aXBpYnpPWU9HR3VaL0wyQ2Jr?=
 =?utf-8?B?NkJYeitWSG5kZHc4bThSdktDRmIxU05ubmNibUNCNUV4c2RlMExvU0FYOG1a?=
 =?utf-8?B?WUJFaWNWKzZJNGZTQ25HZ0EycW9veGdXc1U3QjhWWXpzRkNYRWsxU3BMUjZ0?=
 =?utf-8?B?SGRMWlpocWdLNVRwTmZBZTVRcEkyWFppbWhXaERaR1VFZzE5YUdpTkUwc3lj?=
 =?utf-8?B?Zzh2K0J5SWFkVmVqQWdHQlZjSWE5MGxRb01tM1RySDlnZERzNFd6VEMvV3ky?=
 =?utf-8?B?QmVPVDdzWm1oNTNsZ3ZvVWpILzEzWHNUYjNESlVwSi9XNnVhekUxWlpiQ3Za?=
 =?utf-8?B?bFpYbjlWYS9haTJpZndZZngyTlk0SzMvWWI0cEdiNWpJaWh5SG95TWwzQVll?=
 =?utf-8?B?aGFRcm9KS1ZhNGU0RHZsQUxGdTgxYldJekhBcFdHZE5FUUJReXlXbk9KcXNP?=
 =?utf-8?B?VXJvdTJEWVllVHNRNCtSSU5qTE5rSEVJTXpJZU1KZTVlL2FYT3NXWDRJOFVW?=
 =?utf-8?Q?YqmgTXxxfsKSVftM=3D?=
X-Exchange-RoutingPolicyChecked: dzT9AzdWHlIl9WNuCelnF3FZ5WxiX/3F2TbLPQaatZ4AaPGk6pM3BX11ATQKReqc6koy2aR3EdaRKamqYcb08FKRxRkjjQLFZVpr5Q1qZH8yxHULFe7pG4UR3+XSKtunIaJwRGeDAF9x7M7O1VyV2RZSp2ZHi0KpfhsQtUFdb0flzeD17Hf2ovLd2/Ke0Dru7xPrAkMF0OQxZPk45ZzEPA3dLckWa43Y6gImMaBTZkpXNG6rZGSkj6ck3Waj+jWOMAQIw0pR4JTf28+l3YLLO0+1khiSMPFfvn6Ki9J5QPk8yoOK7h9ZP4x2xyi2lApUjjByub5/Gd3HJU7j2aXqLA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ecd38a50-cc19-4edb-a0d1-08df4ed9d243
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:02:35.5058
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8NhFcAxHytrqrTMVVl+x6Rm7tGTFtNo6hGifsGUj7fmeR5/op5IUM1IqlAPTTcRi6Rf0bajy5BRK8LLuDdcJgwVgtvRZI12PTrAQkWutWEE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6169
X-OriginatorOrg: intel.com

On 11/29/2026 8:27 AM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> Commit 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
> replaced the mutex_lock()/mutex_unlock() pair in sst_register_dsp()
> with guard(mutex), but left the explicit mutex_unlock() on the -EEXIST
> path. When a DSP is already registered, sst_lock is now released twice:
> once by hand and once when the guard goes out of scope.
> 
> Drop the explicit unlock and let the guard release the mutex.
> 
> Fixes: 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Thank you for the fix.

Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
