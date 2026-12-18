Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555051;
	b=OJf5TDiplzs1CRwF2pin1Az8+YeP3FNPOuGXaaHJght8a8Dus26wamWEtkNC8UfMoc4h
	 OPlxExAYWU1ge0800OqkSSHsGbG9KNwF9+6JVeB4Hjv42pxOkR1WlZ8pMy9QuEdv6YS92
	 rihX1i/YEY4m1hDrvtiuzmN6Af7fBTh3toUxVp2ExhrwK5t+7pZkLpKenXA7igxlgxI81
	 68ZWG8a9YXjz2ET0cw4vj8jY9n9hzmT9H6wDKVKNXgDNmDsBZUuBbIL0nxNyQHaqM/KJ5
	 +nzTXiknj+5vanBo/EO+pqUXmtUvAeYsFt2w2N6i5xUiBx/IorISV4OXv724CPHWvyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
	b=M01TPvqAoFRQab6sL2AWCoqb1osqejP2G8YmGXZYW5v7j5I35D80jdoUoNz4tJ41xcDJ
	 s2lBo1T+Q5RUumhHmp2DUxyjCwMGmNFMtLYnKyDsxYbcUXn2Oe66VJ8rtgYS26jQeZzmR
	 yLHB1s5rK0t3iZLMNE2B3N2HZwV2Uwc7Z016BvKhHQIK9w9TFJJfjbxRhFYP5eHmPfAQO
	 O+IDu1Dw6E829juyFFb60rxPiRMOV0xHf1ydrfNnWn9kjlQOtlAFibxC2jRv9uDKjV635
	 AFh5CToCMB2bKgc4wRFmRxckBYS9AW215GAZlI7lIUpRy4SqSW6Kf1I48W3lm3uaLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBjwjZCj;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABC0606A683
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABC0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBjwjZCj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3493540eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555050; x=1798159850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
        b=tBjwjZCjfmD+8Wd7XesBdFsCIstj1ubjMmQ+zgbTfvj7dDal87XtEwtt95VbL97Mc9
         arIYiH1lOfP+3lfARVCE+waXbLykLN//6t5cKP0knBC8si0mZfcG61JAfCYa/oQFRWgw
         6xs7oA32+MYl94X3LKvAfxi9TQFw0rJn481nD3kXZb87g3fr1pSz837az4+MNwcu4LDV
         FUsD6rLDNy1brjoSRuNAvqBar6Vx14pcpzCxuEnbGahG86Q/OoALuCTnLbcg0t5TrSJC
         nDxm8EppcXd6kBtyafth2s6y9pGPkXZc6crjZAf+zfrUuPEFJUWtKldxlQ8cGaIHjCYx
         NjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555050; x=1798159850;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
        b=xxj1fLZZMYPtWyEALnN6jcGVhtq7wSeN71Jvyr618AC5IaKjiyfcKjfR6ujg7zdWyh
         aaNxFY86h6F1n+bFD/BK0Xup8A/uSV6xgzVjKsqcFnxi/7Ip4DcIWbJ0aNmhxoP14bH3
         Dnf3mqXq1960kNjpippqXVWOnE0Ejd7xclDQ6ydLlHskN+y3EoNaAk2Y70ZH84gpjHqK
         p7wwL/V8LxoCECWO2i1gL4KRLv/yHzYjU8c5cJg1Z82GEYcEIP/CAMq3I++h8pS7J0m1
         0KlZcibbPKL6jamII4ZZhwCUswomnb6frLNdRfGm2XH0RREeieRod6eNhnIxQUnEB5sl
         O7Cw==
X-Forwarded-Encrypted: i=1; AL+hErHh3rzbeevfbp4VH1VraMAXfjjTtPP+pYvGbCXcPR8BJaK7/NokV1aXq3FCe5ysN084Qix814A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzjzzSLpAWvcUt8ntep07560fgf8k+lrx03EC02M61ogTveB+Q
	/OBiuY9GFYRi96p2WV201I2tqmlIHOaVgNfV2WZAio9x0y356LrUR5eJ
