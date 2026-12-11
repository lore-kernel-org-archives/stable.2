Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001599;
	b=IKlIv0MzsOV8Lb+Cpcv/+J/IOsfjEk4HU0Bibgor0GuO+GSoIyFyF3MbI4KJFL3dLW+X
	 1FFjLHr9g14YEfSLrVRCCEh1pLvLZ8aXKYev3l1mBLEQojBcXq2OewqmdYrsAEwfM8Sb+
	 HT3tWXxqhNfArJ6YSRqwXd+V6uLC36ao4333G7oY0WougwwFJYManj6t9vhi+57p3olxz
	 m05mKhHELg9QSWxbmj/G79lt1yZ8bVDxXVrHVbjyDCXKblgGne0CCm5T77gbIsxDVCwg0
	 +hrLagQAxUsq67QlDNAF2PhBQYklWeYDTAXG+2g0i4XHqaZ+IY3+tCtQsIih9lvjbMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=FZLMPolH/Uk3UJpiCCe7zw4Rsk3p28KOmLiS/V90UGE=;
	b=xXwVCynwB3oN1IULTIQqvG4+XAeolZMo6kRQS658rIDq3DAgtFyW86mv1oSNPayTbJpb
	 /l67MVWvIG4M8e2SlTUu6BJHGuBgyB3Hn40qj44WbfLbPcTkxszYAfqHVNE0uOJbcGw+x
	 XFVk8j2vy+yN+4dGCJkPnWFhNdtVLvQO4vnV8DXz55atMURli0TQ65s+GMaOFb66k285T
	 4js/VtY57oK8SNrTN/yNtekAV6BYkXdhlR68D0LxY44W05EZWkXcPXlMZukfbWL2DtkSz
	 u3uL2hYu9RjZXMJfllbgaiLQGpRdmydgVZBDBc07s/gILJVRxyfBlHT4uOSud9tAmfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ScuW4YgE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E9C606A31D;
	Fri, 11 Dec 2026 15:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ScuW4YgE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797001598; x=1828537598;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=FZLMPolH/Uk3UJpiCCe7zw4Rsk3p28KOmLiS/V90UGE=;
  b=ScuW4YgErn1xhXJfLdNzIybgm3rCkacXIvSCkvnME4dqRdQJsaTh2do7
   28QMc+q2tudIzrgj4JtFvM+JSnPb7WUMZtSKjRP9IqwtVaFUHGYB4pKxS
   DkR4cxEK+TnuDg6yJtcbNF+1OguTeh5QaufjcXXjLntiJ8zFKRy24UNgU
   i5s+yaN021Qx1THbVV2EGOTcoWc47qpZN6Q5TGUXn/TSwlintGIi5jxdP
   tJ1KjGUI9JDeqyJDNPb9iDA+80J8K0L1ZSsMZfhpI6YuROUOYZKpn8K3J
   wYJJaiQeiuosIxy8OvwmBEZEtRdJP/uGE3EGGLR9TaS/l54H8OvjODAWE
   g==;
X-CSE-ConnectionGUID: RyOJSqbTSfmY9Z8idF7EuA==
X-CSE-MsgGUID: GnY7Aql8QByAqstfzUEQZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6097428"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6097428"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:06:34 -0800
X-CSE-ConnectionGUID: //gnaQkEQgKrq2p9gNxLDg==
X-CSE-MsgGUID: xGC5yG35TGmn5QBAHyqONQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16052785"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:06:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 07:06:17 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 07:06:17 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.31) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 07:06:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZCRLg8InVvu7utY6EnSItL4OKS0svQM/j+XyE3sr7usfCA+ELxiovQa0PADHDxqSFAxtgqVOTZ8DVJH7DxkHokXwabOiMFpMmP/7HBy5SHLEDFECUnW0bTfmTr1QyN19kvzc6XVwQ3kqzsuJ45M9ONI4+JUyrfhsfsDGeDHJO+757Wb5PmE9G1ECnMtQhpp4xpe5k+3iS7VkWevzQe5uXbcRLVpMsIkMVIZcqZfo+OCq6z84C1ICLl2c/0WG9/OqSPvJnY/+vNJQPHUdvUUihltUoOKjLND+rWHQfIgz04IXlAtpkZgW9SY1b5kKG3XNW6mTeWP135EtEb9CJakpYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FZLMPolH/Uk3UJpiCCe7zw4Rsk3p28KOmLiS/V90UGE=;
 b=y3q2FD/Fp+d2dl9yZ3px+NKpzEi/wMtgL61VJ5gZKRnxT9GbewZ8gHOO2aT0+jmcRCToiUa+uuR+o2iZRRQwTKUvoISnGxtwL5btRMSbDIj7ZxnR6bEIu/vJaejB5/E61nhK425Q62730UR9T7cmzK973vV+ogWb9xYShkGU3o7m6+2lMwHMvw9ZMIxvk0jS/aVZiBnwP0a1TCbbJqlGnqdGAHxFqiZQEq/oowz69zPtBLUW0Yl1DcCLrCHb78K0xjUJOFD7RkskDTrjX/BUiWQkOoVtlzORYgCTAYE709vREvVxSlpWYwvFvO0H8ppnxrOPOyPKhB0GyAcMeri/pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA3PR11MB969295.namprd11.prod.outlook.com
 (2603:10b6:806:532::19) by DM3PPF9D56E7727.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f3f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:05:58 +0000
