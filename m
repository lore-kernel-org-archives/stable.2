Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177866;
	b=kqanOhe8F2xw5keOZrqCuArRFmqBPEL8FQbill8PaVzK3uW1AcZma/JblIXnuHOf1Ijl
	 IZOXdqo7X21/YP+HmwK70HtLEjfVIa0+B+bFPoZij87lLMbGSJjI2BYBTcVz2sgHdDuFk
	 eMUbYjJKlAMv9JFd2WTT/KLgCAnkS7FZtetvSk57SLjAmBUsb+Uo3ANGetbpoReYUIrGI
	 9GEQyfNLoCH7r12h0VMZt79a2oH9fhkyEbaiNj0LfZRLM2x7WUJEHap4c/FpyDqyIP5Cc
	 PZZheXCtiWqU7Gr6RkLOuZDe+p2dpjH3nymy8nhSTOngNXtRKOsXtSpdhwIG7OqUa9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KMMAg6giTgk0DhhJHhR7BQ00xD8oB9QNJiOoWZYYzZE=;
	b=zLouD1SySGQow7BgX5ZV9/Gs41cMl/5jGXhfP01FGqUX/BhFkYUXbSkJQz7n88Np7BLw
	 EdAPF5okcVDmtez7R6V1VeZLStaXKW3pK8zxtIXMoaYdTXa4x5xRM/z8Hq8CGSCE/Q8dZ
	 0WdzTtvinVjQLdG67kP1LJzP0TADXgShATY1mSK6KMCcmhcDaxlJg2Tp7rO7gdb1CSf4Z
	 VXT05lBx1aOQtAwpGkOAWZERNf2cAyccQa43oPMMN5y6fXnHcPE7RIljdvHTw8Coj3BwZ
	 q8CklueoD0UK6lbFAPI9sa5cc7jEOGMaEfNc83SdWOuTJC4xcA7Exiq+4fc20xngIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofkT7hmu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D3F606A329;
	Sun, 13 Dec 2026 16:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofkT7hmu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AA761F01563;
	Sun, 13 Dec 2026 16:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177865;
	bh=KMMAg6giTgk0DhhJHhR7BQ00xD8oB9QNJiOoWZYYzZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ofkT7hmuBq2PJky8n0uQepF5RYEzS7qj3nC975+Tqe61aOsYvCg26Iav2ACYrpaLB
	 MDtzS4oCWPSu6G9+O9spqWm//YA2NJPd1BYO2NXs+mc9D7hhqeg7cyn+gYxNAVrjJy
	 OHs4oXh8hF08RN4324urXruC+9WanhhrvRK3V3c0sGMxhHj9NrQRxE0bNFlugtJ8KN
	 lsfs8jtZmURtkzH2e3G1/EJbAdS9RCrS9rNIxpJKqWzECdUPUuo5x51UWeTew7eG5F
	 BJoFMtHhUKdz349qLyKkmhOM0/vG/qPXG+6Ot8fqDmwCkrUGg5T098D++7SNk8bMcT
	 oR2FCbf5YjxwA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
Date: Sun, 13 Dec 2026 16:01:18 +0000
Message-ID: <20261213160241.3094679-9-lee@kernel.org>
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

mhu_db_probe() registers the mailbox controller via
devm_mbox_controller_register() before populating mhu->mlink[].irq,
rx_reg, and tx_reg.  A client binding immediately after controller
registration can therefore dereference NULL rx_reg or tx_reg pointers
in mhu_db_startup() or mhu_db_send_data().

Populate mhu->mlink[].irq, rx_reg, and tx_reg before calling
devm_mbox_controller_register(), while keeping
devm_request_threaded_irq() after registration so devres continues to
free all IRQs before unregistering the controller on unbind or probe
failure.

Fixes: 7002ca237b21 ("mailbox: arm_mhu: Add ARM MHU doorbell driver")
Closes: https://sashiko.dev/#/bug/linux-2f1b809f-5c0c-4cd3-b99e-53265de37a3f
Cc: stable@vger.kernel.org
Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/arm_mhu_db.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/mailbox/arm_mhu_db.c b/drivers/mailbox/arm_mhu_db.c
index 70eae842fadb..fb847c66d1e8 100644
--- a/drivers/mailbox/arm_mhu_db.c
+++ b/drivers/mailbox/arm_mhu_db.c
@@ -297,12 +297,6 @@ static int mhu_db_probe(struct amba_device *adev, const struct amba_id *id)
 
 	mhu->mbox.ops = &mhu_db_ops;
 
-	err = devm_mbox_controller_register(dev, &mhu->mbox);
-	if (err) {
-		dev_err(dev, "Failed to register mailboxes %d\n", err);
-		return err;
-	}
-
 	for (i = 0; i < MHU_CHANS; i++) {
 		int irq = mhu->mlink[i].irq = adev->irq[i];
 
@@ -313,6 +307,19 @@ static int mhu_db_probe(struct amba_device *adev, const struct amba_id *id)
 
 		mhu->mlink[i].rx_reg = mhu->base + mhu_reg[i];
 		mhu->mlink[i].tx_reg = mhu->mlink[i].rx_reg + TX_REG_OFFSET;
+	}
+
+	err = devm_mbox_controller_register(dev, &mhu->mbox);
+	if (err) {
+		dev_err(dev, "Failed to register mailboxes %d\n", err);
+		return err;
+	}
+
+	for (i = 0; i < MHU_CHANS; i++) {
+		int irq = mhu->mlink[i].irq;
+
+		if (irq <= 0)
+			continue;
 
 		err = devm_request_threaded_irq(dev, irq, NULL,
 						mhu_db_mbox_rx_handler,
-- 
2.56.1.987.g2ec0ab4260-goog

