Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=85.31.212.145
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797328567;
	b=IqtI2V5nhzoIgdqLIZQwkTzOufv+51rPN1V0+jEHapwQmBFMHWu61Aijn3BhsnUv8ElF
	 3RdktbJH3V6EEz6wSkZKXUouIwGkkNwaLgGJZI2YwCs9LarvCO7zSCLzPj6t5qn2RL5oR
	 hg16lm66lM+Fu8zqN7LD8Cx7kT7AWizVP2ev4uJ3/00ByuVXG+vOlUkab2AHXDmTa/w6h
	 Y44ipI4Tnrgkl6l/7bi5YOqt1922G6OiqormFTfiCS8K3RIj+ZFlnwNE4vZO8HfYn6PQ9
	 hxh4zw6fmH9F/bm4RhiT0YvKQL7aTprOnNO4bG2RaQ2Rmt78cY4EkG/se+NKB4MHcMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328567;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 X-Secumail-id:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Transfer-Encoding:
	 MIME-Version:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Content-Type:
	 X-ALTERMIMEV2_out;
	bh=FUSjgzFVnR43jZpAu1LTUXctcK1Y+yViZB7wPmwEZRY=;
	b=n+5UnoH6dYv109dwjD5WQX51jvZ7WkikoVPsemkpc09anM0Tn46CDJer22l2t50tnNbK
	 7NQfiQyPyQ5O5zMY4uIjVpbm56NScBa7CquLCLLIDYj1baRl+GNTl48H38/AJAbSXsxfG
	 qptlsLTBfJ8AZONNwu5QR/DdaXd7GZfKzQu1FnH43s4vc2OaLi+9ri0QcZjL/AyxnWufR
	 sup79KdxVwF7dBZEb7iy8HTnFu8zP1ynCSziT5nxJFv2+vcN7+zo1nM6HFyQx6JH7EZoH
	 DTr2Wz1xH9lfG/H7iA1NW7OaPsBUT7fzWBlyl3T6AHyPxsw7sr5PXp2GltMLT44BhXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=r2s-cyberdefense.fr;
	spf=pass smtp.mailfrom=r2s-cyberdefense.fr;
	dkim=pass header.d=r2s-cyberdefense.fr header.i=@r2s-cyberdefense.fr header.a=rsa-sha256 header.s=sec-sig-email header.b=IRTn1s2z;
	arc=fail smtp.remote-ip=85.31.212.145
Received: from smtpout145.security-mail.net (smtpout145.security-mail.net [85.31.212.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E0D606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 09:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=r2s-cyberdefense.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=r2s-cyberdefense.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=r2s-cyberdefense.fr header.i=@r2s-cyberdefense.fr header.a=rsa-sha256 header.s=sec-sig-email header.b=IRTn1s2z
DKIM-Signature: v=1; a=rsa-sha256; s=sec-sig-email; d=r2s-cyberdefense.fr; c=relaxed/relaxed;
	h=Content-Type:MIME-Version:Content-Transfer-Encoding:Message-ID:Date
	:Subject:CC:To:From:Reply-To:In-Reply-To:References:Resent-Date
	:Resent-From:Resent-To:Resent-Cc:List-Id:List-Help:List-Unsubscribe
	:List-Subscribe:List-Post:List-Owner:List-Archive; t=1797328559;
	x=1797933359; bh=FUSjgzFVnR43jZpAu1LTUXctcK1Y+yViZB7wPmwEZRY=; b=IRTn1s2z81
	bngTUSvsLzKXlu4NvpnpIPazhR6ue9mKspB084PIrMEETlLWfMtZQd61X8YNCylsSR3rpT0sEtz
	0PUfqVGfzwk76274YKU1QKpYw7gi7owLt6RxKMzMNAXOsk/H7IQVPj1Q5see72UguDi6WE/xvvu
	6dJZ8cb/lD6Y2Yvbj2QERAzwVFovul78sEXlTW9jDwqSj5tHiIFfVnAD9Y9Z5tzHajxWt4OiG75
	v5n1Z1uchIVoe3MSvwwY4ht30tC5vZSDu2crvrpAAOSC9vpd1l2hT6dDo+uE5/M40GFYcaU8R2a
	t5U86o5gMLwqfYYxenFVE1PVrhdxvM+w==;
Received: from smtpout145.security-mail.net (fx405.security-mail.net [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768)
	(No client certificate requested)
	by fx405.security-mail.net (Postfix) with ESMTPS id 0D3D5132E3F7;
	Tue, 15 Dec 2026 10:55:59 +0100 (CET)
Received: from localhost (fx405.security-mail.net [127.0.0.1])
	by fx405.security-mail.net (Postfix) with ESMTP id E8E9B132E3EA;
	Tue, 15 Dec 2026 10:55:58 +0100 (CET)
Received: from fx405 (fx405.security-mail.net [127.0.0.1]) by
 fx405.security-mail.net (Postfix) with ESMTP id A08C6132E3B7; Tue, 15 Dec
 2026 10:55:58 +0100 (CET)
Received: from MRZP264CU002.outbound.protection.outlook.com
 (mail-francesouthazon11020118.outbound.protection.outlook.com
 [52.101.165.118])	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256
 bits)	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits)
 server-digest SHA256)	(No client certificate requested)	by
 fx405.security-mail.net (Postfix) with ESMTPS id A305C132E361;	Tue, 15 Dec
 2026 10:55:55 +0100 (CET)
