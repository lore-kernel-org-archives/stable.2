Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630571;
	b=iEt2bZCZhyAQMGkMZ7bqRhF4aduRC5QplHQzEwtIXU/arh8rkvSbPbU8j+f0VZCg5PuT
	 EBO0ijBJySfOH8qTEfPK2DOpWnxjJYFiGrNOdEaLsCp7QwVWsx47Ee7HVXZQ8KHiKvPbE
	 ZTV0SFlrbJ/i6v52EmcEbSR+So5408LcHSj5F48JCsyxSK5nRJTgvHlhGMGgglhQ0ojSJ
	 bxeO1PZSu2oXWTac+Jgip06+1e0xed9qM/h3wIfuFgu35M61eRzjw03mSeIBVro2YA6Mt
	 +2MsHfPZYv18m2Xyl0HugugaDI7EcxEKRI1WQEhCn2d28ZXzFzO3/X/mP6HZl+V5Ekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630571;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=29QtX5tc0te5R2f5trt8fCrCV5kRQxefikqJe17fG9U=;
	b=yiFIyAArPYgU6XeCPUk5yAeove5So2N6x6Nygb9HURuOfspe/M6ECoIvwZmQzasNKIMj
	 ncvDTrLVYqFFoQ9fhrnaD/z/RTkCSS/AXTG+Qr6tfJoT1lZ6NjzBJ6avXZ8YdpY7due7K
	 Yi5qMKYvhHpds/jTp5MheGmU+BvqKJCVdjcEU6601/weOxvyBeYR0JQbDFOuemg79s90l
	 N36Pw8HczRWmAuJhPt5QdvAOtrosa0fRtBkdE+5dO3tpuxIz/4U2o/g0sYttyO/o0f55h
	 PU10jg7LNbMzZHE2AUJ8N/KFH4Hx7xrQEM6Hb4m++KvamftEt6OH5IvXPdKTpxWTbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J1V9s5yg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AA9606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J1V9s5yg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798630569;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=29QtX5tc0te5R2f5trt8fCrCV5kRQxefikqJe17fG9U=;
	b=J1V9s5ygNWvtLvYXuHJU8ipkus/JBqq5qg8VeSrJ7D3MFGrjgZqnGgHvU75yKnNmOhddbd
	YyTlVflsZl09l5HC/mc0Ahqr0LFULg/JtGBVbFq0DyxcOzK1Z21lVMhcafNia3hflAI3nG
	xc/MR0dS2JBDOcU6KNML764aCJY5cL4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-684-Kc9jPymJMpGlXPB5dmtpmA-1; Wed,
 30 Dec 2026 11:36:04 +0000
X-MC-Unique: Kc9jPymJMpGlXPB5dmtpmA-1
X-Mimecast-MFC-AGG-ID: Kc9jPymJMpGlXPB5dmtpmA_1798630562
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 619C5180035E;
	Wed, 30 Dec 2026 11:36:02 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3D1E81956088;
	Wed, 30 Dec 2026 11:36:00 +0000 (UTC)
From: Vaibhav Nagare <vnagare@redhat.com>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	konrad.knitter@intel.com,
	gorcunov@gmail.com,
	nagarevaibhav@gmail.com,
	Vaibhav Nagare <vnagare@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH net] ice: fix use-after-free in ice_remove() on an unresponsive device
Date: Wed, 30 Dec 2026 17:05:56 +0530
Message-ID: <20261230113556.1410774-1-vnagare@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

From: Cyrill Gorcunov <gorcunov@gmail.com>

ice_remove() chooses between the minimal FW recovery mode teardown and
the full teardown by reading GL_MNG_FWSM back from the device.
ice_is_recovery_mode() is a plain
rd32(hw, GL_MNG_FWSM) & ICE_FW_MODE_REC_M (BIT(1)), and MMIO reads to an
adapter that has left the PCIe bus return all-ones, so 0xFFFFFFFF reads
as recovery mode for an adapter that was probed, and fully initialised,
in normal mode.

