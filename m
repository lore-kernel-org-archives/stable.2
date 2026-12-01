Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145784;
	b=TZVCcpjfL6QEUd7ZL2Ydpp7/bZzv1zIXPM9pkwhVdegLo95cAj5+LJiskqb6MFeXtfPR
	 iGRKUIPUIbuchovqD2bv8i8YJC/4kYOZH4ELxuY5rTkAaDOGcag64fOAhBasBg6qLEDeD
	 VrfTiqm5XPizaBIY85fVOSm7nCwBN5qAbD3sKKM5INoDzpAjvUzuZRDDLMxoR3ghAbyy1
	 7cW3CWr5KqcHVRHaeiNgrYvEMY66kdrqn7LAci6pchx9+lkEUwBdCiVdGl318aF9iCjiA
	 aDNP4Le7j9ZNeSI+dJoWUw4z7zKT1WoT7fzvXjlT71IuQV9tf6vosZ2x/O6YAwWJSFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145784;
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
	bh=oWSeUNyf5ofYzCuta+EWTcCwZR7CsVL5ugOuK3BPrZM=;
	b=dL1u3kZcVai4JJL97H2fq83duhirJOaKAsfybtdSsSoxQMCNPIKMooLqytFjfiJibqtU
	 602p9m6JsTepM9CEbNNq94OXb6z6W5TOZ9dtNH5k6q2t64S/fh046/KHRmA/ihtfsY6m2
	 Qak+DsBGnxCt/C4C2+n0k3QT3c9umojzmxcks09DWZk/YmzDDemkg7SUh6L2VJLltO/uJ
	 hikQetfy6XqElD90bPTeJZxZLCGyel2IF5fT1AGGU5OHGaj9DPYbKOqDamLfin+pyCUWj
	 9dP9Vs4RuvjxNSEkYsQAKmIWobdTIQi0aVLSjOqLZJDLOumMxndcwTYvi3adxmlTD7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NuYSDmTl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CA1606A329;
	Tue,  1 Dec 2026 17:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CA1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NuYSDmTl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796145784; x=1827681784;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=oWSeUNyf5ofYzCuta+EWTcCwZR7CsVL5ugOuK3BPrZM=;
  b=NuYSDmTlchs7cltH3BL8UebTyQLJZ7GxQcVHNo3uz5KbGlNgdNBYDEca
   D/U9fpti8QLOHFcVR2YNzveLx+QAx7mOsu02jpAo2kI2+hJVJhNhJHjNI
   0yWB/DUpa7JuASxa+c++4Af+9/nF5d8fb65qFwZQOUr2e+O1s0xSCm1dQ
   JkB4uzzqDxfO7xVSWIcbCbfN6IAglCI7EzOHymsTlt8OMVXXZVhExsaP6
   G7OjgNoty5MggI3p3Az4OHw+/SHKysWuBK56Q8h8KcBEAxhNYRqTjhEC9
   m0EFG9SYdhqjCW4DGbIJ4CgifXDnniATvq9qDaBLXbSD7kH1F801aVm6p
   Q==;
