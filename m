Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459321;
	b=Ywk6xbAhcVhT8rM5gjod4GYXs/dez1wGISWDMb7PBLtnzc3wqv4PQLD8c26/ocuwGU44
	 qtW82vBJPBorS3GXkdQbKPBDg05ascocYS1MgQ550h7JfCDtD+II/NnOup6XHOFqRBY8m
	 ePvTKr+uYVIdL1oVGpJWGPTogkKzg1hbWIC8l9G74/AsHRuRjFj8pVGu8pWmncTg12Cxw
	 A8HzJpAUlDr5IDoY2k0tsDaM5+cBK2TKfBy8vVcEc7ckZpml5roqbM0Wr9QemQPQIR78J
	 P+gGKaPoxsyugrPMkMEqMwKWOxBtw6yQFAI+99WxlsB3cX+JMOr1W1M8TewkHZyiWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
	b=jJzWPvw857RNm4SQQ6LBe8Zulle3FszkD6Ch043R3o16BzMmhhjXi+oWztLivF1oOBNl
	 BZqLTMuAQhzofrXuYbpl2AUmsp6QNiP1pTDFJfsCCNZdEppgm7VVoMW+EgfgQHIuPBW7G
	 LLorC4kO0zH9q3LDv22xeZrv5QRPImMl1xXpZ56QzWoqIftPuozR28UgMbAAMnmjZ9jJG
	 T0dYZ16H60ERWFrz/RvdvTEG/nnRTDFnJFdRVl0IhAQlJzt6V6MkOZXjEkkctIWI7xdHr
	 YcGxkUy/f8y22rpD6rWyHoOAWhrXHFW+Xn/cKTNP60TUk/2atWNfM9dZe/m0xveAJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6lyYGIX;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E021606A6A2
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E021606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6lyYGIX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff4679153so4445596f8f.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459320; x=1799064120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
        b=c6lyYGIX4k6O3aD6KOBnfZUr7PGy1kMXj4T4R1JMMEQUlKAImTZl9SkI35CY1ra7sr
         H0irA5cuULFaUpJ3rVv24ua32TlsWzYuq+Tq5jiOpAEoyz7en/bcDQjCuel2GoOSdkKA
         oDqwF8rx46UNDVJJ7XZTWC7bODkUvmOWKo1rYnBOpfHE30c63GJ55pNvq3FQtzXfHvDa
         Z9BrWafG1uWqDsMP5cKzQPuuWDu3yJU49XMyanyYAFyFlRurBBlJUVKOguNT4XdgqEoS
         p1lqEpURxJfJ+4tQwVgW1jKXGmy6droxrYEdKk5PIVUIAKwWIh0fogghQAPwQ05HtrjO
         UiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459320; x=1799064120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
        b=mxIXhMmFYRg28MeK5eo7wEerd+TNogyNzWIXM4elcp0q800WaRbmVqeM2K5ca37vt5
         mRucdovh2z+w4iqPnsTpTdqTCSxPEH788xg8t10pdkfC3htvhbEOxhUtDi80jU2nriQT
         t9FoKdQW/bSI+irYLsNxXWD3QIyj0ImYx/2xQbILkQsKu71e6R40rjAZfzkkbF67J8dN
         nDCyk5j2PUaiE//pPm5YLVGPUeKs8d3sD4zLC2FIv3YNGRgQptfCr31LS2ZwjU2dckeE
         6m35LmWg+QssoO6ebiySdhHVkebkjsVDjJL1F1+cHfRrfzg7emVydP1fnUA1a0KWZDyS
         ovcA==
X-Forwarded-Encrypted: i=1; AL+hErH5uRdKMo5vEn0I1Qschq72GiYabBy8Obxl1IULFqVt4+v7iqbA8yhaP2KFpn5eRSYjP2TplmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgI+Aaz6U8uc7VWgFAHeOlrApFypu4CyVvlaBydtBdsc/JjIZs
	XyBcCF7Lwt3CQkKzHVuAQPAryFRRYyS0JMjeVs5rOJW9twY4DFjY+i70
