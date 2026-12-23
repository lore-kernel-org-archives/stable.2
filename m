Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798031733;
	b=HG1PlP7qG3z6bNK5NMqmb5LsNx9YDH3rGdg0eDWm+R0gP4/KRRynaFtVLNUeYv1Q5C50
	 wYs52lzbnm4pv4Up7AEMeOULmOmGg3uOtQa+LUgdDiPbegjsWMa928hp07wOuEn5U+1sj
	 HRbdyyGdPXMrvR9fO7isnPqux3kIpZMURCpznW80tDzaZP32xJubK7mc4eEx/uP7+mP1r
	 5XMkeiRx8dtRxbxHkfCnwrC7gaIq4Gdh2FDpaEbn2R4LnFvSLjD0u5D0/8BlFzuEc/q/q
	 TYuZcNnc/Pxwab8Kl1LR9R4yYm2F1hs9CVrINgfHtJ5a+3gTcc/AYMNImTcsdOYd6OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031733;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Date:Message-ID:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=QIcdamC53r2YHIO0ntlQ1z1Lcawz3BDQRxT7i3KA0BI=;
	b=492qLdGr4RWNSty+pzp21oitalgMlxBKThJiZTuFodilqxTVuUOdJ2oInIuh9brGxmm8
	 7dMJuK2K52bxJSTd+5MjD+DQPegg8gKzENfjShVzRZHkECXHaia4+ojZufz0ucMts57Fv
	 WjO4Z4+i+dRf2WWSh/S0LhXvL1HEFuZH/kX912RZbEDW9YNokAQGcS2i0DLExIPlHujAi
	 tMY/ITt5D+YKEKPbR9S4Fy/+/Uib8ru/9R72kEOmJJaKmjTp/FnVFib1nGc9FneZnOJbo
	 DX+pIpMCj67lCnrbdieasKKB596OPNOOtNZlGF60+MUukgcO502iysHsMbivAk+MOoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VCr4DAxc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA446606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 13:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA446606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VCr4DAxc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798031733; x=1829567733;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=QIcdamC53r2YHIO0ntlQ1z1Lcawz3BDQRxT7i3KA0BI=;
  b=VCr4DAxcIBtdTp5pPgA3iwjTfC7ctrrmww2Fzf/T2QmaqUPUhDpwY9S4
   W5o7+8JEo7L1yME+evgZLcRKgzDbRksqxgqVCKhCBoTa/DaV+kkYBivk2
   j1yIa7SqpwXFQ1ALMKyW4GNn+rJE8igvsp1lsn/XC7oB7RRxOQSVeKlW8
   dV7pq3H0d1t2KG4FOEDYSORCyO8xLJjXnTRZ859nhxZXrvcJFNfZxG7GY
   1qKW7XCdALpHksBGmnh4wQ8vmA8b3bZM6q6TVRcWb2zVhMZbSXyOIodLZ
   kOtCnUF7JRXYiEHfmqflz8XS1BEVTGWQzlis7DzweIwtSCDmyGlj491pB
   A==;
