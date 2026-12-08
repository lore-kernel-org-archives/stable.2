Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751035;
	b=f7scnI2QRhX1YxpiqLA7V9shsjX/68Sb/LM1DttTWvWZoiAPar9LqI1bWYuhWS1i2rnk
	 qIqE6zV/lDF21MICsc4Gu41Ot6GURpF+xsTNPkrrUqXjukoCQWQUI39OSMYCrx113Ln6w
	 VdxNfoQDSHpc/Jj1ACe1yhg8M772H7CsAYvseMEByhZ7dlBu9NMVg8nY94mHJOdjEQQah
	 rdGtuLfXTziNnVLFtEekEqP0TeEc1tlcuCq+qM37kZ3gv9BrZmB6yBFIO1D/5aGWAMM1i
	 GJjGIjlCDMKczG1Zv74eQK8vqBNJ3DYv2WuSqD/538ND5fch0u0djHPsuJm9UA96FCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751035;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=xff2cvt049Xyyo4vc/IeAzbAOGHyzYXb1eqJXriHtnE=;
	b=grYzcNzdfN9hVYvwdhrAGdGMZ/5ckLd5WDHlqrdNdWo2HP83o77R0OSn2agJnzFFCHR7
	 pJY0uhpSBmq2Vi2gINNYJWpW4Mq5gvngASZoMiVkY0+Jgb4cJ/c9SHPcnRn2agIorWLeJ
	 ZDsbH3QE/qKZmNxXuiwW+O5olR32d4w+134ZpItjnTwxD8fDPdKImA5Tv39y7EIzI9qey
	 ir6pjImCBe+HpNfNcS30im3MBV0m5jPqu80m+7bsqbCNrUPwfFPbI3kRHndKxgfCEeAoQ
	 6Wu+fgP1zt60tMHq/ADYkCUA5wWxpAalFdcoCYHJ9XreSl3/XRF1tIKe4plx7GqpkfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mGXZeVcM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F63A606A32F;
	Tue,  8 Dec 2026 17:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F63A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mGXZeVcM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796751035; x=1828287035;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=xff2cvt049Xyyo4vc/IeAzbAOGHyzYXb1eqJXriHtnE=;
  b=mGXZeVcMgm47mWCZSOCNSHIw1PFFAJNHCkKhK2WeW9VraXXt7nRj230h
   OKF8P12GS2N5vqSc42h8SlAkRYwyh00Z4bG2q1iUC74/oG6ZwR9qJjh+P
   5CVEsRepNOEJSdxaHtYwP6zRNnekU8f0nf7QhrjCwGGtXENQEt8bEuWWK
   bgkyimN+3I7KpVUrHedkMZ1gioDL9MQDlOvkRBGEzfvD0NncLqvoSiGtj
   jOyrXhAt4nUMjth7sz45lk3r3xuDAFArjhPKVyzLIpkfOO7l0HgTYkMWS
   qmD+vVQtJRSYNOITctsWPCGG+0ginTj4NgSMSlGasoBMx5H0/oku41cp+
   w==;
X-CSE-ConnectionGUID: kYC4vFKkQsiRhdUS6wDwMw==
X-CSE-MsgGUID: cFg64oSbSUWK7k+BMt0vmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5643356"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5643356"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:30:35 -0800
X-CSE-ConnectionGUID: 1Z7f6DouQCqk5jWCAblbRA==
X-CSE-MsgGUID: IwOZO5HVT524e9MvAcD4DA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17011874"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:30:35 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:30:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 09:30:34 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:30:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GziedB6kRt1wIovUD/4J003dH/tnScp+rQ2o6GyLzKQl9L+pVwx3uIs5Nqg4p3676K9UtJCuf2a7vF01rpL8GeBwUimIsXJohwO4eqp832iuOcoysVX2RFagzUUZneebKIBndEw9LFzCLlxa0aMHRI+P9qHPdl2S+E93vNwmixXBFQIIHXnlFXnPNQjcxsqwX9Txo1cKmFzeUSydwVkhQRFECiWMgv7lF2ulYK/kdpHoTj6B8DMzRFJduLQj6yzuhePCT6cUJeFashKpmXk5ZOJ4wqE+DDWRgrf8/kK5uAx9fqQ4oyXQ1eB2S9kXM0j3yTCZ+YjdO6mvlKZBVk/2+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xff2cvt049Xyyo4vc/IeAzbAOGHyzYXb1eqJXriHtnE=;
 b=NWLKCg042MBnOVofrZDWfXtHMcCA7k/a6sIJq9IFwhQVLxzxtAHRlnyIF6i2Idz6odsLf4dfYDwbjR01Hu0Md5Rv30nxh0OlLiy6sEZD/GCF66FxtRftaLDikl7+BqcfXSWGPbgUZrTRmpDjYlNKgboI14IGNSc1kZFeekce0KOR/m1TaMCnw8OwFbAGwSHZ6K7VvvCA63sxdQWmuUBd2UNseHH9DEefufyYekptOIFO+7JWdQblbDpjumb7dnKqYsrM0pmHpjXkelJLuLjye7jjPOP65JqV7yTmfJ8veHKkEuWJ5TSoT+bbNCbS2dACjJAKo9L0k001ErLxPfLw8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by SA3PR11MB347531.namprd11.prod.outlook.com
 (2603:10b6:806:52d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:30:29 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 17:30:29 +0000
Date: Tue, 8 Dec 2026 09:30:27 -0800
From: "Luck, Tony" <tony.luck@intel.com>
To: Lee Jones <lee@kernel.org>
CC: Borislav Petkov <bp@alien8.de>, Qiuxu Zhuo <qiuxu.zhuo@intel.com>,
	<linux-edac@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH 13/14] EDAC/i10nm: Acquire common PCI munits before DDR
 and HBM discovery
