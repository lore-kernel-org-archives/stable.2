Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795961523;
	b=0P0e3dNGybKLLNskngliW/B+2MoPpA9nygRpcloEII7HcDBRYtbAXTmNE72KO9Ok3Ak7
	 /dRvjusKTbtgPdYVWGC6Z1NZ3jlElTAdLCrVb+eKPMd1a43qHde0oTtLPjGy31qs4P7Wh
	 dgYPrTT2o4iYu6TChwZXbb6OQtEsnoz8D62xVXNg1Hwr3c9R4lbIhSUAaeuwruyRF001A
	 OqJBSv5TarTgw+VzylufXJBFuX2qIUjH6A01ngO4f9GS1y1z5ZxJ97MLmdkrx26gDBMCa
	 yqr193G3I9KBQWgUUIf5h216XhXTiE1VZfHiMIVNhdl/zXcnDUUfDCFrL0cpz83IwXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961523;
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
	bh=5ZlRySEAX2AsauprwVQJ6ONpUP1I+yfc/8CwGg8BZQk=;
	b=jkRTdMbydwr6zpw4vxy976XU/8ElbLPiPE760l+/OFgrS0R840rlwVA9Bze8igoOqEym
	 awvr0Q0DZlJ9uFIieUebXz2G/TsNtiXSTyccBEuKwuAQr2fEuecmBZ8SlQtfy/y+gjdma
	 jMCh8gdRT3G2zH+m7U5v1fH5PmccX6Rls2QP0+pm0Jc7lzBcR7a7OSxPoL8fcx5w8MLNq
	 nPTXxoQc245TJCXMEjn4ql0Tniz8PktVIKhbVK9OZlljMv78Xp4kaBBW+kqb9mR9NA7eM
	 fxPIBeQRZaGLgS7m+1QSVS6xS+bq4i/5mVgr51679Cy63JSzTKqv1942f6ULlGgsqYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=NVssbPwx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.89
