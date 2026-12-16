Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419912;
	b=R1ykvNRKnRMj6BfIM40731oH+wc+SzFVgnJIt5hb1M0owT89scMZg7oSrwi+B9z2xbLt
	 Ls//6dJYP8PSdDPdKcccCaZA+6tiwKpPXjjPlnTDGf58C6ZObv7hLIHX9PAbTX+4ouzN6
	 EBndSqgg7zR8c72pEBgiTPJglkN2FxIBKtgmuSXcbUy7OST+Rx4rGuvz1f5O9znce+fdX
	 X+RX3Uv/Hrz4K2XYqTzULdaMSOGZQhwpdFslFokPhEjCvbjFdLlnCUmuw5am/Imsn2rgX
	 6uQrlZnaeiiZRBXvP2NfsA+Ad/zQqm3kxaw8/RTIzwhZVL3VN3qWdrIePGzZH7MFQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419912;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DBXefOO7y/9cVgzylRYNJDhesuPtygfHeFcJeMSBpxw=;
	b=AVktkaLa41rRV5msirazCsFxUY9AIwYa6vG4Z31rF+eW3TS9zdZyQbjfFNBffp5+cNZA
	 RiozUOmJS4QcBAiRNU4iSg165pYTT2TWAJ+6kDJsa7kaD4sqwD4/dIm08NlI6pgZh+Dww
	 o01N7c49QdIV2fDV3/uuz26Vr1U4OeT/HuT6mwaGTRwmlTgFUOO5omrZToNFSIevHywFg
	 TL0XK27Jgdazl8i290OeKb6LI4XpXUceoamDBHkXIZWFgM7JeUK8Xyoeap5g+yl2f+HUi
	 TSmUBEp3PVUq8NyXqJJMTuAEaLHDezC29NY0c+fSCJhQ7px29ny1fnWAyGrp08PoPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RZjfaeHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B292606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RZjfaeHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06BB1F00936;
	Wed, 16 Dec 2026 11:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419911;
	bh=DBXefOO7y/9cVgzylRYNJDhesuPtygfHeFcJeMSBpxw=;
	h=Subject:To:Cc:From:Date;
	b=RZjfaeHvxVFT+IK1r+W5goZNrUFHlsDebdwraIrwdT8FKyzg9FL0pOHl97ZO5ovUA
	 2TZmR63tpY1jVAHt5yCReKxIMv4PDTEKLCHMbzdadg4ohiiVVOaAf/bSRaUWe9zHsr
	 MK8NwBwwtCApwj1hM+kv54eBi0JemccJ2VSTEni0=
Subject: FAILED: patch "[PATCH] mm/damon/core: do not update stat for core filter rejecting" failed to apply to 6.6-stable tree
To: sj@kernel.org,akpm@linux-foundation.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:40:11 +0100
Message-ID: <2026121611-trend-undocked-a1e4@gregkh>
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
git cherry-pick -x 3bf51e1c8407258d5560bd0be4d480f26697a6d9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121611-trend-undocked-a1e4@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3bf51e1c8407258d5560bd0be4d480f26697a6d9 Mon Sep 17 00:00:00 2001
From: SJ Park <sj@kernel.org>
Date: Sun, 29 Nov 2026 10:56:29 -0800
Subject: [PATCH] mm/damon/core: do not update stat for core filter rejecting
 region

damos_apply_scheme() update stats for regions that were unable to apply
the scheme due to the quota.  Those are counted as tried and failed.  It
doesn't update stats for regions that were rejected by DAMOS core filters.
Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence, be
accounted as tried and failed.  As a result, users could show confusing
stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Link: https://patch.msgid.link/20261129185631.89391-1-sj@kernel.org
Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
Cc: <stable@vger.kernel.org> # 6.6.x

 mm/damon/core.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 653b25ddea74..a1ac9cd65c33 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2790,6 +2790,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_core_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2799,8 +2802,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r, nr_accesses,

