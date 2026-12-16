Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797463351;
	b=nKs3tJLPeHK/ZNr0HuyMRLhgRaTw/ceLdWt0Eu8oh0yt4NrSKBlNIpouCU94CCDnU/b8
	 cqF1SE+/QWzNPFdpGSwS71bnIf0dA3cvLRk+9kQ9aDxtdyJHwVdDHexDfM2yarir2DuCP
	 cpHlhALw8Ljl8uKF4V290svYfyXkJ83VqoB59WncxWBjXyiCBT7kwZx+AWKjy58YLe180
	 smJm3+OPcNRtx/GkoCshmasLGT7TuS5SuBgh8a8X/PcGxXZVCC/8WnwzUqr6CVpdT7z8q
	 mnGkTkI91J8FrtdSIbbpQQllAbHunXWXCB+2PuGFh2ioo9ECL9uq/j8dTZRIHJPtZtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463351;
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
	bh=iizQ1PbBedTVmQaak7tgkF8ShwgYloiI1KTUDP8oSU8=;
	b=IYFpc5EA3JmgnG/aIrxiOmr46L5FKbXE8t+kNA2EHPT8UyZ9v9sLuvjMAbELRoeYsKfj
	 v8Q5XxwkZO7G1bHafoG7LIUISgN9hOD8+T0Tiw+DCS0Q522q/tyGYzRNhje9p/AwBvLQn
	 Arg/yUxChdO/UEXRnj39WGWoVnMitPrM/Ut5WktVqfBu4HGvczYvUp5dfUkSjvLQ+RfLT
	 EqzLnqTalkoIM9BUHjvF0ZgdUXY4put7TLJDi7KpKtYJ69H8WtEWwO/3N0uvZAavFq5Lk
	 9eLC7Aue1UKa1qxcvIgG7aSMo8hdBJNOCCSrj8yNQrZNWN6tYeTljQDzY8Dbkm661Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aieeHRPa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA77606A31D;
	Wed, 16 Dec 2026 23:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aieeHRPa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797463350; x=1828999350;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=iizQ1PbBedTVmQaak7tgkF8ShwgYloiI1KTUDP8oSU8=;
  b=aieeHRPa9gIlJDC4oe+gXJaVQFKyRaVuc/uC5tuu+7sGgypIeFd8Ljk2
   /R0W/qpx372gx9hCkfGMIxk/GNOmD7rUaEMs6q+2N/+FtGBx2nx+ltHf1
   F0cCwgHeMAI3HoqlQNRX4lDi+JmNHgzT9r3fhifY26oQE98a1xItWvSVs
   hkfjRrGrpVPMEUYdsWtLxDw5gmzNT5ssHEOu8A69k0qonFJo4ZHglJrHV
   FW+oXcRIDPc/8b8SKp6xMs/3XI/9G9XqbCmKF1K27NhlpLidw0NNUQCKE
   NSK6JpGrWwGgKze+tDNo4MuLD09iuMX7lv4iqTzxQOfGbYhQKLRcFabFK
   g==;
