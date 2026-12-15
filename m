Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304149;
	b=spof3D5vTGFN+tCvNh/gfabzomPuGRnlG878RoUZMDnKTo2c7a6jptCmD1lVDq7a4/wo
	 dGxlnSCe/VkKihIF4d03Zx+2xbD5J8t+DJxgs0z+wec2job5OncboA9o+pRcmwgKh2h0e
	 LylpI0Z2uAWT1DU85gL3kkP/Fwo6FG71sIW4gAjAXn+tc9938gyzggs2h1D5D8aMHEyb5
	 hqPwvEVmkoJPrboomclG/ReRxPiODFxylXuVe7nSuTfO4LNd8syHN0MAAI4HgA+C1Xg34
	 umnliwRAEaV0ijw0pu/DlyqqOJptdsXA/ho8ueU0ofseVVIkPCqzro9RYZEj3DrIhzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304149;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nDPKk6R1VGl37sj6Dbahc0vEB2GlFQ7m+PXbnAoXhX0=;
	b=ktX/vDdOZpT3zI3j5ETR7Gd9I3NtPpgHl8FZCD2Q9zYxxVZjMc+tSMpZz1Fslx1AYEC4
	 29Eofp/eeEEji+MwTK3bJj6c8RfKggFgjY15208HG1F2j/jG4pF5LjN8y2MEXaLgVxHv6
	 DZCJOjNm9RQnqNd2GAFN6eJEkH38LrmAgC9vJylBRnh9f0qYzeoFvYOtnaRViZ5newQgs
	 XcIjL+TO828EGdkOUN590PTqeDeP0k9S/MkmZUUoXuFuaLYqiEkVeJt6fpJtZW+53vppu
	 N8YMYxRVPkN5SPHT2uFxOEAzKHtJ5iQRKM0KKrrGb+2BmmIJcSjyrzpS4cnxdcOqqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CgkqcTQI;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2318A606A33B;
	Tue, 15 Dec 2026 03:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2318A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CgkqcTQI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=nD
	PKk6R1VGl37sj6Dbahc0vEB2GlFQ7m+PXbnAoXhX0=; b=CgkqcTQIBjIbZKMa1a
	oZBQS31ZjAtBguJlx/J8QlsVPtTqGNTG8r8KuzmknJG6lJdO3FIL5eCTLRSgYixl
	8n35ZlsD0CAFNav0eb5ttkKWxvC8d/wvCvVhSQQ5F5gBZOjLNEKgEhIqd8x6cGtb
	rInnikmctsz4lkTh2xu4g/7jA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3n4NBryBrv4QiPA--.18333S2;
	Tue, 15 Dec 2026 11:08:50 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] platform/raspberrypi: vchiq: fix instance UAF in vchiq_dump_platform_instances()
Date: Tue, 15 Dec 2026 11:08:49 +0800
Message-ID: <20261215030849.276344-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3n4NBryBrv4QiPA--.18333S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr4fury3CF4fXryfWFWkXrb_yoW3KF43pF
	98uFyxJrW5Ar1rK3srXF4xCr1Fg390g343WrykGwnFqFy2vr9IqrsFkr1a9Fs0yrZ5Xa9r
	XrWaqr45uw4UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jknYrUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gLeL2sgr0LJSwAA35

vchiq_dump_platform_instances() scans state->services[] for entries with
service->base.callback == service_callback (used by character-device
clients), drops rcu_read_lock(), and then dereferences and writes to
service->instance outside RCU protection.  Meanwhile, vchiq_release()
frees the vchiq_instance immediately with kfree() without waiting for an
RCU grace period, allowing concurrent debugfs reads to use-after-free.

