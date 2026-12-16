Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454053;
	b=JtFmSbfQmCR30I8UdzSv0kYquuxHxDTMi3p5QAY24i2AkzRkENmmJbZRgCojiBL3wmkY
	 bPNaoCb85pBjGf7SieYLUx4PRactKLBrSmZSYU0+kpFXk/PGZJMSlhJ49foggiDGoicmk
	 UXfjdTHuGAk6Z8HV9bRqKec0Cw1IPz8hM+7o1W96r4OEdas0RtV5xXSfJhRgptctWskke
	 3gkYOql/+Zx7AHZa2Xtb4VesrrlhiQDEi9OshLNyE/le8DYPjmQgJWGu4316iIQG2DG0o
	 kPQ8zjWMw0/x4u3ZKG0z00ij5VU5BcoXgBN9EDcqbSFYzquMiifhTUib/yxpjU0caOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
	b=W2o4G3+nD+RtEEt75sLgU/S8PXTcy9m3tXZ+g++mnAHWLXWhTsxzyZhX/kE20Q7A+BNk
	 a0vXb1oCl79Mf2BJSVgc80Cf+5JLigkL+D6yU7dNz7a0A9KVhp0yvppRRDXwFzNVMMhmS
	 TcGRAff/S+FdOp1Tj9m664zifYb1fIdapEg7wCefdcvHsFJrXDBcgvvpoKVQt3+d6KKAd
	 K416cZ0eeJWclKSqPAKLZ9K8B1EXpBmPfI92NwRqugrNQ9tI/GBGbO2gi370Is4TYDmKa
	 U1v/vvsV3qqg3hAiM43ZxZ5IQBSfLK0zYtSdUq0OnnhFu4YfEc6k1kBBEb+yUECvbew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wfPW/rsM";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F350606A689
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F350606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfPW/rsM
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so99315ad.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454050; x=1798058850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
        b=wfPW/rsM36DfFnvE6GP720oO7QRanLKNGy1dDe8pZnpZdoLOWtN0nzsGuKeoLc8mGU
         JFgZMcRDvLHSoLQ7q5FTOtu7Viviczhf+jFHjnciLwkCpgT3l7cgwyjPBOvqhFRt6Rqy
         u48PKH3gav7dxO0sAXVZpdpkzs4p9kImUAklnn2PgyCvvlXtNReTaasmB5Tkl6GevyRG
         mCDkeilmW/1mPwtchWVq3PVx7LHLd/q5R6NBCyv6+vS+VhGEI+q/3Bi+pnk8OF2Xl+7a
         scdRO+MqIf1kSmGA07dO6fMssyYGS9zalBeQNlg7y/RJeG6FOh0K+MZ/HKrz4bQEh6Jf
         wYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454050; x=1798058850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
        b=VtMj+SCBaQC/n8EfzrnqNLUJpM+EqTnjqGJ6Ej7AoK35s5KIXDm0p18HbCcPgtcI2v
         NBhs9yMPoYfNf8ItLdwlWnrMIjcIWY5zqaiU1198/I26yHh+4R/slljUIWvEBrOPvD9o
         cIRi9u+ciOSOYG/2XNn337ne7Sgbn461Or4DRjShMyWritnEc00sROYNOrcwcYuNsWt9
         6hn4/vYGRbU/C0u+LwJBpDZFRuVN/wmcJ5VB7RJnwAfcCpIpEIZqJ1E72lprCUx3+H+I
         XuDwlIYugo6pV8FTS7OoIMuNCEMPZ/uvyIpwVGrAHJXHEFLoNIbgeElzaeSWMSSvuKzK
         5TQg==
X-Forwarded-Encrypted: i=1; AL+hErE+ooTrQiptuljlON07cwi3v3CCREHFtwqb26x1qGyM3Xj+sjTPXugh7Gu1onMyoMLr0hvFlGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKoC4xcZ5YGUmMCHInEQC8pdPuQ1NStRCyKraSTslxwNCVJx7j
	V2OxPAQR4N3Ajnv84qiqKG6/RYX1pYo4+CU5Rl3aP4VkRlilFF/c490=
X-Gm-Gg: AZFdTZem8znz8rUhNbRfv7cwzPPyPZoS9ZkE5+/RJv9S18bFCXh1jrJhsVc8SsaxGu+
	Fnbp4/g6Mz3HnXneCcpN+Y7nROW2/EV/OWvVt7+JHQUdqOCJAgPjR551kvmUfB1/MSCxF4s+ESF
	pKLVMSEr011/0F9+L2ESJcEpYR/cPw4Qp9Pu1wzGKdvY7kWzxxXtr7b75fw9QtBdjl0Yhc+g/Cp
	xZvLtiQEhqOZ5GgCHdc8OXibwILi5xZ6CQDgbWsQe5i/RJX7bhj/5Y9iOfDzKAm9ND5xJYHtgeb
	LjwN/jGCLTAabk9mamr/lQVzmNtb/JNzvCsErlE1wAKiWH2n9murM7ralxXBUS9OSbQDtX/JWij
	Pa4OCrrineE4ksxGbGPphQ7tvy5IMoFW4aXqR5I21uZjAAHgJnic+NNZ1NfHZuY7e/cx8r9lVvg
	0ktOjIoAprSDEKjN1XjD0Vcrw4Tfign9POnU2OJ3MOIb/aSw5mATG1OfS2EtJkZgM2HWTeyxB+Q
	ocH/fmdWp/ehnxo698d129OKpgYlc9h1x9uve5qv8WiWQoZfZzt2X7tiSKss/GFRwGrQ9z4nT0+
	CEZclDrlo3J8nU9SuPU215/Icb+s3e/lqcexJozZzgI42rPGdinMZqMYXeC5JnoQfgdQy6jmzwg
	cpbmtgiFpj+FCxg==
X-Received: by 2002:a17:903:110f:b0:2ed:4b23:c417 with SMTP id d9443c01a7336-2f51f26ab5bmr37047585ad.11.1797454050361;
        Wed, 16 Dec 2026 12:47:30 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f516ea1829sm44061855ad.1.2026.12.16.12.47.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:47:29 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: clear MMU context pointer on GPU unbind
Date: Thu, 17 Dec 2026 04:47:24 +0800
Message-ID: <rc-900-20261201-vc-377-eecf4e877f7d@gmail.com>
X-Mailer: git-send-email 2.50.1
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

etnaviv_gpu_unbind() puts gpu->mmu_context but leaves the pointer set.
struct etnaviv_gpu is devm-allocated on the GPU platform device and
survives an unbind and bind of the etnaviv master, so on the next bind
etnaviv_gpu_init() calls etnaviv_hw_reset(), which puts the same
context again. If the GPU has run a job and no DRM file is open at
unbind time, the put in unbind drops the last reference and frees the
context, and the second put is a use-after-free. Root can trigger this
by unbinding and rebinding the driver through sysfs.

Clear gpu->mmu_context after the put, as etnaviv_hw_reset() already
does.

Fixes: 8f3eea9d01d7 ("drm/etnaviv: keep MMU context across runtime suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
This is independent of the companion etnaviv patch about the MMU
global reference. This change concerns the per-GPU context pointer
and can be applied on its own.

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM_ETNAVIV=m CONFIG_DRM_ETNAVIV_THERMAL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds and rebinds the etnaviv driver through sysfs after the GPU has run at least one job and all DRM files are closed.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 1ae31fdb2071..18f5864bfead 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1869,6 +1869,7 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
+	gpu->mmu_context = NULL;
 
 	etnaviv_cmdbuf_free(&gpu->buffer);
 	etnaviv_iommu_global_fini(gpu);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
