Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826371;
	b=BQHbHO2ht1GG9SIomVMEVtPgP9+tNs8lKHVUGLScYhnj38yYcxrfBzxuYjY3dVd86ge3
	 Yhgb8SVW548e9e4F3LzuPc9eI2tBueFlhnUwRWjwvwtYHZBqJBi3I+Li1Vxj4HA5VpgH2
	 BSDXFaO85KU5v+fyZWx5v1ExQ+EXoA1GmeUVtAU0bxM19co388VOcHPvkLFqiKJr7624H
	 E2GrXffVhOPD5szf2cbjfNs9tR+tjkc2g4ROToBu3/Gfj1BIM3cUaMAW/jMlIdHqIFJxP
	 v6l0MPhjo5oXqsLsQteHL7uAK/6JD3lKp/gGnqxQdacyO9QP6IFqJq7qB3EFRcdUoLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826371;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=4te0dOCMcdErN9TXJeJWLeZ0C8fU7/E0zGP6A9QgRZo=;
	b=0bEq1I5KI1l+4hmxgWYUVuh6p+05LFEfLf4sr9jfEG0p8/MkbJFcsmLxB2za6Tr7w11z
	 WpbnNgrhSbd4hI4xBoRQnS4bQ6uJxnsvSNFOh9b+lTa9o9rMmt151/JduCaApeNzsZGKn
	 Mb4fP6j/AdieBpK4KRJ0iXAop/SD/vBO3QG8BYGia1hxu0LVHOshab9L9kyR4WjuHt5tB
	 m2vYayIp/QNewiPMl1Q38DuGwRFQaNBqjN7AAcdQchwz/fanaFNE7gVHdZmpva2CvGYwU
	 RzpoYFJyYRWTIP2MSfHYA8JXMkcQQ32fAtnPrWz7dK/NMTZ4aGZF6X2foe/uSC4Lwig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KyH4RA4f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB89606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KyH4RA4f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796826371; x=1828362371;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=4te0dOCMcdErN9TXJeJWLeZ0C8fU7/E0zGP6A9QgRZo=;
  b=KyH4RA4fFxCW6bbsnH4zVEIrnLrPnLo7AqFYhcQvQAulCjLD9QQRJ/KV
   OxPDqBqGUDkAIhXAEv1lBRTSPeMJ94tdUJ9XqAjcinTNX0+Cmf0th3pIv
   Y1MtPUjhoqwcaKJ5RgbCdbzchtErUgcc3Fjag7SZ3kSJGeWgK7/Kv/6Fw
   u6tblpbY6jL1H02OHUDRIVhmQxxupV70LVdlMUjIZuGwd9aJhX+Lld1NP
   p69xyOjiZai3eWGnXaUGEBYj9vU8DnYRHVuJEPSbgATU2CWUtJNsAmeYy
   3NOFK6z18+Qroe5hyVyQSeWyegMK4Z0xfFzGSBe5NNliqXnSwgnISGLX8
   g==;
