Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796246314;
	b=cBFG4GdSXAxKlh5YqdRVrUxoXUFxFFHt0Xvu10LdTMgkQyu91DkqUv2+T/196HzlpTCH
	 pIN1p8v0PG47vMa/rRASsMsmtDqOvpqiRL3fPoB4E6xwujAF72W4auvGge80zBXBl6SwE
	 7CTMwhapA8TrLpA+LoFIF9I1NZBvgen10U/pPBGbJPybgqTcswpsVgBYXZXkuFu4ygfOr
	 jqA7G0b5thOWENSPQ//URD7akM/SAIDnHrSKPjecAG70AkFyMIOBJ80uP87v+W7j/X6eY
	 f9gS8v15c7jCPhWN52R7+R/fZUqNfX/V7faKm/j7/vncrs7q0+lnriiZAK2gjrOy6XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246314;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=Vn8a2/KBuSuGtET87ajnCcb6naXGOfhLJ7wXoHymffw=;
	b=QGr6eFXcf6f6QAxA3DAX7RP4fh6EJRKZ7HENdbSOX89Sz3UcW0DLjHXLmlE5qEdQ/7Xv
	 Uo4hu4AT0w1POqZcmyviBuUAjtNJ5JFn23fK/Zd1sn9ksGf5cuTDmj5kMco55wk7Y3Iez
	 aFo8JZAj3hcgWq1skr51F9crO91laYr5M6Qh39e+CUAuTEcBe+2iV6SyY7F2YJRfekju8
	 9LnNGkfqexO0XLePPt6k9fwn3sBRz4r2AjAZj8X3b6JKHc+3EQBATcFA5HdyroBUNlwgm
	 io7aFd/r/t2EMcPdiGVd8/CVMR8bJxiVqAHw2Aa25DiWA5/8P06o4L1hfPGHJwbWcUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fPwNjoEz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F4B606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fPwNjoEz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796246314; x=1827782314;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=Vn8a2/KBuSuGtET87ajnCcb6naXGOfhLJ7wXoHymffw=;
  b=fPwNjoEzDslt0U4mLCXOKAq900+nNq0pl4/0pK+hINvHo8/GWmUEU2U0
   ifl0VQdICw03//yQHUQUMvJmYfFPQWsRjUPwmmU+hv1C/eTocRTzZFsjV
   n/lZeMM4O6SYj9i+0Bo8iguCnWLUjrtMWk6PxRv8t2FD5gYHtOZaeK7bt
   os2eIEJSEH6vctV48HXBDlJIr++GluKB2PO2++t5oXtEiN45iwZtJekBM
   peXZZ6Qhul+mz7kAPxX8N1WIc4WKUl4FPwVuRM9Xlr1GSFgNxCjSeoKdb
   ZZ7W64Jqa26/rmstWn1XDjtMtJNPhdu1D0gP1wQELEuxgLx5A+eaVG9xU
   g==;