X-Secumail-id: <6b210eab.a03b1.18299.0>
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SgV/YpnvGFRvcJNDqhI8qsh8hHSzipLY+/gy9UcwewpjW8XMdKAFTcLeMhXAsORAmHOFxVNMeW2dQ6n7Fc0mx2YlJxSNJEVEmKUcwEA0YiH5M8LlT6umfG2eYG7p8sM5n47+xc2ZNV/FNnTPHUIowv3mpz4ZcVq61ndTRWrh4iQvRVZw2TuULTy5emlPWeAb0q73I3wnXBe5oiPwNvkY1B45rks88uYwHVyA5B4pwxV8JIgBZLFJ6nQcrjLDtM07D/EVU3txQk3NL2VgdgfXGWiLA93NlAUgOLlZuj1+IhH2+rWy3RbGMEx041c2GHg4gUG5z+/5ruONKEJoz0cttA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=microsoft.com; s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=njFjGpf5lv2u3qmmnQoY+gbC9Q9mv1sJQJosEj4vkgw=;
 b=CNXbe96jFJFO5GpvZxpdMAkQG1QeI3Grl4hR3G1RO/1fDg7K+oxy0aNVG/3xlfxSJ6LSLVUq2JVG/S+/FEV06cQNf4jSiPkZsU8JVcfcf1vHZlgVaey4KqFbZuxWXPf8AfVFrIi0T40Gw5GKDYBhpDYCmK2Haus3ZS99rRERA6rVTDuV0ZnyFe9/tAijRz59kBmULDpBRwXL8WVrKylZwDCIWji2tg9dyiXNxrui0gvRV8pzdVaq6Ur/1KY4KR3+ydNakRqz4GyphBkjjkg1sr7gvkk0KSfBJGrI5AKyvImFGExbjD/6O6d+bccl4JDkSCwKIY8HPeda2fGEjG9F9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=r2s-cyberdefense.fr; dmarc=pass action=none
 header.from=r2s-cyberdefense.fr; dkim=pass header.d=r2s-cyberdefense.fr;
 arc=none
From: David ENJOLRAS <david.enjolras@r2s-cyberdefense.fr>
To: stable@vger.kernel.org
CC: inux-ide@vger.kernel.org, regressions@lists.linux.dev, Niklas Cassel
 <cassel@kernel.org>, Damien Le Moal <dlemoal@kernel.org>, Sasha Levin
 <sashal@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arthur
 Husband <artmoty@gmail.com>, Mario Limonciello <mario.limonciello@amd.com>
Subject: [REGRESSION] ahci: forced 32-bit DMA on JMB585 causes silent  page
 cache corruption on Intel; please backport 6b28e0e7a073
