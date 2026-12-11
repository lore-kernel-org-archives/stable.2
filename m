Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985785;
	b=FpSX2L+A9IMyadh+sLoSNptj+qm4eY60zjYxhaLdkinikP9jps5BHqzMBxA/nKUClEnz
	 rzUVgo0jNu/Li9fxBcTTnehvRKJSooI2wOxRS/gbpArrcGj5LrdG1NLBT3hrvXyxrvlTv
	 U/cdRrlt2EA5vCWiMtwS25DoBrX/WRGDMrXVHN/KceOG3yXJpDzxGzNWRe4hBUoolIOwY
	 cC9ZjkOodNS3FUpymZ8U+hwfSg8NRrPHtGSiHQoFn2IN6CNXnwlw5ztx0IBh96WdLys9b
	 GbaJ1jttqN5aEA91msif1vUlU3wq9heDqoHc5UFYl2uplfkrSL2VtLCBau8glHuVM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jO/Jmi0/zYzCkCrTHeaT9F+Mt/xOA60fNewOnpvLHbg=;
	b=VHpm59rjSWH9lTugdP+m/IfA26r04gG/9dpETs2Jh59HnTskVni9rYN2n6MreQPTt6/t
	 UdtNRlKGPxqvDQL08WFXElvldS0YHlNVheEShOImoORPFCPxwsfONMhH1055oRM1Jfons
	 G/od3mXPmapdiskz1LRA+sHkmotCj4oHXFe7yr+oSobc9rsIKUkh61zJivgius3FkbeCX
	 DoI71pPsofXcBI2ai9X4wdkb8jx271ryqdRMyrJ6UeieL/GR9aC0dbj59X8eqgdaHjO85
	 /+LF+MKDsw2LJaIyC2D0fV5xE3roRAPicrBzsiQnndqqz6wzfolCoR2T0ad3N3PPW3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFqOVdvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56550606A31A;
	Fri, 11 Dec 2026 10:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFqOVdvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14321F0093B;
	Fri, 11 Dec 2026 10:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985785;
	bh=jO/Jmi0/zYzCkCrTHeaT9F+Mt/xOA60fNewOnpvLHbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jFqOVdvmvI5m/WLy5Kn31A0bVSG1MUlp5LBpNYcWdcsWXRaBBijnQOMavYkZHSiJ8
	 HOkF/quCa+Th5rU2pRqn9Fzq2SMy9iIlQVjKnRXjR+mYxjpw+0S8bpPVUwXADpk6G3
	 RjXgO5hIZ0uL5IJFSD23HY2550Vv1e8KtcAcJlYFETGbf4OkQ6AElCnh0Yvfve8ym1
	 +hLDbVET5QLAjUv14TSfFExIECoiwi5udonlJgnC78dzAwkrClIKaGveJiS4j6d1am
	 SzGiQFV7kLmzmVovwr/yWFwQoYQbANz/S2j/HhM5EoW/Ofq+1zoRiRKSd+R8MwROs0
	 J7hCZom819V1g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Aristo Chen <aristo.chen@canonical.com>,
	Rodrigo Zaiden <rodrigoffzz@gmail.com>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] tee: optee: Initialise scan_bus_work in probe and cancel it on removal
Date: Fri, 11 Dec 2026 10:40:35 +0000
Message-ID: <20261211104200.3403178-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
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

optee_open() lazily calls INIT_WORK() and schedule_work() on
optee->scan_bus_work, and optee_remove_common() only cancels
rpmb_scan_bus_work without cancelling scan_bus_work.  A pending or
running optee_bus_scan() can therefore run concurrently with or after
optee_remove_common(), causing a use-after-free or racing with
optee_unregister_devices().

Initialise optee->scan_bus_work during probe in both the SMC and FF-A
ABIs before registering the TEE devices, and call disable_work_sync()
on it in optee_remove_common() and the probe error paths.

Fixes: cab4a9bc06fd ("tee: optee: Remove redundant custom workqueue")
Closes: https://sashiko.dev/#/bug/linux-fc7bfa02-c690-44cf-81db-92f6e154fee6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/core.c          | 4 ++--
 drivers/tee/optee/ffa_abi.c       | 3 +++
 drivers/tee/optee/optee_private.h | 1 +
 drivers/tee/optee/smc_abi.c       | 3 +++
 4 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tee/optee/core.c b/drivers/tee/optee/core.c
index a52c1f498b99..a42dc6b1704e 100644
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
@@ -198,6 +197,7 @@ void optee_remove_common(struct optee *optee)
 	blocking_notifier_chain_unregister(&optee_rpmb_intf_added,
 					   &optee->rpmb_intf);
 	cancel_work_sync(&optee->rpmb_scan_bus_work);
+	disable_work_sync(&optee->scan_bus_work);
 	/* Unregister OP-TEE specific client devices on TEE bus */
 	optee_unregister_devices();
 
diff --git a/drivers/tee/optee/ffa_abi.c b/drivers/tee/optee/ffa_abi.c
index 702da7d98fbc..6d15b40f929c 100644
--- a/drivers/tee/optee/ffa_abi.c
+++ b/drivers/tee/optee/ffa_abi.c
@@ -1165,6 +1165,8 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
 	if (optee_ffa_protmem_pool_init(optee, sec_caps))
 		pr_info("Protected memory service not available\n");
 
+	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
+
 	rc = tee_device_register(optee->teedev);
 	if (rc)
 		goto err_unregister_devices;
@@ -1185,6 +1187,7 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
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
index 51624443359b..c6d1aad7954d 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -1908,6 +1908,8 @@ static int optee_probe(struct platform_device *pdev)
 	if (optee->smc.sec_caps & OPTEE_SMC_SEC_CAP_DYNAMIC_SHM)
 		pr_info("dynamic shared memory is enabled\n");
 
+	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
+
 	rc = tee_device_register(optee->teedev);
 	if (rc)
 		goto err_disable_shm_cache;
@@ -1928,6 +1930,7 @@ static int optee_probe(struct platform_device *pdev)
 	return 0;
 
 err_disable_shm_cache:
+	disable_work_sync(&optee->scan_bus_work);
 	if (!optee->rpc_param_count)
 		optee_disable_shm_cache(optee);
 	optee_smc_notif_uninit_irq(optee);
-- 
2.56.1.987.g2ec0ab4260-goog

