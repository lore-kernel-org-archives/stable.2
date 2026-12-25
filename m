Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798224709;
	b=akodvxSDmDy+PxgL43qaV6Oz8qUJTFNHLz8BO5rQgYbf10GkUioUccmDMldKzR3lPZQP
	 FMs8SVhoqcXLkjF+O+Xvdl/BQTQ3Bj7+iOP6YHC6qKBze9fub5jWOe/XAkb3h3P4OPomR
	 8KK7o2b3NpqR/JqRtQ/UYBWitrOKJFd1pkm2gFyty9bafK16EpgryOHHMDo92X8lSxQZY
	 e525OWm8AD8Yge4q5hZe+sp2H4IKWqQA5yQxZKO+QL7SpgWkg+nJMN3sduCDW+d6c5lMK
	 kZZcgOh0h7h0hOgNZqfjVi2O4YxKPS6PQDEYTfax6Hvy6lBNHL73pJu0cyeQPDLTC+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224709;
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
	bh=8rfbf1qPcRDsK6YlJ0FFVQEJ2b6Ph8HMOiXchuY74KE=;
	b=y1sfVPaPzcekrPIuuEmROlTvg2qCsanvjCeDo01Tca1ByIviIRuHrnCb5pTbzuG94TZk
	 j7UD2s8fTonKCAyFtUqKZE6ukyi7hWeldaUsnJtcv6MFBoz1rvIBzBXcDjTsMipdBV4aH
	 dCR9x2+nlTc2q+bv/V97HsqBQp04b/0n+aMKi/gyqGcRhXPMJ8rNYZore6FGJ0EK23B0A
	 u0CztBS8sk8EyNePA+c+yaTNN+50iamhhLlpP3BJIurAOt4ydAodmesC7dS5UqhTF/qYR
	 iBVZYAAkzao2KuM3LSpBz8pOr4Q+vuYFPDrrSNNnF286mfsfHF19F6dMxwAaZ4Gv9zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=E5pkcGOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.73
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0073.outbound.protection.office365.us [23.103.208.73])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD60606A31F;
	Fri, 25 Dec 2026 18:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=E5pkcGOo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=ntL4iftTBcidH3TvjaWUobPl9E5ei+Vqg4UeYwaJr7Zw75xpWEjIVJeebGihwQ3Icwzc5/A5KuN9y64gpoE2GZcOqIWrO+Ku0lIUWfBTvNmyDrF7v3UW4iLnyALl2YPTjld5c0CuGUvZQ0eyTkvCFNWWY4VxxTu0u5iNQS+FXr9Hc8VqwZXxz1NsF0ue9mRgmrzNrkJlo53q6784L48hN/hs8Wt76piUZZ/m5rvyz5WzLsS9cKgvtXrPgYyt2qD2j2fLAmeq+YxoTCozWiKXmnlEfm7EbMJ0Oeibo8SZgMUqhptHui5BshRWXf6hiLmJvdlc9sKLkBteD84Lh8O8hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8rfbf1qPcRDsK6YlJ0FFVQEJ2b6Ph8HMOiXchuY74KE=;
 b=iBaH6z1rJ32nYcKe4Q6xodsVw1uWpP7PFxardYbFfMoBlIQ/qei9ryQ90g8tDhA2w8PhiKHzlZzzxlTgq7fY7u1IlzbcBWJtcnS+z3LidF2nWjj3qoz0J/MvZrbrOqovSwB1K5QcflEFmlBO9gePcU9Zw81Przqnmrokbs7fA8My/0kU4anPosdaIEGXnSq0Jw3upPmoHDQusC4FII7FMaOKtfw4SdlO1Kg0zjbK/GK+s6VMCJTJjIzqTBfYOGnZ+b+JSUyiPr1XPBVsuZn49EFHWyNBRYY0W7zz+Bij4bHptgwsoL/BXDu/o55j3Fh2NTBisVqGbKIYgnd+dc0WeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8rfbf1qPcRDsK6YlJ0FFVQEJ2b6Ph8HMOiXchuY74KE=;
 b=E5pkcGOouyg3iZF+CKIOjHS+06Q89ftyV+dQb1Tgp0iYcl0/UiBjLprIRDY2ZOP5ojj41KuX0vDwwY3H3qOD2vqRcwERgPGz/nc/lkaa5Cgc3ljY/srCalAuwtI8jzW8yyHvYRh6q7wItq85LtmlGBv7HvjDJN/BXMTm9R2zd4RrEYqpaNHs92wmJ9oBj5gZvSwRZHVGDTtVVMIVcCwRPwJ7UyeMrSc6Ng62+J2Zn8E4ji4isSzSZeeu+ynsikjNE+3FsBDqhk2Wp5jAVDZ7cWZ5qf9yqEV7lHLL5sWHlZVupmyv+jVZ1tYazTL5xWPyNfSr7cP06DXcGvG+HiwDBA==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BN2P110MB1192.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:17a::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 18:51:40 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 18:51:40 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>
