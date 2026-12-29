Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519727;
	b=US4y9E0a4HSFGX0GCJVqk37SmCMbD7E9R4b++RBImSYMI7329UeHknyc6a6FGo6EeNaH
	 VdodGjMMNqgE0RYkbZFjDEzNt8/gNpcu9lOpNOHVJdjzPPYPlAl/jzEl5i2mVkh1hiqGd
	 9u3SxXssQR+9CrtGU0oNMKlhD9cPUCcjWs2IVtPwLywimtdb/cpFc7SIDkxMRfO7nSBBh
	 llSKCVAQsjgXg3KLVe+AcDfEiUpEFusMA7KYZScVfn+4cdtUFA0L1hqXCbKjW1+IL2nix
	 K843y5PbovbyfJH1kH+odrH8r5SuY1q6XgY9WvNSk9JxGZEPQJQhN7/jfST5WTosULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7LN33YX+KbDr9AO/f6MoFfyHUswks4vp64pDdqTrrKU=;
	b=akOm6OWv4PCKU6ugMtK2o3L3uqa0tutvElxn5e9ESx7fwf/bnSYV8R0agKjvQVLhcZVy
	 W1Y7JrmVi8SSwM2r9UfyBdcZAxVljUmWIkb6TruErzNxZ3Cb4aKgM0D29kjJZ0B0OL9zG
	 c77S5SgFQbFnHZZzxgDnqpomm69ad+UORyELrq1oMOqohdqyjyHz7HjXXGDshetHYHLtA
	 GdbcTffntWWnrYgLFG5xY6hV6spTfHC7O+tU+GWozlas3pm5ZzzJ/BT+m3da0jlEvGvFr
	 6t1b14Yi5f4C/ZH95UAc6dedHtJMQ72WwPlgUqhfTaXBny9wt8+Zeskx3Awh13sNNYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYw3N9df;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9116606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9116606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYw3N9df
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3915673b3a.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519726; x=1799124526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LN33YX+KbDr9AO/f6MoFfyHUswks4vp64pDdqTrrKU=;
        b=NYw3N9dfRKSTIGO1QTTMtDFAO0IiBHTLsdLY7e9r25JFLoFjTrC5632nhpLHKhbuLV
         l6INv2vCHigi/f0QYfDkJKhZCMgaVYjRsdYMW1ZEXUbM8PeWkbxo019uGNUjRIbnqNTA
         aRFzdCcVGE5wvOp8Q16+FsHKz4D3a50unVWBm0nv91LClwB202yhTNrdFI/cyscJyJ7c
         09QNe/8ykhslGyJk24U+bcJQFwRa6Ag7/u7Mky42yXNcDdnwL8Ub4BotF+Y94id2ttw6
         4Z/3nPMEz6e9+2lZSjpdxQWoIEVr3LVgH9w1aOKjP7iXO3HgsaU30I3rZlECMrERRdb9
         /J9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519726; x=1799124526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LN33YX+KbDr9AO/f6MoFfyHUswks4vp64pDdqTrrKU=;
        b=De+zaqjTGFgCYR+VFwDtZRe+ugyJtMu89UPNIwt/b/D6qvD4WLfqt8NhYUOtjxa6qT
         aVdGzrwD2qWHhu3LtwIQOJqhAH8F0XFOy9MIUF27y8mTJCos0o5vzWcJDIKvWJezlLRB
         RPNoarMawkONImqOjQrK5QvAbf7a+CJpAuUcVLtiuLa6AFEYdsISnPVlQIggFnPLK5yT
         ZHaQX6MFjtkxAuYP6BuK2vijl1dCCcuyGZa4VFCv3CgifgbnigkfbLTRbKm/218ey3qz
         EoMPHk4Cz8Wc11AdXIcLwQ+mhPnpJer+sJ1kiE2J030OFw2qby2uiLygQyGhby8Alw9D
         CIMw==
X-Forwarded-Encrypted: i=1; AL+hErFo4JhAMImUV7CNPpJNZ9gkULVoeY1CK6rIt7Ci28JxnlmsUxFzzJjoYhN2WfOVIKKE6kAyNaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUq5dFM/zF/JBMg6xWXSVLEStIPK6EVP6SLonavviRjq4M8Pzc
	DOV1wIv2UjMCwAkXs1T9MQJQWicz89bXCaiGPLVd55X+GXZLdU8K3RjEkr1InW9CYH4=
