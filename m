Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617560;
	b=kCPvZvZM7gXlY3C3ooIajzcwtG02rDFJ2H0vVi0B5YL/qPuVUpfgE4jfddAz9xQ5bK4l
	 x+KIasQSE6/IbFRyGBFANTWb5fzqXM6riuLc41NeH0601WYxaBwYq6B6MKjE3k5XpiMbQ
	 S2la7/9CWunlxMIIxxQ7LHsHbS7OCSo2W2gSHK5eiiEkia/Pq+pRg/5nZF5aiOkrNE9Ou
	 hKAjsAC2EkM8LtRYKoaK3inaeJvPSCSa1tKEXtoGYrPyN+Xlapg72BHQ7ayEjxzmUg6TQ
	 D6cK1cLJyrAsi0WqcKlV7zsGUcilUPLWTlKwAcjz4o3/HRVR9QIKMykPPUrKu7uYjKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
	b=0fmvQbZdFi+Coj83VTNIUdKJ6IUvvXMBDjnbIF2PeFJeHK+OpK0QiVJbRf3XiGiHj6tp
	 PV96SyAX9LRhGhcQxdEAwuaewa4WtBeKMYHdx+uBhcqiyaac+HZMjiD8ProlKS+9ohzNY
	 /ozSkdV/dINicMYxwpVqS7hbz/36P7JV97l/4//ygR+nqNH0x+KJsQLn7oQzublHcBbQ3
	 oGEOM00mqTg+f3FT2qeaWZrlRNwhcjIVY8APxYp5sPXarJoql6zwQ/uObBduz8K3hHxKi
	 rjvvM0S18IbUdkVNvrSIT+y4CAFkhCkn8o9F/HimTR3BVzS2XQq2HbM5FdRvdeOv33w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv5Zvhqa;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6652606A693
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6652606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv5Zvhqa
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so54023635e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617558; x=1799222358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=Fv5Zvhqa7gertlqLEQlOOCNLuqddVpgV9ED4uwi3JL8mgrhL0C24IXbypqAnrLDULi
         FPff7uZIoO9OgenUj448GKOv1TnHsEaadn1oknP8sBxmChA9jyV9eeOYd1pOdWkERTMv
         xrGQHyEY7+pQAxUgp6VFIoix6LCpj3cYKkotkP6ILNc33qO3ZFa/uZ80QAJeLp+zzWzi
         w5lfc/FWLYMDnOg3PA8GAoe7YdZi7MBu+H9+VNqvjm1aSwReXyUkOYySOLHSpMyRkQKV
         h9qNNtdtsUhuwj1niWPTacq6lLQTU6FOXmmg6+/cV/0tRsgoZOCX+GbGnGNwDj03dklF
         0cJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617558; x=1799222358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=BFwofH6Exy/Ascz3+45PZFJkWkZ6qqC5+P/kpaMs49TLjW1M6LNVTRqg037XNbNIhM
         rtA9vFnf8D/oaQL+xfYCFjDC5q/yXrFdfYLMsPgzm/QOAqFH4tR5ZxJX4LSlGzLJL6bs
         ckRDVE4nXRUZqKtSU+RN5uOhddqBunng5qhC9Ruq/OTT9G3WUss5w/EDQTqKxD30hOdL
         QGJPnaaAbB9k7cWtFzEwFoxX66g4OZ3fo+vEwVjtrwO0zvM7BfapunRU11ftceXMpPxW
         PXaugWn7Sqo/3R/5ih7hStiBu6sqSvaIvhdQUhuzUURjLoHtMH5MYZQ1V6su4vpKtzaX
         rffg==
X-Forwarded-Encrypted: i=1; AL+hErE2v8t2RwbJNR2vbC3M5iEuQnuukmIdkPctq/hqxAncYOjDc2lkc6daLtpp8SkSyhhpBQbpG+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOgaiHeoz+vH/Mw6ZxRMQxSFOrEC71LcgCmaM3hrMEES8iylKk
	o+huu8iK+bvFOEzycK1VSUsR7Qi2GlDG63BSH2dYylXzCqXF2CUz1u6k
