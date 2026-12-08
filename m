Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757087;
	b=eFFBgyZf8eSmotXMGp91ce9DOfAMZUK6L03Q56kqdny/EFqOZ6VziOh7IItXSiAqt9CE
	 GZ8X+vqdlk4jIvFyD1HplRy/e5xaw76KXDbPv1nUMy6LNFsEcOuR1SNpZpcUFu3XIXYgY
	 NfapVFbLjRL5e4ASPj+J7a0aVC0GnJOL66Y0nuPt6ROMOkk4a37ItRBolUbuRX53s5MIl
	 IWtjcmkwWMOAPsnrBklkwsCUBSrdozGqpETVX7iwuByKiiNPscYcSU7mlHM7LdjqBaVla
	 ZrUIS45v4txHyeZQKmMbtM3cwDdvqmm45BSNIhF3GqLy26Rzy0bzioEGdAUfpXrddoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+FcAZ9Q4iqJl1dMHlLctrT0Qc0v6U7ONg035KRX0//w=;
	b=khjursrJ2f5xu86U645oDfyTJ8yjD+tWPIrm70XRFt+hIwBLynW4ejTAwu6i8eN7PcaX
	 hblVDe0hpZFcd3Wq054XQFRXb+AXpY6OhfCgoWIaXbC6txaXcMpGxYJAIpxq6QitkeA3p
	 4icOHzW7yEmRNJs0GeRpsN3v3nNw0qwMBvo/Jb3hOQVUmYgBHZahgEvit4itXGnlO7bwf
	 IaIBJfzwoF4q43TFDpqGny/9ZrAumedFfYekLDqplTRPHe+ypt5kYPBUNj0HqtbrTAyif
	 8pnlfKkKL11z1kk7b+5ktEj64ZIe7Oj6cXBK+D4UYBpBpulMXMF9DYqfeKcHrVvpr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DB7efeus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E76606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DB7efeus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0351F0092B;
	Tue,  8 Dec 2026 19:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757086;
	bh=+FcAZ9Q4iqJl1dMHlLctrT0Qc0v6U7ONg035KRX0//w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DB7efeusc/DQ7+r08GTNyqwCp4DjS/eB4zpn1MSsAWpxcwjT3GJVUSCCcwNXa6RbS
	 jJL8FZp0zB+5PmFy1q+KiYwHS77E4Ruz+wxwtYFmWcoC6Etzklneo0yqXmMW5pSAdc
	 uzjUfRBHskFRDnacH6NoIUekNVnYULQ3aDenC43jHkx075Q1FAy8DrcWRqvxNaYGXu
	 cJr1yZ/+nVoIZBQCX3zaS/y2oV6cEnwnqRvwm7KsdMSFhzlGN9H0sqSE6DQQH+GK+Z
	 LmtPPjJGcc1/6T/VUIZM7PWTIj96/CJhFvbDfDMISFjxqKgrzlmJcpXx9Bb5TpXQmD
	 7Z0RhH9jNcNgA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Borislav Petkov <bp@alien8.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] kbuild: move gcc's -Wconstant-logical-operand to W=2
Date: Tue,  8 Dec 2026 14:11:24 -0500
Message-ID: <20261208191104.3504770-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120834-proxy-squeak-2c60@gregkh>
References: <2026120834-proxy-squeak-2c60@gregkh>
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
[ sashal: Replaced the separate Kconfig probe with an inline cc-option check in the existing GCC-only warning block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.extrawarn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 6af392f9cd022..d2d8b898fe80b 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -181,6 +181,7 @@ endif
 
 ifdef CONFIG_CC_IS_GCC
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)
 endif
 
 endif
-- 
2.53.0

