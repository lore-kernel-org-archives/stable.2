Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798338559;
	b=JQVHZGdkPw4IAB6rNHHS4gk5wTgWN/mx/qQlXNDd75+4kYBspmO2gAVCSSuppAzgMGIe
	 ncs1ReE3unXBxD31XfJhRXEzbLzVGrSGJBlP5ysAwJfhTaZ3LMapu9qTmlJ9EVlwenfMf
	 GY2WoSJ8NmoKnXJ7R/5AqJz2C3mgBLtsfP1FcJqGXC0mi8/XeJ594Ydwhf1BK9SUhnOPX
	 +lVyRm50tJctUhwEpl1OBzUY5GZaQt/Mh0imLkw4im9lnE/SP5o1Yn9TGD5se83bemrFH
	 CSz/o0mqks5Wsfp1nRyDI8uA96og909aflpDrrrBCB7k37r69qK+r+zIEvGkZGqEGEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338559;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eJrRTaZbWJSbV0NN+dSU6q6W6ARuszF1QgOqv5mzGrg=;
	b=u2JhVTdVD/6Fqq3L8hpcXaJXfVBvMg+vd4npoNkUio5HES0exetwsoGiH2tE8YmwhUK0
	 sM9WTw2iajiH3Z1W4R0jGsIZoj2wGxDXFnJ2mqVQVBPyt06eDSTazV43jQ3tVefzNmOil
	 Nr9lGlZGHGBqyUngoxwAhIFfUWYvq/cKt9No0IzGhtbFLZIYlMXSIQ9ge2AWZGtk0Udk8
	 zycd5RUE7cyPRDQuqIJ+9cEOthZ0PrBcm/WCmovE7RvZJzKvZuoHCRWkW7/x9o2QdDQrA
	 MOXKMopmPr0pL0geuH2ReJKgyD+hkRiqldL8FdSBDyw3bPTLd1DwaIKDGFXPtvf2GaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nRG2WRdg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010044.outbound.protection.outlook.com [52.101.229.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A672606A31A;
	Sun, 27 Dec 2026 02:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A672606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nRG2WRdg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AoKbM60f88KXQAUXzoBQFKYuqauUxOuwuzzsEVMmcGZc2yVbIAjpBl5HX3GrLxZviDQWLmbI5ki/6vUXtImhJYPtdgAvfYTPc+JhTMp1n4jrXCcMLKDyynq649fgzBlD7QrqKYWBxfVYJSgc6C6z5Um204BaW0+5cj9NLiw2D2eVWN0fNV1cW39DhLNofO0pXhLc2TGU7pEroonJW1rn+lZiyq5NBEhdTKdSXsqWMpEBPxah2CbY8aI9c+pCX4ip1EEE4MM7l5QXR2gs9EwnrjIkdq0xFJUSfE4vfoRl0Egpz9t4DXvTXXnwPGIOCku+Xfm+DI4eR39s2Sn8i5Ja2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eJrRTaZbWJSbV0NN+dSU6q6W6ARuszF1QgOqv5mzGrg=;
 b=Tr0/2dD0byPllya1iJoTmzJE6oStDsqyaITfElxmoW7sEr6wkjLOKqCfcjTBMEcmoqiWW5YIJdOD6SKDYlw/ToYkYlLxFHdHGF0LApcw+S5S0q9HRu8umMotQwEgQSiXqa6leIgn2pUxZ7XhJ1w2cZUU1OKnD1xdz3U7Xt3T9qMd8wus5P+zzoeacPxJ8/WdL73tawXKd+QvZv7mCsuBsBTM2CRw2CV5eCKbmzWchijuZeYw9ACTIKoKLGXY7m5/omhffSOTDh5ozJ/pAr+nGU0VDLVQ8O1TofYPXW7MixspAj73Dl387VWuQe+L4ak7nA3t52u3YKAZAbML1lSg8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eJrRTaZbWJSbV0NN+dSU6q6W6ARuszF1QgOqv5mzGrg=;
 b=nRG2WRdgkK8Y49OCCuV0pyEQZ5g00OTMt0J/RpfO4mj5hfVB6LoYmUkFxR/vjYqZn4E+XKNZ6yMlpXvh0uD4xUjRCYVibudzf6RCbeN6HJUMKrxfQy9v5CTsqGrnc4ZZQGLXtA/E5rK98lNHIkK77ekih3jTugxZhDWz81ttX30=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS7PR01MB13878.jpnprd01.prod.outlook.com (2603:1096:604:36b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 02:29:14 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 02:29:04 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Andrew Lunn <andrew@lunn.ch>
CC: Igor Velkov <iav@iav.lv>, Willem de Bruijn <willemb@google.com>,
	"netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk"
	<linux@armlinux.org.uk>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>, "f.fainelli@gmail.com"
	<f.fainelli@gmail.com>, "kmehltretter@gmail.com" <kmehltretter@gmail.com>,
	"xiaoning.wang@nxp.com" <xiaoning.wang@nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
Thread-Topic: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
Thread-Index: AQHdkXK+EJ6x8M7QJEa+aSLa0aPOy7dnw3SAgAHPBICAALzkcIAB9saAgAPeeeA=
Date: Sun, 27 Dec 2026 02:29:04 +0000
Message-ID:
 <TYYPR01MB6603B10D5CCA595EE9E237B28623A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
 <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
 <20261221-194200-re-andrew-rtl8211f@iav.lv>
 <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <a0dfa889-09de-4b78-aa34-af7ab981d303@lunn.ch>
 <TYYPR01MB66032190E7B8C4CE3E4899698627A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <604f4fb3-1a87-413b-a4f3-a4eb0c9fa903@lunn.ch>
In-Reply-To: <604f4fb3-1a87-413b-a4f3-a4eb0c9fa903@lunn.ch>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS7PR01MB13878:EE_
x-ms-office365-filtering-correlation-id: 84d7c591-1992-46e0-6ee1-08df63c12d03
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|7416014|1800799024|11063799006|4143699003|56012099006|38070700021|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 tG2tX4MUEH5kRSeSmx+m9rVgtrQC/bG9ZWqmcjaavPQt4X6TOKwLW7NTqAdMQ/dwfpw3VFcZHjcTUONQQuQE9mkt9cMFrShUcqVhrcI7XIbFNwk7H+5PmivweChCEsLJlWrBNLjo3rFPNcIp8mFIpplQrSR9V+0yWjcy3xYYNRotvGox48THrgCp99KzNptO/URxwVDsOpMXijRmQziGqKHzh44JmHSCiOIbp3DeibTkTJgrQJhIXWBYf7OinC/DVXYchZlmSk0wgBeDJS2YFp9VFD7TN7lKWrx7QMLDvUcNYUr6aZInGRroegB6xa1fno0OaToGaFMqBXVgSJgEZSW4zWoz7u6wJDlSgZVfRoWYfu4IKAVUz4fI2SALnhjI9sXPYSrKOavO+6Xyi9Q4ty+urUYXGmjxHI+mUzFxtbz2z6CpsfJzALmtbuasgfd2IFOeA7hJtsimXA0943ooCQRDoaXAHGbFk8TNTxZLBBDMNW8NvXBbwDGvessuTBZ6elqjzDU2KCPX1q3ZUmIk1G0lVw3abaEcNQnbZeeHNgiohtH1Vk7kh0fcVQUjHPcCAybSM1Pf1WujU2VKM/0B91Mo6HirGb7l6SvRhkrSqwDuLnl/ANhXy+lGSTJzh1OQdjIoqVveu6008iBLHPwDGLOR/betDuuuvnF58XjtEV2/mMKYOTRizBpGfDgRl7gO9KM+P8UIN61yHO45oTD5b8oqd18MqfRWd0xAfkSxGRY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(7416014)(1800799024)(11063799006)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?kGyFV97k6Liy+tIZhPl8EOPsyGbUhheWlYancjjkBWSSMc3/XlNrACeB0vqK?=
 =?us-ascii?Q?ajNth++bzdGJ8J9dtmYrkniBMLSK79SAhJGkuRWjButtSqJubs40yOZrPhzf?=
 =?us-ascii?Q?v2IOyJ0Kjf1tyx0EHSpz/cphwnbwKbaKatSCTuWhhDmPHJOyiNr1vniUmBnt?=
 =?us-ascii?Q?YfUmg1Sg578/iox1Z6phgNVw69lVHhZeWvVLF1jT7rURMHLUW4JPV0rUazad?=
 =?us-ascii?Q?XJC8/A7yoBs267MSYeJLeXERq29PiZKqIj/rZQpLoDvzrIqHRirI/w/sR5yF?=
 =?us-ascii?Q?vuHwQw+A/sVPC+0ry6YII+vQ0qDWpV7xss9mbXZL5HAmiMGono6byp2/bU2j?=
 =?us-ascii?Q?Vv19DN0hsSGxWAhFD7PEGUjITKyzmMmr+OVM47J5SJfhSpts+63gC+xKX5rz?=
 =?us-ascii?Q?jQmdGi+1J+afWg3uv1j1E+qvty93WhQVYjTTiBDP6bOSZf6NZrpv5qtgps9B?=
 =?us-ascii?Q?QMQL4Sl9XHrXdDDcayGyfzVPCPhtrz1p5UWgw+eMMy/ldbUXGD6ayYiYPs0A?=
 =?us-ascii?Q?Lo6mlKz+4IDmmIaUNzfVQZysOe2xluSe8xCYDw5wDj4/12G84tV/WZSrvXrN?=
 =?us-ascii?Q?T5bWrpDGpc7rGbrE/C3iELi2poIKxVj5YDYzYH1m7IoH1zkMiEB8Iqc36UBS?=
 =?us-ascii?Q?WcDDOyeiEMnYFwWMy48qaoJ7uRN4d1KESJpZlCIcIcMe5Yo2Tx1bvJcfWfKu?=
 =?us-ascii?Q?H4InA/BEvFq19i+iPVi1igvvntcL6p3zyQdqXWfhsjTTaylLkuWXvEsOBUde?=
 =?us-ascii?Q?yCb2pv8vevZhz5b7pHdczwp3LT4PyURVRFnNMSskC4tNBP+HGVsMw3CabCn4?=
 =?us-ascii?Q?C1ap8eX+zQ/KG1LnVduqz0Gjk1OO+VxzqE/PR8Lw3KGVkZZPo5h8MWEZD+AQ?=
 =?us-ascii?Q?NqvvQZziG6Y/jpf6PO1Fgh7fLbi37FS5f8MozYiOEtmrnEVs9/YvTLyAwfwQ?=
 =?us-ascii?Q?5a/Lc3WREbD1JehHMlL8H4gHPLXyfMZ6Po+zB55YdWAfBfACSqCCIKWRw64P?=
 =?us-ascii?Q?sepy0ym6ZtvmR7UL6XVf/PLD4TPccvbtWVKYcS9KPMohDHPpVZTN/n9T4mAC?=
 =?us-ascii?Q?zWGBsHZgBub8wgfwM5StBGs1dLRlGs1H66XSEgo68ocntn1G7/TQj3a665Hz?=
 =?us-ascii?Q?CxnAP1rOeW8me+ZMmis5nz89kDRUrZPgjlzei66Wk2J6WWNSGxcslHrE6267?=
 =?us-ascii?Q?FVwtNOCCsQzWg6mlLG4xXgSJfvUBJg2uHH3RojwqEnLh2fr5ewVFb/zZ0C5K?=
 =?us-ascii?Q?q/ZPlBMWZ/G/0DC4CZglBsdFfEYWDXzb2Mr0pnVRWpSiOI/nfjC3dwsL3y3+?=
 =?us-ascii?Q?ESRDC8PZt/pFzBS6kUGv++5GnZXhah6csWGRz0x1bkq2IShHSeIFd3m/BZmz?=
 =?us-ascii?Q?QvN2GWTqbqMHRwZdnR/nrCbYGINKdyScUgtyeUUhU5+Y7Rp5g/aEn6T7yiA7?=
 =?us-ascii?Q?uZOe458GZQ+51o4WXDJ6VhAoqsXClz+mCpHJx5pfq4dYl8aDErd7NLGGPCNm?=
 =?us-ascii?Q?85I4pRXELupH8hVGWaTQ010KpDva6IWZp6A6gBcF9pT9HCOziWB4lAKaZ3yG?=
 =?us-ascii?Q?0mP7HWU2VIaMgA/q/k8Sr+AHNJX/oSI17y+m6MyKa+nE1a7aa8y6HbeZrQCl?=
 =?us-ascii?Q?tEw0VEEuCLuM5Y0OW0WEz5GUYn2ZXcfhrq+XLDQWkqGmbhMqWfzM9i9eQBzt?=
 =?us-ascii?Q?o+ja26QyTwm7wPG/D3wr9KV1TxHMBmhi5eyq5m+wH7Pv+lU6ilrF1pIJ17L6?=
 =?us-ascii?Q?v++33nr6jg=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84d7c591-1992-46e0-6ee1-08df63c12d03
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 02:29:04.4368
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R/ZxO9HBW8yA/NEwLAoZciha5JgRFWjUWFYVtrtCe4MnFRyJpHMeyrhdjXxpr0p72fXdoERhiXPYSqqF+lxddfZ8jJl9nb3KFOj4UmBOsYU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB13878



> -----Original Message-----
> From: Andrew Lunn <andrew@lunn.ch>
> Sent: 24 December 2026 14:39
> To: Biju Das <biju.das.jz@bp.renesas.com>
> Cc: Igor Velkov <iav@iav.lv>; Willem de Bruijn <willemb@google.com>; netd=
ev-
> bot+sashiko@kernel.org; hkallweit1@gmail.com; linux@armlinux.org.uk; dave=
m@davemloft.net;
> edumazet@kernel.org; kuba@kernel.org; pabeni@redhat.com; shenwei.wang@nxp=
.com;
> f.fainelli@gmail.com; kmehltretter@gmail.com; xiaoning.wang@nxp.com; netd=
ev@vger.kernel.org;
> stable@vger.kernel.org
> Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrup=
t enable on resume
>=20
> > What about the below changes?
> >
> > It makes two changes:
> >
> > Removes the reinit: phy_init_hw() and the ksettings get/set around it a=
re gone from
> port_start().
>=20
> Is there any hints why this code exist? Why is a reset required? The comm=
it message will need to
> explain why the change is safe and won't cause regressions.
>=20

I don't know that it is. The reset predates git history, and I found
no commit explaining it. d0412d967032 added the ksettings get/set to
preserve settings across it, and 7cd1463664c2 converted it to
phy_init_hw().

I'll drop the removal of reset and only move phy_start() into mv643xx_eth_o=
pen(), to stop
tx_timeout_task() calling it on a running PHY.

Cheers,
Biju
