Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240868;
	b=YT6rHadGqU24+jcCwMqubfI3fOM4BYUieMICbY7h5oyv/ksnU4plcBiIEWIfMOX0brGh
	 cunGnE+avF52ZaUJjZbKNYECW3GxuAuX1+gz2KuOyuecdSlpF4F8XKi2p2cKvJXHUU/Sy
	 EDhRyhc+1cZiY6fWLiIL3sZkpXgXGmDeferPkIlFjPwCHlRC/9iEJTvY/TYhB8qnOU5In
	 2zPyOj7Qco++AA8Mh2iBoUTtVNzmBVCovQ+4k3xKCr0VGJt+qprLEQ0q800ImEONqDebD
	 t7ac7TtHv5lmCuvOfcPo7L2OD/4cPLDQaFQ6z7Uiz59od/blbI3ViPIPbFqCivbcRQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240868;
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
	bh=6Z6jbR4xPDmHWL+ctIH8Bf+wsl59G9xNQ24VGd0K1Yc=;
	b=cgS2DYNNq+h6v9ZX944bHiCtsV0GsgVtr/M1VUkqS/k6Jjv7yywwomm2zEtsSrs+CXYW
	 /Au0ju5EbxAo9crvW/sK4dJfqMP6ArwzXFOGcmB75S2ayKuaLLlx9j9mvbJlzEt4CpXhn
	 DsmWTYA/r8G9Ew39d5L5zE8fjV1/A1kEG3z2uoLZ9b34P4pkg+HBdgzGMXtEFLrGJw9Nj
	 qckuweT9O8IbIpfN/Si2/PcIc8GZ4t1qRye3xUMbo/4RxIdGjXca850NbHjcX93tH+0Lh
	 +kqdL4/oJ0XRa1GoQNzSRI6gsBWUMGAYXx7OArpC8jWK325ggIRmn7uzFpPA+5TUeRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bXjfRvAr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BE9606A327;
	Mon, 14 Dec 2026 09:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BE9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bXjfRvAr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797240868; x=1828776868;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6Z6jbR4xPDmHWL+ctIH8Bf+wsl59G9xNQ24VGd0K1Yc=;
  b=bXjfRvArZqWYyJ9BFXJ2I6DKmKqbp2mfmtX10ahlWRdFTjeHMEHjrBOR
   ptEZeS0iytvdO1S2A+vb6jPI+n8Bk8a9kNZQXGT0XZN96LgSOm76GO8YN
   uLFGPVH+wi2NhNJdzC7WqZg+s+Kmtd6Ql1ThiQYwb4KdbJG4PKbzBbAPF
   XZx80i0IdWiAUjAjKRLwMjDlPXVCwpVBL47ZZXXwqUMdaiemoutixTAMH
   PmLEyQhTA3ZXH+sKcYEpGBudVwc5Dkct8Touvx95I0hqZfE19a7xem+BR
   gUpCMcS5ZGmxgkoGEBAuwj0+/FOKEWtHSlJsbtjqpmMzURPcZbeaoL/SB
   w==;
