Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409207;
	b=llQzKLARiziWR3JM5dIeasbDIjpsXob2AQrZFNJWdhgLrii7uAhxvKrJpsJC1yKI/hnv
	 e80JDN3Vr4A7H1Uhayn6QfzVDJPu3YuN+PbjN2dW5uHuOJjZWYDgcGhUYP0Ejy33nfEpI
	 cha7prG37mXepPZjS7uk3X+oVV8S4d+/eZOZo/M9RD50Dq5yekXTYa+nVUyIXLekxsUTn
	 3CdeV3Z5a+YNUC2wuobjy/z6YLkGzasA1z3hGCLChwvxP+PU+F4vMB3BKLE0nzV/tYUtx
	 uwpV2XHz6QCWlpL+QuvJ/4Mg6mQ983rNNqdFll/FnrhOwtoEiUlnzVbUEQ/72VYCcoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409207;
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
	bh=Eqgw5TnJxymdbNIo6qbdYFw+vxb5Jam1nClkOTcjMMY=;
	b=ACMd1k1TsLHFSA4jB/JtxPHq1g57QCcgRGLCxqgoXgbhlUWItNrev0nfTjbmYZOekVk1
	 vQFm+gVZv7ZzkPRdLYdZc9/pTI7d2CUwWn8ydjstlssTUa3IycHP8v6rVz70My1+fNioZ
	 +BAs1Mj5k7H2mCpESfvvPIZl969tQ2t0mgDBqEk8jVXdbSw11/v4gwLH8sQQ7ROADLULc
	 d4+oHUJAcpkRAvoBIb5tLm8W04/Jpv2agZg2xtT2Ow/lp0+aW+9zsd3M0YW6oBgVYREGV
	 vYX7ztfbcMUS2leoXLgtF9Hs+D3m3hDQWOpeYRHaNQkqowfFzWky1CV81c9G3aoBUUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=2w82tlD8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0047.outbound.protection.office365.us [23.103.208.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C1F606A31F;
	Sun, 27 Dec 2026 22:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=2w82tlD8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=dsOJ0JCR0XIJ4J2+JFFE52GQbnImrQQsgvQvfvV/3crHk9FKJDXEEoawoS+/fUAsOEZL/4rk12Ss5+nJY0rY4ss2HWgm2JhM8ZeGG3aYpE3DGp5oy3SHanel8/kAFxGlhU5/t4Wh1KpB7WhztfCDkLHqChZhsW3n2W+wqIqC7bjG8bA3EAmd0jjzu+RLAQqh/ddahH9fUP6wSRfSL+TECSYGG1MBzLF/IAtAsvek7SExiiVZl9YDO9mNLQufqBAR05X98CXg7eqGIsZF2GhysacchxDDPbhNNfUQ+li4JeKa6cZdS2/EcDeA8J4EJrJjx/UoOom8WWllO8SBupCcig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Eqgw5TnJxymdbNIo6qbdYFw+vxb5Jam1nClkOTcjMMY=;
 b=xPE1j8H3JmPdIrw9oN2OwdTzpHG2bewJYiPAbfWCaBoIofHvrAoOwtmJ2hOQtKE4xrLWBdRu3WieoinqM7NdpHiIPTseipsf115GS57vMFZUgTg3fGqeI9sd80/OevYUA9isZgBNuhItMiShLvjOUf4YpYHGYKxtGKlOBonyQQQ8dBNbrpbHYdlz2OP6jfMfva2LKojvMA2WorVDt1ubyUUwog5aQWNAQoCSewCKES20SAmEVErjKfVuouw6o2LuV05OAku8gVmLsbZijgIbzWwPcZagdcFOPtzI2zGJGfhQIVGUWxHEuHuvAty/PnWfuy2ITRTqlpEXTM1HXPhmXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Eqgw5TnJxymdbNIo6qbdYFw+vxb5Jam1nClkOTcjMMY=;
 b=2w82tlD8sYqSh1blPJbhfTZCjotJF1l+x8TGB7nWdwIHtCxe7GTi2x6qkuE5283OTz5h6YRimv/doPu2l6BHVhsSccktdRHW1iRtkGLTeGOPWzQxkcWLxlrIhbK6nVUGUl4Chk0g9l+67ASUiI2UMQTrctRasZmsqfh86+9EkU1NsP3TgGGphUb76j3lvckBK1Q+Rc7/GoaUxfxoZKXYqLpjfyYHVevjWRBZXUYBbALtsXtDiRU9Eg/mLX8GnGwJQ+98vRe0cuGMQ4sW6BN5x+LM9sdBm3Ljm5KuvfE3Wt2GFlGd2i+HpoaZAiqkRDIcjbMoicJLr6SRF9jcCDOW8w==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BN0P110MB2211.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:19c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.19; Sun, 27 Dec
 2026 22:06:32 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sun, 27 Dec 2026
 22:06:32 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "stern@rowland.harvard.edu" <stern@rowland.harvard.edu>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>
CC: "usb-storage@lists.one-eyed-alien.net"
	<usb-storage@lists.one-eyed-alien.net>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3] usb: storage: alauda: bound media-ready polling in
 alauda_init_media()