CC: "kbusch@kernel.org" <kbusch@kernel.org>, "hch@lst.de" <hch@lst.de>,
	"sagi@grimberg.me" <sagi@grimberg.me>, "hare@kernel.org" <hare@kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] nvme-auth: serialize sysfs dhchap_secret and
 dhchap_ctrl_secret access
Thread-Topic: [PATCH] nvme-auth: serialize sysfs dhchap_secret and
 dhchap_ctrl_secret access
Thread-Index: Ad2UoLVrfgvEc3kkS7WdO3/tHaRlXw==
Date: Fri, 25 Dec 2026 18:51:40 +0000
Message-ID:
 <PH1P110MB13638F69BFD516D95FD75D60DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BN2P110MB1192:EE_
x-ms-office365-filtering-correlation-id: ff9a3261-b67d-4133-c682-08df62b81cbe
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|41320700013|366016|23010399003|261022075727099003|18002099003|38070700021|261021133027099003|10067099003|261021123027099003|261021130227099003|261102123227099003|261021121427099003|261026130827099003|261028144727099003|261026121527099003|261022113327099003|261022105027099003|261026135527099003|261022115727099003|261026140227099003|261021135927099003|6133799003|56012099006|261009223027099003;
x-microsoft-antispam-message-info:
 BFeG4Q8g7mm2YO5JfoFuqXieTz5QJlREnnLKpHGX949f82S+qAKBqULqqCDXUXjSN9QxLIHI1lvZvtObo6BQRb7LARyE96SmGDxxlgmfxczRopeJmfdPamCJ6I2G/V5QTfH2VVTcTRSv4J+D3tYThMaYbadWhKl/g99d6Hn5sOoWIDmcUY7Mi4k5c1Bf9UBSThtvT8hsHizm/qBzelH16OI4+0kuggQ9qEK//X5RiI6vt4KenO67aKn562xtDbO6Bo0WxjtH6pmhSL/r7Pp5rG79KPHPh6vxSQHsyvqFA0tZ24lTG1bdrBPx8e4EFON2eqI8KwL3KawBZ1e/lirzlOYwtod3BM7t0OuYme6K9Y8jXhyzKMRNmg5K3mqC6JLoRtNh9xqHjL322W6AG/ZWZtx31R68s0oehZWxJL4LL3A0pQRcnbWImqrutjjTmQfYfYduXo+RuAwWO1mPsoeBQJ+pqqsRi5e+HEY7EKS+Raf44QfsdtTGX9RXtX+Q1rxFPbqr4BH2ix1ce+mr3am68kvGugUsLGf47aL2LUJOlLbF8sPpIcJU8RXs+AJztCRdBPcUsz6bkFguMfteCmyPd9OOidXm6mmlxYAObc1maJ4SfbnP5++sGWUbpYca2IAuaAsUHi7HxhD/h9131xZLUHFNxBITS/2HP/O8+CMKBXk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(41320700013)(366016)(23010399003)(261022075727099003)(18002099003)(38070700021)(261021133027099003)(10067099003)(261021123027099003)(261021130227099003)(261102123227099003)(261021121427099003)(261026130827099003)(261028144727099003)(261026121527099003)(261022113327099003)(261022105027099003)(261026135527099003)(261022115727099003)(261026140227099003)(261021135927099003)(6133799003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ejt0hU1Ej08QWqAKx6s8AkjEpNh1ChGZGlOD8xn4fHywvKsQVUUmbUnSU9Y8?=
 =?us-ascii?Q?NhS7ZXBdbmyRsNr6MINrOWJlVykYMlHkxkenh1dNu2O8Q/kaR0HL4GUFR7dJ?=
 =?us-ascii?Q?WHEajDwYpkySTWmeC+kR9W6viz3CvaDPzXJQDepduVelsIjpW4KcyQQi91PZ?=
 =?us-ascii?Q?v/aelw3s/Lu3UPoQQdXDSv7YHZMmU880bYvRXLI0QB49FqgVdQLcb/Ti63oS?=
 =?us-ascii?Q?zOJzf50qXXWtxwaPSjfF4HZcl8C+mR0T4fcPmwhRgiYGOWSrFUdfi5Oy5qU4?=
 =?us-ascii?Q?rSWr+DsU7COcp6g8qUX4zO/GfGz9SS1aJuEyTkblf1+2Ocz/937iomMzLnAH?=
 =?us-ascii?Q?uGKG+CPlgOB2CfWQqPOkQn3eRkj5NQXyEjC+4XXFdSCDXpvVoaAieVKbjV2T?=
 =?us-ascii?Q?mOzUQBG+wArHGXAmny3z2UC2xW+hMtoY0RyHdB+4zDJTD6ePUy3WEls59RTk?=
 =?us-ascii?Q?d4XhcuLC2K0v1qraZUyr5RtI9UjsR39+Eh67aTMq9soSZwYQksg7MgU7P8uw?=
 =?us-ascii?Q?on57GokYQ0lBjC8wkWiJICTxp9W2Ae0C16Z4rTWULL05iMGxVXoBRLjS+VQG?=
 =?us-ascii?Q?1121y40pYrxDzBTDkL7MKJ2XJKaRRaWNTKjbk0xzp1bTVpT1BdgFr4DKQ9ND?=
 =?us-ascii?Q?t3jih2caYP6eiS/xv6UiZlWg4XBhNeDsg4k38yUBnoLfdnFeCucrVOiQBOdz?=
 =?us-ascii?Q?dv0nfzbQdU0wsFtMAvAkAfIXs3QxRy+Bki8deVIVnrikAURSQUUVswZVUYKr?=
 =?us-ascii?Q?Rno/WzR0AZSUR40X8hvjnJtythQvbW2Rkzgz85PASlJVoGnH2tp2EnuMzxbR?=
 =?us-ascii?Q?t0404A5gltQ1U/pUs80eYh+XsPbNEVb9cCgFYxT4WP6QenJYcU4cJ8Ia8k+3?=
 =?us-ascii?Q?qEl7hN4LBCqPQTgWsVYTj807d5btx1k0HsC6b632rERud1ZYJJEkig08Q48E?=
 =?us-ascii?Q?4/tmHgwRo97wPJr3QNYUo+gKruCQ4GxlhxbkgAkMlXRh7Jir53ud6M/RNw91?=
 =?us-ascii?Q?JTs1km/18uPfE5U8rW1OGvn2nJgfNTIQ83ACHLukb8FcR6jcD5HxCfHtQk4q?=
 =?us-ascii?Q?uz7BtsKGYnAVoriE65WpZ+bBU97uyrHuHRgb3Vfywb7dL07xnVdsdu/DG70o?=
 =?us-ascii?Q?Mt+MAufBzuFTP83yn5mULCAgrbe2xM9TfnmIzxE84TxtM0WYHFFAA9A3nHgU?=
 =?us-ascii?Q?0PSVOHfj4X4JvCF/ssqwLcRcXaGBhufJ+Qi2BJQPId+RWUTcM/hpMegk8T86?=
 =?us-ascii?Q?gLSeSkxMpZ5zbpcwCmHfEcMk7g5i0ZOHtCvQLvYbNUS+q+qU7JPeesnkDM7C?=
 =?us-ascii?Q?neagalu1w664gflNCHpg9I+k7HDBy1HBf+sRy+3RpJl2qlK78zz2ul8XaLzH?=
 =?us-ascii?Q?yMaCxoN81QXwHghTr8Spa6ku+0j+orf2Ebb52Mfl35I1V5HXcbpGkLO2oA5T?=
 =?us-ascii?Q?73MpGdYwNzg/IJiaXQw4sVAaAZPq0s/5tpyYheAPh/TRobkuHfd5lp6wzG4N?=
 =?us-ascii?Q?++AK+FFBvZidlS/Q8bP4H9Tqj/7EePG8rYg3ENHyp+fFUKeUm4sWpL39lQHf?=
 =?us-ascii?Q?U72KIpPQ7llXYnHLGhCJJHkwfLuhKulsO6E8WU1CEKv9kfC7zbjKVhvm/WeP?=
 =?us-ascii?Q?/my+U3YTlB2lSLkmpyWNm6j7jXMIEH1r4W8vFXhTrBe+JpTLqkBpUIe/nVxK?=
 =?us-ascii?Q?JrUKAw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ff9a3261-b67d-4133-c682-08df62b81cbe
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 18:51:40.4651
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN2P110MB1192

