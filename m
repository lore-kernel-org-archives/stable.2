Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765103;
	b=Vaj+VmGpLCZlOCzjOjVNUMoMsTDC3o62ItDJQSNLyroDeQnFsjwgD0xnaIGaCVlyjCBZ
	 oICdck7xGymsCpNVYlxP4xjVQ8ZS/MyU1Q74OCWrb4T2K8oEyaWiK0DP38ViB1Z8vRs9C
	 AqbZJt7Y7wMRH6L+Wp4vXEJl+3rolAh+lHB5SyNswP/Tmj3BtHvCcDbfjw1wC7OwHgjHX
	 r//uk98oaTErQehit4/rI215nhQ67kSRKwdFrFMuE7C4iW0DqdfZ21BBV+XD7oHfRDL1R
	 u3u1yl933kKSclItFDP0bA86PGCamzD3ZKWeUtw3YcIyKUSzEDOskH2RYp2v6m9ZWWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765103;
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
	bh=Z6g9uUuK0AA+1N3u/0MmtsoznR5lrZMfstsE2MLxO0k=;
	b=euUWMf8RBuB3WACKG5SJd+d3Cx7RJIoHw9MIsJGjy0OxNUxYdc7pEBKeC9WF1cQcTgnN
	 MEkXJTQGTKoVMDR8NvvdbHLROGrsDn/69nyLPhqFqCCWnTZN/Gf1IFX+I3lmfELTNeZZa
	 t2rTxiEWcfLQoaGy86kWRbGfmNRMkXSdD7UrJikFmm7C4U9ky0nCTC326YU8bUemVmw9Y
	 tZ0/R3fNEeMDJZb/cMlTrj5XJBtkHwIqZGobZaRIV0kqMM4J/BYap58k0EFoFpMLOtPzT
	 DWosBY4z8nSWOLemtSXpkeTqoQ+egjGzl0UtKE7xBEBOqSZcercF0G/RewueIZVJOxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LP1ASFY8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA87606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LP1ASFY8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765102; x=1828301102;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Z6g9uUuK0AA+1N3u/0MmtsoznR5lrZMfstsE2MLxO0k=;
  b=LP1ASFY8YThr8TZG6obeFw1YhLyMW9BQP7zoKYsymmjS23nl6fml+VeP
   y3MuiOQHeU7Ko7Y4CxjFegqiYA1wAOtyCknOIpCK4iXaYGjCB97uDLgwf
   Py8Mac6GqeVbbSR2jJVMwYrM1q3ZIA8qmepPcxp5jkgaDX7S/e43q8Xkh
   g+ERv/IfAKXmLVSeLG5ATflO6Rsh/HaxF34CJ4+MgVMI+rbZclss23sxP
   kouQfS4WRvYb7kpchOde2oovpY2EeAR1V+yPbe5PeDp4D0S/Y7Guv5XZW
   Q6DoUzjHHJjJb9imhgGmYsUiucjqjLO9h6zlpvuVuOYFyLSdnsajh/Ip3
   A==;
