Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368226;
	b=kHN9aOCBaeXCUYle2Pihj9sERhWCGONrO5kEXm2rNOQn4JkWDPrFDtpXCm+YMXuAALoC
	 lCPANYD9cHQhEXI78ySFLLmYgz2gJXpAF2YloHNA7ktHkf+460GRQBDsn2/LmUxDBXHAM
	 BpQqBBEA38wdvZoeq85sD+fZ7Sz2mfzWYuentD6Tp+mU+uPlOx+cU9lEqOzrA6tYu38xZ
	 83KwTfb90PEDDEoMxbIVTHsTKV4sXkY6WeqwzUxVTBxe4BAdjFZC6GFLNomk3a3mUQIj+
	 CVbcBU4H1Ugv2+3ZU39nvV5O9USH0kA9oHl0xesWwTKAk7Nwe4df3ByYlr3iElVztMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368226;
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
	bh=heuQzYv1LY/HrWh4LXG2Ee5WdflpMcb0JU+5NleaZ44=;
	b=TwPgESoRYXZQ6VVhD130H7S2NXHgXIhJWgEjVuqAt9LhfSI2gM4z8eTSFLE5C98sKH1p
	 7ozH4cVlA+QgqtV52ouKA2sy2+U+l+cprC5j9t3Wz9BR/hpFUK9JyacuHa5a7MzOhuQkf
	 1SnaFTin5XzYFvgWPRsTWca0555i6BQcCT9BCSBKmNGzpBt8caWXU4chCkeJxtG1bEpWa
	 QL1ElZPVCrAvy/2M8xmX1tqgAGaaFWrJ2orgxxKGWTGRR6ekXaGhr/+/5F+k/6rwBRCCW
	 +bB4kZvH7cTmw5MmPch80dVucvwHghZS3ZYP1jPsAFFWIGspH+Ow4UoquLeIirx0zJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KrKjji0d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A33606A691
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A33606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KrKjji0d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797368223; x=1828904223;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=heuQzYv1LY/HrWh4LXG2Ee5WdflpMcb0JU+5NleaZ44=;
  b=KrKjji0dRw8f9OcXNGOFpuL4DgVAv9okUe4FJrzxcQ1LYJkVmgWrqhpN
   JneEb8QwZ4D68B3LLfPf4xmpMkqsEkJh7IKcX+gDb/ap3Nc8yVl8BQmFA
   Ojg+IhUJywkqKNbbbs8eCsi4DzX1R0wd8uSBuAUpbHDHTRaNLPh+ZK4RD
   M5SMNgDKbQqutHyxGRKMguBClNSWO7MiyhgEt9ZgHez7caJ7o7T2DLSCI
   YbqnKyOi3gs26ZTZxN8UaeI6+R7DwXyZhkNX+ygNGCLJnG2NHuctn1WvC
   Uazge3hSJesfmlajxRj/mPgoL//zhxVfqIvLoLu5+0wT/ShD0T5iMr3Wg
   Q==;
