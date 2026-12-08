Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718645;
	b=5BssWMaEpAQbq8g5LrjX9e4+1cBehwvBLPUXi4FcTSZdDDseHLeun9Vb7yjefprM/9wj
	 F/u/PMX6smK26l+R/cgEFdXulVdn1jlyho5iCm20D1TPG95vd8llUJXU2gNGTRs329S45
	 jbsWTDnQttneUw6LcpwCO2AW/dXHyeEMArjATfV6qV9DgxyB3WQ8sWk5LwyLSEEAQ3ZEF
	 3skWNHZmP5DZTbKjXUG1T4SJhCCXnnldnowWW4SPsl+JF2KVL+UpDGVYii7mF4DOnzrdQ
	 2tArRx53XrQImae3XDcdBBVgoUxzOEeEqJNEeNCH7fNy+qiB9yXtXSx+PVCcUjL0Qvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718645;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6h7DpbX6KOlddiOIC6dx9Qq+GbS45kyYmiij/uOzdV4=;
	b=cV9OAGI3nMUCtzBPXvQxRrYe1vZTEj7qR3Wcu+Sq1XPoVZ/Oj7GMRsa576IIh9DF8v5a
	 DcvjFs7MyI+VsPWdpvTUEtmmirRK23u2Pty716T96PBoz97Kp90dvwKTmQGxnkwWYO2V6
	 DuoUwvcBDxn0yA0/MVRPZRjOr49zxExNtuY+y0giFfftuWM1bXVCVVjryXdROcbSDpG1z
	 3qc5Lgi6kRzS+7R0Y4RygE2IAZSiv4vj+qycF3khV9KPwQh4G6VfX/uGI7ygC01Skta/l
	 DWff7vf95fSaC58Cr8+DmNud8aKfBGZzGXywc7d8ntZI9UpU0GSj3jryedJ7GaiXVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0DBV6ZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F597606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0DBV6ZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48711F00936;
	Tue,  8 Dec 2026 08:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796718645;
	bh=6h7DpbX6KOlddiOIC6dx9Qq+GbS45kyYmiij/uOzdV4=;
	h=Subject:To:Cc:From:Date;
	b=h0DBV6ZGZy03wbrxqKCekb9xwarB52jxY67xO9h8tsE6MJFBEqDgemuM56S/y6JN1
	 52JM096YbgK+lde/si5UAlIwAR8nZuPnLzDUmoQeRgkIaXs3kCIP+6/QLEoeNasBLh
	 xWNkq7Rcwo0t2S1p442GFRaB9YWyzWpBF82DuiLo=
Subject: FAILED: patch "[PATCH] kbuild: move gcc's -Wconstant-logical-operand to W=2" failed to apply to 6.1-stable tree
To: vineet.gupta@linux.dev,bp@alien8.de,nathan@kernel.org,ndesaulniers@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 17:30:37 +0900
Message-ID: <2026120837-wham-trifocals-a616@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 4d8996081dd19c177c44a83e74715ddf220e3452
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120837-wham-trifocals-a616@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