X-CSE-ConnectionGUID: MxPuLsAkQk20rmmpi1AWKQ==
X-CSE-MsgGUID: Hdj8KQIeSui9exOosj644Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5121604"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5121604"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:18:34 -0800
X-CSE-ConnectionGUID: koyEDCEeRjKRrmHtfNnYKA==
X-CSE-MsgGUID: 8MDAfEvlSje4Dug5GwT7sQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13857766"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:18:33 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:18:33 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:18:33 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.23) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:18:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xvQeEJPH3035vo3Y4+dwcmJ7yrr3kGCC5sTb2gFcTVTAhEQfUEgoEarnrJcN/2Tat7Ef8FOOj2e1Ugw+AQe97EtbMhgcOQ9N7NaWrgUaYgFg6DhvH2J9H1b3IxrjK1HDiT9JugyyICoSLTQ0rSRlilduNvtSORFk2+R8jC+VTyDO3BuPceeuX07vy7tK5HsEGO9Biya8vdnDAzr3fteQcQ0ytnSXSOVDuJcp6HCoSBRIj0Xk1mP3E0/6bqOHEYO9rs75Vg3jaNUS1p8k/Ya3eYq85DoqRk1hAQ/uTMp0uTvq0nCoQ3EmTY0hfavicr59hl+RdJV+MueoWvrWX9F1Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vn8a2/KBuSuGtET87ajnCcb6naXGOfhLJ7wXoHymffw=;
 b=DJYc9gFYiK6Fu4t5V4n/8lmh/+uHJJUSmOKonuy9JiB4Snez3oUQcwA8Y6+uOaWDU73Ksq+2YsOWlAl5Fzj1q21ylYlNtMMcnMkFzOGeg2CFlR3mGUhQRvJ0fbArFiD0l5D03Fopm5zijIVxHenMvXt8auSfNlkqHCPuocfhtJKGhOjrjyLz4lAh/A/3OhywHXvo5pZj9wOE/TafBz8SFjfxo63SqYCbZSX2qOl3SFZQMAf5RnqCNbyvMAbwep+HGvzWduWm2RiwawC/nbTRIweipq0CCxaDj8uMRcgBCHJCE1LlMy6bkyS+v1e4Is11TQYDBviMvD7Asu/nCguqlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CY5PR11MB6318.namprd11.prod.outlook.com (2603:10b6:930:3e::5)
 by DS4PPF890B596B9.namprd11.prod.outlook.com (2603:10b6:f:fc02::38) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:18:30 +0000
