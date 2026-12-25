Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798225878;
	b=hTs7KBGJnDbKoXslfH0mqayu6mb6kV/Izhr2wGTm3Xb8GfMYRPzmbFrHPleXaxGCkUdj
	 WYmN6JkFRdpW0utloxdViHX+qOM/0vLqK9h7idf826vVkJCmKQF6XPDiGul4tpROmExSl
	 HFR831dOf829V0jOqKnvqBtx+ZBmxfESnta/3VgS94Z+Oc9WYTBCZnl8x8xqU8MHW2J98
	 lo4EAKiRcKLFLXEOoQ2dDnfi2hySkyYdW9mpmLPtp0CeLvj9VDLUgFVIneGIREN8kxlwn
	 rMT+1+QkMaWnXwk5B73tUtMCyL7Ja47xhf1b0xnJJpQh7WL4k1eeedZby5y8cp9QH/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225878;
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
	bh=+IaA+aIc1MSytK0us9mxcu1d1dWP+XFwITFiaYQCAds=;
	b=nR4w+NuKeyrAG62JmuSVVSgusS06FGGDwPVNlu02cbsES4I2H1xN1KwuX3HIhxWFf0Ka
	 6uSHrn2X835QkLFAhzfOFccuic2qP0QMAjuBF5cJJjF8IftOQLtlK/GxvrIIA2XcCZ1ea
	 timgrUv15qYaDOkmO3Wd2IDTpy0ilWcYkLkb+HE8Ye85B7SVftnLxCHaLbcbGL9eHc97A
	 6kF8Sj89Xz4uFkNUMredU7iyRD21kTrtz8rS/8BO6fDFgCc/PNpj57U0OuJB+Zboul4m4
	 KU71cfDuIx0e+rOWlyQvH3JuUcwfWPD3TwjOAb6zdphpozrikSf7pjEReRJE9lVOB9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=r42cwefX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.58
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0058.outbound.protection.office365.us [23.103.209.58])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A08606A322;
	Fri, 25 Dec 2026 19:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=r42cwefX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=yFA97euQzjTiHic54ta6FMOVGLgU+hXcN94t1Hx7FS0wwBCIFMyjH+CqmdDWWSJt/xh2pGpz9K+prbC8T5X1LUttmXZ6/uvhIgBQD9DKh/JsoEey06ZhQWoK7WPwtsC+KHQIXpyQa829+KA0yG58L2GaX+k24GgMCO6eJh9mu70pbwyjQZCdbXmTXQx6Q/F/hGff1t0/TzO+1L69/d39jGDRijYYMc+oooSs0GAGsz0DqgUps+bhaHNb/DiTltcewK8GQubkCxr0qX92YiERsJMe9W0ZbAjxk8cEYNsXhLBsnujOzTx+5FRS73fYeYQRWylVMgkpwpe5cu2ukOGfXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+IaA+aIc1MSytK0us9mxcu1d1dWP+XFwITFiaYQCAds=;
 b=WnmbWpZvWVc8dSmfwehup66VNUBESO7ogMGSEG15sXBC0xJZYrwZwaGRKJRW0sOCly5+bJ4ZijIGz5DpWkJMGNGQJ/oEYh8y/Z2n+4hL+93sOSmcZabArJJPtqY73GFg/S9VD+gDeYQel/50OlPgJUX4t7TNhcuWli14YzMZPmf4iJwEz/j7aC3v7mgufW1xWxGAJ6bPH949AnrFDDMRtrnWRx5Xm+NeXZQzvpkz0Kk1Zkm7tz4W/SFRJQ1i2M8oxeMVSVztCQ8OmBmain3gNxMTkXHFPzoTUUn8xFGXJOVm/F382hUmi1z4NtbbbEjbOFctfklhclM8G9qaAqYPtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+IaA+aIc1MSytK0us9mxcu1d1dWP+XFwITFiaYQCAds=;
 b=r42cwefX1iHDlOskvDLOZ5b1yttwusv5PwZlsAu+bPq7PaW9r11WLE6J1ml0rhN6cJ5nrG+Zb4vGXq6JE0oiSpYWuvoi7XmUzaaDpRmNjdNo3Ixo5OEtcFtIq2yvldFpKwL5aGN2C+gnDNv/S+gcisSlVsxHOSfITk6opXWcmsu8jCUtTjKZj/CoNp4Gxrm7JksUvkfxCSoXLQAr71Bv4bP3xngZ+cwOWN/dynrb3eDuJK+Xf3gk8HE8FKDXRpA4yjIqQSvX0crCJ+UwF33mNex0sM0wNg3fsB3JgQKFoFAv3fiGJIfSLXM41b8GwwpohljJHUWMf0Q9GztaH5zLAw==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by PH3P110MB3057.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1e9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.19; Fri, 25 Dec
 2026 19:11:13 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 19:11:13 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"stern@rowland.harvard.edu" <stern@rowland.harvard.edu>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>
CC: "usb-storage@lists.one-eyed-alien.net"
	<usb-storage@lists.one-eyed-alien.net>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] usb: storage: add timeout budgets to alauda and freecom
 status polling
