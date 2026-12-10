Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796945801;
	b=zzYZvjHgO8WyyjwiHMxt96DmNGC29I5/WHwpVXl+HOJ+4Pyn1OoMzblGfqZt+4oBd6IK
	 KolNIYMsxQo2WlccR1pK0NLt5dNvrTQlBxOUgZPPD8XCzyt5h3+IdmRP7fCT0k7L8ptHW
	 LCEkR+BEPFNR75O0KG9oEdDon2YT9HuRx0KRa4Hlk/JnJSlN1daIT0NwjiYGGDYRDThiB
	 swXz9qrS/4s0L6mDNLsQ1dcfIV4fXac49jQgGLjRhHuXKNBHSdAefPQ7roXYz78K91rht
	 jkAdqhitE7YqgrhlqXudDfdn6svHmMar05LkiTZY7Yxg6WWsub6clQ0DdXJkHHP01UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945801;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ieSDUVBwGtK8DvAQKHXkAbVLVF/1Tfm3i1LlUm2POy4=;
	b=w5kkdC/hZ4T2tWEVAnfXOVQ06EzfLxbLYLwetWAZxvypB+WKWFSPFCP1oQ4FNqomvBIl
	 z11iCkJ8jjqj/3V+QaAxV5prFunppOo48KfoNd/kgBuvlN8wEvQzryZZF4Bwa5ygcAY8O
	 5nZ23d71ti1yHS57bONRm799XmSDGuB7mLHAFdJu56XQNzBhBNirSE74DYSavx9AH3Apw
	 Q8M9MtQwzl8ae5q64woETuZG6SwOYS94CTUTip8DM2SuMkEQ+0gbo65itXEAbRpKyoiNO
	 1z7bPpCk9mHCc4NZksxiPv5ZPyRldYZekfxCDlyu70TRbvlz8f7CEkDZbmWglkPtZbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hlStVsT6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.46
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010046.outbound.protection.outlook.com [52.101.85.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12437606A338;
	Thu, 10 Dec 2026 23:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12437606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hlStVsT6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=reURmPog+0iZnz4eyrZbacxKnE1u8ye7QkynwkLMebPIJtOi0EAJgnqQ6hSxz4j0j45ZtRWxwwaRbRLvwXCLv721YSBxUos1yL7ol5Jox6z8ykLX6fQzUZSlPHq7hIb/0K1PSogT4oUYHZgi21mBWvDKMrBxBY1Q3u4X7+zuF7OEuGg2LqTTmKbadnUvvqGGNcU28zUlxrSCeKF6X+zehi7wKx1Zn/l3NQTWDUeMa0vLKr/MO0+X0ysZ0VCRmDGvzxpRx/BVpxemEBOgW9xmqe/K97cguF8TDibtJlKvn43BZgsdvtOCR6QezJsOoHON2sYJPRsUTB9Nt269JwzS8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ieSDUVBwGtK8DvAQKHXkAbVLVF/1Tfm3i1LlUm2POy4=;
 b=Kr6QpCS2LTzyGzOGmbnQ/PBbR1Ww8Z8++Kwi18GlXV8Eb1t02Kgd3pvflhLCSNAEYTSPr7nzgMGIwx7svZoQlm7O35MnMHwTRdLokC+Vwk8ES+XW2Yq4d04quuM8aEwtedid/M2rgFsiB7hqPp9LtqHEhWw7w63euQLEBSxcr4TJeWWs7cHHrszw5udxjNZljGNbR+f9fb0sTiqfjXRHcXfpMSatcMbaR6AA6xth2jWrLV1pyStdc33W677cWGyP9k98I88sMI/KmSsr1I1AOy9nSW06P24R3hOwMuf/9qpRq+g5ekHdad6U/+/JDreidVtTLpwIpeBko6wmITrxbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ieSDUVBwGtK8DvAQKHXkAbVLVF/1Tfm3i1LlUm2POy4=;
 b=hlStVsT6JvHHVxgO5ZGFo67KiYD+ic/xrib3DdSi6DW7qHiad4gcusFFuY3SKFTf1JO4BT+5NGSmc3IPufPI2pWMfr3MiQNz/SGAbUhB4/Z6KuFRKdkR3OiVmrj9PDnfzRhyweXMyBhufecZ8Ggzsi59TLXcGf7YO6R3KIBV5oW/h+4tIVBF3n+gQmbs8pL45F2+tzBsxYmBwv4pSOaHSBFxf3/kBeDUDWhgh8Xw3lNOl9bhdjrtCgPg+++wXSI9uPiO2Vo99VAWdNz9GsxNp0M/4++bPyDmWirr9webmohMBWZVRL471KXCAlNCBO3gz85YD+BKYjaN3CgeUflkxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by IA0PR12MB7698.namprd12.prod.outlook.com (2603:10b6:208:432::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:36:37 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 23:36:37 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] mtd: mtdpstore: Do not detach from an MTD device that was never attached
Date: Fri, 11 Dec 2026 00:36:22 +0100
Message-ID: <20261210233619.1830090-7-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
References: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::10) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|IA0PR12MB7698:EE_
X-MS-Office365-Filtering-Correlation-Id: 661a7a9b-e4d2-4d67-12f3-08df57166ee2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	FU2lBP12dhCffVLm4YLqEDCpXMrUhQgfL04QKp5eW5wBnC0BXHIh275xprSZMeC66Z44HONSguqMDoMjisj6TQUFqGekD40FMmqOzi9r+Aq8SUQagihsj6wu26SO8Sl3Vktp/FWlkdYPkYF4S5CirANz6M5QSqKMSrTiIwMw9Hy/QKP8a15R8ZuSMMe4vHcBMqNiT/TTU57Ig/77hcg5xVKTayDDefYCR/Ln8XLCxO6bdiNtEbSmTkfhcA8mimUIurfXEA1P49M/s86hJUUVZxwzLxPv6FX7T2C8oaqpPoOYsI5oj+qzOtkV7SswDEjzGLwzyzb/RPwJAKf/W9ZpTsMMZFEkacs4Fc33wNlrpJ7cN4fOxEBgvJ2CJMGgfy2ccoYs0tWk6bwe3cFfXrZjNZS2uDy12WriPv9lB7HQb9QiK3Fu9nh8ydlWMu45zOVvTq9czSPM3Pe60aM7lFjogEgMNZsg/hCGI+wF5i71yAO4Jk04Nj2BgjZ+7wvkweA6jEaqjGwY47+sXeyTqgMQFTNbPZSZsqeFAyqfKIz0REDHKJ/zr3xJDWZLWXOSqo3FsMTBmCDBQMWRMTtfawFFeL54X1UVVHVyFSlom/r5VNRl0fC9jT7HODm8kN/S/7cVA+tXAxHzS0/OhEL61fmASkeLv0KToTuoHCgpkONnbKs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5PO0ikKlVpQQ4R0arRxbCtHUn4RGtffdO8IyojXxAke2TPQBpZrPSGKDWuOd?=
 =?us-ascii?Q?ntxmpzw1eHpjVmw5gikU9myt299XCvl5M0r/7yC0m0K6hg3hNuSpkR0ADs9f?=
 =?us-ascii?Q?Cqg9bBWmJ5nUs4sWiTG3Cbj0xsdlBn3MbT6xUuGT31JxQXmAiRD2pyos9JnL?=
 =?us-ascii?Q?vevosYTy8v9Q2f5AnXzKCg67koNGs6WRLgP5t2HN1mreFr2u2Cbz6ZRHH5Xs?=
 =?us-ascii?Q?Hm0defnvHqFSBg/XoR8nBxWT4gy0k6dJa1B3Ie0rn4+7MFndI1PUSU7JO5sM?=
 =?us-ascii?Q?zZkw0eY5Ia9V0sNA6FUR43W0IFlFejH/mdEbSvNwWPOd6NlJqgHVKYDjclrb?=
 =?us-ascii?Q?TzCs2d+fWIj009m4ux6Wo6CisK3JqN1t/8AZxa/QUKMPQIrDg6xNjydq5aFB?=
 =?us-ascii?Q?jpSpd705ht6V2qaoXZx1PkLrcSW7/9akocmRdyxVT/Ppqb9W/9/I8YK/e7Lx?=
 =?us-ascii?Q?zhHaFOxz6y7F+0K+NOqhlSUwnUAl+c6mJbENOXDhFvdl7UiWBp21v25ixtuQ?=
 =?us-ascii?Q?Cf1liYZCmcezkojwjgbC9A8vEVnvuzwYOv/fQrVfIicIFGxU5TZU4wyXHhxY?=
 =?us-ascii?Q?anDyMAnZCbaYF4Y1rdaPG6eavvY58F9kBQWxfpOBs3qedEUK49k+DOhe0P/o?=
 =?us-ascii?Q?xFbQRzC+NPo7RpriNAD8wFeywf7+3WX4TyTTeAxua/UAQPxFioqmyz65m2Co?=
 =?us-ascii?Q?vI3LCA9tjH2dHrsiKpPi/WupABIb/RsB9HV0Av5GbZdqdlv4stYCPCb7hiFD?=
 =?us-ascii?Q?VQu7I4iwZ7PEcAYWuBSeV1rq1QHree4h5iPg54ZVtAldZ5/HocpeopLqho7H?=
 =?us-ascii?Q?1y/f7hIoO6CSYwm1VYIgWHbT24/qvzd792ihlf94v0CZZc2PzXt5bYzWQ70P?=
 =?us-ascii?Q?mkm7Yu314MOU4lDkafb1HO1TG2/PhH00R42QcF3KOCgivc9ys2IfYN3bgGg+?=
 =?us-ascii?Q?5eP5R3JSaGOnvuX12P4ICT3WBnhOGR2WJ15FwrAQchgOax5gmzw4zTvu7Ni4?=
 =?us-ascii?Q?sFZsTwUehteyvdPBDr/xJLFOv4UCnbHDIBGl9tP6yeSgNtH+8WRjWJCz+aYY?=
 =?us-ascii?Q?xW7syp++d4uoHyO3nDslDSVfRSDxBWZVq3dJEmCIKE3boDfTUjFzCDGUpnYO?=
 =?us-ascii?Q?i65ETrPaKgnDpAkHg1+6zQZXBgwVNsNvaZ2HAPI+4wE5Y2CE/8qgCfHfiZWZ?=
 =?us-ascii?Q?VraQ+IPW4gQlA4TrEmibRE+jpu3ooLrj+lMWJramqOLwW+X1Rm0B1w+Y7HRW?=
 =?us-ascii?Q?EbWiuLkHkCRTBTf52tC+QCyHbxvhGClEwpmlqHxfuzm2M+3jqHFA4J7cwlxr?=
 =?us-ascii?Q?BaME9mJsVFDe9I6sjw3jbpk0di/yaa//OtscQaQhG3RkM+6yvEgYp5jQLEXb?=
 =?us-ascii?Q?sIoIPld9Bm+UmAIhkc5rfnNnnOGDnCkGk4/+U6Fp1/rh0pqDzlSmM49YTYLS?=
 =?us-ascii?Q?R5vDTCykunghcAjnw/v9ab75ZwjcmM24EAvY4ZJfk4bQYnTgLnmCQfh59Qxt?=
 =?us-ascii?Q?Zb1DqkgDEQNYydUqkQvV4pQipXMBUbBn3ubwrcbXdA/27SUxS8xuYh0LU84L?=
 =?us-ascii?Q?KB/MMeLRQ1/P/IQTzN7OyWcntiOwkjUoKrqvJGrzldUNkRhx+YaFPcSd2GyV?=
 =?us-ascii?Q?J1OFVS5uOEP94aWOUtpyZtxNKoV8GZ2ziIqY3oqUZIN/K2IQgyu1Ecp+u2Da?=
 =?us-ascii?Q?U2y2+1wdO777TpqX7y6XvKRxR341jwCYYCDuVWhyuwYfrLYsI8zJkIOv39Bn?=
 =?us-ascii?Q?tFCdaGWN/A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 661a7a9b-e4d2-4d67-12f3-08df57166ee2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:36:37.3549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7TX/Qu6UFBtqsbZNSG6Zr8RDlUJf017Y/X5ZAF3T7e2wYoWXk19aywzWfV66aoeMFY7NQxNK/O+FrgE3DXDw3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7698

