Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613091;
	b=aS3O9BbvRwnUTRXN7pRuwgN/RkAuJoEFkOh8nyryq0wJbVoJ//TcHJs+wSBfcztvK5JB
	 N8YXrqkOUToffBcRemXnZPEKoMLwAB+dH8HNlNxr8gNH0M/ipJFSMpolKi/MaLc/LarFo
	 LsEeV5JJjD8Eie1SqualsN/ePfCiYCMvaEb/7cNtQEhxzFHaPs64kIArZ5/qv1OjDr0K8
	 S+olVWTVSqOYpaeKCJfHt5KWLWhp/+TAbJoWKW0AluNVTnE7VjR/dKRgq7cJGOBNAbna1
	 MfBrX+sFEofeoVhby4SL4unmMv/Lcl7OCNexcf2c46NMXmMU7kQQ7VD1KoBKCyCOFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ljBsDmlehZ53OjgyEmU4FwZSPxqzc1+//rdlVjMdEKg=;
	b=jvSLKeGkq+wzQxWB5otfrfPxxxUIPDMULsZaST/nL3oMm8IBGJnjqjWt7tYqvtwhzy5j
	 NvdFpBxEtR7ca9bOeQmMuWZ0M6FRiH74Roj9mGYnA0wAd/SfOQ2nnzQ8ecChA7KvjY8/m
	 iD37bJ0lrSzJ2nKknbRECqkEFpHz2iVlR61/EUOSEZpOuvdX0tx6mb3jN0h6t2QzbdAbv
	 QDYVqZZH1A2mZkPBfIAGSfOZTNkJFAyVE16qbd1DZrRLrHMqNYD1Y0DhFOaZb4/iNGT64
	 CdpxcG3X2QSvcBtqQx7PHx4107c0g9hr85uJ5roBS8R3bzXkFEClfMmAuL1s4dJnCeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="MqMIu/8o";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A71C606A334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A71C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MqMIu/8o
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so2059797eaf.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613090; x=1798217890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljBsDmlehZ53OjgyEmU4FwZSPxqzc1+//rdlVjMdEKg=;
        b=MqMIu/8ozvT3ZMz3Oz82LHULwpvEmVlUm+jdH5WWOlx0KWj2hg8Ngd7GthMP4GhXoT
         XQrQ80cTUJMWBNe4SKK1JIKtQcDPeMOwyRAjpYdx6fdRvH+XlxsX3sBoCRDoFuVnS+T9
         WbUy7P93ISbtvFapMgZ8vIXW0AbfZcQXT9oBhfy0WApI4VFaiKU/6GOfbcR5X7e6kCM4
         AZvATAxBp+A4/t+LlFipG08rhiGFJ+JIVZY00KyI8muUeqIdaEZ97IUWH1YmzN52bnsC
         tS1S0bcCqs8oF6TCA5MJUjersZrMQ3j7L+S3MU85x9NjA5UXoGKrnbCyg2bRNkvEF5CL
         kmJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613090; x=1798217890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljBsDmlehZ53OjgyEmU4FwZSPxqzc1+//rdlVjMdEKg=;
        b=PTlYqtlTjhMEH+bD12J80nVFtNba3rQh78az5V6nxj+w28ZVK2udxKyjU7fy9xlyId
         tRM93L/6ygm8Fe/Qg4l2UeIssDEeiHkWcuyawkeHRmynd18Yj9ydsxMt4sNc8DPjXvfO
         DKGmvVGcu2BKdOL1jApmyRUjPrxkvyrH65Z9qZLdcwNgvBFXw0+ulsMI6AEEyq5Wo5No
         KbD1qjF8Mui4qhvk0MQPejtRamNhFtaETI9kY/kxHpVbB/vKLmgTQWnKJwbny/qaxEVs
         bEyxLRbNU4UuT4lNDiVtlerBws7JI0rqHKcX/LaAoOSFi8zQThgJ8AdGVwMZlc0sIpxT
         LM9g==
X-Gm-Message-State: AB4q+uE+MoqMm7xeK+LO+QSZpcbV46s77o3DOV9TKIhg+I0ZXE3GpVl/
	H3rPfEjHDu0HVFAwKMWL4tkQfm3rpZ+W28yFZGYfXQw6xSrSy0tVajFYEfEvRbrff3TRzq3kJ8n
	UYQQuhGE=
X-Gm-Gg: AZFdTZe6IwJpEQBELzpFNW5ogK+g+3es6SiSFRQn8DmGoBUfu8dtgBuVVJGpVa17g7d
	3Xgnq60CmlfS6WpODsdrTVo5tIUH5HRDpE/Aezkzf1o1wf5m8XDw/Jmk1T+zja4huD8YUg6Dj3G
	FbjR+tGxEGO2Q71VZevRaOylYGYS02v2E4iq5Os5I52zc3c+/VbjqAYtYeFAH40uacDUopwLp0a
	KhwwrhrYCc1VqPvoxxmxfTvra/XyXcJWc0d9iDUI1JvtD4ABnrmc7Cs9aB9tZfQPJunPjN5s+6N
	ymFGj1Sbz8u/5t9WRulzfV8oa9Sioxdn7BXn2wL9QQO5DXV0rWBC/WA/DNQMJPDUg1Ndf82sruy
	F9hWmWrhmwc3F65y82Vn3yHsA06H415tvDfCXmJNxb/LuA1WkL0yn4V1JqxS4AFYsB7cO3P2Yd2
	C3mctMf4xm7V44CXfW1M9BRb2sc4Ikieu4sMPrWoOvMa1RHAcwSN205hiIvrrorw02uUAGIPh6c
	MWNJ8IrdVHKmfFYqX0EIE7uIzOzfzHcfsClvuMt3Zpsv3WcBh4xhOB+G1Vn8io36hjLsXe8T/KB
	TSksTYUXJe2h/YYhj/usYlfXk/DD87G1b7Nofn01jdhdhj97D3XgqVRThBQrUmSgWIbHA2n3pDh
	/DIHRXg7tWHkeF8oNQNN05XeSkpfOd3DdJnMuCEWR+R4YKJVLnTaJ9tS6/A==
