Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335380;
	b=xAcItfMttr72oTLkMSHg+xiQaqZwVgD8mdqpgzcCW5lbJ0kh1J4dQz4kBWPHZBJ5koUy
	 jrVapst0hxGiYlxl16a6l2S4fHU5wSJfm8+MvK8U9qk9zbJOf3uAEDJi0KcQXc7gyB67V
	 RlIs2E0Bv1Kroa2wN0KBoTN3OuZB+Z7uGyg3YXoZpHomMgPawnQwhbslpcNnkJk7CQONh
	 popcLjcURpxU7uVZXMLC0VkHBFLLB1lfY9nBDYWpwQr1JAVDeE/pVICEeFMFWDv+6tl5B
	 gJNgGJvRg7AkGqc15VIxsXJ/W5rLsyPtYNCu81ywqNv7vcpRNCPkRQASBpI455uHDyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o/+DnuITeVvTwgRYZ+a9BkLPfFJcUHeNB1xn5PiNG9w=;
	b=duJH+dxwp+WT7jdI3AOE7LpI1OG3QVN0mqSVMhRLwwAEPFwGpiGow/XQTMa66RedQXl3
	 UWqirLT0+GVHY0ShzoP1IsoEX9kuqxPrW2kgc1V6y/eCLFd6a+6FQmD6EnlI4rWRVn/ot
	 U/vVs/Dzdr9trR/93s0OdIw9IlDiWTEgNKA6m6GhP114Or3qU8eZsYuLAo/T6hwBSYQQH
	 MY7wMxjetFk5q20z+KdF9sFeoRhiMrWsPPOsgtskCoFF9nOocFY5yyrwDTXFTy3aT/W46
	 8/45p/hhTj8piKjvS9zuufB/D/MDfBAnS8hLML2vg2DOAXBoClb06lESgo471LKpzRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS0IF4sD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F93606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 22:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS0IF4sD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED21E1F000C2;
	Thu,  3 Dec 2026 22:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335379;
	bh=o/+DnuITeVvTwgRYZ+a9BkLPfFJcUHeNB1xn5PiNG9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CS0IF4sDDDavVIDgkiuAemodcV4wAXmIbmRUibxSM4B0nCGPYtY8ndWB/hHEeg34j
	 /85zOYFkw6wg/3JG94kNlQDtdovgWPQoO0Mdo7r8oKoG/T9BtOCCClK13vMd3TEMHU
	 U4yBK+dLQupiP/vyDwNuDRzf5g4KL/PayYz1Aqrn4oxTlt9NYu6a33Xx/EFFklJ87a
	 Tf+jEaDt5j3QHzy9sM7K8YdTJN4XInLTZp7bWUvKUlhzDJE56ELp4SsUhkYxRvBdB+
	 YMaZgMuiO/hnd0jWcTVFU1I5OUkhRLst+KMfwd+FiwhqlN1LQYHSnW2LXU/gTvjLbX
	 nZXuh7o6n3C9Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Breno Leitao <leitao@debian.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] fgraph: Do not mark index 0 in every shadow stack frame
Date: Thu,  3 Dec 2026 17:02:54 -0500
Message-ID: <20261203220245.782035-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203220245.782035-1-sashal@kernel.org>
References: <2026120236-tripping-outlast-4f1d@gregkh>
 <20261203220245.782035-1-sashal@kernel.org>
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

From: Breno Leitao <leitao@debian.org>

[ Upstream commit 65f42f1fa03829e0ab1473369461a7aabf525cb2 ]

We are seeing this warning on an arm64 host:

  WARNING: kernel/trace/fprobe.c:676 at fprobe_return+0x260/0x2c8, CPU#16: FuncSched/3281330
  Call trace:
   fprobe_return+0x260/0x2c8 (P)
   ftrace_return_to_handler+0x2bc/0x5a8
   return_to_handler+0x20/0x48
   futex_wait+0xa4/0x218
   do_futex+0xb4/0x1d0
   __arm64_sys_futex+0x15c/0x278

The theory is that function_graph_enter_regs() sets BIT(0) in the bitmap
of every frame, a leftover of an old tail-call check, while the return
path calls the retfunc of every set bit.

A reproducer on linux-next supports the theory. On a fresh boot, with no
other fgraph user yet:

  cd /sys/kernel/tracing
  echo 'f:fpexit vfs_read%return' >> dynamic_events
  echo 1 > events/fprobes/fpexit/enable	# fprobe_graph_ops: index 0
  echo vfs_write > set_ftrace_filter
  echo function_graph > current_tracer	# function_graph: index 1
  echo x > /dev/null			# WARN on vfs_write return

Removing the bit was agreed in the review of the series that added it
[0], but the line stayed. Drop it now.

[0] https://lore.kernel.org/all/20240527093436.7060d358a64cc2ea3213b07b@kernel.org/

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261112-fgraph-bit0-v1-1-695ad14f4b1e@debian.org
Fixes: 7aa1eaef9f42 ("function_graph: Allow multiple users to attach to function graph")
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/fgraph.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index a58ec55a47f9b..b69a0248da3cb 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -669,11 +669,7 @@ int function_graph_enter(unsigned long ret, unsigned long func,
 	if (!bitmap)
 		goto out_ret;
 
-	/*
-	 * Since this function uses fgraph_idx = 0 as a tail-call checking
-	 * flag, set that bit always.
-	 */
-	set_bitmap(current, offset, bitmap | BIT(0));
+	set_bitmap(current, offset, bitmap);
 	ftrace_test_recursion_unlock(bit);
 	return 0;
  out_ret:
-- 
2.53.0