Instead of scanning state->services[] and mutating instance->mark
in place, maintain an RCU-protected list of active character-device
instances on struct vchiq_drv_mgmt (inserted in vchiq_open() and
removed under instances_lock on every exit path in vchiq_release()) and
free released instances via kfree_rcu().  vchiq_dump_platform_instances()
then walks that list under rcu_read_lock() without acquiring
state->mutex or relying on all services having reached
VCHIQ_SRVSTATE_FREE.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 71bad7f08641 ("staging: add bcm2708 vchiq driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Replace the state->services[] scan, state->mutex locking, and
  instance->mark mutation with a dedicated RCU-protected list on
  struct vchiq_drv_mgmt, eliminating the vchiq_release() early-break
  UAF window, the uninterruptible state->mutex debugfs stall risk, and
  the service->srvstate data race (caught by Sashiko AI review).
- Ensure vchiq_release() also removes the debugfs entry, unlinks from
  mgmt->instances, and frees via kfree_rcu() on its early-return path.
- Replace synchronize_rcu() with kfree_rcu() in vchiq_release(), place
  rcu_head near the start of struct vchiq_instance (< 4096 bytes), and
  drop the unnecessary synchronization in vchiq_shutdown() (caught by
  Sashiko AI review).
- Update Fixes tag to 71bad7f08641 ("staging: add bcm2708 vchiq driver").

v1: https://lore.kernel.org/r/20261214132741.227923-1-zihengw03@163.com
 .../raspberrypi/vchiq-interface/vchiq_arm.c   | 58 +++++--------------
 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 16 ++++-
 include/linux/raspberrypi/vchiq_arm.h         | 10 +++-
 3 files changed, 39 insertions(+), 45 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
index 8823d9526fbe..5144587ef685 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
@@ -22,6 +22,7 @@
 #include <linux/platform_device.h>
 #include <linux/compat.h>
 #include <linux/dma-mapping.h>
+#include <linux/rculist.h>
 #include <linux/rcupdate.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -848,58 +849,29 @@ service_callback(struct vchiq_instance *instance, enum vchiq_reason reason,
 
 void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f)
 {
-	int i;
+	struct vchiq_drv_mgmt *mgmt = container_of(state, struct vchiq_drv_mgmt, state);
+	struct vchiq_instance *instance;
 
 	if (!vchiq_remote_initialised(state))
 		return;
 
-	/*
-	 * There is no list of instances, so instead scan all services,
-	 * marking those that have been dumped.
-	 */
-
 	rcu_read_lock();
-	for (i = 0; i < state->unused_service; i++) {
-		struct vchiq_service *service;
-		struct vchiq_instance *instance;
-
-		service = rcu_dereference(state->services[i]);
-		if (!service || service->base.callback != service_callback)
-			continue;
-
-		instance = service->instance;
-		if (instance)
-			instance->mark = 0;
-	}
-	rcu_read_unlock();
+	list_for_each_entry_rcu(instance, &mgmt->instances, list) {
+		int completions;
+		int connected;
 
-	for (i = 0; i < state->unused_service; i++) {
-		struct vchiq_service *service;
-		struct vchiq_instance *instance;
-
-		rcu_read_lock();
-		service = rcu_dereference(state->services[i]);
-		if (!service || service->base.callback != service_callback) {
-			rcu_read_unlock();
-			continue;
-		}
-
-		instance = service->instance;
-		if (!instance || instance->mark) {
-			rcu_read_unlock();
-			continue;
-		}
-		rcu_read_unlock();
+		/* Best-effort debugfs diagnostic snapshot */
+		connected = data_race(instance->connected);
+		/* Best-effort debugfs diagnostic snapshot */
+		completions = data_race(instance->completion_insert -
+					instance->completion_remove);
 
 		seq_printf(f, "Instance %pK: pid %d,%s completions %d/%d\n",
 			   instance, instance->pid,
-			   instance->connected ? " connected, " :
-			   "",
-			   instance->completion_insert -
-			   instance->completion_remove,
-			   MAX_COMPLETIONS);
-		instance->mark = 1;
+			   connected ? " connected, " : "",
+			   completions, MAX_COMPLETIONS);
 	}
+	rcu_read_unlock();
 }
 
 void vchiq_dump_platform_service_state(struct seq_file *f,
@@ -1396,6 +1368,8 @@ static int vchiq_probe(struct platform_device *pdev)
 		return -EPROBE_DEFER;
 
 	mgmt->info = info;
+	spin_lock_init(&mgmt->instances_lock);
+	INIT_LIST_HEAD(&mgmt->instances);
 	platform_set_drvdata(pdev, mgmt);
 
 	ret = vchiq_platform_init(pdev, &mgmt->state);
diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index f1c9c0d4b96a..2627f21f2091 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -7,6 +7,8 @@
 #include <linux/cdev.h>
 #include <linux/fs.h>
 #include <linux/device.h>
+#include <linux/rculist.h>
+#include <linux/rcupdate.h>
 #include <linux/slab.h>
 #include <linux/compat.h>
 #include <linux/miscdevice.h>
@@ -1199,9 +1201,14 @@ static int vchiq_open(struct inode *inode, struct file *file)
 	mutex_init(&instance->completion_mutex);
 	mutex_init(&instance->bulk_waiter_list_mutex);
 	INIT_LIST_HEAD(&instance->bulk_waiter_list);
+	INIT_LIST_HEAD(&instance->list);
 
 	file->private_data = instance;
 
+	spin_lock(&mgmt->instances_lock);
+	list_add_tail_rcu(&instance->list, &mgmt->instances);
+	spin_unlock(&mgmt->instances_lock);
+
 	return 0;
 }
 
