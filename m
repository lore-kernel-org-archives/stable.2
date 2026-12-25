Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798235742;
	b=xD0bRwiibPFbKXg6wiaeVod4PyUZbRN+bRx7orP+GlZYMMTArwFs9WzzvextNYdzhHh9
	 3QSUuz9DrPYUXBd7hnl4OqkwJ6uQG1gaBRU+ZiA75yS87iSKHxZrZlZdeXuTKWq7Hs09u
	 nAdiD4JShU1gPv3OXu9v0O7MoseomTXF6RhEYX0H8+2kbZCFkMujOH0q4pkNJXtXtM1yn
	 UhMt+V+Us981NRR6TRwSyiOaDU0pzKTpJchmGBAM+OeBZpI+6P/XkIQkpTRZvwf5qiS7/
	 3C1Zym6L53VQuBPlYNLBbTM5FrRO6y7FQuulKVurZQ9QePOXIUluXF1GTKVY6dy5rcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235742;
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
	bh=9JIjnn5FkzJP6Mry16643PYWhAYLt+p7ZgwZtFDJ1dc=;
	b=3D/0nOs7KBYaNHcnOYPOgOBc8FR7pQc7Aa+BF+75I3GDT/Dp9mY2nb+zA7ssKrL8nrol
	 KlTvC0bJieoD50rsPmfasiUeIZLMf9ekXH/ViL83pNzAfuBSoW/JXSqlE2EtnOL+Li/Jc
	 wi4c2QEnhxtsE5n6hpXRVamYxehv6Xbx1Ve3IJhbuo+0flVpUrAdqZN0jLZXlpXHhNZ0t
	 avvu3lSZZpJIjL46JfV+1T9k8Vesi2ZTWs/WqRqjcEOm9GtVVXkOLCJzkNRuTdG3v5UFl
	 +LlW1Ayze5pfdK6sV/L+KbutkIY1Cm/umF1I5Wb2ti/+YF5egYviUrdIXLVCUpR2rYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=WUYxu57Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.41
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0041.outbound.protection.office365.us [23.103.208.41])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356CA606A31A;
	Fri, 25 Dec 2026 21:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=WUYxu57Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=fqMmzkZjFt7r53YCwcZ+oRbpzIJVzwGEKbboKZEG/ZQ75p7b0WPrGxPZ6gVTnX9KB5AXtctOiQGOGA3E+2KLfayhbu19a9pmbaFjU/5SC3dHSR6OaJnV0ozT0K6WtpTulU+qqjYYwhD6l1NBDZYU4NdY4wPEQokAZtz7AB10mfxz7dDfgiqgQnidDCViKIvN5AdGDfAI/J7B5jUaETbI6x6HcJ2op7Q4wfsVnAM5Fp5AG5bKmY24dh6FD7HSpyt7Pno+VcU+ntp8/w4AMQi51knCpRI7OoPGW8zCHuN8OS+tcqXMX/a7szLjj2/jpoZaWA5gkcYTvobmZvt/CazteQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9JIjnn5FkzJP6Mry16643PYWhAYLt+p7ZgwZtFDJ1dc=;
 b=wuXYY0dOLRDa7+4e2cPKTpbTUP1sh82wz2tj8G1bKRKsKcrNKSLoMwIa1x6nACMWgIq/rVyxzeVyz8lYalOJ5HKWo3nwUsGQkBYxBTPR20z9bYx7K+7ltN9LG+P4PU+rn4FXqg4YoXPJ/0jRNcO1ZTisZx7ffp17beGNWGpdmFkQKuG7gggXAdlh/Fx5jYXaVpXvVnDkZcbIiattCcc/hfz/AO7AI85OLf7mNVNvNQfXH+98qQbHUv01ZZ22wgTU0ibuOPipHbJyDuehYKFHr2mU+cxQm//fVT4GlQExzytvl/ZNT6G4ZSNkdyaPybAeQ37aY1i2gXiqXMOiz/8AdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9JIjnn5FkzJP6Mry16643PYWhAYLt+p7ZgwZtFDJ1dc=;
 b=WUYxu57ZBr7EJv7Vodn+r7y8Pk1H1RTSD1ZcZsweFv1Qp3Xiu9XDqkSk4NbTFPTq6Zw7jZWCSKSWVPPpF+WlIJtHr88pWmRmGJgui3c/Un2EVZTTO6bjNJF8esuLbLiorDLmBCQkQs5WzX9boaeXCpCbe+JcV2EX8Pqj2GmrOLnQfjBlVaHH1TaR/BobcpmZqSUp0CIc4IHf3jqp1ddjWow/ioIavVd1ORjpAnqCP++f8eL1/0cJDp2gQZkbsEAIlCQGkP+Cndglc7q4nkFnw+PAwiywh2J9NmoiuQ6cw+vQQ5QcC1lDc7wUTvFbSkNOuLlkxYaTmMNmPrGYjJERUQ==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB1518.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:196::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 21:55:35 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 21:55:35 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "stern@rowland.harvard.edu" <stern@rowland.harvard.edu>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>
