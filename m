Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802645;
	b=ZZvvHB9qk8nI8kKISE9KWL+MMVnQPr2o1yy6uPjaDWeDorg3HuHCiHO6CAfIBo7rFe2I
	 I1ODSjtfPFkeTUCTFbyXqUQBSOiM3IjSO5mUwW6lETXML8W78jWqABagmf+eJn6JHUAae
	 9cK55TkgoO3okfiMpw995EFnJHkAkvFCEs8HEG4WFGMVkBsd0mD8eapgS6P1ARHyquSjU
	 Z5u98JqxhgTp66ncU1S+ow4at+uOsDIe6enuPOXVgh9KYY0evLQ3P49OjLGPRZ5mJqY5K
	 qBSbM7U2UilqprjOvvm/BW/DXyqZB1sN2dIgIazf+ynZFj+41i75CbeFWNN4IDQbsrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802645;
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
	bh=xDnoYAf09c1fTgQGi8rM4XjHFkOXrdGu0U+esick78U=;
	b=OKvOTnEI+BUGcLiOoKubdi+l0mTtTYcb+UvMW5Y9vU3/6Jnn1jAU3TrYuiKRefTVo6NJ
	 i0sT1hrKfHEFYFj7/RFnJv7KYRnEnETeS5MwcqIv/3WMR9BWeDI5oRagz3B0yYvXmBQqX
	 xpXtP7LDATc1r70OgO4C7Y+HxfpFLaO6o1v3SG5o0ZvjQKJeEBDt7VlRrYQ85xyCIYW1c
	 sM9zsancc5rBmaeJAxoL5fDFFWdeLSbxGsLi7hwSIoGA5h/ESi1yt+cnzH4XDe+UiVi8t
	 JUOGMH0t8O+jsx4Eand6hFIUdwezXAG+oc/qecCUHwWenGEvsQZD+JXqB6U5f3F989g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=biWhz7C4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401D0606A31D;
	Wed,  9 Dec 2026 07:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=biWhz7C4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796802645; x=1828338645;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xDnoYAf09c1fTgQGi8rM4XjHFkOXrdGu0U+esick78U=;
  b=biWhz7C4d8QADQw5Lrvin1OyroBT9haXPMolGhp0ua/a0NsXT8KRLM5v
   wNLRc0+nvjqM3KLCDgEbHdgxQN2rtvOsqKjzk+2pk+yqRJ3Zrd55yU6HW
   vdBqwtTD5Nu550mgakQeHr+B2CB6x+9VId6Bz5+Kt29VcPN5lbRnWdi2M
   ctVKmuZJDQQH/+/Yn9lHJFiQ8hoOaZGbmKJii64Sf1VzVsG+WDVeJpt1q
   clPrhqqw8pyiWr+DPG3XnXSAc1SBmNwwnDE/tzBfDxpdfw/W18JfYMTU+
   a1kna0x6R1P86TEzKimvN/GOe5tWb7bWEAfn2Ou4NR3bn7AVG1jDkYVBg
   A==;
