Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644887;
	b=0ozJBlFmBTD7W/naYGcHPHP8bILhCT5N6DeWBLUfUtfq6EZR0m9Buyv65+5mZuY5MXe9
	 9/D36iD9VDUJhMbbHhg5Zmh5EHduU80cWlzRqhikNz+KNu5oXOKmWZzO2ZlfgvmuYM4ku
	 h/Q6c9Wn05F88YydWQLUUcdBb4FOGYhkr9WNUhid4SaZfp97Zfjzd4DcKWg1atWEgLzf7
	 kvmHYtToxMhPYskDJc5f8dWDxtdmYuxuMOa87+mV3+O1/oD1KuD/EdCcs6HFPXYPQN2ll
	 xeI7JUuLlsREzuN9fBiVOqcmv28wGoCiFFJXK2DNevNbaX4LIeK5BLpKpYKyr8zaPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nsuMjwuVcBmQg765iJrvxw3PGP+ANXd7KMOaeBBcPvk=;
	b=dzrA1SWKHq2tpllkL+4V2c3YzWitYzfVaJARYUJ7jkqxrueBGzxUqVJOwqX2wwldxAtm
	 JR0LSM1BLuBcWwwEu5770EENnpMrlejK/R5QXCXc0D3rZqWeoL/AnVXf3+ULDH0FZULQC
	 RPr6O+jaTyqKN12zq2l7tb4mE9yYALRGIoAyuhxHJkonQnOUns/cbk7fgHX27yfgdOS3x
	 hTsfPXuKXtu0NmDGuHs2CfbdzHidBGC4TaWWF9eDfUDUM/VWpDpNZLtQ9fT4aKMULiE8W
	 0GL6aH8lbqjyYhxOgheMlmNJLUCGYTkCOcphjXoH81EaGOXfRnRruo6GIwNudTfz9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cWx/gKc2";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDA6606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWx/gKc2
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so3895740a12.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644887; x=1799249687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nsuMjwuVcBmQg765iJrvxw3PGP+ANXd7KMOaeBBcPvk=;
        b=cWx/gKc2bITV5nlBZAhHu9BmC7rgvxJRpHeK92rQc8vCgc5QOiWKsIZbQQ0XatrOGt
         yxxPv0DjK2HrqS5/5Omh3NXlY6/75nJ3Z3J7JFDlEFr8y8YxrzcasmSEmIKMW4mClt1X
         nQFp5cJPIyZtLNnC3ebrSc3sAwu/lYjpkpNP+5NZNK4NgXxzLrJ7RuXJuGhBkZc2KTMi
         xlcmPxaq1QvXFlnZD5TfqewUXA4iRZ8IuXFJU8nXORBrkMkL2TE+yg2mLQ9mT1THqkDj
         djsPdiXlNiPGOqNMqG3kz33Cwi/9DUH8zzIWa9hWAgrrVdLczqmtxwqp1OYbLi6R1t1a
         C5aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644887; x=1799249687;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nsuMjwuVcBmQg765iJrvxw3PGP+ANXd7KMOaeBBcPvk=;
        b=EeN23Zzsxjw4GQ05ZID4vQznyTxeuTCR1Kl2GRfMTIhB7kc0ppQhaQVDuW7FC8hJc5
         Atq5mEs32htOO0h9TG+x3wALALLGqK9ZPPfoK2nIq/flB6w2XQcaho+u5XnWKocWnnbM
         kIWrb3bLgkNWaR3YOq558wI+gN+vyIYLD2mRyCBzPzAM2DaWZz7oYwE5Pt+Yx25dbzQX
         2+xshEGWi4Mtq/56/gNfnxvWWjr/aKHPrDh1/6NRprZYZbnoNdQW3gULPeG+1R/L8pK4
         oBIPeNjGfNu0Kxs6G/AqECwejo+E16zM6UqQlKZ3FiuYMaeBDubnEemnT5WLP4AEpWbc
         OuiQ==
X-Forwarded-Encrypted: i=1; AL+hErEL3quiyKEsj2R6I4vV0KD5JEiS+N2kFoJ5Ebm/Cb7S0DMixSK1kL6uaDe6skF+SU0MtajoeaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeYE0RIWDLP7A4MoamvHGQL7eZ9rCLsF5jvBBdjV+OmUavysVn
	XQhE61kg802P73CuFDCxeVpCHwxtmXMm29kxubi/5iDVlDq6R65QYG9ZD5Lk+NmddXc=
