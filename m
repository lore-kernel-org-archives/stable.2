Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538015;
	b=kmIIwIzHObv+b9SX1EoNWKr8khWpx2Azomu09ySBLGBxDTQMG22X1eI+GzQJizR8NS9Z
	 DJ8np+WxjwRslcRIzHr4LYD5YRbTKzuAi0VcQ30YUZLS7S/ZkuKEoHYNakXzTB1LCSf6A
	 NFlc2heeN8cHoNztQH/eyC2E0ecoBatH+3zF6u+xUVtm3yO7BPwScj5Z3eyKHA+OcF0kP
	 tmPv6Dswbpmb8o6gUyTwgUjr0DT/nVZvqapPSLpnyXRDr29L7GQe88Gu+9bG4TcaJYIcw
	 9iBAYbbyHJ/4Ka0IRYFTbeXOQYs5YqobV5PzMiLzlxKlAXzeNa60K1c9V6IVRV1NtOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
	b=ekr2DG8ob1vaf2GeWuDrkJ/1srNSKvz76fl4euruPXBNV1IKzchD0NncHjBqBLxmPFac
	 Pge0KvLzpshZRbMpZSPGSX3c4H/6HYut6o/JpDS1+WPN46AKwR07lSRu7F6tpFhHmk6/J
	 Qm5O0FBhoRO8YupkyKoIqYq6w8k2i4wZL8iUegG7bnVw3dneUgo8qEX8A5vrgLTPCGCnA
	 6AZtSgShEbbvjB/aC8pCccw+ddndNmLy2V6ZLgBBshzo2kKWVOkHb/x1I/uF3C2cUHLcb
	 wXu+kZlAD5no9V39mUnWZ13KIOUkpGx4pxerdoGCDvXA/Q5XgEq4rax+NPXRvz3lARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BidaSqTx;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAE0606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BidaSqTx
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso2401251a12.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538015; x=1799142815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
        b=BidaSqTxWV/LxElPnQMDOSzu5joPpOHxSdYva5avqVZ0QqLs9/iLWqdpfafjTIVhaQ
         gQFmQ1j+37SRyu2GVH3lNRiEJTlz3bH3kN5GoY5mhQGrQChh9f+oyGXmMcjXvnObuADs
         gONCNTo64R7kAnCuwcPHvc3HUXqt6mdBodgfTKKrcyealcNg//BQF7Y+pG+nAMe1dYGG
         26Idc+Pz5lxWt0AcVPcrhfTptN754fFk62/kc4HceSiYCbPKFGWqVkJe9i4Ue/voKeqk
         ZgS+tCBQY1SArfK0OWy6BgzLftFSWsqu8okXxdxBzVaSPwBaUCTvKmxqCitu3AveENUx
         OYow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538015; x=1799142815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
        b=bRIFsSxwcuT8kl7ELe7/y34BAo0kH3wRdHvs9mtqNrgHoa0tPqb4II81WAkRUiU54p
         /tNkIeedGe9ay0iPcBBqT4nTinSoVO/6qN8kPBv9kGM9G4vqrjSFTVYro2Jo0wBV5g39
         14YRP48sl3vpxTkcoXZHyC3UxqpRPxYPB8mywEMuuQ5i9cWWDVH67/5E95RMPo7377Y8
         S4tPV3B3QSKgy1NQMZnsT1u7QPlWdlbwSFMmnfE+NjWFh7+4geLOnhw0Qf1jiDgbyN5R
         broyHL7+pvMj7Lk1pxVlNc53crq0iHxqeR/DfeA1XPui09pssNCbCyglHLlbA4eof5xR
         yCow==
X-Forwarded-Encrypted: i=1; AL+hErEFXIAb1kQovZPlHlAncxzP68Eru44XSPj3hLLYnoc54+p3mJb6y8S5wbddVB/7XfQFprw/AiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB4SNrb3NGWZxqJ+jk/mVumS/o3z8zHalSCol/fm4x164uJDhy
	T3r6HvbsIAPlhfsKpI3WtwlL4zGc4/yRY2bfEvc1Retk3GXf9fFo7nMn
