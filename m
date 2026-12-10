Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933266;
	b=ONl5OjYZaf4TGyqFzEIfX0FJgGT4J6sq79czrM/xAwqsUrKcmvPbGpERH8fYqJ29fnr6
	 36TryiiBtLtOsleQsQCd4m8Zorh5PRNMHLgD7A48PJ1rUV2xvSNdVZspdeuw8l0i6Q8d9
	 eoeldg0AurAVXnmLxKzkO1j8d+rKXRk3E5UDd/U0mdzW0ptChIBgFXav40S6U1mHTISI/
	 bZ1gFq7E9YZYMTmgW6D+msltxQCGmGaN8mFjtK8tpqGgD+uKiLF2Y9EhwcCLqmCcNAM/P
	 1LdzbVIdHKdCfLxtRr+RRMFH3FIxwbSargob3OXvmh/R+TCU802L/nZPxqYpxKzOnKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MPLlaOBx7/msvNmu4GV5LiTOBqlZEENRpY4YeC9p/Gw=;
	b=rjJGBNuSkH9cugcYIkvMOZkI7LWGpF7wKrUECJAnhoRVV994ei8z34mGTYhMZ+CYtAjx
	 NwjgKDFUQCOMebX+mSrnMnYp58mHre60ksWxy4qMgVpeNruYyAFHQDIMAc38saDzeLOhT
	 /gOxR1A7mWIxkQosL3YEIeqTIoupfxDfM3t7elmX4nLihcUuMziyP9x8DutoHZ2siKa33
	 pdi+g0tNs2JC/MmpNw7D24gCejhwQNgzOSd7bbqyEYTAJ7CFVIQ53o6ImbPGwFmQZLNwI
	 pGvR9jewbIdA3gRSAsy8+oVAcM4Or+mxx52eoMWwocg7KyK01KsloXhK1pQlqQyHmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1Tuj+rO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736B5606A33A;
	Thu, 10 Dec 2026 20:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1Tuj+rO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2111F00A07;
	Thu, 10 Dec 2026 20:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933266;
	bh=MPLlaOBx7/msvNmu4GV5LiTOBqlZEENRpY4YeC9p/Gw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1Tuj+rOF6Yo5eCluUWqx69D90CSTVSCdWslEbkHcUROBxDETsyMzmQzOwLFcyOuO
	 dOe9FgewzVJDYThtj+jdVWm2AUveMFlmasor1V2UhaqDDkSQRN+RlZo8fCdXJt6sbq
	 ROC8SCIeiH+J/J8STI+MvHRRNq8b55GeZk139gOdsJ2Kb7ydxspuPbUhrWKc8r1iit
	 sUKJ2Ckjh3IHdea632o8F2JvfFoZqrcMzfK2SwwLLWQYo1bn2qd4ihF2Odww0cd23Z
	 xcYurmnJUUCFtNfkgnHnyk1Ok892k7QDfB5vLYtTeHYagZmTWliTkFx+KvnPVgK7A9
	 lVgrdi90eCjyg==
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
Subject: [RESEND v2 02/11] dmaengine: ae4dma: Let the pending work exit before cancelling it
Date: Thu, 10 Dec 2026 20:06:04 +0000
Message-ID: <20261210200719.3541000-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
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

RESEND:
 - Collect Reviewed-by from Frank Li and Acked-by from Basavaraj Natikar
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

