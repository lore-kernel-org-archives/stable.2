Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906353;
	b=oGqMAvqhIIA/DhgdyYxeXpaG5h+dUy4e6C95Zd4mTM/lhPmOmjvbdCXV6iWxZcKAw/RE
	 Xrvdt+O/5zzT143ZV8Ze/XCRNjQ0sstWmWJS4agjJwGLfSmcfdUW5PBVmx5x7lAcVeDCg
	 OVXqZfQbFMuyeXxjhENRPH0ZBS8CLYrvxrAgHutIlE1BMxLb8OQcMysy1YrtTjvp2smOy
	 p0II8haGpDhF3r9yPkOiXCqdH0IO4mQbC/XtnaLcMaLOe+dQG9hRFlRShqVBQCIyS+SRB
	 Wa4QH1oJvm500enamhZBLs18pNtCl6O9Yx57hWo2Rmy5d4oWskw9nDCAWASKEllGIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=grLBoC04wm7GCS+iqvBteOzfTxU+dnBll6/KvSlkwxc=;
	b=j6M+66heQRl5tRopRlQ7jt1VDO3lz+xJdsElRsRxF6XQkOMuV35JGZG0kz0b5eDYg4to
	 hQejgz+ysWhiHEXD9mAhiL51fNgu7481UdlsaSHWv/N/B+uAM8Ui/VIq/THe5PP+jN/+N
	 2x/+dZLpDO4bJ4lGklCe/P2cF474nn7q1CZBjMA9rucfwHLK/zCA0U0FabUd8T27kNlfz
	 9dla5jLdU2P1pxMxDzkWXLh9bI4/2S9yn57Y2TylGJLWiArz5xDYt87WS4H2i1ApCQNZx
	 zSA2jVgKWycwBz3Pa5AFv5eLDVTmRhvdcb91NaAR4LBSWHvnd45k7vg8fqrKY//zOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsUCzNoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C89606A31D;
	Thu, 10 Dec 2026 12:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsUCzNoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620291F00A10;
	Thu, 10 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906352;
	bh=grLBoC04wm7GCS+iqvBteOzfTxU+dnBll6/KvSlkwxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZsUCzNoW0LIazrJioaK6RyU8gmPI4oNnvVLnLCS5uMYyy9NMn7ZAHorr3MthiNhgo
	 XEwlYodZXZCjWKOYuyZsHbtkQV/+0afb+Hs0AtX62sjdvpBabOaJA3zwKzpRLCYhDp
	 m5u4pd5zvwSFXUEzjavRFEM/Xdpj2N0ILOdHkXSBQfPxTNi+Mi+M7j6LqZWJFv4dAf
	 C9OQB3O9d7FJDfC2cnZJACA/2p3Q0m+Pu9nhXRNZdLXSMm+Ps+tZfRCYcRaY5TfvTG
	 dXdsLGgmaUPsuzAguG+k4+DTVRXpDDYvqq8xKMxAyTQZO0eMxyx0tESWHrJQSz2iWX
	 lxEH0iE+YDMRw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dinh Nguyen <dinguyen@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Thor Thayer <tthayer@opensource.altera.com>,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 4/5] EDAC/altera: Tear down SDMMC Port B via devm action on Port A failure
Date: Thu, 10 Dec 2026 12:37:49 +0000
Message-ID: <20261210123827.2271330-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210123827.2271330-1-lee@kernel.org>
References: <20261210123827.2271330-1-lee@kernel.org>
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

altr_portb_setup() merges its devres group into the parent
altr_edac_a10_device_add() group upon success.  If Port A subsequently
fails setup, devres_release_group() unmaps the shared MMIO region and
frees Port B's IRQs while Port B remains registered in the EDAC core and
on a10_ecc_devices with a dangling MMIO pointer and debugfs entry.

Register altr_portb_release() as a devm action before requesting Port
B's IRQs so LIFO unwinding frees the IRQs first and then tears down
Port B cleanly, and clear drvdata->debugfs_dir when debugfs file
creation fails.

