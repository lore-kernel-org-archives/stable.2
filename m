Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787201;
	b=LPeznpR1SLU1a0Tt7yuR3OAnEHbPgIccggMDfb1dNRgwh+Rn7h+rh/cMAqq19ZA2G9Ro
	 tehEKy0HF+DEB+rrCYJFch3YYgNDTCxt3sT1lUlU6EOqkdKhTPBLOLPxUmfGJmWYl3NHx
	 ZNkcXJtb6vZPXqrdiw5E95FGdp6XS5sf42gJ2MnAe0WhYeXi/CRVZAbOWX1ICwjJQVVTl
	 Gvb8Leome8E5GXcSS3prdnkRiTEG0yWSHzEK8+fxjBlAEObmZ4uSl3Lfvt5+LU6Y/OQ78
	 s/ZOg+tVqe9IuaQB1K47wSy8x7cXxJz0ceCSCkD8zkJgm3OD853cgcDM0shlv6kIfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yOefk8ajLknmvWexjXvjGPPM6E8Y+6ap9LaIXsPTQRs=;
	b=22Ld5dvUQ5+wnvMze3iVKJyz9QKr5XUIlOBSXZP5NYho70COrMgRIX1bFehH0igouKbs
	 Wyqfm87cJOogrGXbz9Vrs5O7JqXzQffTIEMfoMcYaeIVsJ4WIRXKsuAhNzv28tTuTtbin
	 xh1xNLCAs7VAk9ptX5LLzcgMGNAWtjCbpxj+8C2LxbvS4G9ir0gqpoQFhCbFgoSdAEkp3
	 lm4N//2UytpqTNZ4sCKN2I52FQ9CXVDTMrSGqQ/mytoAZNEoYz5zmcCkaKc/CNaWHtoeE
	 9bbYv20xVBmwhckLqG+YlzZEuTqFzr+T+Q64Vu9VP3i8h3p+vCiv43/gsQgkqppnhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwZ4QJJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13295606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwZ4QJJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED671F00AEB;
	Sun, 20 Dec 2026 17:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787200;
	bh=yOefk8ajLknmvWexjXvjGPPM6E8Y+6ap9LaIXsPTQRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NwZ4QJJ2hd+EhdelEOIV7A+iJGaaGhDog7joRPYryrJzMvuoPqMeDAgfF1ASbd2zx
	 vpvGkonliT+yeXz/yJoIyZ/YnLpLM3gryFLV/pDlI9RrdE3Gpd9bQzl743oyhnlllr
	 BJDQiyHkZ2Yk1CpntJa5JRXWGCcbtNXcNDAlphXQ5/PcN+tAVCzsC6JhN64i57HXM6
	 zOBmJtJVCPtiU4EswU/jTguOmnsOZlxn/5+0WNZLgv8V8TBSr47nlHb7FOmxRJDIn3
	 8YPg4eE/fq/YzpRWVZX0vwB5Y8UusTVLTjct443ZlmVtz3EKjRoEZFqK0ethvlYrkP
	 Fk121h1Ptl7dg==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: n.schier@fritz.com,
	ndesaulniers@google.com,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 7.3] kbuild: Move clang's -Wunsequenced-volatile to W=2
Date: Sun, 20 Dec 2026 10:19:49 -0700
Message-ID: <20261220171949.3811315-1-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026122008-skimmed-underwear-7e7f@gregkh>
References: <2026122008-skimmed-underwear-7e7f@gregkh>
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
 scripts/Makefile.warn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
index 5216a0ffd41c..329d0c30c7f5 100644
--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -163,6 +163,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-value
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
 endif
 
 ifdef CONFIG_CC_IS_GCC

base-commit: ea5adf2e9e933a41805de530979d773340ee0cc0
-- 
2.56.1