X-CSE-ConnectionGUID: omnSbBSCRJiW/JDCFznsWQ==
X-CSE-MsgGUID: 9V6Q0G/fTBiWi4oTUMjbfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5904685"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5904685"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:26:10 -0800
X-CSE-ConnectionGUID: kXIlYQKISu26453HsIOH4Q==
X-CSE-MsgGUID: KhA7uLJCQEOc9b9X+27nww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6774436"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:26:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:26:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 06:26:08 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:26:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RHx55vIQq+aYu+Pi5/gbJThg+3k/2xcUChd8UqH0JN1fNGi4opKC0D+txTOkjx4FhjySTaAhWUzTUoW71ZJhr5ACTlGronntmftJFCKLT3Nu8b44fuShN2gVRZuwCUVK0a3TPCHuQaMj8rr9EIoaoc9e7WsPLKiyK/osZ3SpSqufKVXFEhdX9Lyd6mlK1RPkE+9CPnQrPEdRd0u+NjtvzLNE/MWCLc/Z8cdJCnyfeVduVRWpDdlrR2Yyuc5gvGu/AWE0o9ttf+qFyyZA9pSTjDOtR7K3vpCXECSOu9ljm0gcta91oquABcQpM8YaPWsmMmNYtVGCitHirHrpm06J8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4te0dOCMcdErN9TXJeJWLeZ0C8fU7/E0zGP6A9QgRZo=;
 b=lZZ0AwPAJ1XSeLOAKH6VE1FTADZRtT1nkbr4zH91GiAwjozZJ5Ue/AHItUxYkLc1otfpQNkBOPaGDS5hNg1o8JeRFJYBND6lxK8ESHMRvsu9eKLpVyw8VHfd/gZgy88sh9N/zT6tDsXyKq1clwOo+HNK+MSny1/C67g+NV+YZpmSgtGIaEmpc2QUiGtRMIcUFoCXfSXcxar5HSt0RWC0K0SbsLJxN3JsE+QbdZnJI4OxRPpHNtOryjDpnYrRpHIjU0p9AQ8WC0y/+gw2tnzPTdgwpwjqhePDD0VX/KhLNUGUbSBCAduMyNLoufdTkx4PDZNxxG8voNPY6suBrS68ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by IA6PR11MB469167.namprd11.prod.outlook.com
 (2603:10b6:208:5e8::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:26:06 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:26:06 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Andi Shyti
	<andi.shyti@linux.intel.com>, Janusz Krzysztofik
	<janusz.krzysztofik@linux.intel.com>, Sebastian Brzezinka
	<sebastian.brzezinka@intel.com>, Krzysztof Niemiec
	<krzysztof.niemiec@intel.com>, Krzysztof Karas <krzysztof.karas@intel.com>,
	<stable@vger.kernel.org>
Subject: [PATCH] drm/i915: Apply upper limit to sg element size
Date: Wed,  9 Dec 2026 14:25:48 +0000
Message-Id: <20261209142548.1703944-1-krzysztof.karas@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::20) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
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
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|IA6PR11MB469167:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ab88683-7cf1-4328-da8c-08df56005c80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|10067099003|56012099006|260925021311599003|261102123227099003|260925022911599003|260925021911599003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261009223027099003|261009221227099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 4cKIOzeS7KMTf1mLVd1cOrCWQj/oa8JTXLQq0emr1GRg6dU8kW5zcp3k1T5cKiomaiQMDMtidDbbkPHOxZhxyM0sosaehSX0aaYbz52Pg2CLFpmAxCQ8rDffU4eT3m4qFQxkLg0KQMOm7U3nj/k7Ktf9vZP2yDry4udiyKtAe5Cnb11AtXUsfpDoNYazRujody6f8U1OCDPVbweUMpmNkUnva8kEtj1Nefsk+h95h9GQJr41+qY6qtu3ojpL1eggry8+gQSp63Sdy/Emy4OlplViY++Y7ktV6iV4bat2dduef8Q8iI0IsEVLR9kpLhfN5Y0TklKmFLmjn5NKsSAdRbD5aPWNkBfhBFrLeUvrBdEe/4kpD6Mn4FnDw1ZlKCjfbh/aJFLZ3SrXoXUo+cYjQQZaFl3XjnV0jGG6A88JN7Pj6jL3BBEdflyyaEHiM058wzzL3wVtlh1GIkThQI0DtTQFS7hG+4M4bUsR8ahfbnYbz1SpcSQtRo0u2Nrx7nNv34rWXipFsbl1N+Y4ZhHS9IDRhCCHIkJJS8Ba9wc7QTZwr0kgIvjmYxa0tudNUBo99YdszX6z/JIQSmZFDn3HJ2vfqDZtd+veCF7hZgFKJSU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EAYPR11MB115281.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(10067099003)(56012099006)(260925021311599003)(261102123227099003)(260925022911599003)(260925021911599003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261009221227099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?F/2K96YgGZze9fNUyj8iX7bfWSOZLTMXFfmUD9YWgMO13I4UNjHPhsexA+xP?=
 =?us-ascii?Q?pCNC+Kx2eMXzLFo9sM7UBSd6GFP71LRoYw90ierVTgINiFgGhp9dVYNhc8zg?=
 =?us-ascii?Q?9xULfwR6SxaEvm0K8l+L9Hwv4pjMJmjwLQjjCEv9UQWt7O+EveaDbdGnEv80?=
 =?us-ascii?Q?BoFxAW8gn4QyJ5jZJXCPq/Yq9XrRRgM9CZzAuYDyyrU4LfHeHbJBacIC2al9?=
 =?us-ascii?Q?AAVTzPObqBcqcKTdjZi+BHklbVeIEcuNnnvUfGLFg6IxF++zYVJRrvFowlmP?=
 =?us-ascii?Q?cd5g5jxnTExEPW3Vos28Rp7crkQlPv/kVZOV4lJPvYyggOM3GE1bRA9ZeqM3?=
 =?us-ascii?Q?otI3M07RFH93XglASMxYnC1uRwdlj8pquBfctprJnoif69ot9w6XCvTPOx9H?=
 =?us-ascii?Q?M043YnVyKr5sFbm0+JBidUo1oaCarG9K1XWYTcpmAbauusuCDuTdyldBxeIS?=
 =?us-ascii?Q?HyiZzJ1vuEGbGG9JjPVzETIowq7H2UBX9YUQyEzlxG+zxzBCcCVQZW0qBaJm?=
 =?us-ascii?Q?8YYtmLL4/sv4vxj3efCvxappBI2hYepj4pCwluE4xzzWkio+NNcofDEJvujo?=
 =?us-ascii?Q?FzFrYmlE+D0gA3yUodML3MM6MGNb0iB/LuCb5mb2wtis4nzkzqpm1SibAFCS?=
 =?us-ascii?Q?bsptp7+ZNhwQklb7Mo1eSmQHa1T4WeP2XZQDB61QL/tXJbHeKK7rxzPOp7gS?=
 =?us-ascii?Q?qahOx+f7MJGgE64gcV4ftXgyExxQpUYMPUASyNfH9UAuAQEElVmeh9vP6pih?=
 =?us-ascii?Q?JiMFP08e54pD2rtCO+StYreE06Z1/u956PEpJLBz3eI8tM4iWicMODmc6q5R?=
 =?us-ascii?Q?rzJEaHlsNpt5N3rPp/6RM6WMN1Lkd4SA6wWiWiTIplr8V6SNN4xG2JR9PhgY?=
 =?us-ascii?Q?cROZt38FMB+k/mxIDbOYWybxnnAer3XhQwtPiwWRIF21YCIfg0b5AvZOUUG6?=
 =?us-ascii?Q?MRCqQQ84BPqu4ikURDGJ8Z1BTYW7Z2Z270xISHRZTZ2RWGXE1OwwOBr4k/o7?=
 =?us-ascii?Q?LMprAApCxQ5TwMGkia0nYpcwNfaqKDaBhgJstZGvfrD79XM/N80EjcS1R3Qx?=
 =?us-ascii?Q?21JL7Cn1u9iNOEhH/NLl8uFDc7Rz8+mKrsSr4hayMkvLSA8tQeVbAeHeyN88?=
 =?us-ascii?Q?Tn+CprqUsgnfEVi+/FsKHh8M3lHut0VD5Epa0+iIebdz7eXoeFbY7euLQuwk?=
 =?us-ascii?Q?TlZCGepIOau8W2UilSnCw2fHNCt3JXgijMCbkr5BpBhEW7POj8T/UnR/e0vo?=
 =?us-ascii?Q?FzBwRRoYQvEYOmKOgzFduTEis0zvzVnnrIzdPUbtRMIKfd7wArspc34p1ofl?=
 =?us-ascii?Q?7TeFssfo+nU9Uv1oL1idGS0mGIwmzfpPNL7Hh5TNWDDtTxgIDgp1PiTjaZKV?=
 =?us-ascii?Q?DBWqoPZwbezJXJya3IbGBUsU2JtM6EJcBhGzahJVrFs0V9WRZ99jjeo6vJPy?=
 =?us-ascii?Q?jNTfpV6CPTno/QZHNDGpOONjnAD1cYMGKPSJZusiWeZoVKeF1wr29FKcAebp?=
 =?us-ascii?Q?TzsEv/4A+NmMMo/B3Il3Hh/kwbn2ZrX5h7U9q1/QFkvbcJeaSPq4gnN+9FLw?=
 =?us-ascii?Q?DJh1dH2o7QgJiH0/e2sJEgTYj1/fJKkURJEzLD0CdarD1QvT13m2v9hqbKOM?=
 =?us-ascii?Q?fF9rhhwyq8VI2ATXJQQU0XKbsQ+EBWqEZ3hWuzX5qKpcuiMdl0D3aN8NQPRv?=
 =?us-ascii?Q?9QXnz62FGOVlIZJ+17hXCjrIfiu0Kyi6t65dmyVl1L6uwLBwEEFGTnbOdvD+?=
 =?us-ascii?Q?6dAVDwHnc8T/7JN1Adb9we6EjjpSq9U=3D?=
X-Exchange-RoutingPolicyChecked: RJTgAdjHdH2WkxipSpbhQF9R9RqSf0DBXH0AXm8RtlvhKmOkmHSDzrh6H4L68NqKFgdftCQgTf9vj9bfI+FZik5/O5wHyyRmAs3NdWk+94lESzTDzd46FpOnqAtYzPOyv+wscX9qjRGbssj/SK1Rgkzwu+fdxa+x0vfmt9s6vrWDfRYrXw09FkwP46Swss++esuNMV25j3BEi/fLBP6WuG5dO+4I03LGRDKU08FGh20sc/eGqSCunPQjYmpY3vKkJclT/9Q7+oIdRU1AxWnnwt5bLaxLqpcPoZwnKA6wyxzGrIcV0zPW3PA0aayy2HqqLYr3fc/iLn26Y0sxQs3Bqg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ab88683-7cf1-4328-da8c-08df56005c80
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:26:06.3022
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6fzonytaldJt+I7GxHybwvsHQoaA+qUBdXQiM3v6l7A+vqBhcq1v/UWq2VCR1QXm2vfddBkKxOSh60KcdG6B08n3GiQk2J+5Zp/5bVa60mU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR11MB469167
X-OriginatorOrg: intel.com

i915 suffers from a long-standing limitation that is exposed by
IGT's gem_create@create-ext-cpu-access-big test on DG2 machines.
i915 still uses 4GB as DMA boundary inherited from PCI code
(see drivers/pci/probe.c pci_device_add()) and uses 4GB - 4KB
sized segment in this scenario. IOMMU places segments one after
another in a single IOVA range, always padding previous segment
if the next would cross the 4GB boundary. A segment of 4GB - 4KB
fits into 4GB boundary, but the next segment would cross it, so
IOMMU pads previous segment to 4GB, detecting a potential
overflow on sg->length (unsigned int) and erroring out. This is
problematic for paths using SMEM (i915_ttm_tt_get_st()) that
have no fallback, which causes issues on devices sitting behind
IOMMU with DMA translation.

Xe solved this by halving the segment size on all devices with
commit 1b1d3710380d ("drm/xe: Apply upper limit to sg element size")
so do the same in i915.

The overflow is now reported since commit 1c8f6308e557
("iommu/dma: Catch scatterlist length overflows"). On kernels
without it the padding silently wraps sg->length instead.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15454
Cc: stable@vger.kernel.org # v6.1+
Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
---
 drivers/gpu/drm/i915/i915_scatterlist.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/i915_scatterlist.h b/drivers/gpu/drm/i915/i915_scatterlist.h
index 6cf8a298849fd..ca5099586995f 100644
--- a/drivers/gpu/drm/i915/i915_scatterlist.h
+++ b/drivers/gpu/drm/i915/i915_scatterlist.h
@@ -142,6 +142,14 @@ static inline unsigned int i915_sg_segment_size(struct device *dev)
 {
 	size_t max = min_t(size_t, UINT_MAX, dma_max_mapping_size(dev));
 
+	/*
+	 * The iommu_dma_map_sg() function ensures iova allocation does not
+	 * cross DMA segment boundary by padding. This can cause overflow
+	 * detection to fire when checking for sg->length limits.
+	 * Halve the maximum segment size to avoid that.
+	 */
+	max /= 2;
+
 	/*
 	 * For Xen PV guests pages aren't contiguous in DMA (machine) address
 	 * space.  The DMA API takes care of that both in dma_alloc_* (by
-- 
2.34.1

