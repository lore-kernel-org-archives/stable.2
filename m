Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521226;
	b=o7hGEM6/RT2RGkCr1Ptp0jJF7MVzxYphm9WAWCnga7hI1yIcJmRDA0tybKLCNV+b4VHn
	 ffOPMpA6j17YkKOXoZTDQxk2zJNiq/EvFBrOInRqjNjVOg8Fiv+Njs/ACjgyL3476FQes
	 gIvkBtJA9qUe3HdGpcZ8/RKF07LC7Ai2gAHavAS8PW0+vi15Y3s+pQJyJcsBNR7tGoIr7
	 kT6GjTgX7x41r3dRz8dPCHgsnEjTNTfBMs802r6rPX5EqT3SbLUmVyqbqXp5UDsuGvzt8
	 CUamllLreKWBqGhwUo1D88PnDKKySJaIa3RERz+jRfh4J60QLdxOXsxO3GPun7MQy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521226;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=wdLVxzo8L3xiV1V0i3NXIFQPjh8w4UOaqBfTj0h4IbM=;
	b=LUu7wM5wRNfoN5IbyA1/xj5JofM1CR6dOVFNL0K9cx+A3orEmlblp53gI1P6D0Ckz+o4
	 HEB7sCKdmYRqgF+t3fGvkBAxZsf2ils4YgNprM38uExahVZpLzl4MwNTJKCswV5H7owuj
	 f6azrGrv83L2kcpJrr7ul7g8zSeKE9PuFUWul/Q28J8aj34eE9DcPyk0auYksGkBC/hCM
	 DiUE8nkk5VHgRYfImlunrgTzVL2a0wzyAXM+iccu/v0+59qMvmeKWfHogBm+GQYgJG4sh
	 1tmYXSDNttseGnHst45GXzyEcR/vVdpmnVK1swjj2cppH+h7P8+9R4N4Cqdc3VHoZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=YEGsazcJ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8BB606A334;
	Thu, 17 Dec 2026 15:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8BB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=YEGsazcJ
Received: from PC-202605011814.localdomain (unknown [221.228.238.82])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71523fe73;
	Thu, 17 Dec 2026 23:26:59 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kery Qi <qikeyu2017@gmail.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] rocker: Drain OF-DPA FDB users before freeing a port
Date: Fri, 18 Dec 2026 00:26:45 +0900
Message-Id: <ef871bfd5decef0f4029d9e245a0adcb40be7ac9.1797520957.git.runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797520957.git.runyu.xiao@seu.edu.cn>
References: <cover.1797520957.git.runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2849d1e1b03a1kunmb079372c28d0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHR1OVklOQkpNSR5IHRlOHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUpVSUlDVUlIQ1VDSVlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=YEGsazcJxeLTSyyiwFap5Ym9/d3TqU0fUxRkOGVa1bgmd2SQLh9S5UzsyQJm/m9Tp8b+1WFjXjZgOHhTWnQKB4JB/bHW9ro48XWGvKNGpBCNqasik9nF+s9Ij9YWldgUuAA51BPsmYV7UCzjQPLpLE6SDpU2PktZ+s0xEKuziRI=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=wdLVxzo8L3xiV1V0i3NXIFQPjh8w4UOaqBfTj0h4IbM=;
	h=date:mime-version:subject:message-id:from;

KASAN reported a use-after-free in ofdpa_fdb_cleanup() during PCI
removal on a QEMU Rocker device.

rocker_remove() unregisters the switchdev notifiers before removing
ports. Bridged ports therefore miss the STP disable notification that
normally flushes their FDB entries. The cleanup timer can still follow
an entry to a freed port, and learning work can outlive the port and
its net_device.

Remove the port's FDB entries under fdb_tbl_lock and drain pending
learning work before freeing the port. Queue that work on Rocker's
ordered workqueue and skip notifications for unregistered devices.
Use timer_shutdown_sync() to prevent the cleanup timer from being
rearmed during teardown.

A test module completed five PCI removal and rescan cycles on a
six-port QEMU Rocker device without KASAN reports. The tested version
included both fixes in this series and a separate change marking
concurrent accesses to the ageing intervals. No physical hardware
was tested.

