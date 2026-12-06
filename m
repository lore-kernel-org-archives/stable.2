Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532917;
	b=m59Srzbnntl/mJzQH+9X1srnyoFLxp+sko+kp39h7qew9s5zp+2riVD7qDubNwpd5C8z
	 Q0OL8R5rxEg3HFXIJpL5x2F6QLGdIHKDnxZd70GBLCcmGMQOo4Ku9ve3wcO3m0aEddO+N
	 +Eb01jbnUx1MH19FNCyY3Gwv03pqIOtALTvpTrU3VYMCiaD71rGhwdNeyYBi+Jt56tWp6
	 qIBAt74bxalC2y2e9XTu2tJVcnVSW2eRhREW/hJ3oT7voJ/7WoOi4420xE3IAj4QNdmyG
	 NRYhKjD/rIYKwiKO9iATG2tHHaNVhxtHlOJ3l7d1XxxSqbGdFgs0wGgusMleBHJ5IWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6E2/t1bv/kK08qXLWB7o7npPE7KJxvq+WVDuzDGE/E=;
	b=hRbfTu1sf/j72MOuMqVv0sRAAyLNd2/rQWbqaovpXy9YXtRCf8Qm9WcZ9y+fYfrJi/zT
	 44po2OyXKKiCCKjtmEwIuYVJtMd7QUjKL3vcd2xbgMsU4ifxZBWh1fdWyLQbhHvK51RDj
	 No/iyqlTbe2ZrRxoXieUVElU3j3UB3x6QpRjYrAAi2CSJFq0/DvInqGGAbQyqxZItViJJ
	 nKlCD+90SlcPDkJ4VIrvjnsfcykUa44xhLFTh84sBdYOgNYCjcWFqpG6X78dhwsBj4B/1
	 lzUQAlYxTAVu+k2WdQBAbbph5zVGtxm1ko21px8jL14uoW7uTq6KwGppIvkxVsHAiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htbibr09;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A296606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 04:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A296606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htbibr09
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so1236825b3a.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 20:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532916; x=1797137716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6E2/t1bv/kK08qXLWB7o7npPE7KJxvq+WVDuzDGE/E=;
        b=htbibr09h1jDw+8N4sciGjD575j6d+meiRrKqZq+JCarF0qzLKvYoh09YPoWJ9ChxM
         kfNGP/5jQsTINQeaz1JNB2uTgRFb2xPlSu0hQkkc/mLXqNt1ws/wQQ7bdffAXmup7idZ
         Xwn0t2c8Z6tThkQm7duj2CDM1HBJhvmVE/9y3Sb+hDzbLCG00xAbl3BwMVk6whKWjqr3
         BgX2y4AGMiw5CetF9bo5SPpvELETe+Su//uN1/gNKKaImciqv2lySYXZNKGxHHUCOyNg
         vK59NpLbNex+kDyDyEVMNuM87fvsVyiyfSoH1vWFK0HtB9GUAcZVnWPx1ixB1VllsO2l
         i1dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532916; x=1797137716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6E2/t1bv/kK08qXLWB7o7npPE7KJxvq+WVDuzDGE/E=;
        b=dh1ELlDVN9+2g+DspmUB4oHSctMreC+T1+Z72pHzSKG23oV+XMIXBDZ3QQse+L9UuD
         NzNebmxB6lI913Tsl2wJ1nrI8oFqLbzIlDoaxfxh48hXwx7VCyb/7cLkm1TiDIAEeAjQ
         iOXZotTbwwf1t4s8Ip54Y5SBOHbs5j6IcpKgE3dspADku7DqVcK9pW1hrywEuo111DGA
         8oMMfKjxciECptQsFduutvfmslCMGFGCo82BGjMEeJJNnb7rKVWYYPIqt0m+sZkxXvo5
         O5aTDvU13u5QZ5IE8vWCUx+HPYrIRnF4ZOmdvzRCGG81Y/V1HaASDOKIMWbGu73OYSiL
         cJpQ==
X-Forwarded-Encrypted: i=1; AL+hErGic4ouOlKvt4p7BZF7p759ouG5aDDWPn0Trb5xeTKsHg8mKDn9JP2rng8qj1BkX+gzTcJIQ3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGOw7koxC7XqGkGDYVxXwhVYlYTC9VRqpVAAfq8VnWSEYqWilq
	Koqlkt9aHO5iavUdkytr+pGyckmdaEDx/9PJ6EQegNDhuVXZmTKXvja9
X-Gm-Gg: AZFdTZeUHOty2T0OswMlHai2gMEu07eh14coahoqPmedG5Urqr5cbnusI3L7uWY9u/h
	zo/7b7RjxFwVePfhTOJ7lUQr+BSkHuGncK1URJspfEVXALfBwqdXf425tDAZDFa19qKZ7rf7efT
	5V/TwCje4zGAFajGW172fWlewly9utmONAB0aPZ0/DN+iNKQYMWpT4utPdLghrrPV5FeikfONgP
	ZSeypVE7ik7kynNG1CDH1sEEW+AUpZ8bE6zCS7RP5sPPjSYGYaDxlvHGDTN+7V3JdRQHQ5wuPpc
	wl6unJUq3AI8N4sZ9V3hMl2AtcplfqThm4qb1VS0XhFCNfQXWanihzvnVqM85eMBGSlTam2dg9X
	e7XcznYsoW52xVHx8OuVPLd6hqzoUCv4H7lZZJgT7pA8/YdqQI7Qs72kkEHcW5wbinMmkpMM0cu
	uod8cNd7h7FH8vHHxSY+9PazfjgitfOKaU1K+aR7uCNYElhw+iacUnd03khkwIm6vqoDDGFdV5/
	TzdZqZnB/JmkCeMzEZRnu6PJmlDx756a+yTPq/gL2Yp69hkMFCzxyAGAGmxpeWsmNOJRvhAyR9m
	Zy+tybDyVRa++aIWniM84UJzxX6kXHWTc8T9as1XUePVMmnMIhIBRCT648IAwVs=