X-Gm-Gg: AZFdTZce4YtmTFZZjHOOJud+GsTVLI4FvGpq0nbYCSet3htyf4VBsm9mq/HQjGOmWZe
	x3lMgoKmaoUolMwYFLSSawnItoBDGtef6WzDxfUSb+Z9zShi/b8iyyL9IsdcX001rhhPs1SRlvR
	M394x5SMz3N8VqDqN15aCmQ7Rb6ccRaWWeKeWk9zhLnb+CR4SfcJr/rgP7M9JiEuERMyMuD//ow
	C07qBknjDZUNyXq3HkuQ4w3FAjloYXGL6cgnrdBxvSYcaXaJo/81LIvquj2uB560BWPQrE8rXbP
	1DA5LmvJWGLjjwk+eqnoWlk1H/zB+6yTjr1S2opBdG2yOZisbpSZuAMZn0GGeZQAadDH1zXteSz
	TEfXWg1qH5weOYIOk/w0ZGftfE0DOa6w3SfqVt0UgK+8AXVfKqQL0No+icpxAYwdG8Bu/ZzoeZf
	EzTxK2siE7MhJ66MsFiSudo6OF1FRoh1ibB2N3A3zDNvg8f+NKWdQbztf9MgpAJPcbi6Nn9hx5n
	UnD66INi5pEtFpZzrHOgnyZReS0fu5IegbX2/5gTmX3UcuGY0VEcnqtaSpBU1/0bzRYhTKzumDv
	6DG/jmjqtfioaEIHPAu88iuwfIJAli4CqNMrwu4nw/5kbcKxzIRA/bxSCDFOY49ld7QG8LrsSzo
	xUyTVuUNaJBnr5oW730yRrY9mjlpHMdFWLvnWeBMBPd88fp+MNmzsxV7DIA==
X-Received: by 2002:a05:7301:5f89:b0:389:ef53:aa29 with SMTP id 5a478bee46e88-38a72614622mr5015995eec.22.1797555050095;
        Thu, 17 Dec 2026 16:50:50 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:49 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Fri, 18 Dec 2026 09:49:14 +0900
Message-Id: <20261218004914.72493-4-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but none of the rppx1 block handlers that call it checks the
result of the write callback. rppx1_params() then returns 0, the
remaining register writes are dropped without notice and the truncated
configuration is queued.

Keep counting the pairs in the writer once the buffer is full, without
storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
the count is above the number of pairs that fit.

As the result of the write callback is not used by any caller, change
rppx1_reg_write to return void to make that clear. The rcar-isp writer
is its only implementation.

Not tested on hardware. Build tested for arm64 with W=1, and the writer
and the prepare path were checked in a userspace model built with
AddressSanitizer.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
 include/media/rppx1.h                         |  2 +-
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index db741d27b844..d5a5790ca1c1 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -503,20 +503,19 @@ struct risp_conf_dma_write_desc {
 	unsigned int count;
 };
 
-static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
+static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, the pairs follow the header in the buffer. */
-	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
-		return -ENOMEM;
+	/*
+	 * Bounds check, the pairs follow the header in the buffer. Pairs that
+	 * do not fit are counted but not stored, the caller checks the count.
+	 */
+	if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)
+		return;
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
-
-	desc->count++;
-
-	return 0;
 }
 
 static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
@@ -541,6 +540,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The writer can not fail, check that all pairs fit in the buffer. */
+	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
diff --git a/include/media/rppx1.h b/include/media/rppx1.h
index 2e761046db38..0ea4c7e41265 100644
--- a/include/media/rppx1.h
+++ b/include/media/rppx1.h
@@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
 
 bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
 
-typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
+typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
 int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 		 rppx1_reg_write write, void *priv);
 
-- 
2.34.1

