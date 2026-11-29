Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795983370;
	b=AXeORyKxu7uSM+38mqcl2k7gCxOvN8GLoC6dRoVsVpcle/jh8x82MI9aqIOV0OidFl1e
	 tFJ63kpzUMaFGKESDxOv/LGxAuZfJGP3GZhA6JqPq6L/suAlL27Ej81zS5Z00wRQHgimc
	 B66WePi+1DtCLVvG55tregIGftIWaaOlVpXYIueRXsbiK7IWlzEjDshjafKQyDcAZYnrj
	 wYDcHTknFlhVHkxmGBi9LkpIIClFgQWOQ60CEA+DoM8kGW6MyisrLf4nD4NN5KuGGtqg0
	 NWk29MnCFluHjBQbf7YHJc9kYS+4RYAZo1DKtYxRCvwDLiIRGIan+jBaMD6PH7moMNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983370;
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
	bh=1UIGFpqxnqsYI9Rsi3pUBpdBp/UDMtwGrtOuNT8sGw8=;
	b=AjPjNazoNrcNcm6x0SM0/vzmOmewyLSRXRSNR/mTPlf8f+m+3ok5GKyy0ardjU76zSkU
	 8NVp8iirOYWHtFPRaVSlB/uVCnPH8EC1joOl0tKMuVqpD96Y0YXgvKUqySlDF63JFwMHg
	 YO9pYPTxqYt58H1SNyuB5DLuF2JrPjl83lC7AxEjdcyhh10VPrvoaQEb1Gtt7grqy9/vQ
	 7TicxxXxzRxqXHpTtfemelXIzySbtnl0wQwjIFmMGQkMfPJmyNL1x62/sO19MREpPSSmX
	 xBQ5KtreehNclfNA4QGLnrKFZsDTLPNMHosiapL0HsiwFakZBALbzl680t6zoUVJrKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FfxJLfz1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A693606A31C;
	Sun, 29 Nov 2026 20:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A693606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FfxJLfz1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795983370; x=1827519370;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=U7Jz9SsQCbKq1kwjw+yzowErJejUXrllqUSJGhv4TFI=;
  b=FfxJLfz16UvHt5446vyOei2aYgtusYgKzbMndVzZzfGl2kkvlKvurCww
   +TcbqI3GHcL4KeOroJZY+dG51Jyn7O/SbV5YGI5vkphuJM34dTA/LIU2k
   1AiwQCk9Nr29f21s3BXwLY3YO17pyd9TNzdBPkRJd8BD+agETAv0aqnhJ
   K+7bZat7NwwU7WMyRomLmbfvcTENxQz4ftkUzTN4m6908fvHC5WVo97PP
   g2q90yFh0FqjeR0oL1ev/wbME0GEvUEFHxU+DCsGUP87XW938BKTNCevX
   auSoToEOrOpRVKOst16JM/Kwb8h4NH8GGTCNC1W++k6NEplu6p6p/wF04
   w==;
X-CSE-ConnectionGUID: 0W2qHSpJQ56VGR0iaBcv1A==
X-CSE-MsgGUID: f5ERReeXQ/SiKWp+5H+NWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4713682"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4713682"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 12:16:09 -0800
X-CSE-ConnectionGUID: 1J5EXDBpQPO19iRbhNtRhA==
X-CSE-MsgGUID: y0Nm4vmlTvGNESfQCHcfuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="14460057"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 12:16:09 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 12:16:08 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 12:16:08 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.9) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 12:16:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LpKsDpGuJVuqgCfSt1KUKY2+ykD4yuP+J/rW4buQuiSdexrMY1sSRmzpKIyHlSfgUoknIpnn7L0Bss8RZNbHmBXVY/wkbIwrmKcUgwRsxql7iM+3Bh30JwE7m8jzOMf+YXYXA/FRdtCZ7U8w0qv9zvdIqfoEhal6uELzLfclDXb/i8eN6zt062KuCwIms725vY3sRUI4O9FMaH6NcQIkZdWQfPdx5bI9B2QvooAatU4tyIb2IDZwLAshIljIrTP57TAUYcowXzcfTipYYA/VxpKdVqYX221QiF0Podqbym8+ImiWevw01FvUNL+R/oI3zESl3uLEITkTLgmCMH23QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1UIGFpqxnqsYI9Rsi3pUBpdBp/UDMtwGrtOuNT8sGw8=;
 b=qH0Z7XPtrSb+sSu9aPijh8LJOVE0hMvefjwwrfF9QWT3bF/uliHnJ+/sIXIHJyxRaKbUuHclsiTqBjNlofZQZHo8Fn7FeF+myNfcAkQFb/QiJXNvKrd8ghO0RobDELPgw17mAH1AvBSuUOjafC5pYtSGk69NnIAGnPG9Blh3QZw0acQiPRi+2wthy2e/FFJQmyRTCDfvmg5oKXkFODECvVZ9dHMaUeRtmiOV8FUGGx2JtxqWPhlnbYDHuM/c/IzDVQON45L4wkW4qXGMhfFiKMlvQGtAjo0dUtx17fi7Sv43LPUm/6IP9Pz7w51D/D7Y+ApcT+N0kMWBl4Z0qwxGPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by DS7PR11MB6104.namprd11.prod.outlook.com (2603:10b6:8:9f::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 20:15:57 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 20:15:57 +0000
Message-ID: <52046ad3-e7d8-4426-9484-6193b07cb5c1@intel.com>
Date: Sun, 29 Nov 2026 22:15:50 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/5] e1000e: do not cache the hwtstamp config before
 it is applied
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Linkui Xiao
	<xiaolinkui@126.com>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Linkui Xiao
	<xiaolinkui@kylinos.cn>, "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261028090455.2291659-1-xiaolinkui@126.com>
 <CH3PR11MB566895BB8161C896AFE24A0B7AE56F2@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <CH3PR11MB566895BB8161C896AFE24A0B7AE56F2@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0028.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::10) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|DS7PR11MB6104:EE_
