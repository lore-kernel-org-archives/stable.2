Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047250;
	b=OOdMN8lxkJCWCP+SHCAf85PZDnCHY14HtWsveQ2RgNbMzVla+mFWZbk5E/IQtz+O8gJ6
	 /stnejNqOH6YIXZ2a6jaPhkKSWYzhXkbseXBD9s0pGN7w8Y2l8EwpOST5wRO7cYYDdMfL
	 HHZfHDpV1IielP/pj2eclzKErPvsS8NNBkxYkipCFX0CPPH8eY72Eue4xbx9/7o0Sw6nx
	 xMOurwyWPM8YBij3VhLpsn+JMYHE6Dxb6xe3zHqfh1X+3r05m8PidEKAlnj9UOLw5YstS
	 WvEOSQUSmZbTYrHwJhTddSSJCxTWM8K9Aj0uvj/5bj8Vy8+Bnc9iJH0gKFO6BqTXW+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047250;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=lEdpwKpo/AttIQWuP5+ObNcS3ufQidq99bw8pX+ApxA=;
	b=kN1Q4hrv6YEtWu/biSqkoawSIfS+hcBQVsotY+U8MxxznAfD2KNTbmyINMrl5ZgIA4Hs
	 wbnTFni8PinwBdF0qrRh4/4jS1FOhaZj6Rul2x4MmxERu8lu0sSQtwNAPz9kUpYo+hPeU
	 C+7wr8IaXnSUxj4kkwU2eECADHYpteCenZp3SIKeODvB6CplA/ANez6VCVCV4Q89s7dLi
	 s5OePzsUAK8AqBi8x8hEM3i5cy965v7M9o/2HGMSi6lGVwYAHdmT4nHnuvCY6YI+X9U31
	 YFgRM8x6Do0l6gx9rDtm3zhW4o3NwTCXP1FD8anl9q+apAiP79SqyBy5KEZEGYoyPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IryhhuEu;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBCB606A31A;
	Sat, 12 Dec 2026 03:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBCB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IryhhuEu
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9729a2;
	Sat, 12 Dec 2026 11:47:25 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jochen Friedrich <jochen@scram.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: cpm: request the IRQ after mapping the registers
Date: Sat, 12 Dec 2026 11:47:22 +0800
Message-ID: <20261212034723.2882734-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685cd9bd03a1kunm05f9c89210083e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHkpNVhhPThofHx8ZGh8fSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=IryhhuEuS4fy4vOPi2C2NUEi/woNp7Zvofh9JjWKjK0KkGAQRyH8e/W5/a2vaqOuCmrXKuvBCK4efo9Iz2FhVAluMCZ8/uepmzwsjcg0zrHWMAuYjmRdT5kLA/HL6+zkxkh4z4lZtPDLZCDtpsS9Xf12nFLaW8hzXRGc7f1gNYM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lEdpwKpo/AttIQWuP5+ObNcS3ufQidq99bw8pX+ApxA=;
	h=date:mime-version:subject:message-id:from;

cpm_i2c_setup() calls request_irq() at drivers/i2c/busses/i2c-cpm.c:442
before cpm->i2c_reg is assigned at :486, while the handler dereferences
it: cpm_i2c_interrupt() loads cpm->i2c_reg at :125 and reads
in_8(&i2c_reg->i2cer) at :128, an access to offset 0x10.

The line is not left masked by request_irq().  __setup_irq() runs
irq_startup() at kernel/irq/manage.c:1773 unless IRQF_NO_AUTOEN is set,
which on the CPM1 PIC ends in cpm_unmask_irq() setting the vector's
mask bit back (arch/powerpc/platforms/8xx/cpm1-ic.c:26-32), and installs
the action at :1796 before returning.  cpm comes from kzalloc_obj(), so
cpm->i2c_reg is NULL throughout the window between :442 and :486.  An
I2C interrupt that is pending or arrives inside that window reaches
cpm_i2c_interrupt(), which has no NULL check on the pointer, and the
read at NULL + 0x10 faults in interrupt context.

Request the interrupt at the end of cpm_i2c_setup(), after the parameter
RAM setup, the register mapping and the writes that clear i2cmr and
i2cer.  Everything request_irq() needs is already set up at that point:
cpm->irq, cpm->adap and cpm->i2c_wait are ready earlier in the function.
As the request is now the last step, the two failure paths above it have
no interrupt to release and return directly, a failed request goes to
out_muram so the mURAM/DPRAM buffer allocated before it is released, and
the out_irq label is removed.

With the unmodified driver, the fault reads:

  BUG: kernel NULL pointer dereference, address: 0000000000000010
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
  RIP: 0010:cpm_i2c_interrupt+0x38/0x70 [i2c_cpm_driver]
  RAX: 0000000000000010 RBX: ffff88800bce8000 RCX: ffffffffc001006d
  CR2: 0000000000000010
  Call Trace:
   <IRQ>
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   handle_level_irq+0x120/0x250
   </IRQ>

RAX holds the NULL pointer plus 0x10, the offset of i2cer in struct
i2c_reg, and CR2 matches it.

Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
driver was built from an unmodified v7.3 source file; on x86_64 the
PowerPC MMIO accessors were mapped to the generic raw helpers, and the
device came from a synthetic "fsl,cpm1-i2c" node with a fake IRQ
domain.  A kretprobe held request_irq() for 3 s and a test module
injected the I2C interrupt in that window: the unmodified driver
reported the oops above in 5 of 5 runs.  With this patch applied the
same test gave no report in 3 of 3 runs and the probe completed.
checkpatch --strict is clean, and the patch applies to master
b3b75d4f18c4.

A reproducer is available privately on request.

diff --git a/drivers/i2c/busses/i2c-cpm.c b/drivers/i2c/busses/i2c-cpm.c
index 2cb6a233d313..4ccc5dd79ef2 100644
--- a/drivers/i2c/busses/i2c-cpm.c
+++ b/drivers/i2c/busses/i2c-cpm.c
@@ -438,18 +438,10 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 	if (!cpm->irq)
 		return -EINVAL;
 
-	/* Install interrupt handler. */
-	ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
-			  &cpm->adap);
-	if (ret)
-		return ret;
-
 	/* I2C parameter RAM */
 	i2c_base = of_iomap(ofdev->dev.of_node, 1);
-	if (i2c_base == NULL) {
-		ret = -EINVAL;
-		goto out_irq;
-	}
+	if (!i2c_base)
+		return -EINVAL;
 
 	if (of_device_is_compatible(ofdev->dev.of_node, "fsl,cpm1-i2c")) {
 
@@ -478,8 +470,7 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 
 	} else {
 		iounmap(i2c_base);
-		ret = -EINVAL;
-		goto out_irq;
+		return -EINVAL;
 	}
 
 	/* I2C control/status registers */
@@ -576,6 +567,12 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 	out_8(&cpm->i2c_reg->i2cmr, 0);
 	out_8(&cpm->i2c_reg->i2cer, 0xff);
 
+	/* Install interrupt handler. */
+	ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
+			  &cpm->adap);
+	if (ret)
+		goto out_muram;
+
 	return 0;
 
 out_muram:
@@ -595,8 +592,6 @@ out_ram:
 		iounmap(cpm->i2c_ram);
 	if (cpm->version == 2)
 		cpm_muram_free(cpm->i2c_addr);
-out_irq:
-	free_irq(cpm->irq, &cpm->adap);
 	return ret;
 }
 
-- 
2.43.0

