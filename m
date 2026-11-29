Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947329;
	b=VUzxu/sOWEW3/m40ticspaQa3Dpq5tdQihF1z709S9StpIzOuqSCLtxpGkuRhqz4e35Z
	 OorHI+u2SxYxkdiEhRGFPCAx0+65ZBf95EEK3O3bdj6MnSTQ1y1c+pcTz777kF6ZDLz8W
	 okcvHHnWaN5v9TjN1zOdiVoXAlbAXsNVA1bOePJjPbXIGmpW+B6JuZ3HgvpHUjdJcA4RY
	 Qx8ng0mPj8Uc2wuXfv5vtRcbUAQYi3rhnOxLWZdizpky+cOocgdsUtQaE+oOvxORAfM6O
	 JxC4kpaeWRSU6MZrHY/7hfJOSgNgwsQ090KE1lnV7RH95RHErGN7AtMBcG7G55Cqblw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947329;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=g3KxnWfyrsM8DNCfV7lXWQraC98/hnFoUnl14U0mEtw=;
	b=twjq5QYoIXkyPGyaDOFm9+nHQPLQlFE9gHfVsDBg+FeKqn3R90inoLIH0tBhyTkqV604
	 9pZCWJyQa7dMRvhZ+Dgo6fDZltwuFtr2TIkUwQyN3y732Wug6dcFZt0Nraq6VBtRy621f
	 O3iBc6urWBHVDJXidFp2hGOy5VBrR0U7fMnFm7thcbgUataMnfKw//y/dnthdqdvom5AZ
	 GVbAkgKOjHrURXG4ukjdjToMzDJAjcEMoOaHl1h3Wrt0a+nnlHDYtgaA2uj799qi0GspY
	 dtQyBD2jUJwOyzGKVu8gQkuu/Z7uBmqNXYN698UlWGT2Q3NdbDiI3WnDlHkDNC4Rylw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=cJXUq2gr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.91
