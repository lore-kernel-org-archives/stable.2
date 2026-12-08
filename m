Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759231;
	b=HLmpkYX8+TOthzRT4AFzDX1wgWGb+i7qyY1TzGJgxgRTaMmTp26fIUOkJHRilWlV4GY+
	 Oj6QQnMuc0T6bdqR+twNM2JykpG5ty8zT/NfJBx3Q+08kw/ANFaqgAgEaWxcHTbDO2O7B
	 P1Ypoz/2ffm7qW8l6kTErxJRh9K/zsbVPFbZRIqpKwm39QzZBc7IPWQ92Olj2QwSpxRJ8
	 HtTl18NPhYdjR038edNEqFYKxzn70uIyEpppY/FVUsVyhQWai5BGFBbxEGgh05PTZvw38
	 5c16hy8aGLp5a0kfxElMe6aImcA12Xsl9Cp/0AisF+AQGSuun5JhBh/MpcmTOJTppVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759231;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=k+HX+Mi9LoLhUQxUwnlu6XZhgs3xUqGQ7VDfxwvUUWc=;
	b=b8hHVQNdQ///zmTUCLL/TCKpHwdJQw3L6jNq8O/aP2hDeqcvrt4Frbcbc1hVP5ArXUYf
	 jnm7koHYcjl0clOGwqegEemaBcKqNQsuqag0aQXK8ab/xllnfWJ+Oe7KjBy6ttTIK4LXD
	 U3xT8MxDg7HfeCNrJ76US3+RD5pDHMPaflPBEuP143lSJMJdjDZuiS72vyTSWyu3acefD
	 tS2yog7ep7ORu56DzniFYtSrCi1QiuUgQSGU96Qqy1XmWkH/ZZSWoWdBUpHm3odpxyuZs
	 MwMQ8F2NfNrsVa8h4N7p3U70Frzu2bhKoeFXxk+D+xggziWMwDLFDeNqNabaAbWWIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JokUZltf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF547606A336
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JokUZltf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5B01F00A06;
	Tue,  8 Dec 2026 19:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759231;
	bh=k+HX+Mi9LoLhUQxUwnlu6XZhgs3xUqGQ7VDfxwvUUWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JokUZltf6jn/yGszfRKqJz01XVx3AzTMZHXZoUXxb0xnBHm4qpIOqzkE1gM9Tu3GX
	 DmnM/qlj1613sZhyDmvjTsvHyN4V+kEYZcDBiQs3w0eXaYO4vvA2iMt2aT5QgFUFPT
	 T0bOsjRY3EjVVJaDalluxObUmPSUJ+LpotLizpEpvJ8/vvd+zjYiJrXIXiDLGIXxcb
	 +vIRVRWT0NW0rd7bfwFbfIvnS7epZfZoy9vktFu/s+90zP1vTHd6D+VuR+TmAp3Jmq
	 mI7rO9qhRQ/mSIP5GBhB2rSqC6jrSCthfIsw8uEuGgU3C7LX3Tc/jdgIB1MBIQO+Yl
	 cqK5zt5N7Owqg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Borislav Petkov <bp@alien8.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] kbuild: move gcc's -Wconstant-logical-operand to W=2
Date: Tue,  8 Dec 2026 14:47:09 -0500
Message-ID: <20261208194648.3578694-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120837-wham-trifocals-a616@gregkh>
References: <2026120837-wham-trifocals-a616@gregkh>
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
[ sashal: Used cc-disable-warning in a GCC-only else branch of the existing W=2 check because the upstream Kbuild files are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.extrawarn | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 0971b1222e47d..7d2b6910ac0a5 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -89,6 +89,10 @@ KBUILD_CFLAGS += $(call cc-option, -Wunused-macros)
 
 KBUILD_CPPFLAGS += -DKBUILD_EXTRA_WARN2
 
+else ifdef CONFIG_CC_IS_GCC
+
+KBUILD_CFLAGS += $(call cc-disable-warning, constant-logical-operand)
+
 endif
 
 #
-- 
2.53.0

