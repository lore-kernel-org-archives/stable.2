Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798235699;
	b=DLquN0uHR0gT74fSO5I7BF1gkIC5ixBHwfkLwrDVi3I2PBXUnHmXdqTuMlJ6e2565wXy
	 FzQsUJF9imFP3rmXwN+75c4wQNdrT9R1G/r4x2BRj0cu0Zi6DPI7oPz2tB15Gsxgtk3VA
	 OtEbhX5xvkauywoXEQLv8td0obp+sr/rO/LyCVHGPT0cfohFkW9vsMPf6j1lYj60bh0on
	 znw2VhY/X0njtgjJd9ZsBkAFEwqc+XWwp7+dyE6z4gqh7QwuASsNuB2rOlIIaRF9dw+ap
	 1EJWCecJqpQEqHTEk29UTdgABz2HRec+lQwevQfnbinm0zrZCYjVNQMpLjgngFvqsLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235699;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fL2+p+clGrajGfMRH7geQX/scDwGlrYNdVPzXdGsYNs=;
	b=3OKtHUhOeGg+5saKzFsdye1Ixwn5kKfJqZIJUGwbtWNTSMh5v2ntjMWPlOvubrYVop/p
	 TraXDCYzufsBmADCxRPUo1CnAhooP7s9NpXzBHzFboBkGTk6dqxBL3nJ1NyQ3tJ73I+/e
	 cCKFweiUlKvvnQiatJroBEh3ZRayOCjvawRSUuGTnp10u2xtzUG/x0sOzzoyjBl9YVg4n
	 vcTEAA0EOjMwmIcZmWUVHrEPUrAmrAt0oM9uNLPOt2v7l2kJ/lG13ab2iIKXYBr016liU
	 JUn6lpAiMS4DlQhPJRnQZE3d9R1zOQ4L+UJ7ozcA6wHxGZJw/jYCx65WAq9OX0lr07Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=TA8BNTvg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.50
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0050.outbound.protection.office365.us [23.103.209.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338C1606A31A;
	Fri, 25 Dec 2026 21:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=TA8BNTvg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=JZYS8yK0QOgUgNOyb4ctklM5mrVQ2V69elfhLdvqTYdPa1HOunzlXjg7RLsyT6SsRN6duwxF2C5IHNOdebDvpkvGeTv984GmfhQZRDt9CIV4AdwWCyqv07gGbNHzMg73kYqO/Sj/Yf+Jqht/S7TrrzVM1tKEFIHtinghuxERgrR+9F5hOTT59ZR82+rNGCzAYcXTHTThg1r7mQvWgLNHt5FIGllOfE51erXZtbzIcWaTa7gcsHF/g0Qm7uxixMMYYCHHUeoqfHQmvoPRmYEFFrezJDfL7TiSyoQiyI2+lkIuyK8uSnjBeGCaHPhmhcZjHzm1wtrGud14mVEaMw5eIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fL2+p+clGrajGfMRH7geQX/scDwGlrYNdVPzXdGsYNs=;
 b=QnRu9J2jjXZiivN+/VIwVi6pZHnWc4QtW/Hj4VBhAyW5YtLpDEEbQ46MEMrL4sfU/U4KoA08RkTEa8TbPVqofDgRkWah50esQ038kaT+7/WOCzCwGiWMP6ABT/v8XMRx2ePQsrD1CPFBdPO9UfsspsF/A+VkB17SF5Kq/97SZ8GMOb0tYLQDVqBDK8QMo1qFAlnv+2M1Z74h+oQ9ouwxmktr3m0g0NKBj+KP23cKPOtQyAnx+bGE1QLObpv9baX/RZXGwu0Vtns4xT8EDPq2dnKPN/CRLiEFIchSNrIOSRcp99UCL7x8s3qp89Se1daxZ1RG9jbXfr8ff0SpFoFvzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fL2+p+clGrajGfMRH7geQX/scDwGlrYNdVPzXdGsYNs=;
 b=TA8BNTvgSay00cP41N0edMM7WCQipaDwm+Obn2TcwV3v03eCMYLG5UGErzvAz1Kc4iA3/5vQoGVXET0Y5RRqrPafwSFddpZ5EhX02FbK/iyOsY5OkCb/b5fruMNbWZ56yfxhj88R229HT5LW/kRmUy2cAMgziVy4WPjdVmAnRE03N/CEIob4xGaO6CEbWt4kj6kEL6jInLXAKhU+QB6yyl0kvqWKIEBT/Bim0L8x06NuuR5wYF+JPiA2AHL1HZx0d/oDY5ip1h9BRmn5hmra+h3U6P9Ap4DPpDKIB+n4tQrTCHXZTz+VFU7lBpkSEhL94j3Mw//Y/sIQcw6sYwN+JQ==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB1518.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:196::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 21:54:50 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 21:54:50 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "stern@rowland.harvard.edu" <stern@rowland.harvard.edu>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>
CC: "usb-storage@lists.one-eyed-alien.net"
	<usb-storage@lists.one-eyed-alien.net>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v2 1/2] usb: storage: alauda: add timeout budget to
 media-ready polling loop
