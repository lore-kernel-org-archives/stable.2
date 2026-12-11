Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002509;
	b=ckW4yPzKf9vPgKBHV2Sn50upGRSAh0dP6WPxmp4UNorT4s6rvXpkySbDsXe1wLGIlu5r
	 vmetoENnShC4ESvn9AK46I3IuNiFK0sdBVBMxF++rppAlUx1z+wWxNfTT6zyk4ie7QBDq
	 IUQKnDKXC/aIkIj0yg6yLeMX+AG9rVHt4ZMAFBku1Kzvy1qdipDcpkhua9RvKhB9AqCfb
	 NzjzdoBHPjObAHtGxiIR+2VgMHfDj4ipiiIeUOt6KZbUTcaAePqDDje7tJcrrFnrWc5y9
	 K+ZazShcCnXFPQwxMcL6XnJBr2iPOXGLQghr4QbwBBxkt/Ge+HIhExeCwZVB2ydZcUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002509;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=JHIeHwgHgPSwAsSrXOsP4FqBwCuteMBgWZpMGqWL+7Y=;
	b=cBM93pkRygIpQLeH5YyiV4mUAyQSinPT98/hJJ9a4kWDUBT23eLpfh6kULYkIzrY2C15
	 3cUAhgzvSnIEguX9LfcsUFZDr6pdZZcAgJbOx8NqwRyT/VEzdlR4lVy7PGSPWfcadi1k0
	 irrHNoOZNzusOjO6HdBMUlM3ON8o+M5Dse9wMPLfu65Z5NqFOoh8GNBcGaBYGi91aMDQw
	 uhSWPmH3b9e3+fzrNwzDsjp68Z/SPxDc7D2YYggfUY5GK6uC16uFLG6/p3CTDMpnK6b1W
	 tesvF6nradiK1at4qnabYC3jbX9rouQDjS+Q1S3qByXpptDeWyEW2u2SWmvMfG8mPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hRclKUoM;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49F8606A31A;
	Fri, 11 Dec 2026 15:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hRclKUoM
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f183a9;
	Fri, 11 Dec 2026 23:21:44 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: malattia@linux.it
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: sony-laptop: publish sonypi after cur_ioport is set
Date: Fri, 11 Dec 2026 23:21:41 +0800
Message-ID: <20261211152143.1712811-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa265b2298603a1kunm5cb8a8f3e3cae
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSExNVk0dTBgeHUweT01IQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=hRclKUoMbn0ZDmbOqs1Zbsd5/ScEmqlzY7xiaDy331hHSeb7KosRZqLinGMZ6Uu3IRlraaHFNq6BtQK3S7+TjLC45iy6OT1uwg9c1LdJnCoqpDWQ2m7smmDtPEr9J0p4mgFwzedhp600XMuU413mrHO4gHYnS5rWWb6SnwTiE0k=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=JHIeHwgHgPSwAsSrXOsP4FqBwCuteMBgWZpMGqWL+7Y=;
	h=date:mime-version:subject:message-id:from;

sony_pic_probe() calls sonypi_compat_init(), which registers the
"sonypi" misc device, before spic_dev.cur_ioport is assigned in the
request_region loop. Once /dev/sonypi exists, an ioctl(SONYPI_IOCSBLUE)
reaches sonypi_misc_ioctl() -> __sony_pic_set_bluetoothpower() ->
sony_pic_call2(), which dereferences spic_dev.cur_ioport->io1.minimum
without a NULL check. During the window between misc_register() and the
assignment cur_ioport is still NULL (spic_dev is statically zero
initialized), so the ioctl crashes the kernel with a NULL pointer
dereference at address 0x3.

Trace from a v7.3 KASAN test kernel with the unmodified sony-laptop
module; a kretprobe test module held misc_register() for 1 s so that
/dev/sonypi existed while cur_ioport was still NULL, and a user-space
program issued SONYPI_IOCSBLUE in that window:

 BUG: KASAN: null-ptr-deref in sony_pic_call2.isra.0+0x4a/0x1d0 [sony_laptop]
 Read of size 2 at addr 0000000000000003 by task trigger/80
 Call Trace:
  <TASK>
  sony_pic_call2.isra.0+0x4a/0x1d0 [sony_laptop]
  sonypi_misc_ioctl+0x43e/0x4a0 [sony_laptop]
  __x64_sys_ioctl+0xc6/0x110
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000003

0x3 is the offset of io1.minimum in struct sony_pic_ioport (ACPICA
pack(1)).  On a kernel without KASAN the same read faults and the task
is killed by the Oops.

Move the sonypi_compat_init() call after the request_region loop and the
existing !spic_dev.cur_ioport check. Adjust the failure paths: when
request_region fails, compat has not been registered yet, so jump to
err_remove_input instead of err_remove_compat; when sonypi_compat_init()
fails after the regions were requested, release them inline and jump to
err_remove_input; the now-unused err_remove_compat label is removed and
err_release_region falls through to sonypi_compat_exit(), which is only
reached when compat was registered.

Fixes: 015a916fbbf1 ("sony-laptop: call sonypi_compat_init earlier")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/platform/x86/sony-laptop.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

Tested on v7.3 (c03c1a14507d, KASAN + lockdep) in QEMU with an SSDT
providing a SNY6001 SPIC device and SMBIOS type 1 values naming a Sony
VGN-B134P (needed to pass the driver's DMI table): with the unmodified
module the NULL dereference above reproduced in 4/4 loads; with this
patch applied the same procedure produced no report in 2/2 runs and the
ioctl returned normally.  The natural window without the kprobe hold
was not attempted.  Both module builds are warning-free (W=1 and
default options).  On master b83b037f934e the change was only verified
with git am and checkpatch --strict.

A reproducer is available privately on request.

diff --git a/drivers/platform/x86/sony-laptop.c b/drivers/platform/x86/sony-laptop.c
index 0bf4d3054e37..206bc5da3b4d 100644
--- a/drivers/platform/x86/sony-laptop.c
+++ b/drivers/platform/x86/sony-laptop.c
@@ -4538,10 +4538,6 @@ static int sony_pic_probe(struct platform_device *pdev)
 		goto err_free_resources;
 	}
 
-	result = sonypi_compat_init();
-	if (result)
-		goto err_remove_input;
-
 	/* request io port */
 	list_for_each_entry_reverse(io, &spic_dev.ioports, list) {
 		if (request_region(io->io1.minimum, io->io1.address_length,
@@ -4578,7 +4574,17 @@ static int sony_pic_probe(struct platform_device *pdev)
 	if (!spic_dev.cur_ioport) {
 		pr_err("Failed to request_region\n");
 		result = -ENODEV;
-		goto err_remove_compat;
+		goto err_remove_input;
+	}
+
+	result = sonypi_compat_init();
+	if (result) {
+		release_region(spic_dev.cur_ioport->io1.minimum,
+			       spic_dev.cur_ioport->io1.address_length);
+		if (spic_dev.cur_ioport->io2.minimum)
+			release_region(spic_dev.cur_ioport->io2.minimum,
+				       spic_dev.cur_ioport->io2.address_length);
+		goto err_remove_input;
 	}
 
 	/* request IRQ */
@@ -4637,7 +4643,6 @@ err_release_region:
 		release_region(spic_dev.cur_ioport->io2.minimum,
 				spic_dev.cur_ioport->io2.address_length);
 
-err_remove_compat:
 	sonypi_compat_exit();
 
 err_remove_input:
-- 
2.43.0

