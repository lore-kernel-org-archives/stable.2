Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798011643;
	b=DZbCjquvZES++Ysit+Q/8TS5fIIBG1+Mus9pc5r7qcKZyh548yW+wxFXm9fRhLn1FrjE
	 MB/N8iLhtwj38KcCQ3teclVdUkYnIawpr2DZdh2HOFtWd0sE3VIMl/vZDSxMPiDqYAgQI
	 Oy5iaw0iw1jg1aQ+7ClE3NFxabycH2wpGWYJl+vazmev5bcj4xFjTj9EhHB1FHaxGbhg6
	 KMJf1TmIuVEZLdZn6zjLDIDJTGH64IKI9i1Hv62+wLZLJeqsEkPR5lPBwqywY1699acm/
	 nFCEr9N3nRpda6u2uDvaunRWmvFnwohQq2ZJkOTq+2G3RfrJO8Q6miIDsiz/EEZv5jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011643;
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
	bh=+GSKQSGDLarfyz1sx4QRg6bPqCoYvbqRjnWQrpQdx5Q=;
	b=avrg3whASZ6ycYN/egkBMtcrpiCb5S5rKcYSVCiFrYuAvxZhdF4YBXyP1CV2BiIdSJ+K
	 0Y4tczVS1gU2ZrepP6koVojcK49KoOjzao5ubd2C/fOtT3YpQCalnV1o+vgwbVUBuaqxJ
	 4EyiJV+sPF+K35PEOS2pWd7zhI5nIV9WfNHkXLS4Tnd1F5tNSPpVO/seFnNTzXWkvMv7H
	 Kn3kFF8Y+mFPB9NbCtRbS/CMbGLjVZzuPitHfxmNOTzbuYcbrEZ/HRM9by2aB/bx6B6/J
	 A55gF/RaL/tWrqEM0aRKWmxhtAo6PYNP65mdZ8qyUYO3X+kgY/MBTGw+IinnTYz5+TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gJ32fmoO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CFA606A31A;
	Wed, 23 Dec 2026 07:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gJ32fmoO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798011642; x=1829547642;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+GSKQSGDLarfyz1sx4QRg6bPqCoYvbqRjnWQrpQdx5Q=;
  b=gJ32fmoObPXParlBqxNeISJUBonHa58WW5hBQrai3DRqUIAiXIuDht/0
   pbzh4bcM02h5PZ+u8Kt0dnmSTmHi6ziD2Kn4qS7F662gSzZv3HZX8zYSz
   69ASiFr0/ogo2bcXaTX5hfwEW0dKhOFXX2mUTC7e7xEO8ReqtwytTGcHm
   2g8O4pC1+y1HgfrGhRuBdPQq2eDtcV5WksjUblXGpyD9ypqwGUBIQUXTT
   sfq4amFytg2gng73DTXSmMSUvRTtk/endWEqTE9LQqsQGDwjvRvk0K9Xx
   /ztr/p/pUJqPXAbr+rxenh5UEDHM582eSxuh+how+fMEAPGWcoredOfHW
   A==;
X-CSE-ConnectionGUID: iNUcuAL+TuSGGiON7WHbbg==
X-CSE-MsgGUID: tfM3uU5yRR6mmaqcDW03Gg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7015628"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7015628"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:40:41 -0800
X-CSE-ConnectionGUID: YcmIQ0F9RpSOax/FFY96NQ==
X-CSE-MsgGUID: 0/1jeY8TQk+5Fhmctw+ZDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="17004999"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:40:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 23:40:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 23:40:40 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.56) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 23:40:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zfs1NQ1Fo9Bczx/+/Zh8n2vNzC/CvO6NO2jmqZQSD2jUUrIodbvKurZIphwbYduGdkAnvGJ0N6Q3++F5dn/ue6Z78FPRkRm4GcTsmonJAeUeBIWzhf8jn9+wTZ1RSC/xp5iodv9yqo2tS7bR30e8jqkzX9/Y29rp0NZ7kV8mpElaxaQuNQUj5YLjtYAyRvscZA/BRxLVtV9ISVpz1v1Bl4jVMki9OGgH+IAxwRpPESXY0U3sjTMGsUS3p8nIcRnqBukMRW8Ujoo9/OpW8YVfqdc9zLLc+O82Hb1UcD7sEcofiB95sbzTnMRFlqIUjf8TOZJ3EL4jYlSUzmUvPoXZ3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+GSKQSGDLarfyz1sx4QRg6bPqCoYvbqRjnWQrpQdx5Q=;
 b=MzZJ5HrmmB6sIsWBKWnXoMjVg5vc+g9M0hPP3bYarYLyI9hNcBJihd63ExFF+dQmYLYWLwkHPYWH99xfaBb25v6pAoCMjKbETgFCCuNAGyzYdnFsd74kWLw2RWCY8LXqUZqQ9JYu7CxG0Zxx3kGFWAa+8n5Ngqc1FgbPTuX2tNwZJXq6T4UpS04ft2f3l1Z5AZ2jx9kxZprUhDGDqgBoxwlkEWM/fRAeUX8WL8BMuBUoDYTURSQnUeba5khH+7uwJDe45wkpjjf7aDYyYo7xXPCPO/YAPMNGPwo5FiHBqBVDz5yRhFt1IjR2lOKXXgGuZGcBrsK6pHn6A02t6JFFPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by CH3PR11MB8548.namprd11.prod.outlook.com (2603:10b6:610:1ba::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:40:31 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:40:31 +0000
Message-ID: <2f984056-edeb-41ca-8fb7-99710f4e343a@intel.com>
Date: Wed, 23 Dec 2026 09:40:22 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/6] e1000e: Add additional systems to disable K1 list
To: Paul Menzel <pmenzel@molgen.mpg.de>, Tony Nguyen
	<anthony.l.nguyen@intel.com>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <tactii@gmail.com>, <andrebrait@gmail.com>,
	<ivan.fedyunin@gmail.com>, <stable@vger.kernel.org>, Christoph Groth
	<christoph@grothesque.org>, <ghrafn@proton.me>, Mark Pearson
	<mpearson@squebb.ca>, Mark Pearson <markpearson@lenovo.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
 <20261222190954.3459950-4-anthony.l.nguyen@intel.com>
 <a515faa0-c659-408f-8ee9-9b0ba57f2efa@molgen.mpg.de>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <a515faa0-c659-408f-8ee9-9b0ba57f2efa@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|CH3PR11MB8548:EE_