X-CSE-ConnectionGUID: m5Uu0LyuQ92O0JfAH0/n0g==
X-CSE-MsgGUID: x0TKnuHcS5yj51Ie1rF9RA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5802591"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5802591"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:25:01 -0800
X-CSE-ConnectionGUID: cWpTw3uNTpK7bZPHLVnL2g==
X-CSE-MsgGUID: e/Sx/UcMS/iEqruXNBdIPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14881145"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:25:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:25:00 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 13:25:00 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.63)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:25:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B0ZirbSQAhHBX1w+F46NjvwxrMQ+6+knxv+8icowF84Z4fMAF8VtkIhi5ifLLayFCJShToEMOgd/Bcxmn6ZqA3CmYaW5QP3xOvnD6qejlrL6ARlu5ZHChJAARGSK3nVTANuFMKOs8fxAW6VYIm9pCfSrd4/XFt8KWcZv2znFrNKsbTllgla4XnNpP+KBUvAJ9FthuTqJ7MyuSuwRMGd3ewDnqwcSevUGqBcwLeOlentE7dT88j7pPHZvv+TPUjsmQsWx8DKS1ktwBVRJYIpC7wJYhwhaC9bbIZesdNVKGsAxhJIryujy/tb2cUXm0sdPG8oJApXYT28qRkahyYRrbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z6g9uUuK0AA+1N3u/0MmtsoznR5lrZMfstsE2MLxO0k=;
 b=C4HNwo1b29gXoNmXHx8Cfk0EsfuzKvZl1DSR6yS1BcnIDuV5MrxmTpG8hEDKMfRI0ba2hBB7r9YB7dS8m88x/dh1Y4G+82on/b9k5A75Pbh5W9375XiEj0YxpLl1meBKZ+7/UMVHR1GgGKnjTpbKXClzHpIsnJC8BMeqoCq13u+cVJ7ysbqz3OKX/wl1Zyt9Xh+v095bxLVJ6ODjXl7a0+5ZdA0Hd+j5bvCLzK2XGrcoI6cyBjwXetKjvRkXm8nFWXe5y8YBB+Hlt1TCEk48c0TTHLDY+V0H0PQUtQHxqBEcn7Yu28Ikrw8Ctazz83QfwSPefrYrL8ud+tX/5VOTGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by CH3PR11MB8466.namprd11.prod.outlook.com (2603:10b6:610:1ae::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 21:24:43 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 21:24:43 +0000
Message-ID: <7ad1e11e-6ad1-4155-b602-53ce165fce33@intel.com>
Date: Tue, 8 Dec 2026 13:24:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/i915/gsc: Validate the CPD entry offset before
 manifest read
To: Jesus Narvaez <jesus.narvaez@intel.com>, <intel-gfx@lists.freedesktop.org>
CC: Martin Hodo <martin.hodo@intel.com>, Alan Previn
	<alan.previn.teres.alexis@intel.com>, <stable@vger.kernel.org>
References: <20260916172615.681135-3-jesus.narvaez@intel.com>
 <20260916172615.681135-4-jesus.narvaez@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20260916172615.681135-4-jesus.narvaez@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0361.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::6) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|CH3PR11MB8466:EE_
