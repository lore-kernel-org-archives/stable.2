Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932802;
	b=ryvs6dgwQisPOTjUG/4YVxODtLt8nLw/ok/OviJ6T6yv9zmioc39f8gN3GnpXhjlRBW3
	 z3N+1NTKQJjfucuYbGq1yeDyoBQqpz8WGc0yKoYM6hU4zwN9XeNSHa/pcwjfIHQSaGRDw
	 BP8qYYQJIy7g75FKHFeKOb6v1t4TAqrYrZSxYRhUFjZdAM6vdHlt2jgE+QGLOOHuIWQCl
	 iktxpgjskY9HXRFjdiZaB4dnK39YjFQJyTrXbV5gUBmnePRLce+YCJxfwKIHP4dn7Qv7m
	 69CWIdZMOjzEOsJ43cW2Agn2/xk0Q/W8QKcB01pox7+cfrrabQCyemuElPii4Cg0Dig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=5faPnNoAYxIhZjv1r1D6M61NoIfnvA4E9Jur0S/SA6E=;
	b=DeIcVnOciZW5W+j9BKigOoIeJYIyqHbzKjRit0IONXUtfzGVsMKSdY3QhlPkKyeg1U3w
	 vq/DrXfZyd+lVD8qZjoYBZYUgzrTDkLjMYoWAkpSayOu5Th7els+P3x/iNVstQXTr2NS2
	 aRHc8K1fkpGU5b6MHEqyQWIsJG9skzT1vgcmhxzd9IKobYg3TRAEcpbdREqAUQOuP6Jde
	 s21yKZKl31vyrB172gdb5+hDvy6V34dDGEbuYyHR+lEdtWqdMwLgqS6Ih/F7ALcBmR5Si
	 kusw6vuNJ9Mi2ELY6honZk0B24e1+rg25t4RcalseSuS6wpEW+nKG2uoeOCwG+iIzJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRw7wxh4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5127606A6B9
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5127606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRw7wxh4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796932796; x=1828468796;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=5faPnNoAYxIhZjv1r1D6M61NoIfnvA4E9Jur0S/SA6E=;
  b=aRw7wxh44JV2pO5wezz0KN9LaafQjToKPVaOfy1jYWRd3+f8B7W/pBFi
   K8PP0s6jrW2/d3MBsKofG7RhAZ9ODsZfzvTnImtRwMkXuw95PCWbWIxf/
   Zkuz9yUhyq+O1R3XYpTVqDxDtHL7fwACE9PO9z59Up9EHUtyvdiBruQ2K
   rsdJw/TZ2LzYaiWeaX/8CTayFB1LBsXfes+jyHklEdeBfcJSu2QaF9P8m
   +/ZTlRMyCVPlibDApLHKt4f2Ogywh6lu8bVF9ehWE2lTOzLPLJWDpYk9W
   DXcQFB4DKMvlnv91ZuzsjUbhyD4Dv99vBhLLLuHzcszh5p9NErBzXodyh
   w==;