Testing: The series passed x86_64 allyesconfig and allmodconfig builds
with W=1. Kernel selftests were not run.

Our static analysis tool flagged this issue. An LLM assisted with this
patch.

Fixes: 8d7ba71e4621 ("rocker: fix memory leak in rocker_world_port_post_fini()")
Cc: stable@vger.kernel.org
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 30 +++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

Build details:
- Base: net/main at 41c6ccdec670217047a390d35c2c86289a7cb470.
- x86_64 builds with GCC 15.2.0 and GNU Make 4.4.1.
- allyesconfig and allmodconfig passed with W=1 for the two-patch series.
- CONFIG_WERROR was disabled because GCC 15 promoted unrelated baseline
  warnings to errors; W=1 remained enabled.

diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
index 1e0558bd7..813c4d5c2 100644
--- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
+++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
@@ -1814,7 +1814,9 @@ static void ofdpa_port_fdb_learn_work(struct work_struct *work)
 			   SWITCHDEV_FDB_ADD_TO_BRIDGE;
 
 	rtnl_lock();
-	call_switchdev_notifiers(event, lw->ofdpa_port->dev, &info.info, NULL);
+	if (lw->ofdpa_port->dev->reg_state == NETREG_REGISTERED)
+		call_switchdev_notifiers(event, lw->ofdpa_port->dev,
+					 &info.info, NULL);
 	rtnl_unlock();
 
 	kfree(work);
@@ -1860,7 +1862,7 @@ static int ofdpa_port_fdb_learn(struct ofdpa_port *ofdpa_port,
 	ether_addr_copy(lw->addr, addr);
 	lw->vid = ofdpa_port_vlan_to_vid(ofdpa_port, vlan_id);
 
-	schedule_work(&lw->work);
+	queue_work(ofdpa_port->ofdpa->rocker->rocker_owq, &lw->work);
 	return 0;
 }
 
@@ -2372,7 +2374,7 @@ static void ofdpa_fini(struct rocker *rocker)
 	struct hlist_node *tmp;
 	int bkt;
 
-	timer_delete_sync(&ofdpa->fdb_cleanup_timer);
+	timer_shutdown_sync(&ofdpa->fdb_cleanup_timer);
 	flush_workqueue(rocker->rocker_owq);
 
 	spin_lock_irqsave(&ofdpa->flow_tbl_lock, flags);
@@ -2452,6 +2454,27 @@ static void ofdpa_port_fini(struct rocker_port *rocker_port)
 	ofdpa_port_ig_tbl(ofdpa_port, OFDPA_OP_FLAG_REMOVE);
 }
 
+static void ofdpa_port_post_fini(struct rocker_port *rocker_port)
+{
+	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
+	struct ofdpa *ofdpa = ofdpa_port->ofdpa;
+	struct ofdpa_fdb_tbl_entry *found;
+	unsigned long lock_flags;
+	struct hlist_node *tmp;
+	int bkt;
+
+	spin_lock_irqsave(&ofdpa->fdb_tbl_lock, lock_flags);
+	hash_for_each_safe(ofdpa->fdb_tbl, bkt, tmp, found, entry) {
+		if (found->key.ofdpa_port != ofdpa_port)
+			continue;
+		hash_del(&found->entry);
+		kfree(found);
+	}
+	spin_unlock_irqrestore(&ofdpa->fdb_tbl_lock, lock_flags);
+
+	flush_workqueue(ofdpa->rocker->rocker_owq);
+}
+
 static int ofdpa_port_open(struct rocker_port *rocker_port)
 {
 	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
@@ -2788,6 +2811,7 @@ struct rocker_world_ops rocker_ofdpa_ops = {
 	.port_pre_init = ofdpa_port_pre_init,
 	.port_init = ofdpa_port_init,
 	.port_fini = ofdpa_port_fini,
+	.port_post_fini = ofdpa_port_post_fini,
 	.port_open = ofdpa_port_open,
 	.port_stop = ofdpa_port_stop,
 	.port_attr_stp_state_set = ofdpa_port_attr_stp_state_set,
-- 
2.53.0