X-CSE-ConnectionGUID: A+SLQfc/SL6XU9bXzJGaew==
X-CSE-MsgGUID: paUgQ5H+Qd+umIvngTevpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4951918"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4951918"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:23:03 -0800
X-CSE-ConnectionGUID: iSQcnImrSlahcTIgLcui1Q==
X-CSE-MsgGUID: iV+qo5qfRnyh3W28HKMyKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13073616"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:23:04 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:23:03 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 09:23:03 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.61)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:23:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wW8Si6jvK08/HhhjFxnpikp7kvofdi/aickWpSKGXPXKmaYAqXJ7IsmRIkGavzj1rXo9mjfCiqGTW5PkwfBkJIwejMTZ2qi7VwurXzG+63lWbPTmPOvjcf7IB+EweREh9P9SfsRTseEIRjdSv3/C0UfXGpKcFb+LmrDAmy8z2Wat9A1dh7V4m3e1HtVp5/FJk19XqNr1lY3l+jibejH45ir34Afk7Za35+yeiBsPewJbOAT+0WHJpjuJAGjlxqvw4vMxguIyxqToFhxSkvUtp13br3oNwjzIy8fMI1/rkL6vKeMgq5PxRIpzDcXLXA9ZEPsRttSujYnz58mEIbQUNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oWSeUNyf5ofYzCuta+EWTcCwZR7CsVL5ugOuK3BPrZM=;
 b=cc78WggFecqw7IOX31mskyDjLnZlNXBKPEtBMiRwRQPiCWbEvT8KWowtVCO+R95HRvz+clwtFS9o7cAYU1+cTMv24E6zSvbXZpNb6SvnsyF0FR4m/R78Qw1c4Pf3qeK/7a9kU6gZ5Yr/8J/+JfAdfGygyRmUbGKbY/6gkQehYiYoVqFOKonGDtCHguJFVjHKpJDTJ/QOA8/CwaInH+/ujgXKx5j1wsRDxtE526F/dgebkBqgtyCXYUH0CR+jREUYt13Y2GAYWddFH2WqWyYFxLU5sllk2BHX4hN+XZkBhKn8W1euOpQB/Y+wMStB02W2x8OQMWPKuVsBELDYDwNwWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by SA3PR11MB7462.namprd11.prod.outlook.com
 (2603:10b6:806:31d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 17:22:59 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:22:59 +0000
Date: Tue, 1 Dec 2026 09:22:56 -0800
From: "Luck, Tony" <tony.luck@intel.com>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
CC: Jason Baron <jbaron@akamai.com>, Borislav Petkov <bp@alien8.de>, "Qiuxu
 Zhuo" <qiuxu.zhuo@intel.com>, <linux-edac@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] EDAC/ie31200: Give each DIMM two chip selects again
Message-ID: <aw8CcND_1HuKVJ5v@agluck-desk3>
References: <20261119-edac-ie31200-rank-stride-v1-1-3514fcccb130@ahmedabdelfattah.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-edac-ie31200-rank-stride-v1-1-3514fcccb130@ahmedabdelfattah.dev>
X-ClientProxiedBy: BY5PR17CA0065.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::37) To CH8PR11MB403433.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH8PR11MB403433:EE_|SA3PR11MB7462:EE_
X-MS-Office365-Filtering-Correlation-Id: 09808548-b86c-48e2-4289-08df4fcfbf02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|261009223027099003|22082099003|261022105027099003|56012099006|10067099003|11063799006|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: HK98/u3qToxS271B+6ojZsOUz+z4q9V54XD4bOpfGXNltEORgmiY+6+TUlIJS75igVfSJItpYII85BQVzKcdgANvbZWTK92CGecltPUYk+rLDBJXo9iua/9eI8FH5VzhBNiOxhiso/ASQ0rYq5I3HJUVWzKJnm/TmpbUb3ICt7QzWtigD5ox1UDmEFDOClDkuzHLJfV2b65eOMdOBIc4uMOWy35g794M/ANA7kOi8jqgSgrAZu69He3ZHH0Qf3zBMJQEQcXw+zyZR1o0htWG7BT8LaEV3yB+iKqJAMgxRo+Z1WwchoAWxOcn66sM9KrwOLSSePtXewqx3rwmeyDvyRPAljFfHZJnyAMqa5DfDdNWy4nrfIvBopcnRMf6Ty8JaZ1wkib3Xsnq5KoEUnPBT7YBlHMg5rC7itAXsuZVOaRItbSorumBTDwy9H90NdwP2K1VElbfr/Km+XiwAQ91Xqb70yyhKjiSq/SfMhUkVl/k8IXOWweNp6FiWnEvuX83dBSl9BGsWWHss7+zgKXEh+67VG5nXykMVJ+YTArcTq6f6FIx540nVMshmLNNq89335eQ8H7ZrSFkoLeCt7LxruWKsHx65caHO24Teq53sHIBfzw7S5RMq596dRGo5es6hew3Nyp3t26mPtphTVaWEM+lvVE70gk5Nt0rXIlJL3M=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(261009223027099003)(22082099003)(261022105027099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zA+aOGQjZwyj7TdWSqjwbpTvY6zp9egWnL+gc7ves1VQ8Clb/X5syo43+9sD?=
 =?us-ascii?Q?GjRXAgMuUAgFXQuzEeVLanO13hu5TPjqGPR/7c7Gie6YTyY/ki2uVQzbkDuZ?=
 =?us-ascii?Q?EwODk4mGEyetwV3HsH/JTPMAbHbiqDi1p3xmZ9S7RHdGbyvi2rKASVeddE3q?=
 =?us-ascii?Q?JZpSlRloL8lztR5o/z/hSsnk7Qs+57MHzKWMxq9+CDIitGTCGjDJUUd+UrLy?=
 =?us-ascii?Q?knmjjDh7jBo/4JRhwXfNyTR9RikIahRewJXcAEwOk5z/9W2prTC3AXIfdW4i?=
 =?us-ascii?Q?uY9Qh/LltdCELmQOylT2v1OirQuG/i/Ko54pxfooVGZS7+xQx8tXlFf/LrOc?=
 =?us-ascii?Q?fLu6LxRpHwcNZYzbddqQy7JPOd64cX/C0I5O/rOr2tIK+R4ilPO7LfhmoTXO?=
 =?us-ascii?Q?grixre619GtvcSHkmsAWQW/LikikW1fnqJvd2g+p8aoypjNdJnTGg6KWNFlf?=
 =?us-ascii?Q?2uh/zK/3Av+iEE9ZcgYzVOCOEYXyywiorHuRzADAHm0GfrM0jFp7uqqxo0T3?=
 =?us-ascii?Q?biSp1Luh5xJtPpNIdqNa/cvC/f5L7iSasfb+PRdCzNXq5G9896MKXdi8lJII?=
 =?us-ascii?Q?uSQUzlIhHnUyyklNx4zebt2MVEIKgFwF3yc5u6Wyv8d/efe7hEoW+bHJp+9e?=
 =?us-ascii?Q?nLdxBG3lmge0RZa4SE4pX890Sdr0/zrQ3BtSuxnP2ws/egtYdpwODIuBc4tS?=
 =?us-ascii?Q?Vc9AD3QUlRHNL9ATgczNIKEjLjIrLyns9EkaTvKeUciJjo9jVPQJh8oR+1a4?=
 =?us-ascii?Q?ap/vGa2DomhOXVNoB8Kw3XzB90CV5dygXKK5MMsmRIdlSP+g7RsldgQc+sP2?=
 =?us-ascii?Q?qIqmuxpQjXMGNKDj8k8rYdxuaLp8YrvU4vi2TODaTg62bCl6DbBRmNJEA8tf?=
 =?us-ascii?Q?vtBrTiy+5JNnV+1NrQWs5slJnAQKnO3+ruu+aTwGJ1MasE8VLV0pWin90C0f?=
 =?us-ascii?Q?WlRAvNEAFzTl/GGI82QS15GHJadCmQC0+xTQ1wdMLQnWXR/8inPLhe8X7GmB?=
 =?us-ascii?Q?YKWi2McOoiodHNtz7rCYnfbAbl/cZkqZTf0JNH2o3DP/B+Qu9VZDqOniaNST?=
 =?us-ascii?Q?r331pfG314+olwzmrYN73Jj8t/TQwRHORTTfvhxi5SpIqCAcGGL6hS9C+t2h?=
 =?us-ascii?Q?WrUAdENAJD61+MXR0qv7tAsifSMuxbvNsJFJkrm8x1wJUkkuMF5dy2keEelr?=
 =?us-ascii?Q?AUqtx5L2m8nH7pRZvolbFTZH3gc5No/E5uUl1r0iyKcpPa3k0EzBYDKVqZV6?=
 =?us-ascii?Q?ulzkBLr/W8ybP5SL2rnf9adGwbvPYPEw4wvAXUb+gOZJ5utzzAqniZVuUWaS?=
 =?us-ascii?Q?hA65QC1jwQCbWb4x0TCVF2Dhh6FSashicCAy79T3jKD1ibd+/ljvdTE4iFQu?=
 =?us-ascii?Q?LVvHLDCHOKi/IvGZwtd/ZHpAz5YBG//IrAPZdFwl+kTRuG9i1ZKT4//cjtxQ?=
 =?us-ascii?Q?WXDgf6JSX9ZmjvUEA+wqiNBsGVlyhsBrO4K7eLfQaaoqj4wNO4n71zFI6l0P?=
 =?us-ascii?Q?ibgNusb3P141QD5xb7SpbHWiYDTQ/Oyc6MoE9yHIqJYu8dm6bPhzXzimelSH?=
 =?us-ascii?Q?6HlSs0KbZ36X1NwZpobsJKTlXJq68tI6SFbXDNhL1tC6dgiSNJND5/YQLoUo?=
 =?us-ascii?Q?anbNeChL/1LIAsosuhxyRkbG9JDmRRCAhebhP9YuxICBsKzQWMY9sJOVOnpj?=
 =?us-ascii?Q?z8kCXrBejxGBbAz1NomtIUQEJ5+IQ2wTNv6nThWKRGFGD/4OznJDz50H64IS?=
 =?us-ascii?Q?GyyNH5Cx3g=3D=3D?=
X-Exchange-RoutingPolicyChecked: KH4grYml2RBRg2H0TUwpMhiO1BFy7A+RMmlShMIdfpMWIbtYHiZXjGuZf5E67xHpc57YJ2iLdsZX1PHKafn2ByAmVLe4O/MOH6C6ZLH8TaMVgiv7tvs6dhuacrfL/KZCvB/RUQGvBNFW0LKVT5/kHk/mYeND5VWYib3bHtqwyfX4ZeseG3is9fKEqpiMFAfB/wttMugemMwZCrn2irNzKwgqGPn8wb/dNw48yqYUEwtl9ulXPJ3j3f3OMEHWmHwryszExMv4ZPRBSZ8b454Lwx/S+E8Hewn6XetPkvBmIkq8X7FnplFfMTezTxYN7OKtLB1b+IWOi7M7/WPTGy0cyQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09808548-b86c-48e2-4289-08df4fcfbf02
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:22:59.2275
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cKOWDVgBpMp8dpkK+LxqDgMOlo3dEhYsawXUC0FLPhXgxxpbANT6vw5cpota2qukp56hkwNAaCtfr7yxlYsiRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7462
X-OriginatorOrg: intel.com

On Thu, Nov 19, 2026 at 08:33:21PM +0200, Ahmed Abdelfattah wrote:
> Since commit afdbc3655556 ("EDAC/ie31200: Make struct dimm_data
> contain decoded information"), ie31200_get_dimm_config() puts rank k
> of DIMM j at chip select j * ranks + k, where ranks is that DIMM's own
> rank count. In a channel with a dual-rank DIMM 0 and a single-rank
> DIMM 1, both DIMMs then use chip select 1: DIMM 1 overwrites the entry
> for DIMM 0's second rank, mc0/size_mb is short by that rank, and errors
> in it are reported against DIMM 1.
> 
> Before that commit the stride was a fixed 2, so DIMM 0 had chip
> selects 0-1 and DIMM 1 had 2-3, and the commit did not mean to change
> that. The error path still passes the two-bit rank field of ECCERRLOG
> to edac_mc_handle_error() as the chip select. If the controller reports
> DIMM 1's first rank as 2, as the old layout assumed, those errors now
> land on an empty entry when DIMM 1 is single-rank (or when both DIMMs
> are, as DIMM 1 has moved to chip select 1). That trips
> WARN_ON_ONCE(!e->grain) in edac_raw_mc_handle_error() and the error is
> logged against "unknown memory".
> 
> Go back to a fixed stride of 2.
> 
> Fixes: afdbc3655556 ("EDAC/ie31200: Make struct dimm_data contain decoded information")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Applied. Thanks.

-Tony
