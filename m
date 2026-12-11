Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016906;
	b=XWjid1zqMyC3MmXyXJSW4KXAlHB0dGO2v9jNpICKyxo6ufYchwMd0/enCaCr4bFtLudQ
	 +29GYf7hgcv11AXGcXPDdEYun1G5kyVCbymcsUuhJIYI0uCu8FM8T4Kzi44r7MHHz+a9S
	 egCur3aXN0dZ4dpcw2pW0BUyDuqz/+NqhHBu4dNlrQtsBYP/FW1ZGHy4LSG5ZbOsr/nXk
	 QOvElq60Hh2yq9/c7uMw/K2Tw93fNqbOUp1SH1pRv5ynYjL54THaPb1P3DYF+BNXl9AgN
	 OZM/4ym9a4poaIunCB0GD5/U8rYYQ8r2M3kJVRgyr+KH2a8nppHiwOVkUK80yRCwH+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016906;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=shAxOTPw1B+bAGJJlYdTr0LsZ3rItPtloQnXNs0rMSo=;
	b=maxlxBbheRFqxzKTdaydF7G47xMFNQ/LotapU3WL/kaA2HB4p4EgxHQ0OmlvP6p5VsvL
	 062+zwO5A5SXHPDrihUNuGw5l234HD+WJZHKnVOgTFIPfLaTxJd+61GSmz8XAc6cPxeP0
	 bQK0bNQtLD+c6cm7VWkeJgRbBvi4PIyFKOEScdsPsmtn72nJ601bqvsfz+7k1ts0nhtvA
	 h+P8TbpTCltQigQ1uXi5FxSjNO2y3XvodSTagL6qFRE2z6GTI1uHKoLYQr+uBgqNhf99t
	 RN2ZHIiW+dvqGY4MzLETFZ7/IMW5SysP+SXNi60MhoKlS/tXeETH1KPBGIOlPUiX76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MEyR8442;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D95606A31A;
	Fri, 11 Dec 2026 19:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MEyR8442
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2c52d7;
	Sat, 12 Dec 2026 03:21:42 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Peter Chen <peter.chen@kernel.org>,
	Pawel Laszczak <pawell@cadence.com>
Cc: Roger Quadros <rogerq@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: cdns3: fix NULL deref in cdns_role_stop() during probe
Date: Sat, 12 Dec 2026 03:21:40 +0800
Message-ID: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2668ddab403a1kunm5d9ea281ec7f5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSENLVh5KHk1PGUxOQ0JJHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=MEyR8442hsnf3OQ3BxhnvP5svJQevVOfbGktcYgEYi4A27j3LaE/rUQC/nfiPeLr/V2/OdTNVLYu/yj4xgPZ5H1sV4csRlncwLemNQYy48PljxE/mcPJbmjFo5WDARzdMVn/YGUSu5Bn/RgTqnb0WU/yHl6tazPzb2s45rciADM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=shAxOTPw1B+bAGJJlYdTr0LsZ3rItPtloQnXNs0rMSo=;
	h=date:mime-version:subject:message-id:from;

cdns_init() registers the USB role switch at drivers/usb/cdns3/core.c:439
with allow_userspace_control set, so /sys/class/usb_role/*/role becomes
writable as soon as usb_role_switch_register() returns.  cdns->roles[] is
filled later: cdns_idle_init() stores the idle role driver at
core.c:279, called from core.c:114, and cdns_core_init_role() runs only
after cdns_init() has returned (drivers/usb/cdns3/cdns3-plat.c:169 and
cdns3-plat.c:175).  cdns comes from devm_kzalloc_obj(), so
cdns->roles[USB_ROLE_NONE] is NULL from the registration until
cdns_idle_init() fills it.  Between core.c:439 and that point lie only the
wakeup irq request at core.c:447, cdns_drd_init() at core.c:456 (ioremap
and register reads/writes) and the spin_lock_init() at core.c:460, so the
window is short rather than blocked on any outside event.

A write to the role attribute inside the window reaches cdns_role_set()
(core.c:378), which calls cdns_role_stop() with
cdns->role == USB_ROLE_NONE.  cdns_role_stop() reads
cdns->roles[role]->state at core.c:61 without checking the pointer
first, so it dereferences NULL + 0x28, the offset of state in struct
cdns_role_driver, and the writing task is killed by an oops:

 BUG: KASAN: null-ptr-deref in cdns_role_stop+0x53/0xe0 [cdns3mod]
 Read of size 4 at addr 0000000000000028 by task repro/86
 Call Trace:
  <TASK>
  cdns_role_stop+0x53/0xe0 [cdns3mod]
  cdns_role_set+0x9f/0xe0 [cdns3mod]
  usb_role_switch_set_role+0x6d/0xd0 [roles]
  role_store+0x85/0xf0 [roles]
  kernfs_fop_write_iter+0x1f3/0x2b0
  vfs_write+0x5fd/0x7d0
  ksys_write+0xc9/0x160
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000028
 RIP: 0010:cdns_role_stop+0x53/0xe0 [cdns3mod]

cdns_role_start() has had the matching check (core.c:39) since the
driver was added, and both functions are called one after the other from
cdns_role_set(); the stop side never got one.  The role attribute is also
writable by whoever holds the role switch through the role-switch class,
not only through sysfs.

Return early from cdns_role_stop() when the slot is empty, as
cdns_role_start() already does.  Inside the window this only skips the
stop call; cdns_role_set() then runs cdns_role_start(), which reports
-ENXIO for the same missing slot.  Outside the window nothing changes: a
slot holding a role driver is never NULL.

Fixes: 7733f6c32e36 ("usb: cdns3: Add Cadence USB3 DRD Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/usb/cdns3/core.c | 3 +++
 1 file changed, 3 insertions(+)

Tested in a QEMU guest on a 7.4-rc6 kernel with KASAN and lockdep.  The
driver is built unmodified from that tree as a module; a stub module
registers a platform device named "cdns-usb3" with three dummy IRQs, 16 KB
of reserved memory as its three MEM resources, and the usb-role-switch
property.  A kretprobe on usb_role_switch_register() then holds the probe
for 2 s, and a second CPU writes "device" to the role attribute inside
that window: the report above in 3/3 runs.  Without the kretprobe the
window lasts from usb_role_switch_register() to cdns_idle_init() and was
not measured here.  With this patch applied, no report in 1/1 run, and the
write returned -ENXIO.  checkpatch --strict is clean and the patch applies
to master b3b75d4f18c4.

A reproducer is available privately on request.

diff --git a/drivers/usb/cdns3/core.c b/drivers/usb/cdns3/core.c
index 0c455a46a8f9..792df0b944fe 100644
--- a/drivers/usb/cdns3/core.c
+++ b/drivers/usb/cdns3/core.c
@@ -58,6 +58,9 @@ static void cdns_role_stop(struct cdns *cdns)
 	if (WARN_ON(role > USB_ROLE_DEVICE))
 		return;
 
+	if (!cdns->roles[role])
+		return;
+
 	if (cdns->roles[role]->state == CDNS_ROLE_STATE_INACTIVE)
 		return;
 
-- 
2.43.0

