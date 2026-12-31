Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798720841;
	b=Q0iGQmi/XtUZRWrvMreB2+KhiWERiHcr0X/tPHj8Uxjb8N2NvwkYZaxcQedfnkEvQNEU
	 c+yNGv/0mg2DcgnS0glDEtnwLzaSdXaucmR30snmuPZZqoh7wfuRLPmjKfvuuxXO52fk6
	 1t8bMAs8HwKrcEUo9a4ahUrvfh5ya+MqwafY/YrqH+lpVZM1yIYdVyO9uoOaX8z8+QB3n
	 QNu1MvPimunqqX8RWI1+KKYHnC5mNTC6/sB73XdUy+knJF/ShDpwfteQygTGwpNCfHAwM
	 ZNO5ssMFU3fAH/0KYu1E5dTpPkOtrQazgCgfOO7/g2jXtgwT+AqpGAuw8TsmLKn+Fvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720841;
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
	bh=FBCuOBb/dth7Y1R68FF4miB4N9k/9X2MMcH3kAje9ss=;
	b=KrcTnujhMK6PX3FtVgWVx9V0Q+m2FcwdNiQpKfvMyju4wzcP9WZlQ39gTqiYpPSvKSo/
	 mhBrGsIof4jwUkAYHvSC2pdaCdR7iCrGVwRDQyBk8bJ8nzbEs+PRG0G+m8t+avSF1SQQM
	 tsA85KPs79XCe/1A7URMAmqySanIenKjfHAeTWO7CcmUJ5ON45Dkwp1Fg0jMKuoznX9ZM
	 kSNUmlfpuOHlCF+pi/sql42htrL7nnFKNSbEUo/hTKdHzaUi5cI5BCmRwELG6zTD4MtVk
	 OlBS5nl5ShHqjpRvnK08T3Ghg0pBdG/2nYM3gS3z3ikh7XanmjXtSd6xEI9SvYWj5zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aYjHXbc8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D078606A31F;
	Thu, 31 Dec 2026 12:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D078606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aYjHXbc8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798720840; x=1830256840;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=FBCuOBb/dth7Y1R68FF4miB4N9k/9X2MMcH3kAje9ss=;
  b=aYjHXbc86qVv84+oTxsmjRd5Qjw/iZsc4CcKns6ffF+DWXY68RO2UlKg
   TKprS6Azv5vUhhYWGNT7tq3/oA7FJuYHIAEMCTIIc+U1l4c9UvHs294D+
   kzAme4EmhN+lDkmvgtqUUYtaHgWFqps6tt1N/QAisCIBI8PkXR1+jKnAc
   0MN/m3fowqkdyfQMUe/W+gwGce8TRNj3812jzx5wjnK3qg99/DDLo+tQv
   QGoYoo66AeXfOW2zLbSk3MKQetjtVANYyIEu4WYBTBDtWufvAHH5VlaQt
   O1mWGSzJDHD1F30GpYx2Xl7NCzLsrdkeiJ0vauMB2yfTEBt98kEUZEtV1
   A==;
X-CSE-ConnectionGUID: kG8OEkwYT7uNHIrsEzHAVQ==
X-CSE-MsgGUID: 1kjx66uKQyij9sAOHZzohw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7595315"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7595315"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 04:40:17 -0800
X-CSE-ConnectionGUID: QvkuZPj5RAiupZrR8Hg06g==
X-CSE-MsgGUID: UE9ZzZRxR+6lpYDsXEnmWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20853332"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 04:40:16 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:40:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 04:40:15 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.51) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 04:40:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ASYogZmPAMARYyFoj0gQr+4svFWYenra4BUI76oCX74CWMr+q3iYCAB4ifMiS+KLMoJi4W4y0FJgTrKcOWqo+t3M71inM7Ic2mLS6HizMIK+K8EdO05Y8x57pVjceRHFc/fV5kFhHn8yEBICrjen9QvYKJ/JM0kG3OskPAG8JAlrYxMHbxqumjWIHdo1DxhnBERhnCyNK38TiuAbcjHSkZvBYkB/fnbcdhYkSOyv9/ccwiFkXbN4+OTlVgt5aNMg3grqWGaVPT+njGo7ZvFmzR4WtVQ9kQcjYup9d8OkBRWSLHkywryPV8TL/0+rLPpN3E8RdYF24azqzYnYfxMlhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FBCuOBb/dth7Y1R68FF4miB4N9k/9X2MMcH3kAje9ss=;
 b=dckBAxT5NMpvjsGjouGc/Fja2H8q9+ZV07lrR+JDe8cUyvU6zAxRfYMaM2T/YLk3GquLb3/InhEmPj1+iiu6PUgrTezlwj0QrluYgg843Ev5UD2qIWoEZmsesnSdlyFE0xyYIn4rP69CyOOdrnynjl2/zVkCXhmVwZDnGBI1JWwSP/1qCVgjoqwr0lIo3L2TzZ+wcsa1kDTroTJgKzJGpdVMzh3uBTElglDQHCrXizZzkhlsmTqOir8IROteP1qYIHzhoK3gpOtK4/sedHxyME7PEU4rmS29ZgsHwGxXTwXwp00mGDTw9Wkbe4DMUYgHtkW3eYRN0quCPOjPWjTkng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by DSM1PF21183B112.namprd11.prod.outlook.com (2603:10b6:f:fc02::145) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 12:40:12 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:40:12 +0000