X-Gm-Gg: AZFdTZe7Hg5heeP+kflek76eyg+GWaWvI/DfwOJ1MTFzZqS80af8iyYMYHJE2ztee0h
	gOCujHhyNwtIOSu60nf5WAGIn9c12DZYFIrcTUx2h1l1tTRAZ0tMfDbhyVdu/QBRfLQM5EtMojU
	NR1Voxm75ws275zZipO1WVTh5prSKVlnp+QuoGB5YKyFEbSovMJe9dj2+vlKXH06WKa/0GbIAru
	l5rWn62F+eOIF/nNT1bK7i0aOzo+UQCZj18qFDvDNFDyPhOr46Te3ZJJJUix0LW/BW7l2BstzzY
	Y9RICoZIyZAneP6V7Mu9EpEmcoKg/fAoVOBPHGO+luH+5ClxmceYtFD10AJzmLhW/r6rPbLHRtP
	JPeYP1bgVm50kwd3R2Sr+tYsbd24PtwCfO9BOSm469EfVtgTlKkDTI4d6eLry8BZmCEjKfdWUEr
	n8MJRCM1pGL0bAjcykbABbiYJVF0gfhzUcYAu6+qjBdNGjstXktiSwz9D4kp+qk/Y34dZ0ue73o
	JBO7qCd9CYDMgCBEUdU9x8z28bQAePHF0jxD/JZ51+Qhz3OS/4tUFsC4QaU9TXjQMEV0hc6IhZU
	UbZ7VttMW2gQQ/CFU2ryHAuLt7Nvj5GF47WudU4rCyY0IPhfhgL78FqrfDYeWG2nIQ==
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b93b:93cc with SMTP id 98e67ed59e1d1-3bbbb7bf457mr17775420a91.32.1798538014631;
        Tue, 29 Dec 2026 01:53:34 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm22208048a91.0.2026.12.29.01.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:34 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: safexcel - disable ring IRQs before destroying workqueues
Date: Tue, 29 Dec 2026 17:53:30 +0800
Message-ID: <20261229095330.2923135-1-0xbeac@gmail.com>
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
onto priv->ring[ring].workqueue (and safexcel_handle_inv_result() can
also queue onto any other ring's workqueue via safexcel_select_ring()).
Because the IRQs are devm-managed, they remain active until after the
remove callback returns.

safexcel_remove() resets the ring base addresses, disables clocks, and
destroys the ring workqueues without disabling or synchronizing the ring
IRQs first, allowing an active ring IRQ thread to queue work onto a
freed workqueue:

  BUG: KASAN: slab-use-after-free in __queue_work
  queue_work_on
  safexcel_irq_ring_thread
  irq_thread_fn

safexcel_pci_remove() likewise destroys the ring workqueues without
disabling ring IRQs or clearing their affinity hints.

Add a two-pass safexcel_cleanup_rings() helper that first disables all
ring IRQs and clears their affinity hints across all rings before
cancelling pending dequeue work and destroying the ring workqueues,
closing both the same-ring and cross-ring UAF windows. Reset the
hardware rings (also disabling the DFE/DSE ring threads and ring AIC
interrupts) only after all ring workqueues have been torn down and
before disabling clocks, so drained or running dequeue work cannot
trigger DMA against zeroed ring base addresses. Use the same teardown
helper in safexcel_probe_generic()'s error paths.

The issue was found with an experimental static analysis tool we are
developing, confirmed by manual code review, and reproduced under KASAN
in QEMU with mocked hardware registers.

Fixes: 1b44c5a60c13 ("crypto: inside-secure - add SafeXcel EIP197 crypto engine driver")
Fixes: 625f269a5a7a ("crypto: inside-secure - add support for PCI based FPGA development board")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split ring teardown into a two-loop safexcel_cleanup_rings() helper so
  all ring IRQs are disabled and synchronized before any ring workqueue
  is destroyed, preventing cross-ring queue_work() UAF via
  safexcel_handle_inv_result() -> safexcel_select_ring().
- Cancel pending dequeue work with cancel_work_sync() before
  destroy_workqueue() and call safexcel_hw_reset_rings() (also disabling
  DFE/DSE threads and ring AIC interrupts) only after all ring
  workqueues are destroyed and before disabling clocks, avoiding DMA to
  address 0 when ring base addresses are zeroed.
- Describe how the issue was found and verified.

v1: https://lore.kernel.org/r/20261229044835.2617900-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/crypto/inside-secure/safexcel.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with mocked MMIO, and
  verified 10/10 iterations pass cleanly with v2 applied. Not tested on
  physical EIP97/EIP197 hardware.

 drivers/crypto/inside-secure/safexcel.c | 63 ++++++++++++++++---------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/inside-secure/safexcel.c
index c8b559bf084f..4665b0c42e63 100644
--- a/drivers/crypto/inside-secure/safexcel.c
+++ b/drivers/crypto/inside-secure/safexcel.c
@@ -1381,6 +1381,27 @@ static void safexcel_init_register_offsets(struct safexcel_crypto_priv *priv)
 	}
 }
 
