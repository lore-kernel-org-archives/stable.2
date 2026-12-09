Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860094;
	b=ZGrhXJa3qSjAF5Q7y/3LqPEyyDpPWEOhlI99huqYLPFPklHszownLo+5ucmIfH4yYdpK
	 Ewxk4Iqmlkau4kT2g5Z4VaFP8SRU6RNwC3qpSwBSxbF6E04v5rcLU8Pch+v06DTuWrNpK
	 exP1c62tQtLPob52tpiuGczGW/eckE4ptUbrtw+zWndW1d5G0U1Y1tIE5BJjdzbTN51rt
	 ixKifAu7gu469xU3oHLtSZ2kwbCx4e3cDwZqQfOXtXcvQFqeEwqTitBS0UdMpyVVGfCDT
	 xVMAklxQyS4AN+17x+loOImXJoN2+UhzIiLLfLT186phqMkRNaeosC3fqo3Zbw5IVXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860094;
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
	bh=OtPlUbM2ZayEISiLiknzRrajedr3sS4Io7gB7Bc+z6A=;
	b=GEQEUqqcp/Z4dhtvZk+PneaF/YAl7et7bPAMVq2mFRT9DiHQoH8sJL0CpuOawNElwKwm
	 vchxpRl6iO4DLeWdyuZ0FSZvvn8dZaGv958HURx4GueGJFzJA4OyexpfaaOHdOmfimOmQ
	 oVZKXspMNbNnzfkp2UlIuC1W4JYFkm5Npx6voHZ6+NCEoGLyXbarSsT73CeiTx7iO//79
	 rvV9JKaV97O7bp8SLwZObrDL7cD/nSKcY9kgiw763Q6g3BRvm5BBcMFEvDXoqm5W9agrC
	 4dCt3IuPn467uIZnsK+fUsXfqDXv247fBzpFXYO94QfMnVUm47jr6dSnedfo/178o9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBPqzbE+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E744C606A31A;
	Wed,  9 Dec 2026 23:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E744C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBPqzbE+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796860094; x=1828396094;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=koLVcQ1YblV4J9ORzOROHurMD6UJ96WByFUGeoZ7ong=;
  b=OBPqzbE+GeuKNwBcW3PjOslG3KAlJJdRwEUBagxbZOnuGWHXZ4tkglv+
   lrKhSN95sjC+8H+pdYPDD+6GtzpPYsuurg3lc4j3LM3sOEDouusSsFjCX
   kgo/PPNGhLVt69NQ6vaO/PdoHVgff1iT6JSzTUF/tWQnq8BlCaEIUcp0l
   OpbqpbZqLtqIUkwrlnbU7l9ELQi3uZxRdzdSC8p0ANYkU6GaL9hmuImtI
   pFv2EJW1FcuTa8K5MPPRbSWQ06anVv4fRGTEGGiZzr6xXv7G3bVOjTanw
   TX4A+mvYdy76rcSLIkLfnrYvjnPZqvAEbMJq+HD8ei4RjMAQwyr1sxHbj
   w==;
