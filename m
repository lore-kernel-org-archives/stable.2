Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056693;
	b=VKUDcHW3m14O2io/hrUvLyVKieVeXO6dEArGFUVZTcBJYoSBwtZHrGSijum7E8yCSqbb
	 chqgN92ciHW+qvA45EZ/HGQtWiFZxrUZFn00Jj2gxZjqQyg1G4/+j6Hdwe1DXW+DqtqJV
	 1RwG58Zj8M98xD2I1Yj5iP7b0GfnJvd+s09BYGKeUVSg9iJp+LjTVG9Yw2Sy3+qp9Et8Q
	 sX/t7VfMyxVPqRqpyZ4tBuPw5GmS/RmkD5Bbr2Fby0sbDqCBQVFs/zzphA61YLmbRQfjS
	 xuFgyKKa8TQaCT8zjHbq4rBjhTzcg9ILJ4crNBGa7zs06gVgBtPgFg7ktKqPGnio7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056693;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=s62BjG3IJRt9N6yfWfVzFA14z9L11Td/k6Y+5xpeEDo=;
	b=TSZLuB9PfFWjFL29dUW02GthlF4uyEgk3KaY2vSP0lHFp7KXJT5t/pa/xJxgjyzUDl16
	 LRVWfsNnkxAv6MSsKCmiKIxeIfvj5V9YR/dL32T0IQrPGEDdtQ9VnxNnDZlllAwId1n+B
	 o3R04VyOIC5MJIoy0uyZ5ZEx/a+pg0UOamfJ+bq6Lb1zxD7FP9TNFeaTV2jHOWD2F6Jty
	 Rb5GnwGHhEZ3tpDVixjJg/zN6d/OFxZSJaWxrzYY55zqL6vw1mUoNRiBV1UfMjsuyiC3M
	 ppyAr1uKAxhpE8nrWEsfmVsMPEqSBYhzx25MAVzyCVmDaoNycnPzw28pt0UZkoLbIEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="BDS/UZ5Z";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FD6606A31A;
	Sat, 12 Dec 2026 06:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97FD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BDS/UZ5Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=s6
	2BjG3IJRt9N6yfWfVzFA14z9L11Td/k6Y+5xpeEDo=; b=BDS/UZ5ZorruH2H8h6
	jHu7+NN1JNhtKUy7T1MnJqdP3f3sH7DkoLKwEC6dPz1vLz9B/l1YDUMIDhC+Si39
	+S5DOcD/E/9bV5HRmsottc1yDxlA5XH4CxWuHCQvR0H7jcJ1OhpfgSuQxSkRgO7W
	4merCsmtH2CSJyBUKr9eMwXyY=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXKpSQ6Bxr5ZhILQ--.48171S2;
	Sat, 12 Dec 2026 14:24:21 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/amdxdna: Fix hwctx use-after-free in amdxdna_cmd_submit()
Date: Sat, 12 Dec 2026 14:24:13 +0800
Message-ID: <20261212062413.162082-1-yyymoon3@163.com>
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
X-CM-TRANSID:QCgvCgAXKpSQ6Bxr5ZhILQ--.48171S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1UCw43AFWkAw15XFyxZrb_yoW8tw15pF
	W7CrW3ArZ8Jr109a12kr4DCrWxAayYv3yUWwn5Gw43ZFykZF1DW343AryFqF4DGw1xCrsr
	ursxt3s8Ar1qyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR-TmsUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9RVBY2sc6JUe4wAA31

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

