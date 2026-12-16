Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448228;
	b=EzQhWiLiv2vQR9eLEWGxAhUMqujLocAyGyQzuVQgUDryb5dhPONuXxCbnOafQpry+NMr
	 Du1FHvrDhtfdiW5ALLJtKlzU9VbdqHBENIVhkm5VfX+zo+MecupfPf3F5je4CNPZpwRPS
	 IihE2+fADY5r5bt4url2Sm2f+70orgGTVNyGiDc4oufrD3546opXoqk4h37geMHuJ0Rkj
	 IVCaFgxSLHPyzm6RlINLeshDMELzys4xzYyNUkte0sCYwtpFbbBRJ/b30b86qeMayweP1
	 e5iqgKOAzD5xu78zhaHB+FDLut9jBE+qUUJxPh+P2zdRjAwccMTZRJIeIBfb5YsbfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3a02zEyw3k6Te/yJgS+7PCslTkQBCQSubcGGpSKw7zQ=;
	b=EgJVHIHAp7k2+lwTUj7Js7n3/gKkhXcdBAgNMuNsU23bVh+I5Jq5kmbeU++pME3nOCtD
	 bTcFb4JHvwqoaq4n3WgfCs5mpygiKq8UonJhSler4EmZpG/prAr5ju4SakpMgqXLtd4Cd
	 p0e+RAqn3MkIupyEmxIpE76ExIXGvzm4B9/4tstSWFnvVglMwvymL+LSWz4L6ny0F171a
	 q6Tzx/mwNl4UefAVBCgGkfeqs/JuRobuThwyQivw2HybeND3k/oYNNheWZ0z7oGOA7yKk
	 ygWF0C4iNnwDtUiIW+BIilKqpzddoe8Ta5U3ybCDNz8o0T4ZWrYnSHGBVWCN+OytbhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwqtOBKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24B8606A332;
	Wed, 16 Dec 2026 19:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwqtOBKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9B21F01567;
	Wed, 16 Dec 2026 19:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448228;
	bh=3a02zEyw3k6Te/yJgS+7PCslTkQBCQSubcGGpSKw7zQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GwqtOBKkZSrnnLQ6FVKOBw3yNtBh8iVc5eRlnB1cWmXjynOE/8O1Innk2Tf+IZ/KF
	 BK8QrK7VMZCO6+iy1fS+cH+4MtmAgb1xGK2QgETlr+vfFq8+zBUtv708kjH5z3u5Iv
	 wzbjRcrkmBGoIsEwYd64WvcVNpLDpnjWg+Z7qciFdA0u2CPa+H0U412n+qe6cEeqim
	 IMQn5WmDjHNrYPjUV9utsbCl1PK6yX3YAdhHsSguKEE5D+zlBu8OqbN9fZoE/y0xeP
	 /a8GTwObdZKrh1BROnthTAgFKZ76pEov3hU+lagLARehZhB3EvD7pCj/7A5/K2pZfK
	 1NpMd3D+SEelA==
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
Subject: [PATCH v4 2/8] dmaengine: ae4dma: Let the pending work exit before cancelling it
Date: Wed, 16 Dec 2026 19:09:05 +0000
Message-ID: <20261216191002.2963792-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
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

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - New patch, so that ae4_destroy_work() can no longer hang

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
2.98.0.rc1.278.g4ba0cf19fe-goog