Received: from SA3PR11MB969295.namprd11.prod.outlook.com
 ([fe80::53b5:53b9:22ba:c194]) by SA3PR11MB969295.namprd11.prod.outlook.com
 ([fe80::53b5:53b9:22ba:c194%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 15:05:57 +0000
From: "Olech, Milena" <milena.olech@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Richard Cochran
	<richardcochran@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH net] igb: initialize PTP before publishing the clock
 device
Thread-Topic: [PATCH net] igb: initialize PTP before publishing the clock
 device
Thread-Index: AQHdiVD0wPnzN+860kWW4DL0dKhBg7dX7qSQ
Date: Fri, 11 Dec 2026 15:05:57 +0000
Message-ID: <SA3PR11MB9692952383BE8D4C11363DB4408E532@SA3PR11MB969295.namprd11.prod.outlook.com>
References: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR11MB969295:EE_|DM3PPF9D56E7727:EE_
x-ms-office365-filtering-correlation-id: 5f589609-3b17-446e-bf02-08df579842ef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|23010399003|376014|366016|1800799024|38070700021|261022075727099003|261022105027099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009221727099003|261009223027099003|261009221227099003|261009220027099003|261028144727099003|261026140227099003|261026121527099003|261009223327099003|18002099003|11063799006|5023799004|6133799003|22082099003|10067099003;
x-microsoft-antispam-message-info: wvbIX85HYk1LHv4woXkAwgvf2fF5fDME05uyxQ5466+vMAXuQFxhZF053YM8h4WbS+wwry1R8xKe8bLsRWgKlBmoGN+3LTQO821P/wkvFgtt0APXtgMY3kvSetEmYQVW7+13tDHdybDQObdmYyQzF6OcQlrDS4DghdphKGmOTBo63TeBdCwV96BUplj9O51eFi4ZVxOhfwk+52sH/PVZMEgcRAP+X4Zz+zTzPko1bOP+gRi8pbRUv/XG6xsPBC1/2ITJzC5sH9Bjl7eQe17RtG+sJqvrXG5UuwE9cJZYg7YV5aonwdinnh+j9laSZYpGK/4Wol5wGi0P0idhqHixk/Ol98p0zIWXfqE0Nh2Q0M1cfT5P4XSdv+ypGum6w/KbM6gMFsHeVYuEL749wcC2hkffjE+3GFxcv4xt837spvsVmcB2qmduIjxiQE8lPP9nCl1PkAHTEtx6PFBd9TAPk/2ttgZQRZVx/e7usAK2eQcfhf8UXxkJ7QNo1ODDPyGMgYfdq13HRxIWe29iQVxuBUWv4oYp7eLJBWVTg3DX1kv0FTZD2JcvxYtPyFpAPFxi97VpvdEZ8kJrh3KuF4rT4ezJlejP53DkPXBJ4rcq2EMSnu8c8zUZqR+DvH5R2KjzQFaFo6euUzcB6ADkyRsCHSPldYfnwcsxJ6u4RgjQ/qFoT55kKlG4FXliOiupPaDn/qIyPll05QjjgK8qIVJ80WTnTnzMWUe42HKA/TAJaVc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB969295.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(366016)(1800799024)(38070700021)(261022075727099003)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009220027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223327099003)(18002099003)(11063799006)(5023799004)(6133799003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mFqun4xz5s+eyV4okErPgNZFNf127xlyOz2hq5GOJvywfITTqUJZh+3xzCGH?=
 =?us-ascii?Q?tGeM0jyJlvX8ZIbm0WEF2W5ko7epTGHCrHfGjzPyq1mNQT2zo3yQQg85J+o9?=
 =?us-ascii?Q?givJI/HIJG0K2D/FONPc2PrQ35y8kHS48tZwAwi9urupA9CNp6736fpjlP9F?=
 =?us-ascii?Q?Jzb9lBExcYLzT4a5AundixQCczZixTXnGfvHdxB4BI42JeYeEP6gYc2Yy6gR?=
 =?us-ascii?Q?NWQmYb3TkeTU7U1GP58VQCuZ9NYZ8lLAnI6oQftR+siSL2iqU3VqTdFHUB5g?=
 =?us-ascii?Q?66SJUGsqwnJaIHiNVG3dY1A5jmtdeA/Ww0FCKGFlYh7kkt8Ha2BV+5/aGLze?=
 =?us-ascii?Q?X9vxSUc+L0MQe6NlOQqSbN/QLXHXWdpAbY1FLJdLReX/9fverj4gWOwDT/C6?=
 =?us-ascii?Q?KXeD992GzyCdZLB6lGQLhddDrxLDqkBpEDf0lxGKJ33AzGmQtMJhvThdV6uH?=
 =?us-ascii?Q?SNRNpOojfWm4hNkp8nm7aCCC8eX37jEOU1r/hzbD4bkSbzc6gzGqcrNRBCaf?=
 =?us-ascii?Q?X8s+PXXyyZ+wTWNdXmcqlhtbbRF7hnJxpRMZ8MNCX09wKGJTaEVEuXo5ooY7?=
 =?us-ascii?Q?W79PVjjOGloVLB473QBFNLxENA8vvu1Sua9lyHjprrTYnUQ48uNVtiKh8DFm?=
 =?us-ascii?Q?/W3gmCJwcYv33smilpvc+vYDNUmCdAQ9QJhkkXlVKyt48fjWniUcxGWkR5Dx?=
 =?us-ascii?Q?k3sUsOgoOuAZgmbDkX5bhn7PYnHE2GMvBERZ5LOu3fFZWb12x7HJuGd4NAmH?=
 =?us-ascii?Q?7E8+D6Huz4tC33VB9HrDpfbxLC6xwpPT3/3QNhWHEXjHIOqxZ+mUZZ+qGxZk?=
 =?us-ascii?Q?QXBYcGegQxWE5WDb9J7fH0eutgWsdY/kcELI/D8njEqFjhHTu5e3Biq5bEZQ?=
 =?us-ascii?Q?4Noa72DAOiF1Tnkf4jxFX3e/aGGC6Kxev9uA953vbrOYa0UHsdNPeNbU0ip3?=
 =?us-ascii?Q?qDD/PAEBvup6TtZGSw7JRREAHi5oegSzVw/5PrYleOZKXFMX/4whm3/EQwql?=
 =?us-ascii?Q?YzH8s1cItFspPKCAD3YIJU9za8Ku1Sd2aegx5M8UcD04eHVh5HCFJ8w05dXY?=
 =?us-ascii?Q?OzwbsAkDcMGTtafZXe6KcLqpWWBVP/XvZJQu9J7mhdisma+1oDUBaxb3ygze?=
 =?us-ascii?Q?IC62YrN3JIZJU+sr4XLMEzYtpzK4XTrLiZiHTXARtE8zuZID7UBpcZKNcpSB?=
 =?us-ascii?Q?8GhXwa/ZndfnLigE+3hsApC/I0g9AjLsoxjQOi2LsS+pNCEqx9CDgJQ511aI?=
 =?us-ascii?Q?JCSZFRxzZOgZDBhTtXaBg8X0cd8LZHo4hGPE2VpXUBGfzZlrSkkh7VJaMalG?=
 =?us-ascii?Q?zmQMkAm8JKHe3+Zz6pG/+CT42p/xgiWYDBoEakw+N5gj4a5d9jhYr0jssksC?=
 =?us-ascii?Q?vzjhmwFLDl2WMWhsz7YWTJ6Xq47zmyyzPDg5SLzo6XTxin6+h6/FWIQvxhke?=
 =?us-ascii?Q?QZEL9j8MTeNDksk3I9K+udnYtzAzgFXKIkD505rIGKYpcMAItYGS+u4xDQne?=
 =?us-ascii?Q?9agw3sQNhVlNACoAVP8VsNS959fG7j3xVRxl1JaMoIaZCpZBQncc52QWqlUw?=
 =?us-ascii?Q?6anFB0TEEKyj2vn0HYuDAmmKbqZg6Nqah/Nuljg+L392qWxW5F9Lqc2qsdu1?=
 =?us-ascii?Q?WYsShGQG5/7MXaHKtRCRM5dcMJ2hWh6AW0feeXwvMy8VTzfkqoGveE9yloQs?=
 =?us-ascii?Q?NQYSRWeNbvTQNuJMlfNVZYPpKcm0ymuVPjF4R95To3C0GtbCgFH7KkEGECN8?=
 =?us-ascii?Q?ur/txF0wBw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Q1UKADmDtsaJCBuKW5Za/a70BCGdtQfEU4nS5n5c47pVIKzrm2E6jXPGDWXnydjR2hf5dL/gK2mpEwwvj+j4ZYUDtxQa/r1RHuf92aHEKrTcH3sOf38rUnJrfjNpE2v21I9JTW44gitGF0BroV6+5TRog9SRhjXBMnr3+Rzy+yvwg97dsSZbxQGHQgzn9TJgE2eo70Xh0iMrgetxqhRLIFBT7CLlVtFUfIJbYyzk5QmNdU2KxUea2gvLzRNQTeurJqIkqHu1q/8fKVguOFVo1NM07zda0nclNSVoRsprhfQT1/cakqjogOGgwKeUxktFXaAcaN4xaGDpSvBN2ZUKfw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB969295.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f589609-3b17-446e-bf02-08df579842ef
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 15:05:57.8635
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sadaUKtehrQEeJ/iCSaNGR44zU+C82WriPN5HtF0k2E7iBHUqdOtcaxve7KZB+qqjwOjpoiZiYLVaN49i5CFkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF9D56E7727
X-OriginatorOrg: intel.com

On 11/12/2026 10:21AM, Yuanfu Xie wrote:
>
>igb_probe() registers the netdev before igb_ptp_init() runs, and
>igb_ptp_init() registers the PTP clock before initializing tmreg_lock,
>ptp_tx_work and the timecounter.  The PTP character device is created
>inside ptp_clock_register() (posix_clock_register() ->
>cdev_device_add()), so /dev/ptpN is openable before the function
>returns.
>
>Userspace can reach the callbacks while the state behind them is still
>zero: a PTP_SYS_OFFSET ioctl on /dev/ptpN goes to
>igb_ptp_gettimex_82576(), which takes tmreg_lock and calls
>timecounter_cyc2time(), and a transmitting socket with hardware
>timestamping goes to igb_xmit_frame_ring() and calls schedule_work()
>on ptp_tx_work.  On a lockdep build the first is reported as
>"trying to register non-static key" for tmreg_lock, followed by a
>KASAN null-ptr-deref in igb_ptp_gettimex_82576 when the uninitialized
>timecounter is used (tc->cc is NULL).
>
>Move igb_ptp_init() before register_netdev(), and perform all of the
>PTP setup - lock, work items, timestamping config and
>igb_ptp_reset() - before ptp_clock_register().  igb_ptp_reset() then
>runs before the clock is registered, so cancel the overflow work if
>registration fails, preserving the intent of commit b888c510f7b3
>("igb: Avoid starting unnecessary workqueues").  Stop the PTP
>clock when register_netdev() fails.
>
>Found by a static analysis of probe() ordering in network drivers.
>
>The crash seen when a PTP clock read is issued during the window:
>
> BUG: KASAN: null-ptr-deref in igb_ptp_gettimex_82576+0xe0/0x200 [igb]
> Read of size 8 at addr 0000000000000008 by task trigger_ptp/618
> Call Trace:
>  <TASK>
>  igb_ptp_gettimex_82576+0xe0/0x200 [igb]
>  ptp_ioctl+0x18d/0xef0
>  posix_clock_ioctl+0x82/0xd0
>  __x64_sys_ioctl+0xc6/0x110
>  do_syscall_64+0x116/0x5f0
>  </TASK>
>
>Fixes: b888c510f7b3 ("igb: Avoid starting unnecessary workqueues")
>Cc: stable@vger.kernel.org
>Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>---
> drivers/net/ethernet/intel/igb/igb_main.c |  7 +++---
> drivers/net/ethernet/intel/igb/igb_ptp.c  | 26 ++++++++++++-----------
> 2 files changed, 18 insertions(+), 15 deletions(-)
>
>Tested on v7.3 (c03c1a14507d) with KASAN and lockdep, using QEMU's
>e1000_82576 device model and the unmodified driver built from that tree.
>A kprobe widened the ptp_clock_register() return by one second while a
>PTP_SYS_OFFSET ioctl was issued on the appearing /dev/ptpN from the other
>CPU.  Before the patch, 3/3 runs hit "trying to register non-static key"
>followed by a KASAN null-ptr-deref in igb_ptp_gettimex_82576; with the
>patch, the same ioctl returned 0 and no splat was reported (1/1).
>The patch applies to v7.4-rc6 (292ac9b693fa) and checkpatch --strict is
>clean; W=3D1 and default builds add no new warnings.
>
>diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ether=
net/intel/igb/igb_main.c
>index 131df3e09ba1..4302aeb38380 100644
>--- a/drivers/net/ethernet/intel/igb/igb_main.c
>+++ b/drivers/net/ethernet/intel/igb/igb_main.c
>@@ -3535,6 +3535,9 @@ static int igb_probe(struct pci_dev *pdev, const str=
uct pci_device_id *ent)
> 	 */
> 	igb_get_hw_control(adapter);
>=20
>+	/* do hw tstamp init after resetting */
>+	igb_ptp_init(adapter);
>+
> 	strcpy(netdev->name, "eth%d");
> 	err =3D register_netdev(netdev);
> 	if (err)
>@@ -3582,9 +3585,6 @@ static int igb_probe(struct pci_dev *pdev, const str=
uct pci_device_id *ent)
> 	if (hw->dev_spec._82575.mas_capable)
> 		igb_init_mas(adapter);
>=20
>-	/* do hw tstamp init after resetting */
>-	igb_ptp_init(adapter);
>-
> 	dev_info(&pdev->dev, "Intel(R) Gigabit Ethernet Network Connection\n");
> 	/* print bus type/speed/width info, not applicable to i354 */
> 	if (hw->mac.type !=3D e1000_i354) {
>@@ -3656,6 +3656,7 @@ static int igb_probe(struct pci_dev *pdev, const str=
uct pci_device_id *ent)
> 	return 0;
>=20
> err_register:
>+	igb_ptp_stop(adapter);
> 	igb_release_hw_control(adapter);
> 	memset(&adapter->i2c_adap, 0, sizeof(adapter->i2c_adap));
> err_eeprom:
>diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethern=
et/intel/igb/igb_ptp.c
>index 638d8242b66b..85b0df5b71d6 100644
>--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
>+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
>@@ -1378,27 +1378,29 @@ void igb_ptp_init(struct igb_adapter *adapter)
> 		return;
> 	}
>=20
>+	spin_lock_init(&adapter->tmreg_lock);
>+	INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
>+
>+	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
>+		INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
>+				  igb_ptp_overflow_check);
>+
>+	adapter->tstamp_config.rx_filter =3D HWTSTAMP_FILTER_NONE;
>+	adapter->tstamp_config.tx_type =3D HWTSTAMP_TX_OFF;
>+
>+	igb_ptp_reset(adapter);
>+

