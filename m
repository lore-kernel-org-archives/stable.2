Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798842161;
	b=fzetuK7iNTdurSk4l4LOSRpA+qCswGeiDCrhuDOwLY53KhTwtojJ3bLelRZyiHhTDdkS
	 3xnibhOjmJK60csvjqixncw60aPoEWofbHDgIk26R0NWu5/8Gu+K/VSG1faVRUsCoqTLL
	 uwdZTrohhGajPJMtMa9okqlgBelWo3AqgQxkR1egSa2OB8ZxHmMnDOA7XlTcxjgVR6s1n
	 gMoKoITdX/wqcR6xCEIHwhyDNu544IgiKtYzvjMBFY67S6bd4StD0UgXqRyibzJMzFRUs
	 Rs5NAeTw6e4QjmdFrnwLPApOnMCLQD2dXBnPywBx3F01VJS84G5BbPv7GI6GmQIyo0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842161;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=BEYdF9UXqZ/JVacIFM1s4YS7H/0lURXXiLX5Eji0qlg=;
	b=X1Xc3hUpYHQnb151YWdU6BxIekezYLNw7ACBUMgA4vCzlYLswxSRJARj9nvIMnOpJLNM
	 1yRUwjtkiv55ggJGIzZLsf8FYl9yVufLtIcGDz5RIFWU2x4C+Va2m9t1Dr9JodHHBF8TW
	 TEl+u3KFCNb5kc1h1k0qgaSkgMCj5sc/qyhnI6TqG+/fTG2FSxCc2AkxZlA5XOxaYu8lB
	 QqbSqiCLLotp3GVUspK4ox1vaOWaI4sUTsplobsKBNtlgC0camywHNHjjcP3Bu26+e5SZ
	 P9cTt0zHuLO6L5nBi4f/lARqK7Cf1FbbAK6K41BIiRu3Fr8tnGUCK8xcLxNZN0nHOhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WtJ+ZqNX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011025.outbound.protection.outlook.com [52.103.39.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE3F606A31F;
	Fri,  1 Jan 2027 22:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WtJ+ZqNX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SeNvEUJkwyo0vvkRTENbk872ens8+Bo+ZH/dVyA0nO1Bv1EJUiQOc7xpF4ocsnrG4nJZ9UAF9iYKjoMk8nnlqWKWimgOk4Ua8u+dmVCQnFSe2+rz0BZPJjyEAkV4e6K4XJXvu69Fl3n/FEnuwqkAitCE0P6BT6vg8Tu9dWCW5VBgdFGUPKFP7YBQM5JlGVEE28I0gz68aOLcbEO6aDYJgyUUZuMHbKwHy0a2PqL8bAKLMk1F/GOtEb2PQMFku9SForThZhso6yXpQ90EZ8UjXr56yPj03OvZZUD+LJc3RH6hwLfu2kolSM7C9ERMj0ePnCBOq0w3AaroZvI0aEQKlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BEYdF9UXqZ/JVacIFM1s4YS7H/0lURXXiLX5Eji0qlg=;
 b=DDOvXsNsrFkRFCA9CPO3omd0BjhEizbrIdrrItbqozCVUwL3SV2peQDoKpqhuxAi+SCB69pjFR3jTGB1G4AoltrqLPBFa57I9heLyfVZegSj19+55GD2LS+Eq4onDXXRkNsXZFQoiGnM7AOv1si1yY9ibJecS/WFwOdq3fbYCbBsOwnbEWETySvbb2cVpvBOQ4mkqP1DwLLwMpnhbcIM1ibA5nsrLqipK9zeufy9DNN+uwI7YB8duKWifbglyOGStNBkP7b4R24bygKPzzwl0lR4FuGY1MXjpSzBkrGDOGtLeyjb6+eqAYRlm1L5XETaXh3NApYa8tVEmjeHsEcm7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BEYdF9UXqZ/JVacIFM1s4YS7H/0lURXXiLX5Eji0qlg=;
 b=WtJ+ZqNXOC0BMCBR3yjh0+xv24WvvXqdYHONLcm5krHxRDan6Z8v5bP9G+Oe4frlxaXWgRpDdJBGk24PauIUxAbwJw8ZIdUAGTK5pNbtLyDA5KAVdbiX0fwMHLtoVoGrBmrYEnA8szxhbvwUEZKxwvDgKK/O0o+G50ClBklIpWj67AaJ31e0+3GWaCzOC4DU6nvG4UNMNwDSOeP7hw7dHP6WY3goke+FSfoc6B+SNZij/4QMDFSMLXqOmuUttzGmq0yt/sGEPki9lfnVmYTEnO38Lcx7w5QaiGa/VE/uvuuAXH3BllA0fCj4YZITFMXdoO15YxDW9hLcMyvT1dG6vQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PA1P194MB2283.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan 2027
 22:22:36 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 22:22:36 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin
	<sashal@kernel.org>, Chris Mason <mason@kernel.org>, Sabrina Dubroca
	<sd@queasysnail.net>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Please backport 4ad0bfe9eb2d (tls: fix length underflow in
 tls_enc_record()) to 6.12, 6.6 and 6.1
Thread-Topic: Please backport 4ad0bfe9eb2d (tls: fix length underflow in
 tls_enc_record()) to 6.12, 6.6 and 6.1
Thread-Index: AQHdmj6axFPUirINmUG9M0dWANYFBQ==
Date: Fri, 1 Jan 2027 22:22:36 +0000
Message-ID:
 <DU4P194MB297197B3F94A7AC913DB2A8AA72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PA1P194MB2283:EE_
x-ms-publictraffictype: Email
client-request-id: c4419944-212d-4892-8c21-cb88bf665ef3
request-id: 60bcbdfd-dbbc-4d34-b46a-08df6855bcfd
x-ms-office365-filtering-correlation-id: 60bcbdfd-dbbc-4d34-b46a-08df6855bcfd
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|25010399006|38102599003|24021099003|55001999006|261223233016899003|31061999003|19110799012|8060799015|8062599012|37011999003|24121999003|25031999004|22091999003|15080799012|440099028|3412199025|102099032|52005399003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?bjZHdndFZDdwSGNKbDVkR3ZTQ1NvSk1VM2pJdE9IZnNEcm9rekpkdUtjbnpC?=
 =?utf-8?B?aUQyYk9lMnFXZStJMEFDSDBwQXRTVGdhSmhCWUpJZTBiUiswbEhQQ08wQzBI?=
 =?utf-8?B?MHV6RmtZSjBSQzMyTnJtc1paWTVHazdTOVA3d0dLek5PUmsybW5HODNqQlNQ?=
 =?utf-8?B?U0NsT0E4dGNhRUd2aFlHRkxHOVhBbmgzcG9WZk00S2lEeGRoc1IwRUpvY1lQ?=
 =?utf-8?B?UTZ4cW9DYWhEVENpYWhzZ3lXVzFnTzk3bEhhaUVxallCc2VNVWtKL0granI0?=
 =?utf-8?B?a0dhZWtjT0xsTGlwM1pSZ0lvYnJJM1pSK3Z0dFlqT1FaYm1pdTVJemE1QlY2?=
 =?utf-8?B?QkVlcm55OVdQL1l5RmloSTJmNWsycXJjdjhxbWVTNytLbXFPc2tFc2NMMHdB?=
 =?utf-8?B?M2RZd2FNdG9VbG1Eb28zcTBLbVVsem9XSzVVVFpieVo3OXFCTFF5cFJPaisy?=
 =?utf-8?B?VmNsOVl5ZjJKYTZNMXFUQWNvZDRMS3VPM3c4QXlJOFdPS3RoVHNPUlF2ZnQy?=
 =?utf-8?B?WWdsblZxOVh5RjlJVmk1NmsrVkhkZzZHUmNuYURKQ0xrcUlkcklxSlo5Nlh2?=
 =?utf-8?B?N2Q0eHdHK0g4Z094dy96ZkFORWl6bzlEN21ZcE02eGIxV0pkZyt3alRKbDhm?=
 =?utf-8?B?SGZoZUNNWWxZU3U3ZEg4OEpQTnVIcWRrOGVmTldpc3oxM2c1c0hzaHRLMll5?=
 =?utf-8?B?dTl1OGplZk5wY2pOUCt3b2Q0cFlEZXFqaEdycjVOSUlYejhKdlF1SlNuRk1o?=
 =?utf-8?B?ZVZxYjhObXdBd1p6UFdrb2NhSW01WkRxREJ0eHF2WThObkoxOUUvaHNMN0pS?=
 =?utf-8?B?eVlMdmE5MjhTNHRKcUcxWmtLanpMOUFWanJGS0dndG9hbkx0ZlVSa1JaUitI?=
 =?utf-8?B?dm4xOXBkZlBUWXhjcDFaYWlOK3N6ZDNJOW5vOGRSN3JMUmgrM0tEb1ZsOW9J?=
 =?utf-8?B?c1NmUUZtVmlVTVIreXZFMURvOXpxa1FvYUJpVy8vaEVhWFc2UUNtWEtGZG1J?=
 =?utf-8?B?THQ0dWg4UjdMUDdGZEJ5MWc3SzVZWFJtL2x1ODhFdktXMGs3MTYvcVB4VnhS?=
 =?utf-8?B?Umt4NGxkWFhyWHV2ZDloVzlYTld2cUp6cllGcGxjR2pKQkdyTzFnQTJCZlFP?=
 =?utf-8?B?cHNycm1zc2ZkWmh0bHp0V2Z3VUhkVkttVFhZSERZQjZPWmk3NTdKektoRGpT?=
 =?utf-8?B?cjJjU0kxOVVKbTRqaVYxSkFxWlpMRUtBKzd0eUZHMWkvYXFoRmE4QzVocFE0?=
 =?utf-8?B?eEI1OU81a1dBRVJrZ2ZGYnFYU1U1MkZLUjA0MTB3ZGlicU42eHhHYWIvTXFM?=
 =?utf-8?B?Q2xDSjh3NDRGaGxHOHBJc09Pa2l4OHZPVnFKZ1dtd3ZKZCtDSklPMjB0STR2?=
 =?utf-8?B?S0FraDNENXRPOVJaNU9rQldwczE3bG5LMTcwK2RlN0IzUTVjbVZFQkgwQ2Mr?=
 =?utf-8?B?YjJlNnN3eWVSbkVuUFFyQTdiaXF5UVhEYWsreGxRTFdSU1M5b2p4dG1xTzhi?=
 =?utf-8?Q?c8612wcye/R4PX/BYMh6Sx+FWiO?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cXVHR1ZjdHQxYUMyZDhickExSnl4OGQzeWlIVk9DcVpXWG8wMExoUkV3RUtp?=
 =?utf-8?B?MnBrSEN5bThZMDJYRFlpbmQ4dm1vOThXak8zWWVBSGxMTGNUQnJKRjZ2Z3Ri?=
 =?utf-8?B?eEpjMS9ML1NKSFdoZ0lWdUpQZFo3Vzg2bFF4QXNjeHF1YnNUSC9zaVJzUlNJ?=
 =?utf-8?B?c2c4ZUNPTDVURHdDMEJLVk9XZEFHN0dJVGZNOEtjaGwxZWxmZ0RQR3Z0R0tn?=
 =?utf-8?B?QWN6QklQcEZ6eUtNNFNLUW44eWxnaDVIcHNaQWdma2Y0SStYZFBuMkc3Z1JL?=
 =?utf-8?B?eTdRamE5eTVkbjhBT1pNUEtyY0RKbUdJQ2R4THN3akdjSDlyWEM0U01TMkFX?=
 =?utf-8?B?ME9nVWx6RitXR1o5d0xaUDR4TUNuV1Q3aEhlVlIvWUt5NmJVQzB6bkY0eDVr?=
 =?utf-8?B?bnJVL2VWSDdjc0paUVNQMDBuTFNHMUFKMWdJY25tS0RGZDU5OVhtbExrWjlu?=
 =?utf-8?B?MHpOQmZXam1VVTRVeWtjYWVwR1NNKy80dUVsSVJ5L3JRaU1UaFVpWXNrQmNZ?=
 =?utf-8?B?djlDSnRaS0lUREF4bXBMVVBKN1NuNit3YWJhTFcxUU5hQk5PSDFDTUd0Wkty?=
 =?utf-8?B?VXdnS0tQL1kxdWZZeERyWFBxK2VWSExsQ3JjTW1kMkxzc1ZMaHJudEZXeVlR?=
 =?utf-8?B?VmZvVEViYWpjZjFwMERWSHZGRm85cFdkVmdCT0xmakVWd1JRdTFqRmtneFI3?=
 =?utf-8?B?ZDIxanZPSmloQXJaL1Y1QW05UlQvaDNKd29FQ01KSzdPUGFPUGlFZGhuNy9n?=
 =?utf-8?B?TWVqTWJBQ3I4Qk81REZyNXhoUDVCKzdDNkErMktMS0ppb2o2MjlITWhzNXNX?=
 =?utf-8?B?aElCZG1pNXFqbDE2bVpGakhKSWhmWkZZa3NyclhJRWVuWFFqenh1OXo0Q0ov?=
 =?utf-8?B?SEtUUkdwMThNQWtVWU5qWUt6eGhtQ2ljVVBmVktVbnNISG53eU5WRWd1OHRq?=
 =?utf-8?B?dGpwaUlhbm5sbXZvd090a1NmMWJ5czlXdURLVmljcDM5dlU1OCs5QWpOaUhy?=
 =?utf-8?B?N3AxWWdidmI4bWlnR0lEOFZReFZnVU04TW41ajh5SUVhSndLN0hzYjBiRUdN?=
 =?utf-8?B?aXZpcm1DYmFybTBoOFNSNGxTci84L2xaU3NQNVBFckF0SHF4TU5maHBsellB?=
 =?utf-8?B?WWJkVXVQTGgyUzJZNVErai9IQjBnVktEbUFuYUZ1M2xOSVAxWmFFUVAyeERj?=
 =?utf-8?B?L0lUcHQ0bDRTZ3Y2ZE45TkdQK2FtUjlYV1J5eVF6eEh5T0wxOWJhVHpMNHA2?=
 =?utf-8?B?dVBNQ2U2MkRUaUFlMTlOb1dqeTZKdVNFVVhkNFFnN2FDYkZGK2VHRVcxVmtm?=
 =?utf-8?B?dnB2MTRYeHh6Z0VmVGVLV3h0YXBlemcwVTJzQzloc2FjOTBNWHE2YWp4ZnhU?=
 =?utf-8?B?aHZ5dGlVaEJ0V1VNVkRkcExWNjZYZXZ0NCtlazdlMkpQdUlibngrQ2hEMTN6?=
 =?utf-8?B?L0dpcEt6NTg3djNHcnFmMVFFajR5cU42SzhuUEpwUk9TRDRPa3Y0Ym9leXNY?=
 =?utf-8?B?anltQUgrdGtSTHptR2xta3dDUkNScmRDRll4Vm9kWmI4UFdDcDBZR1RSLytv?=
 =?utf-8?B?YjVGWXhpS3cvNk5pNndsdU9PaFBVTmhBSkROVnlJVGxBemhlYXVJK0RGTlNw?=
 =?utf-8?B?bG12dEc4R0lFbEhQRGRKZjBTTmtMT1NRVjBobEgraG5NSlhrYUNLRnNoYmE0?=
 =?utf-8?B?bW5acWZKVWR5WC8zVEx2V1dzb1d1T0xML2ZOSXcvU3JidTRWaGhsSndJUmhG?=
 =?utf-8?B?N3hxamZSckcxRW5ZY3RwakVKQ0NXaElseUd5djdsdGpjcUNDODJWc1RhNDNZ?=
 =?utf-8?B?RmdwNU5lcFNNdDcwbkV6MVo0Tnk3b2lDZmxTZGFkMDBHVmUyMTlHZ21LckVG?=
 =?utf-8?Q?lIzBnOWn4NLqi?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <434291F019410444A8408043B166423F@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 60bcbdfd-dbbc-4d34-b46a-08df6855bcfd
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 22:22:36.1935
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P194MB2283

SGksDQoNClBsZWFzZSBwaWNrIHRoaXMgY29tbWl0IGZvciA2LjEyLnksIDYuNi55IGFuZCA2LjEu
eToNCg0KICA0YWQwYmZlOWViMmQ4OWZlNDBmMjNhYjA5ZmE0ZDNhN2Q4NTgxMGIzDQogICgidGxz
OiBmaXggbGVuZ3RoIHVuZGVyZmxvdyBpbiB0bHNfZW5jX3JlY29yZCgpIiksIENWRS0yMDI2LTE1
NzcyNg0KDQpJdCBpcyBpbiA3LjMueSBhbmQgNi4xOC55IGFscmVhZHkuIEl0IGhhcyBubyBzdGFi
bGUgdGFnLiBUaGUgYnVnIGRhdGVzIGZyb20NCjQuMTgsIGFuZCBhIFRMUyByZWNvcmQgdGhhdCBp
cyB0b28gc2hvcnQgY2FuIHBhbmljIHRoZSBob3N0Lg0KDQoiZ2l0IGNoZXJyeS1waWNrIiBhcHBs
aWVzIGl0IHdpdGhvdXQgY29uZmxpY3RzIHRvIDYuMTIuMTI0LCA2LjYuMTY3IGFuZA0KNi4xLjE5
Ny4gVGhlIHBhdGNoIGZpbGUgYWxvbmUgZG9lcyBub3QgYXBwbHksIGJlY2F1c2UgdGhlIGxpbmVz
IGFyb3VuZCB0aGUNCmNoYW5nZSBkaWZmZXIuDQoNCkkgcmFuIGFsbCB0aHJlZSB1bmRlciBLQVNB
TiBpbiBRRU1VLCB3aXRoIGEgdGVzdCB0aGF0IGNhbGxzDQp0bHNfZW5jX3JlY29yZCgpIGF0IGJv
b3Qgd2l0aCBhIDIwLWJ5dGUgcmVjb3JkLiBXaXRob3V0IHRoZSBjb21taXQgaXQNCmNyYXNoZWQs
IHdpdGggaXQgdGhlIGZ1bmN0aW9uIHJldHVybnMgLUVJTlZBTC4gQSB2YWxpZCByZWNvcmQgc3Rp
bGwgd29ya3MuIEkNCmRpZCBub3QgdGVzdCB3aXRoIGEgZGV2aWNlIHRoYXQgb2ZmbG9hZHMgVExT
Lg0KDQpBbiBBSSBhc3Npc3RhbnQgKENsYXVkZSkgaGVscGVkIHdpdGggdGhlIHRlc3RpbmcgYW5k
IHRoaXMgbWFpbC4NCg0KVGhhbmtzLA0KSmFtZXMNCg==