mtdpstore_notify_add() records the index of an MTD device whose name
matches pstore_blk.blkdev before checking its size, erase size and write
size, allocating its maps and registering it with pstore/blk. If one of
these steps fails, cxt->index stays set and cxt->mtd stays NULL, as for
a device that blkdev selects by its index. Removing that device, or
unloading mtdpstore, then matches the index in mtdpstore_notify_remove()
and mtdpstore_flush_removed() dereferences the NULL cxt->mtd:

  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:mtdpstore_notify_remove [mtdpstore]
  Call Trace:
   del_mtd_device [mtd]
   del_mtd_partitions.cold [mtd]
   mtd_device_unregister [mtd]
   cleanup_mtdram [mtdram]

Act on removal only for the attached device. On a name match, clear the
index instead of recording it: a recorded index would outlive a rejected
device and select a later device given that index.

Reproduced with mtdram under QEMU and KASAN; with this change the
removal is quiet and a later matching device that passes the checks
attaches.

This patch depends on patch 1 of this series, without which removing a
second matching device first leaves the attached one on freed maps.

The bug was found and reproduced with an AI coding assistant (Claude Code).

Fixes: 78c08247b9d3 ("mtd: Support kmsg dumper based on pstore/blk")
Cc: stable@vger.kernel.org
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/mtd/mtdpstore.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/mtdpstore.c b/drivers/mtd/mtdpstore.c
index 55b5b8a9bc0d..4e09dc83711a 100644
--- a/drivers/mtd/mtdpstore.c
+++ b/drivers/mtd/mtdpstore.c
@@ -388,10 +388,10 @@ static void mtdpstore_notify_add(struct mtd_info *mtd)
 	if (cxt->mtd)
 		return;
 
+	/* blkdev names a device: stop matching it as an index */
 	if (!strcmp(mtd->name, info->device))
-		cxt->index = mtd->index;
-
-	if (mtd->index != cxt->index || cxt->index < 0)
+		cxt->index = -1;
+	else if (mtd->index != cxt->index || cxt->index < 0)
 		return;
 
 	dev_dbg(&mtd->dev, "found matching MTD device %s\n", mtd->name);
@@ -527,7 +527,7 @@ static void mtdpstore_notify_remove(struct mtd_info *mtd)
 {
 	struct mtdpstore_context *cxt = &oops_cxt;
 
-	if (mtd->index != cxt->index || cxt->index < 0)
+	if (mtd != cxt->mtd)
 		return;
 
 	mtdpstore_flush_removed(cxt);
-- 
2.43.0