X-Gm-Gg: AZFdTZen1Ox7GDciL4+wNXtVZ/KwsYY+PUn+vBOrUL3weoT1pUjG/gLHXFyc3jJ4vXh
	Moz3Ba/QRT24vwUMF/xs2v88uEwoavLpSgWJeFJzmvZtvcFYBkvssb3i4M6fMoUVoThiOX+N9VX
	ZRq53x4vynUAAYm0ivt3GgQ2jouyKYOV0RMxgJEdZKQk11J/zAAmsu4JLElAgGln1+cDiRM2k1U
	aVdZPxq/u02Qdc3xKl9Os4w0lz6cGbZlkdRefILlx/NRKCQuVRdtFQKU2a/xZfCQ+1yyQ4W1s2f
	2mZkgejzOX6u0eZj6UlSMgckfqGWMblghvFXJ7D32B1+OCnz0Y+SI6NP5BVjfko4lYUmXydMkhc
	MUf+JdFEilSakAQ/4S+QQp+zfLmEs2EWtDn0M1vBo9+axKlIBXXfOqZ+eR7PjbWzt8t9JBTIbqx
	CawHRZOpkTWrfZpL5bif42cSysdzvhPHFZEPjuVOoDVnb3Kqgc63t22E4rdqwLjLi6mpmmp0gvI
	ZuVmTPqn4uae4RHwVOMIBAllU18SUVCkRZ4+5lj5EggB0WcAVDdbt+iddTSz18ccbMaJDNNT5LZ
	ITMs/yW5/i2GFy2vncM5IjZjk+K4c3btVWh2uzB+hiH8aHQ150f3ZYp/
X-Received: by 2002:a17:90b:17c5:b0:3bc:66cc:e1dd with SMTP id 98e67ed59e1d1-3bc66cce2f1mr8998285a91.64.1798644886606;
        Wed, 30 Dec 2026 07:34:46 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm26180966a91.0.2026.12.30.07.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:45 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Zheng Wang <zyytlz.wz@163.com>,
	Tristan Madani <tristmd@gmail.com>,
	oe-linux-nfc@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] nfc: st-nci: fix IRQ, timer, and work teardown order in ndlc_remove()
Date: Wed, 30 Dec 2026 23:34:41 +0800
Message-ID: <20261230153441.1757311-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ndlc_remove() currently cancels t1_timer and t2_timer with transient
timer_delete_sync() before cancel_work_sync(&ndlc->sm_work), and only
then calls st_nci_remove(ndlc->ndev). This leaves three reactivation
paths open during device removal:

- llt_ndlc_sm_work() re-arms t1_timer and t2_timer via mod_timer(),
  and the timer callbacks re-schedule sm_work, allowing the timers and
  work item to outlive transient cancellation.
- st_nci_remove() invokes ndlc_close() -> nci_prop_cmd() -> ndlc_send(),
  which schedules sm_work and re-arms t1_timer/t2_timer after they were
  already cancelled, immediately before nci_free_device(ndev) and devres
  release ndlc.
- st_nci_i2c_remove() and st_nci_spi_remove() do not free their
  devm-managed threaded IRQ before calling ndlc_remove(), so
  st_nci_irq_thread_fn() -> ndlc_recv() can re-schedule sm_work on
  freed ndlc. Probe error paths after devm_request_threaded_irq() also
  fail to unwind ndlc_probe().

Unregister the NCI device first in st_nci_{i2c,spi}_remove() so
st_nci_close() closes the chip while the IRQ is still registered and
flushes sm_work before NCI workqueues are destroyed, then free the
threaded IRQ with devm_free_irq() before calling ndlc_remove(). Guard
st_nci_{i2c,spi}_disable() with phy->irq_active, bail out of
llt_ndlc_sm_work() when !ndlc->powered, and unwind ndlc_probe() on
probe IRQ failure. In ndlc_remove(), permanently stop t1_timer,
t2_timer, and sm_work with timer_shutdown_sync() and
disable_work_sync(), purge all SKB queues including ack_pending_q, and
call st_nci_remove() to free ndev last.