+static void safexcel_hw_reset_rings(struct safexcel_crypto_priv *priv);
+
+static void safexcel_cleanup_rings(struct safexcel_crypto_priv *priv)
+{
+	int i;
+
+	for (i = 0; i < priv->config.rings; i++) {
+		if (priv->ring[i].irq) {
+			disable_irq(priv->ring[i].irq);
+			irq_set_affinity_hint(priv->ring[i].irq, NULL);
+		}
+	}
+
+	for (i = 0; i < priv->config.rings; i++) {
+		if (priv->ring[i].workqueue) {
+			cancel_work_sync(&priv->ring[i].work_data.work);
+			destroy_workqueue(priv->ring[i].workqueue);
+		}
+	}
+}
+
 /*
  * Generic part of probe routine, shared by platform and PCI driver
  *
@@ -1685,33 +1706,42 @@ static int safexcel_probe_generic(void *pdev,
 	ret = safexcel_hw_init(priv);
 	if (ret) {
 		dev_err(dev, "HW init failed (%d)\n", ret);
-		goto err_cleanup_rings;
+		goto err_reset_rings;
 	}
 
 	ret = safexcel_register_algorithms(priv);
 	if (ret) {
 		dev_err(dev, "Failed to register algorithms (%d)\n", ret);
-		goto err_cleanup_rings;
+		goto err_reset_rings;
 	}
 
 	return 0;
 
-err_cleanup_rings:
-	for (i = 0; i < priv->config.rings; i++) {
-		if (priv->ring[i].irq)
-			irq_set_affinity_hint(priv->ring[i].irq, NULL);
-		if (priv->ring[i].workqueue)
-			destroy_workqueue(priv->ring[i].workqueue);
-	}
+err_reset_rings:
+	safexcel_cleanup_rings(priv);
+	safexcel_hw_reset_rings(priv);
+	return ret;
 
+err_cleanup_rings:
+	safexcel_cleanup_rings(priv);
 	return ret;
 }
 
 static void safexcel_hw_reset_rings(struct safexcel_crypto_priv *priv)
 {
-	int i;
+	int i, pe;
+
+	for (pe = 0; pe < priv->config.pes; pe++) {
+		/* Disable command and result descriptor ring threads */
+		writel(0, EIP197_HIA_DFE_THR(priv) + EIP197_HIA_DFE_THR_CTRL(pe));
+		writel(0, EIP197_HIA_DSE_THR(priv) + EIP197_HIA_DSE_THR_CTRL(pe));
+	}
 
 	for (i = 0; i < priv->config.rings; i++) {
+		/* Disable ring interrupts */
+		writel(GENMASK(31, 0),
+		       EIP197_HIA_AIC_R(priv) + EIP197_HIA_AIC_R_ENABLE_CLR(i));
+
 		/* clear any pending interrupt */
 		writel(GENMASK(5, 0), EIP197_HIA_CDR(priv, i) + EIP197_HIA_xDR_STAT);
 		writel(GENMASK(7, 0), EIP197_HIA_RDR(priv, i) + EIP197_HIA_xDR_STAT);
@@ -1798,18 +1828,13 @@ err_core_clk:
 static void safexcel_remove(struct platform_device *pdev)
 {
 	struct safexcel_crypto_priv *priv = platform_get_drvdata(pdev);
-	int i;
 
 	safexcel_unregister_algorithms(priv);
+	safexcel_cleanup_rings(priv);
 	safexcel_hw_reset_rings(priv);
 
 	clk_disable_unprepare(priv->reg_clk);
 	clk_disable_unprepare(priv->clk);
-
-	for (i = 0; i < priv->config.rings; i++) {
-		irq_set_affinity_hint(priv->ring[i].irq, NULL);
-		destroy_workqueue(priv->ring[i].workqueue);
-	}
 }
 
 static const struct safexcel_priv_data eip97ies_mrvl_data = {
@@ -1966,13 +1991,9 @@ static int safexcel_pci_probe(struct pci_dev *pdev,
 static void safexcel_pci_remove(struct pci_dev *pdev)
 {
 	struct safexcel_crypto_priv *priv = pci_get_drvdata(pdev);
-	int i;
 
 	safexcel_unregister_algorithms(priv);
-
-	for (i = 0; i < priv->config.rings; i++)
-		destroy_workqueue(priv->ring[i].workqueue);
-
+	safexcel_cleanup_rings(priv);
 	safexcel_hw_reset_rings(priv);
 }
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

