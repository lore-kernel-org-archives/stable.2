Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671188;
	b=Kplum0KL2XgWjN9FIBQYZv9n2xrSV9C1eO0LxIw6koGdR/OB3anpxetk0oznyIXhxXtB
	 kSM72NJ6AacXfVGZX9tuVPwwWxkq/0jHmRtIMmSyHMbBukwe5Q2T/7yJTpy9bZNkLrnbg
	 ALOXC3pOJ6HF90W6n6CWYHVhVzqD7ntia8Qm2rPIX1Mq9VnMlWzKQzuJoyeKvDiVXXVvW
	 mcFRZMVUrfWUg6AKJ5oYvL6Z90pDILp1hdlFr90GRqkjm7q5G+YC2EZ6Ig53NaaFb72c7
	 sG+UzNHJQDVt8WCqtzhJyVIAiz/VnrdewQNuiFEg3NSRr0U/HwoyAU5t1svC0g+2TiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ClGxQQQwEB7xnm9gFUZGTo5AKqngJpTLJBsq5sqA97k=;
	b=mv+jbUmNWwjl1ftEDFKSCGMZvtzI33ICLbEt+EzF6MzwDGzzjAw1GbLGSpMgN+dPNJNG
	 VLqZQbBkmwNEfXJN87MYTQ0mCEFuBhbOSY8IxmW3EcuB39RQRCUkGoyYaLlwS4r0SLGiU
	 zykB5E8nh+MW9FsGBLmt8Ac241uMhqWR54d79c3FUHTGj00uTmSNqSvRbhAA7tiYer07a
	 0u3xJJTLHm9h+XE/eoWSuLD6oSnDs69tiTrbg/oHSX7TxJVDEWv4ffrZ037zcIWhOx5nd
	 I7lwkI7RTOdJOmAUE8UFznGkp/UIsZGcIIx2PIpCqAXGUKP2jmHH0vbmfWogJVnEI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HysjwBzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16E8606A31D;
	Mon,  7 Dec 2026 19:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HysjwBzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A101F00936;
	Mon,  7 Dec 2026 19:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671187;
	bh=ClGxQQQwEB7xnm9gFUZGTo5AKqngJpTLJBsq5sqA97k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HysjwBzZ+XmSpy/a7W9YdR4P9T8Im4t2Bj4D3slJueR4PRqf8FyDhQ+5J6w6l90S8
	 h8LdeLntO3bU3wCefh5i7/FcypIaPr0+HNty+RRzob7mWYH6rpo+ffPVZzPi3yNkbI
	 MJPh3sMJ1keRuPH2qn3/UgE8LWcwhYeY8exR/FvAUKIFiwV0BKjWiDO1aUQZvOM/zW
	 AKd5F2tPQCzMb/qJrGh+18dfBftgeZAAlcIVFCu5BmJOQsTXfn7UwJtEj+6TLiool1
	 mxhj0Flo6hEvPAcbIc3PJ5Wt6iAj64dTsbneeJNdkV3x9PgoVimwI1nH4qYNfjDZ9P
	 l0OJryWstr5Eg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dinh Nguyen <dinguyen@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Thor Thayer <tthayer@opensource.altera.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/14] EDAC/altera: Tear down SDMMC Port B via devm action on Port A failure
Date: Mon,  7 Dec 2026 19:17:18 +0000
Message-ID: <20261207191843.1919506-7-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/altera_edac.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/altera_edac.c b/drivers/edac/altera_edac.c
index 12175d0cbc43..0029e96cc623 100644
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
2.56.1.915.g69d5ec7298-goog

