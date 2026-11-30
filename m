Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079393;
	b=psQq3a+LKbr/5sB58E55dOX5IES4ilXfjA1gMfs3O+LkHy/6QO/6EiYKrd3JvPzQX69q
	 nYxtx6vq1XF+x/j+veR/KWaPWKY54qcELFzn+ZPQI1bflWYtpeWW2mwFl82K3X2B9MHfV
	 7Utb2OTGl6baAHpjGoJVXrRLvsiB1oWqXQPVZJIAp2U5D63URmKUwr5j0BtQF8NtKAd+5
	 HAHatX7vXpgmBwi+XMIJckE3KaO7+kuHNZQ+zHQkjFbglZXF+MC2zdks2b/U8bSq1OM39
	 qmWuiFtjZbnGJgDKH8yT6RfdOAvAj9PXtNPxUoQeegltree/gZc4MoK3IONVETggqjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079393;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iGOizQV1G3Eb6M8fcWMOJKYweXDfYdMw00kfjlbMFJE=;
	b=A6hoI9pMz3sqFc4kEXxxvt/bq1xWhP3jotszQvxkmFWoX/yAYG9YMXas2vsHXEWAMZK4
	 QCO/ryAKMPr/wPH6IzjASz/ujOlgZALE//dvFZsEqLGNhcFpvXj/qbJATl2++YV8cjqDr
	 irmElO5KlCYYDfeAkkfUj9SOGoU2HLrMip0LFN177vVKlgCz0P9fTdnV0P9+ykBRiMJs9
	 S/0KVEa9BuphgtzX5NLJ9nbcLSOhiZ9qgs85uIwOOmCc3CHOso1vd8Dq0MJJBs0j6Exs+
	 KhZ+sUAwsD1ijU0k2wVqSxpPQqwt9EaIX5p5/PiuRYJ6Hd+A2wZPzf5+IpadG+td5yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNTJtsJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04D1606A31A;
	Mon, 30 Nov 2026 22:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNTJtsJl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079393;
	b=JthLCcsu6kIzp2i577DsvreaEO9IHXzDLcqZvfNlJuLW1u+4MyV98a8VbAmFk9oyh7SW
	 OHvFP9haVxdxVl7GYKLQerPmofr8JA2aWMNBckaSwN/p3xLvFHrTv9qZkXC2BM+rp/K3U
	 F80cdOxhNyDyJ3QdQc52ILyI2xwF4ocBqSNWsWmPjR87h5IFK0FWfMDCJ0ov8upXTP8zD
	 T6QSAOPQEtOY7HuKWOGTTUXbcZTV29kAqMf/oZENzaIyCbbHbk0imt1waBe6vaiPscTEx
	 YuQc519Oyp/4Om1Zi52Fm1/XE+KKIjvNGCC0IuBojBMcehtKGFJ4+As6WrM7mOZrKxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079393;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iGOizQV1G3Eb6M8fcWMOJKYweXDfYdMw00kfjlbMFJE=;
	b=efa5Dw6uPX9u7xSD15zvdxpKCWXiU0X1ohu26NsdyOVsZFpkHP8TPAyU2JuYyy8B4ZJf
	 cCrm7VvfiVSjxMpIKgjp2McZFdMEdrecDx6dV9B+vTIvFF7bvHNy00rC0RFFDeCAO647E
	 llmIWlgl//gwTTiGVXmiGL1AufqHur69NOWS5cXZpry9MXkRRFrDZc//mw0Q7hYZLElj2
	 sqCd7R+XVapreLTh27XESESzr0vNBaSTF4Ubuty8fZfN7b1gMBe8b2C1/rLqhAju7LGxS
	 u+lqdtQrYkss2wCsGHXvzsPCQagMPpTHWxaDNyqdgdxGsxRGuKI8mN3LbDMQ5gGJLmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7059F1F00897;
	Mon, 30 Nov 2026 22:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079393;
	bh=iGOizQV1G3Eb6M8fcWMOJKYweXDfYdMw00kfjlbMFJE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KNTJtsJlNvum31EYFxB3+wdofBHO4yLgT3nxOXdJ20brx0Xh3/Qp4zt3WX8sPrh88
	 dVOyIHDQRYqUc0g07LSv0hhLjMC5OZCX51r7gfgGJVSdrOzE30XAdWyZrC1S8l0LkO
	 OHqW1sD0BUVYpsJWLstmtgW/9SP8ZE82qv4TSjJ7RfnCik/Xy2GvXDbx/bw0/SoPXN
	 kjEZXKTI8wiD+GBg21293lXoJw9eLuUtqoL5S29y35Q419DqPdUj29Z1SJ4BLZbdhb
	 FtMJ+weaDubjxF7zOcgiHl2SxakXKWNsJbAzjj2N0GOQci1vy3BB3ie63jyHTDr0Ne
	 AH6EHtihV70pA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F20B84EAAB;
	Mon, 30 Nov 2026 22:56:25 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:56:23 +0400
