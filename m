Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254883;
	b=uicw6PQOvg4EQNTqKhFti9SpgYdn6YWjT6jUdn83/K+AQyt+xdjXB5JhIjUD7cnI9WZI
	 YGlITfZkNZshBH9F75xASA58YDjXrLDC40NnJB89TF/99SPKWdzRYyvJI3U64Ug/8Eayi
	 /FY9X+FccBKwjWuJD4FJHVrF2pXsyQL4/ROhmfqu5hWONCe9v/OuafKqOyJ1Hzg+P3Bge
	 iPUqR1O0888+icMQpJkt2KjBAL7a3WQLDuTx9AMYMky9UD42apvOM5TLTSHI3NSm5S8Z5
	 IrLmLj4jRK7th5QSlshYVv3DkOW6jTzM4z1StOZy1//lO+tC8RJZATARob7tPmRF4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254883;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=labOZ+m1KYCOGi9h6Kpwxc98jBeWhtt/XLdXfpUJEd4=;
	b=k8fFNrdKb0GzdeyepmcoukRPdXMfbsgiP9gMfwAzHUA7S1BmpMRqwdYdLpn2TsA+hwtV
	 p9wi/qI9W/SDCsVphTnWqWaMTBMKRy3inr6Kc1inGeu7mAgHTjWEmNUZ//1zy6lmHSngC
	 l82gIU/eofmH1A9jEvmUEs8jMoyvYmUiBNgphZuBwwNi02ERccGae6DCZVaBe5uv6Oeri
	 AUgwtacugkfO1R8ZZAWSXq7U4RxNSD/YVaF6aq69kOq2xLpyTVG6/LLapJaH0yo0E/LEB
	 8OhGstRb0BFkYIu88q4EQzht2tr5Fhf7Aw2QfPvaO5lNgQtD5hhxzCyOlRNQJAzXCHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X3IHyURX;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFDE606A31D;
	Mon, 14 Dec 2026 13:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X3IHyURX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=la
	bOZ+m1KYCOGi9h6Kpwxc98jBeWhtt/XLdXfpUJEd4=; b=X3IHyURX/QalZQd62V
	+uooj489hEt09is6IBmhIBzxN/NYRDk/peeB92kdrl8FeK16VAToKpyfS0aJgQJc
	I+v80hfjHBApyesC3VfHpZUsOWUfrzw3VvmDvgYro4Xw4NchZVHkJgijms2hfIWQ
	TnxGhdfqtg4b53zt0rrrzVMlA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDnDyHN7h9rRJalOg--.5496S2;
	Mon, 14 Dec 2026 21:27:41 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/raspberrypi: vchiq: fix instance UAF in vchiq_dump_platform_instances()
Date: Mon, 14 Dec 2026 21:27:41 +0800
Message-ID: <20261214132741.227923-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDnDyHN7h9rRJalOg--.5496S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF13trWkWr13tryfWF1xKrg_yoWrZF1UpF
	WDuFy8JryUJr45twnrXF4UCr1rWws0q3y3urykA3ZIv3W2vr9IvwsFkryS9rs0yrs3X3yD
	XrWaqrs8u3yUCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jyCJPUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q6R4Wsf7s4d4QAA37

vchiq_dump_platform_instances() scans state->services[] for entries with
service->base.callback == service_callback (used by character-device
clients), drops rcu_read_lock(), and then dereferences and writes to
service->instance outside RCU protection.

Concurrently, character-device teardown in vchiq_release() (which does
not hold state->mutex) and kernel-client teardown in vchiq_shutdown()
terminate the instance's services and free the vchiq_instance with
kfree(instance) without waiting for an RCU grace period, while freed
services remain reachable until kfree_rcu().

Hold state->mutex across vchiq_dump_platform_instances() to serialize
concurrent dumpers touching instance->mark, skip VCHIQ_SRVSTATE_FREE
services, keep the seq_printf() and instance->mark accesses inside
rcu_read_lock(), and wait with synchronize_rcu() before kfree(instance) in
both vchiq_release() and vchiq_shutdown().

Compile-tested only on x86_64.

Fixes: 3c27a36f2711 ("staging: vc04_services: use kref + RCU to reference count services")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c | 11 ++++++++---
 drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c |  2 ++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
index 8823d9526fbe..434f1321b8e0 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
@@ -409,6 +409,7 @@ int vchiq_shutdown(struct vchiq_instance *instance)
 	dev_dbg(state->dev, "core: (%p): returning %d\n", instance, ret);
 
 	free_bulk_waiter(instance);
+	synchronize_rcu();
 	kfree(instance);
 
 	return ret;
@@ -858,13 +859,15 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 	 * marking those that have been dumped.
 	 */
 
+	mutex_lock(&state->mutex);
 	rcu_read_lock();
 	for (i = 0; i < state->unused_service; i++) {
 		struct vchiq_service *service;
 		struct vchiq_instance *instance;
 
 		service = rcu_dereference(state->services[i]);
-		if (!service || service->base.callback != service_callback)
+		if (!service || service->srvstate == VCHIQ_SRVSTATE_FREE ||
+		    service->base.callback != service_callback)
 			continue;
 
 		instance = service->instance;
@@ -879,7 +882,8 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 
 		rcu_read_lock();
 		service = rcu_dereference(state->services[i]);
-		if (!service || service->base.callback != service_callback) {
+		if (!service || service->srvstate == VCHIQ_SRVSTATE_FREE ||
+		    service->base.callback != service_callback) {
 			rcu_read_unlock();
 			continue;
 		}
@@ -889,7 +893,6 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 			rcu_read_unlock();
 			continue;
 		}
-		rcu_read_unlock();
 
 		seq_printf(f, "Instance %pK: pid %d,%s completions %d/%d\n",
 			   instance, instance->pid,
@@ -899,7 +902,9 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 			   instance->completion_remove,
 			   MAX_COMPLETIONS);
 		instance->mark = 1;
+		rcu_read_unlock();
 	}
+	mutex_unlock(&state->mutex);
 }
 
 void vchiq_dump_platform_service_state(struct seq_file *f,
diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index f1c9c0d4b96a..c82d14ba14d1 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/compat.h>
 #include <linux/miscdevice.h>
+#include <linux/rcupdate.h>
 
 #include <linux/raspberrypi/vchiq_core.h>
 #include <linux/raspberrypi/vchiq_arm.h>
@@ -1305,6 +1306,7 @@ static int vchiq_release(struct inode *inode, struct file *file)
 
 	vchiq_debugfs_remove_instance(instance);
 
+	synchronize_rcu();
 	kfree(instance);
 	file->private_data = NULL;
 
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

