Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695858;
	b=dv1nCFehGc9+eQ2zOWkN/K9kp0hfD/EIO3doJvxR1PgHeEylcHLMjGELWruR1hgO5n94
	 wzvDJdCB1yH6422g+nfU3WrCBHS/3ztXT1CUxLszs5jyN2OW6R+6UXX7spJDncfJ+lu0A
	 TzYq6WyEzHHPUUmsAKqlDrAuEyWHBnDXcJFFMwimO3cuO79vvaiUyM267Zlso1VxqvVC6
	 uLMSQviUBr59XquqLiaZuxQklvdwRXx2mg7GPnfXfMM7zqgRW6YRmUrGiNhzBLdaxg8PR
	 5oNkFpz9LgVHZbBQDphORNgU+s4V2CI+VCBwGsLhz3fhAF6pyHjqzIQIXjwNrjTKd+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695858;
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
	bh=E5DnaIpnwsXqaKZoTkyvPHZdsWtEq+f//3XVqdVAGuM=;
	b=q+33Pd81uM6qzgHDxBa11q8T0QeeA9zrgD27R5qFLERJbAAvLKEjffYImbQafdA3j/2k
	 lGHuCguhVaH1YB4eRlmYYozfI/dV1AofbjDBxHSDE3gLdCeNHKEDw1x33i3vkndE7qS7s
	 7L3hEmt8jXQyMC1+dKHhvxfjhuo05i8BMVqL+EvW778yJ/1oPOTtQW4yRZLctpyxib/GH
	 8gMiSltbtBDv0abLZTQISZHSdqUbRVexovyV05OphndR4NjFfMUFYfEpimkB4i9/b5VcM
	 +8peLVEptDc3QQVwEGe8lTWxzLtyHiGCIutCY8YE3foST/S30nNHnSpYHEYOx7NIQTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jlrPk9cg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.41
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010041.outbound.protection.outlook.com [52.101.201.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E2E606A334;
	Tue,  8 Dec 2026 02:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E2E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jlrPk9cg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g3kuV/2FFDJa+HTBixPj2rG1eB1F2JvaurRtRTCrtUf1tyoMPNh0z4vM/+xFQauK8ZEo0zjAvnfmlBx+eXRby1qoe3KzYkGJYypE02cuUik+cggpL9c4bDqniJ48BHPYAmDRsa+jlWKNIU6pzSicdXSQX5TPS2/HQlVhvHngMCBLHl4POxCcEvChqHQzp4Lda7Tm2S96925v/1G8mfV9JeQEY6Vewdh9BmGxA55/a7Ou3iojVyoLN4ORMKxc/fbHAfaaQacU4FrIcCERsrfqoulqPo4ytOCwzfz1SsMKFXtFvwt34eR71pDC3xuRypvvNmZt5970WHUDnwfXXHhPrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E5DnaIpnwsXqaKZoTkyvPHZdsWtEq+f//3XVqdVAGuM=;
 b=jEVpukxFPOkTw2Bn/q8Gslqak0L7xVw5OXZ8VQygFWD7pzs/h6EMPVsIPDzrUdETjKu2A1cqaOByCqTB/ognccAD/uWM4c5QgTOQ1XrgYY4ehtCaD3Gpyymap5t3rwYLJ7J7ZyNj7V0H68ByWTmDcQU69ee0Bf+8nePWVG8bGL2i5GH+wxRw5/x+6AjYUDQd+3rTASielnfq0jBrQuMt6MbJl555pEu49ZzOBrjrvTwsVcnxOnEHsYNpqKLVaX/NphwapfFCD5ixjyXEFjv7IXNl/T50mZ+u+EnI122D2NoEJtAltcJSJ16RmOUj4YOXSWuGMGvxib+2FPV5yjRvOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E5DnaIpnwsXqaKZoTkyvPHZdsWtEq+f//3XVqdVAGuM=;
 b=jlrPk9cgb9DZJh7ve66BQRK4K56c0KM6ZJnMAL7jOi0kagCIDE2XaowLVXmE30VWnZJ5wSz5k8wrkkUxO8XtAFefRTmc1MDnQAuyxV4yTeFz0yBqw37ngCMB0uJ9Eb7Rk0r3+u/UTlQL/pvKvzhTB6ZgwUHzACqFd+rGjTzsyvrij/f92tAbOE/MKvj+ozyTiv1V7WdFkDOURJJwOXQQE3U6boKfMkc+oD4txmdFkv9YKOL3d84bTgiWQr3WrKZjdaHfnHbXpU1zV7kcx3gV3VrY6IOeIQ2KGEyPVSBYYQcGm3YWSbVe7CpnUzosb9ZygbEiUIdeIYTGAVgfR/KD+g==
Received: from CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13)
 by SN7PR12MB7955.namprd12.prod.outlook.com (2603:10b6:806:34d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 02:10:48 +0000
Received: from CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc]) by CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:10:48 +0000
From: "Qiuxu (Leo) Zhuo" <qzhuo@nvidia.com>
To: Lee Jones <lee@kernel.org>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, Dave Jiang <djiang@mvista.com>, Dave Peterson
	<dsp@llnl.gov>, "dave_peterson@pobox.com" <dave_peterson@pobox.com>, Doug
 Thompson <norsk5@xmission.com>, Andrew Morton <akpm@linux-foundation.org>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 02/14] EDAC/pci: Fix kobject lifecycle and cleanup on
 sysfs creation failure