X-MS-Office365-Filtering-Correlation-Id: db62f082-a423-4dad-a1ca-08df5571acc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|261021123027099003|261028144727099003|261102123227099003|56012099006|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Izf7qOH66VBI//MJWlq0IugpPjPeCtySh33SMTj2l8ziXYpSBKSo7/rxEAhjjtdedJKyEe9+pUY1rCkRWRO7aTI1KZev5rnxVGigg2Q2J1H2pn/YUhkQ6A0ApTZnVe89sG3BShCDJypVD0SkXwZ2E+lv8yHEZHNi9RKnJQjq3CItb2Pi/Q9u4L5GKz0lNDSIpdfyjUl50+AY2bytzHS6CwFx7mi0G6VnI+E/GOxsv98Ie2IN24b2bqfZD/Tqm+xVAUzVfIBdtCQ74dMNdQBK0XQAFM8eAiZuhHbCnXSHwTOenvKKJZxjs+erotRmHm5jtrJJuZxi+1rDA4xvEB/AiJCzkMtVK3WHKV5demlKY/YesmvTS/MGOcNAUZEB9bUPc01meb6e0SboGhNpQElNU/FpBCXJmu8vLCvaLIiBW7HQSPxmmm6i8XT0xF1AJ47CgcccX69W7Q6pVnMK3THbTt+uL9Cs3lW7TY3kgHn7R9xauij5t7/nBgmoYm81d1462FamkI2pSDKjZ3FB/AzvH1CArJsm2ns9IL8ie6cA5K02bEOl/Hw8VJOqxlGRLy1GUvgEd6GBekjn+l8i5YQ6XKsXhdAg4nAQjj2X9CyU7dHpssJEyFoSyXw90XgQ0SYQxhmGv9TZig2PZkGVcDx3a/zu8vTRueXdTRTS4v0mjcA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4979.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261028144727099003)(261102123227099003)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SlJHcDFqNGVEMkd4QllTUkJESGZ5YVZkemo5WFFEb2NVK3ZNcVJQQkhqK0Y5?=
 =?utf-8?B?TmF2Ymo1Tk5tNFhjbjBVaHZMT0trejdGSG1zbWRuamE0L0ladk5wZzNSMzJ3?=
 =?utf-8?B?VS9oanhwSzZDc3ZYOUIrbVNJcG93VklWYmE3R2xhTFpwY0RQbXJkN0pOdm5P?=
 =?utf-8?B?TzJaR3V2TzI2cDZQbEdodmFiaUJHQkZ0ZEdNSXhvamo3NGVwM21hNUFGcDda?=
 =?utf-8?B?MkZ4RGVwemJGL0lDQkdqYlZPL0YvZG00ZUUycTVBR2F6K3NocVgwbEpvc3Vs?=
 =?utf-8?B?aXJIOEZ0Vjhwa1JnN01NRjNMRkJSZ29WeGVsQmQ1Mlk0c25ZYXI3Qi9QTzE4?=
 =?utf-8?B?bHVaS0xjeGo1K0FKU213cU1mWndLWUU2Nk9XSnZ5OGhDLzZJZVptM2dWandB?=
 =?utf-8?B?QWprNzltKytJOTZaclMrWUpGVjRHYmdIRkdmY3M1eGVaMTRTODE2dkhsanJl?=
 =?utf-8?B?UGg0MHlsR1pwVWpTSUFDdjh6VjNaenhYZHdKSGxHQXRpUGRTdWhNRERvUWt5?=
 =?utf-8?B?LzZ1clFCOTcrWlVDa1FlMnEvbXJJSDJRbGlIWmszZVdzV0dBdk1Dd2JxRjZQ?=
 =?utf-8?B?NXVCQ1RjallZS0R1THpEdmZDUGFSbDE5d29md2hXbzE2NEgvSnRHanBzTmla?=
 =?utf-8?B?bmV3R0kvYURNaVdZVkFMUU5HK21YaDVDTFJtSEZnNXRQYVAwczNsS1NRQkNr?=
 =?utf-8?B?MGNNRGtFU0FoSGVVczVMS1ZRVFYxUE1pRjM2Q1hObmFQMWg0RldDRFlCSXhJ?=
 =?utf-8?B?ZGZCck9SMlhoWlBqeTl0SVVHR0MyUVZjVmNqQ2FxeHZCWUhTakJOS1ZRNHFx?=
 =?utf-8?B?T0lpVVM2M1JLUElGQ0lRbm9VT2YxLzZRNlo1NGFueVAzYndIU2V5YVhtRmNh?=
 =?utf-8?B?bDEyRHRFcnFKdjYydlRNNGhmZk1XWklPZUlDdXFQUExENXhyK1FNN2R5UnBN?=
 =?utf-8?B?SlFxT0ZuSlYzRG13OEdKb1lkY2xWU0xUWVFMTXRFTXBNREQyd3VuVHBYWG50?=
 =?utf-8?B?Tm05cHpBLzZIK2NQVS9sd1BNUU9BWnNqTCt0cENjZDY0bHhLTk54ZFBuZWxw?=
 =?utf-8?B?Ly9HbzBIWEM2TnFmNlZJSXo4NXorT3dFaTd0UjlmeEtTTStuc2Z3a3ZETC9E?=
 =?utf-8?B?c0htUmlXczdtR3lUZDlkWDdqUmx0U0drUzN1YTNsaElLV3lPbUgwbVN3cEwz?=
 =?utf-8?B?a012Tmtkc0hLVHd4OWpyZUpuVlkrOTI0YTZidVBjbUdPK3ZiNm1aRnRPQTNx?=
 =?utf-8?B?ZTRuOFNHUjZjVUdtMDVDOXliN0F4UmgxMS8xcTUzbmFtcDlZRjQ0MmxkRWRj?=
 =?utf-8?B?bnVvdVE1RVpCZGwwaUhhSFFzQ2E5WXJWQ05rME1uVDNtcVBsTjZjRzBxazRD?=
 =?utf-8?B?M2FFdWxEY0VzQjRPQUorcnFQNWhKZ3dWQnNBYXZ6TGVxQ1pHMnZxSDRPTW5h?=
 =?utf-8?B?WXoyYUpoYjJnQWZCSEZaaWhzT0ZMeG9vWjlBb0ozK2F2RnIyQlUxVTFiNGEw?=
 =?utf-8?B?Tm1QVTFSalZkY3luK0lBSGtQYjg1ZSsvcGtFV0VJKzZOSjlONm9YTldyYVFW?=
 =?utf-8?B?YUdDam1mbk80am45SGdKMndna1pEY3I1RzNEQ0tEUE1aT1FqVGpXQkdkdnZl?=
 =?utf-8?B?MHdhU2FWalFLVk5kSTdyWDl4M3RjMHpPUjUra0MxLzdUbmtIR3NaTmNxcnlX?=
 =?utf-8?B?QituTHF4anByTGg2WncwL3ZOaU5sUUNQV1RZTE1NcDJkbys3aXVlSk5CYmJ0?=
 =?utf-8?B?Y2k3c3AzY1ZBT2x4SkdqZGpod3JPcU8zUjVucWx2WDBTQXRYRjMvcU5XM2ZT?=
 =?utf-8?B?aTFBbkJBN1hMM3dhSDRmekp0d2hCcWU5VFZxdkllTFplcHk5Z09Db2c2WEdL?=
 =?utf-8?B?dklLSUhpSDRlY0RGQThCTml0MFJuVTNFbVgrN29vWjRuU2kwYTZ0WXphendv?=
 =?utf-8?B?RnYzazcreUwxaXdmUGZ3RkpMNjJqSndmQ3VnNUMybTRuZmZlRkc2ZXI5Zmpp?=
 =?utf-8?B?YmsyY2tUQVJoMFhIMFpLQlB2MGc4eXRoRnplSmdJeWxLa21HYUZLbGlyWUNT?=
 =?utf-8?B?TFN4TTJKU1Q3dmxqY29qRE5QYTNtNS95dTgycGxvYWRUSmx5L04xSEQ0MnhL?=
 =?utf-8?B?Sy9zaERjMkVHdmk5R2hiU0JrOTZTR0NTZFc5d3JRa3FiREtadm05VXdNcXhw?=
 =?utf-8?B?bk5NOXRRUjhINWhKZ1V0SzVIN3BjLzJWdEEwUmk0RkdPSWRzR2ZMZyt5RVFq?=
 =?utf-8?B?UkRNS203RTRERm9VNERwUHBRejlUalhhVHUyY0dsUFIyVWV2clh6NGJpTTBm?=
 =?utf-8?B?NzhBRk9hSjRTTzlpcWo3SEh0V2JnNVZTYmhMbElSS05sTE1nUkhnTFNxQVZS?=
 =?utf-8?Q?6TI/Eck+/bRE5IXE=3D?=
