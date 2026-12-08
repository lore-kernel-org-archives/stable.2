Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756469;
	b=GfJWOKmuzi64IzvuUwhbKXwuqxJWMTvrGC1ItPMacyBa2J4l5LWs6+EwMTFn4pT3wJUV
	 2cwQZ/7Ct+glXDCppN/2/sgfaPVlCxh+qMVMk9h+6pJuxf1VDgs7A4bgeOeZPrLvJxgz6
	 BApU+SaWhm2qiVtEB+8m+uzx0xQD6M8tinTID6UoU4PvT0e6qLshH10CEcQYdo6w7VSMf
	 7TdRsoK/3FajmqhCV7JflU2mnTAbEFLsuLqrRdNaq9iPNa5T9qkvMH+EJjxR7vjh5sOI4
	 J+ERfX6RQfrpducB5nNUgPkAU0XkGTnIazq/9Z6aOlpHEV0lo7Op6EWWpLaaI2KsVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r4qfPeqRilrBeSsUQRPuQzWWhNquZd1jezIgf6UvpT4=;
	b=1CjaN4EGM9AzzXmtxhpLDLQMmM6afSt8oj/6GOQqajRZlloLKWardkcbWgnl+z7myPVk
	 VTU4BlHJmYgzziKAFzFiVN/IXyOZainQZU+NJtbuv6w+r0uCplbnTPr0isnmXMZonBW0V
	 hFUNzYwKghNioFFmgXB6GhqLMKPlloGGof6ykr49G6Z1X+pcrwXcFKnCYciCQwNPJYogP
	 n+3qAkYQSMsbkszaLXx9SiGjfE/7He/lasS8PzsjiZK8MXvBORU0bhg+/Nw00t21rIpUC
	 CSxT4+x302nImgZU2dY5e+ceI2RDV1tpCdlVYiOWqPgrLKoRclBQH2GVYv+WfZLCftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azyq9FtP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7F6606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azyq9FtP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D4711F00936;
	Tue,  8 Dec 2026 19:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756468;
	bh=r4qfPeqRilrBeSsUQRPuQzWWhNquZd1jezIgf6UvpT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=azyq9FtPyUfu3qcgW4kUfnCehJazZSHHtef6RYsv1qgOPK+7MExLKnRdiN2Rbhl4R
	 Dxw18XyaMnVYKfqysCt7FCxi/jrCR/V4b9tSzAdAriQvC0lew68HrltzKFXGoMH/y6
	 lJ8aUG6j/QckBJacNcvfWBQ0x90XkohqoJAIDZbOlj/liXxJXugCBo5vS6NOqMy2zJ
	 Q2xNUPujp7x6LSJ9SQ+2ffSDxaGbTGwTzI3EwlhFDrUh/bu+9LvsdCBKXYXLWMZ9dm
	 pkCIS3bwHXKxD3ix6NXbCG0+dxvcrbpS5TtG8lfHeXxazVFcG9bcbfPdmmjJzvWaBW
	 dxUemuQHJJvRg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Borislav Petkov <bp@alien8.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] kbuild: move gcc's -Wconstant-logical-operand to W=2
Date: Tue,  8 Dec 2026 14:01:06 -0500
Message-ID: <20261208190049.3462411-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120834-recoup-persuader-fe08@gregkh>
References: <2026120834-recoup-persuader-fe08@gregkh>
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

From: Vineet Gupta <vineet.gupta@linux.dev>

[ Upstream commit 4d8996081dd19c177c44a83e74715ddf220e3452 ]

GCC 17 adds -Wconstant-logical-operand to -Wall. It warns when an operand
of && or || folds to a constant other than 0 or 1. Unlike clang's version,
it also checks constant left operands and operators that come from a
macro expansion. With CONFIG_WERROR=y, an x86 defconfig build fails in
prepare0:

  arch/x86/include/asm/cpufeature.h:72:36: error: use of logical '&&' with constant operand '4194304' [-Werror=constant-logical-operand]

The warning is meant to catch && written for &. Kernel history has no
such catch. Of the 13 earlier kernel fixes for clang's version, only
commit dd7fe5d9fd6a ("rtc: max31335: Fix comparison in
max31335_volatile_reg()") fixed a bug that the warning found. Commit
394b52462020 ("drm/i915/gem: fix bitwise and logical AND mixup") fixed a
& written for &&, which the warning cannot see. The other fixes rewrote
correct code. In GCC's own tree, the warning found two sites since it
was added, and both were false positives.

Disable the warning for GCC unless W=2 is given. Keep clang's version,
which skips macros and constant left operands.

Suggested-by: Borislav Petkov <bp@alien8.de>
Link: https://lore.kernel.org/all/20261104160722.1637541-1-vineet.gupta@linux.dev/
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
Cc: stable@vger.kernel.org
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
Link: https://patch.msgid.link/20261105175748.3057520-1-vineet.gupta@linux.dev
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
[ sashal: Replaced the Kconfig check for -Wconstant-logical-operand with a cc-option probe in the existing GCC-only Makefile block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.warn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
index 35af7d6c6d183..5216a0ffd41ce 100644
--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -167,6 +167,7 @@ endif
 
 ifdef CONFIG_CC_IS_GCC
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)
 endif
 
 endif
-- 
2.53.0