X-Received: by 2002:a17:90b:5292:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b5e0622d21mr4993409a91.27.1796532916125;
        Sat, 05 Dec 2026 20:55:16 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm17062118a91.15.2026.12.05.20.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:55:15 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Eric Biggers <ebiggers@kernel.org>,
	"Chang S. Bae" <chang.seok.bae@intel.com>,
	Andrei Vagin <avagin@google.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] x86/fpu: Disable shadow stack when xstate support is missing
Date: Sun,  6 Dec 2026 12:55:05 +0800
Message-ID: <20261206045505.4051381-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On x86-64, user shadow stacks keep their settings and stack pointer in
supervisor registers saved across context switches via XSAVES under the
XFEATURE_CET_USER xstate component.  Callers reading that state, such as
ssp_get() on core dump or ptrace(), expect XFEATURE_CET_USER to be
enabled whenever a task has shadow stacks on, and call get_xsave_addr():

	if (WARN_ON_ONCE(!xfeature_enabled(xfeature_nr)))
		return NULL;

During boot, however, identify_boot_cpu() runs before
fpu__init_system().  Since commit 0dc2a76092d9 ("x86/cpufeatures: Enable
CET CR4 bit for shadow stack"), setup_cet() sets X86_FEATURE_USER_SHSTK
from X86_FEATURE_SHSTK before fpu__init_system_xstate() reads the CPU's
XSAVE state mask from CPUID leaf 0xD.

When fpu__init_system_xstate() checks that mask, it disables AVX and
AVX-512 if their xstate bits are missing, but leaves X86_FEATURE_SHSTK
set when XSAVES or XFEATURE_MASK_CET_USER is absent.  Also, cpuid_deps[]
lacks a dependency from X86_FEATURE_USER_SHSTK to X86_FEATURE_SHSTK, so
clearing SHSTK or XSAVE later leaves X86_FEATURE_USER_SHSTK enabled.

On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
or XSAVES, any unprivileged 64-bit task can turn on shadow stacks via
arch_prctl().  Context switches then neither save nor restore the
shadow-stack MSRs, leaking them to other tasks, while core dumps, thread
clones, or ptrace() hit the warning in get_xsave_addr().

Record X86_FEATURE_USER_SHSTK as depending on X86_FEATURE_SHSTK in
cpuid_deps[], and clear X86_FEATURE_SHSTK in fpu__init_system_xstate()
when XSAVES or XFEATURE_MASK_CET_USER is missing, matching the AVX and
AVX-512 checks.  Placing this check before the xsave_cpuid_features[]
loop also masks out XFEATURE_CET_KERNEL if present.

Fixes: 0dc2a76092d9 ("x86/cpufeatures: Enable CET CR4 bit for shadow stack")
Closes: https://lore.kernel.org/lkml/CANypQFbh+s+dORvfGnJ=Wp-2VDQPCJ7_wFWiVkVacdJA_U=6Ww@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 arch/x86/kernel/cpu/cpuid-deps.c | 1 +
 arch/x86/kernel/fpu/xstate.c     | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/arch/x86/kernel/cpu/cpuid-deps.c b/arch/x86/kernel/cpu/cpuid-deps.c
index acbcec394ef1..a1a7b2c1b2f0 100644
--- a/arch/x86/kernel/cpu/cpuid-deps.c
+++ b/arch/x86/kernel/cpu/cpuid-deps.c
@@ -89,6 +89,7 @@ static const struct cpuid_dep cpuid_deps[] = {
 	{ X86_FEATURE_AMX_BF16,			X86_FEATURE_AMX_TILE  },
 	{ X86_FEATURE_AMX_INT8,			X86_FEATURE_AMX_TILE  },
 	{ X86_FEATURE_SHSTK,			X86_FEATURE_XSAVES    },
+	{ X86_FEATURE_USER_SHSTK,		X86_FEATURE_SHSTK     },
 	{ X86_FEATURE_FRED,			X86_FEATURE_LKGS      },
 	{ X86_FEATURE_SPEC_CTRL_SSBD,		X86_FEATURE_SPEC_CTRL },
 	{ X86_FEATURE_LASS,			X86_FEATURE_SMAP      },
diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
index da303714379c..6982913f2f00 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -861,6 +861,15 @@ void __init fpu__init_system_xstate(unsigned int legacy_size)
 		}
 	}
 
+	if (boot_cpu_has(X86_FEATURE_SHSTK)) {
+		if (!boot_cpu_has(X86_FEATURE_XSAVES) ||
+		    !(fpu_kernel_cfg.max_features & XFEATURE_MASK_CET_USER)) {
+			pr_err(FW_BUG
+			       "x86/fpu: Disabling shadow stack support due to missing xstate features\n");
+			setup_clear_cpu_cap(X86_FEATURE_SHSTK);
+		}
+	}
+
 	if (fpu_kernel_cfg.max_features & XFEATURE_MASK_APX &&
 	    fpu_kernel_cfg.max_features & (XFEATURE_MASK_BNDREGS | XFEATURE_MASK_BNDCSR)) {
 		/*

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

