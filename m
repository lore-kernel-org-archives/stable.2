Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549107;
	b=BweUpUbY3j2Uget/i1iAohkXPJeyfQ3CCbUqOuN09+w4c98X6Oksg6r4Ew7RbT66Dq4D
	 ct3cgMMaBhQ3YQ7OF1zPH2I935A57LWv1l7DhicujqSw+OfV0oB6K3xYo+ug+a+KZBXLM
	 S9XPxmRA5rNJkB48cFjWfY/VXCJkQwFrwEp4UvNBDQG/taTPKgh7+mbGhO6fOR13GNUfT
	 SiSDnHzEHa1Yf2/AI5aCcrKqtd9lYc46mDW7ihWSYMUbumqzqbHMyfdWAA5LifDy2Qyv0
	 hUTCj1j/dlOqrZh+XY1Mef/dUTcBDYwkV7U0dH5cXBN6TVyVS84bXWLBpykzv5XRQmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549107;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pmGJWGVV1lsjztUQ61kRFraRURWuF8EBQSgzZKPa/3k=;
	b=oONmzxWx4OH2L8JR5aPyz5wnQNfBdJC/UDH8ImlFaKIO3IJ3Kj7LQcwzTxPEPvCiwwn6
	 LhtLjzf2rwwQ8iMG0oIAPq+bHjhHBehd17ENI5bu7yP4uENmCSvX+esKH3ebHcyAhiHlL
	 McGmzbp++Buw1X7HkZ7lAj8z5Bvm6zEYUTt2oy+VBX2trG1WqYnrFBdJ8pYanTVlRVo8E
	 7rGqIkipiVdT79c6kBNNcMq3zLaXp1jjlgZnIiC01qQaJMOaVWA/T7kMyg/UDWWHuyFXn
	 Iv7FAcJUTIHEPLbY/g8IWh57ugwXiFNzgabp1bLMQbeC6Awy20qAbv3vXuUZYz1hLYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VebXFQHZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99058606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VebXFQHZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549107;
	b=YpXiY5QGpkW9WXLbJdtLotNyVjYRFcFjhQI/Bj/LoZjI5rnicAPkQrhx/Ed8+IKFqYZS
	 58I9kSPRtQX4lr1d+xar62OOcPZxa2ONHm/8l4yPuzsyQPU+IVrAWuf/142h32UgjdgSm
	 bo2gU1njop06wpkwje/PDS/mt/BHuzW7hELbIT/GWQRzG68HJ3+nESn6ibyoJaUlZILHk
	 8oVnjN5Qc9p34kpHXWwLWwgjtktJ99BmHbdV9urIsuf8HoK3Wn7Sb8fs9CU9v2cCGRzmi
	 YTnZ368hgtxJT/zmX/YGkzyM7aT+2AHAdq38VREeFVkrxu7o3GUY1SYWhyozmz5mJoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549107;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pmGJWGVV1lsjztUQ61kRFraRURWuF8EBQSgzZKPa/3k=;
	b=E8d9wwxYs3Xw80ypuh2qJS/orLZZu63UsuFcWdESETxGPccnImpjFsAb7e1iKFsAKXeA
	 X7gkDY2vx3R1bVsdjJTQYCm8ffhMfixI3Y8mG0lzVyHqPRui46KMGG5eW3NTvBLVtn3t2
	 OXtmobzQ63Cbwu7FJi830Ea2dsJ1xEm4CT+QUvw+l738zuEx/jd54yAQhVxZzJOrDxRWm
	 5cDk3+QGgg6o+WollAuEDw05QcM0QNKG2ybOP6VT4ZmFFkyEAuZK3YVmDdESAH7/Pe/CL
	 wza9n3MXLNDN8FWD3ZlDFvE8GFGPHqslD8y9u8QXyh2bOWNp73IqRK9k0lAk6iQJM8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A10691F000DB;
	Tue, 29 Dec 2026 12:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549107;
	bh=pmGJWGVV1lsjztUQ61kRFraRURWuF8EBQSgzZKPa/3k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VebXFQHZgac4xgtWpsi8fan01dYMWqnpFk3L10Qok4Hkm+qRYQMhMR23g4pj905t1
	 vbbdEnyUqeR5i2dka324aKyd5vyUMNU4b41HjkKz3nyGxLR+6EnNiiF/VzEiqeOXkg
	 nHWs3k3Kghv7QJCn/4+cF1Ev5teG8TP4OdecFOzSP7NTVvW3OaiTYjUdLyaVhcYmds
	 M2AFa7+l0P9B4c2Xuis02G/vBuybeTEoY8QAIeh+X+C8epsmwVo+XreWvFWl+KZ24u
	 o2IUGyoe6GyiTdRgcjzC0+HMBjtj1UJqhLULuaYKjcDTwgtn53TjQ+gKKrwP77FqKU
	 OWD3poagIoN6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30F795865C;
	Tue, 29 Dec 2026 12:58:26 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:58:26 +0200
