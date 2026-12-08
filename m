Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796741978;
	b=a7jNDbCEYRi+StH9B/9sXSLjA/VhgoNXgXLkITYqLahvz8OBGSej5UgtVHjXwwFZGTFI
	 ThfJrD7EvLhEyy0pKat53yL/4LmNiEFzXRyUqFGokPFiXBcMO7xxImu3n91gl78CPNBY1
	 yW43C87WsCwVWWADFuwZBkCpO0HXMISwrHzp1wWKXeTQNXgB78vEZ8iXx7NFHwqfpHswY
	 6bqaLyHQi4RfdIl466AOwzIKPyJoUTqlKBaefzY7Cjz8dkRFywTR3wy0DCa5fmTpqRUc8
	 RFu8Ile2CwbLvSqr/+dqRxUjt2dAfSxRxmFGXTfPuB/bzoWdTNue0RX7Lzsree5eOsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741978;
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
	bh=VpOOa78uR2KmaybIOuxZ9Ck2qVmX86R/ZzVbgRbEw18=;
	b=GG2wLryLWjCm+NPlxWliB5Pq3TL7d4Xk/UZn/YhkTcs1ttKoJX6tG30rnufyqQkikUj4
	 /lhKUeQ1Hh+rsEafmUE/C/DwbsIegW6ZmAoxdBp8Umn46tgG+B3BH5K0/YcUzpn56an52
	 u2YEhHO3OXdOayX4Wt1q220iyUCM2PTmEVSHmu10rflw9zOCT45ZkqGwLoV0Ek4XoxSa/
	 T1g+E3DtN17en+DthT8PHfz9D3+89s4lOIVF3KCRxuDNi6VpXDQ7Vb3V5EjdEhgk5ucut
	 7gzUCG6BtgEZhX6J7VAUmhTuK4GFU5iUmvOMvfup2eRAXfFRQkwSMZhZk17fFJT9MZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RYbRubXj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.22
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013022.outbound.protection.outlook.com [40.93.201.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B617606A31D;
	Tue,  8 Dec 2026 14:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B617606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RYbRubXj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWDqUQyGbcJ+SAvxp2Syf1hKnz3dAD7XTgL+I4gw8IewEQpRWC4chC1e+N97nK/dAARD4mDQMpx96T3qkGmQ5lIlSsDS3CJz6Q63yli+2IDde55vkRGZayDaeO90Ys+QL5ETsyF50fX5tjQzWCQ/NPpaWqjpTNq6DuTxyT0ofQPxlpJBXsMHCOdLF58jHYgV6ZaoCbpYa1Gp1DWMMb4A+0PAqvlsDWv2ARm8HoxEFqYCjVsQicR+wjrvDxBH1RI+uNERl/T+x63TdPnPaszNfxygcgBCDe9C4lWAWUJ5EU1FP0X48DoG1iwx6m/8MbJPQX7tVUzDMIamVI+PtMxGGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VpOOa78uR2KmaybIOuxZ9Ck2qVmX86R/ZzVbgRbEw18=;
 b=PF/8Jd3CkBxXCUusSQgS7ro6F4RJaS1RBSU8eQ1VoM3RN/kdvPB/aDtFhsLzaWUahQqYuOEKmvF2WvZtq/zkAkxIB9GXdQWjN32uLkD+6u2ONGoh4XmSHIkN0QFXy+OJ3YDEaNre36jFcGklFXwrTyOjyl0ZugCfCdVdTh868gLY9aZpTqIrpV1OxxrbnRfxuGRg+HBhR4HA4+ngt2cGVSLNwXUzMTsx/2p3ABPfrlb/pNfTeyM/Ky2SXJYNuVkpl3kOzZyerNZ5kWKst80afeA/k7R6Ik0w7OxEhlTwa/nvPuFj716lD+T891b4Q6xvn0fWpc6iKb3yQpziXsUa8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VpOOa78uR2KmaybIOuxZ9Ck2qVmX86R/ZzVbgRbEw18=;
 b=RYbRubXjjkSowuxolGQKzorVBpUXYOZv7JIgpV60aXRu+wzCdgToGCUOUW2upe7S8I/S3Y19krSFKCN80axEUaTJ1m+hi8p4w10Y0glg/w1B95lI98o27cMzYderf5Qx2Fno+apm4Ggw03/JRfcNomT8Oz0jz8Ixdr84MVqdNms+v1ljdZJnOtmEoN863G8aKQ0/OYAUOOwrR3pB4mByI2PrmszH4J9+FX+iUDxUntjI8M0CFRDJnztCaJ43+HtYch147riznyczumVc4g+XbbXuMyu569qTCmgHzCbCXP0xlLpYaP1RqrT1iSaKSapzKLPCIPq6YRbDtDjV6iznng==
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 (2603:10b6:170:34::19) by MW4PR12MB8612.namprd12.prod.outlook.com
 (2603:10b6:303:1ec::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:59:34 +0000
Received: from FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342]) by FT1PR12MB249006.namprd12.prod.outlook.com
 ([fe80::d278:a9b8:f37f:6342%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:59:34 +0000
From: Asmaa Mnebhi <asmaa@nvidia.com>
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, Bartosz
 Golaszewski <brgl@kernel.org>, "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, David Thompson
	<davthompson@nvidia.com>, Chris Babroski <cbabroski@nvidia.com>
Subject: RE: [PATCH v2 6/9] gpio: mlxbf2: Embed context save registers to
 prevent suspend NULL dereference
Thread-Topic: [PATCH v2 6/9] gpio: mlxbf2: Embed context save registers to
 prevent suspend NULL dereference
Thread-Index: AQHdhyHP8PmUYY+3TU6cHs7khUuEB7dTOtDw
Date: Tue, 8 Dec 2026 14:59:33 +0000
Message-ID:
 <FT1PR12MB24900663FA434DF02B916C0E03D7562@FT1PR12MB249006.namprd12.prod.outlook.com>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-7-lee@kernel.org>
In-Reply-To: <20261208143729.732005-7-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FT1PR12MB249006:EE_|MW4PR12MB8612:EE_
x-ms-office365-filtering-correlation-id: 825b7be4-7f89-4e6c-ae79-08df553bded6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|4143699003|11063799006|261009223027099003|38070700021|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261022075727099003;
x-microsoft-antispam-message-info:
 Was3/2BKWkGpGcQnq6gm/lnHpBsq2mc4zHLAPtSTWp4hdUqfX/89reNVaJ+oXdRn0yR4eXEuUEhfVgNn66s0QyKHNetUj+oGvrXy6IilyLpOSZSQYC00jmlLvsdQ6jEfBdT9gB/jphd4puRUPld/cVm7gcC0ukVvfOdn8FEgFyySJ7EftWoSuscrzBl3gzpvqa+BUcyeyDNauPWBr+8MoZa7RBuimVINzPQhc/ylWGfE7uJTZbVZgF7Z9EnweGc00Em3VefYQPuUz5oiIqtf2ZoSYb6dhAv9Bxrww8ZQARcV/XSR/RMWLsYL9vYTBkpFhVr7NPhZ4foXwdAHqoBA6qjakV28gi957Q/KEdnvW9lIzwaYiTlT3ToXR9nwbo9NPgEv9C0ZRyQy+PHPIAvPOmfWfmeKTmZHJjROzu9NkJVF0DKVX/7FoAirNigSIYiHEaR6Qotx9eSeKwzGuL5udtnqmufzu+heZuqLGEhtc9yNUvjOHApp2qPe/+Q7kEZ3E8D2JP6T3Fn4NS5TvmnOQr9I6ARHUJRmmeARtVDqcnY5Xeyn1yVRtRHB0PTFyLdmiUQgx3cIUiBNEFOG4e5g3r21JX+K4a93ozp9IjAndkqfTGB6sIIMNNQTS5/G0t+7ncT6sWy4tqZCwMIrlrEkm1HhXKIzZokZ2DBRdkiV3Qul9e6TxoqJ5e0ivH2HEuOShQMlc+GZYj0gDEA37pAs2FRo5YbvH2gE8H4aisOOEbQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB249006.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?T67RBL6H7+ZciBQmyZf/gtSdblSVp9YQ7rOi3jfMVuhcwJhtUJLNL6NE9d2g?=
 =?us-ascii?Q?rkQLg/xiUszVdTrvCY40PlgvjJDbbzFG71TqB1TunHGIl3JrY0G/IFr0FDKu?=
 =?us-ascii?Q?y/BMcBUiBUFqRASAdnrwMD3OUVCUtLDnU2/ZrdjlUiy2XhIXJs7o/xN9I+ME?=
 =?us-ascii?Q?/59gLqTxB0AdqsRXDfYwb6PV+M5OpzuUbjtgEZ0C2vXaFeqn87qGHumgwdFl?=
 =?us-ascii?Q?JPeOgypvwcn2KSoI4Ec7uhyDh9tCcvAxXOexpGW2uhA7Xg9OHUpQECiAZqwn?=
 =?us-ascii?Q?AYW0BDLFfbYkeodgpTIUNeHwviX5PfzCNTlGjuQomyQDFkCIJReZx7bhM0l/?=
 =?us-ascii?Q?aelp+H5SbVZJ7Ursjvb4wgpH9pHjGJ/V5Y4f6I2Wv4hn/wr+gILqy8OpnNiF?=
 =?us-ascii?Q?ywFyHsz+DdiCFv1dvKomOyHMA08rp7alW+XsgpJ07onUzUCUnvUH9ukhVF9O?=
 =?us-ascii?Q?Hn9w3FelrjMcUllvZ0SWsBhiG1kw6dH+G6nFMqTZ6Xvo3WNjNLIvWcmRRQVa?=
 =?us-ascii?Q?01QUKDVNq0v/qGfIWXWp8wKbQfrjjTgdkApphcUuI8YsMp8j4TzKqlONHqWG?=
 =?us-ascii?Q?rfGb8TWqFmMn+rLzWuaCtO5cT54c90MVvc3D7o/WCqYwKrvN/87nnei4wWaC?=
 =?us-ascii?Q?MO67b08qX5lngP8eaUyAFZHxnHeRHXKRazrKtH8+1wJwSasUTgHdZ+mOB+bo?=
 =?us-ascii?Q?b+yYodNeIaKfu9TeWkSDi5BjW2hBvbuOdrwJ6Yrh7mGeyIBI5feIZH4d4Dri?=
 =?us-ascii?Q?JB6UXyQj9m4N/WZB7u9f4jZCdiERbawxxXQpUneOH7oJ4gWzAFMfTJiCzttF?=
 =?us-ascii?Q?wx535C5TWYI1Vth/i7kNFE1yWUXz3HS5fOM+u0RH4v9K/pxfAm7nHdNcTZG1?=
 =?us-ascii?Q?wW+BYOvCfQYPgFTIiQBHoo6V7iqgn5aMto63Ocs3331XRwjZJDipYNxGfxCI?=
 =?us-ascii?Q?RQi4C4nHzxY+hqGABYdAS3/I5uTvjuc4jHGvCQCLLqL9WgTfYXcwZEn1cV5i?=
 =?us-ascii?Q?1WoGcJ16YKbTaNXe1XKcBc1AuHtj4lFdaqwe+zKahe/jSVr/3r1ldjrZLYJB?=
 =?us-ascii?Q?2gEIjJVw1upXdTmU9p46JLhJ4gCt6lLud8Sk3DX146PdbOwB3HlhmZMKQP0J?=
 =?us-ascii?Q?2WEsX+lwPrapL/ylAuB9Fb3Xf2bVv4WgR7DVvWrzNByrLQY7YwKR0pSxvEXm?=
 =?us-ascii?Q?mBIPbXQ5jiUsLUm5WHURaidi8P880WwSpErU59Q3xTab75bO7TEf1/zKtoOJ?=
 =?us-ascii?Q?rqXiekbFUiS61ymv0xWGSL+Aolhf+pbaOc+U9zjX3mkleRif7NqHiXj/jBej?=
 =?us-ascii?Q?D4YOr+tl37IVIk4whiJM90W9+HheUsf3e5OoKzJ5t6fGeuWJMA3KbCA3Ticc?=
 =?us-ascii?Q?fwm2xesyRc+4UF51u2GwO/VlWteDXvaIxRo2WI0x8H2Tqi056v2TkEgVjz+v?=
 =?us-ascii?Q?7W6T9lqfQen+DnCd7GevBR6CB+Q2IBC1isrd9s2PPl7M/36+UiVRXxZFLqWl?=
 =?us-ascii?Q?BFLmwIxq1BtXKMIgc0K5TefuSFJ4VJcTITWoPP8hfKZDANR37G10dMHp41gq?=
 =?us-ascii?Q?RB4T37QG7RcxeVQbyLl6macUQRk78TZevlkAvTNJJwUsFxYKES77kuR8nP8L?=
 =?us-ascii?Q?ii6gelcJZEhrnE05m9jXlDwts64qLN7wPjIPv420m2VX4UEcpM7KX2usDaW7?=
 =?us-ascii?Q?piUHTcIXfWODrgLAsVssL3a5BtqgJn6OzaMF0iEAYzQY3J/Mi4foS/8WRgYH?=
 =?us-ascii?Q?zXzfUWAQEFzMe2NX1M6qxHu6KiytZJ2MBa7VVyJeN2piK0G4KDD7?=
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
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB249006.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 825b7be4-7f89-4e6c-ae79-08df553bded6
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 14:59:33.9521
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BIEiI/l23YCAl8e+i3lC8Poq1ha5jPnwPJKCC5HdIjuSilyh+iRU3oXElGtCA4B/41OCPSSJQyaM9Wx65cPBJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB8612

Reviewed-By: Asmaa Mnebhi <asmaa@nvidia.com>

> -----Original Message-----
> From: Lee Jones <lee@kernel.org>
> Sent: Tuesday, December 8, 2026 9:36 AM
> To: lee@kernel.org; Linus Walleij <linusw@kernel.org>; Bartosz Golaszewsk=
i
> <brgl@kernel.org>; Asmaa Mnebhi <asmaa@nvidia.com>; linux-
> gpio@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org; stable@vger.kernel.org
> Subject: [PATCH v2 6/9] gpio: mlxbf2: Embed context save registers to pre=
vent
> suspend NULL dereference
>=20
> struct mlxbf2_gpio_context declares csave_regs as a pointer that is never
> allocated during probe.  Both mlxbf2_gpio_suspend() and
> mlxbf2_gpio_resume() unconditionally dereference gs->csave_regs, causing =
a
> NULL pointer dereference on system suspend.
>=20
> Embed struct mlxbf2_gpio_context_save_regs directly inside struct
> mlxbf2_gpio_context.
>=20
> Fixes: bc0ae0e737f5 ("gpio: add driver for Mellanox BlueField 2 GPIO
> controller")
> Closes: https://sashiko.dev/#/bug/linux-a27fa304-ac63-43b1-94b8-
> 0b30e7a2e1bc
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>=20
> v1 =3D> v2:
>  - Rebase onto next-20261207 (no functional change)
>=20
>  drivers/gpio/gpio-mlxbf2.c | 14 +++++---------
>  1 file changed, 5 insertions(+), 9 deletions(-)
>=20
> diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c inde=
x
> c9e08a7c5eba..9c772ebf0514 100644
> --- a/drivers/gpio/gpio-mlxbf2.c
> +++ b/drivers/gpio/gpio-mlxbf2.c
> @@ -72,7 +72,7 @@ struct mlxbf2_gpio_context {
>  	void __iomem *gpio_io;
>  	struct device *dev;
>=20
> -	struct mlxbf2_gpio_context_save_regs *csave_regs;
> +	struct mlxbf2_gpio_context_save_regs csave_regs;
>  };
>=20
>  /* BlueField-2 gpio shared structure. */ @@ -440,10 +440,8 @@ static int
> mlxbf2_gpio_suspend(struct device *dev)  {
>  	struct mlxbf2_gpio_context *gs =3D dev_get_drvdata(dev);
>=20
> -	gs->csave_regs->gpio_mode0 =3D readl(gs->gpio_io +
> -		YU_GPIO_MODE0);
> -	gs->csave_regs->gpio_mode1 =3D readl(gs->gpio_io +
> -		YU_GPIO_MODE1);
> +	gs->csave_regs.gpio_mode0 =3D readl(gs->gpio_io + YU_GPIO_MODE0);
> +	gs->csave_regs.gpio_mode1 =3D readl(gs->gpio_io + YU_GPIO_MODE1);
>=20
>  	return 0;
>  }
> @@ -452,10 +450,8 @@ static int mlxbf2_gpio_resume(struct device *dev)  {
>  	struct mlxbf2_gpio_context *gs =3D dev_get_drvdata(dev);
>=20
> -	writel(gs->csave_regs->gpio_mode0, gs->gpio_io +
> -		YU_GPIO_MODE0);
> -	writel(gs->csave_regs->gpio_mode1, gs->gpio_io +
> -		YU_GPIO_MODE1);
> +	writel(gs->csave_regs.gpio_mode0, gs->gpio_io + YU_GPIO_MODE0);
> +	writel(gs->csave_regs.gpio_mode1, gs->gpio_io + YU_GPIO_MODE1);
>=20
>  	return 0;
>  }
> --
> 2.56.1.987.g2ec0ab4260-goog

