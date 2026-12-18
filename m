Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617371;
	b=klI6dJTPVKhKaG8mZEkUvdYAwufn9xPIrT/Rx+f255Fcd+BYh2rZxpDTzQSj0/BiE8Ct
	 ExxtefgvdyEfxXGoD04XNu8Mg2erMIynX91o39BGQRIUEJCprUIwrGY9bthDuRwerhM2u
	 +u9haLulIH5GjBdmpi6VtA47eTAKjbKdMN2EzVp9iZ474nPOZNtkuFQI2sXOLex1x29nb
	 QbxcUqaqB3FwA0r0gKZTKmnArB7gm6EmsNwDWR1EwVvlfmjZ3no0Ri4Pd9Q/Lbe5Hcl8O
	 TKGN0q9nlRoie92LYyvkxUdn09u2Sfzg2sLpjoMrP+HzlKntMs689F15dp0u7ZAtskQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617371;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=kSmHXjRhRTww3pw0P/d5gHImgQ+zMudkVbO9pH2f/2g=;
	b=q+QPO7WPavs7sFp/WWv8nYxLZ9ZU5ztX15Je0SaA3t4ZuOY6x8a0Oj9Qd0DJ0zIhsv6a
	 tVa7d3AvvKphH69iegPKdF0Rtf8ovRKWE2psFd7sRo+itnY5GGTgxUm72+88nzSDTydKO
	 UNsaMqqvgjzYZGAPVnMq8ibzZWRzZGaYvXOD9+dI5qdNDmnz4ez9O3jKl94SIoOX0DyYx
	 fXJFZ9p5on5D7yYplRs5ZxrpnRtxybzlAAWwFXqBzZr0yPq2uHnpMrjRXP4rxKDYmHijI
	 aAfvojgQ0iCHIdpZ0/hTTEAbBc0E5uzoZnwkJmLnT+0suz6I0vzQ1gE7kHxW5tutd0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=r47E6YXq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.73
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020073.outbound.protection.outlook.com [40.93.198.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5297606A32D;
	Fri, 18 Dec 2026 18:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5297606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=r47E6YXq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bffa0Po72pDTAccB8I3Qrh2Jr2rPfgxe48lLHz0rDwdpoP096P1tL+Z4vgq/GR6jln433YnkgCJz2CflaQecY0damTWjY3nK93+BluNSjH63UsQZwtMAEaAkhpMg+IE3SlFWBPf64GIr1iIjrsTxhRxI8pwFMvOC1Qatbsk41SFgPeAld1542U+vOaNgww960r6E1ovnxE5YDW2HsfJmr1ubJwJCVPpDfP3Pw7xKcqx4RGcZQ+Y1ralwb1z3er21ei3EflZoIWeJZQ11G+VnAohMf12PdNlsZVacm4i2k+IBPQjMShqAiNckjSjOd9+b3Tr3b/WQxsg5gC7UZkkaSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=kSmHXjRhRTww3pw0P/d5gHImgQ+zMudkVbO9pH2f/2g=;
 b=aIkQw79lmURCgdEOZZyfBImC2yoqqwjnkwm+qO2K4l03SDINjOt1j2crSlbA6UzAHM8DNC9D51f5X3N9uVVV4y7yr4hjIUtH1cktgfre6Ee5VBkzEA6pTRB3RfMMvvgEjSHHm7CITj4F3qvj+s5ArUOxxNzmBYnWMkZRkqUgiXxDbu+oMMKYYyKh5K8COxK/YmMO1k2bKr5zWeQFcEKuuMIQ6S64weMohICMRzDMr+oosi2ErofNIYWY0oXCCaow2At2q5cm6GwnRgEXlXLffuF77uWFZB2zhWcp6CtE3X/KlXDZI2mbFOsRGzlEmWYSkypVoxV2ntYPTKqTd4G3HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kSmHXjRhRTww3pw0P/d5gHImgQ+zMudkVbO9pH2f/2g=;
 b=r47E6YXqzKA6IkCNdvV5NBj+lr6dgg+CRJYymMN6pPSM6seCJdwbmBQ4nxnLFoMMfiTVmtBLbLn+5/j+b1ghqF/abr4hmWlHsTLASaQ+emRYuHoSFuxqvJi286qSApF5WRXLAzt5+RgsXzYeSieLNx59U1fiAzVEh4uGoi5eMos=
Received: from CO1PR05MB8380.namprd05.prod.outlook.com (2603:10b6:303:e3::20)
 by PH8PR05MB998615.namprd05.prod.outlook.com (2603:10b6:510:3a8::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 18:09:28 +0000
Received: from CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01]) by CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 18:09:28 +0000
From: "Jeon, Juha" <jjuha@vt.edu>
To: Danilo Krummrich <dakr@kernel.org>
CC: Andreas Hindborg <a.hindborg@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
	=?iso-8859-1?Q?Bj=F6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, Boqun Feng
	<boqun@kernel.org>, "chrisi.schrefl@gmail.com" <chrisi.schrefl@gmail.com>,
	Daniel Almeida <daniel.almeida@collabora.com>, "driver-core@lists.linux.dev"
	<driver-core@lists.linux.dev>, Gary Guo <gary@garyguo.net>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"joelagnelf@nvidia.com" <joelagnelf@nvidia.com>, "johan@kernel.org"
	<johan@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Benno Lossin <lossin@kernel.org>, Miguel
 Ojeda <ojeda@kernel.org>, "rafael@kernel.org" <rafael@kernel.org>,
	"rust-for-linux@vger.kernel.org" <rust-for-linux@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Tamir Duberstein
	<tamird@kernel.org>, Trevor Gross <tmgross@umich.edu>,
	=?iso-8859-1?Q?Onur_=D6zkan?= <work@onurozkan.dev>