Message-ID: <axg-s2mecbHx8Gym@agluck-desk3>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207191843.1919506-14-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207191843.1919506-14-lee@kernel.org>
X-ClientProxiedBy: SJ0PR05CA0087.namprd05.prod.outlook.com
 (2603:10b6:a03:332::32) To CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10)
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
X-MS-TrafficTypeDiagnostic: CH8PR11MB403433:EE_|SA3PR11MB347531:EE_
X-MS-Office365-Filtering-Correlation-Id: 98e8bb4d-3e90-4f9b-f230-08df5550f443
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261102123227099003|261026140227099003|261028144727099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 5AGliejbXuKpUoL6tPAaulIrJ4nHcYBROpmm+VxGjkE+vMuueFNwFrmp+U7IM+0D1QatteG3y/TsObXgq1lGhLGl/MK1ERY051NgsOs3Vp37ujy+4wLpFOHS4M8/jPZZvGZJww4zFDStENQmDAjHIxlezip2Rhx4ElEIZRmvIKEhEcoTU2VPvVJ9nNzIPLrRdb01fA5fCYGlHGynbcJsxnfFHBV4lBWoN4ucJ9ai+xRcRMOXND6AH0rNDOHBiiIYaG+Hj0t1FMxEhKX1s2VDSkKDzjSTTDiE8mfzSlX+47jeuGWbDJKFPkGXak+SWaImfjpV2x95U5koy286riIQOuhYy3yAMUNnHROKAKmFWzya5kVeRCs/bXfhJQj8bcHE0nXmcOlUp/QyBUrnY9Xgdg3Ujykn02LDrhFMv9ylBjobRpRC/QP6qG6FIwF2m5kbpjMgYAUxfBFtGRhXJQ2qIhr0wnw7OvKORr/fcCCC5u3GaFXlWbRRNWw4Qd01OYp33xneJWS+hfBA6PeK9A1G9BMgFYm5eCaFy+vSL0G951jJGp1WNKxq2/cyq/aI4rUmWFvcI2pbrFvIEYN2u7JZcx6fab1QROKLq+hUf+Lkxo4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?m1KF6n7Nb2l8as56U0rdxT0NvFjehHswBaR+O1zrJ2E32K6ziAG8KgtRMWi9?=
 =?us-ascii?Q?g69Szs8ptYPgfbPian55rNw1xDSl14tVttVL/hS6cwr0hFW48Sg981zcXPef?=
 =?us-ascii?Q?xsfz/P3kiHycSNBK2HvGuLhXPXqkDQL9P+WSudTwKd4TbhqHxXg2yzXV9QmE?=
 =?us-ascii?Q?x91lLjrB1keKIHSRYbCvzITOY+R7sSW9J0C/iuBqECguYG0E5RHtWK82ZK0f?=
 =?us-ascii?Q?eq9dki36SJs4ES4xNuHgvw8nwWFJe+WY84SPV3sO01FUKmaz7wg37py1BaTj?=
 =?us-ascii?Q?HgvYC4IHny8AKkB18DSrOMcDbXl9ekBD5/lFrv7j8kHuS12R9UqwJWLFKrU1?=
 =?us-ascii?Q?lz3aysQKerYnujIAbYD7SpbqcbmawWgRR/lY/Qv0Vy/gTWnxXGO1cF3OBNS2?=
 =?us-ascii?Q?TiPmJ7Z4yZyWApJvEMFGZ1B/qo1KV4wOVgrxsKXfbuZAhaFQ5HdKoDcoRFiL?=
 =?us-ascii?Q?gJ3G65f85Hawoe9joa6gYe5/yI1dcw3we5c1D/I2H9FpiPTaujDUls72TzKU?=
 =?us-ascii?Q?lGQc4XWVlQ7iAc0B6+Cfv4oYNkq+ijRSPr+ONiLVNBzuC8ZiAxe8/owmdk2P?=
 =?us-ascii?Q?+Sf558pk+7+fi0mCRSIb3UFV6g+5B6R36MROef5IqZUGCJW10IBYjCiAUgCh?=
 =?us-ascii?Q?t0XYvQQ/xSuHbNvqCTmL26z5J+e1/fF3yPCuTnl2FyJW52rW3FyPFLlC27/F?=
 =?us-ascii?Q?ZFio9No+Quynr162DNfz8ozpSVFg0AdpkKxh/sKMpoDWfUsZgnbSPC14iv/2?=
 =?us-ascii?Q?ak4UEOidD23WFBRD32B/0ytd7GMq04Dcy9XbsoHHjttbO5Z38Udz+NC3ZyL4?=
 =?us-ascii?Q?iLpuu3py9iZoZDjopE09nEvNkLWRuC/kdRSB/RtCHfM2qVXAtj1Q/POBb8ap?=
 =?us-ascii?Q?IPMXJ4/bcFKk1UpJLubxNsCLlMtsab1ACofiC1YpQ+NxDA9ohHpPa2bhd8Wo?=
 =?us-ascii?Q?ecQKKblU4rV6ZGLxwGU5zEhCIwS15TgtxVstaKVk8zIK8dNmXHyWc7R1vYHg?=
 =?us-ascii?Q?9vTWwDHfx4nh7hY3vzeOeKL1Cxfr5HIv9Z/CAf013DOGBAkcY+UasdXDNqPg?=
 =?us-ascii?Q?N2W6ZX3Ruf7VRw1PFx+lO/kyzGt1IUTnAls94JgLZg5X+YJBG94VojIZ8Ahj?=
 =?us-ascii?Q?is9utTXdClKXJ+1cpMO6LEDCJSo1NUYeswliX66Q+hDqea0eZf7GU12dzhTM?=
 =?us-ascii?Q?W5V4THUS1Gb2D6QtOy+/tgRICXP0zf3ud6967LFejYpgvcDAeP4/HWexj+kO?=
 =?us-ascii?Q?lllJane1A60OpYOI3eHbQFBbRovQO2OX+E+NCvwO52ScK2TJMc6VKAQOo+L/?=
 =?us-ascii?Q?WQBBvmKDf15UzzvMcjbDHhLNt1dULSmaznnFiLsPP7BbZxo4BSkRP0h/88DG?=
 =?us-ascii?Q?sSLZ7Q1UNU6uYGOiBvAvVQcPgDB+C4Si/P0gVKl/sfjbDPRfLbPrijGzwFGu?=
 =?us-ascii?Q?wJqp83dtXhw1orKXwtmb8p0guIrY2FIhkHqleBi5kxLwfe4whAYn9tma/YVd?=
 =?us-ascii?Q?xnUBPlUnBuIr3+l1RWvPXcw8N/Bx2Q0fgM8er6NSzYgps+7fYpOuuSYRgu/o?=
 =?us-ascii?Q?R6OItq42mlVb4HttozKXCETm+x6aThEYocWEEQD/wEYPmwqoyRT+0wtiyGb9?=
 =?us-ascii?Q?y4nwHp+mPbgxHIp1eQEiSrz/lR0mntbXKA5kxJCsZ1mokSTO7OeUBfBsJC4W?=
 =?us-ascii?Q?yLGP+cuCQCpFNZLgH0XZE1TZ07/xfbwLpa3Yjy44bRvm1qVYgLvowXibTY1j?=
 =?us-ascii?Q?soJ6+G7GSQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: Cubmi80lieth6/YbkcnuSbgVt9Ke6dtkTKhE79OOQz496Qp+Z8QXqWlU+8fj+J71OuZL6Bif6AVcyHyYDzyKLgUD7LKqgHhYYeiS25E3aMOS1R3eFrE7esnFFmnvoaPxjvcaqvSrakfji5QRm0g4WVJVuNuBgoabmE7yqBCg/8npW++FNQxStUYZI5Fh84NmlX66Dw5P8rw/6GFdaiA7mLchtT7GkjuA7HUZ2n62Bx+28NsDbFBmZcQI8cqveLdBtZUm/YW+NACz9R50ATPJaSfPnNeFgJ/M6UxPYKKKlwimiVzzmucN7qiyK4uz+2Zpn6RU/LUztEDU0/HUph+klQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 98e8bb4d-3e90-4f9b-f230-08df5550f443
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:30:29.5419
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dNTDUM4tzIrX/P9gzhcPw2cXFmqnJ1wfjChFS4PUgdDA5X/r+tADvGFgf4K462N9pA7iv4lP/wcX2fBOEGv8/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB347531
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 07:17:25PM +0000, Lee Jones wrote:
> i10nm_get_ddr_munits() acquires d->util_all and d->uracu inside the
> per-socket DDR discovery loop.  On multi-socket HBM-only systems where
> no DDR IMC is found on socket 0, i10nm_get_ddr_munits() returns early
> before populating d->util_all and d->uracu for remaining sockets,
> causing a NULL pointer dereference in i10nm_get_hbm_munits().
> 
> Extract d->util_all and d->uracu acquisition into
> i10nm_get_common_munits() and run it for all sockets before DDR and HBM
> discovery.
> 
> Fixes: c945088384d0 ("EDAC/i10nm: Add support for high bandwidth memory")
> Closes: https://sashiko.dev/#/bug/linux-533d6f06-1399-4901-929a-fecdd282b253
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied (just this one out of the series).

Thanks

-Tony
