Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798722331;
	b=A0Hp3U1l6YNzo8fZw/+vxicfOXVBL6VF8vYWwJcPLztWs9eWwvGcunnTqhvDKiM+BkZK
	 mJRGs2YYtQsTETa0hUqeBmxlAt/KN86WdgNJmhL5zEhGGU4FOUZFRAq9XoioDHEGoNze6
	 4vW6F7nU6oU/b7iIzY5Yo/GCFSkZxjmRYuvCqqojboUIPfKRK4nxa5XgnPtnacoMrbTRA
	 lCF84HfAjz7wP+5O1RWBrETTXXzGK5UmlEcWVz8hkVPexbSY9DnTMuvXaB2SwYxykSUMM
	 1eu/9NVySgoHSYkcX1D84Acf4oIN74WCDjTYWPhRURykhoZEkgDOcI350akNfWjG/ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722331;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=UbPc96k83XVjWxzWaiQI+GZZ7BQ5KLA9XIA5+zgh7aw=;
	b=ep6p936FB8ld6Tz4/WPTGRsq1QQrNW9THohXjy0cx2uLoStEmifzrIIg2MHj4CUExsWj
	 kwWaB396lGNt6vvWLNLkjM8x1mu7y4EI3Fiq5wbitJB9xKF6f/WgNYKsGEEH2JlWwJ9ax
	 x1tfu+Ot+s1LoXlFAob+W/QqC/LNsgpuo3ykxHPrqpzqpnUIrdPXbf6oeymxjgPisbFyn
	 cHv5sNvzDJNCER14ioPCK6i41WBWYqxAF8vwDyl4OuNQ+K38cls5MHzJ5r4xemYO2uC8e
	 40tH+Z89G1qoXgoCcnDzQpV2VuIrLRaWewwfN+JHz1mD2SB/kLjxfIIELIklJ7kJ7HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eeP9eCD6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C631E606A31F;
	Thu, 31 Dec 2026 13:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C631E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eeP9eCD6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798722331; x=1830258331;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=UbPc96k83XVjWxzWaiQI+GZZ7BQ5KLA9XIA5+zgh7aw=;
  b=eeP9eCD68xSwvQh5mHS0k+VR778aK2aE3Y2V6N7cd8dfQKFKawtgyOi7
   IaiG2Cv0u96ZCnduN5Q7o0x71GxCfYn+piH6iQxJCJbMESTuxlnW/mQLc
   Qn+whirl5uBAkR3oaPv+bnXneS71FFEPTb1+4u22NNhrk4yd8b4JgRcp5
   dMtOoeChUV4N8nILWNJYQ7HmRZxl5NR3p9sGS4d+fZB0SD4eFU8DpPblx
   vuETm4llEkWzJnRQMLjxyzk1f4hoChzzBAJFZ+NxcZuJ9E8JzxEVLTpzG
   HvobRCh56S9xAyZdRkneJgP1ejHEVHqqFKrFfu0X+2PsKy4dAH1Y6T4JO
   w==;