Received: from CY5PR11MB6318.namprd11.prod.outlook.com
 ([fe80::f4a9:9b9e:f0ee:84e]) by CY5PR11MB6318.namprd11.prod.outlook.com
 ([fe80::f4a9:9b9e:f0ee:84e%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:18:30 +0000
From: "Venkatesh Reddy, Sushma" <sushma.venkatesh.reddy@intel.com>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
CC: "matthew.schwartz@linux.dev" <matthew.schwartz@linux.dev>
Subject: Please backport: x86/fred: Reconstruct the #GP context for rejected
 INT instructions
Thread-Topic: Please backport: x86/fred: Reconstruct the #GP context for
 rejected INT instructions
Thread-Index: Ad2Comkjj7pV150CRr6cp7XN7KAvnA==
Date: Wed, 2 Dec 2026 21:18:30 +0000
Message-ID: <CY5PR11MB6318DBCB7517FD6163621A7BCD4C2@CY5PR11MB6318.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5PR11MB6318:EE_|DS4PPF890B596B9:EE_
x-ms-office365-filtering-correlation-id: f2777aed-50ad-4842-1e45-08df50b9d068
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|38070700021|56012099006|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|10067099003|261009223027099003|11063799006|3023799007;
x-microsoft-antispam-message-info: kyEDJiAFK8pnWF1nNJykcQAe5IEKvcWZLmk8ass8KWrFL8Z/csh1osUIuHardddb3mcl+8b6KBnDlYlc0kk5SomjsKY0WmuL0FJF1YNXVtyGO1ehLGoZU6bnBLZFcLnCRf8dMUR0TcrvJ6WbPux/TzAKLuUqXOsacVIiIZBmnKHl7lV5mXdGl38qAtWg644oERLTViUmMdd79KnIQSzuJ0L6P/ZLmkAR3TwlV44kaeozSKaeNfb1LWXJ4ds2VpI6Dbn121Qxqv1QX4ifzW+0QzYEGu6WbPDmfdVnFjrdLZa5a1clYg4yYnVbF6ZV3S985cWSBV9X0pYtbT+HUBaAHu6KbCmphk6einirB8pDVpOWmPBFQZ5sPkU1CXPGsOIId/WhB6W8SOQ39HJ5jpGd6uuNifS7uFA7SE+egesOLkIyIe1jEVXJIiDLkkXb3vAdab88N/KCcGXOEe/4ROr23EARtMNri554B1a2OhVX+ymCGb0n0WPu72FTwxXadp6KKZW352tVyZ5ldg/CaodAIuh6SuwKlYLRW2SnyRkqIqQViNf03x72D2dGTfucjGW79UUGETfUP0fujxT1nc3TMNFWeKEutEaOKFa4dTIkm+JpRPGnxtTkZnS+1Jg0q+Boal61OSeHb7VHud52Xdfg2oHCL+MucosSaNWi6bFI8bGr0C4aOb3/ujYURuT8Ukm8ugXnTqNGG3EfrFplQpYgj/u3e56EsYog4QMhs85EwVU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR11MB6318.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(38070700021)(56012099006)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1GRsHYmhFojUsSxsUQviJdV1+vG8P5e8iiMLpdDoeIdJ5ayS2CCOUNQXflUY?=
 =?us-ascii?Q?9HENMgLpNl/NE0zi6h3gjfeqkZQDtJNd5K5c1slIj2QdGQlQZWX074BHlgq8?=
 =?us-ascii?Q?sdCgYInWBJUQTPASBvq9FXIw+byp/+DEDSXcimC78CfC3EQ37JyVPDDyjbtN?=
 =?us-ascii?Q?tQXjp3cOyiIbG+I2XRH0cNRYdmPOYyeXdS31Jcu1LqS3yDy+NhkjnkXDSW2i?=
 =?us-ascii?Q?12BY7cQXew/c+got1ggIEU1KN5RMFAOQqehd4nKGz/G81b4l63eY4PcZtQZc?=
 =?us-ascii?Q?kaQUUq72VFTvW7656+0X61m0Hx7H8/eJsY9D8Tld11cx9YLSmu8ouJBDhOke?=
 =?us-ascii?Q?2HOff++DH9HM3UG9s91CyVDvrPgS+G7DcU+U2xKabQKay7+H010rmOUhp8Z4?=
 =?us-ascii?Q?c8u9+Gox5sFt+2K6FpsSbV8otQb4uVr+mq4R9A4zuDQSWwuygnAm7H7KnMYN?=
 =?us-ascii?Q?iPk9umybgno2r5uOVGxKXSaLMKaxZUVB0EFrh2ZnorQr/GgIXqYrK6oOIwWo?=
 =?us-ascii?Q?TrOTm/Skp/eI8RHGK7QMj+QZhvDpZjw8aBtpm+1qbWt+ML8GInXlTXMbURF5?=
 =?us-ascii?Q?tKApiLmdHEBLk8tkn2ITltmBxAClktKGHyjYvIu10buMzb0jq8PEPu2zzzNK?=
 =?us-ascii?Q?f/U0whvwbvZZ0vKNv3giUBoNdy/MPddhM1YCYfMe0xcr3y8JLy/TkjJq+BnW?=
 =?us-ascii?Q?u20kh6lJzqpyvGqfXnZfoK+O9rXjLvEQT3sKcWyN9TTgxdDHH+JfDTuTrbbd?=
 =?us-ascii?Q?uw/e4QyEGD9+UP0jcSI7HLmmTfeOsQ6+ALKAAX3qB5Mf1EdvH6oVSIwA/7vC?=
 =?us-ascii?Q?hK8tSpOT0azXrjTduvhglLzPPCQOCQLQBbti1CnsfdMka4QyGP8fB84vsY+2?=
 =?us-ascii?Q?wnxrSQMIzKwS9/z7LL1rMtSgNmxMYlWmaxm8YNXeUkhi+EE5kJhXRZAqcdlz?=
 =?us-ascii?Q?jhXrLaQVY7jjRbveud40P6deQAHIW3kF6ymObnjzDQyFi8FIkxIA6nw0+UBV?=
 =?us-ascii?Q?/7e9dGriJb9KueYoJZDsVxVEIPb4826/OEk0Kiyz0fgTS/Gq09wWOfuBpoyX?=
 =?us-ascii?Q?RjLIPBS4rGhQx0iSt5wNQ8pP2JeWopfs/2Sp4iDQim8I1gxJBSYaig1NzU1/?=
 =?us-ascii?Q?RB2Q/19HXaRyulP2cRyapyBZsqTtP+hwoA66fXMd4XEaqPTmZpXiYciNz+w6?=
 =?us-ascii?Q?+EmD3v/j5DauV7ZN6zpttz8lGz377f/34ZQkqcoJXFch6oJmu4EKPn6+Vv+j?=
 =?us-ascii?Q?lWxJYKGYVbfxA3dCLS5ruuR9zneqvw5TNCixuWfAPhhxEgWhG6RDBCOOKOU8?=
 =?us-ascii?Q?KFoLyLLT05rtYAN+9/kQYHfmgn8Af+8p3mnXKmqZvuu/+PhYdkvHPcWB8AaE?=
 =?us-ascii?Q?DvquWmXwvoH/QM2OLOIsBGgvDLCke4v2usd2nQtRrSwnxdJGIP/Nhtdf483z?=
 =?us-ascii?Q?TOmZYJAQ/nt+G+oiIB561URigiaZKFp0PYgq+wFSUp0K5XlB1x9gS1x5zaEE?=
 =?us-ascii?Q?xDcH9wBbQLINXo1CBxv/lN9KqUX+++vKtEIdPLckp7LI4+5Y/8jcuguL1amg?=
 =?us-ascii?Q?w5OrE261AuIRiZ0/LkRWuYQgid2eZGgixoegz50Vvn0F7FXEWcnP7QCgigkS?=
 =?us-ascii?Q?IRUulUZGGAsoZ+ta4YUSkCjuBHFRjcONvFzRtuyng5p/JJuAkvK4WhjpHT/L?=
 =?us-ascii?Q?Yo7iQmS4uH1jzIDqLwDmmwRCaYEzqxEmABL2XS/lKFdNwFpDDYQBFpq9mJNw?=
 =?us-ascii?Q?GO8EvpEO59bw1GLO8lKyDb7GBmWOcr4=3D?=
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
X-Exchange-RoutingPolicyChecked: QKGPuyVJb1j7YhTyD1KTQXrV0zhFiH8PQh2lmgUmBTtkE+aNcGbwhdfCEcdDYogYJmcbDke3mMLsgxnTTfIdqBMCQToSM8EMllKEYlXnKa3kQegyyjqFl4+9L844ygK8EF/EjBaE1znpd/FrWgdISw4z9HzG4pgc8uz4x/Ja2JAEjyo47xbCMpg40wPqW3+oyw6gAFTfxEifQPbJsc3WCBrxNmh17RXh862KieMgtfzLWu3M21fMLaIi89vOcaQTf12Xhu2qvgODmiTZqMlflIG/3TAhP61+Lhbwcg6LHZsO1R+9rr0ZxoTTg9yRLaQErW3EgxhBFjf6yxfdye4XsA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6318.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2777aed-50ad-4842-1e45-08df50b9d068
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 21:18:30.5174
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: geBzwhLpNwBIFhsKu67CJi9OqHoBoW8xTUNR6uyxbr3aIxbJUV4rVUS+ne7PoX34eClDbOZ4YBfe6PP7KA+FKCoJyEdigez/LxJEXLYtZbrjg7aNH3kdBtd/UnikhMbU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF890B596B9
X-OriginatorOrg: intel.com

Hi,

Please consider backporting the following upstream commit to 7.1.y and 7.2.=
y:

93f53499d0b945e8ae447f497faf743d60069f61
x86/fred: Reconstruct the #GP context for rejected INT instructions

This fixes a FRED exception-handling regression that affects Wine
applications. Wine relies on the #GP error code and fault IP matching
legacy IDT behavior for INT 0x2d handling. Without this fix, affected
applications can receive an access violation instead of handling the
breakpoint correctly.

The commit contains:
  Fixes: 14619d912b65 ("x86/fred: FRED entry/exit and dispatch code")

The fix is present in v7.3 but does not appear to be in linux-7.1.y
or linux-7.2.y.

Please consider it for:
  linux-7.1.y
  linux-7.2.y

Thank you.

Regards,
Sushma
