Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160340;
	b=1BfHULUKcxwkEkMLsD4MqKG3KNnv4znffKpPfHWSj0xxloAzjRakVsC6x1vB/mF9yX3s
	 ITdYp5OtElBqLB/zatry0CpY7dnseEiJADqs20HLE60MfgemI85hmImsRxcDnPc24p6Wl
	 TFfP5tKiz5wJU7CgAZWaMDbSDx4NM2oYVAqfw+PPemhi898DgoIa1zxETCxmuzGesR2ZF
	 96b+OwxGw1G/u7zHXxsvPhg5ZKIrxnvr7Ba6OjhVJW5jxuCmb4Ar1AtXjUFM7XK8zaLmu
	 FfaQNMkV/1+b7DA3B9BChu91dOKgVZVoC+2HXiM4tRWBmgDmdtxOFKUSTbGeEhmH8hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
	b=SllfnlKdnFGAp5JW5RXE3+qh6ZQ1g/LgFqenXjQvmqOX2regQwNoQmFklPRJjgbGrJB2
	 GpYsi1S7jMpDYS0RXqqzwGSXOdvutu3JN7W+BUTvpSbHX9KlWl4VoRsETxr0x1bJphrMn
	 4nosUI1/qdCS3ZM8oTsSIpPzEacSMbFDUS//WE+11FmK1Wlrj9w+M6F704WHbP3P3TjU5
	 AWXAXRla+PhhhiJwhS2dzhnRPQOCFYR0UwMqd4Ph6AYtzPDmdWc7KxJ/sdD5u7KicH61k
	 Z9Jnzdp0sPofWzy29Ayx8/dhZtZDey5FrqTS6YiKFGB3tvvp6dtjHtGWeap8MhSxu6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2539E606A336
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2539E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1516415f8f.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=ik9yL+4UrNC8vBvVk5FXC/5DfI//6Ud/L4/OCc3ZqTVXkzdcET1fAq73E0c5w2Fgv7
         ixEORDbdiNwBu5RdV1rAa13c4SDkALiSQx/h+by5DgQRp4Ox2XYadLaLrtfwpK9p3nrn
         bIEBglkcnxdvnULZ1OD9nii1v7iNKMzyUbhvGhzcK5DSXgeiJa82p419/iWMSLRTPbwH
         W8H/+SgVWEcvjnDCxcNLQybOlXMc96RdKOyeCqZ0xSR+Tuyi1FFSHVGaGObJMUit8a+F
         sIcD6Al8jY1eBGBM8j/SZjfWYPOwQk3N/qMBOq/LpjQapEvHNTTB+VvxD+VlLzufWJiM
         Q5Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=WAcPyO+L+1zpTsxCmp4sgly0L/sAO8u4EPX4A7RrHpDaoqm/53FBlrwXLHOKwGESNa
         CQGJtownv3bcoYueTVMRyM4xwKapOmXNJ18QHPXs5cT0B4yJjdq+Pt8rHLFAMVnidY9f
         UlNhgElg81K8YmD2R4Hd+sD60913q3XPZ3OoAR8UcVsq72AEpseZ0+zDEmvGhs3EuXuX
         jIwSlsC0kOYcJYGJMfE/WHPV/tLZ905Tj8A3ttf3i7TYcwazeif1/blqj9RaXr2/+75a
         8KRKc7hrOX2m2xuyjrAqxqLqtXBqUbNUdkdq089CAszuetbst/bNs1dk2vMRP2p7MFSp
         Ox2A==
X-Forwarded-Encrypted: i=1; AL+hErGVLi3sSo9kO2mzQTJES4rZd/z8omvGrZRus1QjmqHJourSfOgjFhYVb2DdPbdJg4qpp1m+Vgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEAcD3OYwd9bFysQMdpWLUnzsnkf0gk+T+pyMKSJg3btlYatog
	MafNMPFOOeieSd+FNs1eUYC+u6ofqvdXxz4qVcaUxnQeQCQ9R3gOsstE
X-Gm-Gg: AZFdTZf1HlGgg+/B3gGp5djBc9ztmGdiwwcJygYCjzDqWLK1LaWybFWlyKgHloNRaEV
	tBDCQIdzwtZx31crmwkU9BgI6jRlimKWESMIb8+k6nSKiK8Jof3i5TllytroCxYffaDLNGkJVpo
	1vBWEJmkequ4X2xKg2dGgmo9bwohGZXhPhzo/D/jq9MKpsC4rhKhm0PqJAT1wQup7TYzpDOGrEx
	rx6qDkAOcH1jxG1zJjUUjSg7fdXTbFVb2nreItBCr/wOw1xXtC3nlteH/3VzXQnEjAF3E34MM91
	OivHAavfbgYgDD/C4kndNygVtPJhl6NCPJfD1O16rA9xCrnOZqjFyfoViXCBm6ysGPViZZm2XyN
	LvVxaO3hSInLbig4FvixObRqQ4Kx3g6NG3cPq3P/9tKLWaZ0Dn+E2lzlCXeD4mG0MHQCcGG7qMY
	xLsSH0cPm9egNgXdZ+WsFdgkjsBRVTrCdNEQgbCeikJi/4VqQgh2Ym75UZKtI1PXyQmQWfBa9RF
	wbx9GKPJ3lHw2Llnz8uc4jp70mTNUDJbNFcB+XwkOm1vI4KNWmgkkKaeDVtaOeYfHXfuKw9WOjE
	gq1a39f3VBZ2bfBMtOFYtqIlRY5NfdbH6fLrtzk7/tOSZ9K/6/fXnLovCRLniKvV3Witcij9U2B
	u1GsxHBDPVsMrzuD1awgBv8jdfybguQVTddUxRijIvNB7HLnJjlNauXV0oPejq8sp+eMdZZCjF/
	5OIbPIIOC0wQsRjuRdLK/JpQefCr4w8QLIEzj8p6eiQrpzVK+x+O3fmct4Kzd8cfTYMCCjVSyLI
	KrPVE6ylSwZs91eGgcO8QmX
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr180131915e9.0.1798160337470;
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Fri, 25 Dec 2026 01:58:51 +0100
Message-ID: <20261225005854.61216-2-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores, and the help
text of CRYPTO_AES_PPC_SPE, which names it.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/crypto/Kconfig            | 2 +-
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index b247f7ed9..28ab15a4e 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -15,7 +15,7 @@ config CRYPTO_AES_PPC_SPE
 
 	  SPE is available for:
 	  - Processor Type: Freescale 8500
-	  - CPU selection: e500 (8540)
+	  - CPU selection: e500 (e500v1 and e500v2)
 
 	  This module should only be used for low power (router) devices
 	  without hardware AES acceleration (e.g. caam crypto). It reduces the
diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

