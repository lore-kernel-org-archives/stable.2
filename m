Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015437;
	b=ec/1xY7sr2NcHOoibsdqP+zU+hJwgtpE2U4FP81GqR+ssFLRuuVCOfutJYtJR/WV7xlZ
	 GH+rdWGPL3eRGj5A5aADAfeS4TK83APlVOkEwvD4fqo0RBV6OkOOvzIXADa3kTI+J3TAL
	 lLGh3Z2f/lciKiZ3nwKTslSPZWXQ7Dj0En4b0lCYHPECll27wc7nhM0EY/nQiFP1gvTrb
	 zIwT+zO+ORgoi5zSJ7wGwz9LgNWlfXYJlty5UFVfl/r6ULzpA0tHWRL5jxL2cw4QmTOWs
	 kCpwCze2/ndrgb9Fn13UmNk2YjQtocfpR5zE1qGNE0nBzzBs0TuQVbP6fnxVHv3eomA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015437;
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
	bh=KDjkSe4J2allH5rmAhMwTnoWT1BJNnfMId9vAbMdPts=;
	b=j7lJdL/iahRo/13TA4zYcwzpRo6y7YpgOXOi8OE+xw8zVTxf7vy/AMsvnCgVdoNcNkQN
	 i+iZyuzzV0sO0iSBIZrunCU7+NC0jDmQ7QGoPi1rPty0U+VvQ4bZXRT/tNdivJhuoYH+0
	 J8AlcoW/lo9Ca6aiNvjRJf5hGNyRFa/iqcCe55VkBbov5GkrrlyMyc+Xv230vzha6t89F
	 Y9oAotiBEa6CeTbp4+jHZMRdexnOfMmWOlQxQVKyrXUzk1OSb46HtRmc6c4Yelxsr58Z1
	 iKidOVmEF5M6N8YJaN78emrPOWW+gy6sOxvU0pVpHb3AVHNrDD+gzakr1fJxt1MuTcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FxSy1PkI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.42
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010042.outbound.protection.outlook.com [52.101.228.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674B3606A31A;
	Wed, 23 Dec 2026 08:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FxSy1PkI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L32wfy7CiHXpHEspBK5Soztu+gjNgYEVBaa7/Hmtn/TbPGn4Xf8ohuKLAmgOgAn3xdj5tsIqprtakxDfttdnlq6xTZ0/dQWH3gmHxE+5ksnT5GEtveM/ufa8dfJEZ0j1E6VWE2PC0Ik9e3fFBn3c+5V3sTzBS5viLoZWBbKf8LoCc2kZdjX0sK5t8sq4r14QNlPSTxTkyTXdQnWgxTY/jPQYDzVX42CnmjbEyULs8MseIDbltyY8SonK0el4UJaO41COkA8HtjnzNmNZucDp4LolZZnTXvzvZaEuLMSCQZg/ZUCitKbgO8+IwZZ1GUjuN6C3NvX3+C4I7Jo07FL9vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KDjkSe4J2allH5rmAhMwTnoWT1BJNnfMId9vAbMdPts=;
 b=UVLiAlSqy44rvmOTRJjtIO8RPORu3+TFpGPWISB/sC7SmpMKD1teyShlL9v7sqVRT9c2fuVbuI4rBNN7+z8Kqq8BmA8GfgVs/cPTMUFSDodz6wLOK6jcpPY5Zl+jC0E2ZgmsJ6iR7BNJodpwQ5IHS9H1oz19b33DL4FX2aLJwp1RD7fMffUc4qklmVCQTTqTiqweHuo5AzNQyQkgSSZufdJ9tv5ciMZzJziUw4nXCBxsjYN2LfKAIlgE6NTFvxWle8PXN12Seft7XDO4YqiLmpUt4jSTuCAiQhs77WVh4pAfNc3QLQ/G8/smuohNj4kNOqqvtylaziGZf/f7Ei5nww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KDjkSe4J2allH5rmAhMwTnoWT1BJNnfMId9vAbMdPts=;
 b=FxSy1PkI6YRVuh6pYEosQSSb26bBj9qrsJFLe8V+kH5Cp9wrnqaO7HrcTlm5u4HW7s3bYAg3Y9G906B9CbM2U7OEWZbBTS8/Xj88W0VK41/DkSueOiaHebH0uvWoMv/oRS+2r4z8P1rBtfU2aLLxn1GFGbCZDhYjg2ps/PVfa68=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OSOPR01MB766795.jpnprd01.prod.outlook.com (2603:1096:604:51c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:43:54 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 08:43:54 +0000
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
Thread-Index: AQHdkXK+EJ6x8M7QJEa+aSLa0aPOy7dnw3SAgAHPBICAALzkcA==
Date: Wed, 23 Dec 2026 08:43:54 +0000
Message-ID:
 <TYYPR01MB66032190E7B8C4CE3E4899698627A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
 <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
 <20261221-194200-re-andrew-rtl8211f@iav.lv>
 <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <a0dfa889-09de-4b78-aa34-af7ab981d303@lunn.ch>
In-Reply-To: <a0dfa889-09de-4b78-aa34-af7ab981d303@lunn.ch>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OSOPR01MB766795:EE_
x-ms-office365-filtering-correlation-id: 064801e8-c008-4ef4-885d-08df60d0e038
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|261022075727099003|261026121527099003|10067099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|6133799003|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 7ajiX7X3qDPfp5zX+Hie9JF38ApAI64AK0ijEMu2d55j7966OueDYSmoAAvLW8hvSMa4gO1zndpFGx/iwkGd2+dVQaLwntP0SVD8n5VK6aYDI3fIxWM2U7DCgYeMcbG8rV3m/3AFLPWpK4mLXjtlpTzyw4tPVLm909E3XMzDq3NltY2c+HUeSBWM9puJWi4aEetHzU45EciYrBTNDXtIT6i7GKF75pVbldzZ8pScxYvigLeSMLqfRwrzM+/paiAR0s4JChHAOx9299KDsuHkeZmeNs8iWNvYnnNrvfWn9p+0GR0bKYqeWtzja88B8ofgF7fj1aqusN5ubB54hXnFnuOVPG+f8K99W+ysz7a6etLOvE/7sy2L5LFXRdLcZ/P85HQU6ZFz5AVrstXY16ZDc8pvsjmXiEldTcL2KSJhI+iBzBr7RLQgRNbveRORrZFC4YMVraX/9xAWxYZX5CJzTam7UnPPgcJ+9m6wU/Wqlqx7Hp2H9rTaYVanNWEkaF/z1Amk2MEttF98bThPOLFN5njOZ8OIYriGeaHs3HfBpQg8aEv4fD+/ewny/lnhYHUR68dirKlzBB7DpUlUU5scANnh5uulzhSv9azlWTUZKEUVZw2vMR4lsUean6VzsjP//WBFT8T0rsTDs1w8cbYQzAfQmNO43hv5kjgtXDM73WB3HyfA3MQ9Qhb1e3ffGfuBzGscveANb5XZH01b6jh/zFbwbSV5uhlgtE/sJhICY94=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(261022075727099003)(261026121527099003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?wbZuTf0Rh0J8MKz017dE6YqqxyQWhgXCs1G6hCMo5911NJlqAlcvJveMdpp6?=
 =?us-ascii?Q?Ko4lzqiqyjhHA81OKQaPbBzlAn+a+Ag2mUgI73xe5RwK4eMpu1wzjqsJYC9g?=
 =?us-ascii?Q?ENhLJGmuNOiWBr1a9vKq8+M91mhZ1zbIfwXvdMnQiEWCZhjqXoRv2DYUdBmE?=
 =?us-ascii?Q?oUplgqjZFBWnbCpiD7doxYNNi0A8Bvy01t4xNhhPLmN+W77mx79pL8IPbjWx?=
 =?us-ascii?Q?xMtllv6WiDMGGU9e4gNyj4Rlop+UiXrDoZyTEL5aKkUOM4hwOrbQ2XurYevT?=
 =?us-ascii?Q?M3fILpF2BJNLeGS2Kqf7XEsb7qtTyw0i+0oO+dEr5sKBYyTb5Rxf3In7wuiL?=
 =?us-ascii?Q?CPi8lwjyXf70UyYKCPMyX8U/UDhcATW4asaEIeZ7ZabLQhB8/n5rk997PrEB?=
 =?us-ascii?Q?qJDmSBb2haS+AziROSK3+BLeKxtrahXjx0gumtRYz8XspPGH8Bs8/GZP7srV?=
 =?us-ascii?Q?iRRisrsRC8Y1DJBhhJPxi/5XPzCic7YsWRWTYvwfDib3O3y2HCS9Tpjiwgd2?=
 =?us-ascii?Q?VmUO4pP2qRHfeTcRpT0mRnK4jo1i7EaCZFb8wPYxynFtew7XqMuxP81z10cx?=
 =?us-ascii?Q?at0SPabClc7NaQtZHirfioDp0hS4ss3AMEQbhF4HpszedcfSW2zIAU7Pl8jb?=
 =?us-ascii?Q?asu9VJsCCycNf7n2X/Lgy/5BTBtM1yKdHXoZN5lxTtSROH/LcBCFfsgGKzm2?=
 =?us-ascii?Q?b/U0TLbViMLkVlnusAjS6prJZFzC19/4jfc0cmvAffvAgwu09y4EwrAlVEFY?=
 =?us-ascii?Q?ANcEdYPSsckKt7l2QKFStkQZrwFop/zbCw5BAebW+ul3wAUsdy2ffhsNVZtO?=
 =?us-ascii?Q?KXEm7MseBkLBMZxNQo0XIhDXq5qhC7oivtI0nXza2OOFXgiTgO+B2IlYtM75?=
 =?us-ascii?Q?grriRENIiR/1iE+PVFfVTRHGQ5jRYO1TCmE+mqdJ2bnZ0ZjizJu6yg0NUMCC?=
 =?us-ascii?Q?lOwnNvwTyyfb0ZRYUKFR+8DSkzaiX27kzvpF3vpKECx9IdF8C6uP4zsmG0R8?=
 =?us-ascii?Q?oX0VFhuU0dcR4XfpCY2x6nIZM46ytC25qkkij21pdc60RtCSB4paQKwBfLik?=
 =?us-ascii?Q?TiWLpRap0x4AIzesGkFgJTzB8WI7JEsPU5+yekuvouBj+MOFWMSv5VAeajyC?=
 =?us-ascii?Q?ejoTdMZkHOp7BkuzntL7HNqs023n93+SV95Hjmb9vbXzhJ3kRNBHtRS6jWxF?=
 =?us-ascii?Q?9eptmPei+dbWEGpqSf0x26LuGt3GFZ9PQ7RDGiPDwOm20Jo3xToS/zz96r5f?=
 =?us-ascii?Q?oyTnu5jlb07N0Hcr0I4mhPZMSgWrFfSZDgzAe9u06KFrxoRHOvtJCquQwbvg?=
 =?us-ascii?Q?qfAcrK/hMdIQ4pgcU/PO7GLt76xqF1zNUMyU7XIHqsQCY4b3gUbXV2nmTtvm?=
 =?us-ascii?Q?kyPzgoRw7g5NskWKF8kIFCOYxwJgnHWM/63GbUKU0O+7/NEer7LmloPDysKD?=
 =?us-ascii?Q?JpIBo1M9JBedFJogGQ3KfONbIcGF2Wk+6DjBhcS8YPSKNHwFx4QShFB6tE+9?=
 =?us-ascii?Q?inIVV/GKVVFle2r5XEDqVWhebVwMP3bGiWh4eLgM012iRljkd/L4KiMOD3ls?=
 =?us-ascii?Q?8qDCzlYf5B++E0mLgt4BRqF2UTKWVvEapV6uK45YBdQrpTU9NsGq1M9PggOx?=
 =?us-ascii?Q?WR0jiWYI12b9WpH1VgZtU1yCrvgpL7Fbvmus2KqZvvn73DJmmZhZSFjvPHfK?=
 =?us-ascii?Q?IiJXrzBJygYyU79hlQ/BKi/Ooa6Qc9KWIlDQcav6r7LRXCMBLbRG8aI9bYpS?=
 =?us-ascii?Q?O4Sd05azBA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 064801e8-c008-4ef4-885d-08df60d0e038
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:43:54.0943
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IC+rqfHUTP6LmuvAG52lc6cZnybd5yUzXnhg8IM2mBKcM3wMBhBbioIRVYlVn7sk8QuxyV4t1MA2Mah39S0atDTf+ajm//f1vBoBSmwfeFI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB766795

Hi Andrew,

Thanks for the feedback.

> -----Original Message-----
> From: Andrew Lunn <andrew@lunn.ch>
> Sent: 22 December 2026 21:23
> Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrup=
t enable on resume
>=20
> On Mon, Dec 21, 2026 at 05:47:17PM +0000, Biju Das wrote:
> > Hi Andrew,
> >
> > > -----Original Message-----
> > > From: Igor Velkov <iav@iav.lv>
> > > Sent: 21 December 2026 17:43
> > > To: Andrew Lunn <andrew@lunn.ch>
> > > Cc: Biju Das <biju.das.jz@bp.renesas.com>; Willem de Bruijn
> > > <willemb@google.com>; netdev-
> > > bot+sashiko@kernel.org; hkallweit1@gmail.com; linux@armlinux.org.uk;
> > > bot+davem@davemloft.net;
> > > edumazet@kernel.org; kuba@kernel.org; pabeni@redhat.com;
> > > shenwei.wang@nxp.com; f.fainelli@gmail.com; kmehltretter@gmail.com;
> > > xiaoning.wang@nxp.com; netdev@vger.kernel.org;
> > > stable@vger.kernel.org
> > > Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F
> > > interrupt enable on resume
> > >
> > > On Mon, Dec 21, 2026 at 11:02 +0100, Andrew Lunn wrote:
> > > > Please remind us about the whole issue and specifically about mv643=
xx.
> > >
> > > It was Biju who asked Marvell, added to Cc. Biju, could you send the =
reminder?
> >
> > As per the analysis,
> >
> > " mv643xx does a phy_init_hw(), resetting the PHY, it applies some
> > ethtool settings and then it calls phy_start(). Since we are calling
> > phy_init_hw() again during phy_start(),we might be undoing the ethtool =
settings"
>=20
> You will not be getting any answers from Marvell Engineers. Platforms usi=
ng mv643xx have been EOL
> for a long time.
>=20
> So it does a ksetting_get, calls phy_init_hw() and then does a ksetting_s=
et, in the middle of the
> MAC driver open call.  This pair of ksetting calls obviously only preserv=
es ksetting.
>=20
> Typically, an mv643xx is paired with a Marvell PHY, although it could be =
paired with anything. If
> phy_init_hw() triggers a hardware reset via GPIOs, looking at the Marvell=
 PHY driver, ethtool
> tunables downshift gets lost, and fast link down. LED blink patterns will=
 get lost. Interrupt
> configuration will get lost. It is a deprecated DT property, but still us=
ed, all values set by
> marvell,reg-init will be lost. WoL settings will be lost.
>=20
> So it is not great to call phy_init_hw() here in open, since the PHY was =
connected in probe.
> Once connected, it is possible to access it via ethtool. LEDs can be acce=
ss much earlier, after
> probe.
>=20
> Basically, phy_init_hw() should not be called other than soon after probe=
, and definitely not
> once the PHY has been connected and thus exposed via ethtool.

OK.

What about the below changes?

It makes two changes:

Removes the reinit: phy_init_hw() and the ksettings get/set around it are g=
one from port_start().
The PHY is still initialised when it's connected.
Moves phy_start() into mv643xx_eth_open(): tx_timeout_task() also calls por=
t_start(), with no phy_stop()
first, so calling phy_start() from there would trigger the "called from sta=
te" warning.

--- a/drivers/net/ethernet/marvell/mv643xx_eth.c	2026-12-23 08:37:41.981935=
371 +0000
+++ b/drivers/net/ethernet/marvell/mv643xx_eth.c	2026-12-23 08:37:50.837749=
914 +0000
@@ -2318,19 +2318,6 @@
 	int i;
=20
 	/*
-	 * Perform PHY reset, if there is a PHY.
-	 */
-	if (dev->phydev) {
-		struct ethtool_link_ksettings cmd;
-
-		mv643xx_eth_get_link_ksettings(dev, &cmd);
-		phy_init_hw(dev->phydev);
-		mv643xx_eth_set_link_ksettings(
-			dev, (const struct ethtool_link_ksettings *)&cmd);
-		phy_start(dev->phydev);
-	}
-
-	/*
 	 * Configure basic link parameters.
 	 */
 	pscr =3D rdlp(mp, PORT_SERIAL_CONTROL);
@@ -2467,6 +2454,8 @@
=20
 	add_timer(&mp->mib_counters_timer);
 	port_start(mp);
+	if (dev->phydev)
+		phy_start(dev->phydev);
=20
 	wrlp(mp, INT_MASK_EXT, INT_EXT_LINK_PHY | INT_EXT_TX);
 	wrlp(mp, INT_MASK, mp->int_mask);
