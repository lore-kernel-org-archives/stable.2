Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423137;
	b=jG6Xl+LFeclJbZgABW+KV2J6YpR3oFM3/oSPcnzLl9+9O9QLFwpFJEXs3O14zPNtRtK0
	 Czt/QtQx5RqP7peTN/rfJ8uvsRXz2N8AxXUCbPjovQnaSJR/PDu6D7RdI5WBdmhRwdJhM
	 Oy0OokHwDmJ/AlwmA1kCh7wmcoIQ2Pne0WdvuIim/Jv139rdIaoa5auaB3SNMAn8sB5aR
	 lTAumbDZAHAdQU/YlLvXNLqGp7CLN7ti/W7eyRg/GkEIt9Jj5EiRcPcmfbP1iQEvEeLtN
	 02jmxwiVCpWGnH4CUXaSIfAu06m3pTjG64W4ylZOAztQ7CHLmfZ/jgTFueN6zbqIh5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VtSVeNMj99Q7Bzzwhwv5qNrF7S48OwNC8AL8nUAkJVc=;
	b=1Ok14z3YHWhGg9WG5SQVM8wNl6WeyjB3HWjOm73sF2c2uNS9Fd3V5Ze7Y+NPa3RYA5sa
	 vLhKOhxkOeJbnSc9qgAbQjogUJ4kg6pQoxKsmJijWb176PiXWOxP2CS3BqltwqwohPLlI
	 Z2YR5GqJ+n2114bvTlNHnzKhqMSX8sCF7aJzEY+bk8W/KI3qzkZCHAjq8XqpE8oWfS55K
	 n6jqacMOHwI4Hce79VxR1Sqmz0qPdkJLkisVaUTbOF4mx2dVJk32oeCgUUSCReolszOy6
	 m8inKCa9dZGrMkYh0JSjL9bACTbgL40f2RGezRWjofbbntCx+awdHlau6eqlu/AtEqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctFo4LA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D48606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctFo4LA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49F41F01562;
	Wed, 16 Dec 2026 12:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423137;
	bh=VtSVeNMj99Q7Bzzwhwv5qNrF7S48OwNC8AL8nUAkJVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ctFo4LA1IKxOyeI8uaLpsa4jcdoAUW23z0IClADI3pxY1DplPRQkONgHyRS6QmYMF
	 uKjz2IHAigbRuV2oC+WIIK7xQeFLCZwSCEa5ABa/YDWbejjsV/z+YQti7P/qIqDBrz
	 2wkYqUCUBoW0woEDsatfdXMwadDN6j+OGB1U5K2Mea9RXD3ObPFXcKBSJeiGcjV/pO
	 ndt7fpispptSWr3DlLviNwkilTngFaAunsXcs4fnte/VmOxy+j0/OaBhQ008Pu7yLw
	 yD9Am4jwZIb8YFO3Z5jCFlx8BtuJWYBztioh5q9d1WUx37Hi2eS4rw/kdSh80bIyCg
	 jGt6cTl/3CRCA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 4/6] kprobes: Arm reused optprobe on cooling list
Date: Wed, 16 Dec 2026 07:12:11 -0500
Message-ID: <20261216030844.1741542-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030844.1741542-1-sashal@kernel.org>
References: <2026121521-faculty-culinary-5824@gregkh>
 <20261216030844.1741542-1-sashal@kernel.org>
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
index bfdf85cfaaa3b..8906944ecfb6d 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1061,6 +1061,10 @@ static int reuse_unused_kprobe(struct kprobe *ap)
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
@@ -1578,7 +1582,8 @@ void kprobe_busy_end(void)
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