X-CSE-ConnectionGUID: f0UNYzI3TFu9dOZhjcGPJA==
X-CSE-MsgGUID: 2uhcSIaeRXy2u+dULHQ1gg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7186387"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7186387"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:15:32 -0800
X-CSE-ConnectionGUID: tMZ/eIoJSSetp4C7L/Hd1w==
X-CSE-MsgGUID: /f22iqvJQu62T4URJuw6+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19845794"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:15:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 05:15:31 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 05:15:31 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 05:15:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PIOsT7jdrVt0p3IAfvV0fJFoE0iCfuvtS/WCEPhXesM1yT9L5HPhJd7A2tPwDWZYBU1ZuzYa74mU5mGbRKLCPeUFtoqcvo2QfHopRol/ZCql1zyHPj5BTQtqnjKbS/fSvb5F6xgXpbwmSEvBtsH7q3CHxtkn0E6QuiYISZoJd1QLNFGOHv6iCNYIJyQ1TH7aVGOM9IMveW1PEbKplp2VsiXLY7opocEreJqW7iStzEezXWkCNYiMkwStYGfPCZqtJ5zkwDhZh0J/QJc0NE31X6bGg5FOGO/vy3CGKkUbeXxq8pU3ACSEcGaPy71yoZP0A8k2heFhPV2bQ3LA0P6RoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QIcdamC53r2YHIO0ntlQ1z1Lcawz3BDQRxT7i3KA0BI=;
 b=gqYSNRvn/q3MiJx4NHYpeGWtOfT62zPCTb6B+a+5gsMRGmex4kSiIafv8V76QdYpLIWEXwvb/tykMexjtubd41Gp0DsAJoWQt0FA8ymJieYYMrF2kFZx+K/M2K5svtBhN6csa6fXOL6yelIw/ESwRWGm4MwdpUhfrCKI70Ff4mhW8w7mxVMwpELFXZFKKEQhCk03kcOufwqWeiA6HMc/R9c0zsNGdXpEJQSuwwqMlWo+p6EAn6J/9A9q+knsoe5B2GALRzQnW9gz9GXwVov9BMFQEY3re5J5epgT/oTiRMIoevIU6iyksU/an3qYTk18KAoeGZamzNmDD1T6E8W7mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB5095.namprd11.prod.outlook.com (2603:10b6:510:3b::14)
 by PH9PR11MB106777.namprd11.prod.outlook.com (2603:10b6:510:415::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 13:15:29 +0000
Received: from PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded]) by PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 13:15:29 +0000
From: Gustavo Sousa <gustavo.sousa@intel.com>
To: Arun R Murthy <arun.r.murthy@intel.com>,
	<intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <jani.nikula@intel.com>, Arun R Murthy <arun.r.murthy@intel.com>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] drm/i915/display: Use crtc->pipe for pmdemand port
 clock readout
In-Reply-To: <20261223030124.3789228-1-arun.r.murthy@intel.com>
References: <20261223030124.3789228-1-arun.r.murthy@intel.com>
Date: Wed, 23 Dec 2026 10:15:25 -0300
Message-ID: <87pkusp28i.fsf@intel.com>
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0023.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::11) To PH0PR11MB5095.namprd11.prod.outlook.com
 (2603:10b6:510:3b::14)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB5095:EE_|PH9PR11MB106777:EE_
