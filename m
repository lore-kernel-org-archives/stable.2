Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001020;
	b=1KIE1ncqNTcCEuU8UXxyybEurCunH+85D9eF/ArMP6W9zYjToWghXf/GoW83oon2s1rJ
	 /Ksbg01YHR8wKlrCq8BdbIigkeMFeOZgo9x1tyf3Nd0uGDjPC+n5a9s4N5n+sJM1b6/NE
	 +R9NOvdG4n8bBKa/ToOYjqIgFE6Nj7gx/D+xFxwOrDyfO6GMh1xHY/7I0lQG+5sp2j8nH
	 sh4ioPcYRfglEGDAp2hr4RrpeXsS8Ga4wsMj3ji2ghvv/GwY0+2JFOQH+iB1HrRDNpx0R
	 5ocZZFbYslHCO1vCyFvDkvuuKDAZNeR6L97MOXjgGtR+U810Op4SCCnpdrwKSzeYtQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001020;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=3iElj4ZI6jX7sfPr1gr2lNmmm96Ni2jWJbqiVr9dLhI=;
	b=RP4yJKycDu/wtPAyW9RqxLFLBuYxq4RpdRchSWgCBrIDgYbzLhRDBIuzPcEx2DOGO4zv
	 KjqYebJVb/K/5th11wklGHvxC6btXK/3Gg4z65qiJQmgzUSm9yo6eeRt69xce+9w/Gafh
	 ZwqOzpgMKPcGcHFho+gmRp2GH3JEhFIChokJwLrLb5l3A7qRWoSe+x9BEB6bC+ztKu2So
	 QT3njH8/GK+tkp7D0L7KHl15mJc3eTpF/lTwoAERR1zEs2S3XO+52D9l18gsOitu8D0Td
	 ocDkb9vEbNl4Nr7p/MUO9tIZmTi3zFsA6YIRiObU2bd5UbMLRy7Niq9ApaZ+ZBDTj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Q9aTnQMw;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC54606A31A;
	Fri, 11 Dec 2026 14:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Q9aTnQMw
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709ea30b8;
	Fri, 11 Dec 2026 22:56:53 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Richard Cochran <richardcochran@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] ptp: pch: init register_lock before registering the clock
Date: Fri, 11 Dec 2026 22:56:49 +0800
Message-ID: <20261211145652.1648804-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2659b6a9e03a1kunmb00c4d72e2d0c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQkIZVkoYSk9IS0oYHUgZGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Q9aTnQMwGaMLvyTpPftXqoFoDwOn6TQ4+hQn+8DSBMSvjnNkUpcao0CdgRJbnARCJAgIIHQ+HpY278Q5358HUM4vJXnBZg4ftsbfV6BViDIwdJ71n7LpTWnjZLtN2DQIONcfDyqzPIISMEVd7SzgFZZ74CT/ztIeHqagO4XklnU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=3iElj4ZI6jX7sfPr1gr2lNmmm96Ni2jWJbqiVr9dLhI=;
	h=date:mime-version:subject:message-id:from;

pch_probe() publishes the PHC device with ptp_clock_register() at
drivers/ptp/ptp_pch.c:475 and initializes chip->register_lock only
afterwards, at :479.  chip comes from devm_kzalloc_obj() (:455), so the
lock is all zero when the device becomes visible to user space:
ptp_clock_register() returns only after posix_clock_register() ->
cdev_device_add() has added the character device, so user space can open
the new clock as soon as its device node appears, and nothing serializes
that against the PTP chardev.

A clock_gettime() on FD_TO_CLOCKID() of a descriptor opened on the new
device inside that window reaches ptp_pch_gettime(), which calls
spin_lock_irqsave() on the zeroed lock (:376).  With CONFIG_PROVE_LOCKING
lockdep cannot use the key and shuts itself down:

 INFO: trying to register non-static key.
 The code is fine but needs lockdep annotation, or maybe
 you didn't initialize this object before use?
 turning off the locking correctness validator.
 CPU: 1 UID: 0 PID: 325 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  dump_stack_lvl+0x68/0xa0
  register_lock_class+0x6ae/0x7a0
  __lock_acquire+0xa1/0x1c40
  lock_acquire+0x187/0x2f0
  _raw_spin_lock_irqsave+0x40/0x60
  ptp_pch_gettime+0x3f/0xa0 [ptp_pch]
  pc_clock_gettime+0x99/0xf0
  __x64_sys_clock_gettime+0xda/0x160
  do_syscall_64+0x116/0x5f0
  </TASK>

On a kernel built without CONFIG_PROVE_LOCKING and CONFIG_DEBUG_SPINLOCK
the same call completes without a report: the zeroed raw lock reads as
unlocked, so while the window is open the lock excludes nothing.

Move spin_lock_init() before ptp_clock_register() so the lock exists
before the device is published.  ptp_clock_register() does not touch the
lock, and the new position depends only on chip, allocated earlier; the
error path is unchanged.

Found by a static analysis of probe() ordering in PTP drivers.

Fixes: 863d08ece9bf ("supports eg20t ptp clock")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/ptp/ptp_pch.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, using
the unmodified ptp_pch module built out of tree and bound to an emulated
vmxnet3 PCI device with driver_override (the guest has no EG20T).  A
kprobe module held ptp_clock_register() for 3 s, and on the second CPU a
program opened the new ptp device as soon as it appeared and called
clock_gettime(FD_TO_CLOCKID(fd)): the report above appeared in 3/3 runs
with the unmodified module.  With this patch applied the same test
reached the same window and made the same call, and gave no lockdep
report in 1/1 run.  No ptp selftest was run, since the guest has no
hardware clock of this type; the gettime path itself was exercised by
the trigger above.  Both module builds are warning-free at W=1 and with
default options, and checkpatch --strict is clean.  The order is the
same on master 07aa4b02beee, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/ptp/ptp_pch.c b/drivers/ptp/ptp_pch.c
index 68dfc48ad43b..9e1c795efde9 100644
--- a/drivers/ptp/ptp_pch.c
+++ b/drivers/ptp/ptp_pch.c
@@ -472,12 +472,12 @@ pch_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	}
 
 	chip->caps = ptp_pch_caps;
+	spin_lock_init(&chip->register_lock);
+
 	chip->ptp_clock = ptp_clock_register(&chip->caps, &pdev->dev);
 	if (IS_ERR(chip->ptp_clock))
 		return PTR_ERR(chip->ptp_clock);
 
-	spin_lock_init(&chip->register_lock);
-
 	ret = request_irq(pdev->irq, &isr, IRQF_SHARED, KBUILD_MODNAME, chip);
 	if (ret != 0) {
 		dev_err(&pdev->dev, "failed to get irq %d\n", pdev->irq);
-- 
2.43.0