Thread-Topic: [PATCH] usb: storage: add timeout budgets to alauda and freecom
 status polling
Thread-Index: Ad2Uo1zBGQacFwYSS7a2AcqwTRQtvA==
Date: Fri, 25 Dec 2026 19:11:13 +0000
Message-ID:
 <PH1P110MB1363D29B82C1F2EBAD07F87DDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|PH3P110MB3057:EE_
x-ms-office365-filtering-correlation-id: 5b9cadfe-80ac-4b33-d90d-08df62bad7d2
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|366016|261223233116899003|23010399003|1800799024|56012099006|6133799003|261009223027099003|18002099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|38070700021|261021135927099003|261022105027099003|10067099003|261102123227099003;
x-microsoft-antispam-message-info:
 GXDk1grTMQymZD5rmfGuazj1H0BCQaBtxnfKmBBgMlyVmcOEC0CL6wyqfe7x9b8ao+1edXL4YwWeyzX5po5PwcydOS5siAeKCaLDtfVCz3EyzX7+lsyChlXdS0BwwEqvW4GsvMk3aSPxKUKE+GMAf8Ck7pTuaeA68mBdnAIzCQGvRGzQJFHLXGM0zTJIKBdwQfON/NVoplrOGaPTlQEpWtnlTSGGUCRNaFSHIuC8y3P1AOl83CuAxs6/LUbA1vV+u06PIno6fuw0rg6LEfBBh0AGpAKrFIl2RnUs8BoIugIbmidQ0S4KPjA1jqzS6HyAGvqL2gqO7KF+gQm8HVXI5oUeg44GeGoGI8fUV8RYe04FXtaltCRzhY8g0ckGe5+MnD1oHnM3up6t16eGTS1SOWxReyzorLZrCiIku2RII9zJVj5eaYc67/UM49SlbBh6WSkiVf7Di2Os5J8Jm5ks7V2Od4etLqpWRw8UNWmbOQN/QiafYQT2gwZW1wdZk9h+pyCwnsDTy/MOLbM8OSfZOw990h3r50oUG+82lptC8bsRKB4zCDTS6wXQ8SSICFCl3cwcip+t0874fid8yEvUEmFYoNuXwRB4tkSWqtVxzcSM302XwiMMrBnZb1TXp6mao/x2lF6vc9o6yPI7wKDEDgqBddLYkdwiY1anWFCFYlE03CQoCY9YVB/LeL2fjt2hKALGfq5TxR+Uxva5sAK6npK/YNBO+OwJKxb/FRCQua8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(366016)(261223233116899003)(23010399003)(1800799024)(56012099006)(6133799003)(261009223027099003)(18002099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(38070700021)(261021135927099003)(261022105027099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mZYrxydxUpTUwolJkJW5Hvhx9LAtnv7/H8Yo9uSxYAQq4wzaOWeZJszVK85G?=
 =?us-ascii?Q?F4Ty2qgLCzTAvivpzedI0K3VqCyrsntzytnv5446h4RSccB7+x5rjYClv4o2?=
 =?us-ascii?Q?zi/YwcJNpJU4l5gEDjtj83F7flk3LuIc44ryNXnJWu8DYTcp0Y9WclAWjM8T?=
 =?us-ascii?Q?q+HbzJdG8tx0syiPDmAcyWSiCSa8/pyqzZUr/rXz5HCdSQUblv+iExh7mAwF?=
 =?us-ascii?Q?KIjIYhSnv8q0PCMbgn9f0yWGuVkxkcJeC6clup5kdS53owtq4/LPV5WKdpEE?=
 =?us-ascii?Q?BnQdhtTzZoWxrZEDQ0dk3V2d7POWUFFaQviyIDre6bUNFPG+6pCU8fEKDyZI?=
 =?us-ascii?Q?W389qquc2rjB9gfMVNQkkD3B1WCWjghcY3VHqorbpPyWRIoDlox6shONQnuS?=
 =?us-ascii?Q?9puQG22RJLcKLOPoOxD8K+ggmHyuymtMEKRFcjd62Y7Y+10tIwDGjKJXVINn?=
 =?us-ascii?Q?6wh5qqo3oosTsmfzildO2RVTLzwMtMZkM4ETFfmiLKsVyn7qyTYNxlWoY1KQ?=
 =?us-ascii?Q?MSK9LX11gbdPg280FbNc+GpyLudFinUN2ihBQGo/QDmxTiE73kMD9lpapVLZ?=
 =?us-ascii?Q?Ta2MBHWSewkpca+YJ7ZOc7wuPro9m9oza7RceHOvhjtp69XmrRFpANSSD+mV?=
 =?us-ascii?Q?A6oaJ6Eu5VqmzVg1CVz9bMPh7l0Vvf14IAU4I1U/2afw1JO1D8JEORhlQAzq?=
 =?us-ascii?Q?q7/SBCyR5JT98OHjndg9Mgv151SaQvuAJG3LZyzcXWmeab8GD7BMs7kINhSW?=
 =?us-ascii?Q?xdBTsbTVhoaQJ+lO9Hh/tJRjdjzcXTbVSeJ0SegMg05/PGMgq2EzVnsIEK/b?=
 =?us-ascii?Q?RyzRuJ1Io7Qy9p02joBQSxT9h6JM7bQjqp2BXw7kdFFKd0jTEvkYTyKFmTnt?=
 =?us-ascii?Q?1WsoT5VIAD0fOQDVDsx/JFlr6/0Qvxf3mBHsQ6yjz1nnsp3lhCKjr8QaqHZC?=
 =?us-ascii?Q?9f3A2LKAKXqITUf3mUdsYQBbegCQixDmMKQs1pOWu9qnOwFSvIgXvq5vOjWc?=
 =?us-ascii?Q?jp0TQBq7Bwk5iqaIO3WguQ/3Uv8vxPVzb/12mmh8Js3i6Lu8MmUQU5NcIfvj?=
 =?us-ascii?Q?nVvglad4aejS6V6IOZ7bSQFZXN3l+lt3hhJbn5pZESaXuttO+O1sdHOP1RqO?=
 =?us-ascii?Q?O9orFHH1Cs1FnC59Hs9zm0lrjObzRnIh5iqzoJxpN20UPPa9S1LYYWvihbq2?=
 =?us-ascii?Q?gv8d471fUqNDM4SeBHG/oua4qPdOqUlQn+TZsWFUjgT/FIaQ+sKFDBvWX1qM?=
 =?us-ascii?Q?jOgm9I0l+vbcghOuCfGkbq2KUdVmL2HExPFssbRm3oJeV/Qp9v5ea/1WM0En?=
 =?us-ascii?Q?oY5hhUGqSWpVnQ9fiLAPOshL8pnWrOG0sCMsngnixZQQNjKx7t6mDrbnUltE?=
 =?us-ascii?Q?D+8Cm1IrZ527G/vTbKdFuW/gd+hbrMMMOBIa83Ac6raD47QGOGLJPcWn7Bcl?=
 =?us-ascii?Q?OessTz/03OM5vgFQVVCOor/i4094MCAB6H93Es6PYwopGLxBMA0bOZYgK6dG?=
 =?us-ascii?Q?JR4yekiCCQSp6h8nvpvRHcBh36K7xIw/ywp8vUUgLE/R8qceIw5VKV7BSXTo?=
 =?us-ascii?Q?pBFAbW3Ys/XiwhWgcmAlafBgMF/iTgykeofA6kcJun8UUbmk/EdkRFeWuT1k?=
 =?us-ascii?Q?5bGpwCEkwq1Ec00orGGnR04ftOK2x4YHFVDrEqn2mXtqjJcPCbawcn6Ma1pF?=
 =?us-ascii?Q?d+DMsQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b9cadfe-80ac-4b33-d90d-08df62bad7d2
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 19:11:13.4231
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB3057

alauda_init_media() in drivers/usb/storage/alauda.c and
freecom_transport() in drivers/usb/storage/freecom.c poll a
device-supplied status byte inside an unbounded msleep() loop with no
retry limit or timeout budget.

A malicious or malfunctioning USB device that holds the busy/not-ready
status bit set indefinitely pins the usb-storage control thread in
TASK_UNINTERRUPTIBLE (D) state for the lifetime of the attachment,
stalling the SCSI queue and triggering hung-task warnings or panics.

Bound alauda_init_media() with a 5-second jiffies deadline and bound
freecom_transport() with the SCSI request's own timeout budget, returning
USB_STOR_TRANSPORT_ERROR if the deadline expires.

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
diff --git a/drivers/usb/storage/freecom.c b/drivers/usb/storage/freecom.c
--- a/drivers/usb/storage/freecom.c
+++ b/drivers/usb/storage/freecom.c
@@ -226,6 +226,7 @@
 	int result;
 	unsigned int partial;
 	int length;
+	unsigned long deadline =3D jiffies + scsi_cmd_to_rq(srb)->timeout;
=20
 	fcb =3D (struct freecom_cb_wrap *) us->iobuf;
 	fst =3D (struct freecom_status *) us->iobuf;
@@ -276,10 +277,21 @@
 	 * command that only waits for the interrupt and then sends status,
 	 * without having to send a new ATAPI command to the device.
 	 *
+	 * Re-reading the status is therefore how a legitimately long command
+	 * is waited out, so the only safe bound on it is the command's own
+	 * SCSI timeout: once that has passed the error handler is going to
+	 * abort the command anyway, while a bridge that never clears
+	 * FCM_STATUS_BUSY would otherwise keep this thread polling forever.
+	 *
 	 * NOTE: There is some indication that a data transfer after a timeout
 	 * may not work, but that is a condition that should never happen.
 	 */
 	while (fst->Status & FCM_STATUS_BUSY) {
+		if (time_after(jiffies, deadline)) {
+			usb_stor_dbg(us, "Bridge still BUSY, giving up\n");
+			return USB_STOR_TRANSPORT_ERROR;
+		}
+
 		usb_stor_dbg(us, "20 second USB/ATAPI bridge TIMEOUT occurred!\n");
 		usb_stor_dbg(us, "fst->Status is %x\n", fst->Status);