Thread-Topic: [REGRESSION] ahci: forced 32-bit DMA on JMB585 causes silent
 page cache corruption on Intel; please backport 6b28e0e7a073
Thread-Index: AQHdjHpK/IbFwSOeNEGUU3uvG594nQ==
Date: Tue, 15 Dec 2026 09:55:52 +0000
Message-ID: <PATP264MB7258ECB1A600CBA7FF91DB2C995F2@PATP264MB7258.FRAP264.PROD.OUTLOOK.COM>
Accept-Language: fr-FR, en-US
Content-Language: fr-fr
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=r2s-cyberdefense.fr;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PATP264MB7258:EE_|MR1P264MB2180:EE_
x-ms-office365-filtering-correlation-id: 7a569c34-9306-48e2-e5d8-08df5a919b2c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10070799003|18002099003|38070700021|10067099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261022115727099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info: gsM+tlfC2QCCVdu1MVSIQNiOh+6zfIunuDLGHkx4QaPs1i/SbKr3AgYaPYHzyzmuFDpe+w0iqPP8g8keRxPEmeRli2sgS/Jsx3bTh6c+WvfACOYynpTWmfUVegLx2+QnzRVD7lJ+FxJqAKyuzTgpLsqE0GLJI8/hcEsW97ET/V1tvP9epNLUqb5Rq7/hEpgnh9RydF71yGfIxxoxpc/7w+eJWZYDaVcTtXXaUDgxD3flcGF13g61cVxC/dIVIki2EAMPD2ZKr+HoZNmadhFXj/UqSs6W0i3xsA2EWxQsmkzVZx55XGaqghII/1RcxzD0ROsJlAsNmYbmOAcB6RiqKrFUdJIvCozs0THENTnx/yVgobtZXbOPEoq2Z/dJFqukym7Jee7DmmjhFTG6vmd6yICbKTy7VVkdHaBoy96qDOPKM+aMWq58woELmC5gxup4jLtsCSn0RD6HjNgo90UqxNJcdoxF4C7uzGd6dbaRwy+yo9yJVBtDOUo8w4R/QYhcZi0CAv9ynKkmqvazMu/frXhgDBV8b5j9MxmjYfPGVoj/RpPwV08Zw+1roSMrrXChg62UG7IaH1GmU40lC2lj7hbmpGvmvXqDOaxVJ0aqSbaoR+E01BJfVrD9JP/4R43xaFR5py418fq3oigcyw5htN8fwv591Uq64RPb5B64NVc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PATP264MB7258.FRAP264.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?qcu4pm7y1BTYXlBHd7WVw9eZ256BcbniFZB465choCl4PbDEoeeni5r4I5?=
 =?iso-8859-1?Q?D0uB+Gqp6+NUjo0qkMkTDVKvlUWc1aCUJWPW8bjJP42LaVHD1VsPYtaYto?=
 =?iso-8859-1?Q?yZC//wqGvm5lOvL3/lJ9oj5L6cdSvcNjLmkPmRrHMKWziuF2C2JMM7F4+j?=
 =?iso-8859-1?Q?TC1Xm8B9itCkUAseEyTDvB/GFWXSSCvpspD+w7RjnZ+Jgo7RPiz14qCVLO?=
 =?iso-8859-1?Q?oRbJ2kf/itRqnzF5uQdBat8LlJsOTDdBAC+sfVcvjNkFfpF9TmJmCcKF0+?=
 =?iso-8859-1?Q?AhbbZ9SkY7iPQokUJgHcgb5iG4D+deEjKIs0scKl6a/70aGMgm82EPCI1j?=
 =?iso-8859-1?Q?Kxz+Ua4BPTw+4J0xZO7Fobuc51012jDvAhm234dxwlbDo6U4XWGP87E5eN?=
 =?iso-8859-1?Q?Tz+lo0TUZXU9KoJd38Vc2JULzrzeACLvHFe7m7BddixDv5Pim3uq4t7mQl?=
 =?iso-8859-1?Q?ZATgzQvc8WV4x2uUNu8SXBFAl4TNCmtIEZfuY6YguF5gWrkVyzFKsLL8mu?=
 =?iso-8859-1?Q?c6nEO6uEw72N+xR3Yqt6uXg2H+KnDNEVgR+0v2qGC+SHBFDuUmROofFoqY?=
 =?iso-8859-1?Q?FbA0L75xA4x5saKzlzHMA5GZkGGvPBl+NlphSPFIv/33eW4WcrHG5RmapX?=
 =?iso-8859-1?Q?wqHKsP6R7n/Sbh0HDxjBl22RFofsPzP+doPaKbGKr/AePBu1xP19exlMFV?=
 =?iso-8859-1?Q?AVFZ2TsRwb5gL7RNedattJrxEz9lct6sN+9M9t+kURrv1QZ+Un/moHxYJe?=
 =?iso-8859-1?Q?4LCGxkWvkuD8huzPUN6J04icfU06pjGlXnw6/Zhkr2Y3i2S2xzKVEjT+Ng?=
 =?iso-8859-1?Q?hB0AkW3z5CIUFmI6g7MEU9UtGJd6vzo0JHE5gpgpJ9tMdSNz+QoKwxigTd?=
 =?iso-8859-1?Q?684U3u95diZkJ2/Q7lEAMxB0HC569DWpEpyode7lfHswP1Hk//pFgbSdWb?=
 =?iso-8859-1?Q?tNJbwUrG0xm2LUrrD2w9+WmOK4OhZOfPO8+CVnGGuFLuyS0c+1ffkZVDAN?=
 =?iso-8859-1?Q?YIvUYlhlaFDbdqC+qUIJVjeWz2PENDTxOSj7xIHTN08eqzcp/thoEdxRaX?=
 =?iso-8859-1?Q?mPRThY5t7zbiOpqsz9eaCLK0JO8HqhHwb1xrlbKMPqDHEt/xzIgW02dh8h?=
 =?iso-8859-1?Q?VpuDKJxjRH66BvRqJIQ8nnlBXj9irMeucTDZ2GvkQX9bmos9++BOolAwln?=
 =?iso-8859-1?Q?3i9kS7bWww0WltoeKUVaBfuK4UYsDt2Kmtls/z9f3XE0goXn1TEo4gomTN?=
 =?iso-8859-1?Q?llFY2G+ioPAfLRMP/54WvBlM9uhjH9TlYIzDgKnXEcC21OG9OEUaAinGrU?=
 =?iso-8859-1?Q?c8k4mE2ET+GDT4698Fy2DXIkAoFc+BcwkODamW8VykDs4F697vggrx3qi6?=
 =?iso-8859-1?Q?vOXK/z60Ck4jon4VMWOEQgcY8z0danWGcTM9dIG1EM1USsRmFAioi5jd+M?=
 =?iso-8859-1?Q?7RpcdPx5U5ofHTv9ey/yCNHzVAZODrdsf/EGB/jFUYWA00W8t/56Fl+MwX?=
 =?iso-8859-1?Q?qFuDChztFr1hBu8az4rBoG4TBa/2sIxs8K7ZHuzSm+p/6DHDjRC5iaC8B8?=
 =?iso-8859-1?Q?WtHeVl2swZHevlFylmHL1qSjc0qKKoPJ/wrtyD0hqxH43yCMlUEz94nDdN?=
 =?iso-8859-1?Q?CyGX1F58yz6/5FeRH35Fuc2hp55yF54yGApJS78rXrdF84ban6IZppNVHS?=
 =?iso-8859-1?Q?1Vo2WGbSm+4ggzMPpLVxGQNys2QocQAFpi/mRyCQlUn64/LF1y7JcgMbYZ?=
 =?iso-8859-1?Q?nKtYsjkr4zGjUqxKMFQHxeeSLe6UF7TOhXxiOUGCmExFl5O+YDwtPPcm4z?=
 =?iso-8859-1?Q?h7U9UxbrDwe5bWYbR8zKd0/MZcC9Tm0o3oHf1edVy4Zv1xtEQyBXyxTX/s?=
 =?iso-8859-1?Q?kD?=
