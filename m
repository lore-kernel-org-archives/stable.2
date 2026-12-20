Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784717;
	b=kGqZsVrwcZ8NluBS6/c8b2THi9ankMUIXtjKevv85YS7Z1XLGlYkwmAT7PVWOeIeqNnK
	 BKvyoeSyS3TjbHya5O8+NU5NB4Aqyo27bQBJAd2IO1SC5BgdGbJu4Tx5H8Vuk4HKwdyUg
	 KbMp3CSnX6V9R7taTT0pqgZewj/ZKW7XQnvMWxbW8bwDJ4/QYlsgrPyYBTwkw8FFYi9An
	 D9n2/8DrK38fIFZOJZ2rnjais1YjZZWGZG1HdLZuTf9mym+Y7YZKV7AkiBvrxZKDX1Dxg
	 DFnR9F+JPQefkC5CA6QR4hMHcZr7GQet1i6mExM6nxJ0dsuCmuP83TUU5UVyQn7nfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784717;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y9NPyhwHHeUoUMeUNNIGVtvDiOgWOiZIXs65OSm5SZs=;
	b=m12QaiY54wIb4/0FqCs0pj81cul9pbHL9zHEPqkxgQqB6q6j2QDOGUyLAIrdQ66pBkCz
	 GJyV1aUVEbqJJ/OmNpwUGakpPsqZV/IPuGJ/mhG4I/gwk9An2FPr0NxSbreu94Z0NM4UT
	 j+3p5U4E+noAaqCwVaPYTeZzlck1rJSY7NkcOYJadjw8aQTnImYfBvbgpxvZyhdXuPOyx
	 srWDhuTmqctTb3m/XwWs4bdmNqXstwRwIRShy/j7DIVBKahxxrjLa6TOlUP5RmvTxJlNe
	 22X1QP7w9uttnNDAFJAwXr9oMzm0Y/OKspqtar9law2/5kF4R/MnxMryL+ojADogAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kijiNyGm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AB1606A681
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kijiNyGm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F591F000D9;
	Sun, 20 Dec 2026 16:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784717;
	bh=y9NPyhwHHeUoUMeUNNIGVtvDiOgWOiZIXs65OSm5SZs=;
	h=Subject:To:Cc:From:Date;
	b=kijiNyGmQ+Ul8sCr8J9EHVtQVZMVQdfyCiNPlFDB2Xa6oKNO4GcLnlz8z6X9c5qK9
	 O+cXOJ5ZPaKjC3wUGerrkI6xhGx0s/dVEQh08ySSr2kHFdvuHVScXPvtB+ld05bNDR
	 qO3GfgW3KnMUsmL7jRixN6pPI83h6VMSGNMgzGD0=
Subject: FAILED: patch "[PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2" failed to apply to 7.3-stable tree
To: nathan@kernel.org,n.schier@fritz.com,ndesaulniers@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:34:08 +0100
Message-ID: <2026122008-skimmed-underwear-7e7f@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 78630b946bdd7b6ff208d49aaab4aa1a5294620c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122008-skimmed-underwear-7e7f@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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

