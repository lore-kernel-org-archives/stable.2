Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180972;
	b=ayef7XhU0BmkNTKGSsPRdv90gwaEPezcxU/AquzhCh4c55j0YthNu+MXqQF9+yHsdCub
	 htP3uijhBESPXtZcGoB1ItLXFAStw/gw2bMUCsfOCJ9iLU1Izn5vXxciUHz+uiCycbcKa
	 7qqEYpq/93b2vHd05U92odCdje/DI6PaDKbEap4W2RRd1ikkXepWqUo7Cy6m4hPBgjmo1
	 wx5Wage4iIVMehD/pkisHxAVF/nXa9PPBNAps4FBqZIuUUWCfRDKc21Y8+eebeUDly1Yl
	 pQXmHeE43xs0obOlhNehnNrxHFcn+rpPdyRd1LNPCzk5PmFTXOcKxXpSWEfU6mYtuqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z/Y69M7jUFaZt+5CkOb8VnZHuJRvOtqCb2Mx32fLG2c=;
	b=x1FUwRBqkq35PHBqfNK5HamfINyfnziqiunJVkOVPXW1ODywyYKbM4w38z/lOj2o8pVx
	 OG9/FYY99OS3CYVMmdQECtvC9O6je3khX2q7sLaQqypBoOjafQjgNhG/putipSfbtbPNC
	 CmA5SLu0p3Z3rNXIWL/2LqCIcvnmBxHmOOxLxArNySV/e8U0eCv+IA2z0C/QHZsVZA9J+
	 S11AbahO8NEALzYQH66t3F2fjdgzCGkMQ9WH5db/UcCORMKszM3ZfylE65jOmW8igizOG
	 yrALbqmtWPQV2QFdS3ts6eu+ZSmZzcP0haOt0TyKYiXZUqghVksDaA40Z5MOm1tiwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5jxxNgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40680606A31D;
	Sun, 13 Dec 2026 16:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5jxxNgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717081F00936;
	Sun, 13 Dec 2026 16:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180972;
	bh=Z/Y69M7jUFaZt+5CkOb8VnZHuJRvOtqCb2Mx32fLG2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J5jxxNgOYz7n+O/bpXyPz7F3DMpKw8x1NqG1vQIVXtyDQGcp8i8PEM83DzbbxZgZk
	 Ci5vCRiqCXo6GcbkdAh1HvO1fjc0zGD16JVrMrGGlgeldPH1iB1e1yEgabD/Kvb4ve
	 eadhiAbh7usHRzlNLbsn1nj1oX7M8sBZj9j0G2iRYdc7+aJQxwe/JxgzzFKcCuln1p
	 45O/20Q1t5Veay/O75KYYT6sKxmZpaRrPNUxPK4pjVqa188X+13rP8IoFMYqeL6f3M
	 YvwhRHOWmM9q2CrPhoU2WeDWU30EdFibYVp1lpNWt+WWlFFMkTo6/NrikMLCR1NpSs
	 q9DxKVEDx3ZFw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Raju Rangoju <Raju.Rangoju@amd.com>,
	Philipp Stanner <pstanner@redhat.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3 2/9] dmaengine: ae4dma: Let the pending work exit before cancelling it
Date: Sun, 13 Dec 2026 16:54:42 +0000
Message-ID: <20261213165545.3432049-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213165545.3432049-1-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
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

ae4_pending_work() loops forever waiting for interrupts, so it never
returns once it has started running, which it does 100us after probe.
ae4_destroy_work() calls cancel_delayed_work_sync() on it, which waits
for the running work to finish and therefore blocks indefinitely,
hanging device removal and, once the work has started, the probe error
path in ae4_core_init().

Add a per-queue stop flag that ae4_destroy_work() sets, then wake the
queue's wait queue so that the work leaves its loop before it is
cancelled and its workqueue destroyed.

Fixes: 90a30e268d9b ("dmaengine: ae4dma: Add AMD ae4dma controller driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/dma/amd/ae4dma/ae4dma-dev.c | 8 ++++++++
 drivers/dma/amd/ae4dma/ae4dma.h     | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/dma/amd/ae4dma/ae4dma-dev.c b/drivers/dma/amd/ae4dma/ae4dma-dev.c
index 8de3bef41b58..be86188da16c 100644
--- a/drivers/dma/amd/ae4dma/ae4dma-dev.c
+++ b/drivers/dma/amd/ae4dma/ae4dma-dev.c
@@ -23,9 +23,13 @@ static void ae4_pending_work(struct work_struct *work)
 
 	for (;;) {
 		wait_event_interruptible(ae4cmd_q->q_w,
+					 READ_ONCE(ae4cmd_q->stop) ||
 					 ((atomic64_read(&ae4cmd_q->done_cnt)) <
 					   atomic64_read(&ae4cmd_q->intr_cnt)));
 
+		if (READ_ONCE(ae4cmd_q->stop))
+			break;
+
 		atomic64_inc(&ae4cmd_q->done_cnt);
 
 		mutex_lock(&ae4cmd_q->cmd_lock);
@@ -81,6 +85,10 @@ void ae4_destroy_work(struct ae4_device *ae4)
 		if (!ae4cmd_q->pws)
 			break;
 
+		/* Make ae4_pending_work() leave its loop so that it can be cancelled */
+		WRITE_ONCE(ae4cmd_q->stop, true);
+		wake_up(&ae4cmd_q->q_w);
+
 		cancel_delayed_work_sync(&ae4cmd_q->p_work);
 		destroy_workqueue(ae4cmd_q->pws);
 	}
diff --git a/drivers/dma/amd/ae4dma/ae4dma.h b/drivers/dma/amd/ae4dma/ae4dma.h
index 57f6048726bb..affb1d7d9d7d 100644
--- a/drivers/dma/amd/ae4dma/ae4dma.h
+++ b/drivers/dma/amd/ae4dma/ae4dma.h
@@ -60,6 +60,7 @@ struct ae4_cmd_queue {
 	u32 dridx;
 	u32 tail_wi;
 	u32 id;
+	bool stop;
 };
 
 union dwou {
-- 
2.56.1.987.g2ec0ab4260-goog

