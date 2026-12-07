Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671181;
	b=rNQFk6MI0yoSqIOCEaXIoiy2mclrPuK2l+QqLh90NSO6zpiZpu87Hlj0GaGaC6MjwbsZ
	 XDgjMqqppWVOqO0sl5eG85BQexzOMQIwXa6l1TzGSO865H9GitVN2Tiv0rCA34/mk5ZWW
	 mhb8k5TgP2hZyBhDo1NzOlgkyV+4gqKn7YHRMoIto6DF7aX+sx8jzsn7AYsvkD0kdg9ig
	 a8z9VOTlPFTwf1XFu/49aOjs3JvrvpRDlBoa1eaowbRNd1kwvK5oH497JlnPkvWNveuer
	 N/xq/cHPQbmRjtxnVDqpMOSKHgA2UG6q7jf8gLRpnwE1+jm20XCMMueril0NKyjRM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s1qivjYAKX7XlF01Gm6jGwYi/ikyxxBA4tpnQZoS584=;
	b=L/bl3WC45thRawCZ2nSXkssNkHW9J3zCe/1eaRwVvMNFdcQZfFYtKvD4iwulvzdoPX2X
	 AuWHLrLMdUq2/N9yUCXUWUyeD8K8ld/Xb/0/f1Dj1IlDcUSh+o6ziZUBguJG+LX16xYYv
	 qldgemDOtqQBJVMEGknsyHLWotQDMj762L/cU452Z9Axns/yWIkAg7o0FcsEhZ5qjJwT/
	 +1u15t/MKSmGYMBII423t2wVPkPKEibj82+c8e+3yUtUxlK2oxKP8l9e4RtSeRzfIUbks
	 YKpFBkOvPDSLrpjYDe82ywFTugmFSfy7Rbw6t46+B2HBT0UOFzU1HLxGV/DxoBHLN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAdedcKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27147606A31D;
	Mon,  7 Dec 2026 19:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAdedcKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8935F1F00A04;
	Mon,  7 Dec 2026 19:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671180;
	bh=s1qivjYAKX7XlF01Gm6jGwYi/ikyxxBA4tpnQZoS584=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eAdedcKjSUVkGOlGEcallfxcoEertjUpRo9+R6ceKfh7tBheSNxGe/bBbDOeOX7yQ
	 +9GqCwbDOYtau+afB7HyHFxU3nghTggbJnAmIfKniEmXdODBguuVM1bEykcLgXTExc
	 I4oVtzTYc0abJo+qrKMwje1RfaNT9JhVuccKxT/VfPG6Xci3GW6axEw8ilZI+4UiGV
	 2Ps5PALhnhjEsqb3baBJ61hgpDuIGXgrcMJj4POH7kBCgJe/m2qHl4QdYdFO6b0L5e
	 WhoJoewRzAiRyHSMN2aelxlSplIoytyLI825wHdpUH/UpWcgct1t/3fJG5ndh9V1xp
	 LElMYMc+s1u6g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Sergey Temerkhanov <s.temerkhanov@gmail.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/14] EDAC/thunderx: Free threaded IRQs before freeing EDAC control structures
Date: Mon,  7 Dec 2026 19:17:17 +0000
Message-ID: <20261207191843.1919506-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

The ThunderX LMC, OCX, and L2C drivers allocate EDAC control structures
with non-devm edac_mc_alloc()/edac_device_alloc_ctl_info() and free them
manually in their probe error paths and .remove callbacks, while
registering threaded IRQs via devm_request_threaded_irq().  Because
devres tears down the IRQs only after .remove or failed .probe returns,
an in-flight or newly raised interrupt can dereference freed mci or
edac_dev structures.

Use request_threaded_irq() and explicitly call free_irq() before freeing
mci or edac_dev in all error and remove paths.

Fixes: 41003396f932 ("EDAC, thunderx: Add Cavium ThunderX EDAC driver")
Closes: https://sashiko.dev/#/bug/linux-d2520918-8709-47c1-81f4-63806e7c89ea
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/thunderx_edac.c | 60 +++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/drivers/edac/thunderx_edac.c b/drivers/edac/thunderx_edac.c
index dc08b2b7d2e6..19b432e68f34 100644
--- a/drivers/edac/thunderx_edac.c
+++ b/drivers/edac/thunderx_edac.c
@@ -730,10 +730,10 @@ static int thunderx_lmc_probe(struct pci_dev *pdev,
 		goto err_free;
 	}
 
-	ret = devm_request_threaded_irq(&pdev->dev, lmc->msix_ent.vector,
-					thunderx_lmc_err_isr,
-					thunderx_lmc_threaded_isr, 0,
-					"[EDAC] ThunderX LMC", mci);
+	ret = request_threaded_irq(lmc->msix_ent.vector,
+				   thunderx_lmc_err_isr,
+				   thunderx_lmc_threaded_isr, 0,
+				   "[EDAC] ThunderX LMC", mci);
 	if (ret)
 		goto err_free;
 