x-ms-exchange-antispam-messagedata-1: +gr1ETMaW75A/Xv9SaOdI08w1Knx4vEZTNXnR/R4ts3V1GXXaE7di9P5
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
X-Exchange-RoutingPolicyChecked: PXWoQp1jYP+dtBWOBh7ztx6Zw9sLFKSzi+Dw1A1dCvKw4UUklzDN3JtgMkDZr4PazlPJRWhEDnvV5MGpDje6kfWD5wzdue0m9Sxx0DxxCS7i3grSJEaKpaS9ngArYAkaOn/uqHYeQfhB3uuTKn43Oco4FfmfZic7vvXdcKkrZMegyJTwZfL6Hu3SPNNr6159CjNmrqcwSLyClMDBlz/FX/mbzEP+uO0KD2UFCLh4ly7FD+lTuMiaJS2SviTHlA+xb5fCZ/2FMSZNuyP/BqXnXr7nrSUHPo8WM9I1D9MKi2tTziklrbrmzL0TFui+5HPynmMLcmdb/wUu6o90Lom9Tw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: oKMQXOTg9MCT/h5XIaTy0JCeb0I3M6TXzElQARrP5FKJAtNaTbnCKhzDkEaLOMlH6xN+IARLh6bChBNvj61Y4SuD9EMUQG1Qp/1KOYzhSsUP1MQlJOUrR3I8637OsPVPv10UgXOwcG6wX78C5mshhx2qPNTeu67xm7yagYlA9GqK4sp+APya/nyeL/GoIgXmUQ3fujHi+AeLEK5Ynq0sghvh9apTCgEFIXYtLqO8+Vip0lL5s3/l0YskkQbdHWWYvfFwNS10wcG/bgSr1oCl18wNxfJS+/lmpnROOLOtzxXktqRocVqyckyR0bjVZTQIpD8qopw8tLT9wOJa9TJ+M16VOJ1ZpNd60eXHc/hrdMqZYt4p+FzH//XneXsU30muYda1sKJgPp8B60DcRY5xMfSBMJIiQQ3l7lD4FiMcYtNo5Xa0oMhvS6Y9SNpK+R1O6mnG/aUPahPxiKdMFy1VsX1qbh5itl6z/pjvoeVMj/uGo2tEgZ9cc4kqSuueuDg4FbwAhaPa9lj0ypz9R3Emob3d6vUAMXwijEflIX5pNwr2J54v5ICF/QzRxbv7EXJQWt2MZnkEFRoQd4T27vpLlutI4dIppE+h0lKPFpf6yS/xZ6JRQeG1y50dCPDtv4aQ
X-OriginatorOrg: r2s-cyberdefense.fr
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PATP264MB7258.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a569c34-9306-48e2-e5d8-08df5a919b2c
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 09:55:52.9764
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bcd3d2f1-b96d-467c-a7f0-d58159b27b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ojpAQo3aLoFhZ3LoYms8AsOi3CeKm2zKSTKIcUN3s1FDDpTMxsR2RO1eHFoi5bj0WRtGaNhpxviT3DJa1NrXkTriIhdhkDXaJ7nDpLp3ZtMBemsdXUudq8/KoIvplgU2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MR1P264MB2180
Content-Type: text/plain; charset=utf-8
X-ALTERMIMEV2_out: done


