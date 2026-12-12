Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056526;
	b=Efx66XvjPBJRRaBK9eoUDmTbDfKJHSxsilrVm0JQEn6Tw3dRKqazwfi8RSJDFn8vpN5h
	 +z37peuJ3lDJCV2HrMytwIP6OYIOWQcNFHFKTG9KxTg4Z9AlD+GEDEQNC9oGeRwVTXk1V
	 Zp2cwHA/msIAvH5OxHPMRy3WEaPaaJvjarqckvkxweL2QyAYTKpBf7PO2/17L/9XpDIgw
	 /eDqaOILEqHkpxVVesKH0OSGs6/JzC/Tqd7cQBSESxrrGqdjz3FShofnrDtyQvLV8hhCU
	 /jIrL1rRjZioJ+PclWDLBo5sL8LWDuwGCkgo64HJNtYWbikqtQJUHUZ+FnSYq85niog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056526;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=s62BjG3IJRt9N6yfWfVzFA14z9L11Td/k6Y+5xpeEDo=;
	b=axY/+eA5//bZkjPqWqdUftoOmXE8q0EdVwoP55J0/ixb8cnwC28ts9EztzZQavVQG4rj
	 FBqC+9H+PKFjxNgr9aa9DyJJ1I1S0fHkmcb5y0BKS/7lm27SOui/iyfWXedWB5WrcOPOi
	 5bsqRpfnMSN2KfL7aUDqkH4q9icoQM0/scAd5EkOEEQM2etIZjUuoyKjgyPU7uu/j5g8D
	 YvDdgvZPlTIOJjO6Z/4p7lqt+iQTonNDkfPPVmjOGFVkgtwVdkKJoKJN9xTO6bT5EscBa
	 4F1M4kvfCQuU77x9XPC5P2mT6K2TWmI1F+FCkFS6aQMLLkYijNFbkecs3RdB+DFIF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KNh0RX6r;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E2D606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KNh0RX6r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=s6
	2BjG3IJRt9N6yfWfVzFA14z9L11Td/k6Y+5xpeEDo=; b=KNh0RX6rsQgSPgBZdd
	VebYcQ5M+oHj5u0cvKd9VXsIoBFL3FZBs3j/FlZMCyRckPziaRMOjEl5d2qa7Fq3
	x2/N2V4akRoJDQArih+iwQChMZbu1BbaBcUnVWoaARZxy8Fk+8RBIs3gAZUlMjhM
	vXZLVz05IUorMmGlVHhwt27mE=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAX9A8E6Bxri_ObOA--.59860S2;
	Sat, 12 Dec 2026 14:21:58 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: yyymoon3@163.com
Cc: stable@vger.kernel.org
Subject: [PATCH] accel/amdxdna: Fix hwctx use-after-free in amdxdna_cmd_submit()
Date: Sat, 12 Dec 2026 14:21:55 +0800
Message-ID: <20261212062155.161658-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wAX9A8E6Bxri_ObOA--.59860S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1UCw43AFWkAw15XFyxZrb_yoW8tw15pF
	W7CrW3ArZ8Jr109a12kr4DCrWxAayYv3yUWwn5Gw43ZFykZF1DW343AryFqF4DGw1xCrsr
	ursxt3s8Ar1qyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUylkxUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC1AcdP2sc6AeVXQAA3h

From: Ziyue Luo <yyymoon3@163.com>

In amdxdna_cmd_submit(), trace_amdxdna_debug_point(hwctx->name, *seq,
"job pushed") is called right after srcu_read_unlock(&client->hwctx_srcu,
idx).

Once srcu_read_unlock() returns, a concurrent
DRM_IOCTL_AMDXDNA_DESTROY_HWCTX ioctl running amdxdna_hwctx_destroy_rcu()
can pass synchronize_srcu(), tear down the hardware context, and free both
hwctx->name and hwctx. Tracing hwctx->name after unlocking SRCU therefore
causes a use-after-free.

Move trace_amdxdna_debug_point() before srcu_read_unlock(), matching
amdxdna_drm_wait_cmd_ioctl(). trace_amdxdna_debug_point() is non-sleeping
and safe inside the SRCU read-side critical section.

Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including amdxdna_hwctx_destroy_rcu()
freeing hwctx->name and hwctx after synchronize_srcu(), and the tracepoint
being safe inside the SRCU read-side critical section) were manually traced
and verified against drm-misc-fixes and torvalds/linux. Compile-tested on
x86_64 with W=1 and checked with Sparse (C=2); no hardware runtime testing
was performed.

 drivers/accel/amdxdna/amdxdna_ctx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c b/drivers/accel/amdxdna/amdxdna_ctx.c
index 888e857ec..0a8ac086b 100644
--- a/drivers/accel/amdxdna/amdxdna_ctx.c
+++ b/drivers/accel/amdxdna/amdxdna_ctx.c
@@ -659,6 +659,8 @@ int amdxdna_cmd_submit(struct amdxdna_client *client,
 	if (ret)
 		goto put_fence;
 
+	trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
+
 	/*
 	 * The amdxdna_hwctx_destroy_rcu() will release hwctx and associated
 	 * resource after synchronize_srcu(). The submitted jobs should be
@@ -666,7 +668,6 @@ int amdxdna_cmd_submit(struct amdxdna_client *client,
 	 * For here we can unlock SRCU.
 	 */
 	srcu_read_unlock(&client->hwctx_srcu, idx);
-	trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
 
 	return 0;
 
-- 
2.53.0