X-Gm-Gg: AZFdTZfH05BJrFvOYe+kr5cvB3GesXrJemMr8JKXy+kzvnmcb/9f0Ey24TC5I6Myqb5
	VRpn4/2NppBYDWu5yyLcrjSTCEgevzDMm9ZMv+H/upMEuFmWAiqKCZfutWsO5CPLThz9GIDXxEL
	VoyrAxCqK3lrkFGxz7MIzlEaV2bieGLi7GCDiDaI6UdK9xwfIk/LuFnL270dcbrRjzNgcWBiYMp
	URD7/7DO14zOVVjBErkTEegq10N2YpKYOw9xXxBhpT31ejIyy+lh4Pkinqafp114Cc8pFAjl9gv
	y3HhiCb5zk6YozLtoTAJi1MoecyQBJ+ZkJBq3jFNmXB510zTWeb47cAQn1deVdi7TMAuv4YVCQI
	ZKw40sPHO1yTTAwLeQ9Xmgl71Q3UXfL4qvfKbc707nypr4ZBUGLNS7/lywV9AlVnwnF4StoHlTN
	QR9W4uiVF4zFhElVhN3txAx5VdYn9nryjXy7gYOsNHFoW2WPpzq03dtz2Hx/AoXjwTfwCr5S0RA
	1y9xEvRhA2LwabGm9y+rQnpAdsW/9wl3yvs1CtBtXEtqABZXYvY7av7DLw4Tu6m4whCwhnkLRy5
	N8uXAF33I+Z4yQFLtvqZHGKVR6QSLkh5G0LD+3QduNzBPV1OmMQhDiK1bGwtC/gMu8g/nZO5xg=
	=
X-Received: by 2002:a05:6a00:8012:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8f274e38bbdmr16649998b3a.47.1798519726039;
        Mon, 28 Dec 2026 20:48:46 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm21414526b3a.51.2026.12.28.20.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:48:45 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: safexcel - disable ring IRQs before destroying workqueues
Date: Tue, 29 Dec 2026 12:48:35 +0800
Message-ID: <20261229044835.2617900-1-0xbeac@gmail.com>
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

safexcel_request_ring_irq() registers per-ring threaded IRQ handlers via
devm_request_threaded_irq(), and safexcel_irq_ring_thread() queues work
onto priv->ring[ring].workqueue. Because the IRQs are devm-managed, they
are not freed until after the remove callback returns.

safexcel_remove() disables clocks and destroys the ring workqueues without
disabling or synchronizing the ring IRQs first, allowing an active ring
IRQ thread to queue work onto a freed workqueue:

  BUG: KASAN: slab-use-after-free in __queue_work
  queue_work_on
  safexcel_irq_ring_thread
  irq_thread_fn

safexcel_pci_remove() destroys the ring workqueues even before resetting
the hardware rings and without clearing IRQ affinity hints.

Reset the rings, disable each ring IRQ, clear its affinity hint, and
destroy the workqueue before disabling clocks in both remove paths. Also
disable each requested ring IRQ before destroying workqueues in the
safexcel_probe_generic() error path.

Fixes: 1b44c5a60c13 ("crypto: inside-secure - add SafeXcel EIP197 crypto engine driver")
Fixes: 625f269a5a7a ("crypto: inside-secure - add support for PCI based FPGA development board")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/crypto/inside-secure/safexcel.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with mocked MMIO, and
  verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical EIP97/EIP197 hardware.

 drivers/crypto/inside-secure/safexcel.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/inside-secure/safexcel.c
index c8b559bf0..02611fe58 100644
--- a/drivers/crypto/inside-secure/safexcel.c
+++ b/drivers/crypto/inside-secure/safexcel.c
@@ -1698,8 +1698,10 @@ static int safexcel_probe_generic(void *pdev,
 
 err_cleanup_rings:
 	for (i = 0; i < priv->config.rings; i++) {
-		if (priv->ring[i].irq)
+		if (priv->ring[i].irq) {
+			disable_irq(priv->ring[i].irq);
 			irq_set_affinity_hint(priv->ring[i].irq, NULL);
+		}
 		if (priv->ring[i].workqueue)
 			destroy_workqueue(priv->ring[i].workqueue);
 	}
@@ -1803,13 +1805,14 @@ static void safexcel_remove(struct platform_device *pdev)
 	safexcel_unregister_algorithms(priv);
 	safexcel_hw_reset_rings(priv);
 
-	clk_disable_unprepare(priv->reg_clk);
-	clk_disable_unprepare(priv->clk);
-
 	for (i = 0; i < priv->config.rings; i++) {
+		disable_irq(priv->ring[i].irq);
 		irq_set_affinity_hint(priv->ring[i].irq, NULL);
 		destroy_workqueue(priv->ring[i].workqueue);
 	}
+
+	clk_disable_unprepare(priv->reg_clk);
+	clk_disable_unprepare(priv->clk);
 }
 
 static const struct safexcel_priv_data eip97ies_mrvl_data = {
@@ -1969,11 +1972,13 @@ static void safexcel_pci_remove(struct pci_dev *pdev)
 	int i;
 
 	safexcel_unregister_algorithms(priv);
+	safexcel_hw_reset_rings(priv);
 
-	for (i = 0; i < priv->config.rings; i++)
+	for (i = 0; i < priv->config.rings; i++) {
+		disable_irq(priv->ring[i].irq);
+		irq_set_affinity_hint(priv->ring[i].irq, NULL);
 		destroy_workqueue(priv->ring[i].workqueue);
-
-	safexcel_hw_reset_rings(priv);
+	}
 }
 
 static const struct pci_device_id safexcel_pci_ids[] = {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

