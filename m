Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446302;
	b=YQuC2FhViAky4DpAai09HtGsK17MMBsnCqDNli8N4z3IG3xxZhWgV12bmf1DUn8BSUKf
	 7kQovO6sg/VBwsOcakBJmEHoW//ymqOHR0w3XffWdaD4HdALsrGw+eOExa1agBH6dEL3e
	 SQWNkYAvJpEXugOr+VT+dz19LqQc/2k9YwgD+xm2zFgo+iC/mtdz7L0acueUAr3y03cbw
	 +6TNOAfEf18sIosPTK4L97EvmC1lLOq2xSxo6pgvymTk0p639tNrg4U1XMEeEB5XyJWcQ
	 hYFDUddh6fXBoLZV5UasRe5LFdBNnVaOcy4fMN2YCD3+/RM5OxvmtSMGbo8ZzlYPbuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
	b=x6ZP5nLEMKH1TEoymWEpsMmftHSMiShlhIZk1FMR4uIYVN4swudQbnyV5h4vBDa0fIU7
	 1B7IulC+HugDbmbqw/hBx712/gN/zN3DPuA/ymASAH3VbMGYH1nR/a9wJP/JKHHFSZafQ
	 p8KwaCDiR72tTLgYvpQnxbFYHF7uHAhAsBDjxdJkvF/cnfkCRuCv0lQiVgNm6KwmBpCN4
	 TujNgf0g+arRgJV/dG1SZUqcvEdcLbLghEky5wvkZld+0+v4Se1GaMZE3UITvjHc6lgtJ
	 3Sy8VMlMMmLpY9RuZtKpfmX4p+Hb4fK1TthGcmxuvfvQ9cQHx72LthJ4olaMD64mo2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B1F606A684
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B1F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1099118f8f.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446300; x=1799051100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=zoc70qaCikLH115f5jxPT5i3kT6lOUpQpha6bqqvmqgLcQD079dRdw4k5AJ+Rv8EoT
         3Gbhi0if3RewaF3+v9YQ0lud7zNxn6cZSezaNsP+k4pRUFHlJG8Zl3sUIGHKeDoYPXsB
         3gCX5XxSNVOBTy27itbpN/yHl7gOP9ZpdfV/YkU6iEFpU4JYYUBF0rjmJnuxu1WpyxeV
         NmOoUxtC+TEi07OIBv0JIaih8WdkhJQfADdpmwd5SO0/8zqYZd73j+Izuk2mjqFbJVLK
         lcJ6p+RUae+tJaVAcU5wZWPwCzw5QpSUbDWiNSkAE+d/RYPMgEQ9wgnkl0wnN/cpNF95
         rJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446300; x=1799051100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=tRTUX88R1O8IEjKMIVv0O5UwQ3kZ1tM2MuBRF1lEUDym+0MvGi9vufhLaghIFwVaTD
         xXdQzSalHZjcEONEQrUDcypkWkPL5bPT40VQo9trFL2kN4hbYVg5pMgv9Lcq+/WPdUy7
         SWu7c9fruPW8j5ORKiGyIzWIyQyph+L9JeQ8wIiKg+ZRxwDUz+FkQ30n/pL4VPBv6lQk
         PIcktZecMiBNnIvJqgArsFMAi29teg0Alg8kVSm72HFQB6qKIlOBPQdOnlq6L7vr+ALn
         rtJrC/Aj5DqxDFiNzzqu40WQksphjAu28M1bzWJv6RJDmM2DBrypmQEGIuE0PGN/eP2S
         0TsA==
X-Forwarded-Encrypted: i=1; AL+hErFSVf3XCCvm5NUwDNRMrn/VCnF9YZK6nf3+ursIDFN1fAG2Re95jl+lIyr5ilQm6f+2AMSbgTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTfQvyZ1IxGCRDOdP21qC723kr9eprDDqMrnpJ4pc9UGnGA5JB
	dSEFb8/XVFGo3BKsdWDcGUkfanA3gItFi1kvJUOYVVzX27DizpMHbE7a
X-Gm-Gg: AZFdTZcuT3xqYTzanSZFK4Lmelr7u8oXz35kVmSDKsrLQJDTkDpDy0sxLMpJsw3nztt
	q7rG4euW3Z6CWLpVbVU+HZHvMAxrSMxzw79gP6ZD5gIhAUwv27GzOsjQ/Zn7YUp/bD1ntjW0NTN
	Fg+5D3iYotJOM2ODdFdL9ZhLVuYA7FeS3GAoi3QnYl8H9QgeVms2rLGuS6mxMRiD3Faevi2baua
	aHbipVwg6NPvkAMm/PAcPKjXI1hp/JLv8srgEGX6Mg4gCCN7nT9wWdLIFjjU4dRk2FPwS1Diy+n
	LwQoMFBnyIBExphMjU1KSVLEGI2bAJrHmtjz8oJYsxOK6yWoPBsot3C+OKiS7WMfKUXTFZmMVlS
	jIQG4bvSTpS1omBczGdspaJBrukaL6eA2Xj2qzrN1y73waD5YVbUOU1APoMn6QPJU0C49o1dKMV
	pXDcc7nsXp4c+gNQ/Xgrpa51DukIF2Z46FRakFuvrMe09JVB4eu16KNqb/ot3NC89Agyggj0j9C
	vvVW3IJYj2fWN24yJQnR8d3JyqSgcWw+7At3qAXsWm02ZDivQDryVXf7O1a+Bee1ahjNDAkn93e
	+d57+0P1HwDSObJG2G4VwNnfE88Ae1h5nCd5yyHIiCfi0uqdAu3EiOrLNaSL7jxowseIJaol+sC
	35R+68z9R0Pdt737ukUNu1XOK/DAYhLW/sU7UM70eATf38ernCVrfxrRka7bGKRiG4sHVSLRnIR
	PbGKbs3eJlJoZcPE9RHICeLvEKrIljVtdMWdMmU6AZtww89FFRCq35fV5v/fkSOPMH1qHCFpSTO
	Q==
X-Received: by 2002:a05:6000:4387:b0:4f1:6ddc:e1dd with SMTP id ffacd0b85a97d-4f16ddce514mr1362119f8f.11.1798446299885;
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm35518575f8f.52.2026.12.28.00.24.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Paul Burton <paulburton@kernel.org>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix the type of the result in atomic64_fetch_*()
Date: Mon, 28 Dec 2026 09:24:58 +0100
Message-ID: <20261228082458.97820-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ATOMIC_FETCH_OP() creates the 64-bit functions too, but it always keeps
the old value in an int. Clang sign extends it with a sll instruction,
so the upper 32 bits are lost. GCC 14 returns the whole register, but it
assumes that the value fits into an int and optimizes the callers based
on that.

A 64-bit kernel built with either of them hits a BUG during boot when
CONFIG_ATOMIC64_SELFTEST is enabled. With Clang, the BPF interpreter
also returns wrong values for 64-bit atomics with BPF_FETCH, and
test_bpf fails.

Use the type from the parameter of the macro, as the other macros do.

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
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
2.54.0 (Apple Git-157)