@@ -1209,6 +1216,7 @@ static int vchiq_release(struct inode *inode, struct file *file)
 {
 	struct vchiq_instance *instance = file->private_data;
 	struct vchiq_state *state = instance->state;
+	struct vchiq_drv_mgmt *mgmt = container_of(state, struct vchiq_drv_mgmt, state);
 	struct vchiq_service *service;
 	int ret = 0;
 	int i;
@@ -1303,12 +1311,16 @@ static int vchiq_release(struct inode *inode, struct file *file)
 
 	free_bulk_waiter(instance);
 
+out:
 	vchiq_debugfs_remove_instance(instance);
 
-	kfree(instance);
+	spin_lock(&mgmt->instances_lock);
+	list_del_rcu(&instance->list);
+	spin_unlock(&mgmt->instances_lock);
+
+	kfree_rcu(instance, rcu);
 	file->private_data = NULL;
 
-out:
 	return ret;
 }
 
diff --git a/include/linux/raspberrypi/vchiq_arm.h b/include/linux/raspberrypi/vchiq_arm.h
index e32b02f99024..f5ed06c8fd6e 100644
--- a/include/linux/raspberrypi/vchiq_arm.h
+++ b/include/linux/raspberrypi/vchiq_arm.h
@@ -7,6 +7,8 @@
 #ifndef VCHIQ_ARM_H
 #define VCHIQ_ARM_H
 
+#include <linux/list.h>
+#include <linux/spinlock.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/semaphore.h>
@@ -51,6 +53,10 @@ struct vchiq_drv_mgmt {
 	char *free_fragments;
 	unsigned int fragments_size;
 
+	/* Protects instances list */
+	spinlock_t instances_lock;
+	struct list_head instances;
+
 	void __iomem *regs;
 
 	struct vchiq_state state;
@@ -80,6 +86,9 @@ struct bulk_waiter_node {
 
 struct vchiq_instance {
 	struct vchiq_state *state;
+	struct list_head list;
+	/* Keep rcu near the start so offsetof(..., rcu) < 4096 for kfree_rcu(). */
+	struct rcu_head rcu;
 	struct vchiq_completion_data_kernel completions[MAX_COMPLETIONS];
 	int completion_insert;
 	int completion_remove;
@@ -90,7 +99,6 @@ struct vchiq_instance {
 	int connected;
 	int closing;
 	int pid;
-	int mark;
 	int use_close_delivered;
 	int trace;
 
-- 
2.54.0 (Apple Git-157)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

