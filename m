Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573664;
	b=GXsq77FvlxhDyXFuIixiMXeq0syR6Br1nwFvWGTPr0mQQBVlf3C61MDWkLP5EpUnVAaM
	 LCr6J66J012wj+6WQrSB2bFdU3RpiZoZ69PGwbM1tFEUYyRtZs4UyzVQ91VG2z8yLs+g1
	 xXj1AcYRM1nNJ41Rk6KTxNnCebwJ+mL/FEy/dfrk67Qvhx3L35NfnFPeVOKLhQ3MTD+Hk
	 VO6Fjo22Cj2e9nfuRTd4Hm8H+gvZqVHQE8VF7V5gvv3gTnRMbBEqLu40KeZvAfHsmUEq7
	 KmWU5dqwIDGfrwbZrpAGJ1p7RLMfbg8qxH2GEjimNHKF6focQnSyYPWk2UKbRFpoAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573664;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cYRmv4m/rNQhrZhY3jkYL+iepR0nqNIXVKNzN39nBvA=;
	b=zeOclOckn0oHGc40Uk+yP0tUv85TH8GiD0NcFaXRETlt8Omg1n7+JARhnG0iaqWZuIen
	 vCRdHAccJBDrEj7tX3mj515ib4Ty9/XkBfx5fo3rVjak4MsgjQOSHojhkOOVQApf7Cuvs
	 HxyWATMECTr3Dt5CuulaTf7r1YtjehUp/3SWqrxCi16kmJsaAtWavKkmxiSXbAcX+o2uW
	 3TmFd2Swel/rQ/W87Q1SDKEV7AZbQeoUtSQcaaNEFwNxiCgmhf5j4z2f29g+ZNRsc/Een
	 rEI0LBmsgl21XDH3Ywab44o2aY70S4N8+9V4V9Ck3VVcfC2/jp+ULlNaBI5gwYi/HPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B5D8606A31F;
	Sun,  6 Dec 2026 16:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=cYRmv4m/rN
	QhrZhY3jkYL+iepR0nqNIXVKNzN39nBvA=; b=dEYncADD+eAxxnn++pNUxM+vsj
	yr1NwHparj7xb1oZSrUgBBGrsNxmnzd/dvVZZ0XHw8GbkqSZwr316lIfCQDPBDBO
	rAKRJi6+ESGglx6uOxmYiEqpsHqsQE5uXs1KGz+A9egFdKhty+qHYW1W+9CU61HJ
	Z34dqDnGQVDlQ+lXU=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCmypDciRVr0FwAAA--.213S2;
	Mon, 07 Dec 2026 00:14:20 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] wifi: rt2x00: fix debugfs file release after device removal
Date: Mon,  7 Dec 2026 00:14:19 +0800
Message-Id: <20261206161419.17946-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkCmypDciRVr0FwAAA--.213S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAr4DAF4rCrykJry7Aw47Jwb_yoWrAw18pa
	n8CayYyrWDJr43urZ7Aa1avFyS9asxKrWUAryIvw1YyrsYgryrtry0yFyS9Fs8ur1kAr1U
	Xa18trWjkrZ8A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUVQzsDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14IBQABsA

rt2x00 keeps its per-device debugfs state in struct rt2x00debug_intf and
stores the pointer both in inode->i_private and, on open, in
file->private_data.  rt2x00debug_deregister() removes the debugfs
directory and frees that structure, but file descriptors opened earlier
survive the removal.

Closing such a descriptor later calls the file release callback, which
debugfs invokes unconditionally after removal and which is not allowed to
assume that i_private is still valid.  The release handler therefore
purges an skb queue that was already freed and then calls module_put()
through the freed structure:

  BUG: KASAN: slab-use-after-free in skb_queue_purge_reason
  Read of size 8 at addr ...
  skb_queue_purge
  rt2x00debug_release_queue_dump
  full_proxy_release
  __fput

The same happens on the suspend path, where rt2x00debug_deregister() runs
while the device stays around and a new instance is registered on resume.

Keep the structure alive until the last debugfs file is closed.  Add a
kref to struct rt2x00debug_intf, take a reference on successful open and
drop it when the file is released; rt2x00debug_deregister() drops the
reference owned by the registration.  Concurrent open is serialized
against removal by debugfs itself, so no reference can be taken after
deregister() has dropped its own.

Fixes: 95ea36275f3c ("[RT2x00]: add driver for Ralink wireless hardware")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

---
v2:
 - Correct the Fixes tag.  181d6902b6ba only renamed the ring dump
   callbacks to queue dump; open, release and deregister kept their
   lifetime handling.  The release-after-free has been there since the
   driver was added, so point at 95ea36275f3c instead.
---
 .../net/wireless/ralink/rt2x00/rt2x00debug.c  | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00debug.c b/drivers/net/wireless/ralink/rt2x00/rt2x00debug.c
index e0bca06c7094..d762d835a750 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00debug.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00debug.c
@@ -12,6 +12,7 @@
 
 #include <linux/debugfs.h>
 #include <linux/kernel.h>
+#include <linux/kref.h>
 #include <linux/module.h>
 #include <linux/poll.h>
 #include <linux/sched.h>
@@ -45,6 +46,8 @@ struct rt2x00debug_intf {
 	 */
 	const struct rt2x00debug *debug;
 
+	struct kref kref;
+
 	/*
 	 * Debugfs entries for:
 	 * - driver folder
@@ -193,19 +196,31 @@ static int rt2x00debug_file_open(struct inode *inode, struct file *file)
 {
 	struct rt2x00debug_intf *intf = inode->i_private;
 
-	file->private_data = inode->i_private;
-
 	if (!try_module_get(intf->debug->owner))
 		return -EBUSY;
 
+	kref_get(&intf->kref);
+	file->private_data = intf;
+
 	return 0;
 }
 
+static void rt2x00debug_intf_release(struct kref *kref)
+{
+	struct rt2x00debug_intf *intf =
+		container_of(kref, struct rt2x00debug_intf, kref);
+
+	kfree(intf->chipset_blob.data);
+	kfree(intf->driver_blob.data);
+	kfree(intf);
+}
+
 static int rt2x00debug_file_release(struct inode *inode, struct file *file)
 {
 	struct rt2x00debug_intf *intf = file->private_data;
 
 	module_put(intf->debug->owner);
+	kref_put(&intf->kref, rt2x00debug_intf_release);
 
 	return 0;
 }
@@ -647,6 +662,7 @@ void rt2x00debug_register(struct rt2x00_dev *rt2x00dev)
 
 	intf->debug = debug;
 	intf->rt2x00dev = rt2x00dev;
+	kref_init(&intf->kref);
 	rt2x00dev->debugfs_intf = intf;
 
 	intf->driver_folder =
@@ -715,9 +731,7 @@ void rt2x00debug_deregister(struct rt2x00_dev *rt2x00dev)
 	skb_queue_purge(&intf->frame_dump_skbqueue);
 
 	debugfs_remove_recursive(intf->driver_folder);
-	kfree(intf->chipset_blob.data);
-	kfree(intf->driver_blob.data);
-	kfree(intf);
 
 	rt2x00dev->debugfs_intf = NULL;
+	kref_put(&intf->kref, rt2x00debug_intf_release);
 }
-- 
2.34.1

