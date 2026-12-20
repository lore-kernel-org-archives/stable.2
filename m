Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787303;
	b=yfm4TdUlu4HbbK63ud4kjPiJdPNv0Vx/KlYZQR8f+7s0DZl9+WOD0UkatE9Vnkv+DsQp
	 GriNYCi2ItdQaTkbkPWjtvxJdBV4zk37SmOyGn4iEfmWIR/O0vZbxRRqOv6O72pWrrKtl
	 XqoEBJxlRdOb1ymw3bfHGEYeJoGE1mVlGckzglnvva9HsgshTEk+IlrzMBf/pOArr7hZB
	 SzmijFga6uPDNjKpZ2r2QZN81BFyLm7tc+Pkdk0Z/hn0/uXB6nIUDOXVhgINW3F3Ltg2E
	 WBONo9TEeYP0OGbSbl3nQXCpykIfyQRVbSlUJrbtqcCtSOkCWr7YDM/PLf1ycNktjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Oxbvk+ni/chxvpn1vTPZUymFRST4rM2njVxw4ccUVXU=;
	b=gtm2LgH9tdficRJJUSq0q2P2khkQcJWHEraMBbiBkzufQ5P2hryw/IxbNNFNNTOejy4M
	 0eFEt8nfi5GGCxq+0QikwLFh27ryqaAL5ARrtDmFg56byy2OJh7qx4FtP+ivS+CmN+dEB
	 UiXNrMnnGbx47FnJNlTuisNXkFblTJ3cZURaYgbQaV+EA6lrrmGGj7x7xJX4HNCfDxbZI
	 lpOzhQSweGcS7DYGvKA/EaddQzuwp5/xjpgW3FQgO8s4YCqxlrbGuocwnvSZRZVNCu32p
	 QFx6q6ECx+TCQi41AbyDINMwk5eqGBg1Zo01pMNunDPs8y4wmGe09Jz946bKmwV4Wlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bArevQkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE92606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bArevQkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725C51F000D9;
	Sun, 20 Dec 2026 17:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787302;
	bh=Oxbvk+ni/chxvpn1vTPZUymFRST4rM2njVxw4ccUVXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bArevQkMq3V2/UPYY/S6NHQ4/Upd7ejLhO1x1atHz2ZcqTtvGTxER1eIEnecUKsAv
	 kDS7oKrXeNbd3UzW9QEJUtQMMTXj6aoHlIxVihlbpHAh098D9nFn0pq1f18Eciv36E
	 jSoBLb6w9zw0l9sgNFdFIWf2+ceyL/rH35+EIHePeBxpPBn5OkG1IbCqIgPYdbxVJQ
	 CBThZ0wg3QjEgBs+uutbK2OB6bLhnmVMV8cvQOsns5v6boqkxO0p5mG8pPwoj5LqEe
	 4+VHNF/oqpJPW3Ks0pFwrPAQP7VPKznsBdStNsn961LmpgFVulXE/kUPg9jg2qUPZm
	 oOhl/Kz06NtrQ==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: n.schier@fritz.com,
	ndesaulniers@google.com,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.12] kbuild: Move clang's -Wunsequenced-volatile to W=2
Date: Sun, 20 Dec 2026 10:21:01 -0700
Message-ID: <20261220172101.3811675-1-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026122010-winking-unsigned-b3d7@gregkh>
References: <2026122010-winking-unsigned-b3d7@gregkh>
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

commit 78630b946bdd7b6ff208d49aaab4aa1a5294620c upstream.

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
---
 scripts/Makefile.extrawarn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index f1cd2f4292db..c7ad40fc3633 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -177,6 +177,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-value
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
 endif
 
 ifdef CONFIG_CC_IS_GCC

base-commit: 013075f5de70b3c9e3d12bd3fd15e18faad91552
-- 
2.56.1