ice_remove() then returns without running ice_unload() or
ice_vsi_release_all().  devres_release_all() frees the devm-allocated
ice_vsi and its Rx ring array right afterwards, and the surviving PTP
kworker writes through them:

  general protection fault, probably for non-canonical address 0x...
  CPU: 1 PID: 1032 Comm: ice-ptp-0000:20
  RIP: 0010:ice_ptp_update_cached_phctime+0xb3/0x130 [ice]
  Call Trace:
   ice_ptp_periodic_work+0x26/0x100 [ice]
   kthread_worker_fn+0xa5/0x230
   kthread+0xdd/0x100

Seen on a 5.14 based kernel after pciehp reported a presence/link
change on an E810-XXV that had stopped answering MMIO reads.  In the
dump the faulting store was vsi->rx_rings[j]->cached_phctime, with the
ring array on the SLUB free list and the entry the loop reached holding
the obfuscated free pointer.  pf->state had ICE_SERVICE_DIS set but not
ICE_DOWN, pf->ptp.state was still ICE_PTP_READY with a live kworker,
vsi->state still had ICE_VSI_NETDEV_REGISTERED set with ICE_VSI_DOWN
clear, and the irdma auxiliary device was still bound; the full
teardown had not run.  The devm-managed IRQs had also been freed with
their affinity notifiers still registered, giving a WARN storm from
free_irq(), and MSI-X was torn down while irdma still held its AEQ and
CEQ interrupts.

Record in pf->state whether the adapter was probed in recovery mode and
test that in ice_remove(), so the teardown always matches the setup.
ice_ptp_release() then cancels and destroys the PTP kworker before
ice_vsi_release_all() frees the rings.  An adapter probed in recovery
mode is unaffected; the only behaviour change is that a normally probed
adapter now takes the full teardown even when the device has stopped
responding, as it did before 1de25c6b984d.

Found in a crash dump; the change was not tested on hardware.

Fixes: 1de25c6b984d ("ice: support FW Recovery Mode")
Cc: stable@vger.kernel.org
Signed-off-by: Cyrill Gorcunov <gorcunov@gmail.com>
Signed-off-by: Vaibhav Nagare <vnagare@redhat.com>
---

Repost of
  https://lore.kernel.org/all/20260522142517.498632593@gmail.com/
which received no review. Subject and changelog rewritten around a
production crash dump; Fixes and Cc: stable added.

 drivers/net/ethernet/intel/ice/ice.h      | 1 +
 drivers/net/ethernet/intel/ice/ice_main.c | 7 ++++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 743463235348..7464bf809a0f 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -309,6 +309,7 @@ enum ice_pf_state {
 	ICE_PHY_INIT_COMPLETE,
 	ICE_FD_VF_FLUSH_CTX,		/* set at FD Rx IRQ or timeout */
 	ICE_AUX_ERR_PENDING,
+	ICE_FW_RECOVERY_MODE,		/* probed in FW recovery mode */
 	ICE_STATE_NBITS		/* must be last */
 };
 
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 4124a18e979b..0447718a9bc3 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5087,6 +5087,8 @@ static int ice_probe_recovery_mode(struct ice_pf *pf)
 
 	dev_err(dev, "Firmware recovery mode detected. Limiting functionality. Refer to the Intel(R) Ethernet Adapters and Devices User Guide for details on firmware recovery mode\n");
 
+	set_bit(ICE_FW_RECOVERY_MODE, pf->state);
+
 	INIT_HLIST_HEAD(&pf->aq_wait_list);
 	spin_lock_init(&pf->aq_wait_lock);
 	init_waitqueue_head(&pf->aq_wait_queue);
@@ -5332,7 +5334,10 @@ static void ice_remove(struct pci_dev *pdev)
 		msleep(100);
 	}
 
-	if (ice_is_recovery_mode(&pf->hw)) {
+	/* An unresponsive device reads back all-ones, which looks exactly
+	 * like the FW recovery-mode bit; use the state recorded at probe.
+	 */
+	if (test_bit(ICE_FW_RECOVERY_MODE, pf->state)) {
 		ice_service_task_shutdown(pf);
 		scoped_guard(devl, priv_to_devlink(pf)) {
 			ice_deinit_devlink(pf);
-- 
2.56.0