X-CSE-ConnectionGUID: CYJZxkPOS3K8QVorWNM5fQ==
X-CSE-MsgGUID: gdK43ePqSEqlOA2ATlvZ3A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7648705"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7648705"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 04:54:36 -0800
X-CSE-ConnectionGUID: uIFYhWmkRp+30U96gcLyqA==
X-CSE-MsgGUID: FNDhNSg5TF2Bsu1XGpg2+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20942217"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 04:54:36 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:54:35 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 04:54:35 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.5) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:54:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hKOiV8+AQIYHbGn4MmCJreEzSWHhj2U1V2bfxUqDoabnCuR3sAcRmJyITlkrDgktnL8zagaI7/hr/ly+KLfABgn/qkOMOxCHjqF8IfLXNA1NgNNJWEBI/Df3ted4DvKtYsaEl5nMqGKFiGwZaJE3iM5aW9+wJCLAfZexnwPuECKiWxWvySWGdWldA+ij7Ofxt2B4c77e0dWrMkgcfYyb+1IHfZ/6laYVLH4/iTBvfhdLzwrbnBbD1EQBEcsja9bGRj/8TYFu2wBHbbf9RkYxwi3Xklc5q2bXnUb5jcMuOLtOl3JJ4yqO49AOb5744PkjszY/3lxpBek7bnUKzCIMeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UbPc96k83XVjWxzWaiQI+GZZ7BQ5KLA9XIA5+zgh7aw=;
 b=dp7DyLxS/nelDRheba32JOW3OHN1uRm27IUx6l2i3dnRY7sRbwsMEYjtmLWR3ardK3u3mVg6R4CPnes7LONqM2DwuuwxfbvU9U99+XF8vxZFoaBQM3R/65si0BNTLJP5XBDvZmbP9gg1/xLSz2THZrLZmQGXLOnSjeyQoqvoV4eO/eJ6aHWxW2PCc0642BHf7qIr2sYwDr7OCfA/efRik7tZ8enqEfHDdWSXr1ai3ZRd6boitfMz0/Y3SwEHx/fA+uI3OzaOTtHptn04Rd+9e9kg7kQnVaLjGzlXxSNqhqfJhVCOpPLp4kInqLecgpBsXGFHnGW9xFDn5hV/mZBpDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by LV2PR11MB078058.namprd11.prod.outlook.com (2603:10b6:408:423::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 12:54:26 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:54:26 +0000
Message-ID: <91966141-1ead-4ec4-b7ce-31ba52998981@intel.com>
Date: Thu, 31 Dec 2026 14:54:19 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: close and reattach the netdev when
 e1000e_pm_thaw() fails
To: Linkui Xiao <xiaolinkui@126.com>, <anthony.l.nguyen@intel.com>,
	<przemyslaw.kitszel@intel.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Linkui Xiao <xiaolinkui@kylinos.cn>,
	<stable@vger.kernel.org>
References: <20261028093117.2313438-1-xiaolinkui@126.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <20261028093117.2313438-1-xiaolinkui@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0025.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::20) To DM4PR11MB5520.namprd11.prod.outlook.com
 (2603:10b6:5:39f::20)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|LV2PR11MB078058:EE_
