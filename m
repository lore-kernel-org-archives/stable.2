Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999018;
	b=qCeA3Qi42ZmJiOHwTdjiQvZbAMSvb+qkc+443Db3OCXowNtVN/2oHN2KUzvtK1jrTj6d
	 KRqgVcYexyaPs9vAlPACarY3MOGHLN8xneztyas0EzqEkkVYRjoIlXYKvlGEPHqt+j+FV
	 +6Uf/I2nHXWSYTqsI0vzHHxqMl6R8ThpdTTedBHu5bkEXpJk0Kxu3Zb2vMVIKeOXVUkM9
	 qu7j48TX+4MGVfyPmBgOgjjtX5FiwyLj/AuDl4m98JPSfEZP44QR8uY7RsUwj1YuXbC7v
	 wI/8XRx2B7ILlz2VV/0kScfOrNArQJlbEJ3N1coDtu+VmT2qnQH2Uf2E1wBgtXh95IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999018;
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
	bh=VfVcnpK8RYANBN82GwLCmi2vY4PdZpY7lK+Hgc28UJM=;
	b=p10D/8E6bfhc41BatuXh2FZEHy3BWfs3CTLAoOjjCHGleZ40oGwInpu8FHfhFk45LjKS
	 Ayju+pWwTy2PuAxDdVuzFaSh95fkAPek9iJ0Gu26wUjQuAKERDv6LWrw0sYx3Pb7EXE6B
	 ifMVsUJJ1qIy/yzPLUl75sNvEj7WSY0mm7ij2jDBk2FoYixsQ1PXceYMyISayJWCuhPpA
	 mawUW7gmxJgx1wqUIr65af04n71ydx1BJd9kCFt4zNRae+eg96rUUQ9gfnbZDav0Lkxix
	 1PnGYU3gcyxHS/V3pFUBnlW55xY7VZTzpMBnTtXm0G21qreZsS2zp/tIM7LGgR3cJ3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mrKL2cDI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCAB606A31D;
	Fri, 11 Dec 2026 14:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mrKL2cDI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796999018; x=1828535018;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=rJK045IsYm/QisWfdCz/u66UAmqRN0G2odsX1jku/Jg=;
  b=mrKL2cDIQYkFTyts4NjdSL6a58dvc7i+S18Wt3IiBUyfgSdgzFeNBGEg
   /+Ll2n2NnOBHS3Z1CCVkWRGDfaowKmxvjf43mRH68KvRfbuOYjy3+cNqU
   M0ZHj9SxmAOQlmr4hYHmY72exnXtnkGwpT9j1hvUUFGkjWqzn/Nmr3CC6
   Lxf1/4A/9reVy+NN2ddlGgoG5dkqZ7jnS6FI26AWq1QMSzDC7QQ2c6baJ
   aVXtlFgggBdDzfkW2B2shA8pfhkFY+l/lw1bAbV5K2jQ09N8LIhjjxzwE
   SmvbBVt+zMfEVOmHzfprUbvR0/lyZbN+AJgqPBbquGdcc5zq4H6KOFVrU
   A==;