X-CSE-ConnectionGUID: 2/v+81upR+27NOTuuS/GuQ==
X-CSE-MsgGUID: VGSnaLRLQgiC8ciDEDrF3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6301072"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6301072"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:57:02 -0800
X-CSE-ConnectionGUID: ilPfv93UQEiE+ElTkvzdDg==
X-CSE-MsgGUID: UeTw/WysSX200IEXpAFdSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="8667715"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:57:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 12:57:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 12:57:01 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.38)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 12:57:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t7TFWDZtG2HkvzsO/UkIadZYhn2SOXfLBRwefZureOpdKDPKIru7ZMz9kjKefT+lHuHxqlK7HS4sIcp8k1h0h1+pj/T9GLVRFCnXvbbc0UgIC/uHdaKUI4ofzQFUuFtPIfFP2ofBXvadnka5jWdl/wjthH8GEcidsMIjmVvSq6DbxaW1gBP2n+1lLTGgphaS23TtgEeDqvy4VGPE7yoGWaZMpoPXIOeWGIT2Dcwjd46mS3YHjoEfyLYfJydva59K9ohmiE2MRIakJg3S7Zhn41n7M+JbJntGKi021v6io9dPVk6mtUpU+P9s/w3OUdUtRqT5JzaZVY5N8eHXWKsjsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=heuQzYv1LY/HrWh4LXG2Ee5WdflpMcb0JU+5NleaZ44=;
 b=UGkSjGIMSWO7o/PAayU8CXtH+XTp6vt6b0OdfMGusiBwbji1HdS3211F5wQ1XhyPc09IyF5ZSUMVBdLtcs4ADbhqR0/NUyusYTXbm2uETq9lG0exmWAbmw2P3qsYrtXHxgmrMVZMHWcJFFb16rDX82matFrQLdiyqkX7wpXVJCDdBSsj+YSaJTyjw1MHjZhvax7CQs1UKO8ck6v9opV29NzN5sFsE9jno85jEk/iHTfwhBRW0QYofaP4hcD9s6ra0i2KK0PUkTuR6ruYCj8gSn1uyxG0nuDeLiC9Gwpoaa4NWpuBVM8GHGC+TvrJrSvXyllL9RnVCa94dYYPFScv1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by SJ0PR11MB4863.namprd11.prod.outlook.com (2603:10b6:a03:2ae::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 20:56:58 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 20:56:58 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala,
 Pranay" <pranay.samala@intel.com>, "Sharma, Swati2"
	<swati2.sharma@intel.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into the
 atomic state
Thread-Topic: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into
 the atomic state
Thread-Index: AQHdiIn9dRVCTl7SEkyMS3pjjR2wS7demoOA
Date: Tue, 15 Dec 2026 20:56:57 +0000
Message-ID: <BL1PR11MB5383A25E05A5E620B4045BD5F45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|SJ0PR11MB4863:EE_
x-ms-office365-filtering-correlation-id: f825cbdb-a528-4cce-e536-08df5aedf560
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|261022075727099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: dNBeWx3Gmg8HT/zmFJLyHxLGOF/jqoXnNjFH6LJmhb/yYNxbuWEsj0H9eKf1KeQ42hm/4H7p3cWB7Uk0fF9mMMY9isDiFeT/3rqdmCAMJE82if7APuAnM7C+M3Zyx/lw4EhsQBL+IsvQyiBiM7/SjmZbBDqW/zkrrfXHWl7lCGMjaKPVk5dOs5iDrHkrMqeDvhxVM9z8lmqOlCF73YlwT2+tJ7DZJ3ZF8ruF6Re6tp+NKs3BOlERpgY4oQVcvIOCnFE+r621j7YanrYLLfBg6yRPr+ZJO0BpykrPS50v0kUFD98eDfOwdD5DBzGq3Fmzc0GIkO+rkTG5xLCWKB5ORe9aEDNCdNHqDXt34guysEwj4d7yuKxZCMH2EWeHYhkN8tyczwdR3Z86WI9X2n05xgPI5j/HtQrx0+C44idXBvrc7mZ3mq32zEwSWQqc8O1K3qPzHiNthG/oTihUWvCrN805rUi9nQemSNp5FCjcsp/OfMk13MUklfEnDxOaCkk2dfafUduUViFgNSThPxWnOsmBthaJdnP+PgV3dDvUeLaeJKYRis2of0U6FoHZMxmJhRRTAv2uFpOlD6yG7BV8wmpVKqXTg0cl/SAAYDYqXdNZKmpY9d575KgeW3FGr/mb0/cMl3e1c2Zm97t2yfzxbMlnlhRg+3PduXHGtjRl0PokUhP9un6q/9Zx8i1PzO6Asn/zktXAdIga8nSAmKj6zTUxl9IXdDArRbV0SykVCHE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5383.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(261022075727099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ersfDvy3GZcvIjSETtIV0Jib4yjoUroNgc7T8ltjM1rrt2ZeAtL/WmiFQM+i?=
 =?us-ascii?Q?ogcZqGRYGDGGWr2vrLc57IHv8ya+Wk+VbAyOyj4H+GraOuY27sf5NPmVVsI6?=
 =?us-ascii?Q?6Ema1UG+pcuNJ9SvXnXyiFOLlI/T060o4jXWCG5Td1eOpAr9oZjTFEcG4VEV?=
 =?us-ascii?Q?zCy+Yh+mK4DG2f8LzUhKrNOxwy5t6gLNk8O0pj7uXsc2bL186XHHO85He0JM?=
 =?us-ascii?Q?SL1enGKBx66W/8IMrtQ8VMi5KYDF0ZKqSQObrjEc0/H+ZoyadY61pBYhA8cS?=
 =?us-ascii?Q?WWUwWYPJTrmTqA1dIQ5M0Oyb0mo4K8OSRAj22hwSZHWuV4Kygye49Fa/0tDf?=
 =?us-ascii?Q?WG0IkPIGJ6zv0NyS1Ka5/tQPiWpSWKB+gtstGc6tf410fLPY+6SwqQLBN9x9?=
 =?us-ascii?Q?fDRrAdl1UTp+z6y+QRSSLDLrnpkHIlCZD9ZwqFYig8GSAjMiwdgS4OmpepGE?=
 =?us-ascii?Q?Zq2LuJ0dzKwvJAZi9Q7hM7yTvZCvng8+dJkfkdNfl/O8/7V6QwvMGx8/KfQq?=
 =?us-ascii?Q?AhpJgRiB4yQLen8lxh60t0Prj2YTa+Ym3t8XJPx3OmOzaXtvndDkf8WxXXw+?=
 =?us-ascii?Q?Ky7AX9Sk3rXvf5Xx5jcFswZnYjsJSy+hik9t0tfXBcS6gUD8QjmqWIC1ekDG?=
 =?us-ascii?Q?OZ0H1i3ElTFIGScyIg8Wc8zn3vWMgWmVSEpn1hEkFrWQG44Rhxd1wlikU+jN?=
 =?us-ascii?Q?POO38zR+0lll2GrsCpjdoXAGg6aLtYzWzsb5G6aMPquc+OW99m/wyF3F15mo?=
 =?us-ascii?Q?lD6QP8GY0+kiMxdZPZ0F81gEo2FJKhxHTUd4zapOH4ZKYGyUbdFMQXf8vWhM?=
 =?us-ascii?Q?11FhF0Rm7q6RWN5RNPKKLbRTzd4K3D1mixVWAAu4FgwOm2nVY+yMczJN4SS/?=
 =?us-ascii?Q?5m3PKpwcVUIAdITlqCxhWp2ln/MWNxn+SL5n4gilas+bMnZeD2wUJs5At2g8?=
 =?us-ascii?Q?EqJxV+q/gFgpE/lmc8VcJEESUmRFX0ZuxH8vSb6BDNFcu0g63TMgr88WlwnP?=
 =?us-ascii?Q?IVKXl06sLcfy/o6ktfL/d0sY5AAy64IR+ACyi2pjq3U/Cwfit1n5uIHZCDLf?=
 =?us-ascii?Q?xoCuaQVAjFlfOWzgTT/ui4bIW9X0KbJjwe9lsebX0PU/jglBRARs67Tzq9q3?=
 =?us-ascii?Q?BjBao17CPGrieur3+nPlJS4BhwP/4/OKL/g+TVSOouyryX72nnY+w4BtiujZ?=
 =?us-ascii?Q?yx5gmkBjF5rE7w//gfSJef9hfgKZIkTGWrGhUAcYNFClxOoOFzif40TcWU94?=
 =?us-ascii?Q?1jfrLYnPuVufQP/CSBE6SQEZ/EMNmiZj7Jf8UgvlYRi9gIa4ZzNU/J2syLGe?=
 =?us-ascii?Q?oRz1XYVFaVeWnShPMS19GcOij1E7lEhGKLcRXF+bv+FNQbuLg8OGYtGrgGoL?=
 =?us-ascii?Q?Tv25rsA11P9NW5DDdJOaz/1StI8jR8gxf+W8oXwuV8N9nElKdkJl0+82Vfzc?=
 =?us-ascii?Q?eBJJIg3JK+WXp/eShc3EZwxSYqSOaUQgq6Z3oPSLAymwUKkG7g7lhKDblJNd?=
 =?us-ascii?Q?bFCV58JJv5YMwu4mV6miiqrwnMJyS0JtDDNdLaX7ePIYDirC5dsZK3LSqrq5?=
 =?us-ascii?Q?yQ558iH4PzfH3/ipHmPRfx25UQiwlBzE0iWYGEzT2/9d9P0sT1dRY4UYjRFG?=
 =?us-ascii?Q?2/bwi/BIfCl12zbdi8+5DobQEl+DJjdcSR8mmHtX4bAsHq0slBf0iSFm+A0E?=
 =?us-ascii?Q?vRQPLHre+PpLx1oZRQI/olUbT7Xb1h9IrpASHVOGawa5x5nmA0Cb/7Y/zT5i?=
 =?us-ascii?Q?108UBhTQOw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: YQSFYb62zARFxSrsEOGgH3eytBEnT2rn5iiNnkD88UNpEvR/Nz4rPpoOM7WHIEDYYdo9UH8a1eJ2Ojw3TbVr9qjRjPirZ2k552HYnRj9wKjZJmdQyiidiRHRpCZpqUyXxQQYmYVC9wLMzhFHing2RceQcWeda75DEFwgi3wrtYZJzyuUENQxx49JAvkwd3KRuihjZ8FrHQMPCHLuathr/UVzF1Ng6aP8GtvxI27uicuWY7/gQBvnpnFJaBRwpLaUFUzEq+jC+mx4A9ADNhvBTbsqNFXJmalFCjmiFpcSp1rqdyjMBUPCO5MBIJoFAmy0GRiJ4hoHiBkORQmsrc7raw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f825cbdb-a528-4cce-e536-08df5aedf560
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 20:56:58.0011
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 21/5XGdsVGdvimXfcxhy1mB9SYQ8as9nWowkCllIOcO7tzVlL1+N9vMbRH8H6+K5J1mQxsMOXxYtbJh4lGd26w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4863
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Sent: Thursday, December 10, 2026 2:43 PM
> To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Cc: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Gil Dekel
> <gildekel@google.com>; Sean Paul <seanpaul@google.com>; Shankar, Uma
> <uma.shankar@intel.com>; Samala, Pranay <pranay.samala@intel.com>;
> Sharma, Swati2 <swati2.sharma@intel.com>; stable@vger.kernel.org
> Subject: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into th=
e atomic
> state
>=20
> intel_plane_copy_uapi_to_hw_state() clears the plane hw state and rebuild=
s the
> color part of it from the colorop states in the atomic state. But a color=
op is only
> added to the state when userspace sets one of its properties, so a commit=
 that
> doesn't touch color (e.g. a plain flip) rebuilds the hw state without the=
 untouched
> colorops and the plane loses its color pipeline.

drm_atomic_add_affected_planes() (modeset) and drm_atomic_helper_duplicate_=
state()
(suspend/resume) also add them. That is why the issue only shows up on non-=
modeset commits.
worth rewording.=20

The impact is also broader than LUT/CTM: on a plain flip the fixed-function=
 CSC state is lost
too (hw.csc_ff_enable is cleared and hw.color_encoding / hw.color_range fal=
l back to the
legacy uapi values), so YUV planes using the fixed-matrix colorop are conve=
rted incorrectly.
Good to mention that in the commit message.

>=20
> Add all of the plane's colorops to the state before rebuilding the hw sta=
te. On
> joiner the colorops belong to the primary pipe's plane, so add those.
>=20
> Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
> Cc: stable@vger.kernel.org # v7.1+

Changes look good to me.
Reviewed-by: Uma Shankar <uma.shankar@intel.com>

> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_plane.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c
> b/drivers/gpu/drm/i915/display/intel_plane.c
> index 4a430d6a0ba9..6e122eaf0b06 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -974,6 +974,7 @@ static int plane_atomic_check(struct intel_atomic_sta=
te
> *state,
>  		intel_atomic_get_old_crtc_state(state, crtc);
>  	struct intel_crtc_state *new_crtc_state =3D
>  		intel_atomic_get_new_crtc_state(state, crtc);
> +	int ret;
>=20
>  	if (new_crtc_state && intel_crtc_is_joiner_secondary(new_crtc_state)) {
>  		struct intel_crtc *primary_crtc =3D
> @@ -994,6 +995,13 @@ static int plane_atomic_check(struct intel_atomic_st=
ate
> *state,
>  					   old_primary_crtc_plane_state,
>  					   new_primary_crtc_plane_state);
>=20
> +	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
> +		ret =3D drm_atomic_add_affected_colorops(&state->base,
> +
> new_primary_crtc_plane_state->uapi.plane);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	intel_plane_copy_uapi_to_hw_state(state,
>  					  new_plane_state,
>  					  new_primary_crtc_plane_state,
> --
> 2.50.1