Fixes: 5000fe6c2782 ("nfc: st-nci: Fix use after free bug in ndlc_remove due to race condition")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  This supersedes an earlier unmerged timer-only patch that converted
  t1_timer/t2_timer to timer_shutdown_sync() without fixing the
  st_nci_remove() reactivation, sm_work disablement, or devm IRQ
  lifetime (Tristan Madani is CC'd):
  https://lore.kernel.org/lkml/20261111140746.375923-1-tristmd@gmail.com/

  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_NFC_ST_NCI=y,
  CONFIG_NFC_ST_NCI_I2C=y, CONFIG_NFC_ST_NCI_SPI=y, make W=1,
  0 warnings). Reproduced pre-fix KASAN slab-use-after-free in
  __run_timers and llt_ndlc_send_queue and verified 10/10 clean
  iterations post-fix in QEMU with an I2C DT-overlay harness; not
  tested on physical hardware.

 drivers/nfc/st-nci/core.c |  6 +-----
 drivers/nfc/st-nci/i2c.c  | 17 +++++++++++++----
 drivers/nfc/st-nci/ndlc.c | 18 +++++++++++-------
 drivers/nfc/st-nci/spi.c  | 17 +++++++++++++----
 4 files changed, 38 insertions(+), 20 deletions(-)

diff --git a/drivers/nfc/st-nci/core.c b/drivers/nfc/st-nci/core.c
index 1ad3275..012bfbd 100644
--- a/drivers/nfc/st-nci/core.c
+++ b/drivers/nfc/st-nci/core.c
@@ -52,6 +52,7 @@ static int st_nci_close(struct nci_dev *ndev)
 	ndlc_close(info->ndlc);
 
 	clear_bit(ST_NCI_RUNNING, &info->flags);
+	cancel_work_sync(&info->ndlc->sm_work);
 
 	return 0;
 }
@@ -161,11 +162,6 @@ EXPORT_SYMBOL_GPL(st_nci_probe);
 
 void st_nci_remove(struct nci_dev *ndev)
 {
-	struct st_nci_info *info = nci_get_drvdata(ndev);
-
-	ndlc_close(info->ndlc);
-
-	nci_unregister_device(ndev);
 	nci_free_device(ndev);
 }
 EXPORT_SYMBOL_GPL(st_nci_remove);
diff --git a/drivers/nfc/st-nci/i2c.c b/drivers/nfc/st-nci/i2c.c
index b80e648..20bb390 100644
--- a/drivers/nfc/st-nci/i2c.c
+++ b/drivers/nfc/st-nci/i2c.c
@@ -14,6 +14,7 @@
 #include <linux/delay.h>
 #include <linux/nfc.h>
 #include <linux/of.h>
+#include <net/nfc/nci_core.h>
 
 #include "st-nci.h"
 
@@ -61,8 +62,10 @@ static void st_nci_i2c_disable(void *phy_id)
 {
 	struct st_nci_i2c_phy *phy = phy_id;
 
-	disable_irq_nosync(phy->i2c_dev->irq);
-	phy->irq_active = false;
+	if (phy->irq_active) {
+		disable_irq_nosync(phy->i2c_dev->irq);
+		phy->irq_active = false;
+	}
 }
 
 /*
@@ -168,7 +171,7 @@ static irqreturn_t st_nci_irq_thread_fn(int irq, void *phy_id)
 	if (phy->ndlc->hard_fault)
 		return IRQ_HANDLED;
 
-	if (!phy->ndlc->powered) {
+	if (!READ_ONCE(phy->ndlc->powered)) {
 		st_nci_i2c_disable(phy);
 		return IRQ_HANDLED;
 	}
@@ -243,8 +246,12 @@ static int st_nci_i2c_probe(struct i2c_client *client)
 				st_nci_irq_thread_fn,
 				IRQF_ONESHOT,
 				ST_NCI_DRIVER_NAME, phy);
-	if (r < 0)
+	if (r < 0) {
 		nfc_err(&client->dev, "Unable to register IRQ handler\n");
+		phy->irq_active = false;
+		nci_unregister_device(phy->ndlc->ndev);
+		ndlc_remove(phy->ndlc);
+	}
 
 	return r;
 }
@@ -253,6 +260,8 @@ static void st_nci_i2c_remove(struct i2c_client *client)
 {
 	struct st_nci_i2c_phy *phy = i2c_get_clientdata(client);
 
+	nci_unregister_device(phy->ndlc->ndev);
+	devm_free_irq(&client->dev, client->irq, phy);
 	ndlc_remove(phy->ndlc);
 }
 
diff --git a/drivers/nfc/st-nci/ndlc.c b/drivers/nfc/st-nci/ndlc.c
index 267436f..e7ae7a6 100644
--- a/drivers/nfc/st-nci/ndlc.c
+++ b/drivers/nfc/st-nci/ndlc.c
@@ -47,7 +47,7 @@ int ndlc_open(struct llt_ndlc *ndlc)
 {
 	/* toggle reset pin */
 	ndlc->ops->enable(ndlc->phy_id);
