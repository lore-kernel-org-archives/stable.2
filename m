Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256593;
	b=2Cun8KMdVhFPPFa/wjidU99lb+rp6Rup4lXkF0hreRomirl6A3VXPl+q6WDM9CL+c7Sj
	 uR7Avux6ChO5lKJFkscw1kPw+OijwuR6pVDo4PV5U3zOooqL3w32zHZN7Okj4W78otuRf
	 Ot64VR2G2OMUmCWN6ZCiLI/P7LgEK8Cy83eqXTh9+QHxENaFKn3FaCbPLj9pL82S11tLj
	 Ta1LxdrgFn3BXJCOq2Zfe/5fDFAXjQgT0QPkV1aJw6EYle/m+WrgVs6O4XMYuEstj7cb1
	 5wl4oCqBoIitqbpGKtN0WpF7SCKLtfJ9Iap+E+L8I6f9DKGuEoazsIqI1ECcFWIwylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HnlpbWZKF3PmKH2zigntrj5Mj8lMwywSuO4XrV86Fbo=;
	b=ieu8XTov1G+x9YWwlG6vE4LeIMKM2KarpCRUaK2hvsIUZ6gV1jrDWNVWfva4XozPSWm5
	 hK0gMi3I+HyLF7DlW3ccD144xbacoG9mw99ONiNgiCU+hV7VbEf3umgzj9uUSL1KM/Ois
	 0YKwsLmreIU1nmqU6xY3wVcKEdCR6IiSHCnPxkLol+GnuIDTf4VWhfWvCm6/x6pDF2x1d
	 LXTg9nUM3b5uYgwr2WRkrR81GHQecA3Y0cn1+RbQu2Kx+6w2PSAyMHpO4hjoysvGd4PgQ
	 Rwmrem7YhfW7MZ/IHpccayNjtTkUIcQ6rSZLtnUePw5DXTjPikolVBV6j0jIYbGM/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FYtnfpWB;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A421606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A421606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FYtnfpWB
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8654b652538so2629727a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256592; x=1798861392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnlpbWZKF3PmKH2zigntrj5Mj8lMwywSuO4XrV86Fbo=;
        b=FYtnfpWBM3+AKl8VDIpIOaIjDc1Yd8So0WlDc8yoL4IX84UheACPWduRiL8Xv3Jfm/
         gvNWnsAKvpBC1krERRRHP9/Vztve029lsf/fBDJ03Yz0uSqChzH5jIoMFAOBB4qpOlZL
         7S0GztZh2fndQjAGFl8/iG8Gm3Rf3UWPzutEEs4vPqhJQLqbgpBwcZAzfI4v+2H3f4VZ
         16oTfvLbDxCKo+XZ5w8AhdoZ4yHygXxpEWTN6DFSB+Ibd1N3RvHRBoaOkFfsLQaGHpL2
         VRs6dE6oOP3jCjF5RY1yZCzVp7u1EGGMX2UP8WwNelYajVB7iIZyoABt3O7pdB5mEhhF
         QDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256592; x=1798861392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnlpbWZKF3PmKH2zigntrj5Mj8lMwywSuO4XrV86Fbo=;
        b=C0JWH2Pl51Z28soQ4GESDwrCxhALuA6gtQxlAL82bSiLNW6+XMJy8PzATkv88nS6vI
         wDsu13Hr9Op+IYwWFKGkjw9tRlvRg9hir1cjXxRaUj125948kUucSh/WahyZ02ZD1P3R
         7ktUpGxmQ+NKbQxiNxKy1xYsdgFGNVL/ugIAUflavH+kVzkBd5M7J/zizq7ClnM/ccwR
         5HypfVIP9nyypWHKs3+Rn9YkWg2itkDaPm1SbfA/nTj1M8PghtFcmHJxMqnoHEqEvXfP
         QJ/XBTT9zx9lrTqgJNRfxCpkyghkIEZq1KAnFC8PEJgHz/JNtFnyevfa92ysR3nMGLlt
         tmGQ==
X-Gm-Message-State: AB4q+uEghLYJe9cPSlCJn1TR54qp78uQ3Jc2pEx8yCO8wwfDS9LgxffL
	LDoulyCmZlUe8MDLJBVANWzZXHnvYUZhAdGldqfZ+oIEOhZFLs8ol+ZZzdV8wMi76c1PAHWhKq3
	m3kPokb4=
