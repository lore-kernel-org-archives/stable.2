Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914697;
	b=FONAw/Ply3WLkjMQCIwIHxRE5BUZofl+vNW9OLZi3I9e6ePkHeay9kA50h7bIkqODyCP
	 1m3IzVtJyfo5x5iy62khHq2I3EdmOYHeMUAY8oQYzAsNwYhlUG6ySSqYeueotZzve2c1F
	 JG5LIhXJ7KDKqaf6UFdSwpUvRgLFW3obNuRLdqq204h49ssMMYWaMPpVTQYRbfXXy2Lyi
	 sMXIwBauzNyg9r4Gt6lOg89pKFEtUTki7IPHu2DqpVOHYvDG1L7REMn2O1dIdBzO1XPrF
	 uJ4LOO6Ewe67r69EJtOEWzgE4/C7ikZC72mTI71n/x4Mh2APZW1mvAhqinKczz+GsxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tZk2zvvVyRHFE8rdf02bGY/MVML/xQLVNcJcDLE/BgU=;
	b=Z790QJBYg3BCfFt+RdzJp8d4/SWacAhL8cK1VU0mjZo0L6u3dz6Pa+clgEvfux+2vP0d
	 OJ4/cX5REqU9aSk3XJMG2pkoUrkL7vSZUBYXRBFMQ7gsloNYqQZ5S5BQeahgRyI3mmQWq
	 /ur31WnKFJt058QayN4ObAqRX6bKfliZbjwT10FJUmQ/76C1aTq5fVmBY4LQovIl8UUOk
	 wk7xVnpjNItfaMcVvFEpPYViqhDRujtY+/61awjAJ7toEU/ux7tEQZOz+oQhZpqYkutHC
	 Nj6XXb8zcfSS74DksrcwZwfAKoe+L+0HwRSxtaVXIUF0Am5dpHh1up/KWzFRUxdQfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDk0wYWv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3745B606A688
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDk0wYWv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2235C1F00A18;
	Thu, 10 Dec 2026 14:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914696;
	bh=tZk2zvvVyRHFE8rdf02bGY/MVML/xQLVNcJcDLE/BgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDk0wYWvjTkJsZay43gNEEeLuW61Y21TMvJMCcGEKsITWfRFUma/tRPdacIe6ChaY
	 i6u+R+eYPDj30hjtxFJrR4h8VV46XAJuvslPpgEpFY9aNnpzf8dLSavTISdkG4QDQr
	 3p/Zn4DcEaRVZpJaJ3uLJDTr9Gd02HeS+Vym7OJbbhXE4FH0BgqboYAGN1y24PwXa1
	 D6Lao1tpuoldvAK+7o6ydaxd3MQGWxJh8+sbJCv5g8YMNyEVnRH1ov18p7Sx0bp+Fx
	 C4bF/Y2LnEes580UTVLjyn1eZx+/Ne9SxiUQNupE6VPIwrz1JjgeNK/qsJFKpaNjDN
	 pexsw9kuawE6Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/damon/core: fix damos_walk() hang with zero watermarks interval
Date: Thu, 10 Dec 2026 09:58:14 -0500
Message-ID: <20261210145753.2998183-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121005-tint-possum-62ac@gregkh>
References: <2026121005-tint-possum-62ac@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Yifan Feng <evanfengff@gmail.com>

[ Upstream commit c66912d6e0beb291786154849f4ab69901d1e607 ]

kdamond_wait_activation() cancels damos_walk() requests while all
schemes are deactivated by their watermarks.  But it returns without
waiting when the watermarks check interval of a deactivated scheme is
zero, which is the default of the DAMON sysfs interface.  The kdamond
main loop then runs with all schemes deactivated.

In that state, kdamond_apply_schemes() finds no scheme to apply and
returns before it calls damos_walk_complete().  The walk request is
neither completed nor cancelled, so damos_walk() waits until the
watermarks activate a scheme again, possibly forever.

For example, with a scheme that has the free_mem_rate metric, zero
interval_us and a high watermark below the current free memory rate,
writing update_schemes_tried_regions to the kdamond state file never
returns and cannot be killed.  The writer holds damon_sysfs_lock, so all
other DAMON sysfs writes including "off" fail with -EBUSY meanwhile.

Cancel the walk request in kdamond_apply_schemes() when no scheme is
activated, as kdamond_wait_activation() does for a non-zero interval.

Link: https://patch.msgid.link/20261123150049.81317-3-sj@kernel.org
Link: https://lore.kernel.org/20261121025626.75981-1-evanfengff@gmail.com
Fixes: bf0eaba0ff9c ("mm/damon/core: implement damos_walk()")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: SJ Park <sj@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: David Carlier <devnexen@gmail.com>
Cc: <stable@vger.kernel.org> # 6.14.x

 mm/damon/core.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

[ sashal: Adjusted patch context to match the loop’s direct comparison for the next apply interval and its different local variables. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/damon/core.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index ac6a7e2d93474..3f3ef7a0c0b8b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2371,8 +2371,12 @@ static void kdamond_apply_schemes(struct damon_ctx *c)
 	unsigned long sample_interval = c->attrs.sample_interval ?
 		c->attrs.sample_interval : 1;
 	bool has_schemes_to_apply = false;
+	bool has_activated_schemes = false;
 
 	damon_for_each_scheme(s, c) {
+		if (s->wmarks.activated)
+			has_activated_schemes = true;
+
 		if (c->passed_sample_intervals < s->next_apply_sis)
 			continue;
 
@@ -2384,8 +2388,12 @@ static void kdamond_apply_schemes(struct damon_ctx *c)
 		damos_adjust_quota(c, s);
 	}
 
-	if (!has_schemes_to_apply)
+	if (!has_schemes_to_apply) {
+		/* The walk cannot be completed while no scheme is activated */
+		if (!has_activated_schemes)
+			damos_walk_cancel(c);
 		return;
+	}
 
 	mutex_lock(&c->walk_control_lock);
 	damon_for_each_target(t, c) {
-- 
2.53.0