CC: "usb-storage@lists.one-eyed-alien.net"
	<usb-storage@lists.one-eyed-alien.net>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v2 2/2] usb: storage: freecom: bound status-polling loop with
 SCSI command timeout
Thread-Topic: [PATCH v2 2/2] usb: storage: freecom: bound status-polling loop
 with SCSI command timeout
Thread-Index: Ad2UupTIB0XE6PK8SZCtxIGn8VYc+w==
Date: Fri, 25 Dec 2026 21:55:34 +0000
Message-ID:
 <PH1P110MB13631DF74532272617BC488ADA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB1518:EE_
x-ms-office365-filtering-correlation-id: ca4f770b-cc91-4063-c7bb-08df62d1cdc5
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|261223233116899003|366016|1800799024|23010399003|56012099006|6133799003|261028144727099003|18002099003|38070700021|261022105027099003|261102123227099003|261022075727099003|261009223027099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 jX3uUgDlBWtSUVA5Z9Nt0ptwacwCnghBJN7UeO/AoI+09h5JHwWreZCdz8X8iIHNNmHePPOGzoIQDobPwTQxikreKY5qv7GxrPfoGzG6XZe2a9/Tvy4EPDEZIcgWIfNpRFqcSx+d3/rYiGMWRMWW4F3hMuy7hcpt2cMHkKdfUkrkfxUvI+FsorQpIKv1ndfZ9yEdP8hvQ5R7rSzAbx4akBFN9BXUuYBeI7PfDb7QudWZy0HGeRCJE4p2s5ZEwRg6m1bFpjWwQoahy4zNOst+wDzB9+9C/BxjHkRi9YkHvGb0Yfc6Ag4Hj2034e4zXfdQCsb/8jEuA70h6YnXDkmhkwhn92NMsLX7vUCCWvpdVMMpzkwRN1/bp7OXz0n8LJIbxA6szurr0jm6wrNq7/wFBZe0An7Jv0OqzHmUtgmCXjXAW9WuQ/auqnT6fm99mmP9PnZHeMENrCB6fVIqqDd+z8B+OC0b/0MYEBvx3sMO6YTXNp5XaXW5XFoTF+cYLwERzA7sMNsaVADrPImmIGsjvypxuSoAGUmIYIOG9iSaV16RHW035FmwpQJ+7ac/luQ0aAs/UPiwE+OZJ8+LZY0Vm5fWgh0IXEGo5dEYr+oMfwPyspSSs2IgRrzi3CnfYAF7K1T0mq018LuHUsC6YD0m/q+zXV5tgJpJGjxr1uEO3w10pu3ggGMRp8Bmvz1F/+cZ6nuGAy9WQLCb7Zkyet7cTPWDDzftu0gJ5ShwCpIpoYs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(261223233116899003)(366016)(1800799024)(23010399003)(56012099006)(6133799003)(261028144727099003)(18002099003)(38070700021)(261022105027099003)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?J7csyrW77J261/uaLvyG5mPM3TiMaQMmKcOIzun4wAPnJOI5w6hEfgv5VErp?=
 =?us-ascii?Q?juJO/1mfOdPJiLpA+PpxRImgAlDqobKvZAGXwAMDmng1cRzwijx+k+JprKkz?=
 =?us-ascii?Q?D3zTUg2bBansAXp6aw9F9dOLWVBGnBd+JdCcJ2BIN2bHnLG/gDQ2av06pZny?=
 =?us-ascii?Q?v7uFkD+j0hasGuXpjIRmasYfp37XEb5bLwVAYJOx22LH3AxROA85X87uFisG?=
 =?us-ascii?Q?Xktn0gWgRa3qZEbcHp44cKsysw4KLMYbTHx/WiLTsw1XXRdDWxFMQIVUTF1I?=
 =?us-ascii?Q?amqHf9ZC1edDSPRLVVMVkziZEp5GcazI3XX0bOKnzrE3uihEhJ9ddWVVjszP?=
 =?us-ascii?Q?zWz57To2vqb2am1bsiPxnE13Og15YcxySBLPkS6o2mSunwsWNpnMLtEmBJqP?=
 =?us-ascii?Q?rLFEqzuvcEcr/wFReF2yBa2jstucHZWH/9sZcbza4KRXRODGWlVT4fQSt7oi?=
 =?us-ascii?Q?rjOrUjO9TYLsmEnj4ZVGzjVoW2WsnX5ipxibB+S+tRznNrdGOYot73d/WFQI?=
 =?us-ascii?Q?4u6PqNk7OGn5x+alFJL6ySikW7wGHXiFAtwikzNx4HaLurRY2xdUNQ2k/qT+?=
 =?us-ascii?Q?IfOyGvqBHIRoaALd6MmQtoHT6xouRrwr0PMOISlT8wYzH3L003PNpYSKPEK6?=
 =?us-ascii?Q?Z25PgZ7jJOTDluclhbpV8nbFhmgW1ONhuRnDGfAMJslL1JH/ed+W5VHKU34U?=
 =?us-ascii?Q?I+3wCBwj5JPBy1+JviDvusR6c1dHmUTeHCRwr3KEXa8nZMHIlFdD9R4E1gVU?=
 =?us-ascii?Q?ogGKuP08Vd6eg6JOLk9AJtYIOWQ64sv1BNOAMRssH2hUQTBQFDul3zGk9rCH?=
 =?us-ascii?Q?AVTEHuDRj4h+6bW/berjZbyGP4Wr66IoW+pi/V5xtId+05ZPovsP/6iiFrGm?=
 =?us-ascii?Q?JDNtB8G/6KcW3qWZWufWxvj0RFqQbprQ5R4DIt9Qm3n6l9TO1ZYkxZ0wwmRP?=
 =?us-ascii?Q?SBCX5F/BW9X73BfbZR17vnFWIZKnGoJw1ucB3PN7zzliyeN8YCK2ifUmBGiH?=
 =?us-ascii?Q?oNAGIaq9Sx88r5laFI2xPUD+tURl0Ky6nbUeNCXpUf5RY/ZBEDWl1hlK3eCZ?=
 =?us-ascii?Q?KzSF86GcgLbj4XEjStry0z5fVVGOBELJbo2vYVnhV0jK8ColnpCjIXFXfTsH?=
 =?us-ascii?Q?hkiG3kp780E4PWand23PEVgqaom5f7DqHgEFuVh3dlKUr8Cu9N36RZefcHw5?=
 =?us-ascii?Q?kTG+N50Lg6uXN2fmViTspfZ+iNHxnW+1mufkJ/WN+opisIdPG6/dX75cXl3U?=
 =?us-ascii?Q?KjLAie1o8NAH+UPVRKP0XYN7yl/X9FT265ZC6rKnzi4ZkUGbkJJF/547c7wo?=
 =?us-ascii?Q?B5gwFLDtilr1q4tL9YTG0BUyMOO+2KiY8WdyJijT2EKeDBZynLqBDssKUgKy?=
 =?us-ascii?Q?wCpUzsPuhLJ0xRFIiqo2wh5cbp8Ypx/7vJiCEOXuweSc99tbSdlP6N/qDHDI?=
 =?us-ascii?Q?WCkb92ZS50mOqAIHzJOxqVJf6jJ2VxpP/fOyWRn8o6aDIUdMa17jigYdvzz4?=
 =?us-ascii?Q?bo7pnMYb5MqwI8p8wvo4lUdEgp4TeA4dHk41Nrh2UzIxT5y6NOumqMZTNeV3?=
 =?us-ascii?Q?9h48rQGqwXnZsR7PStuUBt6QWC7Gm5/fJKBWYpSc+OSe0PrjWC9VvEB+bHkK?=
 =?us-ascii?Q?asgxU55GuZwtyrR/LhAnhNS2eJay95JtBjcgX9pghJBokmE40ULReEHYzSk5?=
 =?us-ascii?Q?aQOEFQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ca4f770b-cc91-4063-c7bb-08df62d1cdc5
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 21:55:34.8973
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB1518

freecom_transport() in drivers/usb/storage/freecom.c polls the bridge
status byte inside a while (fst->Status & FCM_STATUS_BUSY) loop with
msleep(200) and no upper time bound.

If a malfunctioning or malicious USB/ATAPI bridge never clears
FCM_STATUS_BUSY, the usb-storage control thread remains pinned in
TASK_UNINTERRUPTIBLE (D) state for the lifetime of the attachment,
stalling the SCSI queue and triggering hung-task warnings.

Bound the status-polling loop with the SCSI request's own timeout
budget (scsi_cmd_to_rq(srb)->timeout) and return USB_STOR_TRANSPORT_ERROR
if the deadline expires.

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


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
