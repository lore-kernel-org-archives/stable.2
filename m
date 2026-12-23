Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025003;
	b=pUfNMGYLtMez02+P/t5nkxvuEdGPZsuCbA4b+flzH45CQMLOiXAxWzGTQK8A9Y3QybS5
	 /+uVduf33U5RnxhleIrd+6L9DUUDm24Au5oG6nQxuJcLMLJAC//qhgQVZPBDLJRY08fdw
	 yAKCjS+/U+y13WbYCAo1JCIaUZ657y+TiXb8M43NxohegtRBW8OvDPP7lwlKoOgQXHmDZ
	 uUErtFqds/WZoyWPE4XAcrG8QmF6NyW4gzSsa9boaSqaUkFf0jgEz6h9zftvrjLteon8r
	 uVeb1X9I1WnYK42co6PRX/Jy9QDg4AIoV93isl6bqlcgTeeqgJ7RDWVb+jao4007nfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ePayNFA970XyeB/3oMkC46CjXHhTGB/HtQuAIUDOPtI=;
	b=xTS49Pr3Sq/+d81Z0ych+V/Yr28j/+6cicqXey1XWjeLP85HlvP1Id5fyE8HRNWEI9fy
	 VoANTuPcKiCSx5UnUPONxZ/ynWftliJmdOCaJMxHiLgyaQ8Im75gPbKsxhIu6klhM9MvN
	 dyurEO8K/r4l6ifP31Xwf+orjc26WbkZUHky4BgNYkyW8vrePHizkv0zGwb3eOalgFSbO
	 SbQ7xufZEVaJ85JoX7lv1ATfpHQBEUzVRRbxwakK4vjeOiEX1iE0PGswWSUpUpDHK3tkm
	 8TfqfwHOkIzBCvAGpvB3mvXxkT1eE3LKgjLJ24/hyP8ExrgQKy9wqv1YUR/J7bTfQZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6Z3k5O2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B98606A31A;
	Wed, 23 Dec 2026 11:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6Z3k5O2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 783511F000D9;
	Wed, 23 Dec 2026 11:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025002;
	bh=ePayNFA970XyeB/3oMkC46CjXHhTGB/HtQuAIUDOPtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d6Z3k5O2GSGmNM1I7eE+5EDUfrXvvntgYFtgz2egl1NaZHs6z55mcu+DsxVsKp1xe
	 VRX10sxmkLSIMs3KoskMxg+/c1vBH/TR1KUBJ4GiBYT8RzkYoviXfnFP9dHere6ad7
	 cD4amhIH9dXSR1xFUqcJxDodNW9mHMdPfxV1uOH494ZoeJ5asX8XQQh0wvaaGW0qb9
	 qMWfxiNhF7u8K1Q4gj1WpKheSBC7Wapx/IUTriOl1Q9onJNoqizLNehrEYqwWID6pa
	 8LLPqymG9pfDn19oV0NMgWIO0eO57I/rNBEum/MQKDx8i1YHCAQG80NZI75ujhx1kS
	 h5mxmdLFfu1fw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Aristo Chen <aristo.chen@canonical.com>,
	Rodrigo Zaiden <rodrigoffzz@gmail.com>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 06/10] tee: optee: Initialise scan_bus_work in probe and cancel it on removal
Date: Wed, 23 Dec 2026 11:20:33 +0000
Message-ID: <20261223112206.439748-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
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

optee->scan_bus_work is initialised lazily on the first supplicant open
in optee_open() and is never cancelled on probe failure or driver
removal.  If a bus scan is still pending or running when
optee_smc_remove() or optee_ffa_remove() frees optee (or when probe
unwinds after registering supp_teedev), the workqueue core can
dereference the freed struct optee, and cancelling the work item would
operate on an uninitialised work_struct if supp_teedev was never opened.

Initialise optee->scan_bus_work once during probe before registering
the TEE devices, and cancel it with disable_work_sync() in both probe
error paths and at the start of optee_smc_remove() and
optee_ffa_remove() (before tearing down the SHM cache and asynchronous
notifications so an in-flight scan cannot hang waiting on
notifications).

Fixes: cab4a9bc06fd ("tee: optee: Remove redundant custom workqueue")
Closes: https://sashiko.dev/#/bug/linux-fc7bfa02-c690-44cf-81db-92f6e154fee6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Move INIT_WORK(&optee->scan_bus_work, optee_bus_scan) up alongside
   the other probe initialisations before tee_device_register() in both
   the SMC and FF-A ABI probes
 - Call disable_work_sync(&optee->scan_bus_work) at the start of
   optee_smc_remove() and optee_ffa_remove() before tearing down the SHM
   cache and async notifications, and clarify the commit message
 - Rebase onto latest linux-next

 drivers/tee/optee/core.c          | 3 +--
 drivers/tee/optee/ffa_abi.c       | 4 ++++
 drivers/tee/optee/optee_private.h | 1 +
 drivers/tee/optee/smc_abi.c       | 4 ++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/tee/optee/core.c b/drivers/tee/optee/core.c