Thread-Topic: [PATCH 02/14] EDAC/pci: Fix kobject lifecycle and cleanup on
 sysfs creation failure
Thread-Index: AQHdhn/gGkEfI2U4lUKHNLYP82kTEbdSZXHQ
Date: Tue, 8 Dec 2026 02:10:48 +0000
Message-ID:
 <CY8PR12MB729075B689E53A33CEA2950ED1562@CY8PR12MB7290.namprd12.prod.outlook.com>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207191843.1919506-3-lee@kernel.org>
In-Reply-To: <20261207191843.1919506-3-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR12MB7290:EE_|SN7PR12MB7955:EE_
x-ms-office365-filtering-correlation-id: 33eeec55-349f-4dab-cbfc-08df54d079f8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|5023799004|6133799003|261009223027099003|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 vOw2KxJa72T6+O8plbykHcz2sDroBCJfMDsRa19FbDB4yr8JDbg8alcdIRNmTvncgsUTNwDzJcSHc2WFUAFGfje4d05zAvn9rqTyGhc8FmSwf8AAsz0rTC9nuipl0/bAsRHxTSji2PT/MzkROz1BJHAqMAYS1MF9NPtBvecdtdfWo4ZVVIkj5sD0kPaU+ETgqP+6Hwjk0XpIXDs+x2fehCB8Kv5IXE0RsoVUNcRH7isY2Z69YQpkRYZtNjRKn0H1cTP7stawW8xvDxNFVZTzTYstukCJANPyDWOxMltvj9EtxS3bDCDN8k2XwvGGRE7brt1p6Xjxh3jpR9CHGyYbknl4SJXq+iH09JeIO2nA+s9hPCX5HDSUZEQ6VpSiaA7Oww1xUnRBYk4XSDfGtENsvENJlLU50Mx2t0jbs4Pc9kY+kYVcOTS3/3umUr9cgqJE4xk+sZ1cEH/DCRNtD8cs+sqgeT3t/PVB5RYMesj2HCjho9t4eDZ1ceo6lvNbfVyY0iN9kRoY2x9sy9bpH13tB9y8aj/l3YIaTOmyQ8zoR74UZTvhBXFxdNDDYJIsw+5HJCI0U6ZfUN7td9Yn0WsW5jfX33FmAmCX+Pn/t2EDSA19USL3w5AiQlJwXejQB17AppciJqWM5QXciUYTxSuhFbKPDi0rKYFvX765/FOXguCw9SAh3yrNgpwO+Gwjx0qMluwA9cHfnANUNRmkf8miN4HFBaHn9dKA7sjlw1v/esY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR12MB7290.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?LMIA2l9bAtkGfDnUSs4ILh3enonudOEI/DhsMhtsHEuZpYL+fmprrrMVUWlq?=
 =?us-ascii?Q?leMckCHd57WR6v6siJdOuuH2x8NO8yED7YDhlGcqNzDcngvYBnqw2CWDnnR6?=
 =?us-ascii?Q?w8LxSNRptm8hhXCVsxck1BbqnX3gPVD15uENgGXFUkw6PkU5V2SaP0g5GcOK?=
 =?us-ascii?Q?ceCsWe9E+YfunoP7Rwy3fgIbhhpeZN8xQZ/g+osReSZOUnucgpUiRy3epsRd?=
 =?us-ascii?Q?+bo6LCs2QpeBSDgpiC2zCyFmNp0UtMc2n5aUDDZ1MQmB5XPHY14J/NJgo2Ut?=
 =?us-ascii?Q?SahZYpjh3cvkQRYEaZn223PItj8vHn1wy7wHI/KY68IhI1E96joAxwqxRMVF?=
 =?us-ascii?Q?pCL1zERSehO1SdOObLD2BqOIN0yeRCvnO9FuzYLEKgusVPtP2uQsQCjkLC4+?=
 =?us-ascii?Q?Pp0++qaX6y3UiPLlojMqzHbSD7QgN1ME9jNgFDZMd/Qf7NUh2zfU1dtVTKat?=
 =?us-ascii?Q?sp6893QP/Tux1tDAPWdCdo5gA51VJ6na+QluRB/e5UjJ/NYVfKCt3DZpbMKf?=
 =?us-ascii?Q?Udwl3uGT/0sb53vc0usW5RHrLGTXyTgqs5/ZtXH3wjPVrcGvfmCn1mXxGlDW?=
 =?us-ascii?Q?LxyQOuJVnq0ByZYwgA+uTrnwZY1roX1Ru8HhH6GDbuPhmo9ADUlh/9Oh0bAX?=
 =?us-ascii?Q?65ON0nmxA54xiyPyT3w1SkvOP+4uU0ZQ9pT7PYNxaaDvhWDOhqysjlOtKD2K?=
 =?us-ascii?Q?vmnT9j5OPR8Q/kXTEs2zuB8o/rJoZG1b5h4yY0Vn4N9ixbQ0VcooqVtE3Owe?=
 =?us-ascii?Q?UqmfP09jZLH/VUZ8QYaVaV+/0qPjYu/5ZD9bCVdLa3If47xgIqKb9FROQX6t?=
 =?us-ascii?Q?4uPep7Ml6e/Fu4uuEX4jx4qjXkDNSXvfGQMYIkiAUU5AngheGbmyeCat3HiM?=
 =?us-ascii?Q?sGxF0Ppl6ZZyYg8NlcNsN1HU5u2aJyxasStQ8hYamnqR5t7xkGpBErHKHpJc?=
 =?us-ascii?Q?q1Va38tYD+7ImK3BuERznoRirSxCi/N1mpTAgfy/O7TCiLMTW1cdOPiEi/3K?=
 =?us-ascii?Q?lV+VYqmBDn5/k1gOsKSRQKqosEoiIQT/DZ0MIsArqfhJcJnw3db/yzjX8GZY?=
 =?us-ascii?Q?UuQD2EaVz1XfGBmp0D2LlLb7EESPXq+YDftMtZkD32dooJnPxule7Rwa+pBn?=
 =?us-ascii?Q?D2UQ6yaP6fcMbl9LmJdDsX1joGQRzkuTc01jy3kLca+kIyG+Y3NSFy0ye9nU?=
 =?us-ascii?Q?D/RPncz5gNQhS1vmlQbZ7+wJhslsyeDWS0zeXDfBrgu1hkAh9xCo7hdyiyPX?=
 =?us-ascii?Q?Uvw086qKB5tjM6UbvZqfUcG/nT62G3Mu3eC7ynYKgkMO1cqrMcd/RBHxqDCB?=
 =?us-ascii?Q?DoG6NCb7zHP1ePWwwqQKvS3Sx72+QfGieO6UlZhyukHm0bzSfJIiF29u+WMv?=
 =?us-ascii?Q?ziTngg7KzZyNO6tZVGP3p1Gb2CFby6Z45QYECacNrQ40lmwzhHLWQqnr7XQ4?=
 =?us-ascii?Q?M9Q6S3iq+Y8LsbMH4k2hWikc6Id5l+K2wtVgc9w1wrN/pNpxc6jbLveqdaHn?=
 =?us-ascii?Q?XwnOXUB+2CCZW5tdmaX8nYaT5HXV/3hls+kUTJaUGMA/zK+YdP0XlSzf/TiD?=
 =?us-ascii?Q?bqyEqG2ADGqjSEIlPsHn3Vi7oPvmIsjkFKEzXNju3YP+hQjPyeaJxLWY/BEM?=
 =?us-ascii?Q?d3exldX1gBiQx7tlDxZYqjA1C27bbb1rKFfI8FelBAuv1GZatyIB4JNI8vmB?=
 =?us-ascii?Q?FU/eClFNz3VWWydYMDwqg7GRZxA4bEYpL5e8skNgtDQiW819?=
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7290.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33eeec55-349f-4dab-cbfc-08df54d079f8
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 02:10:48.5832
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vMaqw72IPLpf+5A7DFI+7aDbT4xUEYJk9DjNViW/qxntcJT63veUDt/OexJ9c46/fHug7e1vAVzeeh77ElWzBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7955