The sysfs store and show handlers for dhchap_secret and
dhchap_ctrl_secret read, compare, free, and replace opts->dhchap_secret
and opts->dhchap_ctrl_secret without holding a lock [2.3.1]. Because sysfs/=
kernfs
does not serialize concurrent operations across separate open file
descriptions, two concurrent writers can race on the free-and-reassign
sequence and trigger a double-free, or a concurrent reader in the show
handler can dereference a freed secret buffer (slab-use-after-free) [2.3.1]=
.

Serialize access to opts->dhchap_secret and opts->dhchap_ctrl_secret
across dhchap_secret_store(), dhchap_secret_show(),
dhchap_ctrl_secret_store(), and dhchap_ctrl_secret_show() using
ctrl->dhchap_auth_mutex (extending its critical section to cover the
secret pointer read, comparison, kfree(), and replacement alongside the
key update) [2.3.1].

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Link: https://seclists.org/fulldisclosure/2026/Dec/57
Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -817,10 +817,16 @@
 {
 	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
 	struct nvmf_ctrl_options *opts =3D ctrl->opts;
-
+	int ret;
+
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (!opts->dhchap_secret)
-		return sysfs_emit(buf, "none\n");
-	return sysfs_emit(buf, "%s\n", opts->dhchap_secret);
+		ret =3D sysfs_emit(buf, "none\n");
+	else
+		ret =3D sysfs_emit(buf, "%s\n", opts->dhchap_secret);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+
+	return ret;
 }