X-CSE-ConnectionGUID: 70RT3FThSDy5r+NIe9Zpvw==
X-CSE-MsgGUID: hrbNad9VTPCVfcU7/WydmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6327532"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6327532"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:34:27 -0800
X-CSE-ConnectionGUID: xUck11J4S3KMQk+9u9XoBQ==
X-CSE-MsgGUID: Q75QykJLTF69vw/IOA4wCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16530724"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:34:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:34:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 01:34:26 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.38) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:34:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=peu+wS0QTYsb2YM4qlbgfnFG8dc3UtyHyJkrQK4JSSGTJIFi7CkigsKZNlMfnExqzDppaNpE7fW6IaQQa6VGv8YSHz6wNYnmFtUz9CtNverQrASFZTM1OezMcUbGlyfGPCHtjFieXUIdlvcXoJLGYh5ww40mouEnLemtEH+IC18i+sydbV5J2wv0uylcRIuVGwA372BeIGy1TCsq2l5MwNLAjwdTebNpTPgH9Jl2GA63WFqUGJZxgOYZh3TEM6ICNyZDunBFmc0mn4zFZuW2FDSDRq96M/rspAjGN402z3gk0EffmLm3XFBsLmGTBXORWOy84ySEgbzxt0IVZSTGFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Z6jbR4xPDmHWL+ctIH8Bf+wsl59G9xNQ24VGd0K1Yc=;
 b=X+TGM7/Ulw62ufvkh+/kTK9l6RHGrwME8XKoPId6UtGqJpOk4gm8VHXVZMTKog3JvusjNpPuMHM7sDkfUK+I4x6hCqL0+PHeprQwPBWieqeIMo/9nfeoD+4h0mh/n/RBPtiMfUtQka7Sa4sVeQSdfYz7nxt5E8h4POpQJAiuttCw7egkCuTXoBDj8R6Wf3i3XeXLSRWZo525+HK4w1rzQTF/ihahWIYOFfqp6HVynFpXgQV8AECg9AVAQNhRWGhKx73uBA3qrA8yRW31pHQ6pQ+eIk6N2LxKvQOiHx8V8tjNcpcXD3PWg6cqJH6SDhY6eMc2KpJ4Z+1KQSJTmQkn+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ1PR11MB6153.namprd11.prod.outlook.com (2603:10b6:a03:488::18)
 by DS6PR11MB857830.namprd11.prod.outlook.com (2603:10b6:8:4c5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 09:19:18 +0000
Received: from SJ1PR11MB6153.namprd11.prod.outlook.com
 ([fe80::d6e0:baf2:d31d:c812]) by SJ1PR11MB6153.namprd11.prod.outlook.com
 ([fe80::d6e0:baf2:d31d:c812%2]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 09:19:18 +0000
From: "Li, Fei1" <fei1.li@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Shuo Liu
	<shuo.a.liu@intel.com>
Subject: RE: [PATCH] virt: acrn: set up the ioreq handler before /dev/acrn_hsm
Thread-Topic: [PATCH] virt: acrn: set up the ioreq handler before
 /dev/acrn_hsm
Thread-Index: AQHdiCZjIug0iVcFVkGz6S+skyH+l7dcRYuQ
Date: Mon, 14 Dec 2026 09:19:17 +0000
Message-ID: <SJ1PR11MB6153B209EB0C8721D61DBFACBF502@SJ1PR11MB6153.namprd11.prod.outlook.com>
References: <20261209214304.1045803-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261209214304.1045803-1-yuanfuxie@stu.pku.edu.cn>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ1PR11MB6153:EE_|DS6PR11MB857830:EE_
x-ms-office365-filtering-correlation-id: df3044f9-f18f-4eff-f56e-08df59c35473
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009221227099003|261009220027099003|261009223327099003|261009221727099003|261009223027099003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info: YoV8rTj7qyKZFfT5KykWyyAM1f4ZsVYiontQjAF/4Y8B2JkV0daFJfbzYn0Z3T+qHR3Q5M2oyku/v6m9o2RxqOy7E9EWyKxjFHOxiPFZg+tDuagBB2qnclw9A48YtyS1dv2592Sj6Qd2PJI/s3mrmdca4Y4t3ZeicIZKD5cuv8lczFeqfuyH+uKwOcUSZTFoVUy+5F5/gGwFDNaPHu7gEVHE4xVOro4q45tS0AiaSoueTvv42S+Og8dus6v1B64aB/ueMCM+9BDItqk0jiQ9dk21gsFNmav82FE3ke4TvNnHKm3HmI05kgYeB2NYraICWU3AVsiy/Am5zyG/WKPK6s4fXfjeq2IvaEe1qS18camFDwyiM4co75vKGmQgKEq2kPOKMUR7yKdZYfJAfSXnArtOUkpHEWkYPXtPT7vIFGfohbVCCiSdPO685E5woTSfLvTXXoA7nugVJRCL/qM3EO2PZSB2q57K380hNeULX7GhhvoOiME6HdEMOsiE2QHjBeJyluYHNjodHyg1PU2RROdaLjL2EXEGQYOdIWFQgmopikzGJyYNldH+nNd+Ks4zEVPR4cXmFL7v/Q80lgZEIsr+aH6GdwxHQgve1YyG1jAgowq1teb4/LUaGZrTmdFSr3nRhHmBL/klWONrWF3A0qoQn3QB59YtY8Jt1ZsPjfScHqfkdFN5j/4ucSld5uQYYLtV5zpI1ai26Wg6L03RXvBHmAxwfKJWs+fWWNAMaFo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ1PR11MB6153.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009221227099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?C2WkCC6IVhpcE8fBngs+WEu2ZBc/i6p/FK0gVwU+3PBqVgOb36fNKw4GGzK0?=
 =?us-ascii?Q?KYDg/M4j8gEp9uN2UmZgAuydFETeW4N+3xQ4TXDrVe/cHK7GGoxYui4XLSIM?=
 =?us-ascii?Q?XTcFelVnE8yZl+CIX6rLP7I35WpfpnILsS3ZCJuue4DMrp4izfIi2O4wFqez?=
 =?us-ascii?Q?A+PaiiShYsa/mLkZ8kpRnCDTklRJjBCnJkReLI39RUCm7JzQPQhR5oaV61B4?=
 =?us-ascii?Q?wseDjzFgpzxfmP/5+Ndiu3KpEgCetKl0IsoNZjMFld8tDbqebt22pFVr77XJ?=
 =?us-ascii?Q?z/sdUp3tgb6SA79d02FR0TYRgcS3ae2DIKgz0PpPDx/Hi7SWNCuFxdtVI8lE?=
 =?us-ascii?Q?tBWtURAwxDHHLf+5gF2LxCnmyMepm1mpun2hC+6kf8AAdOWpnqHQ061vxuIw?=
 =?us-ascii?Q?O001cX1DrT8R95hxO7FCvt1qkTJkA9H18x7aUkPrd4Y6D//fBj7KkfvxZXCa?=
 =?us-ascii?Q?OO9cKBcXCQeFQ5tEFAvZHfIXo3i7E9KBszr866h8Y+UqoUXHJvJET/M1ChXV?=
 =?us-ascii?Q?0wFwVlAej/ZXbWrEAcug+VepMZNpr/GwxMBhcTuyGoKtRFy81w330e85BLDh?=
 =?us-ascii?Q?aVwfB0Qj0CVMj2DDTg7xozgYnEXqg06f6jKFVoAt068/blphN8Qtcc2sCCu7?=
 =?us-ascii?Q?5gX4vHWMdz0yKgRO6Ph4rYItcdoDDH0b59BaKGJ1HnV/pM/08dFZt/QQAhC6?=
 =?us-ascii?Q?UOUjKzOEI/xOyK2Si3smnaas1i0r6gESOskbvAon3CTo87Wa8xZ18qaPB+aF?=
 =?us-ascii?Q?ELFdFzxPyloLrlRlb/K5D2GjT8SfDzd0N23cenK33T7UxqW1GPT2gGEKzoe5?=
 =?us-ascii?Q?vfp2AiATZ9fR7pWCd9JX9/GAB5YWv2co7IT8F2por34G2nhm7eTKCMOJZ5m2?=
 =?us-ascii?Q?pda2qeXBYCGu3UqWhuivY3/Pq7d2fkJ76aKtDv8AGEVZe75NuzRWVfkGKRjS?=
 =?us-ascii?Q?tDbuXAsT0fJCYMrsm0dxjVnyhLYMRJHkXMnFBRlbhf7xYYuM+eyUdjsPn+/v?=
 =?us-ascii?Q?ug7BYkNJ7BYrJ+rifEhFV9pwGq3OgECaucqzqcaKRoovfikTrHnGenyKPf21?=
 =?us-ascii?Q?Kavro4tQvtvoprimyoC2zb4idQY+dbQlYKoTyVPcAoW7GQuUq8pi0Uro7clZ?=
 =?us-ascii?Q?0t8P8Dd1hk1gIx30hb/N7mmnos3lROFYbqNxke/QrLw58K4VX8njk2yPo4KT?=
 =?us-ascii?Q?Dfj4oHN6ZL01JSnWxGoxoxhe7WjY02onLHzL5eindaLTyf1Bk3ZDoHb+USU3?=
 =?us-ascii?Q?W2erN9fYRQjSbvZvHlNphYFsPoX6u7UuJweGDHKaFi0gSt1akg11f5OmZDlB?=
 =?us-ascii?Q?E6DSDeZ+YCU/z5fzTvRwB1plx2XNKD6JHyXra2vjQqkWkg/FjAnfjfZLYeMc?=
 =?us-ascii?Q?N1xKy8tZQeuvP2NSk9Zor5oH75B7wEUbIGtW5XaAP0hSvRHHBSI2wab/MMdw?=
 =?us-ascii?Q?LDMXIo0jEiaBikEDsjuURcpphvltTuNQDFi7hwqZrYlQV2IvSnLkJOCPnB1Y?=
 =?us-ascii?Q?yi5VoL+mSlIoTpXra9uwJLCZr3ZXDCICf1jlzSwgv9v4Jq1xzQ+qzhKPWKEa?=
 =?us-ascii?Q?PSs9+hvB1DjLjFsJTTZWnfb45eObMfR9M6wghFaqhQqBecn8Wrc1nOqFn0Am?=
 =?us-ascii?Q?4ECxUhy1+6HexEK/cOBwGKuhmFzwIpcDWscimxwx4TFy+W1sJ3+eN3CWUxxv?=
 =?us-ascii?Q?9nMdPuUQqQpqADmkNCR0sLzzFZIvAxaxDy6LT9Op65Bih+7b?=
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
X-Exchange-RoutingPolicyChecked: LpGoJ1spswaCAr7mvFhtJ38It0sH9Q8jGhVeYm7Z25K86eT+dOUdtKYCa5h9ySvGBszeJ2y+YIeRIHYDkSShMYMSXu5Y9XnAgR8feK6pmlJCMIMKrP2OqeemziKX6mKQje0pCZqfJ910RE22Fjk399Qjh+AVLV7KwOtuO5OxO8mPB/2r7Heas4UBN0vHbT9n4j6+Scp5pRGZWOtHN6GxNEwEM8EYf3Z4B0GqOUCpkheQ3dy9hocroe1aLCweUg/kW7yg5Gtcho8fznjzn+mUkzYVntGEnfymLQ6wPgd6GWmLQpQzlWjU+ULTfGw4jT86axsoAnloYbB+IWNiaKX5hg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ1PR11MB6153.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df3044f9-f18f-4eff-f56e-08df59c35473
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:19:17.9877
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9kqcSMTyPr1L16LRpoXWZOEJPF04Gkg2yAp7gdshdf5rZJWbMGwBD260Iqb3TTw7pZRrRhofiQTLjDUNd8U1sQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB857830
X-OriginatorOrg: intel.com

> -----Original Message-----
> From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Sent: Thursday, December 10, 2026 5:43 AM
> To: Li, Fei1 <fei1.li@intel.com>
> Cc: linux-kernel@vger.kernel.org; stable@vger.kernel.org; Shuo Liu
> <shuo.a.liu@intel.com>
> Subject: [PATCH] virt: acrn: set up the ioreq handler before /dev/acrn_hs=
m
>=20

Hi Yuanfu,

> hsm_init() publishes /dev/acrn_hsm with misc_register() and only then cal=
ls
> acrn_ioreq_intr_setup(), which registers the hypervisor upcall handler
> (acrn_setup_intr_handler()) and allocates the ioreq_wq workqueue.  ioreq_=
wq
> is a file-scope static in drivers/virt/acrn/ioreq.c and stays NULL in bet=
ween.
>=20
> Once misc_register() has added the device, a process on another CPU can o=
pen
> /dev/acrn_hsm and run the ioctl sequence ACRN_IOCTL_CREATE_VM,
> ACRN_IOCTL_CREATE_IOREQ_CLIENT, ACRN_IOCTL_DESTROY_IOREQ_CLIENT
> while
> hsm_init() is still between the two calls.
> ACRN_IOCTL_DESTROY_IOREQ_CLIENT reaches ioreq_pause(), which calls
> drain_workqueue(ioreq_wq); with ioreq_wq still NULL, mutex_lock(&wq-
> >mutex) dereferences the NULL workqueue and oopses, killing the task that
> called the ioctl.
>=20
> Trace from the v7.3 KASAN test kernel with an unmodified acrn module; a t=
est
> module holds hsm_init() for 2 s right after misc_register() and fakes the
> hypercall returns, so a program on a second CPU can run the ioctl sequenc=
e
> inside the window:
>=20
>   BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
>   Read of size 8 at addr 0000000000000078 by task repro/81
>   CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #=
1
>   Call Trace:
>    <TASK>
>    __mutex_lock+0x109/0x1500
>    drain_workqueue+0x28/0x1c0
>    acrn_ioreq_client_destroy+0x38/0x260 [acrn]
>    acrn_dev_ioctl+0x9b9/0xed0 [acrn]
>    __x64_sys_ioctl+0xc6/0x110
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>   BUG: kernel NULL pointer dereference, address: 0000000000000078
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>=20
> 0x78 is &wq->mutex + 0x58 with wq =3D=3D NULL: the mutex_lock() at the to=
p of
> drain_workqueue().  On a kernel without KASAN the same call faults and th=
e
> ioctl task is killed by the oops.
>=20
> Move acrn_ioreq_intr_setup() before misc_register() so the upcall handler=
 and
> the workqueue exist before the device node appears.  The failure paths st=
ay
> correct: when the workqueue allocation fails,
> acrn_ioreq_intr_setup() releases the upcall handler itself, and a failing
> misc_register() now rolls both back through acrn_ioreq_intr_remove(), who=
se
> destroy_workqueue() is skipped while ioreq_wq is NULL.

If control reaches misc_register(), acrn_ioreq_intr_setup() has already
returned 0, so ioreq_wq is non-NULL here and destroy_workqueue() is not
skipped.

>=20
> Fixes: 72f293de3ff4 ("virt: acrn: Introduce I/O request management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/virt/acrn/hsm.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>=20
> Tested in a QEMU/KVM guest on a v7.3 test kernel with KASAN and lockdep,
> with the acrn module built from the unmodified v7.3 sources (the two
> hypervisor upcall helpers the guest kernel does not provide are supplied
> verbatim from arch/x86/kernel/cpu/acrn.c, since CONFIG_ACRN_GUEST is off)=
.
> A test module holds hsm_init() for 2 s right after misc_register() and fa=
kes the
> hypercall returns, so a program on a second CPU can run the open/ioctl
> sequence inside the window: the report above came out in
> 3/3 runs with the unmodified module.  With this patch applied the same te=
st
> gave no report in 1/1 run and the test program exited normally.
> The module builds with no warnings before and after the patch (extra kbui=
ld
> warnings enabled); checkpatch --strict is clean.  The hsm_init() order is=
 the
> same on master b83b037f934e, where the patch applies.
>=20
> A reproducer is available privately on request.
>=20
> diff --git a/drivers/virt/acrn/hsm.c b/drivers/virt/acrn/hsm.c index
> 0c0a5504fc4e..e48131c237bf 100644
> --- a/drivers/virt/acrn/hsm.c
> +++ b/drivers/virt/acrn/hsm.c
> @@ -511,16 +511,16 @@ static int __init hsm_init(void)
>  	if (!(cpuid_eax(ACRN_CPUID_FEATURES) &
> ACRN_FEATURE_PRIVILEGED_VM))
>  		return -EPERM;
>=20
> -	ret =3D misc_register(&acrn_dev);
> +	ret =3D acrn_ioreq_intr_setup();
>  	if (ret) {
> -		pr_err("Create misc dev failed!\n");
> +		pr_err("Setup I/O request handler failed!\n");
>  		return ret;
>  	}
>=20
> -	ret =3D acrn_ioreq_intr_setup();
> +	ret =3D misc_register(&acrn_dev);

acrn_ioreq_intr_setup() logs workqueue allocation failure via
dev_err(acrn_dev.this_device, ...), while acrn_dev.this_device is still
NULL before misc_register(&acrn_dev).

Also, acrn_ioreq_intr_setup() and acrn_ioreq_intr_remove() have the same
publish-before-init / destroy-before-unpublish issue internally:
ioreq_intr_handler() unconditionally calls queue_work(ioreq_wq,
&ioreq_work), yet setup installs the handler before allocating ioreq_wq,
and remove destroys ioreq_wq before clearing the handler (leaving
ioreq_wq as a dangling pointer).

>  	if (ret) {
> -		pr_err("Setup I/O request handler failed!\n");
> -		misc_deregister(&acrn_dev);
> +		pr_err("Create misc dev failed!\n");
> +		acrn_ioreq_intr_remove();
>  		return ret;
>  	}
>  	return 0;

With hsm_init() flipped to setup -> misc_register(), hsm_exit() is now
left in asymmetric FIFO order (acrn_ioreq_intr_remove() before
misc_deregister()).

Thanks.

> --
> 2.43.0

