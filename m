Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921315;
	b=UpRK1ViaMdfOaViPMUQV26NZRh2uMm3zj9B1O+jIaiM8ZcMLW82iKfZ5k/0VBq4l995/
	 NWYCGC1VI6Ne+jmAE6+XEDnpn6hr8sPUIYNSlGNILKLHqNzHUC2lzVIgPk81HpSFY9XnF
	 0R+SqLaokbbLVnqtJhEmpNtZ3Tw/NE/igoCpIZQg+4WhjtJw+e2Y6nbPGoRxblKK1jneN
	 avzZMqy2fqhbSfZGtAgC7uddDxR8FPqPTDXy4/w9FfBH//FehHEk8fCzxZzE59GnmAblh
	 hbL/Gk/zzVdYC0+cZWuz6uJVsLxWPOgbz1LhokWWSu9jWQe2Mw0cLNSegSZj5T/3v4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921315;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=NYt+X1j68GEjEjN+tQHV79wuUEtWkrJlcdLQDzLGIx0=;
	b=nJqrvRpLru8tu7W4e7yFdMuWUdkNuY32bZrmi1wwZ7ey28cQYdO7EeYPipM75APiTmPa
	 v9mTA9OqIp/tZYuj4O+tp3LE4gHTvm9AL91lCNc81F0WottRAqerjpb+dYiNc7xyC6JmH
	 iGBxyzx3FqLIRAIyhstZSqSE3BseW1CH6ymyGPRxq+ol+SxCQQsvHC7/TtQgHlMaYFQTC
	 rXa2nhE8ymoGIHeq+RBtb6EYJZJs3LzX2Szpd/rSYhCJHuiagI75fUX4UGJOcdHxGNDJl
	 +OISoB1LzkGwNTPF67HdIBDOqKIBW/mBb5nYkEwDRuFMc9Q9d4vbL4o4NO802Q099aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gbe8YIJE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bb+GtOkl;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33E9606A325;
	Thu, 10 Dec 2026 16:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33E9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gbe8YIJE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bb+GtOkl
Date: Thu, 10 Dec 2026 16:48:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921312;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NYt+X1j68GEjEjN+tQHV79wuUEtWkrJlcdLQDzLGIx0=;
	b=gbe8YIJEtIyLh3F1wrSqePzQP6Q2HZn9V1d4A7rYoMr/1jbhc5SUK+A+tPzqRfAUeqZMeu
	MQ/MTxZIvlBFp8wRGXUqPAhlmI1xVIcNB83Fhs3CtxO1r+lJFYm2LeQQzRlNg5Xvz9JKQI
	7R1S0Zwna8mawwAYlxbLjrf0AAgxksy4/UVv/Bskn1FP4EdO+tmAEEfFDULdytNsVJj8w7
	cliLt6+ZLXN5TUGGuRXfd3gVrKli5uKYIRbchoXkaXviWNqHyoXzupO3kMnEDVTtc4kdMV
	uCTjwhYlwfY7UiP8nIOQdzSbyXdj60bS55uw1kMRSRGYi7g8DICUJCdYRhpyTw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921312;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NYt+X1j68GEjEjN+tQHV79wuUEtWkrJlcdLQDzLGIx0=;
	b=bb+GtOklrDVU4Ooh1Mr9ao02fdCk8b9pFLxQ7nODCmb4t+DggXn2ySKTmAzCjY4rOJROX0
	CZEvbY3QfowYFYBQ==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Invalidate the L1 DTE when
 allocating an L2 device table
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
 Sascha Bischoff <sascha.bischoff@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-12-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-12-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131225.3158169.9518898798158060411.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     f9e02dc675d0dfe1b524c272387510197bb5e444
Gitweb:        https://git.kernel.org/tip/f9e02dc675d0dfe1b524c272387510197bb=
5e444
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:41:05=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:03 +01:00

irqchip/gic-v5: Invalidate the L1 DTE when allocating an L2 device table

Allocating an L2 device table makes its parent L1 DTE valid, but the
single-device invalidation performed during device registration does
not invalidate that L1 DTE. An ITS that cached the L1 DTE while it was
invalid can therefore continue dropping events for DeviceIDs in its
range.

Invalidate the L1 DTE and wait for completion immediately after
publishing the new L2 table. This also covers a registration that
subsequently fails, leaving the L2 table allocated and its parent L1
DTE valid. Keep single-device invalidations for device registration
and teardown when updating individual L2 DTEs.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261112145814.853424-1-fuad.tabba@linux.dev
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-12-1adf97b363aa@a=
rm.com
---
 drivers/irqchip/irq-gic-v5-its.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 65e8f6f..5d82568 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -383,17 +383,17 @@ static __le64 *gicv5_its_device_get_itte_ref(struct gic=
v5_its_dev *its_dev,
 	return &l2_itt[l2_idx];
 }
=20
-static int gicv5_its_device_cache_inv(struct gicv5_its_chip_data *its,
-				      struct gicv5_its_dev *its_dev)
+static int __gicv5_its_device_cache_inv(struct gicv5_its_chip_data *its,
+					u32 device_id, u8 event_id_bits, bool l1)
 {
 	u32 devicer;
 	u64 didr;
=20
-	didr =3D FIELD_PREP(GICV5_ITS_DIDR_DEVICEID, its_dev->device_id);
+	didr =3D FIELD_PREP(GICV5_ITS_DIDR_DEVICEID, device_id);
 	devicer =3D FIELD_PREP(GICV5_ITS_INV_DEVICER_I, 0x1)	|
 		  FIELD_PREP(GICV5_ITS_INV_DEVICER_EVENTID_BITS,
-			     its_dev->itt_cfg.event_id_bits)	|
-		  FIELD_PREP(GICV5_ITS_INV_DEVICER_L1, 0x0);
+			     event_id_bits)			|
+		  FIELD_PREP(GICV5_ITS_INV_DEVICER_L1, l1);
=20
 	guard(raw_spinlock_irqsave)(&its->inv_lock);
=20
@@ -403,6 +403,13 @@ static int gicv5_its_device_cache_inv(struct gicv5_its_c=
hip_data *its,
 	return gicv5_its_cache_sync(its);
 }
=20
+static int gicv5_its_device_cache_inv(struct gicv5_its_chip_data *its,
+				      struct gicv5_its_dev *its_dev)
+{
+	return __gicv5_its_device_cache_inv(its, its_dev->device_id,
+					    its_dev->itt_cfg.event_id_bits, false);
+}
+
 /*
  * Allocate a level 2 device table entry, update L1 parent to reference it.
  * Only used for 2-level device tables, and it is called on demand.
@@ -442,7 +449,12 @@ static int gicv5_its_alloc_l2_devtab(struct gicv5_its_ch=
ip_data *its,
 		FIELD_PREP(GICV5_DTL1E_VALID, 0x1);
 	its_write_table_entry(its, &l1devtab[l1_index], l1dte);
=20
-	return 0;
+	/*
+	 * Invalidate any cached L1 DTE before using the new L2 table.
+	 * With L1 set, EVENTID_BITS uses the maximum ITS_IDR2.EVENTID_BITS
+	 * value regardless of the supplied value.
+	 */
+	return __gicv5_its_device_cache_inv(its, l1_index << l2_bits, 0, true);
 }
=20
 static __le64 *gicv5_its_devtab_get_dte_ref(struct gicv5_its_chip_data *its,