Subject: [PATCH wireless-next] wifi: brcmfmac: pcie: Do not leak Apple
 board type strings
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
Message-Id: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBAFf4Xs2U1ojWD5FeMB2weuMYV0UUkI/
 26B42Qms5AiCZSaYqGEr6gMMYM5FeSfbezBEjKTLW1ljHWsduRQndmjbK/hUru6c5TrMaGTeT/
 d6CcJb6hyxDzR/dD6ebzgp+1G6/oHEM1bh3oAAAA=
X-Change-ID: 20261129-s2p-d63-ce0a8d5797f9
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Hector Martin <marcan@marcan.st>, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Kalle Valo <kvalo@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, stable@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079385; l=5855;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=a61mBRDVbuZUzO0EwZmRkYJXKkVUSFttXifrgUxoJ6Y=;
 b=9ukGLRciNcbcexLdSq0MkxXNug0GrJ1jR5+N54D+Wb+vjxT+YMCe88X8KfMC6JHlPBy8qNTWg
 l3VvBLqaOfSBKxGZqJrfnNeq+tW1zjXj/x+zvc+tAdZRHOLeYxrSXie
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

brcmf_pcie_prepare_fw_request() builds the Apple board type strings with
devm_kasprintf() on the PCI device. The function runs at probe, on every
bus reset (firmware crash recovery or a write to the debugfs "reset"
file) and on every resume that has to re-probe the chip.
Each call adds up to five more strings to the devres list of the PCI
device, and they are only freed when the driver is unbound.

The strings only depend on the board settings, which come from DT,
ACPI or DMI, and on the OTP data, so build them once with kasprintf(),
keep them in brcmf_pciedev_info, and free them together with it.

Fixes: 6bad3eeab6d3 ("wifi: brcmfmac: pcie: Perform firmware selection for Apple platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 .../wireless/broadcom/brcm80211/brcmfmac/pcie.c    | 92 ++++++++++++++--------
 1 file changed, 60 insertions(+), 32 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c9925c..faeecdc7c72f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -373,6 +373,8 @@ struct brcmf_pciedev_info {
 			  u16 value);
 	struct brcmf_mp_device *settings;
 	struct brcmf_otp_params otp;
+	char *board_types[5];
+	unsigned int n_board_types;
 	bool fwseed;
 	char sig_name[BRCMF_FW_NAME_LEN];
 	u32 fw_size;
@@ -2627,6 +2629,53 @@ fail:
 	device_release_driver(dev);
 }
 
