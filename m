Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584205;
	b=hKkyx32/4ktYGaoUWOz8PppOR/8RU98W+nTK/hIxFL1NIZR96asaYDdaREDOV8kgqWGU
	 2HV2mIJ43FuD2mSdCRTrb7nxHD18ZEhaY7lc1JAfRVGs70cK0BCf4hWXfBFLBRpXvo7uC
	 90Ly5hzP1TBqnk/lKR/oxCbeB6sOc6bOTTfSUO+MptcWLXU1avAG76I271lsqzRw8LEem
	 56tgdgw0VVuK4GoacIRwUEHhWeuwuuXExlJocryyeHTgb+/2i21a1kXb6yyriu5yMywjr
	 PpWeova9Z2Pz/b96K/Gtckk9NorTExQNtAXN9lBpO8BtUw7yXvisi57uoUfSrMJSGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
	b=X04B3Vn4y88Fvks1ReEM548AxtixMVPNcmSBFtxbImnjLccar3RaA0jys1+3rIkr6TqJ
	 oxehaUbpiFX/Sr00bi6EvfCHTiN1v8jX4ojMBWwHZa7Ye0Xx1cl2Y5pteoq30uesDShRj
	 w+ZvD1w9TNaXf1E1s7zh4LTpZ6MHiECAtGEdhiSJocWKzEOseEUTyON6xEr1rHqdBS4k9
	 5HMJGA4b34fsn9T2WPU0VDaDr0QTM1ZC65BkCmEfFkZ7E3kSRx5hpqvi+uN5CoI5GHOwt
	 915aDq5ln3yPEbvFQZHQ2bHoVRClRNe5+C+p8QH/NQG3GMz3h/O1DReBFiLAzmiKAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B1A606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B1A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5a89895a1dso51944766b.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584203; x=1799189003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=lhQbK7CHGU7BwES1ySS5ng9Yx4kkVCdrYSxyt0LkI1uYfqVGwFr6WiP72ZY2fwCPtJ
         A58TQQCZAAdULmnIqcUYbucCHJd9d8Qys3Ld3SeMQe6vI7Uww7OgSHDbmB6VMUmJXfJi
         lD2+8d0Yzdd7NEDvDjVaicrM1X8e+vsVxSofArKqVgEPklaHQnn/O3VkWaL6+/7akSW1
         IAmDoG8fpTzoES+C1oPU/Q9SPSaFLWGilOd49a4STYdT6CiIE5qfm+kZnDJUDdlGrAK1
         d/Rt3avftFr+m5cv5atAZq17XXZgjE4xN7VRCAL4s7mOd/34JvjG68O6Yy3vZeuWTxtf
         6FAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584203; x=1799189003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=hnQyFSXQDirG9C4hqQ6TqCivxbiV8QJgzs4NwJ5aAXUE50FEqW+Btzdjho3THCa5yz
         E9xkFlsi8ZUR8rTXwm3+maYy2Lirfr36Un4yjQdBj8hC51FhINyWUl4+Zi8eKlzNabh7
         MgRqcDcIu0HJFtgUeQnPwsI7M4NMQWcf8z4Ngs5NLBAkvc2qCBDFGugV3tGbBidE5Nzj
         oKQUpMx5IF3x3qiutOwbe1k2m4Ygvj9bl5PzK31KZx8alqEFao5ggTiYY9AKNq/JS7mh
         Zmt+rDhvqftsqcvi5fd4tLmb7UEtG0s061FORlT1grYlLiCGXKS0DQwJnycO1BcV0yd6
         O22Q==
X-Forwarded-Encrypted: i=1; AL+hErGFzlT0K2BETVXuOxdXdvIMUEU2FkRc0KHkD0cieRm3ncc9h4oSKH+WFcJybxBeP1nS3fAAT8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ZuGOx53weH8lqPO1qtenqop9Udtrg78vR3GaCDM1e/tPUWoB
	AWGSu/nptPo/u+IiJ796xaxHguQzZxdRXaK/s0o2Xhm1XnPAMTZU1skh