X-MS-Office365-Filtering-Correlation-Id: 78b6367f-fca0-4309-d1c2-08df60f6d0d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|18002099003|22082099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: dOf8JX06g2IcBE2dXp691gedSbQnPsuq29YUnKF2696zeGDFfMKZ36/7VfzgOUOL2skq/xTOA3oprCqPBpqoG0R/1CmDaptdv8gVB/Onpeo9Clc4ypXpYOz5u7d9jZnitAnXuLcDsUZe3ixBcnPJHa96QWUlA0nqlPYXj3jW96VFy5Ys2cc2DUsOLBYEXq+5pWnwlgA3eEMqG7BeFXG/UGtfSUJexw92io2bU4ZsNUyuEEcmmeMMIYFk8Zvy6W4knwRCZ4fL402a+oMUQhrajw0qXFF8VCVx6ai+1F11bMJ/qBEcbhMl6ijwThg+HM2evhs+XlETJbM45kn8YHCgQbQ1G9WYVUMi7Zm3Q/Lo4hCGd3VoEmGHhAUfmOXpndoSuhyY9Ddk6K4cmN+4wnaUue9SU5UQmAWf5FDEEG8y1FOQthaaw3pe1Ed9Fu59I03xvEFPkhM2UQOQNN1/V11ZUYNeIJXPyRo3Eni+XYPCgLLhkfZTRvk3iJXu5GnchK5moc5D7/pUTGRi5ogM+3wP8etym3hL8M4xhKNfto6hO3Z5MgAGx6/fREiKOzZJTeyqW6aorMfotKoT/76tak4taTerOrgVdR8vG8IdmJsz2AUj5b6Rcb3XGdDayME9eQJdPDAlDeqQmAkp+kmk5QOpg4ylD2x6SrNMJI/gpU5xIIo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5095.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?L3YC1x9HzsbuB4DzZ3WJt3tI5wkocOXgrWX6pd5RMQ441Y+GP2FCJCDPDOHL?=
 =?us-ascii?Q?1eCk95MnYd0lvjMDvML7TcWMoTvI4iDhHWeGuh6u2isVGBisgQBSWksPzXgm?=
 =?us-ascii?Q?888BeO3cwc4J9Jt9oWpvHIuyL7zGw97HDUQrDfspIRKHANd1+zAC7ROeBVuL?=
 =?us-ascii?Q?FWDyKHkw76gM4pzulnCXPe7t0Wr9sJ5kFrWXmYzNBHAW/rsDcEzPGbw5mmka?=
 =?us-ascii?Q?u8v2S3aw/XfMqBoWcNnh1fi5YTCvQP8kachlI2MFuUK0qBIzaAFQJbaT+3DY?=
 =?us-ascii?Q?KRJeiAdLRpNakfyJ3F2eQUe7yaWoVmYq/yMNj2Blc+AE0taPuXXERQiPig62?=
 =?us-ascii?Q?Ql4y9g2m3Krbk2EV6DAp1inWpviJQ/FiCLpzBrZXoHb30rF2PLMjcI0i0T9u?=
 =?us-ascii?Q?BGjVa+zCARtv6+w9ooCK2hVqJ8rPHcgfdMufC+mLdjQMthIfoC0rGD0kxZZT?=
 =?us-ascii?Q?HzVmknL0x79S+i7XvIxNWpG7iKXgUvvGRrX5ZvTz4j+FHZsAQhsGfRsfrmTf?=
 =?us-ascii?Q?O5mi3Ov0fh3s5iv2QOMp1+w6IcC1d/fxGIolG2qTzauPJGK84/aNxt8RobpC?=
 =?us-ascii?Q?liPS16mPLNXRl0PsnX9g73BOk1Fdv9rZBmIb7DyeN3Fwd38gijkh7rpLFAru?=
 =?us-ascii?Q?zQetkge5ryfnGaj31lt5xAH6eIPTQhxzmr+IeCWHGGZe0xzOIYaYEjWfaSyh?=
 =?us-ascii?Q?Owl0/l7j/xwXOuCFHzN1ETPSspWBwwuifToOk1PobaBnjakRL7MGEUz/T9tj?=
 =?us-ascii?Q?iV+NUsEFVgLRgJsCFs8cK1J4he4MY+VADdm1XDpuH6THsghMGm5kX5Kfutrn?=
 =?us-ascii?Q?DZ3cj7EXPxo7+mf5D41jErWR8LLcb3D+m4nyuQT8mQMAYTFHPXa2/np9b1FO?=
 =?us-ascii?Q?G9vk7xKr7d+r66ICxEye7esJNRp1mfIz0v+D+5Nf14OUI3yJf4oaW4mTOZnI?=
 =?us-ascii?Q?Cm6O6J/Ty7hqalNhk2q1rXCs17i4vaxIjF28Omy7SlRc83V+RPQOTipIHHgi?=
 =?us-ascii?Q?IW6Zzy5oNkShNF48GuPTR7ungQ/nffmT5DFAGLvWvKK4H55hccq36sjxlHmB?=
 =?us-ascii?Q?zYkHaqgQvYsBEv3e+Wb76oh8rbWRFMMP2kGUoI9Voks91n+xkuGU1TPnTWro?=
 =?us-ascii?Q?j5jWiG1mP3ZYiN6bAox5pBkC4wa2XCLjI/YxsAprmSRDD7qoy35bCKPsnqqi?=
 =?us-ascii?Q?yc81DsELWExuXaZVc7DTFFyBsjbsaIzS5WJ/jKtXAqiqzxhkkmRmr2Mb0s9W?=
 =?us-ascii?Q?Jmtap7ZyfBuZFeU8Rb+otzjeoDX8YT6Pvup0EEt73pnrr/CSKBh0g9bdoeyr?=
 =?us-ascii?Q?QCkVC/tzF42NebovzO2gpOr5eOTwv8o1Nqp7P+aEypLst53bbaYRAcRUfo0c?=
 =?us-ascii?Q?9vRhLM5ksHQvSuk651NjeWI2O4prv35J/SIS7C7KudUlT4RFTgZWY6VgCw4U?=
 =?us-ascii?Q?VRNJey6po5HwD/2uP+wlB3DegJEg73atXt3QyFdmvb8wmA1jRK0mDjB3ihMd?=
 =?us-ascii?Q?/6edxkQ9otXQozL+xnuUFqIzXzToTclYRs4eX+QLU70mPy3x0eMaBnfcvycZ?=
 =?us-ascii?Q?QA9VNPJw14V1333QRAN9ExqZbW98eyOw156Yk1rrrXhutxU6gAzMeuozGT0d?=
 =?us-ascii?Q?H2aClQdWID15EMubtRbMFM7TYJ4zcwUDv7X2mn6Zpk/cPhu3Ga3SjAc6xXOg?=
 =?us-ascii?Q?2Z2sg1z6H5JepEMQVO/Jx9RFdo3j8GhSwTlwWj6zh0tLP4lRJRt9dwfJcdnc?=
 =?us-ascii?Q?Xfahbf2Dpw=3D=3D?=
