Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798231006;
	b=SoXsfwJ54TzgJTHBtC0jYj+Ac/Trwvhinx4ufd+SD/PEvgPnOEE8IK7mIVGDrR4a8/pa
	 X3e2t2CCFKZqjxM6aiALvromznzoHms5bLUbJCU93XGaqp9UKuNBN0Fq4WN+SqK3sAEu5
	 ihuOHuD3aguKet5SprlKVTmhBHnrnGxSjUIBIuz4bhRLw1H/cS3Zh44oI1kwJ0fjv7gNH
	 iGhtof/e/NfyBnkPybROlL78HZPV74WUkhbo1v3c8NrjoUvViQsAhRCQ/W2tcwb+Kwj9A
	 nmHMmc6jrV+cU26hgmFxt8Z/st5ZvcJs3mE5l8QEsY28ZLYcZ5AkU4NWDc22ByRZsiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231006;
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
	bh=s/FFtyzpB8ksv9tDMu3KAjU0myG8muFW1eL5wRb+SkY=;
	b=IvC8LN5qWWhZFAA5OGszLuYiNmCxOZeoZb0wNb3zSIXG3v+4i7p9lqLzlB0aF+0hiUPG
	 fHRWC1QBRhr5USPu0CUZFJ/gfZ86tRYB+zIm1AT9urjq8cufBqdoroEtBUCoAQt6Bybn+
	 MjQE1xGiq3O+qy3X3dQRxnCkX1BNIwt+yoV1PCKl2CgxdlmIa6vV7AtWVAWsZB9iKvnAZ
	 4zViNMxZvDtP72EWy+4/ODJRTMHKu+S9pNtV50n/mhYlBREjNL8uUKDDE0s4OMIv3icmb
	 8D36PGBFNX7ruWHQsmCSECMN5TrS1aKRXvcONXfhRikzlzVf8I06W3O6PIK5tTKxqUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=PkSodIUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.80
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0080.outbound.protection.office365.us [23.103.209.80])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C328606A31A;
	Fri, 25 Dec 2026 20:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C328606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=PkSodIUv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=sifQSYTEAufJAAyi1PsfX1wO7kl3LqeyNoMLPTO+TEvIdpNOqm+7gcz+qwTeHzMaQ/9spBM3H2oUaKmcEEUVrEO13ndZ7W0meoUWHJk4FX/WrdJSLpjS1KUxsg1LDaOEBGqK9GQU9/mudj1VvWHa5SBkpTeSKdxeqPt9Dt9zAQr8MruN9RkxImVwmHMYfh4ldToj/94iw+PjrLjHJ+bj0tN7p8nhMzl/M5Slofj608qR7STenYNapcP7fu5fzP2w0Zf9X107CiCdxXuj6bYk4uI6iGtUSudreS3+xQE2NHrcZf71ZzRjghdSQVJx7rwAuSE8fBycbiEeCqZcr6ks2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s/FFtyzpB8ksv9tDMu3KAjU0myG8muFW1eL5wRb+SkY=;
 b=YX2QV8/VqCrN2iZ4/1Obdttc1C1ZJl15XYl0woDRJZtwfWKYYKoCGQSDvYp8UOU35MsQY63HuL16o/lUvqMzVWc8Jm1I6YCdVnjB0K7mKFICICQWO8CG4dsTTW0YBBkHxlAEKmnHxg8A7IhO1PH9p12I5xwkbk/E74bunXY+gfAWEAO0O5fG1oWXCVKabXbz1MmITML/iM1lrMdH8VBYhfNKWjzsCd4O3y7Rx1iGiqtp1qKl23SqocCbHpfWo9GN+CkJQEb7cgYHuaaxJgpqlfRdcW0sf/zJaH3JNYc/ueWxgWnqikme7s9uqFEBGTfaxsrR6Thz1FGJ4OeE4wWuJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s/FFtyzpB8ksv9tDMu3KAjU0myG8muFW1eL5wRb+SkY=;
 b=PkSodIUvwaGecYsUBY/a05UsBxh++BZOp8DXZFtN7s/gBe1cwKq2dNQSgvc6NNfx4WYNDY9PHhGuuTIjoMzSksWQ1fzzjMdAM8DqfmAc1iH/6qxIDLnx9Hk1TgcsMOLTUBRGMpRTvkLfltKLBfQVJLh7fRnaB2/oHd+YGYmAwf+8QCAYd5gCL0XIvOt3Ctof7jSlw0dS2SLZPomsBnfrCHIqV/oixDZAaAVO8eapZECkgbWWvyM7pi6kNwkvdgLci7Mq3qOjkJ4vUGlTqh92DExObj0GJur9I2B8vSSU87ZdiiOUSoJH0Xuhde4p/lY3J0JzwixTAaP/ZprZT/GENw==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BN0P110MB1209.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:180::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 20:36:37 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 20:36:37 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"mirco.kober@intel.com" <mirco.kober@intel.com>, "linuxwifi@intel.com"
	<linuxwifi@intel.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] wifi: iwlwifi: dbg: fix integer overflow in
 iwl_dump_ini_mon_smem_get_size()