X-CSE-ConnectionGUID: D0DtFgiwRbu9MSn1mX7Wug==
X-CSE-MsgGUID: PiD83c8JRz6PBxdcPmHNeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5795115"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5795115"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 11:59:48 -0800
X-CSE-ConnectionGUID: owXWeydVTa2MDlSqznowrw==
X-CSE-MsgGUID: UmhYA2InQtqTyOTx2fFNcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15724870"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 11:59:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:47 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 11:59:47 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.33) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KK7TEa2lqJSdXvam+K6aWzSYKIokwml05SWvOLROmocSJkqTH/OgAoh/hlSzy87FD/CMjunGVDGUDz/r12SbQVabFT5V2PXORdxVnmnDOfUylTfiqSb4yhJ625LLEb9xRI0/EY3O7HcFfR/WfB0bLD60fQIZltbLWb307PLlsER64OEOasbmn0urz/hcPMRUxgt6T0zV6lvzmoUCqk06XoSq7CpmVq4R5uU5tp3I4Zhd02g2aQsPWB+n1Ust+fmPK+5tF2rD5W5xKNwmXyFETWAGVYw35BsdrVi1x0QUiZItE+70qEQV1EMjMPINqY1j1uHp3EjiNv7PdeEajt1BHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5faPnNoAYxIhZjv1r1D6M61NoIfnvA4E9Jur0S/SA6E=;
 b=YHNPmVEdNmWu+2qGNrp6sQTSH0fj/0kqLIwd+Bc7cJPmkt223M3eaIQumrI1KYVxah8V/ig7UF69HxbQ1zb1YTagrbE6LudwiyXazWXXAWmKYq6BIEDfbEMWQChLLv9QqiV5JjuC5VU311hmrUEoBjjU9sP/G6YCxhGcPVvnaN5Si+iOs//k7MMXdjgUtg21kEjTyOwRGHSm1Wi+MOHSQxin/VcmsFdvNVLxBG7DCqGOnxYT7bH51VcQ6UXuZVLj9Rz+FYOEQhkfR3MOVV20gM2tdmCIY2h4qMtXeM0/XhS6Hy9DW3Jgsm/wU+f6cx7vCJgSbpZVrS6yt+naMFfYLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CY5PR11MB6211.namprd11.prod.outlook.com (2603:10b6:930:25::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Thu, 10 Dec 2026 19:59:44 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 19:59:44 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Tvrtko Ursulin <tursulin@ursulin.net>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Matthew Brost
	<matthew.brost@intel.com>, Daniele Ceraolo Spurio
	<daniele.ceraolospurio@intel.com>, Andi Shyti <andi.shyti@kernel.org>, "Ian
 Romanick" <ian.d.romanick@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
	<stable@vger.kernel.org>