index a52c1f498b99..9a50115982e4 100644
--- a/drivers/tee/optee/core.c
+++ b/drivers/tee/optee/core.c
@@ -86,7 +86,7 @@ int optee_get_revision(struct tee_device *teedev, char *buf, size_t len)
 	return 0;
 }
 
-static void optee_bus_scan(struct work_struct *work)
+void optee_bus_scan(struct work_struct *work)
 {
 	WARN_ON(optee_enumerate_devices(PTA_CMD_GET_DEVICES_SUPP));
 }
@@ -144,7 +144,6 @@ int optee_open(struct tee_context *ctx, bool cap_memref_null)
 		}
 
 		if (!optee->scan_bus_done) {
-			INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
 			schedule_work(&optee->scan_bus_work);
 			optee->scan_bus_done = true;
 		}
diff --git a/drivers/tee/optee/ffa_abi.c b/drivers/tee/optee/ffa_abi.c
index 702da7d98fbc..98badea370f1 100644
--- a/drivers/tee/optee/ffa_abi.c
+++ b/drivers/tee/optee/ffa_abi.c
@@ -984,6 +984,8 @@ static void optee_ffa_remove(struct ffa_device *ffa_dev)
 	struct optee *optee = ffa_dev_get_drvdata(ffa_dev);
 	u32 bottom_half_id = optee->ffa.bottom_half_value;
 
+	disable_work_sync(&optee->scan_bus_work);
+
 	if (bottom_half_id != U32_MAX) {
 		ffa_dev->ops->notifier_ops->notify_relinquish(ffa_dev,
 							      bottom_half_id);
@@ -1145,6 +1147,7 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
 	optee_supp_init(&optee->supp);
 	optee_shm_arg_cache_init(optee, arg_cache_flags);
 	mutex_init(&optee->rpmb_dev_mutex);
+	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
 	ffa_dev_set_drvdata(ffa_dev, optee);
 	ctx = teedev_open(optee->teedev);
 	if (IS_ERR(ctx)) {
@@ -1185,6 +1188,7 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
 	return 0;
 
 err_unregister_devices:
+	disable_work_sync(&optee->scan_bus_work);
 	optee_unregister_devices();
 	if (optee->ffa.bottom_half_value != U32_MAX)
 		notif_ops->notify_relinquish(ffa_dev,
diff --git a/drivers/tee/optee/optee_private.h b/drivers/tee/optee/optee_private.h
index 94a4f251f5cf..28c002585fd5 100644
--- a/drivers/tee/optee/optee_private.h
+++ b/drivers/tee/optee/optee_private.h
@@ -362,6 +362,7 @@ int optee_cancel_req(struct tee_context *ctx, u32 cancel_id, u32 session);
 #define PTA_CMD_GET_DEVICES_RPMB	0x2
 int optee_enumerate_devices(u32 func);
 void optee_unregister_devices(void);
+void optee_bus_scan(struct work_struct *work);
 void optee_bus_scan_rpmb(struct work_struct *work);
 int optee_rpmb_intf_rdev(struct notifier_block *intf, unsigned long action,
 			 void *data);
diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
index 51624443359b..b89f7a12732e 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -1513,6 +1513,8 @@ static void optee_smc_remove(struct platform_device *pdev)
 {
 	struct optee *optee = platform_get_drvdata(pdev);
 
+	disable_work_sync(&optee->scan_bus_work);
+
 	/*
 	 * Ask OP-TEE to free all cached shared memory objects to decrease
 	 * reference counters and also avoid wild pointers in secure world
@@ -1855,6 +1857,7 @@ static int optee_probe(struct platform_device *pdev)
 	optee->pool = pool;
 	optee_shm_arg_cache_init(optee, arg_cache_flags);
 	mutex_init(&optee->rpmb_dev_mutex);
+	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
 
 	platform_set_drvdata(pdev, optee);
 	ctx = teedev_open(optee->teedev);
@@ -1928,6 +1931,7 @@ static int optee_probe(struct platform_device *pdev)
 	return 0;
 
 err_disable_shm_cache:
+	disable_work_sync(&optee->scan_bus_work);
 	if (!optee->rpc_param_count)
 		optee_disable_shm_cache(optee);
 	optee_smc_notif_uninit_irq(optee);
-- 
2.98.0.rc2.307.g244b56dba8-goog