X-Exchange-RoutingPolicyChecked: RZU10+R8Ry2aBEl6MjP730rj/b9nLT+VSv5EA+GfjhTdnTecKUArU1CSilaV/bKp2gAlWavFRutPyzdtv4YK22PLN22UGLSgfcOIPD23VsrAdKkLRUleMQ3PxXZabUPVge4GiMyhneWeyS2WkIcLyIgxPW/dlyKt2yzSUgEQq7Z0C/tMU0Yhj8Dh7Ku+eBNO02jLomRCSY7+Z3mtk/PdQjhPkajl9zHuGThTtT7US4ScLQgubtLqe1twFiKN5fvbEMOT1sfWzcUEo9mpMC9jqloGDopdn3TMqz2ipEJ9jBe/n0jorA8rG19qX2+sNF9VlAtHyp5glQBiiqTNSbsK7Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: db62f082-a423-4dad-a1ca-08df5571acc6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:24:43.0664
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wx64Dd2JGSOJmVHGECu9siI0JgoNJIj0DONQlD2zv+vpzPDUheiXjZRecG6s/lP74blt3qvCwaNhM1DbZsoq+UNkWWJ7a0COtSpBpm1qI1o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8466
X-OriginatorOrg: intel.com



On 9/16/2026 10:26 AM, Jesus Narvaez wrote:
> The CPD manifest offset was dereferenced without checking the bounds
> first. Therefore, ensure the offset and manifest header fit within
> the CPD region before reading the GSC manifest.
>
> Also, validate CPD header length before using it to size the CPD
> entry table, and cast the boot1 partition's offset and size to size_t
> to avoid an integer overflow.
>
> Discovered using AI-assisted static analysis confirmed by Intel Product
> Security.
>
> v2:
>    - Removed unneeded manifest offset check against CPD header (Daniele)
>    - Saved sub_partition_offset to cpd_offset variable (Daniele)
>    - Added parenthesis to manifest bounds check (Daniele)
>
> Reported-by: Martin Hodo <martin.hodo@intel.com>
> Fixes: 56fafa569764 ("drm/i915/mtl/gsc: extract release and security versions from the gsc binary")
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
> Cc: <stable@vger.kernel.org> # v6.6+
> Signed-off-by: Jesus Narvaez <jesus.narvaez@intel.com>

Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