Subject: [PATCH 1/3] drm/i915/gt: Report request watchdog cancellation as a context reset
Date: Thu, 10 Dec 2026 14:59:38 -0500
Message-ID: <20261210195937.1486041-6-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0387.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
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
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CY5PR11MB6211:EE_
X-MS-Office365-Filtering-Correlation-Id: dafaa0b6-6fba-4d0e-b352-08df56f822aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|11063799006|22082099003|18002099003|261022105027099003|261028144727099003|10067099003|56012099006|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 6MQNbhUza3fcHZkottTwNRd74eqAbrW69JXDYfSu3Y/FrizREnlh9e6LdFbWheOq9qT4Yvwbn4DjMBG/mvPtttKhBhAjr5BaV4+SmLjnAUv6WvlAUtPwUVqJO/WSCYI0a/dNLSCDkaToGFWBsNtXAxvE+DFyi0RiCUNOaADMVpzCQgLunUIGLJrNTTSPjr83wQ4yz+2GbcnHGvLCU5DAC9SmosNmvCFjwZx+Ck69KatnhD32DJCflNnLRrIx0FJ5a7qGCldRhM5KzM40KU+kUG7r9fcB9WqN8/FjpdJCetvk2Rc95ziBPLosgud1BbrGMq6fUp9qJH9Dgq6fZTP07WGmoCH5jKwcybOH2Lnt93DXev9X88ypxrHJiMMOV+QpEujiGwFycmGP71LggNKJF1wy1aoolqI7AQR6Nl4RhrjxTgKb8IctiTlOAcckbFoHf0kIBZJDMECYKinZyBoqF4/Kiw+b+80zcBlDD136+rUQb96YA4ibe6JiTt1WTTQBfoKesOTwnUU94s8czCerhDvfFSlLqwkQgvGWRapLpQUofuE/BDpGkvl2+vdpZ+xZSZLR3hJiKnYUUerwOQ6LuUbbHFjcCfcQ/0F7fGBBJb5xwjpDDzF/qKsWaI6K3ymU
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR11MB5990.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8lBGwi4dIpLohgczo5hWoQPecH790A/27cz0EOa+6WhogolubSu7LPNUPQRd?=
 =?us-ascii?Q?Sk9QYLnqUzrGoLnXnE4BQIFoPsv4RigzPTg+5eWuhN18JAnS+N/tp/iybyGZ?=
 =?us-ascii?Q?vxEoGbjahnES3DD08lBgyk9F3ejF/BZ3Wbq+c+0lsOU/v4vR8m5YGNGCk56Y?=
 =?us-ascii?Q?uJWTB0afFOgHzkkRT4X/jIfwzeDH16x1w2oHP5r07J3RF9zRmHDmqEMYfo3D?=
 =?us-ascii?Q?gDl4eL6srOgOgI+x7bhRyVJbYRfRnzMEr9OTciuQKWqg7wF9g4ZJWpJ6/TWd?=
 =?us-ascii?Q?uSVHBxS+vQu/3VrNc7N4lwfb8WnFOuj1Bg66REMHElAwPTuzXJpQRnNMNiE0?=
 =?us-ascii?Q?BDvrJEdhUaFiS8bUOx9MJaTwzFI4eLbw0Up1MUeXaD3T1uYS4CskYjlwvcez?=
 =?us-ascii?Q?ipJiQ5jQtkBFCAstx+ki+y1MhAkAGbDFue9cfHZh3kBNjnRoo1PXw/OuTfnt?=
 =?us-ascii?Q?46a8koiTBr5rlsqYOjvBgY33PObzqlZPX/U2Lw+K9jGf0AfJiAXQpdc5ns15?=
 =?us-ascii?Q?SRgcubSQ9cyPkw6XusKBCUtf7j/2m/Pg63ZYO21PBJZ4eM37frZ2KBt7TYlX?=
 =?us-ascii?Q?bGxVT3hpW9WzqSLcXULibGi0oDvsDR9txU8j6jKJrD5xKAsBGHNFqoI2aFQm?=
 =?us-ascii?Q?rbl1swT716VfJLyU9pd6ke2RO3a6bZKWmmR9K80iB9Mm233BCyd4NPMyq8+p?=
 =?us-ascii?Q?Dj3z6OByoYhBvq8mgL6+9wjImwfhHC+4YCpb87Bs6kwmENlSOWvW7kTjGwx6?=
 =?us-ascii?Q?FMlhkRf9Bwb6kT8bKbHS/FvQT17cQI9bxgetzwDKcR5vquAWHIac+1vGPNiG?=
 =?us-ascii?Q?hvCov8Q9AO5rL0LA0ilkX1ESyd8izR76AdgtMdLBrTZoiASx632KVpNPHUlr?=
 =?us-ascii?Q?HCnZPiSe9YEPktj85zBRDHSTosYYUERN5Jvpa4JqJCGMq5xKcn7oXqpIYBk5?=
 =?us-ascii?Q?uOS/seG+n4k/zPw+nQPjUKcBSLpR/CXOMC2Kid6WQEEYlCLiITjsR1xEMxR3?=
 =?us-ascii?Q?QTe9kN19aGJs/CStlKHEDuK3LfOfFgE+ZPqjAd/zaDbVp6NonzRtt8EzHnJu?=
 =?us-ascii?Q?/EmzJ5NWMvKHFUzZC93O41mln8OIOnq5xHenGoklk4rcwsMyLid83UKmAhxv?=
 =?us-ascii?Q?OOXjsBDMy34eR+laLZCj26tSjlNYRwrdnS2GJa2HexFGPjbvxe9M4WGKE4aw?=
 =?us-ascii?Q?qgIk9dztyv6iyJX6EN0kp7k/spBQyaD+qlurBDuTniMABr6Oo1BhU223dvhN?=
 =?us-ascii?Q?ro6zTisp0YnS0Lf1E8o6Nqth9vU4JDNnkHIzuKGln3scg6vAYKBHzpTXmGqY?=
 =?us-ascii?Q?pYL6xr9DZTPj41iHNbsnyw3aq03YBhpfeMuW9hO/12kp7+zX3sBUBNd7ltkN?=
 =?us-ascii?Q?TdjcHAKMB9yuMVHQosIe3chT/eFuRclYPz8gl8HzQSji0TJ+8/gIHNw3ZWUB?=
 =?us-ascii?Q?F+WsxObkk5+cIkSofsvaEkZw4z9Bu3L+4LkCLAlYjT8y8Rekv4LPLcw3IXqW?=
 =?us-ascii?Q?EyGnr+C/p8Mwv+90hvW3q2MIj8YxnaVSTGJBjTxIs2JEicam3lIOBZ9h4jgp?=
 =?us-ascii?Q?81EbrL1Jzn7J0Bf3+WCbhCGouQKy06xfpLvvf6QLuf+yHEgdZjBwcdU3wxqi?=
 =?us-ascii?Q?hiGMo1LYY8ijNUzGuf1m/19QPELXDvfGdYCpiVXWwovm9QgCbj25MSCLCAf1?=
 =?us-ascii?Q?+zdNoVVgyx0Uu8Dig7/szR12dWVMikGYwSCtyvcew/ifsKaBP971osIk82/w?=
 =?us-ascii?Q?prtQOg3UbA=3D=3D?=