X-CSE-ConnectionGUID: D1PQfhxARpmOXe5zrXTxBw==
X-CSE-MsgGUID: kn4leEltQ4eTdqFx5JITmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5652047"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5652047"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:50:44 -0800
X-CSE-ConnectionGUID: eQq9Kx2bSOWou+6Sx83bSg==
X-CSE-MsgGUID: G4WaA88FSyqzdgneNiq1Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17160524"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:50:43 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:50:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:50:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:50:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ta8PhIq9cOmqoysWehARqgFUX01pZBL5kZKZg1fa8tLCJOnFItjk5jt77qX0CJNDMKSU75nV+m3QGEWlOl1YrxfzEXMkVlY07PV0oUa+7OLZ7I2KshN2qzKMxj2bXlbNha8P9ko5S4MBenTbATe6320xABWEZzPTT+HS7fk1kR61v6TLUVl+rHSVdrILmViUn56Vl5kKM29LYN+6vBuMyziaHaax/sY/7MPOuMF/XEdOoK3YHTZELSi/pqA/NxeXPubwm2qZcvYA9QSYMQVpBwlD11I9J4sSEiYpsrKuQt20Xq1jxct36sGAPn6l0JTnbfb9eXyErtemxSksBeDZbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xDnoYAf09c1fTgQGi8rM4XjHFkOXrdGu0U+esick78U=;
 b=kw20xsi2FTFDfEZBh4nv8YKpOxb++FagYqStggyqP0ZFi7o9F4VmihceQVhI0gdhdsqMCMUgXAEBGBUqeFjV62P443k9wmggBKT1soh/1cgg2rLJCsS0Rv209BNxEAgcVxQojDwUMkcQ3mjbncaSumqMLmYXhYagT1sdUsMs9vtJifMj0+Fi/dcJYeIeNb2ugfjdzNDuZiyqyF5/jqxROhg5I5uBeDkxyxVcHu7I37O6haTKtg1kviyTlt/nkLYLYZlnokNoaENbZzY0SM2DEhUxkPTeBFB7arUAiYa6RU6WW69uHdzimyEWlu3IBZ/zhqV7SQt05mxnpgcUxb8fbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by LY0PR11MB972267.namprd11.prod.outlook.com (2603:10b6:404:225::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:50:39 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Wed, 9 Dec 2026
 07:50:39 +0000
Message-ID: <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
Date: Wed, 9 Dec 2026 09:50:32 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
To: ChunAn Wu <an.wu@canonical.com>, <pmenzel@molgen.mpg.de>,
	<anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261209011831.445883-1-an.wu@canonical.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261209011831.445883-1-an.wu@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|LY0PR11MB972267:EE_
X-MS-Office365-Filtering-Correlation-Id: 5526ab60-b03d-46ff-4e71-08df55c91dd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261009223027099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info: oiukXktVQvOm79znou3S1PE58AJ+spuMqiBuu/0mLWECXVt8p5rbyzGZxwWO6g8OuJVrH8sjJfzgn5dD+CcRnnmyNMDRIJXQnGr8+XK+dpRXgTZPc0ZGVyTUG9cR1y9l8RBvtgJtIwahifufwkPKKPsbni+LWci6OJoa+VAN+X0MNHOuuj+dcmSFoeSe8FAoozOcIRxRACGNhRRn/pQFC2wBKDzd3kx6i2QEZa5GNwQzP98sSirkQV5V0LPlnF3K59N43+iNE9pkySCabZorqkFiAVH5fO0SACbsF6jPMsVqp5QJZjOW9Mx8VyhvYueg7tiOvddF/dhzeNXLgHKy+QIrSMmSv5u3vPMGapkcDH2ZBEf80NNSFL4Am4Tj28jGT2aaBsjJnnciAHSxkpaDAYrt75FwkvJxzxQO3HARt+dp8x9odhoaIrUYIltkAlvn0LVyhnRGK2VsKLgsrkW4QkPmKPEYP+NlR0Nw4nU6KiuzrYVXTs8QrLHKWsRQ6xqkJUN4RjXVWI3y+gV93hulHK2l3c878bWa06N2kevudD0bWLNTCXwEOKWvPoY5/+47ycB1V6kwD3S+G/SKyOyPhy6k6AHMdL+RS5oQIqyp00j1KJgkm50qqZYSqkn7EeV5
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejFBWThlSFpiWklLckdTbFN2aWNmbzV1bE5vc3JFdkw5YWM4SDlUUUtVaXZT?=
 =?utf-8?B?cGU1NTU0K2hOckRqV0RpUy84TEdidksveStiUlN6VXdQR1dMM2hTU3J4djlh?=
 =?utf-8?B?REJGRXlJV0ZJQ3lZcGt6YjBweFR5YWtvS01IM1ArSFlRRnpxNEtDaURHcDhl?=
 =?utf-8?B?dWlLVjAzODBzL0NSSUdWa0ZnOVJuUENYNHROaHYzcFlSWmJNcHd0MWl5RDZt?=
 =?utf-8?B?L1diY0F4eDBRR0xVTjVQS0hlNHZhNk85eUhzM2hJa0RraUo4SzFtL2hMYjU5?=
 =?utf-8?B?QlhsUS9kSVFHTmRtZGNjVURUUStZMFdoTE15ZnorWC9ZbGZ1SmpmSUpaVFN4?=
 =?utf-8?B?cWZkR2ppSk1pVy9NeExCZ0JQZVJ3aWYzYW9RaWFuaGV0ejNiSG8zcGxJbkNS?=
 =?utf-8?B?QUpETC9LTUxOVVFYRG1nNG1aVGhQVjJUdjFaYnZ0NVRkdVlMdG9LWmhIRnlX?=
 =?utf-8?B?RXpqK1lpc3U2b1liMGFsMldja1VHZlBRS2cvMkcvb3hsdGUzb08yNU8ydHY2?=
 =?utf-8?B?dzh4VUUySDFIR1dkdTFnTVRSZ3hrdHNHTEc2V2NOdzJJSll5WHN5MUpXa1VY?=
 =?utf-8?B?a2lYYXRESkRmNGhkYjhFSXc2UUp6aldkd1lpOCtpeURQT0wvUVFjenB5emNI?=
 =?utf-8?B?MUowWDQ3elN2ZHM3Q2dkQ0NuMlRBdWIrcFdQUXZvMzNLWjROK01qc3c4RW85?=
 =?utf-8?B?SzRrYjVraDhGeHBGelB5alFCVTVkWUFkQnp2Nm42cDJGTURlQ3J3TjhOSE1m?=
 =?utf-8?B?Vlk3ZDAyR05Ea2RZVXJ4V0NsaGgycU5EMGt6ZlZ5bk10UStlMGM0cnhBY1BO?=
 =?utf-8?B?R3R4WXM3SWJHNDA4L0wzUXRkbTVvd1M2VklSTkJoU1JWNEpPOGkyMWQrMHpJ?=
 =?utf-8?B?cWp3MCtWR05vdE5EMEVKZmloSTFwcGdUNjRDU0VuK24vVDIwWlhjY1oyRkVB?=
 =?utf-8?B?NWdLYUpXRE8yUG05MTNOOEg1RUxpL3pJRG9GUVpxcmozRVRIS0ZheCthYndz?=
 =?utf-8?B?Z1VKRWlXaTNHWTUrV0hUNWlTKzJQTURBTVg1OHlCMjJqbXVkK2FIV04xWEJu?=
 =?utf-8?B?aFJOczQ0U2tPY0gvR0FhSk1VZ0doYUkrOWpFRHB5dnl6ZkRZdEl5dTVXdTZp?=
 =?utf-8?B?bytZeGt0bTNNSWpUd2d4U08yYU1KZmlCQk1MRitrcDRnOTlRc2RSVWxSWFFG?=
 =?utf-8?B?aGJhVW9kbTl1K1JVY1pId1lGclNZZ0Rnd0tWbktvV04xKzRwQldPUWY5L0Rq?=
 =?utf-8?B?UWR3OFFtTy9GcnlrTVhZS3FLOEVCemlKS243T2syVE0yKzQxcE1WeTRRUTgr?=
 =?utf-8?B?YkVQU3laeGdzQ3llZ3Q0blN3RXJ1N3JzN3UvR0VEbGw5Wk1TOVZDSXBIOUJX?=
 =?utf-8?B?VXZzanBRcFpZS2h3VGk0eEkxTU5STnEreTh4L05MeUE5TkVHcXVla2xlNjEr?=
 =?utf-8?B?cll6Ly9EOHFyK2xNSGVsVmUvVlcrSDNCNUtwU2FlV3pqU1FnUWhCMFMwT21L?=
 =?utf-8?B?Sll0RWtCUWZJOVV0Tkw0SnNBMWVKMGw4LzlBNks1SUFnVWVmRVFEUDRNZXM1?=
 =?utf-8?B?enB3Nm5Lako0dzZiSmhQM0phWE5XQnZla0FuZWpIeE1RU2FBM01hMXc1aWxI?=
 =?utf-8?B?cDQrVmR6aHVvb0JNKzl4UzA0b0ExN1M5MXcwand2NVFqeXdBaTEyL20zSlhV?=
 =?utf-8?B?RjExWGlNWExnUXF6YThHRFpsbERrSzR4c2hLdE55elN2cnRETDljY0xoRHhC?=
 =?utf-8?B?cjBNQnpPN0ZJMTc3TjV2SDdxRWhDZEFYVHpNdkVOakowUE5LZXFmRUQ3QkdJ?=
 =?utf-8?B?VmtTNysyVkZXMWdoQi9LRVpvUmwyRmRFYjM3SitLazh5TTMzNTdmWGJValR2?=
 =?utf-8?B?VE0vYU1pUHZPSHJvbWRlYnpKeUQ2SHNBZHVVdlVzeHVRSkFaenZDRXgzZ2Fk?=
 =?utf-8?B?WlFXWGliS0pLUFNjWXBkSGNTUnNRTVpNNHVWQ3NsZVRCRnBsMWNnOFJLZHA1?=
 =?utf-8?B?Um5NcnJHT08yUWVUUm1MRVhXQndmUVFwTFNSLytFcmpHMVRSOE1mbXpHSjRL?=
 =?utf-8?B?R01oRXNPbE1pbmIvYVBuTnorUE12Y3VFcHEvaVVtWVdGYXc0U0RNa1A2R29P?=
 =?utf-8?B?dTc4eWs4KzJEaXRLQ1MxYm5kTVdNcnY5cHUrcEZVS1lDYXBpT0w3b3ZDRW9C?=
 =?utf-8?B?dy9sanBDRE44NW1jaHAwYWhNb1RUckdwbThldi9zajJueUN4TkpabGlwN0Y3?=
 =?utf-8?B?MkdiU0tlNWpBb250MS9zbXdtYlppYlZoMFovdTFWRVp2Szd4cG4rdTgyaCtX?=
 =?utf-8?B?OVhvQmk3QXhieEdqT3llNERsZlIySlZzbWI5QUlFc1JMcGd1Qng3eE56ejZS?=
 =?utf-8?Q?lkua7+7h5lMERXKk=3D?=
X-Exchange-RoutingPolicyChecked: FwTk46w2kA1Yegg//OLr9O8QgRBi+bcf7/EA/GDN7NjdQ9rXGD/S8Ags+htMdUQI+M3i+PdPzh8cA28GsE6qLT1Xa3hggf5h6qz4y8RhG/vEZCFbxbzT4eTMRJzrSeyTnX3jtEIWSjC9S5MSxRJMKqYjG+FfbxcrkXJyt5puJ+d6Bo7M3wwIMZ/czliKOUI+xlJa0lzgJ2LF/EXDKpsfVu0UJGrFT8owaFbahr8yQmdffjs8zSk8Znh55I8swpvGjRsjy2hBPB9P6nPfQPEZU6bXo/3+EQ/b7+iB5p7u3U+uoZBpT0IFV6+c8Z1cBDCBXVCTOg0VeL1W338OWoAGjQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5526ab60-b03d-46ff-4e71-08df55c91dd8
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:50:39.0553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dluKeL0gIHZjbsWjIbQ32LbkWWnppIFZtn66852UadboZnBcdn6BwUNtOD6pvpEF8GDb0SzKMD5+ybKstWXr/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB972267
X-OriginatorOrg: intel.com

On 09/12/2026 3:18, ChunAn Wu wrote:
> On the Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9], BIOS
> 0.1.23, kernel 7.3.0-9004-oem), the onboard Ethernet port does not get
> an IPv4 address by DHCP when the cable is plugged in after the system
> has booted. With the cable connected before boot, the port works. The
> vendor reports this on every attempt.

Nova Lake issue was traced to wrong settings and should be taken care of 
through this 2-patch series (without needing to disable K1 completely):
https://patchwork.ozlabs.org/project/intel-wired-lan/list/?series=535519

Could you verify whether the patch series resolves the issue on your system?

Thanks!
--Dima
