Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400987;
	b=uULqpKWBVpM2Kwi70EAwk8+t081hzsXoCwAPI0ZzAUq7KKwy43CyI68CaYtMhV9HZpgk
	 fD1eZHO3jBAcgGA7yuA5Yow19W61zkt6RHYY1dSypKhATAjwAY/qCZHGf3OtxnQGAQAKo
	 /HeyJlDvTUVt3mQjfgKSTrH9WFJoYnPxLsI8k8zkxSRkCv6nOepyPpdVJ5TrDYkU/xsUu
	 AVussU0or9LUfRbL+cCwFMQDClldVIKZRH2GVLKf4JFtJ1XKuaohPniYvM4FDBhXsRD/N
	 XLBEzH41XezMkksyB6iZ/REnw4lTwu+UtIeVU1zJ7pn1vi2U1gaj+XNsP3F2v/Hf+BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400987;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rQpea6+2ODqBR46AmmG9+KOFraQmo2fht2kqtNY5CjM=;
	b=ikyUnIwBp53kOinL/IlJbiURKPkno7necMSzOdBJfSF491qMlPn1S+iK28C3HeIGtXRp
	 NuoUtfAOvtwezBVRmJIR7RC2n3ZMIcRlm2tLqJCHlUrH2uCMBwhNxdVxufUOsj/xy3Uim
	 dCw8oesf+zKAfmZFP15ZclLRZCayP3AErnRRDp24ARNl48o+qmUr2xyUqV0szMp4XL18j
	 KefkcNVq3k1TeF/9b7EixPA94X2m7F1cMFwlB/o1lnfh4t3vv0eo2pjLTt7AADyTdRqdS
	 sZnRkc5veWwnx7F91VHXvWjYHXFislUBfVGEFZh4eU3AZEO6cmKD2TZvfWGrFkr7p5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9EE4606A69A;
	Fri,  4 Dec 2026 16:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EE4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=rQpea6+2OD
	qBR46AmmG9+KOFraQmo2fht2kqtNY5CjM=; b=HNyhkyptHlLsmN7FUznc0B/jOZ
	GXjhHiS0GZ8wETgudy+pmH3Up68aljU6rshpTeByAQqe9ELfFlvM/euIhCKqubOL
	+OPyo8rp97EcIAZz/6wfVfAA/pjN9H1a8zGLsimunTp5J/elY85S6SoWVt52WnK1
	yDnpZAONZnQ/jdlkc=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBGZftV5xJrdtWNAg--.7090S2;
	Sat, 05 Dec 2026 00:16:22 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] wifi: rt2x00: fix debugfs file release after device removal
Date: Sat,  5 Dec 2026 00:16:21 +0800
Message-Id: <20261204161621.17239-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBGZftV5xJrdtWNAg--.7090S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAr4DAF4rCrykJry7Aw47Jwb_yoWrXF1kpa
	n8CayYyrWDJr43urZ7Aa1avFyS9as3KrWUZrWIvw1YyrsagryrtFy0yFyS9Fs8ur1kAr1U
	Xa18trWjkrZ8A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_
	Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU0_uctUUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0JawAAsW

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

Fixes: 181d6902b6ba ("rt2x00: Queue handling overhaul")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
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

