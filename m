Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177878;
	b=w9YYj9ztsHvnuENkAOWP2CX75sVryW7J9Dkj8accuIYqQEQ6HxT5PNJUsi6dx22AY6op
	 i8pC7FAWxNb4tPJFTZ/6d5MGhZ+LQPQumfDdv+CRPITb/4ZJUtlHgWrKBTnAUMRw5Gxka
	 kGwdOxpXJc54zK7niPCzhu2pyMFRFgK94xOtYOTU5R21cFcfIlXuyiG5/7YDV7EX4i6Dk
	 BkpjPkmlPHutB1hMxFuIZ99oiyB0btv1hAYtrO9/JrJ7XA3ZPkZg13UIUklwQ7e0q5f39
	 0f9T9rLfr2FRY3y05r2UcLN2g69NoO6w5ui89ro1DJ19NgyzKq05CTB57R1TirE9I5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RBfnFJF01D092i2GivKwPnHktnuELObiff/6HZRBino=;
	b=cTQcOUiHyKFHidQf4ztNRqdF8FMTa0t1QMbzBL4+A5XCqexcrY3DwPV8xTGY7S2Q70+a
	 Hk/ZuQCeBFfMiL6V/tnIs++ghJrbkPx1U0Wgb45DiKjBlH0Z/u0UnirHN4v090MGogY0w
	 bctk2cT4OmYBY0sIh3HdX414QdeUm3XpE/ML9RoenpKyXGDtx97amJnNZIIGJ6MRT1ys6
	 76pREbMvKUzeTyomqwNEdPRRnhZpIm9gMbynBv7oYpGotQVu0SFPOcSqbCeNNR6a/rqas
	 o055BJ2CIPxDBDXK/Bhz8fGphRgNQisqx1Z0jMpVzJ9r42oCWwHkq/jidVrYj98K/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkglvbUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47FE606A32C;
	Sun, 13 Dec 2026 16:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkglvbUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273731F00936;
	Sun, 13 Dec 2026 16:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177878;
	bh=RBfnFJF01D092i2GivKwPnHktnuELObiff/6HZRBino=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YkglvbUFInCZ0cCXrLA89ez4W+0EGxHL/vBoYqB/b11/wVWYHC9vdH1ckADPoJgYY
	 oL7IrCOkO5b8QZIP6Emqz+NIe41VJO6WcxY/LILtm8/ZXEmyjvkHWGiXm0gdPU8VQc
	 BCGoH2rpLGazfaKmIqD6zXgYJ73RA1/4AauxpE24AyseqZ1ejsTtuY4YvTdtNKGv1N
	 uiq/qJfovlD4BHAfrzuC3WrbYWd0J8uDeYRl5IfnxU+nWvKygOkhV3rQW7sys3bPGK
	 edNDstPlPaHCEVaOnNAE/NrVWKKY8OQ53Bfu6t6CUTuGa4fCW38XyjUrNvfsD9/JbT
	 2XACzfdoiLUNQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Nishanth Menon <nm@ti.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
Date: Sun, 13 Dec 2026 16:01:19 +0000
Message-ID: <20261213160241.3094679-10-lee@kernel.org>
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

ti_msgmgr_send_data() returns int, yet on a queue error it executes
return false, which evaluates to 0.  The mailbox core therefore treats
the failed submission as successful, marks the message active, and
stalls the channel.

Return -EIO when ti_msgmgr_queue_is_error() reports a queue error.

Fixes: a2b79838b891 ("mailbox: ti-msgmgr: Add support for Secure Proxy")
Closes: https://sashiko.dev/#/bug/linux-3733bc16-e5d3-42b3-b348-59454a5c7caf
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/ti-msgmgr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mailbox/ti-msgmgr.c b/drivers/mailbox/ti-msgmgr.c
index f43e4e9adde4..ffd4aa7f35f1 100644
--- a/drivers/mailbox/ti-msgmgr.c
+++ b/drivers/mailbox/ti-msgmgr.c
@@ -408,7 +408,7 @@ static int ti_msgmgr_send_data(struct mbox_chan *chan, void *data)
 
 	if (ti_msgmgr_queue_is_error(desc, qinst)) {
 		dev_err(dev, "Error on channel %s\n", qinst->name);
-		return false;
+		return -EIO;
 	}
 
 	if (desc->max_message_size < message->len) {
-- 
2.56.1.987.g2ec0ab4260-goog