Message-ID: <8a8731ea-7c65-40cd-8bcd-8634c1d6a381@intel.com>
Date: Thu, 31 Dec 2026 14:40:04 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 1/5] e1000e: retry a global reset the I219 didn't
 apply
To: Steffen Dirkwinkel <lists@steffen.cc>, Tony Nguyen
	<anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, David Ertman <david.m.ertman@intel.com>,
	=?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Helge Deller <deller@kernel.org>, "Kurt
 Kanzenbach" <kurt@linutronix.de>, Steffen Dirkwinkel
	<s.dirkwinkel@beckhoff.com>, <stable@vger.kernel.org>
References: <20261123-e1000e-tx-hang-v1-0-ecb4309942f1@beckhoff.com>
 <20261123-e1000e-tx-hang-v1-1-ecb4309942f1@beckhoff.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <20261123-e1000e-tx-hang-v1-1-ecb4309942f1@beckhoff.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0010.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::9)
 To DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|DSM1PF21183B112:EE_
X-MS-Office365-Filtering-Correlation-Id: 72f08e76-904a-4c76-4a24-08df673b362b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|261223233116899003|22082099003|18002099003|921020|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261009221227099003|56012099006|4143699003|10067099003|11063799006;
X-Microsoft-Antispam-Message-Info: qUY7pUYlBnXS/QtnpzyQC+5+WRTbiDfXWsjYgRrujT6I4DH0GmNviCgUUcrJhLECAGWsw2JBtUFU2RsRmOdmQO91kueRjzp09AXn3sieIf2x3pRCVTlfyK1CX9zMJxcDs5x0lcUszCmU10PPhkkQdQTzpmMfJi3SHcZHAQbb0G+Wxek8tQcp40b1ZPtLaQHa8xkOoHgPSr/ECs5dN5COtWuw0Zl9Lt+Ubw8tHesZJqRLcpaDK+5d+jMkWAdxSee6tgRX/SUKemMLSnU/QEyc4frNM3s2odetVutEpSrqu7vRrbcBVR+OZUBxU0ISh3R/5nfLHdcMj8fcPTuu9URfnetqgwgSJ15HnHjAUQWWnwDPLCJlPKm0wVRdtKVualT/EW3+lcHYfswKYyDmAuqmJYkmn1+cghaI0o9Arcg4Btsv/3ZbrQR4oGiGTZMgmNjNN2rW2bOhvl6nVxish70iSPsMa5BeouAti446ku5kvfnocQdaa1T9rr4hbM5/fv7ONveL4OYRgQ1vQSydGBje3Fcx68HG7zHhBLDWd7xfCGuiWD035ESlUJC8XBjAkacZCD4XdEowwfgO5dPjlR31XnKJ8c4OhdwdEgcmp3LR1eNBlOjokJETLh6vrO5KvShBsNBgBVcs+xc1+6c2uiX0b2QCplgkHu2Y++KsedSSrk6Tka5VfJaXDgZV9CEbOvrq3xLvNhG9t556LhoigZTYSQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB5520.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(921020)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261009221227099003)(56012099006)(4143699003)(10067099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVllU1owcnBKRWJyY1dKK1ZZWk43VWV2Qkl2dk0yL05pVDI5WkJOajJSWVlY?=
 =?utf-8?B?bncrUWpmSXkvLzFJMmFKWVVEWFhVUVBnMTB4YlorQzZZQ1pwQW9ob0o0b3ds?=
 =?utf-8?B?TG9XVFowZ1puRlJnTHArcll6MjVzek5pcXM0ZkN6aDRRdmdEc1VCQ2FXRTQ0?=
 =?utf-8?B?ck9sM2wxcDJVRGRoYUl2QTFvbjV3cHBDRi84d0VsY1VrUjVWZ0lyUXRRL2pk?=
 =?utf-8?B?bWlqb3IyWkY2YWlSc0ZER0UvVXhYWlRLa3g2MWI3R2ZMSjFIbFBBQjl1THBF?=
 =?utf-8?B?VFF0dFV0RUNxaWwxZXhMNzZMeVRscVFlY3ZXKzRJK0prRTZ4bGVmL21kT0JX?=
 =?utf-8?B?RUxpOW9rV0tmcnltLzFxUzEzUE16UnZ6a08zUjdGcnA0ckFjeUVCenVhbzZE?=
 =?utf-8?B?ajZHWG9zc3NIT3JEc0pTVEJ1cW5DcVZlOTA2c1hmRm5Jcnd5ZzNCSk5DVy8r?=
 =?utf-8?B?WEZhb2xKc2ptTHdaeFZLM1B4Q1llT2VLSlhXRUNVdWRjS3FpM0Jjb2RRdW4v?=
 =?utf-8?B?cXJqdmJzRExLV3NRQllEdEthWlJlUVdTeTRpQ2l4THE2eXdtUXo3WEg5NDVH?=
 =?utf-8?B?R1pHd1BSUFlKN1QyZkxoNTBnYzVNYVlGUW5IZkhreEdNaGszYlFjKzRZWFdy?=
 =?utf-8?B?dk11L0JVd1FLbjVCbzBrTG52M1RFUzI5KzVMNWo0bEtpMGVmandidkU3WWpy?=
 =?utf-8?B?MFNBb2tsWGgzRmJQUDJLUlo0MFlrSU0vQ3FpalJRc3E0Q2NYZXpUQ05SdGdk?=
 =?utf-8?B?UVpBNFkxRWdxYStsUVozMkZKOXV0NmQvL0hyVVVXZHhOc3BCSm9kME9zNG9k?=
 =?utf-8?B?T0s2ZytKamJKcE1DNXpQaEZDT1F1YXVYdnZmVHQxek1OaE5Wa3d0cDVXQ25E?=
 =?utf-8?B?SXJjUzJHbzdXWWVMdVVoVG9NUm9LdlFyL2RuLy9raVYxWmdMUDVGMkRwbzAw?=
 =?utf-8?B?aitNRGRyV2MrSXpVQ01hZS9TZjNxQ3VvdHJRbFR1Y3B4YkdHVi9MeWx3RTlV?=
 =?utf-8?B?OG1jdzNOYWE5OFpzeUM3akMzdng5TkdMSUpJaGJyWUplenVqSnhPdXVTcTZK?=
 =?utf-8?B?dXNNVVVkWU9CSUN6aGJDdDBTQm9TWlBRVFRLeUhSU1ZKTEgya0daMUhxY3B1?=
 =?utf-8?B?YjhUYjZ0bytaa1h6NnJMWGttZXQwcTVtQzI1NU8xWTNLdVk1Y0k5S09Ga3l2?=
 =?utf-8?B?SEVhR1ptWCtJOHpaSFN5YkQ3ai9LUjROaDVDbEkxc0RiWnI1aVNqVHQxN3Nw?=
 =?utf-8?B?WjRHTWhTRExmRWdlK005bERrejd3RUN3SFhqb3pleThXOFp2QW9aQVNMNEQv?=
 =?utf-8?B?ZjV0U2NXVmdiQzRpOFJmeFA4UXo4dG5XdDlJMC9VS1l2TkhrM0hOb2lmdnFo?=
 =?utf-8?B?dmsyVS9XZkVQMSt4SnNSckpKbkVCZWVEdkNTbXg4b1FtTXdBVUNaUmF6OEtt?=
 =?utf-8?B?ZSt0ZlJkSWdhZEZQcm5CSGhIWlNVOUxsMVBzWWVnZVNsc3phZ0NqMVNSejJS?=
 =?utf-8?B?bEhaNFBNUGpRdk53MzNYQjA5cFdldytCcUpHQk1BWkVIZ1lPeWVBcnQyS1ZU?=
 =?utf-8?B?VlZyWVZOTndpWWpjU1ZwTTJBekZpankybStsVFIyUnV3NUZGZTNWTm4zaFVq?=
 =?utf-8?B?TjhJYi92QnBmNEJGbDFMOWdUa2ZSZ3VpZnNUL0JkYjdqSk5SYzV5cnJYZFFp?=
 =?utf-8?B?WG4xM291WXFSN2dYd01Sa25RMjlnUDk4K0Z5U2JiNzRXQlo1dkl0OVVib0dq?=
 =?utf-8?B?eDhYZWZ0amFqeWcwaEtRUHBvOG1KUjFHWFpmUlBBcjdNMjBNa2pCRS8rRVph?=
 =?utf-8?B?VEZuUm01c2pyNHdrcWdFcGJUMXdFL3d2Vkk4N2FKdENhSVMxMk93a3ltL25K?=
 =?utf-8?B?SmJpdUpEUEN1anZCaTBrbFp5Y0ZZYUFCeVlzeDllWVFVZHQ2ZlRpUlVmN0RS?=
 =?utf-8?B?WkpkRlREci83R0FkMDkrWEl3K2d0RHd3OE9HTThiUjVWdE43b21rR2Q0UGIz?=
 =?utf-8?B?TXZlMEdiTEdHZGJLUEdoR0RxdjZuTmFOREdDUjd1d253ZWRmVm1URWcweUl0?=
 =?utf-8?B?ZVhGRkNRTExuR2tQUUxxWU8xeG40UXBHd3JHbXE4dHFjbDkyeFl4Q0lIdWNT?=
 =?utf-8?B?cEhzeGxnRGNzUFFscCtPdzRrRzFKcjFPYlNEYmpIQUNGQTh1R1FFemF5bzBP?=
 =?utf-8?B?U1dOc1JmYnJDRjBTMmpBeXlLcVU0eUN2SlVOWGVvbXBKVmFFRHVhOXQrZjI4?=
 =?utf-8?B?L24yTFVWdkJSemRURU5WcERndVdUbjZYV0dJZ3p0TEZOeFMxb05lOE1rV2F4?=
 =?utf-8?B?SXlSSHhHY0RDYngwVzNQRmYrdUo4ZnMyL3ZTejErTzJKTGRKVGlGUT09?=
X-Exchange-RoutingPolicyChecked: HdrkaXG4eEgzH4LRLXefFILBSU7a4+hXwCkCXgZbD9uYViEiwphfb4VlYkGkcLsprrfFdg9bTRoLuONMQWl1SbDbupxKrkUKTuZ6rjVeycDcWu0Kvcr3t5354BdWGIYSMHeLkN/VsgdAEdnQHhPDHqX3kv03eODugwOzNXtrhQmJPzZjdetQImL8TymBzSZCMw8SMYpd6s/MQlG9qP4fWd2a6/kY7+etbkGVuy/2g0CMYBXdFyT7noggZGOIh7+NUV6AYokC4Od8X4tKPbkgy3BMyBtYrbzpZ1f7OT/GbTfHaIn+ubYRKtF6stGY1bjaxgOaqYRF+L69dQwNFJtUPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 72f08e76-904a-4c76-4a24-08df673b362b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 12:40:12.4226
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FyfvsJy9Yyp3EQoIQDBiMJcZ5JqoWzlI0558gM0yE4QDgsUeSb8KsEYCCHRE8LVrEaGqDUdj+zkCeX/RLvmylA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSM1PF21183B112
X-OriginatorOrg: intel.com



On 23/11/2026 11:55, Steffen Dirkwinkel wrote:
> From: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
> 
> On the Beckhoff CB7268 (Cannon Point-LP PCH) and CB3067 (Q370 PCH)
> boards with an I219-LM (8086:15b7), Tx sometimes hangs for good right
> after boot: "Detected Hardware Unit Hang" with TDH 0 and TDT 1. This
> was observed in the field and reproduced in CI, where about one in 140
> cold boots hung.
> 
> e1000_reset_hw_ich8lan() sets CTRL.GIO_MASTER_DISABLE through
> e1000e_disable_pcie_master() and relies on the global reset to clear
> it. On these boards the MAC occasionally ignores the reset: 20 ms
> later CTRL still holds its old value, GIO_MASTER_DISABLE included.
> A debug kernel that resets the MAC in a loop lost up to 7% of back-to-back
> resets and still some with 20 ms between them.
> 
> Check GIO_MASTER_DISABLE after the reset and issue the reset up to two more
> times. In 122 lost resets the first retry always took.
> 
> Tested by power cycling affected devices: 13 of 1816 boots hung without
> this change and 0 of 2830 with it, where 19 lost resets were retried.
> 
> Fixes: 79849ebc0e06 ("e1000e: initial support for i219")
> Cc: stable@vger.kernel.org
> Signed-off-by: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
> ---
>   drivers/net/ethernet/intel/e1000e/ich8lan.c | 27 +++++++++++++++++++++++----
>   1 file changed, 23 insertions(+), 4 deletions(-)
Tested-by: Michal Cohen <michalx.cohen@intel.com>