X-CSE-ConnectionGUID: nSl6hoVeRo6A5hOqjGU9eA==
X-CSE-MsgGUID: Zl5KE57/RdCheHOEevV1Pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="339375"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="339375"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:48:13 -0800
X-CSE-ConnectionGUID: RGwMwtvuQ3yEVGgPlJWe4w==
X-CSE-MsgGUID: EI4jh8p9S42+MYY2wjkuFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15383583"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:48:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:48:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 15:48:12 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.16) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:48:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WoWPkasRap23Uf57DZQqW5bRHCWXFOfCWrL/MhzH0Kfrd5rQto4oBm2HeTevnrkwLuojrkeRc4nV9GZ1o6BioZO+QhTEddaptaI7LRmjcBQCfUVaW1T34wXnND1XOeZIuRRfMXkJzp0s+Sit+2sWhtrAMeY/jHkQmVgxdkRdUY7Gl4DdciCDp61E/cQwnSYdbPwA+PZXhr1jGsrXE8wsGueS5NWyg4y2x2pqLt540jn8Gi/fydYXRfXJvIl9fo4KoU1Od5Qz2S7SHzPXrkYR0ZRAks8W5PaP0qBhBTW470K5UZyWd2RNgtXTEtNJcF4xVgOjMG8Z8mX5OjA2mi3LlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OtPlUbM2ZayEISiLiknzRrajedr3sS4Io7gB7Bc+z6A=;
 b=HJKKOu3cXsTdR6WUnxffDZrKCttZ9EES+p9vcZEc4C4acu7pryXWAIiIK1ihTOaIjZ+ZpbpAZVV+fLtnaTiVjPP2l0CBmfoDCmRFfZCRYxRfCpzqbS7UDI8usg4c7RWktwSX6PIr+D3JloNJ9iSesm3lLc1VAnh3ihWQCllEH1UqzEz78+oqACkp3ILq8nU5Vf5QBL5L6lh/WMX9Je0UjE/MU1Na6fd7wfd82WbXsqcCumB4egBNResAld9xxfuZmMjXTMcw1FVf74JopSG12k0+fJBr6Nh8bCYh57ko7fZOvulhPBQ+gBZQbpy4zz4yjWnuUuOkkFMqqQQegs4UOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5) by PH7PR11MB5767.namprd11.prod.outlook.com
 (2603:10b6:510:13a::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 23:47:58 +0000
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b]) by SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 23:47:58 +0000
Message-ID: <954ff012-3b81-47ed-a134-2ba5e39b2725@intel.com>
Date: Wed, 9 Dec 2026 15:47:56 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 4/6] idpf: keep the mailbox up while tearing down
 vports on shutdown
To: <netdev-bot+sashiko@kernel.org>, <anthony.l.nguyen@intel.com>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <tianxun.ng@bytedance.com>,
	<oss.patchbox@gmail.com>, <luckilystar08@gmail.com>,
	<richardcochran@gmail.com>, <milena.olech@intel.com>,
	<konstantin.ilichev@intel.com>, <stable@vger.kernel.org>,
	<Samuel.salin@intel.com>
References: <20261204194642.3048406-5-anthony.l.nguyen@intel.com>
 <179650363435.3148.5986441091831968573@kernel.org>
Content-Language: en-US
From: "Tantilov, Emil S" <emil.s.tantilov@intel.com>
In-Reply-To: <179650363435.3148.5986441091831968573@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0159.namprd04.prod.outlook.com
 (2603:10b6:303:85::14) To SA3PR11MB186312.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB186312:EE_|PH7PR11MB5767:EE_