Thread-Topic: [PATCH] wifi: iwlwifi: dbg: fix integer overflow in
 iwl_dump_ini_mon_smem_get_size()
Thread-Index: Ad2Ur48m3WTCuLrSQL2H/9R4CzWsuQ==
Date: Fri, 25 Dec 2026 20:36:36 +0000
Message-ID:
 <PH1P110MB1363AE393E20066800578D18DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BN0P110MB1209:EE_
x-ms-office365-filtering-correlation-id: b8a5c544-3f6c-4dea-3250-08df62c6c5bc
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|41320700013|366016|23010399003|261022075727099003|18002099003|38070700021|10067099003|261102123227099003|261021121427099003|6133799003|56012099006|261009223027099003;
x-microsoft-antispam-message-info:
 H4FXepO0BGhBRBLjuD3EGO23JJko/xk3rP/Cd+gMwsRgSY3Hk0Qtzd/T1dIgLsN/fhr2aDHmj4ITcuar32IrxPqP4+JEElkLOEYNYQqETwBbC9suXIeT7MwYjhUKQ92XZzDdY2lzKKooaYiG25x8GAeBikd/HWnZ47i58m+XQ8NbNo0NpI2YsYKMDJafk3L6fxvXWxVQJHgFDINFitf+G2j0sXLaZcohkl6Ou/QgznCrMqtZgj8BX7J8AYyIjXyCaCiDkTffsPRIFSyiOhdOcTmktMN9hQkamoMJ61BARTx0fRZYKzakGzn1qfFzfONACBT7fh6c5lHYWibCcJxOScrgGyu9HjXr8kGDyxjgztrmsuSUk5w+3RJIP7Px818IFGS/QXlT9YbtY1Ngzejmp56ibjUuaxQgmBvIzaAQQGDDbC9iIDEsPNOABOYGvPL8wcw79fsvyqfozsT30M/CV3rkAksdArI6W9okmJ8tvM+TtuDlUZI3GUxREd8Ov2UGg5NYrm3BlE0ZcqwYY0JgnMPptIHFrspmRMMk3GprgpA8k5nEQ0FRxWMEmdNHnV3nglQ75AUzPAdAe+0hdtSDo49vO3/lHRfoIovWSPQv/YfcWW1dwCp2Q/F6IUbm2L3MVl1QjGDqLS7Q052PqMJiPCFe3rv//4sfwtoJkpPCBw2ETol1NREPuJ4BeXvy4ZBHob1Sdfi6whD7IXnPce1QbzcT1fHJNiELSpYA9WxWHbE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(41320700013)(366016)(23010399003)(261022075727099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(261021121427099003)(6133799003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?30N5RQMNTQaHzcD62h2yeoiFpelagluZt2G+lROO8YLLABeoPyo2dL9AAuKe?=
 =?us-ascii?Q?Hfoa0xNXg+0+Lvts1vmJmuVckpX8Vx2u9Zb9U3w1PZa0gOLFiOGSaJ0vgaBy?=
 =?us-ascii?Q?/c65SDuUkQMbUhusDSKxBCbSSlhSkdFctLjoCErqRBN3UTdar/Sv31FeYAxC?=
 =?us-ascii?Q?1SJX8m2ahy2PcTLglR3bJ7SOLbVIORpvNyvU866hhZvbcn57ShqQBdgVrHhO?=
 =?us-ascii?Q?Rx0RMUdSevKZggi4BUCPgIEzroqbQbim6tHAA7VQKjlJ6S/D4WxburJ0uuhv?=
 =?us-ascii?Q?QpS3SC2xnz8t6VMb/1CDkPOpk2i17xzvUmYh7RVp0tNEEmSin5lc9QpOwpJD?=
 =?us-ascii?Q?jCJFWZZ83jkos3nbh+061Ct9LrQtxXpgbRaaHje8XUfwgv9gn+tcWRe0G1Wr?=
 =?us-ascii?Q?wegED/F4hoPvPY7rhhbugWwzMF8JXCTfVQnowjBznndreYe43Z4Y/BR8etG4?=
 =?us-ascii?Q?z1keWJ1TLloHTYG8+zlqP2TVEuOaGwVMnZrwo/rvnO7ZayEKddI0A1dLuNQm?=
 =?us-ascii?Q?dWOSEE64VV6m0guGBhT4fsitr4X66+N/gHvzDRBv4AZtBw+3EZCvQ5Ed26bY?=
 =?us-ascii?Q?ptOpycWnFl6gt8/ieaLQIVCOF0Qhw9tmRx+jbcjjA+udJzdE9K0gN8N8Y0Nb?=
 =?us-ascii?Q?EdIggREz9R59SRC1vGmFo40rcI0NLTf43C1UoCnoCQk7WMNEQmAIforxx1Bu?=
 =?us-ascii?Q?dVHYfX7RszlLaaDMdl7zFNJqxdWS5YXOOhy2ueNaJGGPal3glt2Q0kVPN7/6?=
 =?us-ascii?Q?lkXv2UTP8CNeU78PabSkv6vP8ns0yTG+z+7UeaaiCMruDMTwNgvP4QdCpS9o?=
 =?us-ascii?Q?561Owm53JCzxS39fgIZTHE2OEwEWrn6VYz3zKF3kq0vD1UfZ9xe3PZ7ZleNr?=
 =?us-ascii?Q?A+Q8q5hvxWoIQ5MzSazUMv7YFCpVo8PACFEk+TNjRlKR2URpnYs39SmUo5Ta?=
 =?us-ascii?Q?OHTLycZeX6HPR5h2VqMydFq58TyBxBq9G2TgFC/8EBsnil8luNk8Ko/WxR7l?=
 =?us-ascii?Q?KkLBZmthJnYZIEdW5baN/QaC5FVxb6oNgPQKfcuLTG6zh1VaMmR6X/TQUmqj?=
 =?us-ascii?Q?5/P5Q2TYMLu+t5vSjp/r3AiL7l9xr3q0LJDDQz3PHpzl+sQS+hb2+rNSnIyJ?=
 =?us-ascii?Q?VyUjz6q2DUxleKLNsJDxg+Irz6WjGK1SiShc6n+pUoZTAleVBIIqUi5Zy6dy?=
 =?us-ascii?Q?hQIOgqcdE0ptwBOD5eZKsASG9fPGF0jCeRr2cb8+GHr2+9RPiREZ7G76qmtS?=
 =?us-ascii?Q?uzqznit+8dDaMbufXZYNV/hIcCn0/oIWmAm6vWNRwIA3vbguYtITANO85qVd?=
 =?us-ascii?Q?TEGR7FhoM6OuYSDfL2BtJTlVEpyKigvzA5C5b4xg9VEa+vmCZh1Pkwp1tFto?=
 =?us-ascii?Q?SEiBGr6q04gaIesOjciqycImiKMfQ3aIfhvCCvIZKBNzrpFZPk8OCqLStyzm?=
 =?us-ascii?Q?dKSItQp6o2Gc9I2Juc/8n5l7LI5JrNmsYDTmGlkDMjtBCi7Y5Z6Ai+E7STiP?=
 =?us-ascii?Q?EwOru4ei16r3UvPZ2OnKAfFPH7nGUHge/eeSv9YoagA6C7O7rG6qEbwUdmjd?=
 =?us-ascii?Q?w9acVyXGQK6Mc/xXfdQ+ho4O1jGd71ynvRxtk+ErRKdbYM3yu03raUV/Ty/s?=
 =?us-ascii?Q?edULgRsb1W06z7b+soPpg6i2P+guet7RuynuwlWYnMoyQwhYORc+87kKH9Bl?=
 =?us-ascii?Q?1zdjYw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b8a5c544-3f6c-4dea-3250-08df62c6c5bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 20:36:37.0330
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P110MB1209

