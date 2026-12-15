Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367697;
	b=j2cwX0kfRhUjcGx3AkBOht7rCeqHhZ9VTCj5ZyvHSzNfgZUnUAdVnATyGnAsSMiKd2gL
	 vvzoi8dgUnDdZZynKPAnPsMiY5ff6IhrCf+zdecZ0atKOrTAes4q3vN6OhWXf7aAgz183
	 szqjCdzSDW1y0IyPKt+VcyQTKoFIGKZTLpS6DdlmYsLMnyRtQV7vs6nLPrV4Bw1ZeMf26
	 FDsW6OPmINh+0wQ4XtYj6t0wuJuSG5Lyr5t7vfAMGflT9sXr5IHLMjib5dEsy3vc2vF1U
	 JeN1SbV6WwXG1mdhEuV0fh++TG8Bc5aCYLWdM9tIyfXW6TwpklAsDA6Taxo3RyJICtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367697;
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
	bh=HasmJl3GKxFKAx8CGXD41YNgMGRm2V1EusHf+glztQo=;
	b=ktnWXZfn5j4BsVuNbooAJz9wZYXlaxhzGVjECwf8hPttsaWovrsNiWeF91WITHEsJrkm
	 tUr4nyFmp6JF99CRwmMWWbjgIye/OCe6iuWX4rIxQhO4cpdq0caDzOh5En5bqXTGojsGB
	 Yb/11FepFO9Z1Qg86H0OK3mpfIPmZmlTSK9E+PwNT/XNbxPr/xEA2A8AbJAKfe6rV7kMW
	 1IXTnEgWs9nnNQpQom2y3leMG1gI0njaySvT5EHvBIjMYsOavUyYVQ+reQoz72phs4yPo
	 /NQLFLJpxtR7D5vE/UmzhXQpVlTRhEp3DiuwrT64yp0wTgN0bWcOFsoJ+GpM4o87N5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f922YanR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA22A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA22A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f922YanR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797367696; x=1828903696;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HasmJl3GKxFKAx8CGXD41YNgMGRm2V1EusHf+glztQo=;
  b=f922YanREbVZmnl3n33Vr36gT12RC2zGJwqKSlaSpUqxZbF0vj6eOO0H
   AjXB85suZgeLtGMBICWp3E13XmSKVoAGWmL9caUuH6l6Qp6Ovf3XUIeYX
   Dx6jTR2VRsM09GwiccyW6vH3ScG27xM8LPyz0XBzzWOogqe98m5cQEtAv
   nuFMaqFSJ5T8wNE77kqmlN8iFhZBPJP9+1rWsRZMBH7CckGhs3ZzAVZfW
   OlXjRQuR8nYIO4m43npHkDsLuTLlefG49DmecG8moNMZ/v5nMEmFOgCRv
   riCGckw11qZMI7X4HR+QkvzgZcZHQmy4D7Egag6DRvZBIYZl2Fz4/4TAl
   Q==;