Thread-Topic: [PATCH v3] usb: storage: alauda: bound media-ready polling in
 alauda_init_media()
Thread-Index: Ad2WSzhvwhvg9OayRmuwOdK8yhhElw==
Date: Sun, 27 Dec 2026 22:06:32 +0000
Message-ID:
 <PH1P110MB136312EB9CBDB910770A8EABDA23A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BN0P110MB2211:EE_
x-ms-office365-filtering-correlation-id: 08244524-b6ef-4b32-41f1-08df6465aa9f
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|41320700013|366016|1800799024|261223233116899003|5023799004|56012099006|6133799003|261009223027099003|38070700021|18002099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 HGMlk+9CKbkLby5pLoOPduqvjinokQBpRMNKrCNQaxFXIqjsd0F/KdiBE+ZpbXPHxsVzO9VPlJCh4fwQefE7v5Ry/AIK4J/4TaM1BDheFvsmHJggm0RaAHMoavyZ/YKZvH6PUzE9q2qSMznhKSt+zn6rKv31sA+SLFVzI3GO1tPHcbQE9JGIOBGHNNUqj/gnDXmeNgyiLXLOo0nogE97chJIPo/TBozFqesaRlyNDoZUNLUJY4OGbWRX9TwTbN4Eg6IqzNydwRky4s4vhZ8Z71mZpaJB2cErX93Y4n4vrB7JSsjGM4f1SUwsp2dE830wQwlQy2cNpuWHAudyUrvkPincdtkw7OJk7MkL+HVdmLeUW8Ol6ht7UZKnPzRBPGAELsUNkUtxuxC0UclXgIcXOjiERUIqQva1rOYVZLV1/h3ib7NXWvhPa9ANC6YftUJHmZmtudsoDwXyNJb3owu2ucFaKZvIWMG0efHTtzUOUzqexB3ESWIJ+qMivHViu2Y1sxLku/5W30w5HwUWr0y7SnlunN8OzE+mZKEwl5Q9arRdB/7gsJZ0deUiHHfebNIRUGILgOuUIa8sesi6ZgbW7AOyy7vhf+1fV9Iv6qU1N767oEfDBEDkxUcGy818lXAv4bX+e2ys3ZGNmbkYczgmv91J1FNkJLRGy90ElNpDn0LUITHYXSnvy8/IG3m0UQwDt2jnfUpta9BffbQyMA5VyiMiggqqI/8ITBmwQqaLPo4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(41320700013)(366016)(1800799024)(261223233116899003)(5023799004)(56012099006)(6133799003)(261009223027099003)(38070700021)(18002099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?i1wsbs/sCgWPsTHqzHf9q8SUXWthLyQEpKdEYHR+idMzUvT9faJySpuKiFmH?=
 =?us-ascii?Q?sPyEfuH78GefYLnlnlGt6vjMzAbRzk1INdkHuRWDJuvweQl1V0VqPdzlf4wq?=
 =?us-ascii?Q?ugnagH9mxRD2GEaGyv0CEhPX8GOs8CoSqr4DCdcH3JxWbCIHAjpFBalNhKoU?=
 =?us-ascii?Q?NrgA+U6atZscSaAbwK0/Y53lUHcCLPLAyEXSEUyN/IQhmY1V/gNqzriNMg0h?=
 =?us-ascii?Q?vtA3PguJ41WjKk2ei5rVsOyfJygixVph1LtC45+RTvn7NFkXv21dklk2zRSB?=
 =?us-ascii?Q?KuKNuCS34AMufDYGsecuAtBpoNANihFJxtisNG5MHb0RkDDMa1TR9YUXXA5c?=
 =?us-ascii?Q?LqH0rKuDWjXzXTrpiUHUEHwd80FSPa8+8lurOe+6XzQpViLq3GQEdjyPSq+k?=
 =?us-ascii?Q?WNstUnQ8cnoQvabLIWubNsXNoJJqsv5UAkZkrJ0tcjIZISdxLrXhRvAEN2AI?=
 =?us-ascii?Q?gd1rACWYNTab0cEg+8Gh4Ss+ed0FksVvHrlFHLQyfUTDAcHeHFjZUufjd9xg?=
 =?us-ascii?Q?Ioo3jY4d0VoBGCl/feRO4WwemBwcPmMKplBEfNJVFXxbfBb/7Q+fOTxIuS3q?=
 =?us-ascii?Q?J9q/d+D9iJllUj5wM/xmMfUZlZHQx57wShbpnuboBbMUWT/G7ZHlhB9zE0Nw?=
 =?us-ascii?Q?YPAfSm+vLcwn6vPPTomhAmxTuFpR4eon/Y/sFT6wYBxyjsqltU6qMtOvTbE0?=
 =?us-ascii?Q?IlnDm+B95e0JdecVkSL2eE2Ywovw8S/4iQ8gvrdrfUgJA/jJdOwtc8i2xYTM?=
 =?us-ascii?Q?HSbMUWMPEOdVBcBllwbMmw4o5QzSf17rjXtSG5my7q8YjoYa/+Kf37Rq5ZRV?=
 =?us-ascii?Q?YX2GEDfLMYonOpCi/KPIQfT2U5Rz3Y8D97raDxR2fFB4NcTGQnuUD6UA12K7?=
 =?us-ascii?Q?wCw90MIN8aGp7QWvJti84dnjQ68Myh8X8kFk46RulkDqOGstfx/alEhZAyFS?=
 =?us-ascii?Q?RQSg2mWiLidKLy32OV7I1FYR+zPI4X0MXdMRS5bML2VNbgqVbjEDfU/Rtd+i?=
 =?us-ascii?Q?eRH/EScRbDByUTPEAEYuhOJSVwe4sxXLTBwnghxuzgB43XQ6wMOVHtc2x5Ux?=
 =?us-ascii?Q?loY+3G0WPIQHIknVvbcVWmTQkqOQA9MdWjOLfssgou1wL6x0RtWze+wdcDuS?=
 =?us-ascii?Q?KJUzy6xNMeQQfHN6TU9Ri8NRb6l03QGh2f1nC3K5TPVSaH7ygmFNCiMAGUwv?=
 =?us-ascii?Q?qUDbkav0dXpEfnQ1Z1irDpgkOUdKX8i/dM+OdsRoGG6rRms9JK1lwI//crIm?=
 =?us-ascii?Q?vZ3xDDsC5x1vOjJTwdrJazYqida5DeKluEHQgjCrInhse4DPQwW/KN+y2qLr?=
 =?us-ascii?Q?/MheQnPPd9okJ24n1fDF/mNdyhHsm86fkGvryk205Hkju43mWhGRQX2MrNI4?=
 =?us-ascii?Q?KEJWw/LvFJxfs2KbHaC+iXOm5vD2x5YeXG+1pyD9IbLYvXjFU92Kn05bcvjp?=
 =?us-ascii?Q?gM+Vvg90w5oxqsyI05MnBUzbJmMwLVHB77Rrtc+JJIctZaDB0fb0KkW0P/Pv?=
 =?us-ascii?Q?+psgU4GzbMpuEkKAEKWfZ5UAQaDZLwJiB9HZYfHa5O4rawwE+xftizBJjgUk?=
 =?us-ascii?Q?jyoI5ZEIzit6VE2ieYteGV9IeDLs7nNooQN/vfadXPDvtRSBL3efoQGquzaH?=
 =?us-ascii?Q?iVhSTFjGi07xGoCUUqW63Rstz5FOTnof/Ti07BLaazNiJJ9gBDxegiDuO+2Y?=
 =?us-ascii?Q?eZPFLA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 08244524-b6ef-4b32-41f1-08df6465aa9f
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 22:06:32.6137
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P110MB2211

alauda_init_media() in drivers/usb/storage/alauda.c polls the device's
media-status byte in a while (ready =3D=3D 0) loop with msleep(20) and no
timeout budget.

While a stalled USB control transfer in alauda_get_media_status() is
eventually aborted by the SCSI command timeout via command_abort(), a
malicious or malfunctioning reader that completes each status transfer
quickly (USB_STOR_XFER_GOOD) without ever setting the media-ready bit
(0x10) holds the usb-storage control thread in this loop for the full
SCSI command timeout on every command that invokes alauda_check_media().

Bound the media-ready polling loop in alauda_init_media() with a
5-second jiffies deadline, returning USB_STOR_TRANSPORT_ERROR if the
device does not become ready in time.

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Fixes: e80b0fade09e ("[PATCH] USB Storage: add alauda support")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


diff --git a/drivers/usb/storage/alauda.c b/drivers/usb/storage/alauda.c
--- a/drivers/usb/storage/alauda.c
+++ b/drivers/usb/storage/alauda.c
@@ -377,16 +377,31 @@ static int alauda_get_media_status(struct us_data *us=
, unsigned char *data)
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