> From: Lee Jones <lee@kernel.org>
> Sent: Tuesday, December 8, 2026 3:17 AM
> To: lee@kernel.org; Borislav Petkov <bp@alien8.de>; Tony Luck
> <tony.luck@intel.com>; Dave Jiang <djiang@mvista.com>; Dave Peterson
> <dsp@llnl.gov>; dave_peterson@pobox.com; Doug Thompson
> <norsk5@xmission.com>; Andrew Morton <akpm@linux-foundation.org>; linux-
> edac@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org; stable@vger.kernel.org
> Subject: [PATCH 02/14] EDAC/pci: Fix kobject lifecycle and cleanup on sys=
fs creation
> failure
>=20
>=20
> edac_pci_free_ctl_info() unconditionally calls edac_pci_remove_sysfs(), w=
hich
> removes sysfs links, calls kobject_put(&pci->kobj), and decrements
> edac_pci_sysfs_refcount even when edac_pci_create_sysfs() was never calle=
d or
> failed.  In addition, on sysfs_create_link() failure
> edac_pci_create_sysfs() called kobject_put(&pci->kobj), freeing pci befor=
e the
> caller's error path invokes edac_pci_free_ctl_info(pci), causing a use-af=
ter-free and
> double free.
>=20
> Initialise pci->kobj in edac_pci_alloc_ctl_info() via edac_pci_init_kobj(=
), add a
> sysfs_created flag set only once sysfs registration succeeds, unwind
> sysfs_create_link() failure with
> kobject_del() rather than kobject_put(), and guard sysfs teardown and
> edac_pci_top_main_kobj puts on sysfs_created.
>=20
> Fixes: d4c1465b7de9 ("drivers/edac: fix edac_pci sysfs")
> Closes: https://sashiko.dev/#/bug/linux-a8cbed8e-d6a3-4bb1-b536-b90fb288a=
1a5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

LGTM, thanks.

Reviewed-by: Qiuxu Zhuo <qzhuo@nvidia.com>


