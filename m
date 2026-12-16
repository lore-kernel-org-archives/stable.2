Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423781;
	b=d+fFSO/ZXAQgSbo+T7EaZ7XMJowNdwzKJ9AwYjtp1wp16DIV8ZHowCK7y3T2ED/tCNv8
	 plHtKgG2oTv+uZLouP/fSR/1Tt5s7mLgNJ48tDPqmApUfFZZafFs48fxZ8h7RU1k2zxN0
	 vEX8daXser9BrmPh2/0tRyShBmHbQ2oulIMLglDxgeF7/VLExJ/O67q2thQhND1M5D3ek
	 iuC4utgHQxbNcg3X4UUJ6qLB14obHn3dPwuhTzi/aueUwALvcakvyQwIFSRS36OD3Wtps
	 jEyCskuhAOehMHTi05Xh1/+5uuvCPCySnAJBJYFPQ4p0YLu8Bpw+R2X4BZ9iN0+zUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HU+H6hcDlT1mVS/DxsaySPuikU4eO9QmBIfCgdcqsec=;
	b=V48azaTbJafhsZA6ByJQnwElruSlJPDuJjNIg24U23FZsMl/pLTLIG+6hT3HkBpVXQuk
	 PfKQLD9BXC0xwQCatNOuGIcz57J4GwatiS6UhqDhK6FJ2YntzHNRXxjJh4uRL+OE/BUzH
	 6o873Agyx2cBNvZ3PPiYY38Nh5SyJUBFe2WNbqbBYJi8VPoHcn5Kowf7xeN+W9IwANMJk
	 0SjMc3HmWR97h1Fvog1gAFpwMu7Zs6D6LUfshpQ8GhBT+CsmetdCeTtMCN2OE5v5VkHV7
	 IBjLhBiGbuYIi8stKkz+4YmacSh5y8jTFZN4VMv7aducdYTFVLGczwEbKpev7pMGL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+VFYUex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A79A606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+VFYUex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6FD1F00936;
	Wed, 16 Dec 2026 12:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423781;
	bh=HU+H6hcDlT1mVS/DxsaySPuikU4eO9QmBIfCgdcqsec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k+VFYUexUhOoxIMK1Zw/gZIVjNQiEAXUQtuBgC9aoVVMb5AuGKGTTC6Pf6FL43ivt
	 ehIQ7Yd4jg/4O5hpzU9SrJ/VbO3zJ9Gi2RqZyigN3PQBoA4H2ATdQmDQTpWQCiUHA1
	 grqSmEmb+dcmcV78e2L0/C0BYOOlbTWvsMuh5jYWTV1itVQjcQ8BHUw5oA+ylQZr8z
	 fjG5W65+Tm2bXbF8IrTm+7SoKlWL8K+zLnM/YFWE63F/7ogSITjOC02KOTQU6m/Z4r
	 BblmHwmJNxpMBNwLa7oanLfLmczmlMMQhOzAPxVi8vwXQYlebI3juQpyhJjSgS/rEI
	 8gFHW7Z17jgHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/5] kprobes: Arm reused optprobe on cooling list
Date: Wed, 16 Dec 2026 07:22:56 -0500
Message-ID: <20261216122135.2802764-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216122135.2802764-1-sashal@kernel.org>
References: <2026121522-defame-fancied-f824@gregkh>
 <20261216122135.2802764-1-sashal@kernel.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

[ Upstream commit 1ffd6efb1b58e596ed70f660182803264a4c84d9 ]

A new probe that reuses an unused probe still on a cooling list doesn't
fire.  reuse_unused_kprobe() clears DISABLED, so register_aggr_kprobe()
doesn't arm it and the probe has no int3 until it's optimized again, or
ever if it can't be (e.g., it has a post_handler).

Keep a reused cooling probe disabled instead, so register_aggr_kprobe()
arms it if the new probe is enabled, or enable_kprobe() does it later.
The probe is then still unused when add_new_kprobe() force-unoptimizes
it for a new probe with a post_handler, which would unhash it and queue
it for freeing.  Skip that since a cooling probe is already unoptimized.
With the fix, the new probe fires.

Link: https://lore.kernel.org/all/20261105-kprobes-optprobe-state-v2-3-7a2f5290baa0@columbia.edu/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 34a81dd409b69..50622ac002b64 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1083,6 +1083,10 @@ static int reuse_unused_kprobe(struct kprobe *ap)
 	 */
 	op = container_of(ap, struct optimized_kprobe, kp);
 	WARN_ON_ONCE(list_empty(&op->list));
+	/* Already disarmed, the caller arms it only for an enabled probe */
+	if (optprobe_queued_cooling(op))
+		return 0;
+
 	/* Enable the probe again */
 	ap->flags &= ~KPROBE_FLAG_DISABLED;
 	/* Optimize it again. (remove from 'op->list') */
@@ -1600,7 +1604,8 @@ void kprobe_busy_end(void)
 /* Add the new probe to 'ap->list'. */
 static void add_new_kprobe(struct kprobe *ap, struct kprobe *p)
 {
-	if (p->post_handler)
+	/* A reused cooling probe is already unoptimized */
+	if (p->post_handler && !kprobe_unused(ap))
 		unoptimize_kprobe(ap, true);	/* Fall back to normal kprobe */
 
 	list_add_rcu(&p->list, &ap->list);
-- 
2.53.0