Received: from alln-iport-4.cisco.com (alln-iport-4.cisco.com [173.37.142.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94583606A33D;
	Sun, 29 Nov 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94583606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=cJXUq2gr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1684; q=dns/txt;
  s=iport01; t=1795947328; x=1797156928;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=g3KxnWfyrsM8DNCfV7lXWQraC98/hnFoUnl14U0mEtw=;
  b=cJXUq2grX1mzFTnEeb6DVbM3J8pqku/llT4nUuA3N78NaLLTSEjTlGD6
   W0Es6Neq7g2w3Np0feDO+qWHto9zEeve+aT+c9AHQsIL39aEmB/O6PFtj
   fuxsKXPBFGOAmS/EeuVpt9MZx1eqxvH+P754ey1VPXcjmt0J1Vp51JqQ8
   njPQFyCH/YLe4Ndf05GmyPcSWBlHXf0NugyClKcdUHD7kr/uw6z4RNepr
   SfQjovdk0alu+6ZB7tkpkBNxkDQigs/9H1m4BCEH9VigyjdRdTVqIxkV5
   NDnHuW+54tjfvLJyEHiFCEA7oayW9Hrs5Uq8ChyeuufyTyIpO3Ds/AMHp
   Q==;
X-CSE-ConnectionGUID: sHd2EEYPQnGnXuLoI5sRGA==
X-CSE-MsgGUID: MZv8Tkq7RAWQmMrpKhPCzA==
X-IPAS-Result: =?us-ascii?q?A0CFAwCm+gtr/5AQJK1agS6BK4FuU4EJgRMSiGwDhSuIe?=
 =?us-ascii?q?gOeKRSBag8BAQENAlEEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBC?=
 =?us-ascii?q?gEBBQEBAQIBBwWBDhOGXJATAQEBAxJnEAIBCBguMSUCBA4NGoVVAwECrgNzA?=
 =?us-ascii?q?oodeIE0gQHgPRWBOIhiAYV6hH4nG4FJRIFXgjI4PoQOARIBIQKEFIIwBIIig?=
 =?us-ascii?q?QyZBlJ4HANZLAFVExcLBwWBJUMDgQYjDzwFLR2BIzsXER5YGwYFEiAqQENbg?=
 =?us-ascii?q?RKBA1uBKyZdAQIfRC0VgXYCglGBI10CAUZBDgdFUwklPgUSRyQiCBIJARMaL?=
 =?us-ascii?q?AqBGjU8CSY/FQxbDAsaBRpHCAILAgxyKBEQEx0cJC8FFyY8GweBDCcdGxcOA?=
 =?us-ascii?q?igGFSELQ209NxUZAwSBNQWWMWELBoEFgQ2BByUGND2SQ4NTjiWgP4E+CoQho?=
 =?us-ascii?q?hQXhASUGpJVmQijdIUmAgQCBAUCEQEBBoFoPGlwcBWDI1IZD+BegTYBAQcCB?=
 =?us-ascii?q?w4DC4FokX4BAQ?=
IronPort-PHdr: A9a23:UHxKqhaYGtbW1yViAJFjYQH/LTAchN3EVzX9orIuj7ZIN6O78IunY
 ArU5O5mixnCWoCIo/5Hiu+Dq6n7QiRA+peOtnkebYZBHwEIk8QYngEsQYaFBET3IeSsbnkSF
 8VZX1gj9Ha+WXU=
IronPort-Data: A9a23:M8UzZax6wYD0Pj6ikjB6t+dVxyrEfRIJ4+MujC+fZmUNrF6WrkUPm
 GZKUTqFbK6LNjf2fdtxPYWyoRkAuJbdmN9gGlA9/lhgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4yaT/H3Ygf/hWctaDNMsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJFoWMdc119dPOGdh8
 8wFDDcsMwu5qMvjldpXSsE07igiBMDvOIVavjRryivUSK55B5vCWK7No9Rf2V/chOgXQq2YP
 JRfMGQpNUicC/FMEg9/5JYWn+C0gHTkWzZZs1mS46Ew5gA/ySQgieG9YYaPK4PiqcN9u3SG9
 l7F5jvDKy4jMfmF0RmFylm+r7qa9c/8cMdIfFGizdZugVuO1ikQBQcQWF+Tv/a0kAi9VshZJ
 khS/TAhxYAp6EWhStTVQRK1ujiHswQaVt4WFPc1gDxh0YLd5wKfQ2xBRTlbZZl+64k9RCch0
 RmCmNaB6SFTjYB5gEm1r9+8hTizIiMSa2QFYEc5ocEtvrEPfKlbYsrzc+te
IronPort-HdrOrdr: A9a23:FpvtVaqHY7KZ+7E3ef08YqwaV5stLNV00zEX/kB9WHVpm5Oj5q
 OTdaUgtSMc1gxxZJh5o6H/BEDhex/hHZ4c2/h2AV7QZniWhILOFvAt0WKC+UyuJ8SQzJ8m6U
 4NSdkbNDS0NykEsS+Y2nj4Lz9D+qj7zEnAv463pBkdL3AOV0gj1XYENu/xKDwOeOAyP+tDKH
 Pq3Ls+m9PPQwVxUu2LQlM+c6zoodrNmJj6YRgAKSIGxWC15w+A2frRKTTd+g0RfQ9u7N4ZnF
 TtokjU96+ju/a0xlvm0XPP75NZod3lytFSLs2BgMoYJ1zX+0aVjYJaNIGqjXQQmqWC+VwqmN
 7Dr1MLJMJo8U7ceWmzvF/ExxTg+CxG0Q6h9XaoxV/Y5eDpTjMzDMRMwahDdAHC1kYmtNZglI
 pWwmOisYZNBx+oplW52zGIbWAvqqOHmwtlrQchtQ0HbWLYUs4IkWUrxjITLH7HJlOg1GloKp
 g1MCiW3ocnTbrTVQGrgoAo+q3uYl0DWjGbX0MFpsuZlxJSnHx/0g8k4fZ3pAZcyHr4IKM0uN
 gt9c9T5e1zpsN6V9MOOM4RBcSwEWDDWhTKLSabJknmDrgOPzbXp4fw+6hd3pDhRHUk9up7pH
 36aiISiUciP0b1TcGe1pxC9R7ABG27QDT208lbo5x0oKf1SrbnOTCKDAlGqbrtn9wPRsnAH/
 qjMpNfBPHuaWPoBIZSxgX7H51fM2MXXsEZsssyH1iOvsXIIIv3sfGzSoefGJP9VTI/Hm/vCH
 oKWzb+YM1G80CwQ3f9xAPcXnv8E3aPtK6Y0JKqidT75LJ9QbGk6DJl/GhRzvv7XQF/jg==
X-Talos-CUID: =?us-ascii?q?9a23=3AtRwu7Gr6eISusd4ydDjaD/rmUdsFfifw4UboGkm?=
 =?us-ascii?q?XD1Z0bLq0FESq14oxxg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3A/RRDEAyruyObiN0sStqbnIguwJSaqIGcFhAxkox?=
 =?us-ascii?q?ZgeC7DClVIS++jAycUKZyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-07.cisco.com ([173.36.16.144])
  by alln-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 29 Nov 2026 10:15:02 +0000
Received: from alln-opgw-4.cisco.com (alln-opgw-4.cisco.com [173.37.147.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-07.cisco.com (Postfix) with ESMTPS id 4ECE018000B07;
	Sun, 29 Nov 2026 10:15:02 +0000 (GMT)
X-CSE-ConnectionGUID: DO9BJH6+Rfm0wXNrtyoniQ==
X-CSE-MsgGUID: 3zVfWPX9TYaBSbbYCXsAOA==
Authentication-Results: alln-opgw-4.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.27,240,1787011200"; 
   d="scan'208";a="93987831"
Received: from mail-centralusazon11011003.outbound.protection.outlook.com (HELO DM5PR21CU001.outbound.protection.outlook.com) ([52.101.62.3])
  by alln-opgw-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 29 Nov 2026 10:15:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EBCcjiOrjrqTshKUEVVgEJGrrO2CPP6wZ9KTY1r1GvOeil+q9A9PgsvbIR+dsleRoCOIimq0QvxzpR5F8aw8BN3cXC3lXYMZaH9KyvV0yH1Uji/7zz3A7oFGbF4w52JSxcXNLLScnPPPCIbfZjwsCNYTzYmpYBm6+Tjp1IjTg/AWBN/7pDOzQVoO2RXuJN+OlL74jNefkdkyhvQMm45uKzgQEWCf+tmyPk9vteyxA8K2ri+5hVvpW1QBSmtgnWMlDHZUyBUhwqvuac6/Uz0fK4YDrzIbwpv4HkoKzFwqzigGPcQR1jb/XSd//cJwMOadnJutbHV4MfX2t7gbDezinA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g3KxnWfyrsM8DNCfV7lXWQraC98/hnFoUnl14U0mEtw=;
 b=krbbrCWLLlJQJLmAYMOf95Glkm1xZwukWTAdHDWwg3v87omTaYY5vgV79STp2BWTkvO51xuVnGNu6fRqPPwf195tETEBWor+6JpR/rp1lDWB36t/SeQ1iXS4qb/ocjyClAL9Sro/csP8elht4B71/9roRMCi4aOTFP+vAjMnbdZvwQRtbESYgx8kcmJMXV0nADlFSSsB5xvivUclEmmJTZ57eNmaFhwYW7Tn4Cr9XwU0yYd/gUo50sr1J1+6O1+0CRwO+9vZ9lojdCtyXkk/KsSCFvmd2TdWsGIpHWrM5GpFj29BZYutjjLb8t7qTaFTlJW/NebLb41sW/wc9IHh3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH0PR11MB5807.namprd11.prod.outlook.com (2603:10b6:510:140::14)
 by DSVPR11MB414511.namprd11.prod.outlook.com (2603:10b6:8:379::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 10:14:00 +0000
Received: from PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160]) by PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160%3]) with mapi id 15.21.0662.004; Sun, 29 Nov 2026
 10:14:00 +0000
From: "Kristian Otnes (kotnes)" <kotnes@cisco.com>
To: Greg KH <gregkh@linuxfoundation.org>
CC: "brgl@kernel.org" <brgl@kernel.org>, "bibby.hsieh@mediatek.com"
	<bibby.hsieh@mediatek.com>, "das@emlogic.no" <das@emlogic.no>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"srini@kernel.org" <srini@kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Thread-Topic: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Thread-Index: AQHdfnm0m+B/Fb0hoUKdkgpjeAaWDLdCYEqAgAJdSQM=
Date: Sun, 29 Nov 2026 10:14:00 +0000
Message-ID:
 <PH0PR11MB5807381CED6D08AD6A2865F0C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
References:
 <PH0PR11MB5807A1944E52A7E9DA0732E8C8412@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112740-jackal-unchanged-f21c@gregkh>
In-Reply-To: <2026112740-jackal-unchanged-f21c@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5807:EE_|DSVPR11MB414511:EE_
x-ms-office365-filtering-correlation-id: b0a2d697-04e9-4855-4126-08df4e017c93
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|38070700021|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261102124527099003|261009221227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 vK5eK6a9nY38zkyVTfiUVmzfim8LbpaL9Gv9BGuPqQXgWoNCS1ctAp99fl8Jt7QVr64nwF5l/VrjXd7XTSi25JvkgTyQgBHKrXkiYekmMP6V1SN55kwBr2gSycG3Ogh1bYeTl3lgz9bADR4pugojeyUBMuvOJ5DrtvksEgH4+zKKe1tYN0omIWo8NkXvrbbzczIRhnEkQ0QGdgaBS5h7deAcSg1WFC9WIP7pkESByFq9NyzSr4dYZxYxFc+bBWOqpx495YuVfB/H7f4kF7B+23vqeksWkx8MABmDJRSfwo29taSpB7SFCF7JYUlIzS0LXnUvorSdDaK92bEGVFrDIrRoFCWOUOIXj/w+JpBkdCa+fG0TfYc06RRakcggzUm3DdKsaHSxPD2Uq3YQ5Flp0Rc6Cc8Kzb5oE9jKbnEBNo+LzfqLbU/ZKKyhXaPyBkUr38r6S/71NBbfir8iqEapXbgB1t0qygWwWPqwXDIB+1WE1I13ss8X1tSR6gTSa3DLY05iGdXsgqiTuVoLC6ojoIp0HsQHkn5bSu+mCcFPjevhvwdN7t12HcSAJvwyGwEOjvrCUhiI98bj6ZEE9wJlP5dsFAUPzU6JfaFSLJYpmSRDT1q3qshPZ6In1BQKSXDJH8nqGvIAzEpVSokp7sibo1/+hZLZ+XbYELFD1RvYme4+QHQ3oCL7pBbBs3uNEnJt1g7VEFY+B9O3NosP8/p18t2291pLOdNQU1Cvs8ud970=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5807.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102124527099003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?1LutJJXf/PK0eIFyxrq6BEnySkhotAtyJLcRMuTbs+LmVje2I39dr6UAn2?=
 =?iso-8859-1?Q?zxt95kueOZeM5fLTkem5W7FpVlyjyB3Z/h5x+bBeNXjH3SPcTnoGCDC6UF?=
 =?iso-8859-1?Q?OJ+GVlhSis9+oVEF4PNwfjK9nXWj8QCXXUYe3yvbkMaqx17LKLqsAWyvds?=
 =?iso-8859-1?Q?u3oaEe+OR64KjIuC4bCmWyWydsWo3pW7tDTkLi4q6yeM/yqF0AqdPyORXj?=
 =?iso-8859-1?Q?naiufQmSADZXJmo/j83jWttr0DdezCB51ijVLKpO+M+G0fwHYoUySVob5m?=
 =?iso-8859-1?Q?Xu0SXPzq3461MNwFbks96D2eyykuWs3ayAjpyukA70ScSBejnJg6FWrIHJ?=
 =?iso-8859-1?Q?bTY8KEHKCBKc3/Pokh8hy5NrV2/G0ihpYIFgAUqfw0YAAZ6YjVZRjBiCp7?=
 =?iso-8859-1?Q?2Los4kiGMu/mKbErk2ooAjKyFWhpyoohpGxHBStTYVmB2wLC/wOY4vAy7C?=
 =?iso-8859-1?Q?jGjwwgYXXKWzKMSnBtuLTXKE9ZwbKnJPDmiC9y0qIxZNi3zJm85xM1UQ4m?=
 =?iso-8859-1?Q?UpFcEZHRERACBUin0G81h4GQ9Gp8Vq6QNq5fnoTlLFS5AsVCCEhuGbhJ08?=
 =?iso-8859-1?Q?iM62AEOSSVTCklc7MGUM2Am6x7gqXSxOEr9A71q+vjxU2VQXzAYR40NOLp?=
 =?iso-8859-1?Q?Xr5LN0jbdeJiSgTmsqYpzf8kEnHM/ea3LygftWlAyvSQgU2+eWWdlfaZLV?=
 =?iso-8859-1?Q?F09btlFEjyYKTliPi94voEaDYgOJXB+1kP5RGvJR3WgUUlqpl13PDdNLPi?=
 =?iso-8859-1?Q?/Qe09grRjLHf9N2l0ctBQRbWM4+IbGqRNFEV0xcID+XE6lLpfq5VDeb0n4?=
 =?iso-8859-1?Q?f4LiFK+HN0kr9GsWyDc5ZiHqPHwq2+E/ghWGrDi/aoXne4AKEhgwNbD4fr?=
 =?iso-8859-1?Q?Y8BQB4fOoK2MRS1W27ykJjM8NVeQT41YrwNn02Pr4mXMfO/Rk9fZI3nzPG?=
 =?iso-8859-1?Q?noS3zTo5jK4paMXNvRwMKtxcY9k9F98kVwzKsXQjxIm0k3BOS6y3Exw/ia?=
 =?iso-8859-1?Q?KhtynrF9OEy2EbQ2Mz2aSOzsBlmmVPSg2D4VwaeHLZ5ZPGEsmlEDkMFjGn?=
 =?iso-8859-1?Q?SoIvhayqhqqBXvbNHJcRzErrn55Zs+Z7ScT5NZ96YZu0961zSFwmSuRGBm?=
 =?iso-8859-1?Q?2KzB50UE0LfBxH6pb5hfwVT5oixRrRQ7s1pDMGPwkXbFWCPbEhlluI5zz4?=
 =?iso-8859-1?Q?R/1KW94Vg+HS1hhtuU7KF5TGCXf02Hzcq8ZKL8yzMhgQlzn7wl1wJAp4tm?=
 =?iso-8859-1?Q?g5Mf6a2tEbvKNkoUXN19BVrTfsdBa08f4iN13x68ARSm+svOYduiA/cCGD?=
 =?iso-8859-1?Q?TlOEaGGcNd8lrF0dRR6137P3smqdMsfC48+Sm1S+7j0qG/xP/g2tYYC+ys?=
 =?iso-8859-1?Q?NbvfhgRnOGaoafO3qAtVOVgyFyN7YgU18AuNvPgT+suz3Gz0AH40f6QzjL?=
 =?iso-8859-1?Q?bjcFxkPsSSEsefUdtd6163BB9P7RL8JaQPFyKOWIZJQlw/obzG1Mun2CwG?=
 =?iso-8859-1?Q?Ak6BhDBSV/BghHOLuixAHUxVxQ0FQb0jjyaFFz1ePtLHLw29RSNSUFHIA/?=
 =?iso-8859-1?Q?a02mVFkCctxqQ9Q8uZf6213V9AT19RKmrGFlIo7/fxpdv3iH0wxc9HwOXF?=
 =?iso-8859-1?Q?684rhLGMZYM+Yr2cRgooGdeE1MV46Rak2RQGLlhbBqcp6EOs4FCa4i+QYn?=
 =?iso-8859-1?Q?MxRlGWfekSxFwHETMECMLcouL7C+eoefDTgSlscIcne2PCfuxtVR/6u00m?=
 =?iso-8859-1?Q?LjqM8RYv+6qXcNTY7GZwPHe4AriQjRTNZ8GaERz3QgQCj91lJ0Wt4/rOoP?=
 =?iso-8859-1?Q?9p03Sfdal5YhC2Gsa2Uuv8HBfRZ7It9c1TynjnxKvRsTN7QrrTk4?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	QRGV14cRm9lKt/iI3l88igiB+tr/oGY4TdhaLAzvPFPeIN6bGRCF2TzUebflzq1S1tCsy8vy9ZjXXRqEEUh+8ce/So2zR1gtVVStl6pSsA1kpM9+wn7e4Z9gMNv00KrN/kBfH42+rR/YblYHFmJk9JvYbSE1ZGruqBUh/T+/hBwMCJ176n+YUVSy5eciS0PxB7TGhCBSTX29x/e+vb9oGkoLLwNH/6WDGrZ3wxZy8mZu9H4g9U46aYXYSeo42+3FJJYRKfA/gf8mjpVZhJXn/mBNPzlQhH9GYXp8+Ojq0bh2Wfix2bmZR+Y5Vkz6wl0Q+9aNiKOC9G+cI9i6f9cEPw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5807.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0a2d697-04e9-4855-4126-08df4e017c93
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 10:14:00.1840
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: b83CeSWarSuPJHDvuPcJ8AsVLesBaXKt7z7bu67xtppeFBDim2K1XVAUbjnvLuTSIvKFgL4IqWYlu6UMm8mBgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB414511
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-4.cisco.com [173.37.147.252];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.252, alln-opgw-4.cisco.com
X-Outbound-Node: alln-l-core-07.cisco.com

Hi Greg,=0A=
=0A=
Greg wrote:=0A=
> There is no context here :(=0A=
=0A=
I apologize that my previous message lacked context and was poorly=0A=
formatted.=0A=
=0A=
I am referring to Daniel's email of 26 November 2026, with the subject=0A=
"[PATCH] eeprom: at24: wait for write cycle before releasing runtime PM".=
=0A=
=0A=
The patch reads the last written byte before releasing the runtime PM=0A=
reference. This uses the driver's existing retry mechanism to wait for=0A=
the EEPROM to respond.=0A=
=0A=
My question is about the behavior and trade-off, rather than an=0A=
objection to fixing the reported data-loss case.=0A=
=0A=
The driver is based on the principle of retries prior to write or=0A=
read in case the EEPROM is still busy with a previous write cycle.=0A=
=0A=
One possible reason for this behavior is to avoid making the=0A=
caller wait for the final write cycle. This may have been an=0A=
intentional latency optimization. The proposed change would=0A=
keep at24_write() from returning successfully until the final write=0A=
cycle completes. Is that an acceptable trade-off for the suggested=0A=
patch?=0A=
=0A=
Could this failure instead be addressed in the runtime PM handling?=0A=
Since it was introduced by adding runtime PM support, autosuspend=0A=
could preserve the driver's existing write behavior. For example,=0A=
the autosuspend delay could be set to at24_write_timeout, with=0A=
at24_write() using pm_runtime_put_autosuspend(). If this seems=0A=
preferable, that alternative would require a new patch proposal=0A=
with additional runtime PM changes to configure and use autosuspend.=0A=
=0A=
Regards,=0A=
Kristian=
