Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757568;
	b=W7NX1qyR9lyaZkg+Bm5fRCIuevo3RlJ6/m9HxO1LFuqFfhxr2IdLc0/uHbYv9mZy2IBR
	 UDm6YuRLimisRjUzT7LUe6F6L2IoELyjAcx44p0XhmL1KRTTu7o754+DmGV0hNvl2gebp
	 bdEG9wXi7+raCnxph2Rh7wzEH9Q97z5RE1Yz6xqztJSzzqY59lxPDtqu1GG8fxD78XUUo
	 s6oDZSsd3led6HazEQhPgYne9MxBViZs0UpaEMN0hJkiAmAYha2f+bnDqB+/EMpwhVNs/
	 HemTBhthc1wlKi7bl5uCVYrLkZI/wy6cHjhgOgcoWRyXWCSnZVZBFgZZI0aBG++OHOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PrDCnzwfnVf1sa0sAq6cR+4kq44Y+rjgm44od9P/suE=;
	b=X+PKwruTsOddC1lOkIGK2vhs/zapkBlBEYuS/Wdc/WT42XhSwOwm7Jo8F0DFXkzwYHU8
	 FENQxZo+uOrHJUoEYKdGASAUtbXfapjUwTIycP54/Izzoso1hlyl/9P9xFTqFBXL8SHZp
	 GUI5yndmKVaeb2qDfyFaMQxeaT3/ukiXyUpWBbv3I5Pt1Len+eA5pLPMZGEQlYAu11EUR
	 oGcE7VQqIxDg7xJeS5SO9fnYpuQ7SI2TzOjAW+LehhfnG43LPiAS5LlWqN1Kqt3wAJnvH
	 Q/Mc5/ja+1dvYUUGr2ZV4dvmxbtXgLlVcvqetLZlwnYqtz4oQlW/6Qw5h9IphyMDAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb6elEZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96691606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb6elEZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6591F0092B;
	Tue,  8 Dec 2026 19:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757568;
	bh=PrDCnzwfnVf1sa0sAq6cR+4kq44Y+rjgm44od9P/suE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nb6elEZguQQ4P705CTHdlleMwiFLgka1UAVE8eFobmQGAHllkKx5wCGUCMZWvrwhR
	 PCevBmiWnfWn8QHeex1orcqsDXFa9alCvadMOqpO0xKJIpl1FBU2U7N3z+kKnnLMCt
	 3s6P2NhtzjYflwVx6FOJBzRTXMawIx/X12YyIkRu6gwAz6Iq3EoDucLzHiqUibmGFR
	 yQ/pURL5s4/oFPmCrioHMcYeFL6x2SviTfx79nxIRYZIUhcfYR4JcfWAhlWgcl+CL/
	 mAPFyHdnxhchogNgyv9wyWHczZKW2Et0Uw7RMP4aHKAWB3OwozCsF24naqP0ZqIWCo
	 fuVQs6qwDhMUg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Borislav Petkov <bp@alien8.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] kbuild: move gcc's -Wconstant-logical-operand to W=2
Date: Tue,  8 Dec 2026 14:19:26 -0500
Message-ID: <20261208191905.3531673-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120835-cushy-storewide-be8f@gregkh>
References: <2026120835-cushy-storewide-be8f@gregkh>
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
[ sashal: Replaced the Kconfig flag lookup with a direct cc-option check in the extra-warning Makefile. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.extrawarn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 5652d90352320..f1cd2f4292dbb 100644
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

