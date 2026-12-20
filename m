Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784728;
	b=oQ6pn+GX7oESJHycVE+R8jWM9VvHJrHpCwaHkHWMaVgZshwSME40Iy7U1Nn2mTOH8toh
	 gXbgilK2jB8ePol3IkfKQ4VvSw4+rOhuHxC5POuYUJ7rPDJ+nhrLIeB1gKkw9XV+bplJ3
	 zl8cOGhQVeMEjIJpznLn3MoF0FRB3YFDTz7VzK4Z69uFBzSlGjktNjhNrppUSkGzthPeD
	 epYKRyrwS34zPCvsRn+zf4DQdLc03XWaI2jtZMqbDPC5DptbLHGQ5cl6Ub/maudOcrwYw
	 c8ZMQ9ZGQEw+K1Tc6W4ZvEJiOjg4+uJzeWvLvgOR42U7S2fCLp0zjmL50uDRErKeUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784728;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MDxmuizXVgv/WGbvYOf+WwYbpp5cRIvyWrw0a7LS96w=;
	b=zbIMXIw5EBqajFB4BTgjIoiljlzhZm3pVMYPCycyxxq4oZ0AvpyT7ifHc7CtH28+j+ID
	 2znLvCBlxRpx4oOvaVoweFtNXt/qrOb/vx1b7Y+7Mr7L2P0oRJ3d957bYkGqnISA3I1Nq
	 p+aV953K09a2A9Mp809rpev4qBLp3GojEVz56/RtudGHx/hOBT3tRKwxDVUjYl/EmIMEA
	 Lr7fLV9Yuiph6NUr87G0J9F1J15weIFFWpEdu1obXCMYBso3N0Te+KqBIJ5T6Z6xWL9xg
	 Za8UKA7RgOUWrmoEQfLFkrjKIob89wPKbJtCew0ZIfY9rwo65obL/VAPGQxI4t0xYKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOsvmFdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC70606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOsvmFdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A397F1F000D9;
	Sun, 20 Dec 2026 16:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784728;
	bh=MDxmuizXVgv/WGbvYOf+WwYbpp5cRIvyWrw0a7LS96w=;
	h=Subject:To:Cc:From:Date;
	b=nOsvmFdL63tShhXwF3MmuGa7Mz/J77AXOQTsrt/2xbrbNlsEdSE0k8jRBcWOM3KFc
	 t2H8vGV7IGxhqzvfBCgorxi2lwxN69kMGIYe+Z1cN151BLkANne/vgTvlgx1sFZAp6
	 rfQbmEJ7QnhwXOlbZjhOZozMXtxMI59KsODFf0T4=
Subject: FAILED: patch "[PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2" failed to apply to 6.1-stable tree
To: nathan@kernel.org,n.schier@fritz.com,ndesaulniers@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:34:12 +0100
Message-ID: <2026122012-bankable-primarily-e50b@gregkh>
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
git cherry-pick -x 78630b946bdd7b6ff208d49aaab4aa1a5294620c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122012-bankable-primarily-e50b@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 78630b946bdd7b6ff208d49aaab4aa1a5294620c Mon Sep 17 00:00:00 2001
From: Nathan Chancellor <nathan@kernel.org>
Date: Thu, 17 Dec 2026 16:35:46 -0700
Subject: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2

Clang recently added -Wunsequenced-volatile [1][2], a sub-warning of
-Wunsequenced, to warn when accessing a volatile object multiple times
unsequenced, which is undefined behavior per C11 5.1.2.3.p2 and 6.5.p2.

The side effects in an initializer list are indeterminately sequenced
relative to each other (C11 6.7.9p23), not unsequenced, resulting in a
bogus warning in kernel/sched/topology.c.

  In file included from kernel/sched/build_utility.c:86:
  kernel/sched/topology.c:2008:29: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
   1998 |                 .last_balance           = jiffies,
        |                                           ~~~~~~~
   1999 |                 .balance_interval       = sd_weight,
   2000 |
   2001 |                 /* 50% success rate */
   2002 |                 .newidle_call           = 512,
   2003 |                 .newidle_success        = 256,
   2004 |                 .newidle_ratio          = 512,
   2005 |                 .newidle_stamp          = now,
   2006 |
   2007 |                 .max_newidle_lb_cost    = 0,
   2008 |                 .last_decay_max_lb_cost = jiffies,
        |                                           ^

There is a proposed fix on the LLVM side [3] but there is no guarantee
it is accepted or applied in a timely manner. This warning appears in
every clang build because build_utility.c always includes topology.c and
is built unconditionally, breaking the build with CONFIG_WERROR=y / W=e
(such as with x86_64_defconfig).

Most of the other instances of -Wunsequenced-volatile found in tree
involve jiffies, which is marked volatile merely to avoid coalescing
loads, not because it has other side effects. Those instances were
generally in old code, so while they may be pointing out undefined
behavior on paper, they do not appear to be problems in practice.

Move -Wunsequenced-volatile to W=2. While it does not happen all that
often, many developers and maintainers uses W=1, so they'd continue to
see this bogus warning. If this warning is fixed not to warn like above,
this could be re-enabled to see how frequently these warnings happen in
new development.

Cc: stable@vger.kernel.org
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Link: https://github.com/llvm/llvm-project/commit/46512279b688d3db7fbda7e97420b9a398d1333 [2]
Link: https://github.com/llvm/llvm-project/pull/248346 [3]
Reviewed-by: Nicolas Schier <n.schier@fritz.com>
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Link: https://patch.msgid.link/20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org
Signed-off-by: Nathan Chancellor <nathan@kernel.org>

diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
index 1d68075f0469..dfd76b05b6bb 100644
--- a/scripts/Kconfig.toolchain
+++ b/scripts/Kconfig.toolchain
@@ -236,6 +236,9 @@ config CC_OPT_WNO_STRINGOP_TRUNCATION
 config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
 	def_string "$(cc-option-str,-Wno-constant-logical-operand)"
 
+config CC_OPT_WNO_UNSEQUENCED_VOLATILE
+	def_string "$(cc-option-str,-Wno-unsequenced-volatile)"
+
 config CC_HAS_COUNTED_BY
 	bool
 	# clang needs to be at least 20.1.0 to avoid potential crashes
diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
index 03b677bdbb0a..9eb18983c7fb 100644
--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -163,6 +163,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-value
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(CONFIG_CC_OPT_WNO_UNSEQUENCED_VOLATILE)
 endif
 
 ifdef CONFIG_CC_IS_GCC

