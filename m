Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087639;
	b=Vmww6EX/P3INwt9VMe/JOPttJYqxeWuhDgOVWYoWED6mdz738ZhTMPKYmOks+RgNu+lr
	 VXbYJeBwK1tEzZiVgrI31CDKM1HIpXmyxiSMto4Z0oPxKmaUeuSZ/JHuTeWenPU/X+a2z
	 npytCw3vjqn9MFaQ6NdmYbAOl4gnIkJveYsJzIZKjXp7ZDN6n1eXjRypWvamfuLu8aBP9
	 6Nruxe3IkaB2gW7/b2OzAMkM3JgAUNCu5KiIwPEwuIbHratdbpmmEEmbh5+I2TtKn557O
	 U7SlB4+I7zgTHwjn2tmgo0yr4KUBpqSc+A7YdZ9SAjbiVYXurbkoMKgogPvp5IiStHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087639;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tmG1nOEoIPVRQwCEguini3ZG35nsTMqGXptTWSkWLVQ=;
	b=gi2iBtjaxgp/bZ0PRRPhrmR9ZZzXXE2uGuFex5u6U8j+IG/Sagu3hdXmW/EtkYm/Mby9
	 6/2/g8hpE2PaAiDv2U47qpvGI2A1FFawDoiNXuWk3W5r6AlWstuOy1GTuWcBJFnq2kUqc
	 wsRETDlJjSkSOHIKzIPYYjTwpYs7Z5ScCUh/ePWpI1lwTiaPE/fUKvESSTUSRdNjReRoL
	 2bvF9iuxQdvJ3vevfudNkaLsXOMVN5uRyrTH1tSu3Ip5+ZGm/IOVOP/hn44PxFs8SARNy
	 dQMlym565L2RHqeOAsbN9PxjXWNMs33BzWsnxE3L+uRZ6qCsDWHZ0WNL+JX92NbwvBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h1oSSCRb;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC362606A31A;
	Sat, 12 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC362606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h1oSSCRb
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b061899;
	Sat, 12 Dec 2026 23:00:35 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Kees Cook <kees@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] virt: fsl_hypervisor: initialize lists before misc_register()
Date: Sat, 12 Dec 2026 23:00:32 +0800
Message-ID: <20261212150033.3832595-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ac5261b03a1kunm32ef0ca6120d4f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0tOVk1JT0MeSRkaS0xDGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=h1oSSCRby1dIwCFjlZTxeCdi53yjMuhSSklXDt5G7eaDKRIUk9FU66+qskxjwTKnUyaDnL1dZj94c3xZtKnFGh514SB0n5yM+iRUOZOuoh1SZLA7d8av+zqBoLenG1qzSDPZGy1pTTCUeZYrr70ZevBw8t3Ug+miwL2+1zo+sQ4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=tmG1nOEoIPVRQwCEguini3ZG35nsTMqGXptTWSkWLVQ=;
	h=date:mime-version:subject:message-id:from;

fsl_hypervisor_init() calls misc_register() before INIT_LIST_HEAD() on
db_list and isr_list.  misc_register() creates /dev/fsl-hv, so the
device can be opened while both lists are still zeroed .bss.  The
first open runs fsl_hv_open(), whose list_add() on db_list trips the
NULL next pointer:

 list_add corruption. next is NULL.
 kernel BUG at lib/list_debug.c:27!
 Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
 Call Trace:
  <TASK>
  fsl_hv_open+0x9b/0x110 [fsl_hypervisor]
  misc_open+0x1a0/0x1f0
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  do_syscall_64+0x116/0x5f0
  </TASK>

Without CONFIG_DEBUG_LIST the same list_add() writes through the NULL
list head and faults as well.  Move both INIT_LIST_HEAD() calls before
misc_register(); they have no failure path and no other initialization
depends on their position.

Fixes: 6db7199407ca56f55bc0832fb124e1ad216ea57b ("drivers/virt: introduce Freescale hypervisor management driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/virt/fsl_hypervisor.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

Tested with a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
driver was built out of tree from the unmodified v7.3 source, with
asm/fsl_hcalls.h supplied as a stub and a test module installing a
/hypervisor device tree into of_root; a kretprobe on misc_register()
held the load for 1.5 s, and a process on the second CPU opened
/dev/fsl-hv in that window:

- unmodified driver: list_add corruption and the BUG above, 3/3 runs
- with this patch applied: open succeeded, no report, 1/1 run

The source builds with no warnings before and after the patch (powerpc
cross build with W=1 V=1, mpc85xx_smp_defconfig, gcc 13.3).
checkpatch --strict is clean.  On master b3b75d4f18c4 the order is
unchanged and the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/virt/fsl_hypervisor.c b/drivers/virt/fsl_hypervisor.c
index f472c94806da..fd47b55ab1de 100644
--- a/drivers/virt/fsl_hypervisor.c
+++ b/drivers/virt/fsl_hypervisor.c
@@ -824,15 +824,15 @@ static int __init fsl_hypervisor_init(void)
 		return -ENODEV;
 	}
 
+	INIT_LIST_HEAD(&db_list);
+	INIT_LIST_HEAD(&isr_list);
+
 	ret = misc_register(&fsl_hv_misc_dev);
 	if (ret) {
 		pr_err("fsl-hv: cannot register device\n");
 		return ret;
 	}
 
-	INIT_LIST_HEAD(&db_list);
-	INIT_LIST_HEAD(&isr_list);
-
 	for_each_compatible_node(np, NULL, "epapr,hv-receive-doorbell") {
 		unsigned int irq;
 		const uint32_t *handle;
