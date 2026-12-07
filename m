Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635171;
	b=RlpY9Cb3H4OdYO3RKLGGJV1xC7Z8fkh2E6BDPbfXdYBfMBG0nFKUDCYumZRoxaWNM60o
	 drAJzzSIRAlo2/AQKlxiQMMI0V2nqnKph5oraF7WRRPduP9kQC2EBCNlcim//YpcdmfVn
	 d8B+ecg5gtE2sVUF11rN9jOdxtdfcBU+Pe/k4hSlqOGA5JLjVP7gHzNbWt/J7KbweYn+b
	 0InaI6QZvxr/0RbYaWYnu74tZW5dLUNUjPm04SvmGvOw5lL8dQSWwZt5BbjV/isk1Bjov
	 DJG3f3IU1AKaVjz+OiDHcbaNuksxn3L1Bplvg3EhfUEM3x24Lz6W7xptj4qSx8XXfdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635171;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=4VurrupmUf+Kf5J52R28NwSgHB4qdMM2Gb0EXYIunjI=;
	b=z/2zBqKEW9m5d1ZelDdHviB6cqbAkZEkj45XviakKGNL5UKL/AZQAj5biw7mOIjNPkgH
	 OGA5XxFzrFj4L0KY0MfSxeiSIcjiFzfcQqjNFR1prYIg6/JVEq47eLAN0g1aTNZF2PmOo
	 qdqnAawBoxjHdV5xG3D2pB3nUp3tdmXvfXrO7A0Wmh8OMAUoQ8kV63AGu0l6NlXdcI/Sg
	 /RTiabXfOV4hhpZtOdDwwaBrq5ZPqU/eAOP0AtJ6NCLGqiyYkr2L7AIDj2KmEu3Ykl4JH
	 9ZEEMhixluYvp7yxtddBFg8pWKIFJukBfrAzhDijXTmVTw4OsYsoH3Rt5IZQREneG3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=widBFVJu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.33
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011033.outbound.protection.outlook.com [40.107.74.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17FB606A31D;
	Mon,  7 Dec 2026 09:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=widBFVJu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x0u5N3aU++x+oiBZOWUCJzFHDPmXgc4eOcfaRvTsMhUbAFl7b54kwmtgQ7wiZ6P6i3DoFRwDPTw9e8l4Ob0IxKSBdD97y3yLtHyaXgiFyXCfYXhxyKqhl3r3VsnZNLSs4iRc+/Q+pD6f82IjCWDujM/1MRTbknIWaZ18pHX+3UDpAOd6f9QMtGfwRAPjIP21modqMLrVKf6+v3cln/oZoGDfoGGwKPxYX+7XFph58BqMNac8IoCJohRfdvEx9QRbM0LhX2bS9koRPksIfn4BwomdugQ01bGzM0/Y8RfYszRZ5grKRHW0r8vQjcATUjNdLGwkCdhtrNA+cQ5QZtAWkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4VurrupmUf+Kf5J52R28NwSgHB4qdMM2Gb0EXYIunjI=;
 b=co1FXkJ4iQgPpQhwm4TX9Vqe/G/CqgB6Z6GJOa2J6HW2XzFhTbFIbVp+EVGqo43VvN9FOxVP8SvL0IJ5RkiSewUEG6BAw2dJcJ0wcKeufxskEkx7gjVsCRgtoyGZx3BV2NbpEXuw/cruladyPy3Lp/Od79SekSSed+9abD6bXoFi5PJR8KvyONlhRP/NG4FTzt7wK8DSnh5L6b1Js4b5xNs58SlRaYAfgS3Rt0lSXHgpm5t9z1uNErZqHtFZ/Zx05IgHR9mX52tmirXNRI3zwrM1QEq/3clbuT7HXqk4S+Hew/dupYcl+LIK2EfCm7iWeCQKAWKekcCEOp2i+M+yaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4VurrupmUf+Kf5J52R28NwSgHB4qdMM2Gb0EXYIunjI=;
 b=widBFVJuQ8IQX0pfn6jy2NybFR7E/qT3tgFlIZd30tQhR3+SQ5oMBZB2SLvzrxEqd+6Z7dwkFXwd2SnJkb1ynD4qqH3dstFkCm15U1XAMhQKB3f7HiiBzlRUsXPFGsiK2fma2b0gSza+deOG5AXxkAt1zbgCGWZWXSMnUW31TpU=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS3PR01MB10171.jpnprd01.prod.outlook.com (2603:1096:604:1e2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:19:27 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 09:19:25 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Yuansheng Yang <0xbeac@gmail.com>, jacopo <jacopo@jmondi.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH] media: renesas: ceu: fix IRQ use-after-free in
 ceu_probe() and ceu_remove()
Thread-Topic: [PATCH] media: renesas: ceu: fix IRQ use-after-free in
 ceu_probe() and ceu_remove()
Thread-Index: AQHdhfAIWt4PcoLpIk6brCNRuPZWxrdRS3NA
Date: Mon, 7 Dec 2026 09:19:24 +0000
Message-ID:
 <TYYPR01MB6603F6A201A4A5311F26A77986572@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207020931.3094639-1-0xbeac@gmail.com>
In-Reply-To: <20261207020931.3094639-1-0xbeac@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS3PR01MB10171:EE_
x-ms-office365-filtering-correlation-id: c6427bf6-2414-408a-ba43-08df54432fdb
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 qcq5t+GVchj5Acqfm0qrfUl7AYH+dn/SVy9OKpqYArvSWgOV1iLsRJ52NWLteAmT/DH3W90WytcWSxNzP5zSy2RzakypjtXNMamnCy60WGIdkFkA94KzOcQd7NyvpgTd7VpCrMiFMf/Ienen0lnKHNxHF+CS/DVgTTsqz4jGxpWOeo+RO+Lyg5BuSQkCHN7eqnbN3OK4nGxiQttZ8yfzWjEaS6DIBvQ34846Wnho3cJzmblI+nIvM516vM9sY15aYu65CJ+AMLxgaMv5AmJSwg5ekHbWorcq0YjnmxW65M18B4AD1ATfUQ/iyT9Zlvfy521a0pDpoJjDOZ/cuVtCKlb01TK60LPK2ZVa8mXa71tIAwcu6Rxr7KZlBSy+EAtAnvLNdsWQ2km2WVBcOXRQ0DVC1Chcs7BWLog+Z4RfTvIMPfLa+pF8PMC/Gwn5ntwWeiRiQjZ0Ktp5kcZ+f/hUIOsAfKpKfWoNNuIr1ttvqEWYSFlFNXk3qyWpUAcDZFg+lRmvfJyqFC40+tA1eSEc7KTa7VNzqg/Ie8UkMbqVqQ/Ta9MR5GMhNBm7/pDwpuiuVoacmC1Sp978h9iB3bpMLqLdWHsbqlxNnycZxlmFnXCxVNBIIWp3ufOoC00iB2GJVCUIP9GUCYXV6qyI5rEwQ+bOQMN5XFTRlscAbeMcqYl8BQOvN+s1zN9bB9NCwl8T4GfouuL1jATFzbs7iOuMuiEhwzZnFq5T9ETcB33lI2s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2M26c6D2pXentag/QyST3lPHJDR7KyTSdIjimz8olJaNKDemIOMpYYb7S8I+?=
 =?us-ascii?Q?yL62Ouuuqi2jgATGvKKCpRq4XYUtdDRCeXrdPwWw//0ARsFMYJQ1d2FXyZDT?=
 =?us-ascii?Q?1W2RAxVrZ1mU5WY6lDr+7OE+WnOOO0XnRdpmgk2hlqhHi6ETqwVs2uoHopaJ?=
 =?us-ascii?Q?VijigR5byiZygirJR32ydZ4/Lub6g5BAP34lUi7IuCJ8GH2VoDSiEBk4FPWZ?=
 =?us-ascii?Q?knKV3YAvqkcqQsaIUFydwvY1xh66N9YyqWNqYGpdKcajVQ11BVxACkj68X39?=
 =?us-ascii?Q?nzyPVNxmR9gV4eGdVilYAgCa3jJ5Weyha5KKRHI4hAOlc15U/sC69wihpBc1?=
 =?us-ascii?Q?AbzAQYURjijsbSL4dRiMe+LVBPETbNEFBMSiYR52+kQ+022IWok9A8xRjAuB?=
 =?us-ascii?Q?6reRrPQmqWg8mNpvtRXgMWW7Y5Qsti9asTHjikOM6MGZUoN7AOGZ9HTUyAqb?=
 =?us-ascii?Q?MVBsxdpjs59m1IVjsoM0lBKw+yJXnptZ2ak81/6n9q2ubKhr1y1of7/6uwtJ?=
 =?us-ascii?Q?d0iJWgoQCf1EOI+s49DI7Ye8TvpvhEtDANqg5o7Tw1oQzdxvJbMOh769N2w+?=
 =?us-ascii?Q?8L5msAsdPyZVEpWs48mUgQvMy9XDcqYV2whtDnuTQYl1kxxzlLGYK+ggqPtV?=
 =?us-ascii?Q?HXRRAqnYfDN5ho18Xb34AG2Eh1P9rn6K5Vg755sASQJZzrD3G83/m5OvBBWq?=
 =?us-ascii?Q?5n3vwfhUycOr+9huKDp3cPEsrIJZQGmQdpzGgFioyt9HlXk53TkLamydKIIs?=
 =?us-ascii?Q?PGTkP8AL38iB1J9hfXNaQa439Rli7DWEyAKhRlisF/6MrRu3xMx8c74fM2SK?=
 =?us-ascii?Q?fvfydDDu2VQimGmN6Qq+56Fig5e57IPYMLf9TYEMyig2rhAm4vzr19SXs2v2?=
 =?us-ascii?Q?kDdj8GEpMp7SOL/1yOSE9dDg/3WyhgfsU9Ae9xEX37bd9afEt9dP+TkPPGTm?=
 =?us-ascii?Q?PuqB/mnrfzvOwmXiDQUY0YGT5CNHJajc0YdRP5kSqN/H9qWsJEaRWsRsZo7f?=
 =?us-ascii?Q?mLGAHuHFuFC9b5pTuQP/L6qy9BAvw3lz287ss2Ee/J9KxgjujoitCctJL23k?=
 =?us-ascii?Q?FPtUCf2PxLo7Zg9tyOi//XeWi22DQonEzpjtp3CHx2Sk1z7nelhh/FLin0Jy?=
 =?us-ascii?Q?XW+qF2u+wLWssOn1TJNZjWHCZ1IAtVIbssHdFm7LAEYvGzSGB6zGhiBdgR++?=
 =?us-ascii?Q?9xjiqW07czflGg57djver5hY0etItj9GJysWP83s5/+bbad+CtEOkMRDzneY?=
 =?us-ascii?Q?0PsZFpgSuoqhlrDljczmuKXIvMBfUyhmF1vFxEKFtabXCC3OUBf0uzygu60P?=
 =?us-ascii?Q?0wgUSUscqWAMKhAre0vLG5iGVdnCxNdVT+KtK1K68UIzvseDBSIQGhmev2l7?=
 =?us-ascii?Q?0NCFBVuV1fW+l3l8EzGUYS0CLUrFfgqRXH0DwrK2D/+PP2TAPv7Drp1CfbQq?=
 =?us-ascii?Q?P2noCdB+PJ8KuzlapMWIzJFRh4bkYRueoIaMrGZuVjFbvfJKR4c6/Msm/M05?=
 =?us-ascii?Q?MFC1Iljahvzar4lIHllscXdf5imS30V0oO0i9aU57sLaYnagxmb/IaHYvLIZ?=
 =?us-ascii?Q?hLPmv99qVGceupxxF93NPv6QJ6zd1ARB4QC1p6JXTLhxQ5vDyW/GG8ybouZx?=
 =?us-ascii?Q?Vx3jZwbTS/9MmIykvodvJXru6XGWN4E+nhSt2hEQVSdRuTGOEte58ys9l0HA?=
 =?us-ascii?Q?OkuxcPu9dIRIpWoNZIl1b7L0VSYOEkYY7pVddMqRZyU6uYBKFw+U9GStvNAT?=
 =?us-ascii?Q?nJjH8DG63g=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c6427bf6-2414-408a-ba43-08df54432fdb
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:19:25.1292
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3vY3MkIv8+17+2Jx+EszxFvupQqJEskPobmz4z1z6H5HFYk2TNyTxkvAjxiSNxJTHxWSw9Fl9wajWnwjI9c5GmsKbZ9Ri4tHi7uWq62YhUA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB10171

Hi Yuansheng Yang,

> -----Original Message-----
> From: Yuansheng Yang <0xbeac@gmail.com>
> Sent: 07 December 2026 02:10
> Subject: [PATCH] media: renesas: ceu: fix IRQ use-after-free in ceu_probe=
() and ceu_remove()
>=20
> ceu_probe() allocates struct ceu_device with kzalloc_obj() and registers
> ceu_irq() via devm_request_irq() with dev_id pointing to ceudev.
>=20
> Because device-managed IRQ resources are released by devres_release_all()=
 only after the driver
> probe() or remove() callback returns, freeing ceudev before returning lea=
ves ceu_irq() registered with
> a dangling pointer:
>=20
> 1. On probe failure after devm_request_irq() (for example missing OF/pdat=
a
>    endpoints or v4l2 registration failure), error_free_ceudev calls
>    kfree(ceudev) before ceu_probe() returns.
> 2. In ceu_remove(), video_unregister_device(&ceudev->vdev) may drop the
>    last reference (when the video device was registered after async
>    notifier completion and no file handle is open) and synchronously
>    free ceudev in ceu_vdev_release() before ceu_remove() returns.
>=20
> Any interrupt arriving in that window triggers a use-after-free in
> ceu_irq():

The issue you reported is on probe failure. Is it possible to trigger
an IRQ in probe() unless the bootloader is configured for enabling ceu.

Is it possible for you detect this in probe() bootloader is configured
for enabling ceu and adjust the code accordingly?

Cheers,
Biju

>=20
>   BUG: KASAN: slab-use-after-free in ceu_irq
>   Read of size 8
>   Call Trace:
>    ceu_irq
>    __handle_irq_event_percpu
>    handle_irq_event
>    handle_simple_irq
>=20
> Store the IRQ number in ceudev->irq, switch to request_irq(), and call fr=
ee_irq(ceudev->irq, ceudev)
> before kfree(ceudev) in ceu_probe()'s error path and before video_unregis=
ter_device() in ceu_remove().
>=20
> Fixes: 32e5a70dc8f4 ("media: platform: Add Renesas CEU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Found by code review; not tested on CEU hardware.
> Compiled with W=3D1 on x86_64 (0 warnings) and verified on v7.4-rc5 with =
CONFIG_KASAN=3Dy firing a
> simulated IRQ on ceu_probe() error return:
> pre-fix triggered slab-use-after-free in ceu_irq(); post-fix passed 10 it=
erations with 0 errors or
> warnings.
>  drivers/media/platform/renesas/renesas-ceu.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/media/platform/renesas/renesas-ceu.c b/drivers/media=
/platform/renesas/renesas-
> ceu.c
> index 28c2e6a01..8a7aba792 100644
> --- a/drivers/media/platform/renesas/renesas-ceu.c
> +++ b/drivers/media/platform/renesas/renesas-ceu.c
> @@ -178,6 +178,7 @@ struct ceu_device {
>  	struct ceu_subdev	*sd;
>  	unsigned int		sd_index;
>  	unsigned int		num_sd;
> +	unsigned int		irq;
>=20
>  	/* platform specific mask with all IRQ sources flagged */
>  	u32			irq_mask;
> @@ -1637,9 +1638,9 @@ static int ceu_probe(struct platform_device *pdev)
>  	if (ret < 0)
>  		goto error_free_ceudev;
>  	irq =3D ret;
> +	ceudev->irq =3D irq;
>=20
> -	ret =3D devm_request_irq(dev, irq, ceu_irq,
> -			       0, dev_name(dev), ceudev);
> +	ret =3D request_irq(irq, ceu_irq, 0, dev_name(dev), ceudev);
>  	if (ret) {
>  		dev_err(&pdev->dev, "Unable to request CEU interrupt.\n");
>  		goto error_free_ceudev;
> @@ -1687,6 +1688,7 @@ static int ceu_probe(struct platform_device *pdev)
>  	v4l2_device_unregister(&ceudev->v4l2_dev);
>  error_pm_disable:
>  	pm_runtime_disable(dev);
> +	free_irq(ceudev->irq, ceudev);
>  error_free_ceudev:
>  	kfree(ceudev);
>=20
> @@ -1705,6 +1707,8 @@ static void ceu_remove(struct platform_device *pdev=
)
>=20
>  	v4l2_device_unregister(&ceudev->v4l2_dev);
>=20
> +	free_irq(ceudev->irq, ceudev);
> +
>  	video_unregister_device(&ceudev->vdev);
>  }
>=20
> --
> 2.53.0
>=20