+static void brcmf_pcie_free_board_types(struct brcmf_pciedev_info *devinfo)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(devinfo->board_types); i++) {
+		kfree(devinfo->board_types[i]);
+		devinfo->board_types[i] = NULL;
+	}
+	devinfo->n_board_types = 0;
+}
+
+static int brcmf_pcie_alloc_board_types(struct brcmf_pciedev_info *devinfo)
+{
+	const struct brcmf_otp_params *otp = &devinfo->otp;
+	const char *board_type = devinfo->settings->board_type;
+	const char *antenna_sku = devinfo->settings->antenna_sku;
+	char **bt = devinfo->board_types;
+	int i, n = 0;
+
+	/* Example: apple,shikoku-RASP-m-6.11-X3 */
+	if (antenna_sku)
+		bt[n++] = kasprintf(GFP_KERNEL, "%s-%s-%s-%s-%s", board_type,
+				    otp->module, otp->vendor, otp->version,
+				    antenna_sku);
+	else
+		brcmf_dbg(PCIE, "Antenna SKU not found\n");
+	bt[n++] = kasprintf(GFP_KERNEL, "%s-%s-%s-%s", board_type,
+			    otp->module, otp->vendor, otp->version);
+	bt[n++] = kasprintf(GFP_KERNEL, "%s-%s-%s", board_type,
+			    otp->module, otp->vendor);
+	bt[n++] = kasprintf(GFP_KERNEL, "%s-%s", board_type, otp->module);
+	if (antenna_sku)
+		bt[n++] = kasprintf(GFP_KERNEL, "%s-%s", board_type,
+				    antenna_sku);
+
+	for (i = 0; i < n; i++) {
+		if (!bt[i]) {
+			brcmf_pcie_free_board_types(devinfo);
+			return -ENOMEM;
+		}
+	}
+
+	devinfo->n_board_types = n;
+
+	return 0;
+}
+
 static struct brcmf_fw_request *
 brcmf_pcie_prepare_fw_request(struct brcmf_pciedev_info *devinfo)
 {
@@ -2677,44 +2726,21 @@ brcmf_pcie_prepare_fw_request(struct brcmf_pciedev_info *devinfo)
 	     (devinfo->ci->chip == BRCM_CC_4364_CHIP_ID &&
 	      devinfo->ci->chiprev == 3)) &&
 	    devinfo->otp.valid) {
-		const struct brcmf_otp_params *otp = &devinfo->otp;
-		struct device *dev = &devinfo->pdev->dev;
 		const char **bt = fwreq->board_types;
-		int i = 0;
-		int j;
+		int i;
 
 		brcmf_dbg(PCIE, "Apple board: %s\n",
 			  devinfo->settings->board_type);
 
-		/* Example: apple,shikoku-RASP-m-6.11-X3 */
-		if (devinfo->settings->antenna_sku)
-			bt[i++] = devm_kasprintf(dev, GFP_KERNEL, "%s-%s-%s-%s-%s",
-						 devinfo->settings->board_type,
-						 otp->module, otp->vendor, otp->version,
-						 devinfo->settings->antenna_sku);
-		else
-			brcmf_dbg(PCIE, "Antenna SKU not found\n");
-		bt[i++] = devm_kasprintf(dev, GFP_KERNEL, "%s-%s-%s-%s",
-					 devinfo->settings->board_type,
-					 otp->module, otp->vendor, otp->version);
-		bt[i++] = devm_kasprintf(dev, GFP_KERNEL, "%s-%s-%s",
-					 devinfo->settings->board_type,
-					 otp->module, otp->vendor);
-		bt[i++] = devm_kasprintf(dev, GFP_KERNEL, "%s-%s",
-					 devinfo->settings->board_type,
-					 otp->module);
-		if (devinfo->settings->antenna_sku)
-			bt[i++] = devm_kasprintf(dev, GFP_KERNEL, "%s-%s",
-						 devinfo->settings->board_type,
-						 devinfo->settings->antenna_sku);
-		bt[i++] = devinfo->settings->board_type;
-
-		for (j = 0; j < i - 1; j++) {
-			if (!bt[j]) {
-				kfree(fwreq);
-				return NULL;
-			}
+		if (!devinfo->n_board_types &&
+		    brcmf_pcie_alloc_board_types(devinfo)) {
+			kfree(fwreq);
+			return NULL;
 		}
+
+		for (i = 0; i < devinfo->n_board_types; i++)
+			bt[i] = devinfo->board_types[i];
+		bt[i] = devinfo->settings->board_type;
 	} else {
 		brcmf_dbg(PCIE, "Board: %s\n", devinfo->settings->board_type);
 		fwreq->board_types[0] = devinfo->settings->board_type;
@@ -2991,6 +3017,7 @@ fail:
 		brcmf_chip_detach(devinfo->ci);
 	if (devinfo->settings)
 		brcmf_release_module_param(devinfo->settings);
+	brcmf_pcie_free_board_types(devinfo);
 	kfree(pcie_bus_dev);
 	kfree(devinfo);
 	return ret;
@@ -3043,6 +3070,7 @@ brcmf_pcie_remove(struct pci_dev *pdev)
 	if (devinfo->settings)
 		brcmf_release_module_param(devinfo->settings);
 
+	brcmf_pcie_free_board_types(devinfo);
 	kfree(devinfo);
 	dev_set_drvdata(&pdev->dev, NULL);
 }

---
base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
change-id: 20261129-s2p-d63-ce0a8d5797f9

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


