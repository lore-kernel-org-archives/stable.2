Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027459;
	b=qzLGDQEcXoZjdUUaSVm+zzfno67tmheg+jzSkM2V5BSnFeKocRVMHJAU16/rtk5OeESR
	 fugRphIategewc1zmVmhLl8TM5BFCz/v3q40rsYyHsWpccAnzmnEpUfu7spadJzLvEPBb
	 L7zGUMyvOPFha4p6NH9f7tDGSiUT2+e8N23tH1dG4jlVlcveXwbsZHWQRgHINq02RGJsP
	 yF3ojjXwdHgvKdgfcbLHhxMpdg/fwq6IpubRsDMXzjfdcQXoBDOFe2bRdHy/mteV3Vssp
	 osQ6WC7S4t0ccp+xptk0q1Xzlrm0NRBhKqGiR8IJQBztuR5YhwRcNp9AcCJVXvPa/QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027459;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=QBCG9dUJnqfPMcec1/z8vlnAxGsuiGo5jg6usOy7EgU=;
	b=wIbme/nkW2R0SOoY42o8d7w29klez0EZLQdiG+4Jm8nGgE5E+flK6BkSqOUXvEXafAYb
	 4yA73rAg179zXqiABiGOLUQEqKuhbu68ecs+NgFfG8Or81fLSc8vmwO4gLB4YxbHpjaST
	 9d7FoqFakgLKEsRH/i5wGkAghtnShKtxB/H6Crju1KQtQiMxIp9CPIi2W0fGFxPhFHAL/
	 GipE4uzCcAJnE4jezSwe1Q5P/Jjcu1NDS8cmfjHvlQfJcX4Aljlqk5+7OS5nuKflMJnjB
	 gk0SwZO4uoHy0U89tahSJfvIAuFLwxoJjtNzJgNGIKWx/JnH/QvUHanqjDqMYgRCbYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jhd5e1Jc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C212F606A31A;
	Fri, 11 Dec 2026 22:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C212F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jhd5e1Jc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797027458; x=1828563458;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=l5T8Y+gvVD+JimgIa6jQwNG7/iBUUwO4tHRnMKMPyMc=;
  b=Jhd5e1JcNbWW1qg7u1ferxcK/hQjVpc9I24ckVGnbldcDCg10H/Xcsst
   HF+qVbGZ1I+GPthpid3HsKDhj/SQYo4HbbRgiUsnU8haB8A+eOKgpv1+e
   UIehahSbpyGOi+5hCOxtLvQbqV7YWIMgTbGsYATHtsOocaFEgLGEpQZQQ
   sv5f9Z7Sd5p8ES80hH16rOubClpAas23G9l+OZRyKXMqslX8UTGsUvy/R
   12KIDuQATAYUwwhytlMmBU5/N5LPctiL8eMiJyKDfV4a4KwgTJ+YNHmTk
   ANNP61nihFKtSZr9xGmbEM4yHa837ZmlTsVVDT1Sh3EBfO0p0JQzT2xko
   Q==;
