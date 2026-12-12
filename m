Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050374;
	b=BVs5m2IXjVgBQR1lBvV/HFMmcLxZL3leqtsVAE+z//Wyx2TAd1cYrTYPIleYz6W8Ab73
	 Q4EcdF/hne2NHyzPVzm/ZXZ5NXPSq7S7F7bkwgutSgwob4prOvIXoKGQqys+NXpm2dtK/
	 DZYyG5IXPHz9bzQLqEIPCGCvP1A6aTtgxhobbuOBroOjXMn0CtkfJGzJihBhuxVqnalGJ
	 5EQ3bVEKPmiPUMC3+A9BYkwPr0qjJnuFeA9ItJS9CCqWCXuKU38HefaM2/1hTQSc+eb9E
	 Vdd1ZT7q6ct8FhoN5DT/Wdevjsr4pAsjL4V1p7zRX3CYyqvBNhRr5MnpbCmWpwMHkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050374;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fip4vNV30ficohKf9Ica0ws3SyD9iiaZCqzMFJq/hU8=;
	b=zL6j0p6O6zTq76K6u0grSlMB4hUIa8AHYBHyBoq5L9/7S7WqGiAi9xmkDWJmyRnlkHeu
	 5M3o46ztb/s4RGCSWsmFLvwit0pV4EeiUjGOj9vMTVoBYAC3aWI+Bzza84k0yQxe30HA6
	 M6geH0eRcPba+miWioZJsh70jCo6Dflr86xSJlq107zEkiiOSQ9R4/Ch2AxKa/wcjm80U
	 CV2xtW758fuifncrO7UFEwzsFirIJ3/xFIwl3x9RqblE8dV6enGZJkxwAaAXG191r5QYx
	 KRNTQoliEkZSNP4SYeWZlNfy7yyS4JiZIUu8F0RpY0mwScPBJfARlHHOeuV2xvpz+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=a7+a0Wdx;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CD5606A31D;
	Sat, 12 Dec 2026 04:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=a7+a0Wdx
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa1aa1f;
	Sat, 12 Dec 2026 12:39:30 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	linux-sound@vger.kernel.org
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] soundwire: master: set md->bus before device_register()
Date: Sat, 12 Dec 2026 12:39:26 +0800
Message-ID: <20261212043928.2933393-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688c880903a1kunm1ff8584c103305
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHklDVhhMT0kYT0lJS0sfSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=a7+a0WdxXbeLSbX+S/WFH8+7CxKpKn03AOuwVDdYUELEH33YfWXe6M5OkTqSjVc4kB1zaNcvcYH+CqDMQQb3Ol2h+tdBp3WQbqFiC3Tk4oN1fos+EL6w0jJ/McTISMdn6c7z+Kx5F5IeumD662e4P3rB1qFZ58wf/OoWNkQR3ts=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=fip4vNV30ficohKf9Ica0ws3SyD9iiaZCqzMFJq/hU8=;
	h=date:mime-version:subject:message-id:from;

sdw_master_device_add() attaches the master_node_groups attribute
group to the device and calls device_register() before md->bus is
assigned.  device_add() creates the attribute files and emits the
KOBJ_ADD uevent before it returns, so the "revision", "clk_stop_modes",
"clock_frequencies" and the other master sysfs properties become
readable while md->bus is still the NULL returned by kzalloc_obj().

The show callbacks (revision_show() and friends) dereference
md->bus->prop.* with no guard, so a read of any of these attributes
during that window is a NULL pointer dereference and oopses the
reader.  The attributes are 0444, so any local user who reads one of
the new /sys/devices/.../sdw-master-N-M files in that window can do
this; a uevent handler reacting to KOBJ_ADD lands naturally at the
edge of the window.

Trace from a v7.3 KASAN test kernel with the soundwire-bus module
built from unmodified sources.  A test module calls
sdw_bus_master_add() for a platform device parent while a kretprobe
holds device_register() for 1 s; the reader, pinned to the same CPU
as the probe, reads the new revision attribute once the hold ends,
while md->bus is still NULL:

 BUG: KASAN: null-ptr-deref in revision_show+0x30/0x50 [soundwire_bus]
 Read of size 4 at addr 0000000000000278 by task cat/80
 CPU: 0 UID: 0 PID: 80 Comm: cat Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  revision_show+0x30/0x50 [soundwire_bus]
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  do_splice_direct+0xe8/0x160
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000278
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x278 is offsetof(struct sdw_bus, prop) plus the offset of the
revision field in struct sdw_master_prop, taken from a NULL md->bus.

Assign md->bus before device_register() so the attributes always find
the bus pointer set.  The assignment only needs the function argument
bus, which is already valid at that point; the device_register()
failure path only drops a reference and does not need changes, and
bus->dev / bus->md keep their original position on the success path.

Fixes: 7ceaa40b930e ("soundwire: bus_type: add sdw_master_device support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 KASAN + lockdep kernel, with the
soundwire-bus module built out of tree from the unmodified v7.3
soundwire sources: a test module creates a platform device parent
(sdw-stub.0) and calls sdw_bus_master_add() with bus->ops == NULL, so
the master device and its attributes stay visible after the call
fails; a kretprobe holds device_register() for 1 s and the reader is
pinned to the same CPU as the probe, so it runs once the hold ends,
still before "md->bus = bus".  On the unmodified module this produced
the report above in 3/3 runs; with this patch applied the same test
read the attribute normally, with no report, in 1/1 run.  The natural
window without the kretprobe hold was not tested.  master.c compiles
under W=1 with zero C warnings, before and after the patch; that run
builds the single file and stops at modpost, so it never links a
module, and the soundwire-bus module loaded in the guest was built
with the default options.  On current master the order of
device_register() and "md->bus = bus" is unchanged; on that tree only
git am and checkpatch --strict were run, no build or runtime test.

A reproducer is available privately on request.

 drivers/soundwire/master.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/master.c b/drivers/soundwire/master.c
index 440bfc52ccba..4a75c6d9deb8 100644
--- a/drivers/soundwire/master.c
+++ b/drivers/soundwire/master.c
@@ -147,6 +147,9 @@ int sdw_master_device_add(struct sdw_bus *bus, struct device *parent,
 
 	dev_set_name(&md->dev, "sdw-master-%d-%d", bus->controller_id, bus->link_id);
 
+	/* add shortcuts to improve code readability/compactness */
+	md->bus = bus;
+
 	ret = device_register(&md->dev);
 	if (ret) {
 		dev_err(parent, "Failed to add master: ret %d\n", ret);
@@ -158,8 +161,6 @@ int sdw_master_device_add(struct sdw_bus *bus, struct device *parent,
 		goto device_register_err;
 	}
 
-	/* add shortcuts to improve code readability/compactness */
-	md->bus = bus;
 	bus->dev = &md->dev;
 	bus->md = md;
 
-- 
2.43.0