X-MS-Office365-Filtering-Correlation-Id: d5683227-de5c-4b98-014a-08df564eda8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|7416014|366016|1800799024|4143699003|11063799006|261009220027099003|261009223327099003|261009221227099003|261009223027099003|261009221727099003|261021121427099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: z8syaAIXEU9M6Kw6cYjp3RcQaveiO/8+8Xck/JkYxvc7G33IPackYkUGOqqk9B91diAoZz5PyMzAj4zduF650XDoY91xexhTq9Ruc7YHU9jA0LJVNZJZUZP9EKa3EnpManQ+7UCIDk9tM2FdMkAa2K8CFy4f9chZhqAbfEGbsmXuW0S5G1jJFY5mI5fCfknZGU/muCHgoceQs4nm2FYlakSph2fkGB/tTIuaFPEM/Ucb/gC9d2Xnmn9Q4ZU0vTSGebeUIHbu8WWQntnI+rw97zW9yG2mKOTA03vNTKauKUnK/Krqmo6N2EWaxdH2v/ENpCJNnkcblQBwc9OCGG5Hle8lCdflUE0Qc9RJqkkqjclJ4b0GgnXaX674tO9HemBKu6dwkUMipZINzeokQqGIW5LOxucI76xhbsebCEG0rYy6yHU5sDaguzdhL8SwjoP/yTvhfMj250dgbpHIyh53mJqFd12hSfsa3cXIcfzemd/OgilNnUofT74y9/SWm6K1zZ3TuSW9jrZfoyZ6/xxDSXswmROwNhiseq/j1tDUQB0mL6zcdHnIwBwFJ+yVJfjAM6MWeL4alPd+e4sh0gJxNBlcxB+/CRi/Bq8a4OdQ4pi5NocQXldIU3NM25fHBMoU79I/WhtKqJ3AYY4MCV5qsCw1YSvMjMDjG6gmWOx/8hs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB186312.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(7416014)(366016)(1800799024)(4143699003)(11063799006)(261009220027099003)(261009223327099003)(261009221227099003)(261009223027099003)(261009221727099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Mm94akdPQkQzNlA4UUVheUJMWVNZa3ZQc2h0Y1NDTGxYamtUbDJVT3FMM1hZ?=
 =?utf-8?B?UVViWTBKWUY4ekF2Nm93UjIxOWZBUDlDRjlYQ0MxL1lFeGZHK2J2SHBSd2ZW?=
 =?utf-8?B?R3lqSEpBUWE2SXMrSGMvdmRBcXhTNkp5U2YzaDVYaWRsNENQTkhQa0VRUnEv?=
 =?utf-8?B?eTFiLzRsTnR6c0pFMElPMktGaFB2RkJsTU8xUERuMVJmVitkUWJpeVY5S0dO?=
 =?utf-8?B?S1paSGRNZ283SDhpSUNrWGVUS3JzRTRTaHRqNlVublk0M0tFNC91YlM0VkZo?=
 =?utf-8?B?YVFHWmx5ZWZtOHhtZjVPclZNNG9oa1cxR3N4VjA5c0RtYUIyT0E0blBCaUNS?=
 =?utf-8?B?WlpIQnpZRlZkMEhya1hJV1dUbGZtaTE1d1F4bWN0QVNrMUJwMzYxM1lyVWVF?=
 =?utf-8?B?Qk02ZFdWeFNtNmNlL2IwMGEyYjQzRFlvK1dGTUVZVkZMbExlUlRGK0tncFFu?=
 =?utf-8?B?NkhUOWpyNExIY0VNZy9TWE1IMTdPL3ZYSS9RMU8wd01oejJaNk4xdVNrWTJ1?=
 =?utf-8?B?RjFqbXEvNW5nVEpwbWh4bitTU3NZenYxclJTcnpHQ3FvaUJJOWhaS2dmTnZx?=
 =?utf-8?B?ZkJPamxpZ0REQ3Uvb0pSVkRRTzMwMk52SURPMmVCY1RFMWkyQ21iNWN3RkQr?=
 =?utf-8?B?WUNha1Z5TXBlbXkzVHdibW5mVTdhV1NLblc1VmxBQ1kvQnJCRmRYNTdXVUdO?=
 =?utf-8?B?cng1dVNBU0lmNmJodnBxYU80UXY1UytmSEJXby9WanAzOThVRTA2aTZ6L2dS?=
 =?utf-8?B?cS9kNEM5ZFZ2bmVkeWtpcVN1WTlERldVV2R4djl6aFZsZ0ZxL1krT0pzaHdZ?=
 =?utf-8?B?QlRCazRNRms3K28yVStMK1l4aDMxaGxHWlpTZGFsZlMxamlJbTlrdURDUStT?=
 =?utf-8?B?cklsZ052MzBpbW54dnFrTUNzWmpnYXMvZ2dyWVpGUDlKYjFKd0dETlRPbmRM?=
 =?utf-8?B?anZMT0l1eHdLSldjN21scHhkcFh0dmExT3dOQUJPUE9ZSzRSR0hBSVFkOHZN?=
 =?utf-8?B?QzZpbU02YVE3WHJra0JsRDgrNkRSSlJUcWp5azAydDVlc3hBbHhNZElDVFJH?=
 =?utf-8?B?NE84VElza3V1bXNYQTJpTURMdlUxdXZrOFNvUkZTc1VoTmd2bGRWV3ZlYTBU?=
 =?utf-8?B?UGNGY0JoY0Mza0YyTHhGT0Flb25NSGMyYS9mbjhjMUgwQmYwU2owc3VoYTJD?=
 =?utf-8?B?VFlMSysvT1M4MU1uMXphZDZJTHpaN2duRU5kWTNwTUY1bWJkYUhVYlFzQzJP?=
 =?utf-8?B?STVVT0Y1RFVpb0FIb09zSVRicVdUOG9VSnJ0Tm5yMVIrNTA5ckZndUJqSnhJ?=
 =?utf-8?B?RjlhZEdIUitDbkxGZ1FsdFVmaVRINWNlVndsMERqMGNmRnQwcjQxOGZIRERQ?=
 =?utf-8?B?UEVNNUFVNnhEZWpMazJKNEVoL295YWNEdUYyR0tLN1JPVW5jZXU1QmJDcXdK?=
 =?utf-8?B?OENVRWhYYlJrZ3U0WEpEQUJ6VXlpNWJScU9GY000WDBsTGM3NGxVRElsTmlE?=
 =?utf-8?B?R2lkbEh6WmFsWjZPSmgvb2ZhWTZMMW5HM1FZcThZV3FiQmhRekp3aW1tUzdo?=
 =?utf-8?B?a0ZsOXZiekYyYkhkTWkxTzBCYjdvbXNXdlRpbTBNV1QvVzlvWHBOaThPWDRu?=
 =?utf-8?B?UHpqUUlMS3l4SWJESHVPVElsNnkvcUVzMnRPM3pIS0xMQ1dRYkdaY29OUDZy?=
 =?utf-8?B?WHJ1SDErcTdGdEZ4Q1A5ZmttMVF6N0dnY0JMYjRXOU5DOFVVbFRIcUdZNCtq?=
 =?utf-8?B?aDJwK2I4aVNEaHZ2NlNLTTgxUkp3U05XZURoeGFIYXlsWnNXOHIzTGxRRlNX?=
 =?utf-8?B?SGpxOHZiYWJRRnVjWFdiTS9tK0N6NTBlRFFWVGNuWjEwQmJ1dG9WN1p1QWxS?=
 =?utf-8?B?NXVKT3lBZzNYenJIbG5RRXB5emVNN0lDUUlZalZvMjVwRUl2U3dtanNrUUFa?=
 =?utf-8?B?dGtlZkVNeE9lcGljN3hoaXlBMGFkRjZjKytFd1hiajlKWklEZUtUak9NdGRS?=
 =?utf-8?B?VXN6QW1GZnNlS1pZb05lUTlZUDNlRUtaN1JicCt0ekZPa0x3dUVpZlhKMDF2?=
 =?utf-8?B?ZnA2UVJxK3lRWjdsMUk3K1JqZ3ZVWWcrWmVZMDRoRHM2d21BNjhwWUdOdWR4?=
 =?utf-8?B?OE12a1RPczB6TGJ4YnpSYUdmNVZWamkrRWhnUVFUellvSUN1Nld3RzBIUVR0?=
 =?utf-8?B?cjk4bDhlK24rcE5QTVdTcHR2UFQyQXZhQW5ZYml5RGhzeTBobFdKWlA3cEZJ?=
 =?utf-8?B?bXdoeFFGOFpKOHdneWRLKzRQTDgxSE1IZnlVT21uS3JyY3dJS2tXbzNZM1hQ?=
 =?utf-8?B?dDl1UWhZbGl4K1IwVjRIU2o4bTZZbC9tZ2s5M1IvVmlnZG0zK1ZNN1NqcVNl?=
 =?utf-8?Q?JE8r/w3xLZjGzuxY=3D?=
X-Exchange-RoutingPolicyChecked: M9rL7i9sVaQIDnUon0Vl8SqRXrQ7kz+5x05ZtmYRWAI//yvL7XwpRRV5Ycy54Rcrx23bRs/WbleYCaL0V7w1dK3ZSWxBvn0um55f8Qd4T0+jKfPKifQVFUIFLPADFBIsy4xfafbGwgvNXx22CS8qU4zSBihsYhgxxrlfju/uVHhDAHGNjZTZbopH7phiMYey4eah6FbOP3C6aWmkPoOAd6YmF3sUXW7dTSGtydlMoSusDH3ykFZUWjfnII8Wo/JCB0049XnIeNLUVGWkYRzIdgSws+qJh/ahdO4VuK+x6Q14/NDe/7LyVHjJs6qN6B8nquRaX3HeCUTkOlScU8GWiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d5683227-de5c-4b98-014a-08df564eda8b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB186312.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:47:58.5214
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I5bfdK5MwylzSixoPzpLUeDFvXgTSUu/ID4k2wqHPPp8lOzOx6JI2EdGpBNrgM+xEPqhosXXIEOSRxri8o2Ae8VA6z5RqGZTV4TjzqqGVOc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5767
X-OriginatorOrg: intel.com



On 12/5/2026 12:47 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] On shutdown, one slow mailbox reply makes the driver give up
>    on the rest of the device teardown, which can bring back the bug this…
> - [Medium] When the control plane stops answering, shutdown can now hang
>    for up to 60 s per PF.
> 
> Pre-existing issues:
> - [Medium] idpf_mac_filter_async_handler() (idpf_virtchnl.c:3892) indexes
>    adapter->vport_config[] with the vport_id the device assigned…
> 
> --
> 
> idpf: keep the mailbox up while tearing down vports on shutdown
> 
> This commit sets IDPF_REMOVE_IN_PROG at the start of idpf_shutdown(). With
> the flag set, idpf_vc_core_deinit() keeps the virtchnl transaction manager
> up while the vports are destroyed, so the device is told the vports and
> queues are gone before a warm reboot. It also caps each teardown
> transaction at 500 ms through a new adapter->vc_xn_timeout_ms, and fails
> later synchronous ones at once after the first shortened one times out.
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
> 
> [Severity: Medium]
> 
> Can this make a reboot wait up to 60 s per PF when the control plane has
> stopped answering?