Received: from alln-iport-2.cisco.com (alln-iport-2.cisco.com [173.37.142.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C12606A31C;
	Sun, 29 Nov 2026 14:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C12606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=NVssbPwx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4212; q=dns/txt;
  s=iport01; t=1795961522; x=1797171122;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5ZlRySEAX2AsauprwVQJ6ONpUP1I+yfc/8CwGg8BZQk=;
  b=NVssbPwxIi0OQ6qY//OQWp3a3y0S7joN4d6deo0qlvG35jly1cjEVD7G
   z9B54PANftBIoYTPxCXr7ANu7zondg2dOVhQhK9D9fAzfvMb0tD1clLMU
   JLBA9m5h8owzPITtTbrjV+DWpq+sN7hr9Zg1wRjNZqQ9PqmQ4q7Vs3eap
   lhd+27mT46BJ6Zieto1p4CnScx8P4C1UyvbXI9ID6LBG+7FIkB87/e61E
   uWNkE0c1TR5QgeUHUumWn7EnVA6EQUVG2ftHmmxAkD4CxTTefT5WBiTtf
   HrUnU9imYCMIGsmZ3VqGQYKzntdHFaxucdA26lSHdoBVS/gfv+1fWJ8s8
   Q==;
X-CSE-ConnectionGUID: 8YbJaBIFSk+y2K6axbUsrA==
X-CSE-MsgGUID: 7tCQwfn8TamsmxrT7kiDfA==
X-IPAS-Result: =?us-ascii?q?A0A8AADUMQxr/5IQJK1aHQEBAQEJARIBBQUBZYEXCAELA?=
 =?us-ascii?q?YFtU4EJgRMSSYgjA4RMX4h6A54pFIFqDwEBAQ0CUQQBAYUFAo4jAiY0CQ4BA?=
 =?us-ascii?q?gQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHBYEOE4ZckBMBAQEDEhVSEAIBC?=
 =?us-ascii?q?BguMSUCBAoEBQgahVUDAQKuAXMCih14gQEzgQHgPRQBgTgBiGEBhXobhGMnG?=
 =?us-ascii?q?4FJRIFXgjI4PoQKBAESASEChBSCMASCIoEMkC+IV1J4HANZLAFVExcLBwWBJ?=
 =?us-ascii?q?UMDgQYjDzwFLR2BIzsXER5YGwYFEiAqQENbgRKBA1uBKyZdAQIfRC0VgXYCg?=
 =?us-ascii?q?lGBI10CAUZBDgdFUwklPgUSRyQiCBIJARMaLAqBGjU8CSY/FQxbDAsaBRpHC?=
 =?us-ascii?q?AILAgxyKBEQEx0cJC8FFyY8GweBDCcdGxcOAigGFSELQ209NxUZAwSBNQWUC?=
 =?us-ascii?q?IIpAWALBgGBBAqBAAOBBwIjBjQNMJJDg1OOJYxsk1OBPgqEIaIUF4QEjRQMh?=
 =?us-ascii?q?nqSVZYlgmOjXxWFJgIEAgQFAhEBAQaBaDxpcHAVgyJTGQ+OKwMW0hp5PQEBB?=
 =?us-ascii?q?wIHDgMLgWiQAIF+AQE?=
IronPort-PHdr: A9a23:bkKFTRWjOHp1FqbZ9aw/LW5vxlfV8K3PAWYlg6HPw5pHdqClupP6M
 1OauLNmjUTCWsPQ7PcXw+bVsqW1QWUb+t7Bq3ENdpVQSgUIwdsbhQ0uAcOJSAX7IffmYjZ8H
 ZFqX15+9Hb9Ok9QcPs=
IronPort-Data: A9a23:gBQoyKgqiOsiugGGDbT9cj7lX161AhEKZh0ujC45NGQN5FlHY01je
 htvUGCAPKqKNjT8KYx/Oo+/8B5X7ZfcndNgT1c/rn0wFXtjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeAULOZ82QsaDxNsvjS8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqVIy+xVCEtv2
 8cbayFXTU6Kl+iL26iSH7wEasQLdKEHPasWvnVmiDWcBvE8TNWbEuPB5MRT23E7gcUm8fT2P
 pVCL2ExKk2eJUQTZD/7C7pm9Ausrnr4bztVs3qepLE85C7YywkZPL3FYYKEIofaFZkP9qqej
 j3a1F3mDBdKCNWa0j+V6E7zhe7jkwquDer+E5X9rJaGmma7wm0VFQ1TVlahp/S9olCxVsgZK
 EEO/Ccq668o+ySDVcX0VRm1iGCLswRaWNdKFeA+rgaXxcLpDx2xD2wASHtFLdchrsJzHW1s3
 V6SlNSvDjtq2FGIdU+gGn6vhWraEQAeLHQJYmkPSg5t3jUpiNhbYs7nJjq7LJOIsw==
IronPort-HdrOrdr: A9a23:lCCf06527qj1cePQ4wPXwc6CI+orL9Y04lQ7vn2ZFiYlEfBwxv
 rPoB1E737JYW4qKQ8dcLC7VJVpQRvnhPhICPoqTMaftW7dySWVxeBZnMTfKlLbalfDH4JmpM
 Ndmu1FeaLN5DtB/IfHCWuDYqsdKbC8mcjC65a9vhJQpENRGt1dBmxCe3+m+zhNNXJ77O0CZe
 KhD6R81l2dUEVSRP6WQlMCWO/OrcDKkpXJXT4qbiRM1CC+yRmTxPrfCRa34jcyOgkj/Z4StU
 TVmQ3w4auu98q81gLd0GHr6ZFXksvKy9dIBsCA4/JlagkEjDzGWK1RH5m5+BwlquCm71gn1P
 PWpQ07Ash143TNOkmovBrEwWDboXQTwk6n7WXdrWrooMT/Sj5/IdFGn5hlfhzQ7FdllM1g0Z
 hMw3mSu/NsfFb9dWXGlpz1viNR5wyJSEkZ4LcuZrtkINMjgYpq3MsiFYVuYcw99WzBmdoa+a
 JVfbHhDb5tACCnhjbizypS6e3peGgvFRGbRUVHkMmU3z9K2E1d9SIjtZEidrNqzuNjd3GCjN
 60bpiBmNx1P70rRLM4C+EbTcStDGvRBRrKLWKJOFziULoKInTXtvfMkf8IDcyRCdQ1JaEJ6d
 /8eUIdsXR3d1PlCMWI0pEO+hfRQH+lVTCozs1F/ZB2trD1WbKuaES4ORwTutrlp+9aDtzQWv
 61Np4TC/j/LXH2EYIM2wHlQZFdJXQXTcVQsNcmXFCFpN7NN+TRx6HmWeeWIKCoHScvW2v5DH
 dGVD/vJN9Y5kTuQXP8iAi5YQKlRqU+x+MHLEH3xZll9GFWDPw4juE8syXM2v22
X-Talos-CUID: 9a23:vwQSs25vWjRWkFPk79sspH8eOMkPU1PmzzTBeWzmAHZjdaaPYArF
X-Talos-MUID: 9a23:KNT5VwXV1Kwn/avq/GDwrwh9OsE4362rE0Udi6lZuMioOwUlbg==
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-09.cisco.com ([173.36.16.146])
  by alln-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 29 Nov 2026 14:11:55 +0000
Received: from alln-opgw-5.cisco.com (alln-opgw-5.cisco.com [173.37.147.253])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-09.cisco.com (Postfix) with ESMTPS id BE3DE18000448;
	Sun, 29 Nov 2026 14:11:55 +0000 (GMT)
X-CSE-ConnectionGUID: deXNJtbqTeaCw7ky0XljNg==
X-CSE-MsgGUID: bj1IjYEaSVqSzuFv3F6jaQ==
Authentication-Results: alln-opgw-5.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.27,240,1787011200"; 
   d="scan'208";a="73278342"
Received: from mail-westcentralusazon11010057.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.57])
  by alln-opgw-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 29 Nov 2026 14:11:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A6YPMoQbsNIUerMsOyLXyz3JUZggU76iIFrosICAqVEwmCcTenRUjTkIpvryDkihxDIb/D2UViMZK94M4sDKVW5j0rog38xIB8YT3XVtRFq5yAlxcRY6wnIlo/rPCOW8SwIDTQhelY32xfdlGYabtHe4i+JIGYQJcl9U/GPFMCZm5+PB/6gstTGqdw0RRG1N7mnk23jL0n7HuFIzagIuP4EN0kEszYqqr56giOeQPkiLBCUMyMESAFXa1tsHpBGnxM59gn4CHRwauDq6e53ckEzTrBd6FLYUVjWj7KV8n1H712E98pCwJyvDDfiN9IsqufnDRveXWkZXJmw+2RC0Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ZlRySEAX2AsauprwVQJ6ONpUP1I+yfc/8CwGg8BZQk=;
 b=alguXeeno3oyr6j7c/q1o015EpjRxN2oxu9+jhFyOTGOWTQIgII9y0BQQ0M7bENQRJtLrr8zqx+cL095SXDmgkoG5qUCCPXwYPgZ7QKXah0L9ARJ53dwzmYrMxXgxvY3pgJ2hHwg5iON9dy7zRh6vCDsjKc6tIdd/XMc1r/2HjlF6o57waROOipnxYOPoYX+APjMq7jzQkFPMJsuoNaM3+KUCTKOSmvHymM5HL6uX6ZhI68F3L1RYBK0lW4ymDvjfzFBIkliYVLzf/1A002RyUChkgNJu22na+FafwGquyWl5SbcY1pqAumT1VnkZw7IRnvwRxVeq3uzwwDeehCM6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH0PR11MB5807.namprd11.prod.outlook.com (2603:10b6:510:140::14)
 by MW3PR11MB4713.namprd11.prod.outlook.com (2603:10b6:303:2f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 14:11:53 +0000
Received: from PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160]) by PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160%3]) with mapi id 15.21.0662.004; Sun, 29 Nov 2026
 14:11:53 +0000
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
Thread-Index: AQHdfnm0m+B/Fb0hoUKdkgpjeAaWDLdCYEqAgAJdSQOAADzFgIAAG800
Date: Sun, 29 Nov 2026 14:11:53 +0000
Message-ID:
 <PH0PR11MB58070C4E47E3E39EC5A341A7C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
