Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852614;
	b=TPQNS2byEnJJcY2YnIgiXmC1d7WA0OD/zVILjHdq9xvAzmyjvXoKZR8IxnX81Mz6Pm0L
	 xupcdjgjZbOC9LQdKrf5rcedB7vwlkFgdfLf2m6PbIhIRQ8GQIbgvulx13ZqBDDq1+0qr
	 +hqDUQr4rh+Rfn307uDzoQm0u8L13MsLir9uWI+3uuMmX2HykStYr10sL8t5U/TUUzlMR
	 TcGSYIZFbqrjx298yw3cphKSZnBQSQhFBRpsg8eCMOcfk3T9HweWBUfkUsSGtMvKaddpX
	 eaglwMphqxHNgiiEh2/SEVumw7BdsP9u4ngA3WFGUWRAtuM4O+rBcXV3PKfMIOKzZKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852614;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=UlKnoTJgMJRPdNb98xNdOm98jOgyTaLJAuvsKvalFI0=;
	b=BaMl7CjhZMxPrVktYldVJUQ03JENiIRAbatiX6jBJ+TZ1gO585dMku/g0D3dpUuJkBaZ
	 T07urgc/zb+uarhgKeQ1z548HA3i5s1Y8eXCLxGHWYEPDtMsIE34CaO5MZS92v/96v/kK
	 jiBWFiiLrA6IDxac55IY8c8sV+lIIQMKAJ9aHH/hiForjO2XE8bZRE2JW27zpIq1BZOCq
	 QotCxS6pgJiNYTuFBPEaMs/A8xtLEXUGa8ABQbt6xek5NsutRFCiYcq3ugqsBFMRPCcAs
	 jqMx6fgeWPb40o/8noZ2OLhlnnXsmO2yt2lja6SvMljfic1OIlUmcqSLOq2IA4kKInQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GqjpZuHM;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F68A606A31A;
	Wed,  9 Dec 2026 21:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F68A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GqjpZuHM
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70597d40c;
	Thu, 10 Dec 2026 05:43:28 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Fei Li <fei1.li@intel.com>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shuo Liu <shuo.a.liu@intel.com>
Subject: [PATCH] virt: acrn: set up the ioreq handler before /dev/acrn_hsm
Date: Thu, 10 Dec 2026 05:43:03 +0800
Message-ID: <20261209214304.1045803-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25cc2ee0603a1kunme15e98005f5dd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQkIdVktLGkwZSR1PHh4fHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GqjpZuHMC0hVTuBySujt23Xvu/wleoGph0pfZHz2iGm5CZ4pMnS9Q3D4eE404NV1ET/2k9uUUpJC2FEfugqs9pLJo16K6rJke1j/eyP4hn72MsFrqz/mLp/Kre83WQciNIzYSrXoz6g2WGG/Jp3QF2M5mzY6lW+BE2IcHeZN5Vc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=UlKnoTJgMJRPdNb98xNdOm98jOgyTaLJAuvsKvalFI0=;
	h=date:mime-version:subject:message-id:from;

hsm_init() publishes /dev/acrn_hsm with misc_register() and only then
calls acrn_ioreq_intr_setup(), which registers the hypervisor upcall
handler (acrn_setup_intr_handler()) and allocates the ioreq_wq
workqueue.  ioreq_wq is a file-scope static in drivers/virt/acrn/ioreq.c
and stays NULL in between.

Once misc_register() has added the device, a process on another CPU can
open /dev/acrn_hsm and run the ioctl sequence ACRN_IOCTL_CREATE_VM,
ACRN_IOCTL_CREATE_IOREQ_CLIENT, ACRN_IOCTL_DESTROY_IOREQ_CLIENT while
hsm_init() is still between the two calls.  ACRN_IOCTL_DESTROY_IOREQ_CLIENT
reaches ioreq_pause(), which calls drain_workqueue(ioreq_wq); with
ioreq_wq still NULL, mutex_lock(&wq->mutex) dereferences the NULL
workqueue and oopses, killing the task that called the ioctl.

Trace from the v7.3 KASAN test kernel with an unmodified acrn module; a
test module holds hsm_init() for 2 s right after misc_register() and
fakes the hypercall returns, so a program on a second CPU can run the
ioctl sequence inside the window:

  BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
  Read of size 8 at addr 0000000000000078 by task repro/81
  CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1
  Call Trace:
   <TASK>
   __mutex_lock+0x109/0x1500
   drain_workqueue+0x28/0x1c0
   acrn_ioreq_client_destroy+0x38/0x260 [acrn]
   acrn_dev_ioctl+0x9b9/0xed0 [acrn]
   __x64_sys_ioctl+0xc6/0x110
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>
  BUG: kernel NULL pointer dereference, address: 0000000000000078
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x78 is &wq->mutex + 0x58 with wq == NULL: the mutex_lock() at the top
of drain_workqueue().  On a kernel without KASAN the same call
faults and the ioctl task is killed by the oops.

Move acrn_ioreq_intr_setup() before misc_register() so the upcall
handler and the workqueue exist before the device node appears.  The
failure paths stay correct: when the workqueue allocation fails,
acrn_ioreq_intr_setup() releases the upcall handler itself, and a
failing misc_register() now rolls both back through
acrn_ioreq_intr_remove(), whose destroy_workqueue() is skipped while
ioreq_wq is NULL.

Fixes: 72f293de3ff4 ("virt: acrn: Introduce I/O request management")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/virt/acrn/hsm.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

Tested in a QEMU/KVM guest on a v7.3 test kernel with KASAN and lockdep,
with the acrn module built from the unmodified v7.3 sources (the two
hypervisor upcall helpers the guest kernel does not provide are supplied
verbatim from arch/x86/kernel/cpu/acrn.c, since CONFIG_ACRN_GUEST is
off).  A test module holds hsm_init() for 2 s right after misc_register()
and fakes the hypercall returns, so a program on a second CPU can run
the open/ioctl sequence inside the window: the report above came out in
3/3 runs with the unmodified module.  With this patch applied the same
test gave no report in 1/1 run and the test program exited normally.
The module builds with no warnings before and after the patch (extra
kbuild warnings enabled); checkpatch --strict is clean.  The hsm_init()
order is the same on master b83b037f934e, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/virt/acrn/hsm.c b/drivers/virt/acrn/hsm.c
index 0c0a5504fc4e..e48131c237bf 100644
--- a/drivers/virt/acrn/hsm.c
+++ b/drivers/virt/acrn/hsm.c
@@ -511,16 +511,16 @@ static int __init hsm_init(void)
 	if (!(cpuid_eax(ACRN_CPUID_FEATURES) & ACRN_FEATURE_PRIVILEGED_VM))
 		return -EPERM;
 
-	ret = misc_register(&acrn_dev);
+	ret = acrn_ioreq_intr_setup();
 	if (ret) {
-		pr_err("Create misc dev failed!\n");
+		pr_err("Setup I/O request handler failed!\n");
 		return ret;
 	}
 
-	ret = acrn_ioreq_intr_setup();
+	ret = misc_register(&acrn_dev);
 	if (ret) {
-		pr_err("Setup I/O request handler failed!\n");
-		misc_deregister(&acrn_dev);
+		pr_err("Create misc dev failed!\n");
+		acrn_ioreq_intr_remove();
 		return ret;
 	}
 	return 0;
-- 
2.43.0