X-CSE-ConnectionGUID: B4M+ITedQnui2+Bw+UB1jQ==
X-CSE-MsgGUID: +sdPEDSWRL2IE4izr4mmiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6497194"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6497194"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:22:29 -0800
X-CSE-ConnectionGUID: +CX0I50DRrGnEZpUzVhBbQ==
X-CSE-MsgGUID: YoK23peDRNCaWnTfBwpJNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18193283"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:22:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:22:28 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 15:22:28 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.8) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:22:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ja0v8OEdnuVSzulHgCzwsFT5SD+CSUWaWH8EzXCXBohayzXNHYXWdb3RObLwEdNHKCIYeRpouj+Ov5x1v8pgwAIVskxWsNzzMoWfjyKDa5akSZEHI+Gg1n7s8E7ke8rXDVOOGLsH2e8uVOKoCC6JQWZxYe20sjf+XQcejs/HgOm/t37r0Q+dec9Qbu07xQlLxv1xUFDC/jJZ4vU9NsWNv+fp/UMIxGfTVaK8txr3PksIXFG0z0NUZMM55QrqqAK/T1txK5JEf1UFPXkRoQ9ubzzX/N/Zqms03rYxsnBmHCfUUSdJGoRCnO3mOBL9gbOTw8wR/QE6mssVJYLZ1DsSbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iizQ1PbBedTVmQaak7tgkF8ShwgYloiI1KTUDP8oSU8=;
 b=VvHhpACh3S5uZVXiat0PFGV4lQWP2RIbHabtqhiZk5BZeKio0TvNLaKyu6A2Rx0I3cxdMIcWe2BoGjSR3z237dOCUlq2+sJrOurVfZOdldZFiMndAKXif/UvaZtcOcLNXqErov9XbvCLJOcSKH7E566k0cdBoHOE1Z+JdCzpBfk59xCF+DrTv8HU4ekwJ1W6m6i3LZLAq2/GbHeZtaj6PvMfBco/MIZghAa8rBnpLege4daLFtZhin4WeaZDWcox7GTXmHQF+lp7EbaZWY6pgMcKT75rwlx9mlzGsoHWtwq8T2XIiKaURcAfWgvlOjPCBvDvu6h5b6o6Pp0Xy3iDfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LV1PR11MB8790.namprd11.prod.outlook.com (2603:10b6:408:2b1::16)
 by CH3PR11MB8362.namprd11.prod.outlook.com (2603:10b6:610:175::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 16 Dec
 2026 23:22:22 +0000
Received: from LV1PR11MB8790.namprd11.prod.outlook.com
 ([fe80::27cb:7a60:19bb:584a]) by LV1PR11MB8790.namprd11.prod.outlook.com
 ([fe80::27cb:7a60:19bb:584a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:22:22 +0000
From: "Nowlin, Alexander" <alexander.nowlin@intel.com>
To: "tkusters@aweta.nl" <tkusters@aweta.nl>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexander Duyck
	<alexander.h.duyck@intel.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net] igb: do not let a VF set other VMOLR bits through its
 frame size
Thread-Topic: [PATCH net] igb: do not let a VF set other VMOLR bits through
 its frame size
Thread-Index: AQHdbCahJaX8jnHuTkOzMMEKPQ2fYbdgkATw
Date: Wed, 16 Dec 2026 23:22:21 +0000
Message-ID: <LV1PR11MB87900A063F38775DB47AC12A905E2@LV1PR11MB8790.namprd11.prod.outlook.com>
References: <20261104-igb-vf-rlpml-v1-1-729621b60eee@aweta.nl>
In-Reply-To: <20261104-igb-vf-rlpml-v1-1-729621b60eee@aweta.nl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV1PR11MB8790:EE_|CH3PR11MB8362:EE_
x-ms-office365-filtering-correlation-id: 816c6efa-da69-408b-1b44-08df5bcb6fb7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|921020|38070700021|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261026140227099003|6133799003|261026121527099003|5023799004|11063799006|13003099007|261021123027099003;
x-microsoft-antispam-message-info: sPNQZP1c6vfvgGKGstk+SNPj//7gqAAIQ8uNTU9UAkBAOvUkn9JCdu1Sya5W1mEYdLwKeSxv7cPxLaD4g1iCYNnZKTMAWAYDvgQPFF/k9HhaBV+vBNitotXFbp8fxsB2ymlin6cPOphIJwpPO0Zf2kAtPQRyK1iya2TkZPbHo6nbes35o9UAEx/6WvExYnQWIpsT22BuV+y1eRJiL4RXwbOKZYUp5R39/JfHP+vc8c+ZKeuoNy4xz8L7DXnSf3ei+IkUxseBEusatxP0vHlpUdxNjiZPdBA9MjECAyXb91EfLNGIqM7st7RXl4YJJ7CXBGfP1e35G5bDAo47CiXKm1GVukPKQaUGPWfo1hNrxHgL11n9snjNg5JgIUX1coevjHZB2K5cOcyrqamyMU9akmBOJy5ITKzBzq6N1sd9r6pjP92VppqjAq6Gf3NNwaSUOZcfLohzDvKvgZFRGsqCo+bf1stkzyrghx2H7LfAe1Wtj0mHyI6TV9eL117su3g34bqmx8F9vdrd6Qq/OY2RPqE0ryy8uhxiMD87k3C/p78G/d0if2ynpE53ZhYz8/V7fOwKwuNmQlJUtn+Mxf+ZerD9dwSUuVHNiy/UAzE8LHm8UY0m28UrUWfXjPJhnI/0f8fqEpnYgkudlpKolrzJ9OQCl2SDMUGxk+hyZgHSYRWQmM+6gh4Edw5ZF39DARTu
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV1PR11MB8790.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(921020)(38070700021)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261026140227099003)(6133799003)(261026121527099003)(5023799004)(11063799006)(13003099007)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cGRCYmt2b1lkK1FMVUd6N3NteU5QSUgrQ3dsZUNSdWhVWkd0RW5HZEhpZy9l?=
 =?utf-8?B?L2xDUDljL1pFU2luazhDR2dyMk9NdGtvbGl4QkJ3WmNTdXdBK3dyRE5XQjZv?=
 =?utf-8?B?MlEvZXc5b21CNVhhTm5aK3pKS2Rma2lKSFFCMkpXcHFheWpYbjM0ZHpRSDNJ?=
 =?utf-8?B?RnZ1ZVYvNC9tTm5mVHc0U3YxQWpXUTk2MVFxRVEybWF6THFGWmpxSlp1RkJv?=
 =?utf-8?B?bHk4YjJuRTI4MXFzSTR4cllyZ0tPZENGQTdiS05rVnRsNHRWWmphb01oWjNj?=
 =?utf-8?B?MDFLWGhqL2ROTHg0cDFjMWpWbldVLzJnNk5MMVZwSDBRdndDS2hZMVNjcFJo?=
 =?utf-8?B?UlhYcWlUSkNqeGkvZFg0UHBTb1dvQktldXNyT1FqV0JIWFdWSDNMbkRhc1gy?=
 =?utf-8?B?YW9IS3lmNjRlVE5yRnYzNTlFMGtEQXl0THVGTDIwLzJSajBTb21PbXZjOGJR?=
 =?utf-8?B?aWRrTUlnWFp2QTFtYzZpY1E1NE9BRXhsSEJYVklmazhtMTNwWC80NUwzWXFt?=
 =?utf-8?B?ZFBRNHl1Nzg0OFJudHdRUHhEOHFySU91anE1dFRPdFVyODlxYnhxOXpDUmxw?=
 =?utf-8?B?MFQ2a2FEMlNLY1cxOVIxUDdBK2lmbTVSZnZjWm5RS2t1TUIzYWZPRW4vV3Yv?=
 =?utf-8?B?T094YW1vNmRSTFd3am0wVGFZcVBZSWdZSDQvaXNQazRxaFRSU3NtRVFEbllm?=
 =?utf-8?B?TGh6TnBUanlQOWlaSFc2ZHNRRUIvOWNmajA3Y1hGdG5pTzg1QWFMVmFiQnJR?=
 =?utf-8?B?dDB6QU5TYVZvU290V3k4THdnMjRETEN1SkVjeHVnVWpFYXVjR3dJekh0Q29P?=
 =?utf-8?B?bmdKYzRhYzFRRDJtWUlzRHFxS2d2K0ZlUHQrbklVdEZucTlsVlc0eXR3V0hL?=
 =?utf-8?B?RkFpYXhWQVJGaEUreUxraUlCOFRwQ0N6bVlUQWVkakl0SnhSTUthL2ZRYXpP?=
 =?utf-8?B?dHpLL1NFS2FUZUhnUXhBbmMwVGU5U2JtWGxZakgzL0ZYL0JCd05IanI3YWtU?=
 =?utf-8?B?c0V1cTYwR2pLVzN0R29xL3h6N0xMYnJ3RXA3QVRicHAweUU5THN4UFkvVGNr?=
 =?utf-8?B?Sm8ralVQMEJQcWllMDFyaWU5OGhnYVliYUUreDBFZ1RSa3BqUlZBWHBGaWJ0?=
 =?utf-8?B?MVdaZG5yNmU5VkMrRWZwc215UzdMNERIeC8yc2tiTDQ4VmdMSThkaHFRZUxz?=
 =?utf-8?B?Ukl6dUNGWVR0UFFobk94SUJhdnBkM3h1cDJqMDkydVZEaFNteHB1NDc0Sk5n?=
 =?utf-8?B?aWdiMSs3aXBVWS9JNDBxSDFseWNua05TVFh0OEp5djJBck9KSFJIbWI5TTN4?=
 =?utf-8?B?by9GR1U3N3NhRURZSkI2NkdPdklzS1FQRTNwb2ZPTFdoa2JUc3FTOUd4Ulcr?=
 =?utf-8?B?Q1haZWlRMTNJN0VXVStFQ1p2VlVVZUdxbGM2SXUvNXpyR2M1dzdROGlxU0hu?=
 =?utf-8?B?SGFKTldTb0loRTVqRnNRRi9QYjBCT1lHL25IQkdud0l2R1FIVTI1c1ZnMVRV?=
 =?utf-8?B?NGRpUmdCaWxZc0ZPTVNZRGpUVms0MlZUNlUvTVNnK2dmNldzQk85TlkrdDE4?=
 =?utf-8?B?cnVad2JDSkpBa0pXVHRLdFJiMUtmM2RFWTdPKzA4YUszdE1pOXUvd0d1Sk1h?=
 =?utf-8?B?ZGszLzVtaDR0WFFmWXljZW5ORVdjbGVsUWViTHdCUmpETndGT1ptT0lmU0NB?=
 =?utf-8?B?cnBsM1RzT0hBb3V0Z3RHS2JXdEVBTW5EUk9EakdDbEN5OTE3ck9Ydmp0Qkli?=
 =?utf-8?B?QVI4b3ZXMU8xTkl1Vm52blRzRjVpU042UWZWSGdJNGhYZ0crSit4YldRTXBl?=
 =?utf-8?B?ZzMyQWxyNk8ySUJVWWROSXMxaUhodk9uUU9OZ292QnBMOUFYeXhCRzJaL3Nu?=
 =?utf-8?B?VU84TGxZN3doRXpGRkpDenNyUnMxdGJ3TlRkKzJBNk1RZEJaTFhDL3BHQ1Fu?=
 =?utf-8?B?NUZ4SjRjdnBFTk9xVWZ1TTJaN1A5bUlKZ1IyUGdYK0Jpa1hhUnpHODR6YzJO?=
 =?utf-8?B?dUx2V3ZrbFcrbk9nQkIvN3pYS3V5YjhXeCtvT1pteXMwVCtoNk54cm1UMnRs?=
 =?utf-8?B?NC90TE9EMUdqc2h2SzJBcVJSWHRKRkNHb3RvWUp2MFlxaFpyOXJDNVJ5bUxV?=
 =?utf-8?B?TmZUS3NTeVhRNTBxR015Y0Z6UXlxMkxhZWZKNlJkQU0vRTA3dnd4SC92ZERp?=
 =?utf-8?B?QWFzaXpnMGh6MWhrREFzVVZINWhtTXNMYVU4V3ptKzNqVE9aejRKZmhSRE9C?=
 =?utf-8?B?WEF0WEhyai96QzZJWkJZWlJmTG8wQXE0U3hUSmIzaUZ3a002dTBFYm50cVdw?=
 =?utf-8?B?bTRIakZudG81TGZDRnBGL0s0QUZTbzdyRUE0ZU93U2pIWTZjNXdRQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: U81h0oxaJVta1UOmDEJO+QAuPpoIAl8moexzMn+yKrmCxEglBwbnbux9YwNdWHuar9rkAq/mfWr+E0oS3Dq4mRyZ5ShLJ7eJk5Zn4WBvjoCanD+kQ7lE/STi5SdK9CgmjX2SeUyHum1xJq9R0jx5nkx7xGuDN7eYXh0JkJd9FjVaMgPL/thsb7iezxuYZGmM4qG6m6IrL5uMLMYAyiyyy9nrS/C9QJtLjlMeVt47BfYcn0EP+VRZfetf9TFSZOgG9Fm68H6krGU+RHNE2Wkd9YusC0wEx8LJQA3tfpmCZx2sHc9JAB71A3P/kHI2O8H6ykygV5SaGJ3dvSAPyqKfHA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV1PR11MB8790.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 816c6efa-da69-408b-1b44-08df5bcb6fb7
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 23:22:22.0553
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wD7HtvYmop5Pf5/iplCdMXBo3blmCjOwFjSG8Nz3b4tUZz5AjqhdIReXWyHU59i8cAQlhPF0C8Kvcz9JrLwuH7zLXCSrnnIXnODOEcpheo8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8362
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBUamVyayBLdXN0ZXJzIHZpYSBC
NCBSZWxheSA8ZGV2bnVsbCt0a3VzdGVycy5hd2V0YS5ubEBrZXJuZWwub3JnPiANCj4gU2VudDog
VHVlc2RheSwgTm92ZW1iZXIgMywgMjAyNiAxMDozNSBQTQ0KPiBUbzogTmd1eWVuLCBBbnRob255
IEwgPGFudGhvbnkubC5uZ3V5ZW5AaW50ZWwuY29tPjsgS2l0c3plbCwgUHJ6ZW15c2xhdyA8cHJ6
ZW15c2xhdy5raXRzemVsQGludGVsLmNvbT47IEFuZHJldyBMdW5uIDxhbmRyZXcrbmV0ZGV2QGx1
bm4uY2g+OyBEYXZpZCBTLiBNaWxsZXIgPGRhdmVtQGRhdmVtbG9mdC5uZXQ+OyBFcmljIER1bWF6
ZXQgPGVkdW1hemV0QGtlcm5lbC5vcmc+OyBKYWt1YiBLaWNpbnNraSA8a3ViYUBrZXJuZWwub3Jn
PjsgUGFvbG8gQWJlbmkgPHBhYmVuaUByZWRoYXQuY29tPjsgQWxleGFuZGVyIER1eWNrIDxhbGV4
YW5kZXIuaC5kdXlja0BpbnRlbC5jb20+DQo+IENjOiBpbnRlbC13aXJlZC1sYW5AbGlzdHMub3N1
b3NsLm9yZzsgbmV0ZGV2QHZnZXIua2VybmVsLm9yZzsgbGludXgta2VybmVsQHZnZXIua2VybmVs
Lm9yZzsgc3RhYmxlQHZnZXIua2VybmVsLm9yZzsgVGplcmsgS3VzdGVycyA8dGt1c3RlcnNAYXdl
dGEubmw+DQo+U3ViamVjdDogW1BBVENIIG5ldF0gaWdiOiBkbyBub3QgbGV0IGEgVkYgc2V0IG90
aGVyIFZNT0xSIGJpdHMgdGhyb3VnaCBpdHMgZnJhbWUgc2l6ZQ0KPiANCj4gRnJvbTogVGplcmsg
S3VzdGVycyA8dGt1c3RlcnNAYXdldGEubmw+DQo+IA0KPiBpZ2Jfc2V0X3ZmX3JscG1sKCkgZ2V0
cyB0aGUgbWF4aW11bSBmcmFtZSBzaXplIGZyb20gdGhlIFZGJ3MgRTEwMDBfVkZfU0VUX0xQRSBt
YWlsYm94IG1lc3NhZ2UgYW5kIHRha2VzIGl0IGFzIGEgc2lnbmVkIGludC4gQSB2YWx1ZSB3aXRo
IGJpdCAzMSBzZXQgaXMgbmVnYXRpdmUsIHNvIGl0IHBhc3NlcyB0aGUgInNpemUgPiBNQVhfSlVN
Qk9fRlJBTUVfU0laRSIgY2xhbXAsIGFuZCBpdCBpcyB0aGVuIE9SZWQgaW50byB0aGUgVkYgcG9v
bCdzIFZNT0xSIHdpdGhvdXQgbWFza2luZy4gSXRzIHVwcGVyIGJpdHMgc2V0IG90aGVyIGJpdHMg
b2YgdGhhdCByZWdpc3Rlciwgc3VjaCBhcyBBVVBFIGFuZCBST1BFLg0KPiANCj4gQSBWRiB3aG9z
ZSBwb3J0IFZMQU4gd2FzIHNldCBieSB0aGUgUEYgaGFzIEFVUEUgY2xlYXJlZCwgc28gdGhhdCBp
dCBvbmx5IHJlY2VpdmVzIGZyYW1lcyB0YWdnZWQgd2l0aCB0aGF0IFZMQU4uIFRocm91Z2ggdGhp
cyBtZXNzYWdlIGl0IGNhbiBzZXQgQVVQRSBhZ2FpbiBhbmQgcmVjZWl2ZSB1bnRhZ2dlZCBmcmFt
ZXMuIEl0IGNhbiBhbHNvIHNldCBST1BFLCBzbyB0aGF0IGl0cyBwb29sIGFjY2VwdHMgdW5pY2Fz
dCBmcmFtZXMgdGhhdCBtYXRjaCB0aGUgVW5pY2FzdCBUYWJsZSBBcnJheTsgd2hpbGUgdGhlIFBG
IGZpbGxzIHRoYXQgdGFibGUsIGluIHByb21pc2N1b3VzIG1vZGUgb3Igd2hlbiBpdCBoYXMgbW9y
ZSB1bmljYXN0IGFkZHJlc3NlcyB0aGFuIHJlY2VpdmUgYWRkcmVzcyByZWdpc3RlcnMsIHRoYXQg
aXMgYWxsIHVuaWNhc3QgPiB0cmFmZmljLg0KPiBpZ2Jfc2V0X3ZmX3Byb21pc2MoKSBkb2VzIG5v
dCBvZmZlciB0aGlzIHRvIFZGcy4NCj4gDQo+IFRha2UgdGhlIHNpemUgYXMgdTMyLCBzbyB0aGF0
IHN1Y2ggdmFsdWVzIGFyZSBjbGFtcGVkIHRvIE1BWF9KVU1CT19GUkFNRV9TSVpFLCB3aGljaCBm
aXRzIGluIHRoZSBSTFBNTCBmaWVsZC4NCj4gDQo+IFRlc3RlZCBvbiBhbiBJMzUwIHdpdGggdHdv
IFZGcyBhbmQga2VybmVsIDcuMy4xLiBWRiAwIGdvdCBwb3J0IFZMQU4gMTAwLCBhbmQgYSB0ZXN0
IGJ1aWxkIG9mIGlnYnZmIHNlbnQgaXRzIGZyYW1lIHNpemUgd2l0aCBiaXRzIDMxLCAyNiBhbmQg
MjQgc2V0LiBCZWZvcmUgdGhpcyBwYXRjaCwgQVVQRSwgUk9QRSBhbmQgU1RSQ1JDIHdlcmUgdGhl
biBzZXQgaW4gdGhhdCBWRiBwb29sJ3MgVk1PTFIgKDB4OGYwMTBiY2UpOyB3aXRoIGl0IHRoZXkg
c3RheSBjbGVhciwgYW5kIHRoZSBzaXplIGlzIGNsYW1wZWQgdG8gOTcyOC4gVGhlIG5vcm1hbCBp
Z2J2ZiBzdGlsbCBzZXRzIGl0cyBzaXplICgzMDIyIGF0IFZGIE1UVQ0KPiAzMDAwKSBhcyBiZWZv
cmUuDQo+IA0KPiBUaGlzIHdhcyBmb3VuZCBieSB0aGUgU2FzaGlrbyBBSSByZXZpZXcgb2YgYW5v
dGhlciBpZ2IgcGF0Y2guDQo+IA0KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwv
MTc5MzcwNDU4MTkwLjQ4ODg1Ni4xNzY5NzUzOTc4OTQzODYzMTg5NkBrZXJuZWwub3JnLw0KPiBG
aXhlczogNGFlMTk2ZGZkNjFkICgiaWdiOiBBZGQgc3VwcG9ydCBmb3IgZW5hYmxpbmcgVkZzIHRv
IFBGIGRyaXZlci4iKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2Zm
LWJ5OiBUamVyayBLdXN0ZXJzIDx0a3VzdGVyc0Bhd2V0YS5ubD4NCj4gLS0tDQo+IFRoZSBTYXNo
aWtvIEFJIHJldmlldyByZXBvcnRlZCB0aGlzIGFzIGEgcHJlLWV4aXN0aW5nIGlzc3VlIG9uIHY0
IG9mIG15IGlnYiBSeCB0aW1lc3RhbXAgc2VyaWVzOg0KPiBodHRwczovL2xvcmUua2VybmVsLm9y
Zy9hbGwvMTc5MzcwNDU4MTkwLjQ4ODg1Ni4xNzY5NzUzOTc4OTQzODYzMTg5NkBrZXJuZWwub3Jn
Lw0KPiANCj4gVGhlIHBhdGNoIGFuZCBpdHMgZGVzY3JpcHRpb24gd2VyZSBwcmVwYXJlZCB3aXRo
IHRoZSBoZWxwIG9mIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQgKENsYXVkZSkuIEkgcmV2aWV3ZWQg
dGhlbSBhbmQgcmFuIHRoZSB0ZXN0IGRlc2NyaWJlZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2Ugb24g
bXkgdGVzdCBiZW5jaC4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2Iv
aWdiX21haW4uYyB8IDMgKystDQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pDQoNClRlc3RlZC1ieTogQWxleGFuZGVyIE5vd2xpbiA8YWxleGFuZGVyLm5v
d2xpbkBpbnRlbC5jb20+DQo=