References:
 <PH0PR11MB5807A1944E52A7E9DA0732E8C8412@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112740-jackal-unchanged-f21c@gregkh>
 <PH0PR11MB5807381CED6D08AD6A2865F0C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112959-enactment-catty-ef3b@gregkh>
In-Reply-To: <2026112959-enactment-catty-ef3b@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5807:EE_|MW3PR11MB4713:EE_
x-ms-office365-filtering-correlation-id: 1f60e63d-7959-4a55-abba-08df4e22b7ef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261102124527099003|261022075727099003|261009221227099003|261009223027099003|22082099003|18002099003|11063799006|5023799004|4143699003;
x-microsoft-antispam-message-info:
 6eXmBX3gFPyVC6LzsmPf+7LMoYxPwraDSlzG2dB9YtAjIHntU3jTM0q3FRKhB2zunsrFxBaSAUgwjATyzUYI6GzDSKq033m+3+IgWjw7MTPphDsmn13QYhojEithbWY0GmPz6kt0U9Ua4jorYVZZ0MMyN7VA9seWUOWnFrWGkBkvmiI2FjpBlCYouNjJAJBrOdK4zUwIuISTrV2W8PNbDpbYjrGLr66tsdyN/+STLSbRRT/K7kX7s707bS5c9nplYWWeXU77eXtkTdlGAJ/xZ4IOlCeTFI1PiITobSHSABKkbBT7U4tyn2dY7FcLzS3KvuYUf3SHmrxzfqAvbJh24jEoc6JBCDfOBby7MEcb9KyvFcEwrswfzU1vYwNgHjz5Ao1JcwQHKk3OtPfJivhO9xVIA4B5ugDKrSOWGCf5+Db6sqdtcyHrWd6XmAcxfj2sVgj4Lf/m1KzWhU4k1vxCArFv35Jw2RJdMTS9Cu2UXH+B2uL8eLekmmVmilYxUhjDFzu7viZhnQBhZyGvFLMFj3xR6O1qC1LqhEwQlSmenfmTFbIbunCr0WF19WbSPqvDqRzX+P9kEc4zjJS1lgGHGdaobOZPgWlpHXi5B9EMEsf0HjrDODssE2NMFK6X7EVF2w4uT6pVF87yUaJrwwYpk/Mo7E384aHcrEUtHDR+PKnfdCdhf5yxsrOW2cEM24VbLaCiUBGZrQfeu2/IjMttP9XUn8h3+hEY0ffr+Td3qN4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5807.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261102124527099003)(261022075727099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?kEth72uz/pESgjJXlQ5sAcb4T7iIcGgie3sue+pMcDIt7jaf2StFHVG2yY?=
 =?iso-8859-1?Q?ZhCnCF320gaSY6dTkssHrZ34gS0yafFWkojPJqEyQyRc6fHq725pfYoKJ7?=
 =?iso-8859-1?Q?Hs/0KWc7J8cmE72r+RRV29CM4dUFsH5mbok65f7th+3Tvh6QDFGVQE9FsJ?=
 =?iso-8859-1?Q?PbUYisSAtRHEUKacjPNrZiFYSYjiLoIhI+K6gndGJL250p4I797rexvj04?=
 =?iso-8859-1?Q?hGlteSEIYzUo9LosoxcDYY2oVZHySKm6NmGILU/zeclvFsup1pVDoO5eDu?=
 =?iso-8859-1?Q?Mi0Lbk0TgdMuphbHE/zFQuAkaRuX05Kb2+H4xhdW26vWL4Pp1qt91xiO/l?=
 =?iso-8859-1?Q?esCfpJQ3lq2lKbnoNy+JxtYRCX/xSqg80YSEdIJmQAk/1OG/9KwB8jXL1U?=
 =?iso-8859-1?Q?V8TONOtfk8Lmhwfgq4IP4xD//B6BYHhCCjoYCjnvaAqdvST+gElsJbksOL?=
 =?iso-8859-1?Q?bXggEw1O5yOe3KJ5CWXFSBYIs6/0/OyCJKQ6Co2YJxAKN2nqhzsfawMBS9?=
 =?iso-8859-1?Q?OH/1GPmyGu4OGRWTBjk3USAv3bckmRV1g1/FpEjp+AXutd4XXLgPpHWem7?=
 =?iso-8859-1?Q?RjhN4cEzKhgoOA3VTJyQaw0vOKznQpoXqFWNZJgJbaKOHK/k1VgqFcvndP?=
 =?iso-8859-1?Q?SMHaBhbA7zh/zZSZyVQqDmT7FBuDwx17RXfrbZMim080E4c0zSkcqNrbvi?=
 =?iso-8859-1?Q?2w7QIi2/WCZ1cWDPKrwh+MMeNzFXjo8zcXssg8P96w0B87r19S2fEgCqrU?=
 =?iso-8859-1?Q?jFK360TS0iGgaeYlHS/e7jW33MITcdEikVO/zyPbHYQfKmOSVtbLYRK44m?=
 =?iso-8859-1?Q?RJnPM9waDgfPnqKkdbLdS8SaXYskofQET1uT015FjGhxgWo5kiH1pUqIqp?=
 =?iso-8859-1?Q?Uj2zrvddmXBogbqnTqZRkNFP+iCChv5hkDtlL1mfBWUa1ebwGk6gFUX5wo?=
 =?iso-8859-1?Q?+O7ifEbCk44A5SZsRGzK3/a5lV+ucleE99wj4fbdrHBRNT4rysnzZZbp90?=
 =?iso-8859-1?Q?U5dZfLp3mUqmUXLXRw3zxT6ifreQrhrAasPQVBwigACl9JOb1Hba8Iz4ju?=
 =?iso-8859-1?Q?B8PdNf8vd8VNCMXE01zt2OmDI9oDo1wywngGSBF4vQZ6VucnwLDY6MY9w3?=
 =?iso-8859-1?Q?vOQeBkZny1HfHqXiWzRWnVUapgOzYI6I13UFgiK/1UscfjXqQjEhwfouWq?=
 =?iso-8859-1?Q?PaDVdHqm0PZZyJUnerZeBTqsXIv0Bo87nrjSfxxgeD3ISeYg7+GbvmYal/?=
 =?iso-8859-1?Q?Z+Xra7Oq34+54LZkompbugC0haXwr8AmTflO6JH5wHbePKqGgkSxflMVqK?=
 =?iso-8859-1?Q?jE7IYU5DEUznhkxJ03WXM4Wj0NiHagvS04i62mFanw5OGuMuh2h3QUAhT+?=
 =?iso-8859-1?Q?nZKYZf9F4h8ZABy9HbL5PFii40d6y6tWSZ4lSaJ5nhjlNeVb6qX/IkrAVy?=
 =?iso-8859-1?Q?gDC7F8Yy8VFbfnrbDCsKhbhnju54ZS02qGUbAd64wSSf5k9LlgB0vKcitF?=
 =?iso-8859-1?Q?0bB3mX+rMwUq+SLwpj7TwxCIdtFl1707lreXnppk2dCQCPSMtfdsjxNefr?=
 =?iso-8859-1?Q?/ZlcrvpqHaGfNKMvlC4ZklopRcDO74TXsEdpQbwv6caCuJLmd6AUxGNj7p?=
 =?iso-8859-1?Q?/fmFbh3O+vF4ljdSaAFSqns93UvXRmzDKP3uZiKejf3YAbwEHGCi/chmT/?=
 =?iso-8859-1?Q?nWwHYjFWzyEyef6DWNLyQ6rU+2BkqQI+G2HLbcbmGVm2zfkMMcYtc+EI3F?=
 =?iso-8859-1?Q?7RJ1cbWUrl5IYdW0DsM6VPSLTgbBDsSPisEWHtb804c1M2?=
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
	k5Eso6QTkqGBVFe8dVfwjvdMxpfoBK0pQlEx2vmhDajTXuFvRVLOWAQPteNh7ea4M2aT6qclSoEaYeP0nXDo2XfyCLJW5Y5QggFCpMOQyifPMqyx59UE5QEjpfAQZ4gFddtjmHaVSkGz1waTZK9ae1TLYRdDQA+E2PDay9mRgM20Q0BOhV2E6zvaPzntO0UDUUeibgSwhUuNMjeBkx7BN14kOlx0Lt9X9k2R6uLoTX81sVKTTwwtn/DCUnT/79IP22kKsblyzLIO0iP8CM0zeJVwggzbCTZ5peq4c6w6Pc+AJUlL7yrlQ314HgiLvVn5/AqlS7s5JnR2PHlytdqvEg==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5807.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f60e63d-7959-4a55-abba-08df4e22b7ef
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 14:11:53.1338
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: a/IXGnFSl9UgdlsSOMl9cF2TD94YT/xNatKHeY5BEQugT3GnskyFa9rOHl+/WrQvD/w3L/o5uyoEt/pMbBDHGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4713
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-5.cisco.com [173.37.147.253];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.253, alln-opgw-5.cisco.com
X-Outbound-Node: alln-l-core-09.cisco.com

=0A=
On Sun, 29 Nov 2026 13:17:49 +0100, Greg KH wrote:=0A=
> Then please quote the email properly, don't expect us to be able to look=
=0A=
> it up somehow.  Everything you need us to respond to should be in the=0A=
> email itself.=0A=
=0A=
My apologies again. I really don't want to disturb you unnecessary with=0A=
this detail. Hope the following is sufficient.=0A=
=0A=
On Thu, 26 Nov 2026 01:15:35 +0100, Daniel Svendsen wrote:=0A=
> at24_regmap_write() returns as soon as the chip has ACKed the=0A=
> transfer, but the EEPROM only programs the data afterwards, during its=0A=
> internal write cycle (typically up to 5 ms). For all but the last=0A=
> chunk, the following write is NACKed and retried until that cycle has=0A=
> finished. After the last chunk nothing waits, and at24_write() drops=0A=
> its runtime PM reference right away. When vcc is controlled through=0A=
> runtime PM and has no other users, at24_suspend() disables the=0A=
> regulator in the middle of the write cycle and the last chunk is lost,=0A=
> while the write is reported as successful.=0A=
>=0A=
> This was seen on a board where the EEPROM supply is a switchable=0A=
> regulator used only by at24: 32-byte writes with a 16-byte page size=0A=
> programmed just the first 16 bytes.=0A=
>=0A=
> Wait for the write cycle to finish before releasing runtime PM by=0A=
> doing a one-byte read of the last written address. at24_regmap_read()=0A=
> retries while the chip NACKs, up to write_timeout.=0A=
>=0A=
> Fixes: cd5676db0574 ("misc: eeprom: at24: support pm_runtime control")=0A=
> Cc: stable@vger.kernel.org=0A=
> Signed-off-by: Daniel Svendsen <das@emlogic.no>=0A=
> ---=0A=
>  drivers/nvmem/at24.c | 9 ++++++++-=0A=
>  1 file changed, 8 insertions(+), 1 deletion(-)=0A=
>=0A=
> diff --git a/drivers/nvmem/at24.c b/drivers/nvmem/at24.c=0A=
> index b9db13cc3e33..03cd83e5caff 100644=0A=
> --- a/drivers/nvmem/at24.c=0A=
> +++ b/drivers/nvmem/at24.c=0A=
> @@ -482,6 +482,7 @@ static int at24_write(void *priv, unsigned int off, v=
oid *val, size_t count)=0A=
>  	struct at24_data *at24;=0A=
>  	struct device *dev;=0A=
>  	char *buf =3D val;=0A=
> +	char dummy;=0A=
>  	int ret;=0A=
>=0A=
>  	at24 =3D priv;=0A=
> @@ -514,11 +515,17 @@ static int at24_write(void *priv, unsigned int off,=
 void *val, size_t count)=0A=
>  		count -=3D ret;=0A=
>  	}=0A=
>=0A=
> +	/*=0A=
> +	 * Wait for the last chunk's internal write cycle to finish before=0A=
> +	 * dropping the runtime PM reference, which may switch off vcc.=0A=
> +	 */=0A=
> +	ret =3D at24_regmap_read(at24, &dummy, off - 1, 1);=0A=
> +=0A=
>  	mutex_unlock(&at24->lock);=0A=
>=0A=
>  	pm_runtime_put(dev);=0A=
>=0A=
> -	return 0;=0A=
> +	return ret < 0 ? ret : 0;=0A=
>  }=0A=
>=0A=
>  static int at24_make_dummy_client(struct at24_data *at24, unsigned int i=
ndex,=0A=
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
Since it was introduced by later adding runtime PM support, autosuspend=0A=
could preserve the driver's existing write behavior. For example,=0A=
the autosuspend delay could be set to at24_write_timeout, with=0A=
at24_write() using pm_runtime_put_autosuspend(). If this seems=0A=
preferable, that alternative would require a new patch proposal=0A=
with additional runtime PM changes to configure and use autosuspend.=0A=
=0A=
Thanks,=0A=
Kristian=