X-MS-Office365-Filtering-Correlation-Id: 649a9fda-c6e6-449a-b255-08df673d3323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 1HNout6/774NMyAO8YEKfigONJ6ot43yDXZsOOgbLSacQBx7ugH9blAM2fmFfyWyLrzgbFWq0M1tnYS+lUEpSA4koWPoQe2Ivx4DzMqXoYE5CHkHMw+0gxflefJHUG67saGUGlnwFUgu+YWKGxOnnf4U4WMTMUmdnTLL7XvV89TWA0kBPpKYJzzDqk5z2nCYj2CrCcpvSAC8FGwgBY992zTiFb3YyXBJ5GwmiRL8Q0e7z1Tdr4ufqwmR3CfnFWEWzOs8rz97whKbf4axu09Vrjhr609jA9FxvyEimCkbyjApTVJN+PlmexWXSsnYQl/iopCDjxtR5eoj31nSv6S0k1fCw1kBtAdZou9hzjlTW6nPDOyXylvxFyXBA9aphBInMDNe4hTrQ8G6DPFdVe5vbndEHydyP8MZ9s6vfBqQmzYub3FzTKGfloRPnsQ0DT7Uff1HQnpj1ghcXsxKesf9C4+iKK+2OW6Z4KVEzWJ5y8tbMIfbSxEcAH/gylgq8kULwv/0nsXbHBohgykwn1nBPw53JodM5MAamlUGbkuQEXauUvIotHBkEGq4R5bztKXb2EDUqDupZ3pVt2sOS9G+jIhTu8MUvzbQS7ADChtRhqyl5fqRs4PNnT1hjgOxAvYkATKEjT2FW7WPLARWGtNBtiayION6Syb61wrDBklMi2U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB5520.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUYyaXVET2ZIczFTblp1TkN4YzZicXhlZFNkUjhPT1BVcjBHdUhDRmt4S2lw?=
 =?utf-8?B?WVU0d0o0TEZJQXdYMFUzU3NRVktWYW1TWlRKc0RnR1VpQlQvQm1EdVp0OUZU?=
 =?utf-8?B?VHFzYUJZcHRoZVdNUVJQQjVHMk5LZGxwS2hYSGgzdkVNeFNENlJtRng0dk9Q?=
 =?utf-8?B?TXFtZmM4akkzZGF0MUxlZ1JmekNVMEQrZGVqUmdGOGVXaERGZWJuQjVQc3Jo?=
 =?utf-8?B?Q1Z1YjNxL2EzT3VlZDA3L3YySUFpeEFyY2RINU9ocjMxNVZIZGNya09BVkx2?=
 =?utf-8?B?OHlwdGg1QzErU3pEU2xlVVFPa2pOMTlreHdmakNwWW91dGpPMG9oYzJOOVlp?=
 =?utf-8?B?L3Iwam9tRmFNVUFRaGVWMnhWQ2I2c0JKbmxuTzNrUEM5SkZUdFlUMEZnQ0ty?=
 =?utf-8?B?NmFITndEQUh3R25BVzFVRGZVRGxoZmxsM1Fra3RBWFRJZmxhdDJ1WUVSNUNt?=
 =?utf-8?B?cyt0STFWVjRPdzQvRmpIcnF5aE9SWk93bmd5S1ZZTjd5cDRVMExKS0N2NTJQ?=
 =?utf-8?B?eG53Y1BEWUJXWkxpODBqMS9oWnhBSEYvS2lDc1Y1dkFwS2dsZUY3WXBSR2c2?=
 =?utf-8?B?Ukl0NGs1bTA3VllNaXE2Mml4dHdaWWJVVzlCMVZhd1gyV1FtcldmYUQyQXBB?=
 =?utf-8?B?VndjSzJHUEdzWTloZWJmSFdDd0pDNk95eVhwb2xqM3JMV1huYnhYV2dpdjBK?=
 =?utf-8?B?aVRkcWFUUzExYUZRd2pidVluVnNvMXZvNXFHK1VybVdoSEtZZXJESUlKVEJG?=
 =?utf-8?B?RVgzK29pSFlaZFg3TjZ5VFE3ZDJKUXlGRE9Tdlg1amgzdlFHTm5ZcHUxVGxC?=
 =?utf-8?B?TUVMY1ovekVxbEhMcVc5aGRoa0ZkY3lWVHhZVmNEcndJMUZvV2ZpcERmN09N?=
 =?utf-8?B?Yi9IZzZ4dEZ3RG1FcFRzbnJncStVRVI4QkN1RHNtN243dWtNRFdrc2Z0WlNY?=
 =?utf-8?B?UlpsMFJGSFpqR2FYcmFqWXVWWkREWS9sZ05NaG1uYnpndWppdy9rQWRETFlE?=
 =?utf-8?B?eThzSHA1dmZxaUJTQmpHdUxrY3k5aXZtQmtHbDZsVUIxUmd5NTV4SWpzUDBJ?=
 =?utf-8?B?L2tNSUlxSk1qdmFnOHNmMVR0YlVlRWVCVisrUUFaTlBCcmlzK3ZUNy9DTGpj?=
 =?utf-8?B?Z2ViZ2RnWmZ0UCs0U1RZTU5reWpHbHZhR1F3QzNQeVR5cURaZ0ZDd3BrN2ZO?=
 =?utf-8?B?ZEQ3enNqWUgwSE1IMlFsclF2aXMzMmlLV05va24rZWNFSCs0OGNlbzZhSDlq?=
 =?utf-8?B?NU1xSGdheTQ1VjlIUk5QOTJSck1TcGZrN1R3S0RHbysxcDJGTGtvWWxGQ0sx?=
 =?utf-8?B?MEN2QlV3SldYTEl4NFlIeDNOZ0ZxUktENjMxaTZZY0FrY2Z0bUo1NC9TZWRE?=
 =?utf-8?B?ckRXUVcySW9lam1NV3laeHBSNnVqQjhLRlFwM0dwbFB1K3dySm5rOEkvWmtK?=
 =?utf-8?B?Tzk1Sy9xdGgwcjVrNklOYnl5cHJ0ZUFwWDczdFRxMkkxUzBLWlNmVjZiSUIz?=
 =?utf-8?B?eDNvUHFRbkNkdUxGOExLd05TV09kb0hvZDEvNlc1UW9nNWx0TFRWK0VnWXYx?=
 =?utf-8?B?cll4QitaeUJnTkF1OFExNjNkbEVkUENzMUU1M3RhS1NSUkk3c1VuWElBRFc1?=
 =?utf-8?B?S2FTcFRBTnlrdWhreDZUK29IZFlBK3pPd0VIZUZibGt1bXA3Yktqck10STV2?=
 =?utf-8?B?SUMwYmtYNy9wU2FQSUlteFIwYzZRcE4wd0RaRElzSldMUFA1b096SlFPcm05?=
 =?utf-8?B?cXpjL291ZTBJVVhqYkM2ZWUyelBCRm5uN29zOG1VMndzT2J2Vjdwd2NzTGpq?=
 =?utf-8?B?YVM1eDEydFRGR2Q2YzMyRmc5MzhkbTE3eThSSkFWZTl4TGprWngzUGZ1ck5W?=
 =?utf-8?B?VndaYklSQVRadVBwSkVBeXJDVGk3b1BlellCYkh5Wnl5V0dtVFdSSFZTZndh?=
 =?utf-8?B?WnVqUTRRS21idDduZ1JydU5Pb3ZrbmR0N1Z0bTJOcmxCTDVTQUY4MUVIWHI2?=
 =?utf-8?B?eEpXN08waTJWRVJVNzJpM0FRa0xFZHZWSlgyNUx5NWhxVHF2YmRLR1FmZmEv?=
 =?utf-8?B?MDRONFJmT3R0VWI3TW1iVTBYNko1bXBPamd1cWpWUGs1cWJWQmE5YUYyN3VG?=
 =?utf-8?B?SUl0bWVQWk1nWGcvNmxrZjYvWWgrdC82bkhwbkdiZmorLzdna2NJVUJMbHZu?=
 =?utf-8?B?L0NBMWNkbko1UWNncmxkcVc2RWk1c3U3UGxHNGk5REtkL3g4aGlIVEIvKzZx?=
 =?utf-8?B?dUs1SFZnUWdYbDlNV1N2QXcwaHJWazhJTWdUT0Jwd3c0MTdIR29wNWtnanhX?=
 =?utf-8?B?bkxyaTN5NjV1ZG84d3h1ZGRweTd2RFo2eUZiK29OeUVRVnpaUE5aQT09?=