X-Exchange-RoutingPolicyChecked: QSH1/V1h3PByhTErRBgSB/zlKZCGoEzVLhiAGVCBdm9vyJl7ga23aVWLCYRvQu5Cb5wbtyacTCT5MQBL5px4m7Pf6Gce0tMuIBmo6JwIi/AIjg++oI7Z+t05/H1djSW+ljwbuxfnX6cOsOgc34SCrHfdhLT5yvpADUccIvVQgw0JkjbMKaKu3eL0qRZtPc1S4M5bigs0+D10/Ad/TueZNUcCsfx3N6KIXMMZf/1CtS6Kp1IDkq4H+gQzbod6e5ujeFsbIRaDznAossSkLec8H9WAl3oEaWS9+E11g5uSL2ZffsPagdj8VtH2tAYnKvy1qexSmJHhKboVXBkyH2H44g==
X-MS-Exchange-CrossTenant-Network-Message-Id: dafaa0b6-6fba-4d0e-b352-08df56f822aa
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:59:44.6291
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ke08X0yliN2lYGyZymxxf8oypWhe5R5xTe13lI+jKyjGyF1BI8XFnVmwLNvLySlBoibAjn1v1HW0KQNAwBjCog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6211
X-OriginatorOrg: intel.com

The request watchdog cancels a request without recording a reset, so
userspace never learns its work was dropped. Vulkan apps get wrong
results with VK_SUCCESS.

Account it like a hang: guilty if the request had started, innocent
if not, and ban the context per the hang policy. Don't account it
twice if the cancel escalates to an engine reset.

Closes: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16166
Fixes: e8dbb566b338 ("drm/i915: Fail too long user submissions by default")
Cc: stable@vger.kernel.org
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_gt_requests.c | 12 ++++++++++++
 drivers/gpu/drm/i915/gt/intel_reset.c       | 18 ++++++++++++++++--
 drivers/gpu/drm/i915/gt/intel_reset.h       |  1 +
 3 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_gt_requests.c b/drivers/gpu/drm/i915/gt/intel_gt_requests.c
index 93298820bee2..1714b90c1037 100644
--- a/drivers/gpu/drm/i915/gt/intel_gt_requests.c
+++ b/drivers/gpu/drm/i915/gt/intel_gt_requests.c
@@ -7,11 +7,13 @@
 
 #include "i915_drv.h" /* for_each_engine() */
 #include "i915_request.h"