X-CSE-ConnectionGUID: mqQGen8LT76kABdhNX788A==
X-CSE-MsgGUID: 58z2zuIxQ8y7t53B5BUOSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105023"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="105023"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:23:34 -0800
X-CSE-ConnectionGUID: KvJ8r50sQga3vhQfoDUu5A==
X-CSE-MsgGUID: 3NutN71WQviHC3I7Q0zXww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15881478"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:23:34 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 06:23:33 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 06:23:33 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 06:23:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UO2+2BkcZQyqL7gogNdg59ObMo4wvkOK9LGgcLqy6Atwa4BtyqoUlJlL5mWyEEavF2XubKQh2LTSPQdNim3EuXy/d04k5w95eY6/+C4lhaxoVIjqU1rZiQxk24qJpgncFxMfg60Anhs/v7epXjqgwnisowbdfQnVFlyqX8lkn+R52hYIqkqDvhTV0lIso/rJVmOp65C73ynfDn/w5Iv+1CYaogACwW4yW3X6rdFk5O7oIQ4RApsJeApOndPHwJzaZ1UQkW2InduuYvgwVgzKTf2ibLi1yWbzIdm1CBj8nTCTyfnmL9zXUViAHLga+JnAE5FfsuFWEaKfqxN766wjBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VfVcnpK8RYANBN82GwLCmi2vY4PdZpY7lK+Hgc28UJM=;
 b=rPDXyPskrkgZY4M9O8YXs1SB3jK5y72CZrU3rEyeHBrWOXHJkaVqi9UYvi02JGbBinHU2RXKjLfoxSNF8QSOyOcNPuXgCSlP6/Tes0l5OeZwAcsG1knJ/npfORs2qwPTEotUEBJkwDNGQU4GMfTa3NSsCJREX/bP02WCGmyoc3P9peJtw9srB5Az2tth84w6adefQFhVTgTiJyQL0QOuKwqe/27Ko3MThRK8mCHmxXfJGkHP2EdIajcyktUGJHAOW6SM4unOBX2wltypN5ulVLymPwP3Zp0xsMvroOcnuCCm3bQeH5ZlF0nwl1WVPY0Zpo/h61twA738bUXb53wU6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA3PR11MB969295.namprd11.prod.outlook.com
 (2603:10b6:806:532::19) by DS0PR11MB8229.namprd11.prod.outlook.com
 (2603:10b6:8:15e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 14:23:26 +0000
Received: from SA3PR11MB969295.namprd11.prod.outlook.com
 ([fe80::53b5:53b9:22ba:c194]) by SA3PR11MB969295.namprd11.prod.outlook.com
 ([fe80::53b5:53b9:22ba:c194%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:23:26 +0000
From: "Olech, Milena" <milena.olech@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "richardcochran@gmail.com"
	<richardcochran@gmail.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net] net: phy: micrel: init PTP state before registering
 the PHC
Thread-Topic: [PATCH net] net: phy: micrel: init PTP state before registering
 the PHC
Thread-Index: AQHdiKdDso9fKTtqZ0imiYpfG+RaDLdX5J4g
Date: Fri, 11 Dec 2026 14:23:26 +0000
Message-ID: <SA3PR11MB9692954A2004BD00A69B1CE29C8E532@SA3PR11MB969295.namprd11.prod.outlook.com>
References: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR11MB969295:EE_|DS0PR11MB8229:EE_
x-ms-office365-filtering-correlation-id: f799055a-962e-4afb-1143-08df579251f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|38070700021|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|10067099003|261022075727099003;
x-microsoft-antispam-message-info: 7OPEdVlQc0oNO7Hp6hDTULXJeohOHUmMRoaMGpG4QpLPUedTOfgZG0LRwROGmZ7Y8MGahUQ0palLq6YOlK7wsWiDb3oDEUaPVi3i7ULZtGe8s1Jp6vJmocFmiMvy9K264rcDikutFulZnYyqgvMFz2D1gicXQfSpw6a1Q76rDAYwbMs099zucNLVPcWL52a13WFQ6qQEOYv6/VjTogVhFIeoClVielHdGdca0CYC2w40DzkYjKqfopmMrDN1ufnyFEGQcUWFs7HMB4lLlLIy7pyxDKjaduk3r4aArK8QExR9xw3l3Zb5WhjxKBaUEPA8hjT28Tuh04g0PiQj7BB3bLDuQZeJMgXZHozr/fXwQM0Weo5YiaErJcHLjtSX5f90oDfDPRuB6rZxa9ztgYTxEbxjmCGTixSBHXmJ+1jnoggPW+MzdpRMPHRfk0CkyeqRzKffE05d418tBc2zl9VOEmDxl8yGeT2QJQg5hQRCWUDRcMpcLyc2A7PMaddfW/LnxCM/9tq65K/ncN9+CRHCqoexq1+3hgk7c9XBjI9zJ8crb8LcvbmnSBSpeIzHN/x9sB7Um6qo11WaGxV7LweHSA7WHOZ8mc3lkbEodnqiy44rgheczHxbOtcRxmqduWRdfCs3RAttDFRz4T4GJoxnASfo2Q+glnf/BdeC3kco2HgNw2wHljeRcsH7WhNo7jeJRY3dkD5iIHkBID7MJOrna6W/40H4Eos+qr/3z0uikW0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB969295.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?LpDlYIF4JK79dvZTGWXeDkhllKGYDkqsJavzWv7OESCGORPtyhOh0QuXiWUI?=
 =?us-ascii?Q?gZZb1Gg5O9tTCnFPRthEHe4iNf7l9By6xWKTxfcumDqrsUwkVn6aAaM5Ng0z?=
 =?us-ascii?Q?6m5X98ZSUUbCivODEs0j/I0uOqL+izBTT0AoNzCb+mQaiILWRX9s0hUC5R86?=
 =?us-ascii?Q?mmF67frI8XOnt5O/KGdAwl9UHQGtMhVO5mtyqhFvMiYYtdc2qGhEvsqFmYhC?=
 =?us-ascii?Q?F6RsbwVnFIlSMRORX4+sqoHdSzOVO1OThiNIWREJaiHVCWPpRtR62w6rBpik?=
 =?us-ascii?Q?HGMWo4dk2FiPf6d5Qj4ktL6J9QYO4FBhwyO0e+Yn7R5+6c8fhrOgW8o7J/Kb?=
 =?us-ascii?Q?E8QWq9i/rLKEoR/01gfn8BqwhePbwVQLyjqvV3aVp5eiPAJHdun1ZefEitaK?=
 =?us-ascii?Q?kOZLh87YBuvWDjIiplqjeMrY6kjtMY3QMM62Yy2Lc1n//4lCIZPFZHRDa+JV?=
 =?us-ascii?Q?Et20QLQrTZMbKLMqAjgIstY3EkgbLdgV6PZOVQ/NX8Lec44ES2VPPnecupIS?=
 =?us-ascii?Q?Mmj7dHAamGqz5jRdvTU+vcO3Cu4+iqwNBme+mZxye0C+V8U3D7+syY4Jre4q?=
 =?us-ascii?Q?fVJLJqFzylyGSZTxSkfUzzpETCTygFl9nbvK7bZGDAQ/7xQ25r82oWqltn63?=
 =?us-ascii?Q?tBbVuGcOTjUD1kY9487/LB5LAloHoj+pH5Bzwb9gMAsNxQimAaU8L0O3PKet?=
 =?us-ascii?Q?wSKbK2tiZQFGf7xfMxmQ0IV3M3VhCjprtQsTpkJtr7FS7eH1AqfOcoWKslsG?=
 =?us-ascii?Q?7Jsxe3S5DX33ucdRBV6HzM8bKjVWfmK1BJuDOailIRa1RNKqt81YrvswOzCX?=
 =?us-ascii?Q?VNjztb1flkIwPUKber3n2hXZ/O2fPb/rQF2SG5Ltrw9tdHSfhEWI5Auk19En?=
 =?us-ascii?Q?V57l8dtg36yNMcuxGTL4uxCQwX8dubFPQVC6rbp+ztRG+DVcD2h7O7/drSdJ?=
 =?us-ascii?Q?/FD7S3QV06H7abvuWVb656kuKpez27BKtKI4lTKYtihKCs8yE2EWSMHrIkK9?=
 =?us-ascii?Q?G2Ym8BMf0lyRC1aG/AgnEtxCkvXVhNJOMnxp9O/1hT1g9bQr3n8Ttt6WHcCJ?=
 =?us-ascii?Q?zQ9q3PNOczsQBl4IXgirQ6YJkICZWZt8aN8FzgTz1gm/9dibzH19NnIlPmLT?=
 =?us-ascii?Q?uO+WrdlRGtDOpa7fd3t0hat95iVAUyQjFkT4C1j4XuEKRDBdWz6UR5H6QDDy?=
 =?us-ascii?Q?PwKef6kYlq/X7kRaoA8Ko3gnSzzcyv0Fwp46HM9e69rjJyPTfhJ9RH6mG4BE?=
 =?us-ascii?Q?K34EJ3mIwujYN02ZJCOLtULzSKlL+l7orwkekp65rPU9uxeSMJD8LGT/agHL?=
 =?us-ascii?Q?bkku/Rf6rspM9lvO7xUfq2TvG4Vrfi0+z7oOWdOEn6okiYwuIWXsYmr9HsMK?=
 =?us-ascii?Q?gIh3/i904Zd4stVx8Uv1EH2EtdkqmWK5PIQczLqLjP/9LtvRCadq/RP4EH4V?=
 =?us-ascii?Q?9lZn1+TcTbLRj13RcLUCSCx1s1Wm3XPEHqhkipeIqXCIHU6WFvTfjVxaRGLt?=
 =?us-ascii?Q?gd1WNcgdBmrlAAorMofMZFZIq/0IH3Pr4wrAAOwCYc5H3UhvP171BNsekVRm?=
 =?us-ascii?Q?gUOJCzFi3ANdYNpMrsLos5WJADr2So6rynrNauVcXoO8ANCGsPx6OLAOCd5M?=
 =?us-ascii?Q?IgfJaDSwxdHoH0WxMcPF2DwFGPZlGTQQnn1CsobVSEm5/oi63yfUQo79exys?=
 =?us-ascii?Q?1JgWunZW9FTF5p2aIuE2+LMXO578r4lXgO0r+UuiP+WacKePqxRj/8m5Ia+2?=
 =?us-ascii?Q?ewt90Fc39Q=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: JyBnht+9VScyeOVWUtCtsYEcixc5SaYgVNj/EIcaM+CxgmXEdi50eVLT9Wk6iQY931KTVW2tqPWFa5nIALQNWFguRb9Gaacd2xKOm6q/UvR6SaIl9ra4u/IFZXj3QAgolHGPRuiqouudtGnp+7c2mmvek9Oa+gkZ2I4F2v3exN+rlfxOCwLCteff+AaC5kjqCLgp/8ppnUugvBEsUxZ5l6js2YHMV1HK30C5H8nPNn3uy0XV3E++86JxtzTPOpGonFHZRdncJ3Z/iONof1YKntmMfme4PJQWR9R7ux7w7+fOrD9Rz8uIuWlVQTN5DhO3/5uXH2cw71ukXvyyfEmZbw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB969295.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f799055a-962e-4afb-1143-08df579251f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 14:23:26.1287
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 65NDkULUIGxHlZ8kd47BbsKUamG0LaZIKavS3bBFUhA4dVdT4WF95cmwvSqFV07Lh2Ix+HFk8z1RJg0oA60GjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8229
X-OriginatorOrg: intel.com

On 10/12/2026 2:06PM, Yuanfu Xie wrote:

>lan8841_probe() publishes the PTP clock with ptp_clock_register() before
>initializing part of the state its callbacks use: ptp_priv->phydev, the
>tx queue, ptp_lock and seconds_lock are only set up after the
>registration returns. ptp_clock_register() makes /dev/ptpN available to
>userspace before it returns, so a clock_gettime() or ioctl() arriving in
>that window reaches lan8841_ptp_gettime64() while ptp_priv->phydev is
>still NULL (ptp_priv comes from a devm_kzalloc in kszphy_probe()) and
>ptp_lock is uninitialized.
>
>Trace from a v7.3 KASAN test kernel with an unmodified micrel module,
>probed on a virtual MDIO bus. A test module held the probe thread for
>2 s right after ptp_clock_register() with a kretprobe and called
>clock_gettime() on the new /dev/ptp1 from userspace in that window:
>
> BUG: KASAN: null-ptr-deref in phy_write_mmd+0x2b/0x80
> Read of size 8 at addr 00000000000004c0 by task trigger/87
> CPU: 1 UID: 0 PID: 87 Comm: trigger Tainted: G        W  O        7.3.0 #=
1 PREEMPT(lazy)
> Call Trace:
>  <TASK>
>  phy_write_mmd+0x2b/0x80
>  lan8841_ptp_gettime64+0x52/0x100 [micrel]
>  pc_clock_gettime+0x99/0xf0
>  __x64_sys_clock_gettime+0xda/0x160
>  do_syscall_64+0x116/0x5f0
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
> Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>
>phy_write_mmd() reads phydev->mdio.bus at offset 0x4c0 of a NULL
>phydev. On a kernel without KASAN the same read is an ordinary
>NULL-pointer dereference; only a KASAN kernel was run.
>
>Move skb_queue_head_init(), the phydev assignment and the two lock
>initializations before the ptp_clock_info copy and ptp_clock_register().
>They need only ptp_priv and phydev, both ready at that point, and need
>no unwinding on failure, so the error paths are unchanged.
>
>The ioctl paths for PTP_EXTTS and PTP_PEROUT additionally read
>ptp_priv->ptp_clock, which this patch does not touch; it is still
>assigned only after ptp_clock_register() returns.
>
>Found by a static analysis of probe() ordering in network drivers.
>
>Fixes: cafc3662ee3fe29a0027e0a947e6c6493cccaf60 ("net: micrel: Add PHC sup=
port for lan8841")
>Cc: stable@vger.kernel.org
>Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>---
> drivers/net/phy/micrel.c | 12 ++++++------
> 1 file changed, 6 insertions(+), 6 deletions(-)
>
>Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
>micrel module built from an unmodified v7.3 source and probed on a
>virtual MDIO bus answering the LAN8841 PHY ID.  A test module held the
>probe thread for 2 s right after ptp_clock_register() with a kretprobe
>and called clock_gettime() on the new /dev/ptp1 from userspace in that
>window, producing the report above in 3/3 runs.  With this patch applied
>the same test gave no report in 1/1 run and clock_gettime() returned
>normally.  checkpatch --strict is clean.  The lan8841_probe() order is
>the same on master b83b037f934ea2bc, where the patch applies.
>
>A reproducer is available privately on request.
>
>diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
>index ac3a12d0e088..4954e702a186 100644
>--- a/drivers/net/phy/micrel.c
>+++ b/drivers/net/phy/micrel.c
>@@ -6071,6 +6071,12 @@ static int lan8841_probe(struct phy_device *phydev)
> 		p->func =3D PTP_PF_NONE;
> 	}
>=20
>+	/* Initialize the SW */
>+	skb_queue_head_init(&ptp_priv->tx_queue);
>+	ptp_priv->phydev =3D phydev;
>+	mutex_init(&ptp_priv->ptp_lock);
>+	spin_lock_init(&ptp_priv->seconds_lock);
>+
> 	ptp_priv->ptp_clock_info =3D lan8841_ptp_clock_info;
> 	ptp_priv->ptp_clock_info.pin_config =3D ptp_priv->pin_config;
> 	ptp_priv->ptp_clock =3D ptp_clock_register(&ptp_priv->ptp_clock_info,
>@@ -6084,12 +6090,6 @@ static int lan8841_probe(struct phy_device *phydev)
> 	if (!ptp_priv->ptp_clock)
> 		return 0;
>=20
>-	/* Initialize the SW */
>-	skb_queue_head_init(&ptp_priv->tx_queue);
>-	ptp_priv->phydev =3D phydev;
>-	mutex_init(&ptp_priv->ptp_lock);
>-	spin_lock_init(&ptp_priv->seconds_lock);
>-
> 	ptp_priv->mii_ts.rxtstamp =3D lan8841_rxtstamp;
> 	ptp_priv->mii_ts.txtstamp =3D lan8814_txtstamp;
> 	ptp_priv->mii_ts.hwtstamp_set =3D lan8841_hwtstamp_set;
>--=20
>2.43.0
>
>

Reviewed-by: Milena Olech <milena.olech@intel.com>

>