X-Exchange-RoutingPolicyChecked: pVYoFHP0mTtFOyrl2cZSeKVizzUqICom6gRBCG9/6E4aMBlytBcjwJI/SGDSTwdTGqFm69johZZA5wP0Ex2THhS4XRoVDGn4V5Vyd+qjU04J11tt9G0f68xzPc9ZrdTXwe7xN01CNUZ9S2EfIjXjYjOhl/NSWyNS8wwJBp6ON1CNTx679eYQLXjg0PQDp9beOjY1SmNJc+MJtvnC7W56JSMb/SUIS5moW2oX4cNK3joqckkRSpjUbTsfVgMk5PmxGhnQvBECuJC1sdtppYZTbJ7HQK9dGrtFYYzw/9kjkkRuZkfxBsLY52NtJ+opT11FF88oi1UR54Woe6OArmPB+w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 649a9fda-c6e6-449a-b255-08df673d3323
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 12:54:26.0935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rp0IDGet4nX4IcL7VBUGOWFYCT5Mos7f0LRU3jUtLHOJU6bvklK1ouxb1Ilbd8BQfYwr/ZFJcgP//GjnO10jkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB078058
X-OriginatorOrg: intel.com



On 28/10/2026 11:31, Linkui Xiao wrote:
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
> 
> e1000e_pm_thaw() re-requests the interrupts that e1000e_pm_freeze()
> released and jumps to the err_irq label when e1000_request_irq()
> fails, which skips netif_device_attach(). The netdev is therefore left
> detached while the interface is still IFF_UP: e1000e_down() stopped
> the transmit queue and no interrupt is registered, but __dev_open()
> refuses to open a netdev that is not present, so the interface can be
> brought down and never up again. e1000e_pm_freeze() keeps it in that
> state as well, since it only tears the interface down when the device
> was present.
> 
> Attaching the netdev unconditionally is not enough. The driver uses
> netif_device_present() as the marker for "the interrupts are
> registered" - both e1000e_pm_freeze() and e1000e_close() rely on it to
> decide whether e1000_free_irq() has to be called - so attaching an
> interface whose e1000_request_irq() failed would make the next
> teardown call free_irq() on a line that has no handler of ours
> registered and trip the "Trying to free already-free IRQ" warning.
> 
> Close the interface while the netdev is still detached instead, so
> that e1000e_close() skips the hardware and interrupt teardown, and
> attach the netdev right afterwards. The interface is then in a
> consistent state: the rings are released, NAPI is disabled, no
> interrupt is registered and user space can bring it up again, which
> requests the interrupts from e1000e_open().
> 
> Fixes: 2800209994f8 ("e1000e: Refactor PM flows")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>   drivers/net/ethernet/intel/e1000e/netdev.c | 12 ++++++++++++
>   1 file changed, 12 insertions(+)
Tested-by: Michal Cohen <michalx.cohen@intel.com>
