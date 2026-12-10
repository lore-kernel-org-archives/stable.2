Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796865197;
	b=WzNVIeEnJhoQgq0dM09r3wGU7umEbgncMp4SXlWFYO0+EZd0FyIH/aYKBp3Rz2Pg0+5C
	 HJrtnQGBbrW25d7qp0JxQDmuezcX/0vWnUGVAzM4MXZhi96zcXf67sukUjDlvyHMiNDp/
	 nHzlI3uDwksrUgADN60qRloK6PnzKFHZbVPtJcVrWko605VFDSxc5PaX1RCktv4x+Ml3B
	 xE8XgiTFrdGBo8msOsc+Yq/BdNltQDMTmafKSls2SXVyG5gxR2bmidOMtkj0RGzNMSJ6z
	 DX72Mp/7OHD6X9k2sHrU23Iohc+XKxwl7Ok83k8KpQi8bBHd/fHpcbaTJ5xkFNd7buw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865197;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=yY4pNj1yocOr3IfqGvYyaXE0ml/sDfFtZ3Abfv4rqPI=;
	b=L2TmPpdvoAZCiMWQyQR12aAMj3uwXKs69H9VcepEgrg0F6qcTszjV8Yb+w046MWyiHME
	 22mSKfxSbSv9UFV43BATDVEGzDdu06qOLYGmOan2/UNLQR9Tsz9jSWtIUS6FaqvJQpaXc
	 xXXBzEJl0RNdWbxSVjDIQ4f62EVMeoargwFxtPRhhPui9nMIARCm5horZA/hodcebyH7J
	 sNcrclvvz1fPv+skIq3S89O1+QvQEyUpTHrf4tucFe+F4W7pPzJWlAoqD/Ve1SNrIv5uY
	 NIlCZ1CT3g76qga4q7PXTB8aGvL8WpC90R0xtMlFK7kk/3QCyGSfZUqBCvmi3kFUkFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MlPvLWwg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.15
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011015.outbound.protection.outlook.com [40.107.130.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E5606A325;
	Thu, 10 Dec 2026 01:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MlPvLWwg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PMPoeVU+pLEXVxghM4Wv3i9R0WsY8Cwbm4lH/GioLiSkI69kxC2KGC5zt0P+JVaE44voveJf9pg3oZ0fQBZ5pmgW6t1E1ZFBoIM+xLaR7xL9xFTrggpVThIqKKm3JXd4zzB94Eeop1w8tf5mF/ZcOi7BKNhP6zpwbFGx39+ucU7pG9SbpordaDyCCdF40icb56po+m00z3SiFJ9h3yL5hAeKdElmIzobE9AGHnM8TUJY6grOS5Fv9DDkCdutkg3x2JenssLimfKGPtAroAK3S+Ralq9/fjyaUlN+NSAKgSVQO8pD+i8S8TVSJq5L7NfYYSXelCTb30ThjzmCMYpnoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yY4pNj1yocOr3IfqGvYyaXE0ml/sDfFtZ3Abfv4rqPI=;
 b=d06O2DUhIOcTPGaYhVvvli6hyQ5i7SKbBkEkD7iZUWLrvmnQbaVlpi8Xg4eFSpMWbnqDGLtog911SRysqIK2RBY6z8FAAAZN6HVPuD9TvXg0CpLY4JpDsrIRfFjP1ev4Bf1TQx3pyrSWd13an0aIsqZLSsZ5Cj3SoZkxfTs+Knbcrc2s1rsbX0QgcLDFMEuiJglOIkS+uljZLTMRjsyZU770NhIqsOMO38pXvyxER9koQBWIZTqHcCvmu+WAaKpXPTzL3sh/ctmubCzW+Ad3MQN2cgUMrlLznIqNBaPCDGEUfIZeC6qay78yOfTepFJpdN/+TQdDXF1YeWyW/tUbkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yY4pNj1yocOr3IfqGvYyaXE0ml/sDfFtZ3Abfv4rqPI=;
 b=MlPvLWwghobWtdZfugYzuMm/QcQlGAhrB1HIg9ufxVEMZ3j7GeOSpgttxSVm4vItscOOqiV7ZsV8rJcFb74R19E5/gvGiCm2dHP+nAGutJKa0iinI9rB6jSTW5d+/CJFM+nvxaKFv9QaQ/NzEMAgUMHEtOaTT+l3PUPxCNChOu5DMwzHf0OQxE6Q2/YANobWBGqsepsbrysDnn+ou6eM+SYVr4v5bvQFE5PExJpgMgnjAl3eV2NBevoO8onZxVI/TNuU5OEMbbZLdNYIjR+sWaqMDbzQjQjAdOoaHTT8gUOHYrwmhxVUPOX5Jf3/jU6tlxOrM3PI5492I8/EpYomAA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PA1PR04MB10357.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 01:13:13 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 01:13:13 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, LnxRevLi <LnxRevLi@nxp.com>, "imx@lists.linux.dev"
	<imx@lists.linux.dev>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Clark Wang
	<xiaoning.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, Claudiu Manoil
	<claudiu.manoil@nxp.com>
Subject: RE: [PATCH net] ptp: netc: Clear TMR_OFF when reinitializing the
 timer
Thread-Topic: [PATCH net] ptp: netc: Clear TMR_OFF when reinitializing the
 timer
Thread-Index: AQHdh+quGL0h6Nb0K0+gJZmaQogAD7dVdpXw
Date: Thu, 10 Dec 2026 01:13:12 +0000
Message-ID:
 <AS4PR04MB9338801D36892BDC95EE57B888542@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261209143615.312548-1-stefan.ghetu@nxp.com>
In-Reply-To: <20261209143615.312548-1-stefan.ghetu@nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PA1PR04MB10357:EE_
x-ms-publictraffictype: Email
client-request-id: 994c8ef8-ea1b-429f-a638-2c66d5231af0
request-id: e27ba3c6-1ca4-494e-6459-08df565ac32b
x-ms-office365-filtering-correlation-id: e27ba3c6-1ca4-494e-6459-08df565ac32b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|22082099003|18002099003|38070700021|10067099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 4M3yn3wmLf08p6Tb13sbqTBChvPDxarFhu0Gf3/dZxOwSjrC7EOXJ6yyDx+GwqHG1gRnHza5YtD1Qt7C+hMJWux4lz5/bNSm328DKEvZboZ7XAXmTUjyjUvWiss03R3OeZmt7I2KmX7/TP6ZuiVIXm0imDJHVgjov5+8mUOYFpJ477InDx+P1KxzQnjlxgH3uYaKfB7/v5STgZYFopeQ7fUzoKClc0ChfC3K6BPtykBa4N88yrRDb/BPchz+pg5C8mLWugOoOw51jdBg6OtTKZZIkODRGLTiKIm0MUApUpApJWBPoFt3Y/ppq8pp/jGTKboLQGms+s6pcS/urigiziPOw3UPC0aA/CzQB3iH1dll4LrWkkJhImQen5YRQAsEoJ+8YmPGEo54SwsrclSjyq/ksGKotAOnTEPJ8dM8TUDTYikNVYYYy8pi4Q6lXWDyDbdXE2C5QeJHAe7EHqaWQseZqLcJBFPQH2r/UOjwIDlmOntkBwZ5F3WVf6znDYdTzTRS3d9BqnxnHkHK3D4PcMFjqBOomRGI6Kf5Niiegn82VNNlMm/ReJ+U48lVpyvFaSsM+EHFbzemZ6S1bwSnco5KSAqtRhgEDANYhLyPjLw+812eYcRMfNru1db2MCKJaIrqz0FsmzChRA2K50ArB9WRxLSmoZQdXAurjOPdqjo5DZb2sLZM3q4legrC+m5abusSAhrvt6ycDCSBjvCLEw==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?LZ98pHmUlXi6ea/Ap6zUtpWADz56f6DOqgLjHLgKl5fASUID1/c6a6THWnwB?=
 =?us-ascii?Q?vL1hDdWEghEwhJ7u2eaVnccaQPQNtJMl//OECxJeX1ndXTKw8omc1jOwnxDs?=
 =?us-ascii?Q?HDs5uwoPyfoWZ+1eFKsnuVn/EHCfeNDeT+RFFwkpHTaoYm2j2+Fo85FjgVzU?=
 =?us-ascii?Q?80Iw/Hbuv82ONBqzJ+cbgufqpKy1kfWyp+wEB/2gmBO0rLDyl+F8qD+3kme6?=
 =?us-ascii?Q?Jx+IHkrOU8o1uUNFenLLHw73+qDt+Oe2l1bIQFp8f+L2ojJOHjFImgifXsyI?=
 =?us-ascii?Q?d2Sq+p8As2N195WUlll1DNyKI224ZnP/9ZWvoKPPd2HdiA1iS4CdEhb40yt+?=
 =?us-ascii?Q?0wFQr0ul8OxY7eAPoeOZRoT0DJz3Md81hH3uoTCWaK9TFvdnp4by5cN/eAqF?=
 =?us-ascii?Q?XBFmqTnE4gGWbsN9j2GR1tc/ZknNKW3yBTJ948v2B41LXazjr5idp3iX0tje?=
 =?us-ascii?Q?YWb5vfJvzicgLOYEnfokGkOEbFhhaGiATuzACQ7+SfBC6H/6rp4P6xzDEPe9?=
 =?us-ascii?Q?DbtvzaFibMxL0qTxIKDKTqdimgEjfDmCFfac3Kqaf9uKhSudchBeOzDXl86T?=
 =?us-ascii?Q?3SyDmihV00+Smf5rdtimQ/+/JC7YUXLqp8/pxgCM0/GtjZ3q2rKDJoTjeCim?=
 =?us-ascii?Q?WbROE2e7nW2OSrMIo8viYdo9fgxNjHa0XDMWClVH1sBc+LwLkuT1eaGhDCX4?=
 =?us-ascii?Q?YYfv1jHpCL9o/BHbyjWyrUeaWqz08Bz3M+rRNdIOO4Y+mIWPy/Ab9pmHcNNP?=
 =?us-ascii?Q?7ESxvjHPxhWzi1ry1o16Tggm2QD6MQ/eXhqOWbavhqS88haHOA28KUdN/jjG?=
 =?us-ascii?Q?LLm3xfHDbdoZdziEDAOHzpq5JS3jGf98p7vpze531Mtx8+ctxprzR+QVtnSY?=
 =?us-ascii?Q?IspZWUQgDsOzWEDTrHuHNh67+646YF2hE4AqUIbkWScSVLl1O5t1cF+OKgiD?=
 =?us-ascii?Q?8LklXU/pjGJ1LMikyL/SnrLC/Fki4cGOPebXRiK+bLpiP+kHtklUlk5RdJfl?=
 =?us-ascii?Q?TB4yTxAXTL1xvcZvFR0xrnbJHqfu1NPpEFmxD8Cw4xS444tYEx6MwF+KJXmM?=
 =?us-ascii?Q?T23BPKq4iX+iVA9oyNvgygIlVuXvFdmSYi3Ubbz1jezq3FslB6ORWQaEsv3b?=
 =?us-ascii?Q?mM78r3S7q5xGyVFFa8vfJW8CqNIZDNxjdVt5LXa5Lm0HBw6vC6xLAveOsXan?=
 =?us-ascii?Q?ZLy38bOuOSLlquRI6xTYiaV67MGbA8ksXWfhWDkDqlwhyXsb9pJUEBlOkcfJ?=
 =?us-ascii?Q?Y+8DB4wMVaAJoCtmIETHd3mY48S8NlharG5+fmai38m0PF6ewwYh/fnK7vb2?=
 =?us-ascii?Q?sY7jhcLlq4qdXBtqXtFmz1ce0WTMG7XBtMpRyr5hpTjSBLcjzr7k+zmHb/Mc?=
 =?us-ascii?Q?/LaLb8a7f2nL3It2cVLxr1ZMPV0rBvhuBDk0jWXmSC+VtONVIQzCiBUVGcJa?=
 =?us-ascii?Q?IkV1NfFMNlwyBXdRziV1Uk324r3NT5peR+cfANlkqWDDEEOpJIKYyyXGE9AZ?=
 =?us-ascii?Q?6FzmFk8sRPcKRQf16AobjOSfSAsyFEG5cRMVf7hQOflA96oGRWfFhW76F/z2?=
 =?us-ascii?Q?elbzMXoNoeqnHyo7oyueV46Q+SRR1DtDrCR7I/dEL4yLMRn3SeGghIq1Tw/K?=
 =?us-ascii?Q?732CIHitCZ5JR7pWwf9voSlZWbUweot3qwHNXIU1zO2lZ2vm5X3Qk8WExSy4?=
 =?us-ascii?Q?VQw5wDYenIjVhZtBiTzigKGD9YFvAsQiq46RMH8r0tBqBhg3?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e27ba3c6-1ca4-494e-6459-08df565ac32b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:13:13.0024
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GE2ObGyCldApoRczoEn2TOR+kdKo0FcnEsoWzlXXhkDswGiCAF2ji5JZs94JA9vRgyAeimi9hOHJW5yHR+H4bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10357

> After a warm reset, the NETC timer clears TMR_OFF, TMR_CNT and
> TMR_CUR_TIME, but the timer clock domain keeps an internal copy of
> TMR_OFF. When software re-enables the timer, TMR_CNT restarts from the
> value programmed by software, while TMR_CUR_TIME still tracks the stale
> offset until TMR_OFF is written again.
>=20
> netc_timer_init() writes TMR_OFF before reprogramming TMR_CNT, so the
> stale internal copy is not refreshed. This can bring the PTP clock back w=
ith an
> old offset on reinitialization paths such as resume.
>=20
> Write 0 to TMR_OFF again after TMR_CNT has been programmed, so
> TMR_CUR_TIME follows the freshly initialized counter value.
>=20
> Fixes: 87a201d59963 ("ptp: netc: add NETC V4 Timer PTP driver support")
> Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

Hi Stefan,

This patch has already upstreamed, see commit
c3f2fc231a39 ("ptp: netc: explicitly clear TMR_OFF during initialization")


