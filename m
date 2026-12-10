Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912489;
	b=RFIuuAAeLUSWrhkTzzui10P6/c5m3jiDVynFZMvfUkfiTzaiaaMxbe38Z+HO2210ADy0
	 /ZND2tQ4M2s8CWG7hFm/sdedjM4Gv67Cbmu4eAR/A9n/lBEdxI7RIrH6SfP9GdzN3EAkK
	 9lVeMRrNClB7mL5y0C1CaJQG99XcenDnbHifR8aYrO54uWnMqUFR4cpoBRa7BYG7vSIYw
	 UqJSvaNfGmfWr2rvq4RjLtmW23jUrlshzOMASrlL0k9k2JdFmmkEGNP/0F15j22VfuRlc
	 Q97kr1uXo/whCof1RKZs+DYadON7n61P44Eknkf65xa92C0FcGt8weNmuJvNb8gbX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u/mP/LV9vzjrSqJ+6IFscXnNZXfTPLTldbnfm3qvgT4=;
	b=2YzX0QIvggfmntN1YFpitUcY5lIdeVog87MfNIKNb2BPoGCnSO+yksi6/2U/DX3aWxHa
	 0BTMc7eAgYtKRfJpCFffhd3zesydk3V5EPEZm9HQzAF7L6bd499v9UwRg2pJa7cQc8gbm
	 7uL7zcyPsbCJKCuP7QwIi3OR+yvD/Yko6X/g6Ve/LT4s0YyCl1/gr7FuC/t8sf3zyVhd6
	 LKZHdSvaSR7C3BxvvH6lXpAkttKKuLcNAkzr/bs6pPQZv4fkCrrYGNxyqymAhyNUgk8Lz
	 zkUnQi63wHGu/cjvljcu/xFZ1fAjgKWQ8h+g1MEEpmYp47re6wwI+jKo7x1rfejWf+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YY50JIA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDF6606A31A;
	Thu, 10 Dec 2026 14:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YY50JIA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446A81F00AC7;
	Thu, 10 Dec 2026 14:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912489;
	bh=u/mP/LV9vzjrSqJ+6IFscXnNZXfTPLTldbnfm3qvgT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YY50JIA4qMTJ53TO5RrHIqiFKE2gUri+6LXJ2EYb4mm5rUeYWC57i/JIZjTN6Iw5H
	 yyx+b+eVXS7wuol4ntNr3IOMO8LXH63e3VADIfLdX1ou41OP62FzlTY73z444b2cR9
	 FsQxD9Gj/Vnc4MtzVVWu9LVnWH7aBSKuPrQRH+MRQxfLk0I175pWYdn8r7wmLzWvXV
	 P71xrIeS173BAPdoWhJwPTMuITtZd7/0BLI08UWsYWQa8QaUwnVW3gi2oZjABWe72a
	 eAzy4o40P+OudoGvzp1Sfh83sYhciKoZZi6RqBmtMj76Q5Hke95Zek17lF7slp3+fC
	 Esb4cHXR1QEQg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Pan Chuang <panchuang@vivo.com>,
	Rob Rice <rob.rice@broadcom.com>,
	Thierry Reding <treding@nvidia.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 4/9] mailbox: bcm-pdc: Unregister mailbox controller before destroying DMA pools
Date: Thu, 10 Dec 2026 14:20:26 +0000
Message-ID: <20261210142101.2525555-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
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

pdc_mb_init() registers the mailbox controller with
devm_mbox_controller_register(), whereas pdc_remove() manually destroys
pdcs->rx_buf_pool and pdcs->ring_pool.  Because devres teardown runs
after pdc_remove() returns, mbox_controller_unregister() invokes
pdc_shutdown() and pdc_ring_free() on already-destroyed DMA pools, and
concurrent sends in pdc_rx_list_init() can allocate from the destroyed
rx_buf_pool.

Register the mailbox controller with mbox_controller_register() and
explicitly call mbox_controller_unregister() in pdc_remove() after
disabling the hardware and before destroying the DMA pools.

Fixes: 6267ee6afae0 ("mailbox: bcm-pdc: Use device-managed registration API")
Closes: https://sashiko.dev/#/bug/linux-8e397ec0-b0b5-4a26-b226-828f8b4bad77
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mailbox/bcm-pdc-mailbox.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/bcm-pdc-mailbox.c b/drivers/mailbox/bcm-pdc-mailbox.c
index 6fcc4002ad4f..159c2ab17a9d 100644
--- a/drivers/mailbox/bcm-pdc-mailbox.c
+++ b/drivers/mailbox/bcm-pdc-mailbox.c
@@ -1450,7 +1450,7 @@ static int pdc_mb_init(struct pdc_state *pdcs)
 		mbc->chans[chan_index].con_priv = pdcs;
 
 	/* Register mailbox controller */
-	err = devm_mbox_controller_register(dev, mbc);
+	err = mbox_controller_register(mbc);
 	if (err) {
 		dev_crit(dev,
 			 "Failed to register PDC mailbox controller. Error %d.",
@@ -1609,6 +1609,8 @@ static void pdc_remove(struct platform_device *pdev)
 
 	pdc_hw_disable(pdcs);
 
+	mbox_controller_unregister(&pdcs->mbc);
+
 	dma_pool_destroy(pdcs->rx_buf_pool);
 	dma_pool_destroy(pdcs->ring_pool);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