=20
 static ssize_t dhchap_secret_store(struct device *dev,
@@ -842,24 +848,28 @@
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
 	nvme_auth_stop(ctrl);
+	/* Also covers the opts->dhchap_secret free and reassign */
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
 		struct nvme_dhchap_key *key, *host_key;
 		int ret;
=20
 		ret =3D nvme_auth_parse_key(dhchap_secret, &key);
 		if (ret) {
+			mutex_unlock(&ctrl->dhchap_auth_mutex);
 			kfree(dhchap_secret);
 			return ret;
 		}
 		kfree(opts->dhchap_secret);
 		opts->dhchap_secret =3D dhchap_secret;
 		host_key =3D ctrl->host_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->host_key =3D key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(host_key);
-	} else
+	} else {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		kfree(dhchap_secret);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
@@ -874,10 +884,16 @@
 {
 	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
 	struct nvmf_ctrl_options *opts =3D ctrl->opts;
-
+	int ret;
+
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (!opts->dhchap_ctrl_secret)
-		return sysfs_emit(buf, "none\n");
-	return sysfs_emit(buf, "%s\n", opts->dhchap_ctrl_secret);
+		ret =3D sysfs_emit(buf, "none\n");
+	else
+		ret =3D sysfs_emit(buf, "%s\n", opts->dhchap_ctrl_secret);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+
+	return ret;
 }
=20
 static ssize_t dhchap_ctrl_secret_store(struct device *dev,
@@ -899,24 +915,28 @@
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
 	nvme_auth_stop(ctrl);
+	/* Also covers the opts->dhchap_ctrl_secret free and reassign */
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
 		struct nvme_dhchap_key *key, *ctrl_key;
 		int ret;
=20
 		ret =3D nvme_auth_parse_key(dhchap_secret, &key);
 		if (ret) {
+			mutex_unlock(&ctrl->dhchap_auth_mutex);
 			kfree(dhchap_secret);
 			return ret;
 		}
 		kfree(opts->dhchap_ctrl_secret);
 		opts->dhchap_ctrl_secret =3D dhchap_secret;
 		ctrl_key =3D ctrl->ctrl_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->ctrl_key =3D key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(ctrl_key);
-	} else
+	} else {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		kfree(dhchap_secret);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