X-Gm-Gg: AZFdTZft5IW2Ry8QvSHPS3cEqvbAEW8ocJ1AmRNw6wBDYvGHTM+Z8SY6Ozn3WZLHGIO
	z0P5M3y2Yq972xnsjGA4Ilpf7CBbUbntb4SasI+cmBBY4q0sz6NjRU15IxPjygOhMUly9k/b3G1
	kcxlrmK8zGkdZxq5SpMjEdCQBDpOm8aQsZPCgHhv0RnewD/TV3Af2Wwc6w1FxoxgQKiMWkzKL7O
	4YanLE7euTwEh43USn42hMZGcFqrCeDJnYJn4AiuU/MeCvpFITwAtTiEXvsoST3dChq75GxJE/g
	MZr9Kj3RMtCELcEW/I5poIyHfQHyyoeOZ+wX1IYUB3Dg5OqFjVkgiBu/aTR56kovjGy1AdfulDO
	b7YPQ9oMmCR7frk+r2zhUepzZAj4/znL424A+PZA3fCF/DcePAlpD/+uYDl/5WKn0gstCdigtae
	6oIX4Mp0X+bcQg05afjruyArUwzB0lwMOWKIksWXUYaYQtAdtnLFD3fSfQWmj7xYuKNDaLfOewT
	E4PGUlyfXB9qqaZSaC1kJ+YJNXTbTK3oafk1watgZPD4jLUC1XOTcHsZacNy4ruyzZpvzOme73H
	ND3Mfdjuf5WgsruPUgDSJHeuq2zVEl5ks4bMWHoSlk9wkPanQ3nY1MeeqRDab4CfW+nJsR+20TI
	yH/0TKNt7H9qwblFwQrpKlNv+Qn5vEyOAYdu9xPg+k5cDREfDllZvhCTcARsIT29I5YiVcc8WFi
	f/kCrAHk2aDufysQvDxIlVp6EpJhf2bBipRd7Ji3Vn
X-Received: by 2002:a17:907:b41d:b0:c59:a8e0:5280 with SMTP id a640c23a62f3a-c59ea82a182mr1305046566b.32.1798584202818;
        Tue, 29 Dec 2026 14:43:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm919317666b.50.2026.12.29.14.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: tsbogend@alpha.franken.de,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org
Cc: mic@digikod.net,
	bpf@vger.kernel.org,
	paulburton@kernel.org,
	will@kernel.org,
	peterz@infradead.org,
	boqun@kernel.org,
	mark.rutland@arm.com,
	gary@garyguo.net,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix truncated return value of atomic64_fetch_*()
Date: Wed, 30 Dec 2026 01:43:15 +0300
Message-Id: <20261229224315.1656672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On a mips64 kernel built with clang 20, Landlock domain IDs are wrong and
its KUnit tests fail. The IDs start at 2^32 plus a random value, but the
audit log shows, for example, domain=ffffffffac68650f. All IDs seen there
in three boots were sign-extended 32-bit values. Over six boots, 3 to 6 of
the 12 landlock_id tests failed; the number varies because the tests use
random start values.

ATOMIC_FETCH_OP() declares its temporaries as int also when it generates
the atomic64 functions, so atomic64_fetch_{add,sub,and,or,xor}() return
only the low 32 bits of the old value, sign extended. The value in memory
is correct. ATOMIC_OP_RETURN() uses the right type.

clang emits a sll for the conversion, which drops the high word. GCC 10
happens to return the full register there: with the same config the tests
pass and the IDs are correct. But GCC assumes the range of an int as well,
and folds a comparison of the result with 2^32 to false. The path without
LL/SC truncates with both compilers.

Use the type passed to the macro.

Found using my test setup and fixed with AI assistance (Claude).
With the fix, all 12 tests pass and the IDs are above 2^32 in three boots,
with both compilers. The interpreter uses these functions for BPF_ATOMIC as
well: with clang, 2160 cases of a BPF test of the 64-bit fetch operations
returned a wrong value before, and none after. All tests were run under
qemu-system-mips64el (malta).

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/include/asm/atomic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..9b246de2e2df 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -106,7 +106,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 static __inline__ type							\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
-	int temp, result;						\
+	type temp, result;						\
 									\
 	if (!kernel_uses_llsc) {					\
 		unsigned long flags;					\
-- 
2.34.1