X-Gm-Gg: AZFdTZcMnznw2VZJo3AjTgF8WKAk47/knzs5PKt/3xLt3/R15zMPER7gmnXUfSDOwV6
	OHsagSwFe9hwgd+GLz+ciThzohtxjYqWRqBMpi1hiN769KZ6w/NdZn6IkBXK2ykGGVaXDjJ3ANL
	qvAN/e/nfXfcmVuU/FxDxAFz6TAyfo4KMTvjjbAiOJibfvoBKIFgItLGFp/FU0kfFXg4BBbgagh
	KUCBu5ReB2uXd8smwz34RseOh6UJpLvOHfyvfpHhnVqB3N0k9YjFJ+UiMdOb7ZnzjXHBGO022li
	COZ9YtnGRUMaTP9H0qVHB6nfp+m2VLKUzetKTX+qrpYpPobBcP5ZlExoUsGDMWEjrSaPMiQ3/wp
	zDHN1zTwW3naeyh3lM1WaHxaGL9krN5N0oFNqRPBkPjbgzbPpDQI07U4VhXZeiqx4pS6MFGu7fR
	JUfM89sYxc9hxT2ExoGEYO9+ARJ03y4HP/ooOK137M6ZxacqwI4sLfMTbjlbi7m1f7rfIr51Yby
	Cg2wMKADRTm0WBTYulmNfZf3CGN6LDYr7eVdtIVVZ7nvGQec2otvYlqbysfVSBwt4fq3I9yAEjl
	J7B/rWhgqo98GTGOYgz9zAxm5TkksfADMNTtOBkxvkF+/nXCEYeG6fhx6wsOrITl9kvf/vpeaPE
	GbxTxlja2mK3jmx9d/L/m2e1feCHj2S3pD6RPWyAVWfVPlF71ZXAAZf1stcs0tpQG+ex7axKqf+
	aJoJ2orGibu5Ne9wgE8oVJA7hQngJZxYbTreUV4KtwSAg+o1HTJkqqjELE7kjNSuCKgj3E7pYjs
	Tk=
X-Received: by 2002:a05:6000:2282:b0:4f1:5b9e:926d with SMTP id ffacd0b85a97d-4f16a2e833emr12748108f8f.44.1798617558009;
        Tue, 29 Dec 2026 23:59:18 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	WANG Rui <wangrui@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	loongarch@lists.linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] LoongArch: Sign extend the compare value in the other LL/SC loops
Date: Wed, 30 Dec 2026 08:59:14 +0100
Message-ID: <20261230075914.58767-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
References: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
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

futex_atomic_cmpxchg_inatomic(), arch_atomic_fetch_add_unless() and
__cmpxchg_small() have the same problem. The compiler does not have to
sign extend the value that they compare with the result of ll.w.

For example, Clang 23 can generate wrong code for a cmpxchg() on a u8 in
the last byte of a word. The new value is then not stored when the old one
has the highest bit set. With GCC 16, arch_atomic_fetch_add_unless() can
add to a value that it should leave alone. I saw this only in a small
test, not in the kernels that I built.

RISC-V fixed futexes in the same way in commit 599c44cd21f4 ("riscv/futex:
sign extend compare value in atomic cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Fixes: 7153c3cbb5b9 ("LoongArch: Add misc common routines")
Fixes: 720dc7ab252b ("LoongArch: Add subword xchg/cmpxchg emulation")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/atomic.h  | 2 +-
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 arch/loongarch/include/asm/futex.h   | 2 +-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/include/asm/atomic.h b/arch/loongarch/include/asm/atomic.h
index 444b9ddcd004..27527385284b 100644
--- a/arch/loongarch/include/asm/atomic.h
+++ b/arch/loongarch/include/asm/atomic.h
@@ -60,7 +60,7 @@ static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 		"2:\n"
 		: [p]"=&r" (prev), [rc]"=&r" (rc),
 		  [c]"=ZB" (v->counter)
-		: [a]"r" (a), [u]"r" (u)
+		: [a]"r" (a), [u]"r" ((long)u)
 		: "memory");
 
 	return prev;
diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index ca082c64c8df..f18e54fac731 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -167,6 +167,10 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	 */
 	ptr32 = (volatile u32 *)((unsigned long)ptr & ~0x3);
 
+	/*
+	 * ll.w sign extends the value and bne compares the whole registers,
+	 * so mask and old need to be sign extended too.
+	 */
 	asm volatile (
 	"1:	ll.w		%0, %3		\n"
 	"	and		%1, %0, %z4	\n"
@@ -180,7 +184,7 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	__WEAK_LLSC_MB
 	"3:					\n"
 	: "=&r" (old32), "=&r" (temp), "=ZC" (*ptr32)
-	: "ZC" (*ptr32), "Jr" (mask), "Jr" (old), "Jr" (new)
+	: "ZC" (*ptr32), "Jr" ((long)(s32)mask), "Jr" ((long)(s32)old), "Jr" (new)
 	: "memory");
 
 	return (old32 & mask) >> shift;
diff --git a/arch/loongarch/include/asm/futex.h b/arch/loongarch/include/asm/futex.h
index 042ca4448e4d..1fab382ac788 100644
--- a/arch/loongarch/include/asm/futex.h
+++ b/arch/loongarch/include/asm/futex.h
@@ -83,7 +83,7 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr, u32 oldval, u32 newv
 	_ASM_EXTABLE_UACCESS_ERR(1b, 3b, %0)
 	_ASM_EXTABLE_UACCESS_ERR(2b, 3b, %0)
 	: "+r" (ret), "=&r" (val), "=ZC" (*uaddr)
-	: "ZC" (*uaddr), "Jr" (oldval), "Jr" (newval)
+	: "ZC" (*uaddr), "Jr" ((long)(s32)oldval), "Jr" (newval)
 	: "memory", "t0");
 
 	*uval = val;
-- 
2.54.0 (Apple Git-157)

