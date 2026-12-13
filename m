Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177816;
	b=ZHTVzpgaI7hfgWG6HYshIRPzS+gTBVyh9T/ARhOzCTD3fFWI1QSxbRcKcPlRoYm+5XuS
	 b4gOb5xUGlx9ejhYJ68m50rf/fi+mvPihuF41/UAcCRpjEG/v3G5x7wVcOMPyReKYEhUt
	 UisZCtjpoN8Ih7tSbIeGt42dxXaMDS7Dl0H+qEHYTWhTyyuNNR6aAJ5U6b/wyH7WFzwXm
	 98jIXVU1Vz237peg4kSbHdFE4LKFATibdOrMPxr8c8YUvGfj3vW2RB5QiM/BmVQFjL1WW
	 B+lSiDYrm8OV4z4YAej2a7LQLV+AVmWh4+xKhBvV3b1JHTwiF74ZuHyuRZW02uGU75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZazxCUEzWpgeogFszHNkW5dkqOMWQBT5qTznZLMoyg4=;
	b=Qd+YO87eFRbLfjjBNj8gOtr2KcyjEIRPDGSasEt/aQKzkpyJI9osxoQafP5yUu+9aKYf
	 /1vmwRbKxoPpVKVQvo6IHhN5TCzhOBwEXfm+42VfeBXBY9gdbqhJCm2gM3JKgc7b5hm5a
	 hYlTwu06HvfhdqKtlNGoOmy6zKFUBGyrDsa6d8ctRokZCR5x+soOWIkOaKtShcUI0QMda
	 Lwhc6VLeGmorAAgayzB+7uAtQclt/S30n6Irowz+MAzTlBL9MLwJdqCgd3TUDbc3RTkmq
	 mDR5FNH1OVm+xusbLpvfl+HA2FLvVjnOJ3KG8wT/7xBgS+XgQLmx5kiFroRKW9Wo/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVDcJ3X6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB83606A31D;
	Sun, 13 Dec 2026 16:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVDcJ3X6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39BE1F00936;
	Sun, 13 Dec 2026 16:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177816;
	bh=ZazxCUEzWpgeogFszHNkW5dkqOMWQBT5qTznZLMoyg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dVDcJ3X6C1xsljr7tWVlZDVrouPnkmjEJE5ItGqmnDkdW23dKIH3RGwLJYJ0bCaU2
	 iEIjSr8ZD/6hQ+UqsJa/++BsCCcQCJQg45EsFhxfMQBPnRKNVxJlSxED5y0taNMbs7
	 Xy1c6HYptoDNt3GhlWBftgW0TBkoLxgTajY7FGwN9BNjmQeBfKDIrknqQ3GGrOGZ0p
	 HccvXyb5okmR/zeoKmCSNBl14UbP1JfsvCAvxNv+UzLQYZ3y01I/Gu5q4KrSS2pWUs
	 c/hzboG3bK3bkx/A7WNdsw6gzw5335d+fQl9U9a2e2zc1NxososcWkcpRMeHV1NZpw
	 pmvRplCnwzeUA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Rice <rob.rice@broadcom.com>,
	Thierry Reding <treding@nvidia.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 4/9] mailbox: bcm-pdc: Unregister mailbox controller before destroying DMA pools
Date: Sun, 13 Dec 2026 16:01:14 +0000
Message-ID: <20261213160241.3094679-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/bcm-pdc-mailbox.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/bcm-pdc-mailbox.c b/drivers/mailbox/bcm-pdc-mailbox.c
index 88f0d1a81385..814f7be3d8f2 100644
--- a/drivers/mailbox/bcm-pdc-mailbox.c
+++ b/drivers/mailbox/bcm-pdc-mailbox.c
@@ -1449,7 +1449,7 @@ static int pdc_mb_init(struct pdc_state *pdcs)
 		mbc->chans[chan_index].con_priv = pdcs;
 
 	/* Register mailbox controller */
-	err = devm_mbox_controller_register(dev, mbc);
+	err = mbox_controller_register(mbc);
 	if (err) {
 		dev_crit(dev,
 			 "Failed to register PDC mailbox controller. Error %d.",
@@ -1608,6 +1608,8 @@ static void pdc_remove(struct platform_device *pdev)
 
 	pdc_hw_disable(pdcs);
 
+	mbox_controller_unregister(&pdcs->mbc);
+
 	dma_pool_destroy(pdcs->rx_buf_pool);
 	dma_pool_destroy(pdcs->ring_pool);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