Subject: Re: [PATCH] rust: devres: check that data is still valid in
 Devres::access()
Thread-Topic: [PATCH] rust: devres: check that data is still valid in
 Devres::access()
Thread-Index: AQHdjxpUJzj/EtZ+AECUJVNXCKICSA==
Date: Fri, 18 Dec 2026 18:09:28 +0000
Message-ID:
 <CO1PR05MB83806E75DE465FDDFFAC8A3BDE5C2@CO1PR05MB8380.namprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR05MB8380:EE_|PH8PR05MB998615:EE_
x-ms-office365-filtering-correlation-id: b972c2ea-8388-40b0-ee90-08df5d320e57
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|7416014|23010399003|786006|10067099003|11063799006|56012099006|18002099003|38070700021;
x-microsoft-antispam-message-info:
 GYIEDFCK7bRIg0pgak0M8Ae8za3TRJl2e7jXYDFamlitewWKF1VxlLz3shkY33IJs8xEa25VxVet/dfuoqC2/IWW5r2IHePrqAlvF8wnqDzeN+s4x7rC0Q6nojk3rRtQfxwz3cRiKewJFWOSq4xchf1x9oJ2w86gQrnu7/Fdmv8KhCFqoshqreYYQZDiwE/ZeNfwfFdVsF9X34GVCHI+ICdM18xQ5gUzSnboev7TVa/gCkT3M3K2HnM3VSaD33p1fkZM8I8RPlfbWJZmXMPfKrCrVh9XirGCKDzywUkhnDdPZr913TH7azo9JBJM56yuZdymr4VTsp57pVWfCpvS1zu1+son5kYupGvENsEHHrQDyIEwLXsFCCfbw41hqjLR0BqMkJXlmnkjR8UFIMxKzEB/YTTGpOTNLjNx8yM56+90jwdr0PBc/72JzAnprJELmRU+E/IFlcwx7x/B+uCbX4nNpxSzSoRlQqcc4DarAQJimEzxePB/+7nzRQ4rajFV6aSaW3Bvg7KVX/SPSwl8LQMJ2RSTjXiOhUb4RvTA4CVl4mK0vAB7PhswwxfR/4PF8jQv3hXUaSwYzK92qa2WuOo5pqGg8ndksF0B871SRAPOyYl7e8OwC7suHJxJsSLQX0e6MnKyzwgPz2bAvPZr+1OKZtODo2h9xgVoR9gMing=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR05MB8380.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(7416014)(23010399003)(786006)(10067099003)(11063799006)(56012099006)(18002099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?RdM3aFcxqM2gqevWtNfNhkZxG4SBPz/E3Lej2FK8rdtv1a7SsIQkoKMEta?=
 =?iso-8859-1?Q?M/Nn9Fu2J9LZS91gXOMiwEgJXZEcHINEF+T9EMoVksfZ8R9gQlXxvoZL6u?=
 =?iso-8859-1?Q?P6xvtEjlwf2QoKAdR4S7E8IKO7PdKpvRhHDCylpIOdmATW/bflyR9bcGn6?=
 =?iso-8859-1?Q?gKBnEaws5aMDXPL/5u+EVchDmHq0wDAW+Wcm0YIwhGb0b1x8ICb7b3zcKf?=
 =?iso-8859-1?Q?3uiEgA2+Ou8Xc3ahgB+z+a9a3NoueOZg1VFvM8HwGb9VgKZxh2AsbPwEfB?=
 =?iso-8859-1?Q?JJh10NW7pqmaEh3MabYH5F8RylON9NYkFlEgInflEq7yGahc89Ro/ccrXd?=
 =?iso-8859-1?Q?Rl8VneQnSj9dQsbYI+TdKhUinWcwGmCh+zk4BpSyPvcGaEwA5LBvJ5fGY7?=
 =?iso-8859-1?Q?8a0qOJ4drHzFPXjYxnoYPWc5/RpfZezTfekma9gmtkSD/5dgPD/UELb3Nt?=
 =?iso-8859-1?Q?gSn379MtCOaxv9Hwp0tNhaRTOO6Iyn0jQ3cV/3AOG3PhdfATqAYlvw+/Qh?=
 =?iso-8859-1?Q?B/4ci56cAC11cxayjMdwMAo0S3PkIl1xbyprl1XKIU/8OHFucqqL+qRP5b?=
 =?iso-8859-1?Q?lBSFnOPI0IauB4Sxu8d4nnCB59Yyxx6qt4IXYpOWtRlRP6TpUTkzuZuHHQ?=
 =?iso-8859-1?Q?dEc1YnoEEpit39IggmZOj8TaZ9Z2v1DuUm/MwM+b0v1GnJzLE/QO3EA4sf?=
 =?iso-8859-1?Q?c2/FnPh8h+XEhLoYA8QUPptEyA7rc2OQjGpsN5GSFZTzuhm823PMMnKgh2?=
 =?iso-8859-1?Q?GQLG+0hVFw6SVg8FDshcDe/09Ryg2LwWPOIlipF8915/BGJ+rGpnzl+xl+?=
 =?iso-8859-1?Q?SNHFavkLmEqmZmv60KhHDGwK+hWcpgZWfnBjOA027fhx0C8JtNYlEhcR+Q?=
 =?iso-8859-1?Q?vFh+nMwWOZKmRxoKIra6n+7o/OzR4hViqQxOI23LrBV9B5nyCIuiasjAuy?=
 =?iso-8859-1?Q?q1zaSG+w4fWwYEofqwghl462WD/6ulLn1zYPhGwe9CW/aGeycjvOwrr0iM?=
 =?iso-8859-1?Q?W6vjB5LMZprbZFit3bJTTTEbte1hIPgvDGio/iQcEJakpHGaw7RCypYdA4?=
 =?iso-8859-1?Q?E49IwG6v5qI78JaTMgD83Oz4ZW2X50OPB1+qeeKoDNAPS6HCmOTO8D5XcZ?=
 =?iso-8859-1?Q?XGV0mst7Hobdy02Sch1YeFNFOv2n+ZbChZbm1ZC7dNJoEa3L881HD4Bojj?=
 =?iso-8859-1?Q?a1uTE/cxaDS2f3Ng2NVT5H636U6j+aCDVxglyE3j0AWLBXrHQNAqzIHP6b?=
 =?iso-8859-1?Q?9ZH5j4HkoDWJ/hRZ0Ig/WMoFbbJZir7DPVMYYQIPQyVcM5nLOXDBrhs4VV?=
 =?iso-8859-1?Q?8kuJblDy8IFg/+jkXm8h9q7jYDEKCpuhORDSUUny3El4IqqGOYfRZtGDIr?=
 =?iso-8859-1?Q?wz8HiHYE5j6DVxp5BA5coPXOaC3AArd9iQLUXxwCn1Oc8jhIv2ihynbQWR?=
 =?iso-8859-1?Q?cTmUPplaJscF2Aosd5xatqL29iWBuTMsGGE0TdiXpy3UtWUJVRMTTcSJoA?=
 =?iso-8859-1?Q?fG8l3ZdG40JHb9ylXtfkXem0QYmFgr+xYregmXym2jtSiRk6Dbs1bfv6LE?=
 =?iso-8859-1?Q?Pn75io+S+hD2D3Bavfvzd+EabHKJEpQSmW9iLlSWsYtVn+DDmD+YJzeJEw?=
 =?iso-8859-1?Q?ImHo3SYev6iY7XJNdA2kVGLsxzYH2/TnYCnbi/JIaAcCCP6HpMVRtZquSl?=
 =?iso-8859-1?Q?4PmUbJyWyb7SMhtsU5PukqjIrKYrzkM3csbo0aLInfZnIhWKn/xcKbj6WO?=
 =?iso-8859-1?Q?EZfP4WEO8jnLULmvHHTGd61H4=3D?=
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
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR05MB8380.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b972c2ea-8388-40b0-ee90-08df5d320e57
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 18:09:28.0134
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FOVuh0ndgNLHGHVvvTP95nh9TmIBtl56cWwNfNKwZFibF4Nk36v2HLpqQ8Yejdye
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR05MB998615

Danilo Krummrich wrote:=0A=
> Applied, thanks!=0A=
=0A=
Sashiko reported this problem in June, in its review of the shmem=0A=
sg_table() patch. If driver-core-testing can still be changed, could=0A=
you add these tags?=0A=
=0A=
Reported-by: Sashiko <sashiko-bot@kernel.org>=0A=
Link: https://lore.kernel.org/r/20260608184829.B7E7B1F00893@smtp.kernel.org=
=0A=
=0A=
Thanks,=0A=
Juha=