Thread-Topic: [PATCH v2 1/2] usb: storage: alauda: add timeout budget to
 media-ready polling loop
Thread-Index: Ad2UukrClSZS/xO8Sr61UC7i4Wonrw==
Date: Fri, 25 Dec 2026 21:54:50 +0000
Message-ID:
 <PH1P110MB1363820878F89F5210CD6001DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB1518:EE_
x-ms-office365-filtering-correlation-id: bce495c9-fb12-4467-5f35-08df62d1b30e
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|261223233116899003|366016|1800799024|23010399003|56012099006|6133799003|261028144727099003|18002099003|38070700021|261022105027099003|261102123227099003|261022075727099003|261009223027099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 9dGdh6gJMxPfelc1UXbtEvezq8haVFU9RgBLjkvbs2/M4LrCBVqqCjg9Azj/dprjHwjO6ZociXXIhN3hNnQ+JP5CCgtN4UYyCjIm/dNzVQvPLNDyVIkZr53aBScGBX6/DL/G6a1cV6hS38DJar2BeTZpFNV0t8630VURZbuHcQDoGc4H/u/hq4Vx8USUjbeEVan7WLaIklctUs2T1wRTQfOHZNDIHdbezCmd9HRIbkt4UVYtqZ0yzQuS7VQ5WIvTVcQ/jYTyLFfjKBvhammgbJrsEyqhz+w7j54MAows3IJzQRCba4wlovV5nSHA+wd554ZBbGUriibUtYLgZR0F97Sc+rBgbla9Qf5cnDbDE1H7UKjaezSz9D/86230zmYDHMshxOqcs08sBX5fx+lczYqy297/qhxGnARVl5VE61Iov/F7vO+x95fEPOIWYXS4m/UFWvvkDpqjw/0ssojqttN2hgqirxylt6bixcEBFxtdkXMHbPV5hsoppJ4Uud8Rbq3fl3vHWwQ/2WM50I4qDARsGOLnkAuHpGD1qeEfa5z1eTzhjg8VeYZ/Aj0HYzLdLOWY39xFDVqdw+62ou5/zsXWSpT/rUfmL4iuIzyUC58d6wynccPBG0i04p9FGbjDEKqbtzY35UYtOM0Ov4iAp/4DOY+7P2WI1xoeukAfR6BDig5dAICaUo0jNKVGxuMtk98HuKqWaTOtPbxiTU0CbPAylc6lgYdFd5Vl4HXWDaU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(261223233116899003)(366016)(1800799024)(23010399003)(56012099006)(6133799003)(261028144727099003)(18002099003)(38070700021)(261022105027099003)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Vlc6TLDllENtK0I+aautiGzpZuyIIMaylTU959Jt6b1h+Q8uZtnC5YRLvIhM?=
 =?us-ascii?Q?I97cKthQehW3bs93D283xPW952PyWdaf3SRejGWx9mggTxAv1TDM13tGTcwV?=
 =?us-ascii?Q?uksnK80KJiyWDfpw1G5qQ3gu30iaHcqlDaQgQDvZN0Y6UCmNi8Ji10n7gW/c?=
 =?us-ascii?Q?LgHQ3RXgJFtmvj5f4hW3G8z2tlyccue/M8qxEi8umbxPN/GcdYVX64Kk5TVs?=
 =?us-ascii?Q?OPmjBq30JMnlYwO0RXBs9odEIj0UWr2V0JJh/fLTDiliz75X0zpNaPQzpQId?=
 =?us-ascii?Q?g9s1K3PAK8TsIzCacJg9ATZg7P5G0Y8LmQugB0++DLnNx88crUnnePaS5l8H?=
 =?us-ascii?Q?G8U32nSjW6VfnbvkcoKC0g9yq3qGygVQlCvxA4zd2TQ0OSGP2GQtH3jFApLz?=
 =?us-ascii?Q?W5C7Y+VNuzR9iQDtDyYeXd3oowOOZrH+s2iZ78txlOuIPIht4EmQgE8ViXl3?=
 =?us-ascii?Q?XnXcn8CfU6Vd9/01uDQJ9QsjM6iVjSZSzx/MJakdRH9Uo7DqafbRF2GwLS3p?=
 =?us-ascii?Q?LbeZecForAzxpw463zI1GM0xI+3ZwFlJbP90ZtF//xvGz6xApTiw7cYvOmV6?=
 =?us-ascii?Q?LUJkg6HL63a9FJG6k3hzpILTsjx0cdmiuzoMRzRgznfDhDwldOkXDByjZfSt?=
 =?us-ascii?Q?0br+fzjA5Si47FR6IfClj0SSVAu0s7gAtINLcLMBVyj9LlBxt16GdUJo2BKd?=
 =?us-ascii?Q?pbHQ0TFZzXRDINkPtoJzCP0ttdcKzS25ynMfX126i1I17f841j2NuqFT2jsZ?=
 =?us-ascii?Q?ZqNOwXmtuMe0/zR+++9YZEknozY7BXMiE0cruJpSfJx0gMPm2QhhU41RrrVO?=
 =?us-ascii?Q?xyotAY8EYkIjFCKmt/ID/I2MAeJ1fZnbTvLDsdgDx7SlYfyLvxbgFkeBi5O5?=
 =?us-ascii?Q?UrQ6aFa8IwczbODKnsnvr9uS7EF3by2zgPS9Rj1S45H0fzWCPC/hV9c47bGP?=
 =?us-ascii?Q?Xvv/K1s0SEX8hQZHD5SI6ZLl2Vv8qCz5pe49SlAyR3J7LTrpWAanAaaJCo/B?=
 =?us-ascii?Q?6OyAQBTcz52n0ntkSNEVnKFbu9gqpVOjAVOnmFMW8eUm7Sr6cHspaPq4u7S/?=
 =?us-ascii?Q?LpaQJFxJWEeHmr0Sz7vxmE1MPQAVDuuopcux4p5wwZtNvu1fcu9bQIXLIdZk?=
 =?us-ascii?Q?r0G4RyNmBrmeAy7zuw8XKOYN9CzBZl+ovHE+G3mEQD8W0a9K9nWXOZYzgn4K?=
 =?us-ascii?Q?8XLRx1f4Bvxu7cGUBfpYMGLpC5k7CO+VUNYCa7SiXw/62W2Rd3z2ZAxHq+zS?=
 =?us-ascii?Q?Wg2de+DMVuQTSgNM2thkMUdgMZTDO62tWzAutRBVDjrOb6sQpcDIqNhdypvG?=
 =?us-ascii?Q?R5WZjSSzpi7MYqR/dL5StHLph8/nkce19/O0n+mi6CVetVyzsNc/ONdHMee6?=
 =?us-ascii?Q?qPOQ2aT3tHWanEB/pf37qhXrbKGgQrrSw6ZiiTrNC+fP0hQEZ8zbFhJsjHRe?=
 =?us-ascii?Q?asmmjW0uB+eC4g5MpnXVrn4/EFUrW7LrGx/ruxtfimCTKGzZhVa3bONF49+C?=
 =?us-ascii?Q?ewUGgkpJfTIRtYDynqmnpFG/XGiJLfJ2sUhu+BPeEpUpBoXBnacsF1Ddg9Cs?=
 =?us-ascii?Q?rejIaOffaifOnzvBX+HE/GzcIx6wedz1myLA1bZBAt2cAchWfEIdtcGbp7R+?=
 =?us-ascii?Q?MOZB+P2EB0mZmy9ow+buPakfMZSLc50KqI8Oj6r9DcHuzKKGzGMutaH5wvFJ?=
 =?us-ascii?Q?o1h7rA=3D=3D?=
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
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: bce495c9-fb12-4467-5f35-08df62d1b30e
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 21:54:50.1203
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB1518