X-MS-Office365-Filtering-Correlation-Id: 35966587-f181-4fb1-5300-08df4e5593bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|921020|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: PdEsl2AAIuF0AtYDPwjsCHZf+S1kREAHiezKLzDKU93bkTGooobjdSyDVa9qaPhlhdZpXXTsHPzuafYHCIXxpLimG9qVjnnsmtubc5C5BnNdAZ7S5Kx1QGRz+Ib6x8r+oyXRdNgu2rtgUWh46SeeFb5Gqt4NFyBwmZczO0Rdo5qoEuz8s0Pb5r1AzSRz+iG4FvGSI87t2zxP5253kB2wR5n88m9ghH7bHhSbQTntvTZ4f0apM3QlDP18UPtwvxhCF5m+RJuzy0hbLa0X0+ze9wb3BLvdVVFB8Iy29AKuyV43iP6NFBpjoc0hziYFjIJlz7hkGcW1O39ZtKHh8GyWaqGo8U+0lTEIhizkLsQ8HZNauXuV3EP3xW5GVrbv6rBrmSCGsj8eZTLypnDKYBccTWreT+jxguEYCuya79pdpbCH1DNOde4i0LtczM6Yxvd45UHCUpDmwD7jtCewPCzpDA4qUtWe08+jjnNKCenHDLvHdJWu8UiGYE9eaD5nAyas60gnqM7ZNU6WKsweDAMGyNeQsZoBpQ1v4K2M9iGfaN/O/wnfY2t0qOUNuWvQLakaMLGf9A0gRoZxD5zMxvDpiJv3mC84az4c5zrWHGcSw/h3YySWdUiXwCMLR7ApeVpGqo2VSjNZ3JMJxODDnyNz7Im0Ntco4nDJngQcKBNJIXGbOhV9gpO7JAYe4F0gzM7BgX5qG0VjWQKrPV+I/rlUbQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cUViR29EeXBLcXhZU0VNa08wMHhlc08yc3U5TzY3U2ZnV1R4Q0hjM1JSRXNR?=
 =?utf-8?B?eFdGUVg5a0ZhQlZQSndVZnY5bHNjak5NQUNKSS8vaHpxalBDeUM2RnFpbVEy?=
 =?utf-8?B?NXZRNTdsbmxFeGVLOTRoY2l2S29JUERISDZ5eUdxQjYrQlFvSFltdGQwdCsr?=
 =?utf-8?B?MzJIckxvUEd5OFl5R0xLRGNoUTdhVUNHUTdlQ0Q4ZnZhbklDL1ByZXhFSWFW?=
 =?utf-8?B?VlJtTzByc2RId0t3WmlYU0h1elFvUTNkb1BsakZsbVoxdHBiamViTFdrNTk5?=
 =?utf-8?B?eEtMVXo2SFgwR0hWZnR0Skh6VVI0cEROSUcvN1E0NHpjUVVwVEtwYUErWHRM?=
 =?utf-8?B?MzB4SGVSY0VjMjZjdWVxbkUxWXQzbkxxNW5YWlhWTTNtcngrY3Y4NVQ4ejhs?=
 =?utf-8?B?TVhIcG4zT2RiRWlkVmI5Tys2YXYwSXJHczFuQnlabkdJWSt5bVd5STlWengv?=
 =?utf-8?B?dERzcXRhUXlEcS8ybVl0ZnZqbWNzMGVldmRlTGx6TEVvdXR4em1ZbXFGWmw1?=
 =?utf-8?B?NHpoL3MrbGZQY0tQVXg3dkNFNGpjU2k3SjdoZUVuaXMyN1ZFWnlTRmpOaDJK?=
 =?utf-8?B?bjE0YWE5eE5ZVnJVQ0QxM09aMzRrazlndnR1QU83enFJMTJMSVByTExIbitH?=
 =?utf-8?B?czRscmtpT1RsT1RnTWREYjIyV2RsWFZ0TEZub3VzeXJyTnRudFJ6dHR1Zmpy?=
 =?utf-8?B?S0JPK3VRMUJBb2t5OXpiWGhZaWZ3eklXWG44M01icXl0TXNidWZBOEJzTW4v?=
 =?utf-8?B?Qm4zWkNjUWlUNExDOHA1MzBxaGFKS0pvWXd0bGY2aVRJMjJkVExFVGUvYmF5?=
 =?utf-8?B?WHJTWnRva0M0NGltVDVDTWo5eUdlaFJKNmJodlhPclU3QTdQenhIUjVzcGd2?=
 =?utf-8?B?U2J1V2x1cE50Q25MRVZ5anR5UGhjYVBVWnhtNm5TemVZVUdITEV0TVErYURO?=
 =?utf-8?B?cThuWkxtNGdGaDhxVGoyWmZ5QWpoMHhMczVzUnZ6U1JZaUp4ZENneEE2OUdN?=
 =?utf-8?B?NmIzUHlybUhZVmIzYndiWWI4NUd1U3JxNyt5VTJVQUJPTTdFN1ljM0tYZmsw?=
 =?utf-8?B?RFRkeC9UT2ltUW1PSFhFeDYvT0NBOFdtS3BhZERVbDZhRmRUdGxPVkNOdi9s?=
 =?utf-8?B?UWptQkJ3SklUcGRDUlBPSTlsUHY4L1F3eU1VTXdWMjE4YnhlNzJsMW54OWFv?=
 =?utf-8?B?aURuWDMzS0JMbmVjRmQrZjFBNHVtODJ4QmtIT0VoVnBUVlZTSnpBVkw4SDR2?=
 =?utf-8?B?L2dBV09Fa0dTMFJkT3lmUmQya1dHbjAvaVNFNVVjaDR6b3BwalFndHNDMk13?=
 =?utf-8?B?K1dNUms3N01KMWZCbW5EdHpJVldOVWI4aUc0cTlWTkhZQUlCVVB5TlFlZ2FZ?=
 =?utf-8?B?RkF6RVFVWnAvNkloa2cvamRadG1BRUVrT0RBbTNSU1RHa29lQlZESWtNeFBP?=
 =?utf-8?B?ay9wc0tBanE3dWpnTG5SbXFaZFp3V3FjRVdqMHRjbzF2UmRpeVlhZmtlVWVw?=
 =?utf-8?B?QjVZUVc4VlNNWnpPNDZJYWQ5RXlIVW1ZN21MWjdHYytuUzAzUzNnWk80MTBP?=
 =?utf-8?B?VkcxbjRXS2dGODNodklxRUtHQis5WlBlVXRsVktpS3h0dStDTnUwVEhtOHZM?=
 =?utf-8?B?YXFwUUNQVFp0aVFFSjRpbnBmUDh1VVdyMy9EVjBYQlVNMmZyWGJITUNVaVJp?=
 =?utf-8?B?TUswRE9ab0N0bTdoZWMxTjljZVg2M0d2KzhVZFpXVTlSNndkYnU1ODFOS1Fs?=
 =?utf-8?B?bGtzZlhxOGNPR0xjaTRaT2t2MnBBU09GbTArVXBqSmlBSzB4cmR6eDRRbVRq?=
 =?utf-8?B?T2ZpSHhPR3JtT2VTdTFZeElaVnFzb2lBSzVFUWxRRXExZUZnZjZPK0FxNlZ4?=
 =?utf-8?B?OFVYQ2xGYWE5cG5ZOEkyaC9SWDVTQ3RiMXpTRWpGLy9laUxGZHBNTXhQbzdj?=
 =?utf-8?B?ZllRVHlVbFRVQzF5K2NrSXpmczZOaWZtczBocDE2SVNLYUExV0NnODlqNm12?=
 =?utf-8?B?dG1Yd2RXNlRCU1phZVExbm4rbUdtM1FJUTcwNnp0aXp6SFI4Q3RlaTF4bkR2?=
 =?utf-8?B?SDNoLzhOS2hqbTZFc0dyRENBL05ZeVVBUVBTZ2NsZEtscTZyV0FyV25RYnhS?=
 =?utf-8?B?SGdaTkR1VWlleDN4ZWU2WHgrbTVmMTMxMnpaQTQ2VExMTVcxdkI0TFhmRm9q?=
 =?utf-8?B?ekZOczl0RHJRcStybzFBZTh6S3h6UWdpS2pITk94TnFZUC9kajFHaG5GVjV3?=
 =?utf-8?B?ZnU3bjZlSmh3WUtJN2RnZno0cm5EOVBVRjRCbkdsNmliRlNDVXBOZnpaSEZY?=
 =?utf-8?B?SFRhdVdRcUxxbGRlK1VkU0RBR0ZxTzNqbTFXZTEvUHRNc2lSdEE5QT09?=
