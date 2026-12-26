Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254898;
	b=t2WdJiDevwXNicX6OHzD8jwViECHV3T+z/4k8pTJQ/trlfgVaKBstpnQ5JwKbC75DrAI
	 555D9v49C5/Iv8AGkzyhBx4bYorQUzZNxihFBrE9WqOGfXCmgTrFCmGKuVrrp/cyQNzvc
	 rJCNGEtEBuqvl//gVb5hNElOeYz3Ho2fW6PiL/26eu+F3EK3NQWe4yXc3KSbDLUZUB9Pq
	 9Spm9dVSQNmVEmlh1lFxtaQ2VRp2ADFRIObQFrFlJlLCCbC78Qt+iGc9qzIpr9ufI6sIR
	 8yC7TRQzXr00/gHa8+KNiaAA+UBATh4kX3/vl5La/+whXPjR6i26FAeOXVS42YQ8sCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fWG80XW3qRoxw5b5b0VvIZFzT4ibHLA2LZBpWqbhCpY=;
	b=Sj2f2Fppr2v7Vtvjmp6sFJdWCEZk6jOg+W358lv4aJO8T2nw2MSBb4365yUPZDkWywvG
	 xzDqz5hqOdwI4mHqP6UOKoqx1WGedXSsspWSgG1SoolRCkGJATvbeIAcXnGjnzU4aBaTj
	 s231YTYI+0rY+z1P+ER/erkmpIHBXostW6u6mF8XOr2DtrERqUk/mbg7u1v1nDpqDOBL6
	 it+UMCIS+4YDuNTVAxEljcXIYESe4/mddVLWeWFA7oR8x/1peEy9wJ2KFn0Dgrtff19QY
	 4NKwQPj2opjoxVQcuILPhQZNQ1FZcPO3EEI+/GMz5UMzEft8PmEtAsCw1ZysG4ZoRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T7qb39PN;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB77606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T7qb39PN
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866a9a463b2so1356793a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254897; x=1798859697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWG80XW3qRoxw5b5b0VvIZFzT4ibHLA2LZBpWqbhCpY=;
        b=T7qb39PNO1l2nX4EYp7YIOYnpTT3b9x5TP7TKpqSPBVaFhkmJ7AvVhiC8DUafFz2iR
         CsPX1dwZcmbt2RCdsL6Q5/ugKDfMGqmkQtIP7rUtS5dSt3ibxNVypB5eI3HpM4sHsmO0
         LNc4N7tAypyvPJJy8Z5Tiopql5imlllg+8lYxjU3N8vijYf5XVV2Yb0dWxW2SW9ebI4V
         Z0bL6wEIQ5yDiO/+ujMBLhVu6gCQbDG4BRczJYhJePlkTuGpEwbTH3oGGP0ItfGkw0B+
         igmHXkih94j5w1j/cJvHDsIp4ya+CVB7hs9uTo/vLkopk0uuN5ZEhqXahEDN08E8rixm
         6RfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254897; x=1798859697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fWG80XW3qRoxw5b5b0VvIZFzT4ibHLA2LZBpWqbhCpY=;
        b=U4RI6rCNIASj2gR8uHmDo//ffo343TijPybUTABbPe4k98bVeuQD4vKicc+c2juYF1
         Kmdr7lLXFlgQ1kvVoEv+jIYs3oAcS58Z9ScVVI+d7PpPnbqfpIrN2hiv23YeBs1VN8oO
         GxHAHzvb4gCoWZyWEB3yJuro47vVB57njXlJJddsbRAxVDKiBjtca0lB2+dw/ctKRmMf
         9Ct1+aKBxw0Xx+DT5JNGlXSflE2ZnKkKxod+J+BFJ6I8jFm7QHjismfiGJ21oNCPFFmP
         gFd80qkLMnohIwqGkhSLJf+WqoEOKZxL5dyaMIyf+kLDinRdjO/dzFsHldEtJO9GkbzW
         QOcg==
X-Gm-Message-State: AB4q+uEubSZ7E88YF/aX0RYobBFvgSb7LAL5HebP+PCrki6eQTznEjWE
	4MxfQW49MaphgrlHpfXb7wr8zQ/PVqTdlaCMKOdmW80pTtV6CP0hZqQRmTLux3aTq/mL7/zcWPE
	2fL9vSOo=