X-Gm-Gg: AZFdTZf2PRHCJn2ucTESSPZXBAB5DLpZ/CTocmuKIIccvj8o4VKtM/o3nD5rfDYTPb/
	pdZk/VA7oGb44wELWY6xko9KSHw64IjTcRC1iwwnrCe+VSpip7c2s6JuKE5cF/aQ0xeg4wVHBrq
	GlEXIHn7olhv2R1AqEhCe9gLXbDsyI2X+r3yRniPST4HvuL6t7d9ZBC53wobUVAk8tcj8qv9LOg
	lWLhO8RPEEd/oYSXXbfE89gmj6oa/mAf/Ds+gy9BakNaVt/tgLs4eXiIUqjHLDiYMjnsMTLEFwO
	/zPN7YRuQbqXjcmBOWg2jVjLaIdfyKkbffhnZMF40Yj5iyZ1TaYm3PfkygXTQXcyMI+Z2Uv9QRW
	mfvwnJJwLmQkRVpPuVQp9/PfVFPxTDDANnVhMbM/X9vv4pjhjJjkJ3UTiLhQrYHaaSmKqAeL6Yk
	9U6CYMnhjrHwk8NvyCDatM/orTmA3KBZ1m5podCS2x3pIDUXCAxEV7yZgHrDAsOCH+wvkxzUDsw
	opZCWC23/+PpVqVYNVMLk1jRey8CXdR8WBNl8mmNkr7+pi8UxvyzbIlMLcUFASxzLiVC1E9bSiR
	r/lN0J5zaLGNqmd/vwFVvdhTVgStaNgr/eBSvmzrF8r9SRjbwFWusJLdpCWuCDfRA9mGCOQZ/Ai
	SO1SSD/QIWvFdWGDJee3BCA6SwGohAjhaPa4iECJs2N4Xgx9UlwcJIr3XNI3K5QbetaigpmBZR6
	3chaM=
X-Received: by 2002:a05:6830:25c2:b0:866:1217:169c with SMTP id 46e09a7af769-8668402647dmr11754773a34.5.1798256592375;
        Fri, 25 Dec 2026 19:43:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 20/24] io_uring/wait: clamp min_events as unsigned
Date: Sat, 26 Dec 2026 03:42:27 +0000
Message-ID: <20261226034232.3326424-21-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Yichong Chen <chenyichong@uniontech.com>

Commit dfc777925f1ce3d1e990c5da2ec6f214426c87af upstream.

io_cqring_wait() clamps min_events with min_t(int, ...), but
io_uring_enter() passes the u32 min_complete straight in. Anything above
INT_MAX is negative by then, so the clamp is a no-op and
io_should_wake() reads cq.tail + min_events as a positive distance from
cq.tail. The wait returns 0 with no events available instead of blocking
for the clamped count; min_complete = 0xffffffff returns immediately,
while 1 and INT_MAX block for the timeout as expected. Clamp as unsigned,
as io_iopoll_check() already does.

Fixes: 816619782bdc ("io_uring: move min_events sanitisation")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Link: https://patch.msgid.link/20261124055416.1641002-1-chenyichong@uniontech.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/wait.c | 4 ++--
 io_uring/wait.h | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/io_uring/wait.c b/io_uring/wait.c
index 367d49d631ec..c038b1c186b2 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -212,7 +212,7 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
  * Wait until events become available, if we don't already have some. The
  * application must reap them itself, as they reside on the shared cq ring.
  */
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   struct ext_arg *ext_arg)
 {
 	struct io_wait_queue iowq;
@@ -220,7 +220,7 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	ktime_t start_time;
 	int ret, nr_wait;
 
-	min_events = min_t(int, min_events, ctx->cq_entries);
+	min_events = min(min_events, ctx->cq_entries);
 
 	if (!io_allowed_run_tw(ctx))
 		return -EEXIST;
diff --git a/io_uring/wait.h b/io_uring/wait.h
index eb5ae8a6fc94..07e1e9ea03cd 100644
--- a/io_uring/wait.h
+++ b/io_uring/wait.h
@@ -38,7 +38,7 @@ struct ext_arg {
 	bool iowait;
 };
 
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   struct ext_arg *ext_arg);
 int io_run_task_work_sig(struct io_ring_ctx *ctx);
 void io_cqring_do_overflow_flush(struct io_ring_ctx *ctx);
-- 
2.55.0