X-Exchange-RoutingPolicyChecked: Lq7zm9OvHyQrHQLlHSKQynrcTx6YSLoGeWF2IVYHVFYI5eBprL9vb85NhG9nkRfkjC5e2H0xWrLk9+SwysaM3KYOb4E9fSUXgi5FGvztdqLxhfEvJQxL/P+N0M39L+3ZAyuNN3UorSCg1brwpzw13cefSnfIE3NDd6ZqpieRP+Xg+Hfz/fYg3GwzwPpedwNUEGeo2lEmZh9jFddDBT5cR1KUVms/ugEmzBywXdQ+KjkkT52CUap8YDajuKkytz6C3TWH7cP3RRQmQlbY96V++iGfzDp5YQbO6p50HRy9MCEGlFpLVEQx4P2uBJsTCruKLZ8Zg57iHJV25XMnLi/iLA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 35966587-f181-4fb1-5300-08df4e5593bd
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 20:15:57.0127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YxoQ8/HtWFSaSLKkWTCe5J7TOENluswjru8GGblPFMObFzlWJuVfMyoqvQGPnIoVjS1LO4wgmRUMGdyPN0tc3WkVxwOQgPEQbILu4uirGvc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6104
X-OriginatorOrg: intel.com



On 28/10/2026 20:32, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Linkui Xiao <xiaolinkui@126.com>
>> Sent: Wednesday, October 28, 2026 10:05 AM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; andrew+netdev@lunn.ch;
>> davem@davemloft.net; edumazet@kernel.org; kuba@kernel.org;
>> pabeni@redhat.com
>> Cc: intel-wired-lan@lists.osuosl.org; netdev@vger.kernel.org; linux-
>> kernel@vger.kernel.org; Linkui Xiao <xiaolinkui@kylinos.cn>;
>> stable@vger.kernel.org
>> Subject: [PATCH net 2/5] e1000e: do not cache the hwtstamp config before
>> it is applied
>>
>> From: Linkui Xiao <xiaolinkui@kylinos.cn>
>>
>> e1000e_config_hwtstamp() stores the requested configuration in
>> adapter->hwtstamp_config right after the rx filter has been
>> translated, but the two register writes that follow are verified by
>> reading the registers back and each of them can fail with -EAGAIN.
>>
>> When one of them does, the driver is left holding a configuration the
>> hardware never accepted:
>>
>>   - e1000e_hwtstamp_get() hands it back to user space, so an
>>     application that reads the configuration back is told that
>>     hardware time stamping is in effect while it is not;
>>
>>   - e1000e_systim_reset() re-applies it after every reset, including
>>     the ones the watchdog triggers, and keeps failing;
>>
>>   - e1000_watchdog() starts polling TSYNCRXCTL_VALID for the cached rx
>>     filter, and e1000_xmit_frame() still parks skbs that ask for a Tx
>>     time stamp because it only looks at FLAG_HAS_HW_TIMESTAMP, so they
>>     are eventually dropped by e1000e_tx_hwtstamp_work() with a
>>     "clearing Tx timestamp hang" warning.
>>
>> Cache the configuration only once both registers have been verified, so
>> that adapter->hwtstamp_config always describes what the hardware is
>> programmed with.
>>
>> Fixes: 62d7e3a2d006 ("e1000e: Validate hwtstamp_config completely before
>> applying it")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
>> ---
>>   drivers/net/ethernet/intel/e1000e/netdev.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c
>> b/drivers/net/ethernet/intel/e1000e/netdev.c
>> index 35f5590228eb..7ae33273734f 100644
>> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
>> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
>> @@ -3715,8 +3715,6 @@ static int e1000e_config_hwtstamp(struct
>> e1000_adapter *adapter,
>>   		return -ERANGE;
>>   	}
>>
>> -	adapter->hwtstamp_config = *config;
>> -
>>   	/* enable/disable Tx h/w time stamping */
>>   	regval = er32(TSYNCTXCTL);
>>   	regval &= ~E1000_TSYNCTXCTL_ENABLED;
>> @@ -3763,6 +3761,8 @@ static int e1000e_config_hwtstamp(struct
>> e1000_adapter *adapter,
>>   	er32(RXSTMPH);
>>   	er32(TXSTMPH);
>>
>> +	adapter->hwtstamp_config = *config;
>> +
>>   	return 0;
>>   }
>>
>> --
>> 2.25.1
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
