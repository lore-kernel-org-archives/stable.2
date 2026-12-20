Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784725;
	b=dx4RaAYWE2k+6htpQI2b0hvBDA96d5YzS5UUeW+/e7/3+lDtNxnM9hdJyp8t/suFxwKw
	 5xcX64rrXJouzGQef/KF8SXCU+JySMQtyOrDvQe7307qMgeevQekWZ+Z/zycS05yNZn/+
	 ltjFlVwkzWnF7LVjZIW9HQriLx98QrN5uN5NRtzXpFvF30YjC4Tb4o3XwkM0mT5XSs2Bx
	 t6iwvFsh8bERkWWdZPj46Bk735Z26+dJKjxDKUe1cy+ALj8DFbhrJ5q41bkuQuTlYi+Sp
	 bBrs348KhDaglFGgGO89amIbWkkeUAQaBULAiL19oRc2RjaGFp6TdHsI3jAem5EMw+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784725;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lpYTrU/QhrUd5jQGYOl1ayrqgMbOp9jnBDGEe7vux4Y=;
	b=w6C0rh8vEX4daG+A5bBUkmZpRNO5LAoG03wMNHsk5AAP+FwjacA4Y7cklnmx5UGo9xd5
	 Rc5BFsIGUvAd7bzvs5G9HO8CwdNbaD2Eb/lK9ZxO75s6bgbyfylxQUlGhAcz0qsm/s9JW
	 BACxS2rZqww/KANcGgsDVBegi3OT8YJrO4s1Y6txKlOjsUEkcE6/F9KL/UR0p9hrtuWd8
	 EVLbNN9a/AEK5MxwiOxEgT95nbfRN5X8G5RohzidFQT72GzIJ16cKh8zVGTHLroPpQQK8
	 Hw8xoFSsCwxqUqiZ5WGtq7Rjg0MFK/0wraWOfPWxcnSDN0HR7XkyaiCyK1+JRC8DkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OKKaUnDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5118606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OKKaUnDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0266A1F000D9;
	Sun, 20 Dec 2026 16:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784725;
	bh=lpYTrU/QhrUd5jQGYOl1ayrqgMbOp9jnBDGEe7vux4Y=;
	h=Subject:To:Cc:From:Date;
	b=OKKaUnDQjq65fC8/D9b5Y+rcXXigHc0S+mdNxX5gVkzpZDl0w/snF0URzWlVxL7gY
	 rAfuPgbOPVDfCoDA8yI6Cf0XWWDlyr5fBUbaMWnmamGPLAmL6n6kAOEUfIMX5BEhu8
	 13CmokrJKjctgTF/dhrFCyKMtcY/Qe4udpsKyyRw=
Subject: FAILED: patch "[PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2" failed to apply to 6.6-stable tree
To: nathan@kernel.org,n.schier@fritz.com,ndesaulniers@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:34:11 +0100
Message-ID: <2026122011-penalty-identify-a570@gregkh>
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
git cherry-pick -x 78630b946bdd7b6ff208d49aaab4aa1a5294620c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122011-penalty-identify-a570@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

