Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286512;
	b=VP/ViMje+EB7RLiDoKNH3MLV10K7wxHM+RK7UQ+H7Q80CEe6tWo3wGBb3Eu3KMERPy8F
	 aru0uvqA8FS7tUnptBKwyn7nsX4lCO/wcekby+5BL0FwAQsGaNUTejFtvGEF51nfz8V5D
	 oPlqOix+NBCCOg2DtoM4Og23FoL1GFyuE22T8a86A/xVY4i/gyJXTRWpgU6WTC/i/kK5h
	 zBIs5uQRFW11ciZubj/3bIY2oHNM8QCsgW11lx7kN5oH2uHzNtqoEOOw5bmAW1mW9MRcO
	 W6UAkLaV4ik26hpLld247BCl5Z0DTeQe13dIr1auOCk8GbcJkvffJAw4SKVbYvVaQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OHHxTT/9Y1B1h+0FduedyiG8SGRCgh37xD+Uk3cWjVI=;
	b=ScI90n63VpOoulqmBX5j1N1mBKKrCKmEaYRdi5r7H2Hx8VTSVflN64m448n710V7VIyb
	 qZM0t+qC40GzYfU9YTveeoJF5Uap7wu2NW0QsCVJWnMw7nkx1UlHKr28zKwaZm8Ik5CwH
	 bvcUAQrONqVQlpalyn6yyZjWgh4HxgZTz+oGPPyGqCJbFI1az7+TfM2Aqy3HfaBgNNQuX
	 X9flotreAf+B2qfypDqALwPF9w14x032FwGQXO87ERq1uGL53y0IfcZhwI8fU6L2RzwLq
	 tBEHd4cD/Xw7VP8JjUOEUd9d4GRO6qYBdcxYICxgVsL3tGHgZpqJmsFYenkB9IBi+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUrnxMAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE01D606A336;
	Thu,  3 Dec 2026 08:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUrnxMAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9F51F00893;
	Thu,  3 Dec 2026 08:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286512;
	bh=OHHxTT/9Y1B1h+0FduedyiG8SGRCgh37xD+Uk3cWjVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fUrnxMAeOMsrDhUCmm4lP7muhaLTNoysvbvU8P3aXXRPXL3LPRup+40+8ok/SySkt
	 8736JRfk0EGQRR7i1JeDZYTCwLFcfqSdHGhW6ONNgCGyutvsgtBBTqVhGfKvHjfQrz
	 ba/UVRWnuhu7KbCbW5DYP9ju3wmzznLWbKz71JOBqHf7ORew4h4/TelsVWJm5GE8VL
	 qMHDysj331C2NMSCrK03Lqe9zbnlgdM2WCq94xBHA1xC/AcBmtHHctYwRSPw/bhVhR
	 5QKxSu2gm2x/mqkimQAzucFV2zVa+jQiUfpDZ1BZdVWsbfu1jx0GBZ9xdK5IL4BfXK
	 jI+xZMg9GuJQg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: [PATCH 09/10] mailbox: arm_mhu_db: Initialise channel registers before controller registration
Date: Thu,  3 Dec 2026 08:28:09 +0000
Message-ID: <248005d026eba0c9fae441bf8032588ba85dc2b6.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286447.git.lee@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>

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
2.56.1.911.g883d8bcb20-goog

