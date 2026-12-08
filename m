Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718643;
	b=2oUDs0cy8M1BSii4Jz45FfC0pcf7kWxlt3WZlsXdPdX+lnXq/OB8cp9ztVOdbxQikN6F
	 GMm/bjV0H92qfb2mtlvYqx5guNTuEdp0SfXSL+IaPeM+Ng1AO6zdiokINDDE3cSnnS8tq
	 fCy9sUSgrcSluEI5piH30zM+ztkZErQfPln8ZOIjb7z08eIb5aQjQK1vwGuMkDId9yxUh
	 3VFmZz/4+sobVQEEZAlMh0ya9e4yhMuqSYbJWvQ2km5aZVnHNRKIpMoD4xgYBhpEObXy4
	 pDtgIPGlC5fuFiTNQyZ80VqNCa989qNUSQNr3u0xn6Bua1QCU14rKKBWzxBKQcehOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718643;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NiDCZ0v2HW57+fuH7TkNbuFBuab0hafnNKq60CcHXoE=;
	b=t847dUr3KJc2SxkHaycgpAPAEVtcTJt69h0+leMLxObGT7yBhf8k0dbjILmsrEC0wain
	 ndpb1n6bI4wllYDTCh6sBqLUHZHs4qwqJzrOfGsYUizSf8G4aaNgYmWz2SFvH34qX7Rhx
	 4FklFJT+qExZFmWWljDJs8MHbaMMsgM1UQqoAv8rqp70q1z/Xy8nJDUKC5r2WUmo745HM
	 UV2t1801UcZgCVtabzoK4oeBbaFOObd93CSgB5ZZppLhO+10FezYVL5BzumM5g494KNGh
	 iMcs4t3BOiqPxeCCCdJevJjUg/rl8xEYpQon/ssA47y5IwefakljBp66K96hmuXN5ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KSDshory;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD80606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KSDshory
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A601F00A13;
	Tue,  8 Dec 2026 08:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796718642;
	bh=NiDCZ0v2HW57+fuH7TkNbuFBuab0hafnNKq60CcHXoE=;
	h=Subject:To:Cc:From:Date;
	b=KSDshoryfm7W20GX/FJgisOiF3q+OGZfv0djgJLvKmvHjEGzddaoo13ehkB/Di1ko
	 ZbBSmbj15ypNLsLp1eQ+wbikFCRrSgQpDsOV+1jNsC3DCAt2m0ljKV1OmgsY0b5Cfm
	 fyb4k/MZSe1xNIW2UMH2Wu1VYo7QKhTC9l9WH10Q=
Subject: FAILED: patch "[PATCH] kbuild: move gcc's -Wconstant-logical-operand to W=2" failed to apply to 6.6-stable tree
To: vineet.gupta@linux.dev,bp@alien8.de,nathan@kernel.org,ndesaulniers@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 17:30:36 +0900
Message-ID: <2026120836-proofs-spinout-08e9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 4d8996081dd19c177c44a83e74715ddf220e3452
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120836-proofs-spinout-08e9@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4d8996081dd19c177c44a83e74715ddf220e3452 Mon Sep 17 00:00:00 2001
From: Vineet Gupta <vineet.gupta@linux.dev>
Date: Thu, 5 Nov 2026 09:57:45 -0800
Subject: [PATCH] kbuild: move gcc's -Wconstant-logical-operand to W=2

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

diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
index 2acbd40a38f1..1d68075f0469 100644
--- a/scripts/Kconfig.toolchain
+++ b/scripts/Kconfig.toolchain
@@ -233,6 +233,9 @@ config CC_OPT_WNO_FORMAT_OVERFLOW
 config CC_OPT_WNO_STRINGOP_TRUNCATION
 	def_string "$(cc-option-str,-Wno-stringop-truncation)"
 
+config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
+	def_string "$(cc-option-str,-Wno-constant-logical-operand)"
+
 config CC_HAS_COUNTED_BY
 	bool
 	# clang needs to be at least 20.1.0 to avoid potential crashes
diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
index 556fa249ca07..03b677bdbb0a 100644
--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -167,6 +167,7 @@ endif
 
 ifdef CONFIG_CC_IS_GCC
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(CONFIG_CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND)
 endif
 
 endif

