Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464866;
	b=0In3cg1QteVPRdV5c/kMSAhNv8G5DqxVmg9/eBtt62+E6xQa48G+nSnPPIPNS4acdhet
	 MRDIhHQzzDqWluFjQ0khy5r7fSPYeVDSZGbdCaYDnBIATnaFr7yphphwIgI5ftND6poch
	 VIpmDBDy1XQwWTJGvDv/RfnSU8Z9WNkcnNkvO3Wz+EEMhKroznXlYcSB4RoKFnT4koQCA
	 dy0b8GlEkhDCtih3OiI/yFV0V82UKM8XZtwayajLlH4yKGhskmJoR1npGq5RkjeaXD+r+
	 Kpi3UaatJEhfxDKJ3aHnzrLRwi2h1nqaBlbJlsJB7kURfXNro3ENVBHDyIoXGf8h5cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
	b=pL84A1Y+VXrSZwdM+T5rjxqkICbDSjI/DXKRWsYO+Imjc0Y54m8WK0U8omTyPINYk2JA
	 gClOB9kclZFp1nXU82hlofPKjZfKFuWrZzRpTTcBWYibvfJ8AKR6ZFhI671lXUfab/isY
	 wo6GVY1vtA/aZJTM5E3b979f87rDwt90lHzqhZZcRP2y6mrTQi2T0icHiO1PYs8Wzx/oK
	 oNB0VNBjln6Hq6tAf2JZ600KySdry/jJgeIqpNyOfFrzZduu84trySsTTpJzJNcndZgVF
	 C570DX3mR4IOumeJfWM6L13alrosZzS5C645/ByFYn5J7gKqCmlzVCwk06iHePm82BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd3rbOs7;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B029C606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 10:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B029C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd3rbOs7
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so979412a12.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 02:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464865; x=1797069665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
        b=dd3rbOs7PzbaMkEucM0/K8fYQpr4m9kP7nvAEso44D1ehYr8fKCFGf0gdYuWZWfYRx
         nCBR/mp1/lKfgyFZgu/rZ/wZwllm0B9e8884MulV8vNh8Ae8NrFO0XctzCUwL59tPzp6
         3HJjXJJACd8gErI/XA1P6PnglCWYdMLr7VVh7uvxaSC8Bg0lexcO/fDio+qAxl6D8SgF
         RPFw8N3NYVQ3es8rEVQ080mK4Mmk529L6ay4nXKzvraxysDnILCk6TqNqhMiaLyiJKyo
         JFIToMFwwchZ1kay9g7i7ULhax8CHy40t1qtSAPxa+NoBacqCoaTUsFlOQf/SWkbgSKn
         ZJxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464865; x=1797069665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
        b=oH6OyieQeMvpEwmaAXI8xvqsF81RFTPgHqx4kwhO7AJ1ispsl8bI1tWCWRvaXzUwZi
         UVup5JD5Ozg/+5O7D9Lz0xUBYTr2hgJ/DX0ZbspncR0WIcr6jPvOxo4Zn+kKN4+fZ5OH
         dPk9eFcB6Q/Pm9HVgE/EoQ7QfToFtaRX2rbw66F2/hrdJLlP3KBJX6KG4sE+pEOMLyxv
         u7hLCw+nWEAP9eI+v7R0ar3DKUTnidUQEfr/jXI/9r1YtnHsVbfTgHX3/RhBFuitZGjS
         1IfKTeXP/TcJrR1RJuKx2tYQV7poHunkCZkiXJgUQXN0/6LtujSnXXilHZGUqPPM3mBR
         SdGA==
X-Forwarded-Encrypted: i=1; AL+hErHi/oa6SN6MF9PgTmI999nO4MNh5I53kkkSTGAKM6Dos5fZy1DgnNR0gV4kCRve87QifOeSDb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8j8Ye/DZi/mmarYlV85SNG9PIfZy0qx8LhmsjUegNkh5yammpG
	CQ5kHeXab0+hPacjixDPI58DP9v/Rt6HNwnsBiBWYStHOkc3GUbe265h
