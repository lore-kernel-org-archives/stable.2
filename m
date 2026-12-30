Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642889;
	b=Nvtc8UHOEx8Ti9ZFHudavg8cu6AlpY5I8fheH1sWO49wr/Ys0ZRIVh83ZrBpFeBLOXUZ
	 LNNuq71PM2N0VrNY2zTo/H26vmmkDZRWODQaCqh8JntjLcNbLTShBlXjHT53veJx0v34n
	 3TXoOdFpP91BEcb6NpBRMf6H6VJ+hy/tgEZ0D62w7UkVHJoYStTOE16QsqrizLLzD9e9I
	 ggpfUfxpc2qOI44KM2c+pQ6S41UM5sqMVWSLvMpwbGtPRJUpsaSSeEDf7rPtK5bu5TUsR
	 lZTVPBGK1hed+RyFJMjLPOrtq4kqld0p8hcKu2EbBxpK59qsWxvrqFcvjgBk3Ipxdag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642889;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KE1HEZXjGMjOkRxPlXmR3GKJrKZCEZcqD/sbEZKLsP0=;
	b=zehTI7QiYe8etLlf3J9xKA9p9/3yYqsMIPUTazJ0nXjLdVRhUTaWu9F/GZecjvxk1PEh
	 F9W9SC1GPM8Shj7ArZJZiFyYWgkH0/kQ+fZReQgI09qhditl0pZ8S6tT4NmiU42mMx8mO
	 lFB+FsRERSomgmo2m+gLWmwKKcDxMF2FEsNrZVjeiWjjRjip1Q0Kt+rdoQgAkqjTmsQL5
	 RbJ1H96MQ8KyGzp1h6PdD2GzRoCKaYnDNRXxqXS6CC1T/SNlzVrFUHh1qr3haLdSsJQSA
	 LkvCRwhwWpGqCJjroadMLxLOURDWbUvC/vsyeUdCuLRRtM/uMEZg5+B2JJy3tZr2f0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=I7Y7qaLQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.40
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012040.outbound.protection.outlook.com [52.103.32.40])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AC4606A687;
	Wed, 30 Dec 2026 15:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AC4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=I7Y7qaLQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mL+sfiM4S2Q9zGnyIRtUJBzQGMdzTy1+LUVdlSrlfNpj3o/B/Iqm6kHaP87cSHiBAz+vlIQCKNUsj8IIhYzPhoYU2ZPw1FY+2j6Dtn9rcGDrIcpNtRdqgIk5zRcjITTYwvBg/wEDsOxPLJAJlzmRQd6wy8HOncqw4zzN3Bbd5BvHZ1LcCc7aDxSy4JWV4G463Ayp7XjE4n50E5tbQ66EXnLFVs/z6TyOfmXwzboOmXe0/Z93gMcydas/eSKbHbu7Uffpdv2SRRMsg8UIvpNPpmpqBnr8RiiS93svZgpb0digx/Og/7umdjZ+xKmf0HMh1kxaH83m7J6e8CVxTUL+tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KE1HEZXjGMjOkRxPlXmR3GKJrKZCEZcqD/sbEZKLsP0=;
 b=tRD8Dqn+BMfHObpBS859HjaBI9FOZgaFP5yn+dUHAbUhJyVy3HsZS5N2aUPIGK+y3sFflv3IZi/4mpClIGeOeSMOhqffjVGN4NRGVVv31/uO3E8CM6qj7zMk2zPPcrv/tjN2qzdMQ2NfIJ2OkmnuE26y1BRHO5p0nY0r9BDZ6yBc1wj+U+xKLwttM7KzusyPCtI8QkurT3yK2SRYxAvEdxuo4XEytdJFXD/mv2xwGY7q89yL6mBStklmbGMfzpEP+FM8Mm5lufOBCvNItKmrEPetBnzAsIxBrJSzNIa7o7VWerBbFgkIAHxhy8zQABF5RnMeKxD3ooExG2ShkDzVjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KE1HEZXjGMjOkRxPlXmR3GKJrKZCEZcqD/sbEZKLsP0=;
 b=I7Y7qaLQ+yEZXLhX7lgd6CmZQC/EWGkTexGxBFZj3SWAwSrcPkfiqZnCzheaXbNnEvjCGpYlUtAtLRYtBS734ywEy1PE5wbZSVlW2ePkhc+n2X/N3L3RuPSZDKjPUKPr+qiCWFMRjHrtYUfeb9gunz4oPxnHwTDyKIR3yV5OULzGsmnI6Ra9aGFetMLKnDRKf+UaU2FqQy9q6SRguTwvmwVZjf706bn2TY0ii5cuGYzVY4iOsUp3kYWbNNKqcHIgHnP5VGa55s7TPCSh0RiSX8hVs3JskxV6XvWbEmK6muy2HQllCB2ePeu8TZy5db7oOxzr9qjFbBHDl3loMl0qYQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by GVXP194MB1878.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 30 Dec 2026
 15:01:26 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 15:01:26 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Gal Pressman <gal@nvidia.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, Alice Mikityanska <alice.kernel@fastmail.im>, Danish
 Khateeb <danishkhateeb03@gmail.com>, Alexander Duyck <alexanderduyck@fb.com>,
	Brad Fitzpatrick <bradfitz@tailscale.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net v2 0/3] gre: fix GRO and GSO of packets with a
 checksum
