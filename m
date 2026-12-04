Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423391;
	b=UGAZqw6WiONMSfYzdPOsI1ROGh7Mlb5aIrVEVow7JWfb/uQxP27xApekIMqrGsBUJvaA
	 DTHZTOTHNSt8NYz8VPk8P2NsnhwlBL3WDS4qUu5Aa6npfw/yzkbyql8p02G0PeZ0JedpH
	 5XTEynwpvM9YO0t+eO7tlpm2jz/ijruZV7WkOviOytI4E/q08U87pDo1vY0NgSAJMdLH3
	 8oRPLyk/jBGVpvKLltRxl562xuP3pK6K7YX6Lmg1DxklClOQXEYiWBVwygw6Hm2/QDChD
	 fI6uo3aQ0nbB6QN9pva44/519fXglz6l6X1Gc6nRGjbigoxnj4+g9u08x63rCPHpc2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
	b=itqw36yD9JPVhTMFNUJDZowYOW1UKODPf7P9aSKZZaNcvTcFW9ev05H89bEYB5J7ORu/
	 CD//u4irYIkO7r4MhMO9KzdeVuODb1cAWDo+UhIxLK+Ze/CcPZHQo787JloZEME76aBhg
	 QYFaMoNnaTDoZeg2dKvWSOUfsgM2tXW8eH4p78YnXFb8ntHz2gTcaBDCSgLPsU8Sjhvra
	 5wcqHbY9dKZYxiUt4a8rTK1TBaMUkDNq4HSu/Eix6clb3gYZQbmeNyE4LaVdmMcPnjF3p
	 tcD+1IoDqLUNp0Ed2LOUgdXiuQ/6lYRyXtzZjk/Rzz7+grJrAqR14e5eu/ED3bHRiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfMl8lU7;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33416606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 22:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33416606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfMl8lU7
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4d02cee5554so573920fac.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 14:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423390; x=1797028190; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
        b=MfMl8lU7KQwXXlZx0EdCJ4vddNPudqAd/bAeyS6G+tcN9OiVyzjvY/S8s5zfIpojfO
         MTMCb1XQR8Hgeo7YAPuVkGUEIhEWXNnkNsu9OHIWVtFUCiAIstZZJZYh/aqbM0LBpEyk
         IIObJQ5dbHPxnZXDcb/cGoczWtq/tVMJrIySP6in1MnhbO+SMQBf9K5/qNk3TA7H/IMj
         BsRkg3BNV4+DCzJ7SmojPgD2w9sRpLnqVqMvOSnqnN21XuZaXIff6LNQmGNNBbFYF5Dq
         3NH53TUh1aAKJEneoL/P0QGFePfC4nwTHOxQLWRAQi7IKbpkZSnnX8sKtOoWkPSF3jAG
         RXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423390; x=1797028190;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
        b=H+166eH5GhbfRjejlnVgWREu7yJ++KBRsHoGTVaETE1CjcYxZaafCyHoS4q7K21zrA
         +iPlP3tXIUYQCIgFWDEZFJ/+Tfe9CQEzO5aH2bax9eIy4hK0SNquIe5VTsu3P4URPtHg
         FP+BFpdcef3CqcGpt5xV9I/GNoV/Q3YLyQTQvAZQ0Kb1Bl6row6lvwTPhiz5wUnBz8+9
         /1enVB7BMyf3llJAg0qAA62o9UUL0+Ts7uQSrwE0Fg+qEVz7rwfPYpfnBPT7oEaWsfQz
         6aHGCoAOu/4PSLrSqshOaDFos5mmFqsCzTze016n5IxKBwqqm7Q3+JkmiRTlCokJwlmq
         tZfA==
X-Forwarded-Encrypted: i=1; AL+hErFLjOhBJyM9syQtLFmItF6rKOCrqDE0EQ/i0LjWh2lUGNU+fXbxCK+3Qt7MLnJ9xfYPTiJ0QYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5T9dHxEEvCaKTEybc81vOIQ3MywbQMhqvLz5DC5ZUotrmhn6Q
	leYZsxaS+aTVri/AFPplmzfhe69rKfsbP/H7bG95Q9cz80iRCzAeqaEI