Subject: [PATCH] riscv: uaccess: untag the user pointer in the unsafe
 accessors
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-20-v1-1-8a6df3a67728@akamai.com>
X-B4-Tracking: v=1; b=H4sIAHGuM2sC/yXM0QpAQBCF4VfRXNuaHYW8ilzYNRgXaAcpeXeLy
 6/+cy5QDsIKVXJB4ENUljnCpgn4sZ0HNtJFAyHllqg0qyE0WWYRXVG0hB3EdA3cy/nd1M1v3d3
 Efnu3cN8PaytBRmgAAAA=
X-Change-ID: 20261228-p-20-33100b77a20d
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Jisheng Zhang <jszhang@kernel.org>, Cyril Bur <cyrilbur@tenstorrent.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549105; l=3518;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=oJIFejjtlP9VKk4ljksawEkNCRZiye095av20gzEmxY=;
 b=JXr3Z8c5W/zyE/aADmkHOZN0x++EsaVD3NiQxz0UMvI1qHjyhY4IzduhjXHike6PqILyfRp6f
 QcflHMe181KBmRtmz1YkxCCzsoR2lEMQep8S4HK+uaC5oZRorN4cuVJ
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

user_access_begin() checks the pointer with access_ok(), which looks at
untagged_addr(ptr), but arch_unsafe_get_user(), arch_unsafe_put_user(),
unsafe_copy_to_user() and unsafe_copy_from_user() then access the raw
pointer. When the tagged address ABI is enabled, the checked and the
accessed address differ, and as described in commit 405290be962b
("riscv: futex: untag the user pointer before the atomic access"),
supervisor accesses are not pointer-masked, so with Sv57 and PMLEN=16
the tagged pointer can name a kernel address.

That commit fixed the futex helpers, but not these accessors, which are
used by generic code such as strncpy_from_user() and filldir64() on
pointers passed in by user space. Before commit 19500c6dbc5c ("riscv:
implement user_access_begin() and families"), the generic fallbacks used
__get_user() and __put_user(), which untag the pointer.

Untag the pointer in the unsafe accessors as well, like __get_user(),
__put_user() and raw_copy_{to,from}_user() do. In the get/put helpers
the pointer is untagged once into a local variable, so the argument is
also evaluated only once.

Found with an AI-assisted code review (Claude Code).
Compile-tested only: riscv64 defconfig with CONFIG_RISCV_ISA_SUPM=y
and rv32_defconfig build with W=1 and no new warnings. Not run, as no
hardware or emulator with pointer masking was available.

Fixes: 19500c6dbc5c ("riscv: implement user_access_begin() and families")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 arch/riscv/include/asm/uaccess.h | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..1f77cabd4d04 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -469,22 +469,28 @@ static inline void user_access_restore(unsigned long enabled) { }
 /*
  * We want the unsafe accessors to always be inlined and use
  * the error labels - thus the macro games.
+ *
+ * user_access_begin() only checks the untagged pointer, so untag it
+ * here as well, like __get_user() and __put_user() do.
  */
-#define arch_unsafe_put_user(x, ptr, label)				\
-	__put_user_nocheck(x, (ptr), label)
+#define arch_unsafe_put_user(x, ptr, label)	do {			\
+	__typeof__(*(ptr)) __user *__pu_uptr = untagged_addr(ptr);	\
+	__put_user_nocheck(x, __pu_uptr, label);			\
+} while (0)
 
 #define arch_unsafe_get_user(x, ptr, label)	do {			\
+	const __typeof__(*(ptr)) __user *__gu_uptr = untagged_addr(ptr); \
 	__inttype(*(ptr)) __gu_val;					\
-	__get_user_nocheck(__gu_val, (ptr), label);			\
+	__get_user_nocheck(__gu_val, __gu_uptr, label);			\
 	(x) = (__force __typeof__(*(ptr)))__gu_val;			\
 } while (0)
 
 #define unsafe_copy_to_user(_dst, _src, _len, label)			\
-	if (__asm_copy_to_user_sum_enabled(_dst, _src, _len))		\
+	if (__asm_copy_to_user_sum_enabled(untagged_addr(_dst), _src, _len)) \
 		goto label;
 
 #define unsafe_copy_from_user(_dst, _src, _len, label)			\
-	if (__asm_copy_from_user_sum_enabled(_dst, _src, _len))		\
+	if (__asm_copy_from_user_sum_enabled(_dst, untagged_addr(_src), _len)) \
 		goto label;
 
 #else /* CONFIG_MMU */

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-20-33100b77a20d

Best regards,
--  
Shahak Morag <smorag@akamai.com>