X-Gm-Gg: AZFdTZe9hBeJFJirsfX8GYkUi54W0k3OReesVEnymPmCfpGnRYZA0iHjW48BeiP8Ey8
	xUVif0K3I1vY/XS1qEGnLRAs76G3nt52Fi6T5AVKgk/aceGM1ysEtSXitPow7ih20P5r3T4hrb5
	Jg/ikRASB/CXQiTsekySP8I1o8Hvri92MiGK1ZYo2j6DoAIOkx+Fu7VmjsK04E9AdViqUL4QXLw
	ljp+IA40eP8IGnQXJsPZJWVooQMDn/e0U+5x1NnnGSjWWkafErWTmbgMt05jzYwy2y8SLluhsha
	x0dBCnKwFDeqOAoTVB37zWdFJ4rHwF46ukQIYFNlQANFO7kPEU73b09eX9AJl7TYGXyS20V7tcJ
	/deanVFAfzgYrvGEGTT/sna845zCO0mSbWVqmXIBagpCf8n6+LqNAvjJXTW0jaNCJg6JfL0b4vF
	S5J/5amLIDgyRT3gQoKBhkpxuKIQMqvyLMUQAEAheO7sb3RoBTd7VKCj9f+7u6cfbSn+AqUyuks
	5lxNgr5taWv+lvx2RmCsPTbL3qfpEnxg8Ti2S0WMAC2bdi2w2UHwPVQzxO/uREz0pLdusQElo2+
	q90JUDZX7lglmsZ+z3PhynocBpbQP2s9TQQ262YEqkp0A8AnXQtJnlgTRcrOX/v0vt6CwppnxuB
	9tgbO20zer1SomUE0dJwOTBCfkiSQrPj9xQjcRuh59XGMCO1vIOY/o69jfg==
X-Received: by 2002:a05:6830:640b:b0:866:c6c2:b2b6 with SMTP id 46e09a7af769-866c6c2b373mr3164467a34.15.1798254896768;
        Fri, 25 Dec 2026 19:14:56 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 10/21] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:14:22 +0000
Message-ID: <20261226031434.3144574-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Jingyi Sun <1045704958@qq.com>

Commit ffec39621f40c5a13e94e504f80e515ed4ada6f2 upstream.

In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
32-bit arithmetic before widening to ktime_t (s64).

For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
and causes io_uring_enter() to return -ETIME after ~1 ms instead of
waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).

Use us_to_ktime(), which widens the microsecond argument to u64 before
multiplying by NSEC_PER_USEC, in both the registered-wait and normal
ext_arg paths.

Cc: stable@vger.kernel.org
Fixes: 7ed9e09e2d13 ("io_uring: wire up min batch wake timeout")
Fixes: aa00f67adc2c ("io_uring: add support for fixed wait regions")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Reviewed-by: Li Zetao <lizetao1@huawei.com>
Link: https://patch.msgid.link/tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 5c9bcacb2f2c..c46fe01cdadc 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2614,7 +2614,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 
 		if (w->flags & ~IORING_REG_WAIT_TS)
 			return -EINVAL;
-		ext_arg->min_time = READ_ONCE(w->min_wait_usec) * NSEC_PER_USEC;
+		ext_arg->min_time = us_to_ktime(READ_ONCE(w->min_wait_usec));
 		ext_arg->sig = u64_to_user_ptr(READ_ONCE(w->sigmask));
 		ext_arg->argsz = READ_ONCE(w->sigmask_sz);
 		if (w->flags & IORING_REG_WAIT_TS) {
@@ -2643,7 +2643,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 	if (copy_from_user(&arg, uarg, sizeof(arg)))
 		return -EFAULT;
 #endif
-	ext_arg->min_time = arg.min_wait_usec * NSEC_PER_USEC;
+	ext_arg->min_time = us_to_ktime(arg.min_wait_usec);
 	ext_arg->sig = u64_to_user_ptr(arg.sigmask);
 	ext_arg->argsz = arg.sigmask_sz;
 	if (arg.ts) {
-- 
2.55.0