X-Exchange-RoutingPolicyChecked: VPZa4o+qXbs6SvJ/zNotVz3GFG1DjCvrIH2JDjpQqhaTMdjMcXS1d9CM9DjZ+V+7C7g2tpU03Y5qZ04TWqr+/5aFdYFqVqMHKKAs3nKecFVXaZM7jjPW2cHW1xXdUQb21YIaicxsiM3CpZcJXI/KsA20e2rcMvW3GjKntuFDnf9bb2PTTynZAvVtVf9Qj4+KLIGUq92QvfWhNAJXQ3ZUQzE+8yC84OFPNMDONsJIfLuEftPkppc7svnPghTcdd31ULBQBELWj1TaIpxGdTrRc8o5/3JeqjcICcs9wp0URTkTDZ2jscDuzyAumocvc5t+C4UzknMOBLUO4YOqc+QRyg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 78b6367f-fca0-4309-d1c2-08df60f6d0d9
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5095.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 13:15:29.4210
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DyZ9HL4n9ugaoZCi14ma2wgBXCUkHM1+AJ7sEIK8mo/wYBxeYe3wTHYpMnyA1zPxJcdOzl93NsAVoLW1DuFWDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB106777
X-OriginatorOrg: intel.com

Arun R Murthy <arun.r.murthy@intel.com> writes:

> In intel_modeset_readout_hw_state(), 'pipe' is only assigned inside the
> encoder loop, but it is also used after the loop, when the per-CRTC port
> clock is stored via intel_pmdemand_update_port_clock().
>
> If no encoders are registered, 'pipe' is never initialized and is used as
> an index into pmdemand_state->ddi_clocks[], giving an out-of-bounds
> write. Otherwise it holds whatever the last encoder reported, so every
> CRTC stores its port clock in the same, wrong, slot.
>
> Use crtc->pipe instead, and make 'pipe' local to the encoder loop so it
> can't be misused outside it again.
>
> Fixes: 4c4cc7ac207f ("drm/i915/mtl: Add support for PM DEMAND")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_modeset_setup.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.c b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
> index 6ef68ac39a89..c3c46cffd0a6 100644
> --- a/drivers/gpu/drm/i915/display/intel_modeset_setup.c
> +++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
> @@ -713,7 +713,6 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
>  {
>  	struct intel_pmdemand_state *pmdemand_state =
>  		to_intel_pmdemand_state(display->pmdemand.obj.state);
> -	enum pipe pipe;
>  	struct intel_crtc *crtc;
>  	struct intel_encoder *encoder;
>  	struct intel_connector *connector;
> @@ -744,8 +743,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
>  
>  	for_each_intel_encoder(display->drm, encoder) {
>  		struct intel_crtc_state *crtc_state = NULL;
> -
> -		pipe = 0;
> +		enum pipe pipe = 0;

We should probably avoid initializing pipe to zero here and rather set
it to INVALID_PIPE in the "else" brace (i.e. when
encoder->get_hw_state(encoder, &pipe)) returns false, otherwise the
drm_dbg_kms() call below would potentially show the wrong pipe name.

Anyways, the suggestion above is not related to this patch and could be
done as a follow-up change. So, this is

Reviewed-by: Gustavo Sousa <gustavo.sousa@intel.com>


>  
>  		if (encoder->get_hw_state(encoder, &pipe)) {
>  			crtc = intel_crtc_for_pipe(display, pipe);
> @@ -887,7 +885,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
>  		drm_dbg_kms(display->drm, "[CRTC:%d:%s] min_cdclk %d kHz\n",
>  			    crtc->base.base.id, crtc->base.name, crtc_state->min_cdclk);
>  
> -		intel_pmdemand_update_port_clock(display, pmdemand_state, pipe,
> +		intel_pmdemand_update_port_clock(display, pmdemand_state, crtc->pipe,
>  						 crtc_state->port_clock);
>  	}
>  
> -- 
> 2.25.1