There may be a problem when the kernel is built without
CONFIG_PTP_1588_CLOCK, which igb allows.

In that case ptp_clock_register is a stub returning NULL. Neither the
IS_ERR nor the "else if" branch is taken, but igb_ptp_reset now runs
before them and queues ptp_overflow_work.
Nothing cancels it, since IGB_PTP_ENABLED is never set and igb_ptp_stop
returns early.

Before this patch igb_ptp_reset was only called from the "else if" branch,
so this is a new use-after-free.

Maybe returning early from igb_ptp_init() when
!IS_ENABLED(CONFIG_PTP_1588_CLOCK) would avoid it?

Thanks,
Milena

> 	adapter->ptp_clock =3D ptp_clock_register(&adapter->ptp_caps,
> 						&adapter->pdev->dev);
> 	if (IS_ERR(adapter->ptp_clock)) {
> 		adapter->ptp_clock =3D NULL;
> 		dev_err(&adapter->pdev->dev, "ptp_clock_register failed\n");
>+		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
>+			cancel_delayed_work_sync(&adapter->ptp_overflow_work);
> 	} else if (adapter->ptp_clock) {
> 		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
> 			 adapter->netdev->name);
> 		adapter->ptp_flags |=3D IGB_PTP_ENABLED;
>-
>-		spin_lock_init(&adapter->tmreg_lock);
>-		INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
>-
>-		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
>-			INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
>-					  igb_ptp_overflow_check);
>-
>-		adapter->tstamp_config.rx_filter =3D HWTSTAMP_FILTER_NONE;
>-		adapter->tstamp_config.tx_type =3D HWTSTAMP_TX_OFF;
>-
>-		igb_ptp_reset(adapter);
> 	}
> }
>=20
>
>