alauda_init_media() in drivers/usb/storage/alauda.c polls the device's
media status byte inside an unbounded msleep(20) loop while ready =3D=3D 0.

If a malfunctioning or malicious USB device never sets the media-ready
bit (0x10) and remains attached, the usb-storage control thread stays
pinned in TASK_UNINTERRUPTIBLE (D) state indefinitely, stalling the
SCSI queue and triggering hung-task warnings.

Bound the polling loop in alauda_init_media() with a 5-second jiffies
deadline and return USB_STOR_TRANSPORT_ERROR if the deadline expires.

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


diff --git a/drivers/usb/storage/alauda.c b/drivers/usb/storage/alauda.c
--- a/drivers/usb/storage/alauda.c
+++ b/drivers/usb/storage/alauda.c
@@ -377,16 +377,31 @@
 }
=20
 /*
+ * Wall-clock budget for waiting on the media-ready bit. Reporting ready i=
s
+ * a short hardware operation, so this is generous for a working reader an=
d
+ * stops one that never reports ready from polling for the lifetime of the
+ * command.
+ */
+#define ALAUDA_READY_TIMEOUT_MS		5000
+
+/*
  * Examines the media and deduces capacity, etc.
  */
 static int alauda_init_media(struct us_data *us)
 {
+	unsigned long deadline =3D jiffies +
+			msecs_to_jiffies(ALAUDA_READY_TIMEOUT_MS);
 	unsigned char *data =3D us->iobuf;
 	int ready =3D 0;
 	const struct alauda_card_info *media_info;
 	unsigned int num_zones;
=20
 	while (ready =3D=3D 0) {
+		if (time_after(jiffies, deadline)) {
+			usb_stor_dbg(us, "Media never became ready\n");
+			return USB_STOR_TRANSPORT_ERROR;
+		}
+
 		msleep(20);
=20
 		if (alauda_get_media_status(us, data) !=3D USB_STOR_XFER_GOOD)