Fixes: 911049845d70 ("EDAC, altera: Add Arria10 SD-MMC EDAC support")
Closes: https://sashiko.dev/#/bug/linux-3271f5ea-6513-4efd-914c-ec6181856fe6
Cc: stable@vger.kernel.org
Acked-by: Dinh Nguyen <dinguyen@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Acked-by tag from Dinh Nguyen
 drivers/edac/altera_edac.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/altera_edac.c b/drivers/edac/altera_edac.c
index bb95dab847b3..f39f0249867e 100644
--- a/drivers/edac/altera_edac.c
+++ b/drivers/edac/altera_edac.c
@@ -672,8 +672,10 @@ static void altr_create_edacdev_dbgfs(struct edac_device_ctl_info *edac_dci,
 
 	if (!edac_debugfs_create_file("altr_trigger", S_IWUSR,
 				      drvdata->debugfs_dir, edac_dci,
-				      priv->inject_fops))
+				      priv->inject_fops)) {
 		debugfs_remove_recursive(drvdata->debugfs_dir);
+		drvdata->debugfs_dir = NULL;
+	}
 }
 
 static const struct of_device_id altr_edac_device_of_match[] = {
@@ -1480,6 +1482,17 @@ static const struct edac_device_prv_data a10_qspiecc_data = {
 
 #ifdef CONFIG_EDAC_ALTERA_SDMMC
 
+static void altr_portb_release(void *data)
+{
+	struct edac_device_ctl_info *dci = data;
+	struct altr_edac_device_dev *altdev = dci->pvt_info;
+
+	list_del_init(&altdev->next);
+	edac_debugfs_remove_recursive(altdev->debugfs_dir);
+	edac_device_del_device(dci->dev);
+	edac_device_free_ctl_info(dci);
+}
+
 static const struct edac_device_prv_data a10_sdmmceccb_data;
 static int altr_portb_setup(struct altr_edac_device_dev *device)
 {
@@ -1516,6 +1529,9 @@ static int altr_portb_setup(struct altr_edac_device_dev *device)
 	/* Initialize the PortB EDAC device structure from PortA structure */
 	altdev = dci->pvt_info;
 	*altdev = *device;
+	INIT_LIST_HEAD(&altdev->next);
+	altdev->debugfs_dir = NULL;
+	dci->dev = &altdev->ddev;
 
 	if (!devres_open_group(device->edac->dev, altr_portb_setup, GFP_KERNEL)) {
 		edac_device_free_ctl_info(dci);
@@ -1523,12 +1539,18 @@ static int altr_portb_setup(struct altr_edac_device_dev *device)
 		return -ENOMEM;
 	}
 
+	rc = devm_add_action_or_reset(device->edac->dev, altr_portb_release, dci);
+	if (rc) {
+		devres_release_group(device->edac->dev, altr_portb_setup);
+		of_node_put(np);
+		return rc;
+	}
+
 	/* Update PortB specific values */
 	altdev->edac_dev_name = ecc_name;
 	altdev->edac_idx = edac_idx;
 	altdev->edac_dev = dci;
 	altdev->data = prv;
-	dci->dev = &altdev->ddev;
 	dci->ctl_name = "Altera ECC Manager";
 	dci->mod_name = ecc_name;
 	dci->dev_name = ecc_name;
@@ -1598,12 +1620,10 @@ static int altr_portb_setup(struct altr_edac_device_dev *device)
 
 err_release_group_1:
 	/*
-	 * Release the devres group first so the managed IRQs are
-	 * unregistered before dci (which contains the IRQ handler's
-	 * data via dci->pvt_info) is freed, avoiding a use-after-free.
+	 * Release the devres group so the managed IRQs are unregistered
+	 * in LIFO order before altr_portb_release() frees dci.
 	 */
 	devres_release_group(device->edac->dev, altr_portb_setup);
-	edac_device_free_ctl_info(dci);
 	of_node_put(np);
 	edac_printk(KERN_ERR, EDAC_DEVICE,
 		    "%s:Error setting up EDAC device: %d\n", ecc_name, rc);
-- 
2.56.1.987.g2ec0ab4260-goog