X-CSE-ConnectionGUID: eQHP075OS8WqJRxwdwHILA==
X-CSE-MsgGUID: pwhCaHmfQb20QJlg/6ZZHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6299867"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6299867"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:48:14 -0800
X-CSE-ConnectionGUID: Sn8ykeViTDuYkXezB/C/lg==
X-CSE-MsgGUID: t7IP1lpJTV6t/s7Ki8mecQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16897529"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:48:15 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 12:48:14 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 12:48:14 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.39) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 12:48:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ytgcDbECgdLyJNc9C/xwFIY/fxWMXLSA+z0f/r1OhmH4YfDXxTf68+h7GpYkVSfV4u/HIiz59LtEbOgOrV5QhQj2sjhc0uOy6kUM4AaX/Cl7xpXKR3rMSIgFgUg74926TNy175pIJrDsFQQygQ69zw6OjHbXkAG6t39Rvd+lanYZaVeWbNSO37aGcl18A3iG+lNpnF1YyRGdJuLIpDPrV3QCEl2p96m292cFaMC533UNKwFhsJkm73t/jgzxQD2yhRFU1Jf9WB5ebZqz2xod7Emt4iwCP6IukCbu1FS7MqPsKFjeVqXSDicjjE086D+j8IGN5fteTBlNcWn6cl++hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HasmJl3GKxFKAx8CGXD41YNgMGRm2V1EusHf+glztQo=;
 b=cAZYwUlYEtV72RiZKPdG2mrqCxKO08O1fDcnPYMa/LaSFmOTku8z7yC05Mdoh7Nxv4l2c9/6J1jTx+9403m8ZAYzAJm4D1oRXP1kad0Ba5xg4aZwWKTQqX796k2czsfBXimzzGBppBstg27IW7OlgYQLT3jf4S7TqY7pMoBukjPVJK7IiEvbY1qBPKTkcxlQPe3v/L4EkMFobm1v3LYUfFjWK2dvB4QWhxCsr43bjIN8Bb+R+4Cq4V//LOaZbvPl523RzTq4NcjOaNUuN6U5y0P/Oz1O2C6rEZCx7RRCPGu0Qmxnjt2+j5PRLvqWgIQ+dRgV+It1Jw/lzKk49TeiAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by PH8PR11MB9975.namprd11.prod.outlook.com (2603:10b6:510:3d1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 20:48:12 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 20:48:10 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala,
 Pranay" <pranay.samala@intel.com>, "Sharma, Swati2"
	<swati2.sharma@intel.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on crtc
 state duplication
Thread-Topic: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on crtc
 state duplication
