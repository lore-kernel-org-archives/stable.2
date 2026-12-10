Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912510;
	b=jWowZ7pFvicOHoJ5bQ4YBnawj5ybA9Jv5JIMozhCNxBgMTacZ12NPgjMoGUOdZck7Iy0
	 pDkasIiApBX8bFvaPCSSgiIXqSAKU8vWtp4+I9QuY5kPppNtTQyILjl87wyouwUaRwrwk
	 kV/htdB20jZ3+i2lvylHqnYSqMHtnZxXsVxk4hiHWRoLbBc574btCxWVefRIGk0qcDpIo
	 emVhO0SW8Wd8pgh22rmBpFoaMm3CdJUUxcL0awwbf3UJ31qW2/OfyadseJAE6CqI1Th9H
	 P3o+fgNPgeNyjDoGD/SSP1PMTN0W+hNQeyuFcFidgF/FoHIykFT25fcn3LzaKynm03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lsoqeTBc46ZvlnX7Fr8/82bg82hkVSHLxx7DyTYL7AA=;
	b=vF59E34JjKbD8pQdtu9Bb7x5sVeV9zUxkCoSiNqtjQ+DskgQHF28O3JKHKilK0BXMI/n
	 1OQKQzoS6oethx4IXuHRABxiOaQhs5kXrZfhM3m/EmVfOx9v3GgwKb1FVV81Jq8tG4BI9
	 37rfUSqf8xMwHVqL9BLfGqwbLrKOrsTVyNujYGThzjz5XGzbCF29SD4XnNBWOV7Rp7rDS
	 qusXbljGenoRgkCLSHbvM8eKRgzYRSGs1fi4rrsjRBnE+wiXYPnXO0vw0c6KzTgjJW1bg
	 kq8AnxwYYB35AoAMdNzk1lRDnhuxRm26YTjvGQnsO+i7O58neIhLY01ISDPRh3Vmnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RleKfoW3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C87B606A325;
	Thu, 10 Dec 2026 14:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RleKfoW3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C39E1F00A13;
	Thu, 10 Dec 2026 14:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912510;
	bh=lsoqeTBc46ZvlnX7Fr8/82bg82hkVSHLxx7DyTYL7AA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RleKfoW38Ry9k+pe0AK25YKc3TK5smcIwXUnyCSaK3L8VkZ6VxBfOWOQInXNJlPEV
	 e6h5KG8rrXQr5xAHCZJqwdmSGMUcpPSYOsWxsjsfBJnD+6cVJuQcPXzjFzdaVLpLKB
	 m6uZVg7Vy4gcebyccxl6veSQZXA9b0+rni+LHAJsHd586VT9ZntPP4SKtPiiNnsjA4
	 GItkKsEwtEBaV1MGv9CSXioOkwtkIDmkbH2wa/ZX3/ALbyOFVaMvvVrrdZH+p+Y4K8
	 mjJQe4c6ngpXMTdPMFPr0VjMsv/VVtg/SvFY0y8oAvhc7F2r1DobQHYAvsk5qVQn2I
	 2XJ5Lr6JP7cJg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
Date: Thu, 10 Dec 2026 14:20:30 +0000
Message-ID: <20261210142101.2525555-9-lee@kernel.org>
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

v1 => v2:
 - Collect Reviewed-by tag from Sudeep Holla
 drivers/mailbox/arm_mhu_db.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/mailbox/arm_mhu_db.c b/drivers/mailbox/arm_mhu_db.c
index 9f1c7bcfdcb4..c825f4ec43cf 100644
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