X-Gm-Gg: AZFdTZe9tagtOoxD+MlfkVaWlMnWU99DMD7UL7cwOUbJCOmDr0bJJb+24RbCxgljMFd
	HymWSkVvGjyeX9Lyr/3kqRJGVslYrva3Ux+7qIXHG8+HDWfxLX2Gzz+TjZuYXsWVV+bzRE3Ynms
	25FaxgAx7sp+zlKdj+aLLgJyvYtWzQf6E3jzYvK3i51D2vl/pNuM1P3F5ctvP0gIlyiVd//J8yv
	IrM7kubdP1bXW+dTC5f8QR30iLPaTe9MQq4ZserT+u7Ws7V7FG1hdDea6A7AJX7y8RzUAqswmob
	diCHKBG0I9CRJSPTbUvpSlh2wBAj0PGA6GFxm6UhL92wGp0OjDMvoHkl0+jKEx/XL+cJrFIsQTd
	Wr+XSXq9lSVs9FkMFPH9iMh44frUBPS8vIFPjOOP94+3UB0ZfMH0S1gs5ZAfPc+B5+k+ZgVr27U
	U16u1LyasjDUS0YdwaA0sj1UKVSrM/9G2unxG6sJtrr4QhfclynHzRrTrvZlPBflEYGg+RzV5J6
	FlCAyyN9FusRCdpV+Cq4vDhiPSuQecO+bKryk4pycnSv/1JGTZh5nEyIjNaHfE9TT88Pl1pfJYJ
	H6fEemVPSdNAfjISWt2Zd329NsVJkag1U3By4lyX83vWE9mm+/kVUrYyf90YrZdEO+Uvjz2AHF8
	XlJNABuydZCg5oP5wSLbcq70mp7M0xdtimlrCDdk7QvbcpMBm9GqPcT6OQr5fPt5PzysIwJXvQR
	xFO3d4s5lMk9DUxcBB9XonUybrqh83xWQgJQXoM7lWX1//+5DWguc1X3k7Skn1AZEbf29szzlMh
	A8=
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr31673153f8f.34.1798459319450;
        Mon, 28 Dec 2026 04:01:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Nicholas Dudar <main.kalliope@gmail.com>,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register in the 32-bit JIT
Date: Mon, 28 Dec 2026 13:01:54 +0100
Message-ID: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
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

The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
restores it only in the epilogue. But the kernel keeps the pointer to the
current thread_info in gp. Kernel functions that the program calls use it,
and interrupt handlers too, because the exception entry code does not set
gp again when it comes from kernel mode. With a wrong pointer the kernel
crashes or hangs.

BPF_REG_AX is used for constant blinding, but also in normal programs. The
verifier uses it for signed divisions by a register, and also when a tc
program reads skb->tstamp. In QEMU, both hang Linux 6.12.122, 6.18.68,
7.3.10 and 7.4 when the program runs many times. With
net.core.bpf_jit_harden=2, Linux 7.3.10 hangs in one of the first tests of
its test_bpf module.

Use the ra register instead. The JIT already saves and restores ra when a
program changes it, and nothing needs BPF_REG_AX after a call.

Tested on Linux 7.3.10 with the same module in QEMU, big-endian and
little-endian. With net.core.bpf_jit_harden=2 I left out the longest
tests, because one of them alone took almost 15 minutes.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 6577fabab52f..8f3c556c1252 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -89,7 +89,6 @@
 	 BIT(MIPS_R_S5) | \
 	 BIT(MIPS_R_S6) | \
 	 BIT(MIPS_R_S7) | \
-	 BIT(MIPS_R_GP) | \
 	 BIT(MIPS_R_FP) | \
 	 BIT(MIPS_R_RA))
 
@@ -104,8 +103,10 @@
  *    only one general-purpose register is actually needed for the mapping.
  *    We use the fp register for this purpose, and map the highest bits to
  *    the MIPS register r0 (zero).
- * 4) We use the MIPS gp and at registers as internal temporary registers
- *    for constant blinding. The gp register is callee-saved.
+ * 4) We use the MIPS ra and at registers as internal temporary registers
+ *    for constant blinding. The prologue saves the ra register when it is
+ *    clobbered. The gp register must not be used because it points to the
+ *    current thread_info.
  * 5) One 64-bit temporary register is mapped for use when sign-extending
  *    immediate operands. MIPS registers t6-t9 are available to the JIT
  *    for as temporaries when implementing complex 64-bit operations.
@@ -136,7 +137,7 @@ static const u8 bpf2mips32[][2] = {
 	[BPF_REG_FP] = {MIPS_R_ZERO, MIPS_R_FP},
 #endif
 	/* Temporary register for blinding constants */
-	[BPF_REG_AX] = {MIPS_R_GP, MIPS_R_AT},
+	[BPF_REG_AX] = {MIPS_R_RA, MIPS_R_AT},
 	/* Temporary register for internal JIT use */
 	[JIT_REG_TMP] = {MIPS_R_T7, MIPS_R_T6},
 };
-- 
2.54.0 (Apple Git-157)