Yes. This is covered in the description, a request already waiting keeps 
its own timeout - idpf_remove() behaves the same. Before this patch 
shutdown did not wait only because libie_ctlq_xn_shutdown() ran before 
the teardown, which is also why no teardown message reached the device. 
Shortening the wait of a transaction already in flight needs support in 
libie and is left for a follow-up; the cap bounds what the teardown 
itself adds.

There were attempts to address this, but kept running into other issues 
and I have a follow-up series to refactor libie as a more robust 
approach for -next.

> 
> With IDPF_REMOVE_IN_PROG set here, idpf_vc_core_deinit() takes the
> remove_in_prog branch. That branch runs libie_ctlq_xn_shutdown() only
> after idpf_deinit_task(). idpf_shutdown() does not cancel stats_task, and
> idpf_deinit_task() waits for it while the transaction manager is still up:
> 
> idpf_shutdown()
>    idpf_vc_core_deinit()
>      idpf_deinit_task()
>        cancel_delayed_work_sync(&adapter->stats_task);
> 
> Suppose idpf_statistics_task() is already blocked in libie_ctlq_xn_send()
> on a GET_STATS that read vc_xn_timeout_ms before the WRITE_ONCE() below.
> It then waits in wait_for_completion_timeout() for the full
> IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC.
> 
> Before this patch, shutdown took the !remove_in_prog branch, so
> libie_ctlq_xn_shutdown() ran first. That completes every waiting
> transaction, and the stats task returned at once.
> 
> If the control plane is unresponsive, the stats task is blocked for most
> of each cycle (a 60 s wait plus the 10 s requeue). So it is likely to be
> in flight when shutdown starts. idpf_remove() already behaved this way.
> 
> The commit message says "A request it already has waiting ... keeps its
> own timeouts". Is that meant to apply to shutdown too, given the stated
> goal that "an unresponsive control plane does not hold up a reboot for
> long"?
> 
>> +
>> +	/* Bound the teardown transactions started from here on, so that an
>> +	 * unresponsive control plane costs a single timeout. A reset or a
>> +	 * transaction that is already running keeps its own timeouts.
>> +	 */
>> +	WRITE_ONCE(adapter->vc_xn_timeout_ms, IDPF_VC_XN_SHUTDOWN_TIMEOUT_MSEC);
>>   	idpf_vc_core_deinit(adapter);
>>   	idpf_deinit_dflt_mbx(adapter);
> 
> [Severity: Medium]
> 
> This is a pre-existing issue, not one introduced by this patch. Because
> the transaction manager now stays up during the shutdown teardown, async
> MAC filter error replies can be handled in a new window.
> idpf_vport_dealloc() also calls idpf_del_all_mac_filters() on shutdown
> now. In idpf_mac_filter_async_handler(), vport_config is indexed by the
> vport_id the device assigned, not by the driver's slot index:
> 
> drivers/net/ethernet/intel/idpf/idpf_virtchnl.c:idpf_mac_filter_async_handler() {
>      ...
> 	vport = idpf_vid_to_vport(adapter, le32_to_cpu(ma_list->vport_id));
> 	if (!vport)
> 		goto invalid_payload;
> 
> 	vport_config = adapter->vport_config[le32_to_cpu(ma_list->vport_id)];
>      ...
> }
> 
> idpf_vid_to_vport() maps vport_id to a slot through adapter->vport_ids[].
> Other users of the same list index by slot, for example
> idpf_del_all_mac_filters():
> 
> 	vport_config = vport->adapter->vport_config[vport->idx];
> 
> What happens if the device assigns a vport_id that differs from the slot
> index? The handler could work on the wrong mac_filter_list or hit a NULL
> vport_config. If vport_id >= max_vports, it could also read past the end
> of vport_config[] and then call list_del() through that pointer.
> 
> Should this use vport->idx instead?