X-CSE-ConnectionGUID: GHUQTP9WQ82ozF5ZViaRXg==
X-CSE-MsgGUID: tNPMUQwBRwiQwEQc/sLrGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="463241"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="463241"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:17:37 -0800
X-CSE-ConnectionGUID: lGKCfHvyQLqObTZe59/HeQ==
X-CSE-MsgGUID: 6Jiw+WstRkG//FJ4/NNNCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7491761"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:17:37 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:17:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:17:36 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.16) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:17:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Td/Bmn8pTxsihmFSTU+ZGJDPdDJ/UlfF4EPJYKjg9UohNZCpcd+nI1ONy4eViTUdLO01n/fF72JfK2yUcHoWhtYfoIJXJceo3QgaTElFWUye8jlSySE8Ryw+1sNgMPgvcxeRdYoiKZJF24KHTEpMrng8hGQNvT4IB8leg/74+kOBsvAHZfIq2gcJRwhnMTjCRLyjV2zLUS7idqVaAELDzmRc++PzIIfs30s0xHNl6g7v3FSmtNLV8nSaiHWSzSypzPjWkziFcLejYYCypXCPLb3NrU1bngmnceJRs4DN+2J0DZbf82/0eNL0M7T//HiHjXo2jC8LLfV/B6NKwejvKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QBCG9dUJnqfPMcec1/z8vlnAxGsuiGo5jg6usOy7EgU=;
 b=dZy52NBg0MzM46sBYwzUXSroVCsQapde4lt02hmYpDilVima5yBnx0hG4uQQeZMBisMPG6o9BXPREzYUB+f71endjRqA2oOqRPIAG3t15t/88gcNktY172k1pBTXl4TobgBCuk44W49nqcgbXkw8ommrkjstNeMYkft4FqPfMsam2H99M5ULFygyPQ8KMp9jeIHW7OUuV6OAQraXeWtIqwkSpkadAd2IZlJ4HmHXk7udhfAvfwn1Tdpw8vawca+l4H0D4OSj0j38yiqGk9krZDsRxH7bzDtRcPy97LokfMecA8S0608qF0eHLr8UG1IcCntfvz+Yur0jEKFq9+qUzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by DM6PR11MB4708.namprd11.prod.outlook.com (2603:10b6:5:28f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:17:23 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 22:17:23 +0000
Message-ID: <1c82cbf9-19fe-453b-b86c-41804408fcdb@intel.com>
Date: Fri, 11 Dec 2026 14:17:22 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: ravb: request the IRQ after driver state is
 ready
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, =?UTF-8?Q?Niklas_S=C3=B6derlund?=
	<niklas.soderlund@ragnatech.se>, <netdev@vger.kernel.org>,
	<linux-renesas-soc@vger.kernel.org>
CC: Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Claudiu
 Beznea" <claudiu.beznea.uj@bp.renesas.com>, Sergey Shtylyov
	<s.shtylyov@omp.ru>, <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0047.namprd03.prod.outlook.com
 (2603:10b6:303:8e::22) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|DM6PR11MB4708:EE_
X-MS-Office365-Filtering-Correlation-Id: d17301c8-b56c-49c2-7982-08df57d487db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ej9nz7D/G/Cf+F/xyT23L7ZCB+8ocvXbaW9ww1QdKETN9795MIf1daoiIU/aIHy6UdxHNxENL55a4t8yEU+86vcV8c0cRbEBWMGMkK+QgDKEldYGJkQDgQNwPc/nKUzAGhhlI60o88BFHEvW/OPbDRkxgleF12c7HqsJQW7d7xWxWb2OqEbAXn/X/T3ZOhY/J0rvVOgF8E6pNTxPXfi+BRfrYdv9wu0vu0Zq0pEPJzWU1bGnfC96ljPP8beNdiqUIklpHSolQvcmEmpFRP+FlbByDNqZfXq+bnlPH2bdcqAP6K+UbgdeVcLCGdzHp0U0ivnD+IIGJOqw8p0/6p5LDVQ9RErt/BHMzTzug79ysUDmWlqnmDX1t3iRxDTdBOI1Yzt+s2+zfOrGKc33hAovvP38VgaZXOjsHCvg+lQ9K9hw69njtI80XcKRh1NFsgnoTG/+NNxtzF5sC801oW8LtQbqO5rOaxMY2PfDeOJrgSbOPhzmfNKep8QUwp2NDHZqRonOsjXtmQMjZ9yrlWKh3vrkZtMLKOOHiUUsIVsi7OZF0bTd4gNbXgYBjridybOpU9cpLB7ZqUcQzzlalIwmWGp0C7Gb6V5vOcD9kHZxS5JRkbObucBpNJ4PNjj72spBcHD7gXth7mMRgEMIaTc5YDkytbyy1J0RfPwFnUEGpe0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MllDb0tCT1N5aUdVeEt6TEFoYXFVbmpMN29aNkw2d3RzZ1dMS1JDeUk2ckRt?=
 =?utf-8?B?YmtOR1Q1NGNMSnN4U1ZmUWdocVlWYjlxMitrSU5Bd29HbEVTWDB1a094THRK?=
 =?utf-8?B?a00zRHZoSllpZnRxUTBvRDg5OGFYbjFzZkZoN3AzaTdlK2N5U3JtQk1tY0Mv?=
 =?utf-8?B?dCtGNjhqRmFVVDc3R0tlSzFzM1VOR0V3MGhtM3dHYVpXMXlZaVMxSzE5cFhn?=
 =?utf-8?B?SDRoNlE0aWhOSnFIS3g5bWloRmpUQ1Y2QkM1a3dvc3RTTHhhM2NpbWk0T3BJ?=
 =?utf-8?B?blB3dldTZWhPQmdhQjRIQml0aXloVVozRFFoVytOM2ZoMkdBM01FMll2RTRk?=
 =?utf-8?B?ZmRaVWoybFNIVDZpVGhVTG1EKzF0QkVQbGlDT1dVaVBKN296NEw0UCtvbGxj?=
 =?utf-8?B?ekFOekR5cjdEK0R5TDlkdVVvOE1SSHo4TDhuNTZGSHpLc3VZQldheksvYXpQ?=
 =?utf-8?B?RHU5eEljU1c3MVd3cFc1a0hEeEJhN3A3YU9FV3ZzRml1VXhSbmU2MFJtQ0NB?=
 =?utf-8?B?OXBPb09sVzFGYm5hMTN3WkYwYVJuOFhwakxSOGVRQUI1YW14YTZ1TFRnSnE2?=
 =?utf-8?B?clZLRExkV3ZuWWlBTFZCYlRVa2I1T2JNbWxLZFdXZE1lcEhKR2VPemNmaStz?=
 =?utf-8?B?TmVwMDY3NG14elNzYXlnZFhjY1ozQTI3cW9jYkNRZ29UcFVRaXJsUDYwS2Vp?=
 =?utf-8?B?azRQVHFSUzcxVnFueDhWM053L0Fpbktxc0duMW9DTWdCWmUzUEJsL0F5RUVp?=
 =?utf-8?B?d1kyRWdRNEo1ZUxMRjQyNXBCYi95eDM3ODdEdjRWNXN5OGtHbjNnUFZ6eXN1?=
 =?utf-8?B?VzhtaEdPNTdXU2twbzN1VlFFY2JoTDRhOGtxR3Z6MDhTMFRKT3ZyTmF5RXVh?=
 =?utf-8?B?SlNwNmZMNjdaN01EQnBiSUlXYTJZdkxTYk1hM0llS1BKMWxVU3lsYWJGclZs?=
 =?utf-8?B?RE83V0tKMDBYMjdpN1ZUWXUvM3hqZ3hzRzc0WlpjVmx1aUM2UVhSVnJobDM5?=
 =?utf-8?B?ampzRGlUeDRCWEtYbWc2dFYzdGRNTXp0dEpsOTh2SnBIQXV0MmJpR2tTdWJK?=
 =?utf-8?B?endQZjkyeUN0OWQ4a1g0WktRYWNkZytkK0E3eURvY3ZUZlF1K25GdUJlUnhK?=
 =?utf-8?B?aVR1MGQ1cnJwSkNJTEpySXdMTTdWeE92QlZ1bUpTL0dybVZzdGtOQUJIdnVJ?=
 =?utf-8?B?WG8wekxBamZGeGtrY1Z1L0RYbHh3azZRSWZ6ZFR0WmJ1RmlDem5ycDZSSHB5?=
 =?utf-8?B?czhHaFc2M1pYUGhsNVM5cW9MZ09QTGNtamovNEtPY2F4b1V2OGVCSmZFbnVv?=
 =?utf-8?B?ZXl1QnVGaU1wZElKMHdHSmQ5b21hK0xxeXVVUU5uSGduZ2RTSENrNEN4K0s1?=
 =?utf-8?B?UXc2cUk2YlhWZGJQVENQZjFmaWRXb0xEc3RCU0wzZHlzVnRpQ3JSVGR3cmF6?=
 =?utf-8?B?SXB6dWZlUUJSTGpYcndwMUtOL3lCUktSRzQ4U3RDSzBXcHQvT25vd0N4VTEz?=
 =?utf-8?B?TmVRL210QWE0Y3NtNUloY3d1ZHd6SktsYkx1Zmx0cDY3UEpNbzhtVklCS0J6?=
 =?utf-8?B?YVlaMTVISXNpamcrMXNTK3U0Q3duQ0JEeHZmNzVnWmZMS2xYbXVRRTdQdXlH?=
 =?utf-8?B?U0Y3dE9mRENYdEx4QXJ4ZUc5UkxBdWJ3b0lTWVM0K2Z4eFlvSFdWQnhaVmh5?=
 =?utf-8?B?RGdLRVFXUS9hamVJTnRkL0tadkZheEdKOVpGZlBHZURIa2JPQ2N6S1NmZHVP?=
 =?utf-8?B?TGFZeVVtQXBpN3JoQ2lMUjRjYVFjZDhxY1pNTzl5Ryt2NlFMOCtTUlVHREpR?=
 =?utf-8?B?TlhxWHBFRDFIeDR2WmtUSlhFaXV2OVV4dnV4VGlWcE4zU21BSDlQWlZVQXlk?=
 =?utf-8?B?b2ZOMEZTNGhLbU1TUkpzckM1MEZxZlhaOU5JQStwQ3lGSVUvUS9EbzZHZkhK?=
 =?utf-8?B?bHdzbXJYSWl6TkhBN0J3V2l4a25lMjlSOE9pdnNSVVU0cW81aDcxOXlQMTJr?=
 =?utf-8?B?RTNyUzBXSnFBQ2dCaU96Umo3STZCdUY1dUIvU0hnelRlOVc4OUNweUlIQTU1?=
 =?utf-8?B?Z2FxZnpHWnJidGhhL3hFZGs4NHVONjFkVVdERHVHbll3dXQ4YkJ1SEUrK1Zn?=
 =?utf-8?B?K3JTNVhkejVWbEdXMGhMSFpqeTNBejNBbklLa0orTUFwKzh4Snk5Y1dKU2tx?=
 =?utf-8?B?Zm5sbzcyb212eGlHRXl2dHBOb3FnUmYra0JJTEFBbzNkOXRhSnRUbzZvSGMz?=
 =?utf-8?B?VnBXaTE1c2F1aENPQ2FPMHpKdWZhTWFwYnV6alVDVUlSV05ucGFDSWRBczhP?=
 =?utf-8?B?K2c4L0JQVEF1ZGJlaU1ac1NETi9RQXc2NGg5dVQ4cFY5dVpTL2x4QT09?=
X-Exchange-RoutingPolicyChecked: eY/UwM3dsr1NmpNlMLXzGb0STyzGVK/mrQg563oCktQXrZD9eGHWDFcKJ44ByXcksAlsgllPR89VThg+FYRThQ3S1qn6O443n35E75uC7dtQBfXtIVfewdZik4XH8S2E/iD5kY9Hd7qMAwAP5AD9msQ5rJ747FTVWydFuLkpNlekx5t01CmpZqxWWj0ITtGTQdU6CVkihZB10Ll8p3nL4a5Wj1N3etH056bY4VmpHYTB1rbtlBfuGyRypVXvdZStIfjFHC+tbZOqdt2kjkmWIgs/9z4hOyYJJOV6felDmMFaaT8nHXCs9kR3KHLEZiVJ2UBe4U+1yXllm3flrdOd5Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: d17301c8-b56c-49c2-7982-08df57d487db
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:17:23.5095
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lUb/StNqwdXm//17I7VAMksPGu4E9lZrrnqksiPLsY9/J9kZqg8jKY7k5BDOO4wAAxEuz/7/KXl9MN3VvPh3G3IgxhlZWhhjYpCekBrDPKI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4708
X-OriginatorOrg: intel.com

On 12/11/2026 11:20 AM, Yuanfu Xie wrote:
> ravb_probe() calls ravb_setup_irqs() at
> drivers/net/ethernet/renesas/ravb_main.c:3060.  That registers
> ravb_interrupt() with IRQF_SHARED (:2940, :2948).  priv->addr is
> assigned at :3091, priv->lock is initialized at :3100 and
> priv->ts_skb_list at :3143, so an interrupt on the shared line can run
> the handler before any of them is ready.  The natural window is only
> the short interval between the IRQ request and those initializations;
> the test widened that interval deliberately to make it deterministic.
> 
> The handler's early-out is !pm_runtime_active() (:1270).  A device
> starts with disable_depth == 1 (drivers/base/power/runtime.c:1864) and
> pm_runtime_active() is true while disable_depth is non-zero
> (include/linux/pm_runtime.h:170-171), so the guard lets the handler
> through.  The handler then takes the zeroed priv->lock (:1273) and reads
> ISS through ravb_read() -> ioread32(priv->addr + ISS) with priv->addr
> still NULL (ravb.h:1175).  In the test kernel below, which uses the
> generic iomap path, that read warns and returns 0xffffffff; the
> all-ones status then reaches ravb_timestamp_interrupt() (:1247) and
> ravb_get_tx_tstamp() (:721), which walks the never initialized
> priv->ts_skb_list (:741) and dereferences NULL:
> 
>   BUG: KASAN: null-ptr-deref in ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>   Read of size 8 at addr 0000000000000000 by task repro/82
>   Call Trace:
>    <IRQ>
>    ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>    ravb_interrupt+0x13b/0x1e0 [ravb]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    </IRQ>
>   BUG: kernel NULL pointer dereference, address: 0000000000000000
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>   CR2: 0000000000000000
> 
> On R-Car hardware ioread32() is a direct read of priv->addr + ISS, so
> the same path faults at that read.
> 
> Found by a static analysis of probe() ordering in this driver.  The
> test used loadable modules and did not modify the driver or the rest of
> the kernel.
> 
> Move ravb_setup_irqs() after netif_napi_add() and before
> register_netdev(), so priv->addr, priv->lock, priv->ts_skb_list and both
> NAPI instances are ready before the handler can run.  A failure now
> goes to out_napi_del, which undoes the NAPI registrations, the MDIO bus
> and the coherent descriptor memory exactly like the existing
> register_netdev() failure path.  INIT_LIST_HEAD(&priv->ts_skb_list)
> moves next to spin_lock_init() so the list is initialized with the
> lock.
> 
> Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>