X-Received: by 2002:a05:6820:2224:b0:723:9bec:389c with SMTP id 006d021491bc7-72a2a2c78b0mr1681708eaf.36.1797613089945;
        Fri, 18 Dec 2026 08:58:09 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm11042072eaf.1.2026.12.18.08.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 2/4] io_uring/rsrc: fix accounting for cloned buffers with huge pages
Date: Fri, 18 Dec 2026 16:58:02 +0000
Message-ID: <20261218165804.1625064-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165804.1625064-1-axboe@kernel.dk>
References: <20261218165804.1625064-1-axboe@kernel.dk>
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

From: Hui Peng <benquike@gmail.com>

Commit efde156d91ba123f5db61b2b47ca94a5dd29c945 upstream.

Compound pages in registered buffers are accounted per ring, tracked in
ctx->hpage_acct and charged when a ring takes its first reference to a
given page. Cloning a buffer takes that reference in the destination ring
without charging for it, and io_buffer_unmap() only uncharges when it
drops the last reference to the buffer itself. Those two don't line up
once a ring drops its last reference to a compound page without also
being the last user of the buffer, and the charge for it never gets
dropped.

Charge compound pages on clone when they're new to the destination ring,
and uncharge them on unmap whenever the ring's reference count for the
page drops to zero, regardless of whether it's the last user of the
buffer. Regular pages are only charged by the registering ring, so those
still get uncharged by whoever releases the buffer last.

Fixes: df0a52537c0f ("io_uring/rsrc: add huge page accounting for registered buffers")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919221725.3706704-1-benquike@gmail.com
[axboe: split from original patch, and correct commit message, there is
 no double un-accounting here, just a leak of the accounting]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rsrc.c | 42 ++++++++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 082482df5ace..d7307a6120d1 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -175,8 +175,8 @@ static void io_free_imu(struct io_ring_ctx *ctx, struct io_mapped_ubuf *imu)
 		kvfree(imu);
 }
 
-static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
-					       struct io_mapped_ubuf *imu)
+static unsigned long io_imu_unaccount_hpages(struct io_ring_ctx *ctx,
+					     struct io_mapped_ubuf *imu)
 {
 	struct page *seen = NULL;
 	unsigned long acct = 0;
@@ -189,17 +189,14 @@ static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
 		struct page *page = imu->bvec[i].bv_page;
 		struct page *hpage;
 
-		if (!PageCompound(page)) {
-			acct++;
+		if (!PageCompound(page))
 			continue;
-		}
 
 		hpage = compound_head(page);
 		if (hpage == seen)
 			continue;
 		seen = hpage;
 
-		/* Unaccount on last reference */
 		if (hpage_acct_unref(ctx, hpage))
 			acct += page_size(hpage) >> PAGE_SHIFT;
 		cond_resched();
@@ -208,18 +205,38 @@ static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
 	return acct;
 }
 
+static unsigned long io_imu_unaccount_reg_pages(struct io_ring_ctx *ctx,
+						struct io_mapped_ubuf *imu)
+{
+	unsigned long acct = 0;
+	int i;
+
+	if (imu->flags & IO_REGBUF_F_KBUF || !ctx->user)
+		return 0;
+
+	for (i = 0; i < imu->nr_bvecs; i++) {
+		if (!PageCompound(imu->bvec[i].bv_page))
+			acct++;
+	}
+	return acct;
+}
+
 static void io_buffer_unmap(struct io_ring_ctx *ctx, struct io_mapped_ubuf *imu)
 {
-	unsigned long acct_pages = 0;
+	unsigned long acct_pages;
 
-	/* Always decrement, so it works for cloned buffers too */
-	acct_pages = io_buffer_unaccount_pages(ctx, imu);
+	/* Compound hpages are accounted per-ring in ctx->hpage_acct */
+	acct_pages = io_imu_unaccount_hpages(ctx, imu);
 
 	if (unlikely(refcount_read(&imu->refs) > 1)) {
-		if (!refcount_dec_and_test(&imu->refs))
+		if (!refcount_dec_and_test(&imu->refs)) {
+			if (acct_pages)
+				io_unaccount_mem(ctx->user, ctx->mm_account, acct_pages);
 			return;
+		}
 	}
 
+	acct_pages += io_imu_unaccount_reg_pages(ctx, imu);
 	if (acct_pages)
 		io_unaccount_mem(ctx->user, ctx->mm_account, acct_pages);
 	imu->release(imu->priv);
@@ -1300,6 +1317,7 @@ static int io_buffer_acct_cloned_hpages(struct io_ring_ctx *ctx,
 					struct io_mapped_ubuf *imu)
 {
 	struct page *seen = NULL;
+	unsigned long acct = 0;
 	int i, ret = 0;
 
 	if (imu->flags & IO_REGBUF_F_KBUF || !ctx->user)
@@ -1322,10 +1340,14 @@ static int io_buffer_acct_cloned_hpages(struct io_ring_ctx *ctx,
 		ret = hpage_acct_ref(ctx, hpage, &acct_new);
 		if (ret)
 			break;
+		if (acct_new)
+			acct += page_size(hpage) >> PAGE_SHIFT;
 
 		cond_resched();
 	}
 
+	if (!ret && acct)
+		ret = io_account_mem(ctx->user, ctx->mm_account, acct);
 	if (!ret)
 		return 0;
 
-- 
2.55.0