X-Gm-Gg: AZFdTZfc2D0JrWFa0E1yG71ZLJNyt4vt0SYaX7Lpzgf69wKb8HSNtv+23+76wS7s3O9
	LAfTT3YIHLJUvFX+u3Wx6HU/HoWKSrhoNHLzPsB/CGQzz7JGYhOcRbt866lm66aF/P+eD10gKV6
	V64pP2L+MpbZwbu+YO7FtN1K+AAROIjBHbJP791ud20Qm/ij6rsCk9r4bgl7TGQSj4Tqo6oItKg
	gaaZ0APQ2ep4CJm0ENktMDxWFHWaKnCViXjekZqphQo985NJ0KXOfOvimmNChXMbjp4KSmQuOpB
	D+wcZIeCnf9/kpQKXy5lCjNG4AM+fP7/sNrdTmuoHYlKlZOZzPaW9Y5e475w1uE+LD1kAT8W2i1
	iiUbNH691D1Rnbm3WLzIeSDY1Z87TX0g1xyPnWZBjeHWsKLInoY3xxZSDcPz/vPVdxjAa65hMpH
	xGuBEIRsMltVEesYhrStxjjqHHSKeGRDj6Dzj0jDb2eDe0CMgxrkb7FBdbeTC32m3yJwfNsrDGH
	kebNl1r1fSrALdW1D+FGg1jKPTgMSKK2d9U3X8CnJ2bQ6LokBgLqSu9Y76EvaiHNFvAG62ahuMk
	/2y68JpNf0HYMIWEONSmDtMuAcOsjJj2MISXbJU3LBb2
X-Received: by 2002:a05:6a21:e01b:b0:414:1abc:6ead with SMTP id adf61e73a8af0-4156291eb14mr3866674637.74.1796464864902;
        Sat, 05 Dec 2026 02:01:04 -0800 (PST)
Received: from dell (80.107.232.153.ap.dti.ne.jp. [153.232.107.80])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355f3f4sm2823548a12.7.2026.12.05.02.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:01:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] accel/habanalabs: fix double-free in vm_ctx_init_with_ranges()
Date: Sat,  5 Dec 2026 18:00:58 +0800
Message-ID: <20261205100058.1569600-1-0xbeac@gmail.com>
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

vm_ctx_init_with_ranges() allocates all HL_VA_RANGE_TYPE_MAX entries of
ctx->va_range[]. When !hdev->pmmu_huge_range (Goya and Gaudi), it frees
ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] and aliases it to
ctx->va_range[HL_VA_RANGE_TYPE_HOST].

If va_range_init() subsequently fails for HL_VA_RANGE_TYPE_DRAM (for
example due to -ENOMEM in add_va_block_locked() during hl_device_open()
context creation, or -EFAULT), cleanup jumps to clear_host_huge_va_range
and falls through to free_va_range:, where the loop calls kfree() on
every slot in ctx->va_range[], freeing the HL_VA_RANGE_TYPE_HOST object
twice:

  BUG: KASAN: double-free in hl_vm_ctx_init
  Call Trace:
   kfree
   hl_vm_ctx_init

If ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] aliases
ctx->va_range[HL_VA_RANGE_TYPE_HOST], clear it to NULL before the
free_va_range loop. Checking pointer equality rather than
!hdev->pmmu_huge_range avoids leaking the separately allocated
HL_VA_RANGE_TYPE_HOST_HUGE entry on earlier hl_mmu_ctx_init() or
HL_VA_RANGE_TYPE_HOST failures before aliasing occurs.

Fixes: 64a7e2955d9a ("habanalabs: split the host MMU properties")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/accel/habanalabs/common/memory.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN
QEMU guest via hl_vm_ctx_init() with !hdev->pmmu_huge_range and a
failing DRAM va_range_init(): before this fix, KASAN reports a
double-free in hl_vm_ctx_init(); after this fix, 10/10 iterations
unwind cleanly with 0 KASAN, BUG, or WARNING diagnostics.

 drivers/accel/habanalabs/common/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accel/habanalabs/common/memory.c b/drivers/accel/habanalabs/common/memory.c
index 2f76776b4..d90c8bbfb 100644
--- a/drivers/accel/habanalabs/common/memory.c
+++ b/drivers/accel/habanalabs/common/memory.c
@@ -2686,6 +2686,9 @@ mmu_ctx_fini:
 	mutex_destroy(&ctx->mem_hash_lock);
 	hl_mmu_ctx_fini(ctx);
 free_va_range:
+	if (ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] ==
+	    ctx->va_range[HL_VA_RANGE_TYPE_HOST])
+		ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] = NULL;
 	for (i = 0 ; i < HL_VA_RANGE_TYPE_MAX ; i++)
 		kfree(ctx->va_range[i]);
 
-- 
2.53.0