I believe this will be a separate fix. This patch adds no new way to 
reach it: the teardown sends no async MAC filter requests 
(idpf_del_all_mac_filters() only frees the driver's list, and 
idpf_vport_stop() deletes the filters with a synchronous DEL_MAC_ADDR). 
Only an error reply to a request sent before shutdown can arrive during 
the teardown, the same window remove already has. Note that vport->idx 
alone would dereference a vport that idpf_vport_rel() can free in that 
window, so the fix should also return once IDPF_REMOVE_IN_PROG is set, 
as the Tx timestamp and link handlers do.

> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> index 854eb1f1ada4c..e7a8ccbc35857 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
> 
> [ ... ]
> 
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
> [Severity: Medium]
> 
> Can one slow reply from a control plane that is still alive cancel the
> rest of the shutdown teardown?

Yes, if one reply takes longer than the cap, the rest of the teardown is
skipped. That is no worse than before this patch, when none of these
messages were sent on shutdown, and 500 ms is above the slowest
transaction measured (~300 ms). A larger cap, or one that does not stick
at 0, would make the teardown wait longer for a CP that does not answer.
Setting it to 0 only once the device looks dead would need a sign other
than the missing reply, and unfortunately there is no other method by 
which the driver can determine that.

> 
> idpf_shutdown() sets vc_xn_timeout_ms to IDPF_VC_XN_SHUTDOWN_TIMEOUT_MSEC
> (500). The first -ETIMEDOUT under that cap sets it to 0. After that,
> every idpf_send_mb_msg() call fails the !timeout_ms check above and
> returns -ETIMEDOUT without putting anything on the ASQ. This happens even
> though idpf_is_reset_detected() still sees a live ARQ.
> 
> DISABLE_VPORT is the first message sent from idpf_vport_stop(). If it
> takes longer than 500 ms, the rest of the teardown goes like this:
> 
> idpf_shutdown()
>    idpf_vc_core_deinit()
>      idpf_deinit_task()
>        idpf_vport_dealloc()
>          idpf_vport_stop()
>            idpf_send_disable_vport_msg()            <- times out, cap set to 0
>            idpf_send_disable_queues_msg()           <- not sent
>            idpf_send_map_unmap_queue_vector_msg()   <- not sent
>            ...
>            idpf_vport_queues_rel()                  <- rings freed
>          idpf_vport_rel()
>            idpf_send_destroy_vport_msg()            <- not sent
> 
> Every later vport is affected the same way. DEALLOC_VECTORS from
> idpf_intr_rel() is not sent either.
> 
> idpf_vport_stop() ignores those return values. It frees the Tx, Rx and
> completion rings while the device may still have the queues enabled.
> Wouldn't that leave the device in the state the commit message
> describes, writing SW_MARKER completions into the next kernel's memory
> after a warm reboot?
> 
> The commit message measured about 300 ms for DEALLOC_VECTORS on an idle
> control plane. That is 60% of the 500 ms budget, while the normal
> timeout is 60 s.
> 
> Would a larger shutdown budget help here? Another option would be to set
> the cap to 0 only once the device also looks dead. Either would avoid
> dropping the teardown messages when the control plane is only slow.
> 
>> +
>> +	return err;
>>   }
> 
> [ ... ]
> 

