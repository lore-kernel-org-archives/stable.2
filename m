Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057957;
	b=Ya5TJmfIQksqTCELlL4oti33q2vtMC80H/uh7r1ruks92jplVGdGuo94Lx8zYymqKzwl
	 CQvMA/6SgMBXpUNYhjuNSVrREW09rZE0VzIFHezTl/C+Ya3tPmmPJam4S3H1Qn2sHe2XQ
	 5st2+yENvUWnS5Tv16UaINZmW+SZMrLEKNqgSUpprNUqxQyc/8EXmDUFeCUWp2clcW5ro
	 yn7z5wzlS2jaohsyg+56hYZNrGhwBRdUihBipkeqwL2MjLCCcg34Ws382o8s5jQKP128e
	 dBHO6BmqVA1/KVoQ+MK/l3pYl7ih75DpJont/+aLe1/N2NLkto6+rSqcagKDMCobDvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057957;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=8ISv+T8wjdEViQAMkU6J5gYYZrKfc2Vx9MAeuZFq+Mk=;
	b=UXZ4UDsSuJdqF9Eq5nBe0T93pvqKD5i9tAJmizzmOJa1SfxX0FJvN+Pv0T03FrWFdoQF
	 mgvck8osNiFKQGz2p+d16s/fIbq91h1hKcLNRd+3RTSt0cvVtls3YuLKbowcrZvRhs8aY
	 IByTFpMYkF3XOmbOi3V2VhY/MrUYY0G6QMhbJVzD2rPFWOH+MlE0B/WUms+mcOdpN6sad
	 x5HoPfPbZvuM8ikcAvkLcFV4mkBSc9G7UuJMqE7qHBF/STUBNJOuI4d3Xw9UFxIIAkmW5
	 BYRgPMTswixyHPg1vksg4k5nM+IZZSQntYrCdV1rsfkBt2KyIDKsLHVOkhwVJQ/qQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qJn3RtN8;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD60606A31A;
	Sat, 12 Dec 2026 06:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qJn3RtN8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8I
	Sv+T8wjdEViQAMkU6J5gYYZrKfc2Vx9MAeuZFq+Mk=; b=qJn3RtN82Vhsicli7/
	8yQJe5YZ3ezjj0VDz/JwrYATnu2pSkZL3+09CgJk2Nuor12RMUdXk9bZOcnIfJlp
	JKRDNzC4Y7vMJDOMfMg0jzJ+lVs7yPxxxFwpDD4Hgdrez15xkEHpYS4VAffHhH6a
	GyIXdS9bsKMyrr03RK1axUGLs=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wBXRTeI7RxrQwqIOQ--.25781S2;
	Sat, 12 Dec 2026 14:45:35 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] accel/amdxdna: Fix hwctx use-after-free in amdxdna_cmd_submit()
Date: Sat, 12 Dec 2026 14:45:24 +0800
Message-ID: <20261212064524.165914-1-yyymoon3@163.com>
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
X-CM-TRANSID:_____wBXRTeI7RxrQwqIOQ--.25781S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1UCw43AFWkAw15XFyxZrb_yoW8KFWfpF
	W7CrW3ArZ8Jr109a12kr4DurWxAayYvay5Wwn5Gw45ZFykZF1DWry3AryFqF4DGw1xCrZr
	ursxt3s8Ar1qyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRsmitUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9g+Aomsc7Y9frgAA3-

From: Ziyue Luo <yyymoon3@163.com>

In amdxdna_cmd_submit(), trace_amdxdna_debug_point(hwctx->name, *seq,
"job pushed") is called right after srcu_read_unlock(&client->hwctx_srcu,
idx).

Once srcu_read_unlock() returns, a concurrent
DRM_IOCTL_AMDXDNA_DESTROY_HWCTX ioctl running amdxdna_hwctx_destroy_rcu()
can pass synchronize_srcu(), tear down the hardware context, and free both
hwctx->name and hwctx. Tracing hwctx->name after unlocking SRCU therefore
causes a use-after-free.

Move trace_amdxdna_debug_point() before srcu_read_unlock() so hwctx->name
is accessed while still protected by the SRCU read-side critical section,
which is safe since trace_amdxdna_debug_point() does not sleep.

Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
v2:
- Drop inaccurate reference to amdxdna_drm_wait_cmd_ioctl() from the
  commit message. (Sashiko)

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