Thread-Index: AQHdiIn7m9N83jiVXkiPqr9cGbEL2LdemD0Q
Date: Tue, 15 Dec 2026 20:48:10 +0000
Message-ID: <BL1PR11MB538320B5F44A7B1896B4687FF45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|PH8PR11MB9975:EE_
x-ms-office365-filtering-correlation-id: 22dc351b-ac5b-4b4c-39a2-08df5aecbb01
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|11063799006|56012099006|4143699003|38070700021|18002099003|22082099003|261026140227099003|261028144727099003|261009223027099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: 4gm0kO1p1Yd0oB5gwgQVGjQC8LyjAQgrn0CSwUgwR3qCRGB3+WB7nkIcpXEwXMfvDC5RuMoMSnz9wV57YfjYViJYmkuNur33LCPGwDSKSI72U6bY3iCKWR8Gl1EbQnZVJblY/xpZT8nGVW4yG8y2HWameH4dg08avl7Zs3kUhP4COzdfcN+3EsCBk0Jju+Yh80b+umVXYjmF/HDcrr0/6MI4RmouS2z6wAts/a0L/mXo2xNhoCWV1NlXEngJfe4KdzGOt7fhX3bzfX/nT+rVcaZG2ucm6qFWOv3UGVaEtpOuflCztnAlVkEJaaqTdhm3kRKtku8rgildsBYLQAm7RTl7iMvZG5Oh7ZyIVJiiwQk0529pguaUbCFXxPsliIq1BI94GAd2QMQa6ZXFFdOYTM7t8RR3Vtqto+C77em+RwSQ50sx09f4KwSUtLR6K1vz+JwGPTgo5vhaFP2D8EJiFOxD7YlnmNN1ALN9rJJpAF0bu6LhWRosLdtjVvpnjg5sPL7mHwt+E3w8AVvi5Mz6buzsJtSVsLh1z45LAEG9R36L16HEDTA1QV6paaWdzQYynT/1vfVGm3cX9jqCTytQT5rEdGCQKTjvsgOKKHruwqysDGel8qj7zfGn4p/8+7Suzd7x2Bufnkll9TOUp4urs+mQ/5O77sudc8zsjmDksOU5mU8IQbsMiMRq2pPTcJ7FJxGhYYjaFZVUotEJOO4mLq1+eVKuHIrpoO0XWN+pbr8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5383.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261009223027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?J34fP2mzFQMLFjfAJ5oj5JkTglyP8DFxxxNRVLzsm468rLhVO3whU6caQCfA?=
 =?us-ascii?Q?B0Y7sgXOEJVgGEcYcAeqfBUDKf06UlPK/Ra0kOehuHExCT/hefPvjZf78y5s?=
 =?us-ascii?Q?kFtyLv3/BQ09qI7hPZFdioaPLzZNoNSc61hAea7TcK/IqliHic1yBYIZI/do?=
 =?us-ascii?Q?ncsyhDiCxmp7oUnFAvlS5HxfAw+pH0orfpyrprQtqPtS5f4zzx1p/7+v2Ukh?=
 =?us-ascii?Q?kO24L1n4OEjN3wfTlzMBB1GhxVkb2YfU3JtCEXTDFcwIepYyOLgRajZbULca?=
 =?us-ascii?Q?G+6OiGOH4UJzzhawtxjkyhXp+t8IXUiKRRJqHuKNKtFhVfiT8A0uF4bi9jrL?=
 =?us-ascii?Q?FLxGXRfQ6o0lGbBy9ECUloCexJYoahyI43uJSEiDA3WhUJpbciEFazzYEW/5?=
 =?us-ascii?Q?iSIrGLkY8JV/mqbhAYfTZCQobShJA6fQKH/50wmj2LAnX8HGpcaxgTAv0E71?=
 =?us-ascii?Q?Nm3wNlBnB18bNpPeVJbkSB8QRUg7pyZX1lRi/cBc0ZrgpIwqaN4f9Vm2LUwO?=
 =?us-ascii?Q?fCxI8A+M8l3dVxA3nEQeHCSGF5TyxcrWCbMViysEPW33I8N82V0sbgGoCYfU?=
 =?us-ascii?Q?b+QeSI1+snKaRrWJL2f1UU0wvXB8Sbdk5N8LQFQ6BCqqmQJTMxDawjuQJ/hF?=
 =?us-ascii?Q?Gmyr17kbrGmrv/zrn287qJFPJerYRfb1IOgr6h/+BZlnm6E+3MaWUQgvegNr?=
 =?us-ascii?Q?o3KO8O3iFT+B/6DOCJkeGaeDAS47v+RttbZdmNhDHr/YplhqyFpUKT0wRzkI?=
 =?us-ascii?Q?g9dtNZ6XQLOygZ0aXkQa269S3D51Nr52dsazQGR/pWnugF7AF/ajDN8YvwIc?=
 =?us-ascii?Q?Dky9xsXwfg8RD5Cfi88BZNszaUgB9y3MAVFMd4tMbdTRi33mfg826xZ+pJC9?=
 =?us-ascii?Q?noYz7cMDpZceyWUhYyWvGCpZXmw8Lctbch/m8UxAcMYlMCAHYG9nk2wAQ5Fl?=
 =?us-ascii?Q?r9KRB8+EXKPg2d4OvZWy2L21zLzJZgr8WCxvAVKTJEwUfEMIrfHgkjEeFIlQ?=
 =?us-ascii?Q?gTsDEYdaVKLKPTOB4VxaFatle8GIPdThW5wtYhY22pxDauzsI7ST8r38UlHb?=
 =?us-ascii?Q?EZugshQbzB3K3fKnqJkIeUWDpI3z7ORvrDgzDQN52LqeYzbiVydErpKjTMwQ?=
 =?us-ascii?Q?vLMy1aKcTK4ss7t9PXpMAulnmBZjyQsyIXf99a5YVA25WIKcQWvp+rEZpNVA?=
 =?us-ascii?Q?ZWXZZyyByec/MJf/POPHetwjjNpSxYcHV4/hlWkF5mFJMfEE97h6BBSlvoRr?=
 =?us-ascii?Q?/itNB7mNu+oxbJPSp4mT4lnOD7Kyk4GgkAaBAFmHjMNu8cE8rsMQf+nLxODM?=
 =?us-ascii?Q?KD4b+PyjeSld08FkjgnQI/2OOSGeH3ZyUL4Zyuw3+/nPzNhW2yFKDulwiQKx?=
 =?us-ascii?Q?4MnUXggszGCQjHxqtNLYHachQjS821NoLEt6XVKjoU6ddZw7i6bCgxuc//zi?=
 =?us-ascii?Q?28VDn7WN/tHXozNcGll+GJclsQ1ihwDfqP2kTeVWDIPoRkoKZej6Us8e6UU6?=
 =?us-ascii?Q?M5P1wDAKQUAzRAEvxdw5dLjcJmJsbocPlNykN2+4dSJXSPwuaCrb7wTnHjrc?=
 =?us-ascii?Q?cWD1VR6mf0su8/sFtpSSehNnXZbwZ5lzCo6eE37ip33LsuWnoske0Ku7QhWM?=
 =?us-ascii?Q?42m6ekx9yoi8nPyBkrsKZiUWG6LBBGJWJwu6lWupHDgh9/O1lQOwl0OMpEDf?=
 =?us-ascii?Q?oLAvN40QSI5Hrspia9B3aP82VM1ekn8HN8iZH/rx/4L8VUoIA9HpOYBo+G2q?=
 =?us-ascii?Q?Pn2C5rSFTQ=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: Y/PK38aaU+wEwpwGbh7/nuCxa/ucq0LQmOV7fuZuLV7UA8wFXg5omgUoqv/FQPlp91q05mt7/VMOIOAfg3VFQ7+NcA9Ihq/yPKHf3HmtKfK7S6bY6YynWtsz0ibmPh8yG0KPmSO4xDLAYFGbGE1FfDKaOFDFbK6sZA7mWGnKXf3hnrktgIOEJsZfs1/SdsEeAuSVbY9YBZVbiK/J/pKJL4crHzSGTlQrJYNNG0ak1gsvivmAtnliKgSnsk2nTdoUNJaxo7Ytf+tGbTyMjRUDWVaKdG+mOQYzbR9bTb0KDrkzilZ3lJ5IQOPT2l+cBeYXkariRIawS+y+yn0yG1ikYA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22dc351b-ac5b-4b4c-39a2-08df5aecbb01
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 20:48:10.5826
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vjJrz2ezxbgeHbRDG9BzzSzfovyGt4Sebnvwgjypagq+qVr/pqBMclTC4mYZAbxYLaZfvzJSsLOPI3UXMcNi1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9975
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Sent: Thursday, December 10, 2026 2:43 PM
> To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Cc: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Gil Dekel
> <gildekel@google.com>; Sean Paul <seanpaul@google.com>; Shankar, Uma
> <uma.shankar@intel.com>; Samala, Pranay <pranay.samala@intel.com>;
> Sharma, Swati2 <swati2.sharma@intel.com>; stable@vger.kernel.org
> Subject: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on crtc=
 state