@@ -758,7 +758,7 @@ static int thunderx_lmc_probe(struct pci_dev *pdev,
 	if (!l2c_ioaddr) {
 		dev_err(&pdev->dev, "Cannot map L2C_CTL\n");
 		ret = -ENOMEM;
-		goto err_free;
+		goto err_free_irq;
 	}
 
 	lmc->l2c_alias = !(readq(l2c_ioaddr) & L2C_CTL_DISIDXALIAS);
@@ -768,7 +768,7 @@ static int thunderx_lmc_probe(struct pci_dev *pdev,
 	ret = edac_mc_add_mc(mci);
 	if (ret) {
 		dev_err(&pdev->dev, "Cannot add the MC: %d\n", ret);
-		goto err_free;
+		goto err_free_irq;
 	}
 
 	lmc_int = readq(lmc->regs + LMC_INT);
@@ -790,6 +790,8 @@ static int thunderx_lmc_probe(struct pci_dev *pdev,
 
 	return 0;
 
+err_free_irq:
+	free_irq(lmc->msix_ent.vector, mci);
 err_free:
 	pci_set_drvdata(pdev, NULL);
 	edac_mc_free(mci);
@@ -803,6 +805,7 @@ static void thunderx_lmc_remove(struct pci_dev *pdev)
 	struct thunderx_lmc *lmc = mci->pvt_info;
 
 	writeq(LMC_INT_ENA_ALL, lmc->regs + LMC_INT_ENA_W1C);
+	free_irq(lmc->msix_ent.vector, mci);
 
 	edac_mc_del_mc(&pdev->dev);
 	edac_mc_free(mci);
@@ -1395,18 +1398,17 @@ static int thunderx_ocx_probe(struct pci_dev *pdev,
 	}
 
 	for (i = 0; i < OCX_INTS; i++) {
-		ret = devm_request_threaded_irq(&pdev->dev,
-						ocx->msix_ent[i].vector,
-						(i == 3) ?
-						 thunderx_ocx_com_isr :
-						 thunderx_ocx_lnk_isr,
-						(i == 3) ?
-						 thunderx_ocx_com_threaded_isr :
-						 thunderx_ocx_lnk_threaded_isr,
-						0, "[EDAC] ThunderX OCX",
-						&ocx->msix_ent[i]);
+		ret = request_threaded_irq(ocx->msix_ent[i].vector,
+					   (i == 3) ?
+					    thunderx_ocx_com_isr :
+					    thunderx_ocx_lnk_isr,
+					   (i == 3) ?
+					    thunderx_ocx_com_threaded_isr :
+					    thunderx_ocx_lnk_threaded_isr,
+					   0, "[EDAC] ThunderX OCX",
+					   &ocx->msix_ent[i]);
 		if (ret)
-			goto err_free;
+			goto err_free_irqs;
 	}
 
 	edac_dev->dev = &pdev->dev;
@@ -1417,7 +1419,7 @@ static int thunderx_ocx_probe(struct pci_dev *pdev,
 	ret = edac_device_add_device(edac_dev);
 	if (ret) {
 		dev_err(&pdev->dev, "Cannot add EDAC device: %d\n", ret);
-		goto err_free;
+		goto err_free_irqs;
 	}
 
 	if (IS_ENABLED(CONFIG_EDAC_DEBUG)) {
@@ -1460,6 +1462,9 @@ static int thunderx_ocx_probe(struct pci_dev *pdev,
 	writeq(OCX_COM_INT_ENA_ALL, ocx->regs + OCX_COM_INT_ENA_W1S);
 
 	return 0;
+err_free_irqs:
+	while (i--)
+		free_irq(ocx->msix_ent[i].vector, &ocx->msix_ent[i]);
 err_free:
 	edac_device_free_ctl_info(edac_dev);
 
@@ -1479,6 +1484,9 @@ static void thunderx_ocx_remove(struct pci_dev *pdev)
 		       ocx->regs + OCX_COM_LINKX_INT_ENA_W1C(i));
 	}
 
+	for (i = 0; i < OCX_INTS; i++)
+		free_irq(ocx->msix_ent[i].vector, &ocx->msix_ent[i]);
+
 	edac_debugfs_remove_recursive(ocx->debugfs);
 
 	edac_device_del_device(&pdev->dev);
@@ -2030,11 +2038,11 @@ static int thunderx_l2c_probe(struct pci_dev *pdev,
 		goto err_free;
 	}
 
-	ret = devm_request_threaded_irq(&pdev->dev, l2c->msix_ent.vector,
-					thunderx_l2c_isr,
-					thunderx_l2c_threaded_isr,
-					0, "[EDAC] ThunderX L2C",
-					&l2c->msix_ent);
+	ret = request_threaded_irq(l2c->msix_ent.vector,
+				   thunderx_l2c_isr,
+				   thunderx_l2c_threaded_isr,
+				   0, "[EDAC] ThunderX L2C",
+				   &l2c->msix_ent);
 	if (ret)
 		goto err_free;
 
@@ -2046,7 +2054,7 @@ static int thunderx_l2c_probe(struct pci_dev *pdev,
 	ret = edac_device_add_device(edac_dev);
 	if (ret) {
 		dev_err(&pdev->dev, "Cannot add EDAC device: %d\n", ret);
-		goto err_free;
+		goto err_free_irq;
 	}
 
 	if (IS_ENABLED(CONFIG_EDAC_DEBUG)) {
@@ -2067,6 +2075,8 @@ static int thunderx_l2c_probe(struct pci_dev *pdev,
 
 	return 0;
 
+err_free_irq:
+	free_irq(l2c->msix_ent.vector, &l2c->msix_ent);
 err_free:
 	edac_device_free_ctl_info(edac_dev);
 
@@ -2090,6 +2100,8 @@ static void thunderx_l2c_remove(struct pci_dev *pdev)
 		break;
 	}
 
+	free_irq(l2c->msix_ent.vector, &l2c->msix_ent);
+
 	edac_debugfs_remove_recursive(l2c->debugfs);
 
 	edac_device_del_device(&pdev->dev);
-- 
2.56.1.915.g69d5ec7298-goog