Thread-Topic: [PATCH net v2 0/3] gre: fix GRO and GSO of packets with a
 checksum
Thread-Index: AQHdmG6kt35K+29yLE+dftLUssq3Fg==
Date: Wed, 30 Dec 2026 15:01:26 +0000
Message-ID:
 <DU4P194MB2971C9D1095B348956855444A720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
 <cceecd89-3ebe-46ee-b39d-2afb4cb660c0@nvidia.com>
In-Reply-To: <cceecd89-3ebe-46ee-b39d-2afb4cb660c0@nvidia.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|GVXP194MB1878:EE_
x-ms-publictraffictype: Email
client-request-id: 6c0afc88-8de3-4180-8507-e885923d7073
request-id: 62ce6a33-2c3f-4102-a16d-08df6685c6e3
x-ms-office365-filtering-correlation-id: 62ce6a33-2c3f-4102-a16d-08df6685c6e3
x-ms-exchange-slblob-mailprops:
 CLk2x5OX5VamqICzye+315pYcDqahkiGUdChkUxCPMBrGYy+ZmNyUjr2dHjKSdfxNUJJT0YfB4Grwo/5hmNwcO0c85oeZl2cvca/nVqiEWxACWOSLV4nuGh5n7wIId6MCsbe6drWE0UzAQRep9Kw6htchjRgXPzHgE4vWNruPIudRyJUZqUjfycPKI89iwhgv3qmbi0gcJyNNCLu7SNokVRcKb0ej3/928uTqn0rioexrPpFqIXq7paexMMlA2DILYxODd9VVys68Lrwq46Pemsd9sz1V8AbVQbqt46A2mnnbU+kNn42Sd90EGUAJSnn2u5v/V/dqCB1vkQurj5n3OuHIDobm2PHFvhIeX5Zth1q2o8GM3v4WGpTWF7EQu2m5jmwVGa4MPLlIbOdhTQr8fAwTDrY7TEOcopAWjQsOc2losyU7PQKmZnTKnrg9oYu/abuK2BRFwYa6dc9m7Db+nUcqgZ5OfLMC5gg6zxLw5K0AmMETZhbjmufUfT5/xFMjn2w6fEk6i7ulkCBaFnyZsN/KAPANzJ/cKxGEg4zYfU09Euf90NXYg8nIr5Gl3maPVxmTSUMkUhPhZ+bn707bPKvFgGA7FUFr/6D7BfXgjG1aSMIAwe+WlcwUJz8ggiwYHtAlmxqyDeYbTztTN57clXdAfU+bEOrmhz2dwk8WjLw8bL0FzSPP4eH762s2PBzteymUiaBsTPAgYDWvshYDw==
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|8060799015|19110799012|8062599012|31061999003|38102599003|25010399006|4140399003|22091999003|25031999004|24121999003|261223233016899003|15080799012|24021099003|37011999003|55001999006|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?BS0wESd7V0nqAqS9AabINjWa5hdYjbIPOqI6o9hXxTrEN7GkMNNrbK3hnbXe?=
 =?us-ascii?Q?lAVtusXBvMx5HwlVdGskkJnXkE201pnhFRrcjITND7DakbFq2Rg1d+IJhR/b?=
 =?us-ascii?Q?qAkeQIeGmzeRkXSEahtUZUnDkFDg4EhUS8nAvc0X7X8smR/vOivqeEAMcZG+?=
 =?us-ascii?Q?1H7WDhyLjPyh6XDAdIuQp37ngffhas/RTZsHSxp8QLNa0gMWMxX1TyoiVGqg?=
 =?us-ascii?Q?Osf1tK7P3CW/fDHri83ZH72N4pRx+m1Z3Op62AwxrrbTLIHe8pmhg0M5oezk?=
 =?us-ascii?Q?bZpWr6wCJgm7PgxUPTY+VCdQROlLu8yru9esv1G92ZQrmH3XJyI4HMdXfl7p?=
 =?us-ascii?Q?cCft5LzFl0XgN+YVAplfJswcYO8ETsi5dwf7IvNOEqTpwwUCajaac/n6nVE9?=
 =?us-ascii?Q?YIsoNy4vdH9H2uS7B6dEpGTb5lsN7TVFaGxZCs2cNPkWj1Xl/as7WT4Mf+qZ?=
 =?us-ascii?Q?/kot73JAV6W3GZxQPbcSTUyPmBuHex9AwDceWu9JQttI7sHbE0xTVi/30iki?=
 =?us-ascii?Q?e36uRfkJA9chXOVdNcMWk+FUhr24hzHrYUVRtFdVW6+40RbW/SdeTpicS/Cv?=
 =?us-ascii?Q?KU+0y9J32lV/M4GwghPKBbPY1h0StEmT9HEi4A5zGklphXcLs4JesXvInv4U?=
 =?us-ascii?Q?VfaLnn3KYRjgl6nfmReIAeV8xZonksvV1HV622Q6FqkKIcD7aQVsg9vrP1TH?=
 =?us-ascii?Q?YfCOW9hVqG57jEeXGP52kH2Q5mAoJKE7WNmHsGqG5XM4B7XZprtwvDyCZHVU?=
 =?us-ascii?Q?+B4QjI/JYpC8Q72rcaMpR+MfvJP0a3qEfgdj8UQn6GgzfyRdKW5TJSkoIGP2?=
 =?us-ascii?Q?eRRZARyLn1CXKkT/a/8nmCB2jvU3hCHlQtchTlUxgcFdTMQI9EgM/GaVHWNv?=
 =?us-ascii?Q?a1u73Ri0WXT3rP7F7XLPtJjBBTRWcAyJ1nh4HAzCYNUFFja+drBB1Dv5QRHI?=
 =?us-ascii?Q?Hcw+Byjn4uYca2Wq5DI1FwFkIjnNUT3ofAckNZtcfFuJLGX5MnDEC9utOW1h?=
 =?us-ascii?Q?c4ACKuj9T3QXft05sX/wX6RsMuaWgy1RBumgS+hX6JUDSOf41AirV6oNGVr5?=
 =?us-ascii?Q?sKvJQheIZ2lMdEr8yfztFKPVjyMJFAKtFhciY6vUmKkpGB+30EMoX29aIB0A?=
 =?us-ascii?Q?JWa7oNqplqKA?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?DWIPyYIHt2vu9aspSXAnfyuaOEHVNz1L1my9mHFpM2f87VDash0HNehfbLWP?=
 =?us-ascii?Q?YuncGfbvk9fB+smYriPPnTFiG0DjxIwqJuVgfNv/9uwlUAUFRUIpMx1YsIfg?=
 =?us-ascii?Q?h6Sfvbi4EGhqx0/myNL5+DwinpkbRXPyGZb8ccyB3KuRVgwFxSCBCz3ND8Eg?=
 =?us-ascii?Q?V1Yxd+nBBvM9lCTzt9mGwJ9TKNed25v9E2M4esNoxD8LZr+Q6BF2mgD9aUpx?=
 =?us-ascii?Q?lBfuaBkFlIp1KTSUhz3DdloFDsLDAUl2inQOzr+/pv9iJH/n1EKefa8xeWXp?=
 =?us-ascii?Q?T+UBtb3CW/y4g4xrA6iOhbLf1V9iRJKgiAhW0wy/gV18wVyuE+U/Oz1Gm7PP?=
 =?us-ascii?Q?2/qoHk+H5B+eUr+N1oV31Fuj40zMYItzHmMQZa8VZl+nxEPyRevUNHlQXWf5?=
 =?us-ascii?Q?k3xe4aJkzIIwUXgrNUh6+ZKDAc3XsbFmsnxlZO7J5xTEkZG72ZOWrlmSKzDy?=
 =?us-ascii?Q?VsOOBu9Cnc6wUgvAMrl6WNM7C2T/uo5mt5CpIpCrLGAc2KoxAGzHZNl9Oo9z?=
 =?us-ascii?Q?Nc6k8euTv//AtxtF76MVwx0yVGdm3+h4XRjf9OV3wqYDyE3FpBulIv61eVSr?=
 =?us-ascii?Q?M0n118wmNQloikg96GHNk8dT3zg6qxjorxrcJwjzTcCTem03gIYyV2UpvJ3T?=
 =?us-ascii?Q?GRMJAVvfkEdgz0vzOGL9fghQHMGMv4FUOL9cdN+O0614ZlIcTfZeCRRigWL0?=
 =?us-ascii?Q?sTVMLeF9RY6f/ajMMnUDPg+upmNwCO5wuiElgMG50xVq63R87cCHnY57XiUu?=
 =?us-ascii?Q?1nhfZ922ADX8bgPvz7kVIu2FOb9MXZnHYYklm9+ib4oMhq74veEFD9UYtJnj?=
 =?us-ascii?Q?KMm+W9C/NMNfegUdpjmUfinqMZghuT+sYzbvfcqAL1Tt+j5BM8q22ddXBAa1?=
 =?us-ascii?Q?8buDyc31MH2td+HiICOnRiuYbIKRl1M3x8SlJCKe1N22aoJWwxxkghD7Uidp?=
 =?us-ascii?Q?QuJPOwyQTrSyyjWHBAfkrJbyXWmLejlH8CqOeVgSokOF10pMs+IAqh9A/TSA?=
 =?us-ascii?Q?S/t8XTh9Kk0A1vAWj2aF921ajZJxduruNuGpD53hbLestgygHYnIbVY1xJ1v?=
 =?us-ascii?Q?eNg1295i23m4tMuIBGxigFJxdrg1zkZywDWO8jKkBxF9+6VlbE3hrcoTV3Jb?=
 =?us-ascii?Q?rd7EkFpF4glBciGAgAfMomb0K4X/OFN+44Aio5+MpkVELxwKp+4qDshvdD7n?=
 =?us-ascii?Q?JgmyengzuVxLHboNlLuUXWgoptNRi4VgNnBjWh5C8EJurTOhG+jXMZ31oqCA?=
 =?us-ascii?Q?Dyz5nJNXCFBjy1SSElQ8/t4bTUBCooQ3jRQJSOwtaJALlGLoDSmRf1yk1zL+?=
 =?us-ascii?Q?/jOfL5HTKfYW9xYJHhmB/zAl3KNacgRBXxg7mMGDKys48Dh3Z8CwGyOvTJYc?=
 =?us-ascii?Q?G53VBd7CVZmxyKe0DuyMaU+oQXqR?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <660E750A9335524EACCDD437A3A35511@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 62ce6a33-2c3f-4102-a16d-08df6685c6e3
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 15:01:26.3112
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP194MB1878

Hi Gal,

On Wed, 30 Dec 2026 15:30:34 +0200, Gal Pressman wrote:
> Will this work conflict with Danish's?

Yes, thanks for pointing it out. They apply together without a conflict,
but my patch 1 is wrong once Danish's patch is in. It assumes that the
partial UDP checksum covers one segment, and Danish's patch makes it
cover the whole skb again.

I tested v7.4 with a dummy device that advertises the GSO features of
ice, and checked the GRE checksum of the first segment of each partial
GSO packet:

  Danish's v4 and my series:           wrong for UDP, correct for TCP
  Danish's v4 and my patches 2 and 3:  correct for both

Danish's patch also fixes the case that my patch 1 was for, a local
UDP_SEGMENT send over a GRE tunnel with csum. So I will drop patch 1.
Patches 2 and 3 are still needed. Patch 2 needs Danish's patch first, so
I will send v3 once that is applied. Please don't apply v2.

I have not tested this on real hardware. An AI assistant (Claude) helped
with the testing and this mail.

Thanks,
James

pw-bot: cr