> duplication
>=20
> plane_color_changed is set during plane check when a plane's color blobs =
change,

Nit: since the hw state is cleared before the colorop copy, the flag is eff=
ectively set whenever
a colorop with a non-NULL blob is in the  state, not only on an actual chan=
ge. After the rebase
on 8/8 this paragraph should describe the color_mgmt_changed based semantic=
s.
I guess you will anyways rephrase it, just wanted to call out.

> and is used to size the commit DSB. Unlike the other per-commit flags it =
is never
> reset when the crtc state is duplicated, so once set it stays set and eve=
ry later
> commit on that crtc gets the large DSB buffer.
>=20
> Reset it in intel_crtc_duplicate_state() along with the other per-commit =
flags.
>=20
> Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
> Cc: stable@vger.kernel.org # v6.19+

Agree to what Gill pointed out, this should be moved after 8 with stable dr=
opped.

Also In addition to dropping Cc: stable: with the Fixes: tag still present,=
 I think the stable
Tooling may still pick this one-liner up on its own, which is exactly the D=
SB overflow scenario.
Once this moves after 8/8,  please either drop the Fixes: tag as well.

Regards,
Uma Shankar

> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_atomic.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c
> b/drivers/gpu/drm/i915/display/intel_atomic.c
> index 8badcd4c04ae..0f810461d3fd 100644
> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c
> @@ -269,6 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
>  	crtc_state->update_wm_post =3D false;
>  	crtc_state->fifo_changed =3D false;
>  	crtc_state->preload_luts =3D false;
> +	crtc_state->plane_color_changed =3D false;
>  	crtc_state->wm.need_postvbl_update =3D false;
>  	crtc_state->do_async_flip =3D false;
>  	crtc_state->fb_bits =3D 0;
> --
> 2.50.1