X-MS-Office365-Filtering-Correlation-Id: b048bff3-b7c7-4f2a-599b-08df60c80562
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|4133799003|261009223027099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|11063799006|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: WUccZ44KxAwuVcpbSSrCxOLcle+0obuU2f9Pq9VKXWleRvKaMYUpSbNarH/2QQc/MfqDeGpBkfvkhuSCl/+Uel5w2SVQxEu3kwCpNxrQJcLtTqW/N9oe2t2NJphoPIuUTbjJ3QmDmXNsR3axt8QmRTjWhmmwBe1ZkO/ys021mK3WSh1I44/b6Fg/MotdphZq4pavc6/PIMshuDl38KfzJvk7NVoVmqewZGY7K34aLgpBIRBBGDYoSoxlWJecF+VV8W1Nrlt1WlIeJuZYG7/dVS+BY+qhJLu1gYSKpiNJ4a7JnSZPqzSIIdb29l0v8IOHFjOAbxMY7ZXiCCWG7hi0jcfsxgjZG4aSC36pOBS3VQ3DHsEMVeF8QAeFN8B3VlIFKGf2uqcSTwbgWUuweOWUNUsF5plR6Mj5j67fs9H/q28900p4atLKqlAFLAE0NRSMCNfCkmOA6zWsuHQFvfnI/cCe3mlsHGlVN153+3w0YBZ1L86aZkt0GKkbZXeJKLH50KmeXCkM7J5X+TYVYq+9DL/N+CF/vfRT+/rKAcCPPKtt7Iscw91e8HPKu58mtOmv0lUS42IWQ3/Gil9ZUgpgd+bcr2Rt6PpLvqHbmodN+A3yM02+exgSmTi0gmNLpY1r
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(4133799003)(261009223027099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(11063799006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WU5Uc1NvOWtXZlAzeThLT2ZlY2hWNzB5WmxReWJra2x1NjNkdkgwWlNGRzJF?=
 =?utf-8?B?d2NWVGZDWjBzVG84MlV0cDAySEZCR1pqOUtieDV2OGg0QUhxTGNIWG9KR0lQ?=
 =?utf-8?B?a1RhRmJ3UzM3dDhBaG5hZmY1MHJwclF0dUs0NEkyRzRoUjZ1LzFQbERQRXpo?=
 =?utf-8?B?VlpCOU4vQmZqMWRHYmU0aWx0NU1RS2w3cVkycDFHZEl4cFF5K1NPTXgvRGtH?=
 =?utf-8?B?MTJPNWliMjBpREkvakdVd2I3SU55SkY5QzZhQVRlVGJ6WDN3bGVWRkhLeC8r?=
 =?utf-8?B?MkJHaGZET2xsdFg4WnpibXBUNjVaQS9wNVh6MXdZYXAxd1piQmtFVUFRZmpu?=
 =?utf-8?B?eWtibGNFRUlsT0U3TzNTOHZJNWdnakcvVDRTTDVQNEZiMGwvamNwbTNFRHA5?=
 =?utf-8?B?SXljWFZLZDNNUDZobXNTMStndWU3SmxVaFU1Y05Gbk14NW1vTFZ6cEpnZHZ2?=
 =?utf-8?B?MWpIcHVOdUt6WHZhR3EveHVGT04xTkdGdHN2Z0dsRjhJdStpMmZCNDJYYlI3?=
 =?utf-8?B?TGZMcWljNFBMQnJBNVAzdkpYUEY3SmNkQWEwVlk5Y05CaUs2UjFLKzh4ZXAx?=
 =?utf-8?B?c2tGTS9YTWlydlJuR0NEdWgzZUdSeVBJSjNwL1kzcWhzenE4dFU1QkhwYTNi?=
 =?utf-8?B?R3o0d1hTenpXMWYzdW5LVzV1ZTVDbldoZXoxMTBnOGRodFovL01PbjlGUkIy?=
 =?utf-8?B?S2t6NytBTzExUlpnSnFJamtiVUx1a0ZYaWd1T0UxSWlkaTNkOHZEdHY1ZzBh?=
 =?utf-8?B?Sm1hbzNFK3QrZGtXTVllVng3TjZrYkRDOTM0c1Z1SUJ6NzR5cTUwRSt5NzNm?=
 =?utf-8?B?NUh6MnVlMVhzbmJJM1Q0K1R1NEpsUXdUV0QrZGFFOVNMLzU0c3VGSlhmRU5W?=
 =?utf-8?B?U05rL3RqbHd2akpLN3ZwdUJKVEM1NTA0YWJUemxzWVlkWEdNZWZGWnVTS0w3?=
 =?utf-8?B?blBHaFFKblc1bVAzVExWOGwyVWdsQXF0M1VPMEV6NWtPMW4zcS9HZ2lqM0lV?=
 =?utf-8?B?aDIzL1VkNTI1SzZCeXhiMGgzVlgyNFFySWxIUmR0OU9EWXRSZlMwc0RRS0RZ?=
 =?utf-8?B?UkhwaHFtbkFpSC9vOU9xM29hQnd5QTlYaDhLRkpDV1d1Q2hIRUpRWnJlL3RK?=
 =?utf-8?B?eXU5cmZlMXE3QXYwL0R1bGo3L3JZK1dNdnVNZzVuendMK0FwUDR6U2hLYlFx?=
 =?utf-8?B?MWtHU3VWeHBQMGNFZzhnVTd2WVdWMlBaaE5TYm54a0k2Y2RIdHl3cjJpclhj?=
 =?utf-8?B?QWRCa3lrZC9RNytrb3JZYkdIOU5mUFlGSmxaK2VVM1NIeXZoVXNhc0s5b1dD?=
 =?utf-8?B?OCs4K25LbTdjN21XWkRtYWRlWEJVUFNRakF0ZlYwZElwNUhnc3dHdmtuaGta?=
 =?utf-8?B?KzFxZVY2cnFnblN0WEh0dDh1bXNSY3Erc1hpK0g0bkRpOHRJTzlJSll6UkNW?=
 =?utf-8?B?Wkt0ZFpXZW5uQUt2YUF3MzZRbU04ajVzU05xMExXOEw4V3ZKYzYyNEhLLyty?=
 =?utf-8?B?dUJQWk9nL1BFYnZveUY2UmdNSTNlK3NoSjNCUTVFUnRyRHFSNno2aUV5cldq?=
 =?utf-8?B?elJXKzdnSS9xSDJOT3g2REZhWG12UTNPVkQxbUtRRnViRnp3OG1FMDVLZ0dD?=
 =?utf-8?B?Zk1UL0g3cDhhcFlqZjc3OVVBV0IzeXNaMEMxak1HWEdVS2pmYTNmbFhpTFJK?=
 =?utf-8?B?YkhuOHZaSWNRemJtNGZEZ2VQK2U5YkZDV1JRWEkyc1VkbEpub21kYlRKVTJn?=
 =?utf-8?B?UCtsc1ljSGJabmRnZDkyVEVtWmdhenpkQllyTmFBTUxyQlhlRVhJcVRDazdu?=
 =?utf-8?B?RUJPUDJsN3hmMFlJZCtZTmM2OFdZNHYrWG9id3I5azJ6OGpUZ25xdFd6TGV4?=
 =?utf-8?B?MHBiK3QvRWRIZ0FkZHlwUFhlclBZaGFXTkhWbjhIMS8yRk5HbGFNT3VMZFIx?=
 =?utf-8?B?eTMwbWMvMmdteWhPU21pczB5YnlJU0UvNHZuV3NxSFRldzNYaU5Od2dESDhz?=
 =?utf-8?B?dFVLbmp0VGdnMFVsaUQzbEpDYTl3eXFoY1A1WjVYWExMVWlXZERaT2x6V0hX?=
 =?utf-8?B?a0Niam1lNXRjMzIvanJUVXNtenJwTmwxNmF5ZEtKRGlzK2tRQ01yUVlmUXRh?=
 =?utf-8?B?ZWFsODZWQTRBZ3RKQkUrWjlNckhLZ0tJWmRsamNxVU5sL05YdTYzVjJ1L2N3?=
 =?utf-8?B?SjlxejE0WFNUc3BzN0QwOU52Z2l4RkRJeHdTSTE1MFRRQWhkMXc2TmxkM2pp?=
 =?utf-8?B?ME1OangxVUlEMmtxVng2Q2Jyc3IvbCtYdXRIQzY2MXhyRTdDb2ZEYmRxL2R6?=
 =?utf-8?B?aTB3S1dyTkMyZTEraDMyTmNxSVJXUWJPK2xuMDVYYjd3NVc1anBRZz09?=
X-Exchange-RoutingPolicyChecked: fy9HjZCs38QrFWeTl2QxLtLaiZd1FNFWqAqaf9OwnfocguhfKWJM7qQ9gFKrkd9Ki67T1FfRkKtjgF6Z2cZBLLgegNFUZfY842hMfQliUyR2da9VVWKpgfD/tAQNidf+33K1L0CcKwp5qEUr7qMadMk0iddiI6UC5XwEHb2zknYpH32sY9LgSJUH+GP0kDKCdqNgUu7SZs2O5caVwiyWmcwN5sYVkb+M/LA4iv3hphej6EfdKnn+N4WJBGHaNgPCY+J1uYyOEs+STLEnY8Z87gjTybcbkdwbgMC3Z+n039AJ4iXCSCQrorNOIF5lBxySm2xJ4ViEs8bJHweWNSbE2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: b048bff3-b7c7-4f2a-599b-08df60c80562
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:40:31.1441
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EONX0IMQh5Ws5Sicr59s674V0bKqaN8kTVLrnPgLDgrjtDAjEyg5aMbhLUh9FBmOxXgI9qhbL+DeSeasBHH/Lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8548
X-OriginatorOrg: intel.com

On 22/12/2026 21:52, Paul Menzel wrote:
> [Cc: +Mark]
> 
> Dear Dima, dear Tony,
> 
> 
> Am 22.12.26 um 20:09 schrieb Tony Nguyen:
>> From: Dima Ruinskiy <dima.ruinskiy@intel.com>
> 
> The commit message summary is too general. Maybe
> 
> Disable K1 on 2 Lenovo ThinkPad T14 Gen 6
> 
>> On some Lenovo laptops performance issues were reported with K1 enabled.
> 
> What kind of performance issues? Commit messages should be self- 
> contained and a summary of the reports should be included.
> 
>> Add them to the list of systems where K1 is disabled by default.
> 
> Also the systems should be mentioned in the commit message body.
> 
>> Cc: stable@vger.kernel.org
>> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and 
>> re-enable K1 on Meteor Lake")
>> Reported-by: Christoph Groth <christoph@grothesque.org>
>> Link: https://lore.kernel.org/intel-wired- 
>> lan/87v77ial45.fsf@grothesque.org/
>> Reported-by: ghrafn <ghrafn@proton.me>
>> Link: https://lore.kernel.org/intel-wired-lan/ 
>> _kB6DUeC6oOmJnK0FobVVJHADewewO3wzeFw_GrempgMu6s5CUwHpkT16Bwn8tXRq0k_CN4b2NY6API37M6mVciEpH6DKbTqK7f13KMpmgI=@proton.me/
>> Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
>> Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
>> Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
>> ---
>>   drivers/net/ethernet/intel/e1000e/netdev.c | 14 ++++++++++++++
>>   1 file changed, 14 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ 
>> ethernet/intel/e1000e/netdev.c
>> index 59c813a5bab9..5df8d88ce844 100644
>> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
>> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
>> @@ -74,6 +74,20 @@ static const struct dmi_system_id disable_k1_list[] 
>> = {
>>               DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
>>           },
>>       },
>> +    {
>> +        .ident = "Lenovo ThinkPad P14s Gen 6",
>> +        .matches = {
>> +            DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
>> +            DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 6"),
>> +        },
>> +    },
>> +    {
>> +        .ident = "Lenovo ThinkPad T14 Gen 6",
>> +        .matches = {
>> +            DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
>> +            DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad T14 Gen 6"),
>> +        },
>> +    },
>>       {}
>>   };
> 
> 
> Kind regards,
> 
> Paul

Hi Paul, thanks.

I prefer to be broad in the commit message, because in my experience, 
the performance issue can manifest in various ways. Between different 
reports I've seen CRC errors, slowness, dropped packets, or downright 
DHCP failure.

I have not reproduced it myself, so I prefer not to duplicate the 
details, especially those I cannot verify, in the commit message. 
Instead I link to the original reports.

--Dima