iwl_dump_ini_mon_smem_get_size() reads reg->internal_buffer.size from a
firmware debug TLV and adds the sizes of struct iwl_fw_ini_monitor_dump
and struct iwl_fw_ini_error_dump_range using unchecked 32-bit arithmetic.

If reg->internal_buffer.size is near U32_MAX, the addition wraps to a
small value, causing iwl_dump_ini_mem_prep() to vzalloc() an undersized
buffer before iwl_dump_ini_mon_smem_iter() copies the full unwrapped
internal_buffer.size into range->data.

Guard the addition in iwl_dump_ini_mon_smem_get_size() with
check_add_overflow(), returning 0 on overflow to match the other
iwl_dump_ini_*_get_size() helpers, and use size_add() for the vzalloc()
size calculation in iwl_dump_ini_mem_prep() to prevent 32-bit size_t
truncation.

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


diff --git a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c b/drivers/net/wire=
less/intel/iwlwifi/fw/dbg.c
--- a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
@@ -1122,8 +1122,13 @@
 	if (!size)
 		return 0;
=20
-	size +=3D sizeof(struct iwl_fw_ini_monitor_dump) +
-		sizeof(struct iwl_fw_ini_error_dump_range);
+	if (check_add_overflow(size,
+			       (u32)sizeof(struct iwl_fw_ini_monitor_dump),
+			       &size) ||
+	    check_add_overflow(size,
+			       (u32)sizeof(struct iwl_fw_ini_error_dump_range),
+			       &size))
+		return 0;
=20
 	return size;
 }
@@ -1352,7 +1357,8 @@
 		return;
 	}
=20
-	entry =3D vzalloc(sizeof(*entry) + sizeof(*tlv) + size);
+	/* size is FW controlled: saturate rather than wrap on 32 bit */
+	entry =3D vzalloc(size_add(sizeof(*entry) + sizeof(*tlv), size));
 	if (!entry)
 		return;