-	ndlc->powered = 1;
+	WRITE_ONCE(ndlc->powered, 1);
 	return 0;
 }
 EXPORT_SYMBOL(ndlc_open);
@@ -65,7 +65,7 @@ void ndlc_close(struct llt_ndlc *ndlc)
 	nci_prop_cmd(ndlc->ndev, ST_NCI_CORE_PROP,
 		     sizeof(struct nci_mode_set_cmd), (__u8 *)&cmd);
 
-	ndlc->powered = 0;
+	WRITE_ONCE(ndlc->powered, 0);
 	ndlc->ops->disable(ndlc->phy_id);
 }
 EXPORT_SYMBOL(ndlc_close);
@@ -197,6 +197,9 @@ static void llt_ndlc_sm_work(struct work_struct *work)
 {
 	struct llt_ndlc *ndlc = container_of(work, struct llt_ndlc, sm_work);
 
+	if (!READ_ONCE(ndlc->powered))
+		return;
+
 	llt_ndlc_send_queue(ndlc);
 	llt_ndlc_rcv_queue(ndlc);
 
@@ -283,16 +286,17 @@ EXPORT_SYMBOL(ndlc_probe);
 void ndlc_remove(struct llt_ndlc *ndlc)
 {
 	/* cancel timers */
-	timer_delete_sync(&ndlc->t1_timer);
-	timer_delete_sync(&ndlc->t2_timer);
+	timer_shutdown_sync(&ndlc->t1_timer);
+	timer_shutdown_sync(&ndlc->t2_timer);
 	ndlc->t2_active = false;
 	ndlc->t1_active = false;
 	/* cancel work */
-	cancel_work_sync(&ndlc->sm_work);
-
-	st_nci_remove(ndlc->ndev);
+	disable_work_sync(&ndlc->sm_work);
 
 	skb_queue_purge(&ndlc->rcv_q);
 	skb_queue_purge(&ndlc->send_q);
+	skb_queue_purge(&ndlc->ack_pending_q);
+
+	st_nci_remove(ndlc->ndev);
 }
 EXPORT_SYMBOL(ndlc_remove);
diff --git a/drivers/nfc/st-nci/spi.c b/drivers/nfc/st-nci/spi.c
index 95ef01a..0e955da 100644
--- a/drivers/nfc/st-nci/spi.c
+++ b/drivers/nfc/st-nci/spi.c
@@ -15,6 +15,7 @@
 #include <linux/nfc.h>
 #include <linux/of.h>
 #include <net/nfc/nci.h>
+#include <net/nfc/nci_core.h>
 
 #include "st-nci.h"
 
@@ -62,8 +63,10 @@ static void st_nci_spi_disable(void *phy_id)
 {
 	struct st_nci_spi_phy *phy = phy_id;
 
-	disable_irq_nosync(phy->spi_dev->irq);
-	phy->irq_active = false;
+	if (phy->irq_active) {
+		disable_irq_nosync(phy->spi_dev->irq);
+		phy->irq_active = false;
+	}
 }
 
 /*
@@ -180,7 +183,7 @@ static irqreturn_t st_nci_irq_thread_fn(int irq, void *phy_id)
 	if (phy->ndlc->hard_fault)
 		return IRQ_HANDLED;
 
-	if (!phy->ndlc->powered) {
+	if (!READ_ONCE(phy->ndlc->powered)) {
 		st_nci_spi_disable(phy);
 		return IRQ_HANDLED;
 	}
@@ -256,8 +259,12 @@ static int st_nci_spi_probe(struct spi_device *dev)
 				st_nci_irq_thread_fn,
 				IRQF_ONESHOT,
 				ST_NCI_SPI_DRIVER_NAME, phy);
-	if (r < 0)
+	if (r < 0) {
 		nfc_err(&dev->dev, "Unable to register IRQ handler\n");
+		phy->irq_active = false;
+		nci_unregister_device(phy->ndlc->ndev);
+		ndlc_remove(phy->ndlc);
+	}
 
 	return r;
 }
@@ -266,6 +273,8 @@ static void st_nci_spi_remove(struct spi_device *dev)
 {
 	struct st_nci_spi_phy *phy = spi_get_drvdata(dev);
 
+	nci_unregister_device(phy->ndlc->ndev);
+	devm_free_irq(&dev->dev, dev->irq, phy);
 	ndlc_remove(phy->ndlc);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