X-Gm-Gg: AZFdTZdE4fH4UEUMSS2GcfSWqCBNcTziZB0Ic2swFTlW3UtbIepQ9SgXIAiXbt5fsVS
	A4KuSUtEmR2rbq36wUG2k4pHk6le8M0C5y2NV3QyhyvciyLmBnOxAa6YsqdaeLoFdT1K0xqXA+C
	n+dr01JkFtRySPbUNE8Pu2bubg8SyZBMeekp/oRenqvyq51TIotMPquWfS/kBuif2u34++WncpS
	pwxyslo5BfBwgfc9u9d3WaB2dwXUN/Aix9C5viFAD9ZIR0mzUDcMmCQI4ce6k0lbPO0mhQ/AFiw
	3fwyiB0UPJ4Qx77Qf3OtMVr1M6+acK5tunRg75QnjubvlUxv38TDw52hugeil6v5zKFU/OekEB2
	NUMb/1YiYxvhS/sTxiK7t/yz2UBeu+Rr40ebSofdAKJHw3u8eN7uKGdbh1LWHAgsERSoDjA3dJ5
	X18sCPTw1p2xB7RKaM3PpVZqiNd6sf2FqQGz2H7FCvIdeAZTFmgkzD5VND2pqQBDS077ZtCPNkI
	OetXXI3QdFWExmkNnG1Ter9t6LnsAjiV2zbivkG7/CdBiPce0SSLbDI9WB1t2UYinDht6aDM3pv
	mkdNRVMik53DsN5FuaYL5fDu2lQ98jUrmLBnZCzYMfyEwWl6BY81F6+2t0S4HRtkeQlTJD/mjzC
	dhsgvBZ4MCyaZGSwauVljNSq3zwiJeDoPxcGVtrXcSVrNNdePbLXngO89f9T67cvI/AgiU1QJzk
	yY0wPs4DYRMRmxPwWfMicjShiuyg7H28CbvQzCq4HpGlstNxCM0Q59cg==
X-Received: by 2002:a05:6871:3312:b0:49e:59ea:71f3 with SMTP id 586e51a60fabf-4e3d70f07c6mr2741778fac.40.1796423390214;
        Fri, 04 Dec 2026 14:29:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm2161356fac.12.2026.12.04.14.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:29:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:29:36 -0700
Subject: [PATCH v3] mtd: take a reference when opening an unpartitioned
 master
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-mtd-master-open-reference-v1-v3-1-8db0cbd1fe62@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPTW7DIBAF4KtErDuNofWPuuo9qi7G49eYqOAIq
 JUq8t07JJssUwkWj0Efj4vJSB7ZvO0uJmH12S9Rw8vTzsjM8QDyk2bjGtdZ2wyUf8bgC4UyUeB
 ckGg5IVLCFxKigFZLbMe+7SaZ8NoblU469efrKx+ft6zMEVIqXW+MnEFj4ihzPVJ9X3fEudTx7
 HNZ0u+15Wor879CuiwNvWWWQTo07fshsP9+liWYWmh1d6ZrHjOdmq04OOg/wf29uW3bH3VaH4d
 bAQAA
X-Change-ID: 20261108-submit-mtd-master-open-reference-v1-a1b756dcde47
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

With CONFIG_MTD_PARTITIONED_MASTER disabled, a flash device with no
partitions still gets a /dev/mtdX node. Opening that node does not take
a reference on the master MTD. If the driver unregisters the flash
before the file is closed, the core can unregister the MTD device and
its NVMEM provider while the file is still open.

Take a master reference for a handle on the master and drop it when the
handle is released. A handle on a partition still takes a master
reference only when CONFIG_MTD_PARTITIONED_MASTER is enabled.

Fixes: 264725e35fbc ("mtd: Clean refcounting with MTD_PARTITIONED_MASTER")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on mtd/next after the module-reference ordering change in
  __put_mtd_device().
- Link to v2: https://patch.msgid.link/20261120-submit-mtd-master-open-reference-v1-v2-1-5c2e2ede4ea7@gmail.com

Changes in v2:
- Clarify which handles take a master reference and what is released early.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-master-open-reference-v1-v1-1-871aac8c6e05@gmail.com
---
 drivers/mtd/mtdcore.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..7d3215e44671 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1321,6 +1321,7 @@ EXPORT_SYMBOL_GPL(get_mtd_device);
 int __get_mtd_device(struct mtd_info *mtd)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
+	bool master_ref = mtd == master || IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER);
 	int err;
 
 	if (master->_get_device) {
@@ -1341,7 +1342,7 @@ int __get_mtd_device(struct mtd_info *mtd)
 		mtd = mtd->parent;
 	}
 
-	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
+	if (master_ref)
 		kref_get(&master->refcnt);
 
 	return 0;
@@ -1428,6 +1429,7 @@ void __put_mtd_device(struct mtd_info *mtd)
 	struct mtd_info *master = mtd_get_master(mtd);
 	/* master can be freed in _put_device */
 	struct module *owner = master->owner;
+	bool master_ref = mtd == master || IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER);
 
 	while (mtd) {
 		/* kref_put() can relese mtd, so keep a reference mtd->parent */
@@ -1438,7 +1440,7 @@ void __put_mtd_device(struct mtd_info *mtd)
 		mtd = parent;
 	}
 
-	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
+	if (master_ref)
 		kref_put(&master->refcnt, mtd_device_release);
 
 	/* must be the last use of master */

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261108-submit-mtd-master-open-reference-v1-a1b756dcde47

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

