Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000775;
	b=2APRP5wA/uPdpxSGL2noEey7HaIO/UAqyJ4CmAwL+Lme1NLwKfjdBqFYKA+wBYY0DyFH
	 zd0TWhG0UqcWm0Zc3F6Mx0FmtoLMVJalchLqL2Y+5i9mjsbo0JJTk0faxFN3G/44H+mNn
	 dzpkUkZBmyk8yOHiiTqSFhUQhyKW1rKly1FHIExNYJYbNAj7NnZWZURcOisQ/BjQKQYWh
	 g2KagFQ4UO7PpSXERtI53zGxJLmEVa4IdQgTAQk07e2Li7mV3rNvBWnwrt9iploHdms9y
	 oO6kAgoJ6jsx8yH1UIUAiVkl1eyfkCenxhsLhgsgGkUoTLeWF2X9GeBDXoa73RUKYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000775;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=uZZXC+PpjBVUTpyXtTHisR1nOFTykjFtcenPdcco2D0=;
	b=XVvkB8YPl03eTnuzlhNlu6N4E6cnXFJIbvhhjOOYTazyWCASKTjx4wUfmJwnuoAYbn3t
	 3PuPqTP22y33fotaXJuA4cNlUJTaPRC6U6TfX4LDcGTy8Nk46B4eW2PzsnBMte/tIXZO3
	 9nRKVp/9VH7JduubaqOg+RY84M4G0wVCYKmntFbKiGvBu5Y5e8Priw833oA3ie2KiWb7q
	 8kyGM5Ps8FTjNCaz15gbsHIXl2dWEHJ0U6RYpoMosG7zT9r4fbLYiAFohgbU57V9widPc
	 jB/3HrLmIVIi+fI+rva3WqoR92SwKGdJq1ovMZnk0f+xyvb6JsG7RB5bkYS6v0ngQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="M/QPdzkn";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ABA606A327;
	Fri, 11 Dec 2026 14:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7ABA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=M/QPdzkn
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709e90404;
	Fri, 11 Dec 2026 22:52:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: "Jiangong . Han" <jiangong.han@windriver.com>,
	Kees Cook <kees@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] USB: usbmon: initialize mon_bus0 before cdev_add()
Date: Fri, 11 Dec 2026 22:52:40 +0800
Message-ID: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26597a29603a1kunm3ce9783ee2a88
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQkgaVklIQk5LSUhDQ0JCSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=M/QPdzknc3zetmszgzmHHMAUaIrRNQ3onO0bVyYwbHRNKQ4vRDyOXAjJW5Iftz/JR0UEJFngVisYKPEoLyBjGI27L69+GBTuSqBu/LsPc0DZ9zxOr9SVKLZ6TreoaWmsWTwxWjVcffZZFpR0b2uFxSkWDJ4V+l+9HoedQmqIelM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=uZZXC+PpjBVUTpyXtTHisR1nOFTykjFtcenPdcco2D0=;
	h=date:mime-version:subject:message-id:from;

mon_init() publishes the usbmon character device before it initializes
mon_bus0.  mon_bin_init() registers the device region with cdev_add()
(drivers/usb/mon/mon_bin.c:1425), and minor 0 becomes openable there,
while kref_init(), spin_lock_init() and INIT_LIST_HEAD() for mon_bus0
run in mon_bus0_init() (mon_main.c:305, the three calls at :309-311),
which mon_init() calls at :350, after mon_bin_init() at :347.

An open() of minor 0 in that window goes mon_bin_open()
(mon_bin.c:678) -> mon_bus_lookup(), which returns &mon_bus0 for 0
(mon_main.c:330) -> mon_reader_add(), which takes mon_bus0.lock (:41),
links into mon_bus0.r_list (:54) and takes mon_bus0.ref (:57).
mon_bus0 is a static object (:28) that is still all zero: the lock has
magic 0, and list_add_tail() adds to a head whose prev is NULL, so
__list_add() stores through a NULL pointer.

Observed on a v7.3 test kernel with CONFIG_DEBUG_SPINLOCK and the
unmodified usbmon module, with an open() of minor 0 in that window:

 BUG: spinlock bad magic on CPU#1, dd/87
  lock: mon_bus0+0x10/0xe0 [usbmon], .magic: 00000000, .owner: <none>/-1, .owner_cpu: 0
 CPU: 1 UID: 0 PID: 87 Comm: dd Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  do_raw_spin_lock+0x160/0x1b0
  _raw_spin_lock_irqsave+0x48/0x60
  mon_reader_add+0x29/0x1c0 [usbmon]
  mon_bin_open+0x1d0/0x270 [usbmon]
  chrdev_open+0x159/0x370
  path_openat+0x96d/0xe40
  __x64_sys_openat+0xd0/0x140
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f

Move the three initializations to the top of mon_init(), before the
first call that can expose anything.  They take no resources, so the
failure paths below them are unchanged.

Fixes: ecb658d387dc ("usbmon: bus zero")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/usb/mon/mon_main.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) with KASAN,
lockdep, DEBUG_SPINLOCK, DEBUG_LIST and BUG_ON_DATA_CORRUPTION, usbmon
built as a module from the unmodified v7.3 source.  A test module with a
kretprobe on cdev_add() held the insmod thread for 2 s after that call
returned, and opening minor 0 from the other CPU then reported "BUG:
spinlock bad magic" for mon_bus0+0x10, "list_add corruption. prev is
NULL." and "kernel BUG at lib/list_debug.c:25", with mon_reader_add()
and mon_bin_open() in the stack, in 3/3 runs.  With this patch applied
the same trigger opened minor 0 with no report, in 2/2 runs.
checkpatch --strict is clean, and the patch applies to master
07aa4b02beee, where the order is unchanged.

A reproducer is available privately on request.

diff --git a/drivers/usb/mon/mon_main.c b/drivers/usb/mon/mon_main.c
index 600c9de84c7e..c040ed6bec2b 100644
--- a/drivers/usb/mon/mon_main.c
+++ b/drivers/usb/mon/mon_main.c
@@ -306,10 +306,6 @@ static void mon_bus0_init(void)
 {
 	struct mon_bus *mbus = &mon_bus0;
 
-	kref_init(&mbus->ref);
-	spin_lock_init(&mbus->lock);
-	INIT_LIST_HEAD(&mbus->r_list);
-
 	mbus->text_inited = mon_text_add(mbus, NULL);
 	mbus->bin_inited = mon_bin_add(mbus, NULL);
 }
@@ -342,6 +338,10 @@ static int __init mon_init(void)
 	struct usb_bus *ubus;
 	int rc, id;
 
+	kref_init(&mon_bus0.ref);
+	spin_lock_init(&mon_bus0.lock);
+	INIT_LIST_HEAD(&mon_bus0.r_list);
+
 	if ((rc = mon_text_init()) != 0)
 		goto err_text;
 	if ((rc = mon_bin_init()) != 0)
-- 
2.43.0