and sorry for taking so long to look at this.

Daniele

> ---
>   drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c | 27 ++++++++++++++++++-----
>   1 file changed, 22 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> index d550eb6edfb8..ab6c19d4125f 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> @@ -82,6 +82,7 @@ int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, s
>   	const struct intel_gsc_manifest_header *manifest;
>   	struct intel_uc_fw_ver min_ver = { 0 };
>   	size_t min_size = sizeof(*layout);
> +	u32 cpd_offset = 0;
>   	int i;
>   
>   	if (size < min_size) {
> @@ -139,7 +140,7 @@ int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, s
>   	 * --------------------------------------------------
>   	 */
>   
> -	min_size = layout->boot1.offset + layout->boot1.size;
> +	min_size = (size_t)layout->boot1.offset + layout->boot1.size;
>   	if (size < min_size) {
>   		gt_err(gt, "GSC FW too small for boot section! %zu < %zu\n",
>   		       size, min_size);
> @@ -173,8 +174,9 @@ int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, s
>   		    INTEL_GSC_BPDT_ENTRY_TYPE_GSC_RBE)
>   			continue;
>   
> -		cpd_header = (void *)bpdt_header + bpdt_entry->sub_partition_offset;
> -		min_size = bpdt_entry->sub_partition_offset + sizeof(*cpd_header);
> +		cpd_offset = bpdt_entry->sub_partition_offset;
> +		cpd_header = (void *)bpdt_header + cpd_offset;
> +		min_size = cpd_offset + sizeof(*cpd_header);
>   		break;
>   	}
>   
> @@ -195,7 +197,14 @@ int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, s
>   		return -EINVAL;
>   	}
>   
> -	min_size += sizeof(*cpd_entry) * cpd_header->num_of_entries;
> +	if (cpd_header->header_length < sizeof(struct intel_gsc_cpd_header_v2)) {
> +		gt_err(gt, "invalid CPD header length in GSC bin: %u < %zu!\n",
> +		       cpd_header->header_length, sizeof(*cpd_header));
> +		return -EINVAL;
> +	}
> +
> +	min_size = cpd_offset + cpd_header->header_length +
> +		   sizeof(*cpd_entry) * cpd_header->num_of_entries;
>   	if (layout->boot1.size < min_size) {
>   		gt_err(gt, "GSC FW boot section too small for CPD entries: %u < %zu\n",
>   		       layout->boot1.size, min_size);
> @@ -205,7 +214,15 @@ int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, s
>   	cpd_entry = (void *)cpd_header + cpd_header->header_length;
>   	for (i = 0; i < cpd_header->num_of_entries; i++, cpd_entry++) {
>   		if (strcmp(cpd_entry->name, "RBEP.man") == 0) {
> -			manifest = (void *)cpd_header + cpd_entry_offset(cpd_entry);
> +			u32 man_off = cpd_entry_offset(cpd_entry);
> +
> +			if ((man_off + sizeof(struct intel_gsc_manifest_header)) >
> +			    (layout->boot1.size - cpd_offset)) {
> +				gt_err(gt, "GSC FW boot section too small for manifest: %u < %zu\n",
> +				       layout->boot1.size, man_off + sizeof(*manifest));
> +				return -ENODATA;
> +			}
> +			manifest = (void *)cpd_header + man_off;
>   			intel_uc_fw_version_from_gsc_manifest(&gsc->release,
>   							      manifest);
>   			gsc->security_version = manifest->security_version;