+#include "intel_context.h"
 #include "intel_engine_heartbeat.h"
 #include "intel_execlists_submission.h"
 #include "intel_gt.h"
 #include "intel_gt_pm.h"
 #include "intel_gt_requests.h"
+#include "intel_reset.h"
 #include "intel_timeline.h"
 
 static bool retire_requests(struct intel_timeline *tl)
@@ -242,6 +244,7 @@ void intel_gt_watchdog_work(struct work_struct *work)
 		container_of(work, typeof(*gt), watchdog.work);
 	struct i915_request *rq, *rn;
 	struct llist_node *first;
+	bool banned;
 
 	first = llist_del_all(&gt->watchdog.list);
 	if (!first)
@@ -261,7 +264,16 @@ void intel_gt_watchdog_work(struct work_struct *work)
 				  rcu_dereference(timeline),
 				  f->seqno);
 			rcu_read_unlock();
+
+			banned = false;
+			if (!READ_ONCE(rq->fence.error) &&
+			    !intel_context_is_banned(rq->context))
+				banned = __i915_request_watchdog_reset(rq);
+
 			i915_request_cancel(rq, -EINTR);
+
+			if (banned)
+				intel_context_ban(rq->context, NULL);
 		}
 		i915_request_put(rq);
 	}
diff --git a/drivers/gpu/drm/i915/gt/intel_reset.c b/drivers/gpu/drm/i915/gt/intel_reset.c
index 6053f3e8aa27..1f01750d71f2 100644
--- a/drivers/gpu/drm/i915/gt/intel_reset.c
+++ b/drivers/gpu/drm/i915/gt/intel_reset.c
@@ -125,6 +125,8 @@ static void mark_innocent(struct i915_request *rq)
 
 void __i915_request_reset(struct i915_request *rq, bool guilty)
 {
+	/* Already accounted by the request watchdog */
+	bool cancelled = READ_ONCE(rq->fence.error) == -EINTR;
 	bool banned = false;
 
 	RQ_TRACE(rq, "guilty? %s\n", str_yes_no(guilty));
@@ -135,10 +137,12 @@ void __i915_request_reset(struct i915_request *rq, bool guilty)
 		i915_request_set_error_once(rq, -EIO);
 		if (!i915_request_signaled(rq))
 			__i915_request_skip(rq);
-		banned = mark_guilty(rq);
+		if (!cancelled)
+			banned = mark_guilty(rq);
 	} else {
 		i915_request_set_error_once(rq, -EAGAIN);
-		mark_innocent(rq);
+		if (!cancelled)
+			mark_innocent(rq);
 	}
 	rcu_read_unlock();
 
@@ -146,6 +150,16 @@ void __i915_request_reset(struct i915_request *rq, bool guilty)
 		intel_context_ban(rq->context, rq);
 }
 
+bool __i915_request_watchdog_reset(struct i915_request *rq)
+{
+	if (!i915_request_started(rq)) {
+		mark_innocent(rq);
+		return false;
+	}
+
+	return mark_guilty(rq);
+}
+
 static bool i915_in_reset(struct pci_dev *pdev)
 {
 	u8 gdrst;
diff --git a/drivers/gpu/drm/i915/gt/intel_reset.h b/drivers/gpu/drm/i915/gt/intel_reset.h
index 724ea6d64f33..33c99b9246a1 100644
--- a/drivers/gpu/drm/i915/gt/intel_reset.h
+++ b/drivers/gpu/drm/i915/gt/intel_reset.h
@@ -39,6 +39,7 @@ int __intel_engine_reset_bh(struct intel_engine_cs *engine,
 			    const char *reason);
 
 void __i915_request_reset(struct i915_request *rq, bool guilty);
+bool __i915_request_watchdog_reset(struct i915_request *rq);
 
 int __must_check intel_gt_reset_trylock(struct intel_gt *gt, int *srcu);
 int __must_check intel_gt_reset_lock_interruptible(struct intel_gt *gt, int *srcu);
-- 
2.56.0