Hello,

Please consider backporting upstream commit

  6b28e0e7a073 ("Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB=
585"")

to the stable trees that carry the original quirk (at least 6.12.y and
6.18.y, and 5.10.y if it still gets releases). The revert carries no
Cc: stable tag. The quirk itself (105c42566a55) reached the stable
trees through AUTOSEL, for example 5.10.y cef1ba8d04ab in 5.10.258.

The real fix for the AMD platforms that motivated the quirk,
4fde44822512 ("x86/PCI: Disable enhanced atomics on AMD NBIO 7.7 and
7.11"), is already tagged Cc: stable. Backporting both keeps those
machines safe.

Why we are asking: on Intel systems without an IOMMU, the quirk makes
every JMB585 transfer to memory above 4 GiB go through the swiotlb
bounce buffer. Since our machines picked up this change, we see silent
corruption of page cache pages read from disks behind the JMB585.

Setup
-----
- Intel Celeron J4125 (Gemini Lake), 8 GiB non-ECC, no IOMMU enabled.
- JMicron JMB585 [197b:0585] carrying an md RAID1, ext4.
- Debian 11 kernels 5.10.0-45 / -46 (5.10.259 / 5.10.262), which
  include the quirk. At boot: "controller can't do 64bit DMA, forcing
  32bit".
- JMB585 Device Control: MaxPayload 256 bytes, MaxReadReq 512 bytes.
  CONFIG_INIT_ON_ALLOC_DEFAULT_ON=3Dy.

Symptom
-------
- A clean (not dirty, not under writeback) page cache page of an
  existing file reads back with its last 256 bytes (offsets
  0xf00-0xfff) zeroed.
- Reading the same blocks with O_DIRECT returns the correct data, and
  the copy on disk is intact. Dropping the page from the cache cures
  the file.
- Every affected page we could locate was above 4 GiB (PFNs 0x1b378f,
  0x207f3e, 0x11e1f9).
- The kernel logs nothing: no ATA errors, no AER, no MCE.
- Applications see it as RocksDB "block checksum mismatch" errors,
  SQLite "database disk image is malformed", or segfaults in binaries
  whose "Code:" dump is all zeros.

Fleet data (about 1,700 appliances we operate)
----------------------------------------------
- J4125 machines running 5.10.257 or older: 0 of 97 affected.
  The same machines on 5.10.259 / 5.10.262: 23 of 70 affected, each one
  only after its first boot into the new kernel.
- Of the J4125 machines with corruption, 33 of 33 have a JMB585.
  Of the J4125 machines without a JMB585: 0 of 77.
- We moved 74 affected machines back to 5.10.257. We have not seen the
  zero-tail pattern on any machine running 5.10.257 since then.
- On one affected machine, the swiotlb_bounced tracepoint recorded
  78,280 bounces in 10 minutes. Every one was for the JMB585
  (dma_mask ffffffff), and no other device bounced.
- Clearing Relaxed Ordering on the JMB585 with setpci does not prevent
  it. With RlxdOrd- set, we reproduced the zero tail twice on one
  machine. Both times it hit the same file, the same page and the same
  256 bytes, during repeated evict-and-reread passes over a container
  image.
- Intel Celeron J6412 (Elkhart Lake) machines with 16 GiB and a JMB585
  also get the forced 32-bit DMA, on 5.10.262 and on Debian 13
  6.12.111. We have seen no corruption on them so far (123 machines).

Our working hypothesis, which we have not proven, is that the last
256-byte write of a transfer can land after the bounce buffer has
already been copied back. The destination page then keeps its initial
content, which is zero because of init_on_alloc. With direct 64-bit
DMA, a late write would still land in the page itself, so nothing
would be lost.

We do not have a deterministic reproducer. In one test, we evicted and
re-read the same single page 3.28 million times and saw no error. Our
best trigger so far is the full-image re-read described above, under
normal background load.

Note also that 82e47533221d ("ata: libahci: clear PxCLBU and PxFBU for
AHCI_HFLAG_32BIT_ONLY") is only in 5.10.271 / 6.12.112. Kernels from
5.10.258 to 5.10.270 and from 6.12.83 to 6.12.111 therefore have the
quirk without it.

We can test candidate patches on affected hardware. We can also
provide the cache and on-disk copies of the corrupted pages, the
swiotlb trace, and lspci -vvv output.

#regzbot introduced: 105c42566a55
=C2=A0
David ENJOLRAS
VP Engineering
01 83 38 57 00
david.enjolras@r2s-cyberdefense.fr
www.r2s-cyberdefense.fr







