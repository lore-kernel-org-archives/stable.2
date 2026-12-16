Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423122;
	b=ob93wl2f1C+6sQj7mUBu1DbTF/lNm61wlQhN2vpAOBCjew7TA9YSSvsvx8UYYfHG8GmY
	 zVCdeYAHRNSNYutGowuG2pMnP7R5YBeqpRMDRwguLd2l0hc7LUe2N1sPd3wgo2bj+Fi7z
	 BWkSuXOSjyteGOby7fByL3LNpdcW8hTCn+SQE6LfemGBIWedS/IziRDn6imBDkM+CiJC/
	 4sGFQD8cyAXL+Fi0I3zcfIgF1JO01CpAIdTINWa9eEqtr0Uip/37FjmknHJLI2bsoDnwy
	 7aUDn2VKXNUUyqQ9/0vBaXfPa1sP0ogJVoOg+IyP0Tfh3Okl3+d09D3sGYHscaYhErQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fThYnaCzv+Z7EjWnHQ8Sqct2E5WM/Q9hUWWJ3xs5BYg=;
	b=1Wnmm34KJ59cTsuZnj8jTSCD2QGcVCFsC/Jfdny3aK38PBOAqYh3O6+Vdk9/9ltmbcVM
	 9hbcJ1kM6d/Uye1dxp/Pjp1eGdOOBv2VmesRkveSKnKibyg3+KxgAzQ9areBtoZFB6bP7
	 9pDb02oBvQ0hlBVv5y7ACp6lGyLoRW/suKTrZlhPDwGFkmO4E8E5eeV9Iknc0wwwW3cyi
	 LbwNJINrOdjU+Hc8l6rNanjaZX+ySEBvhd+AAlcumoWaLyJk25aQ3YziJiZF2idw7WATd
	 Dn/oa+I2l4lNTqxgM/uaAE1TJrlLdIHmo83eQeE2Gv2XtEa5KNcLlaRznzI7vCSqUlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru8ptwVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447CA606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru8ptwVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A31F1F01566;
	Wed, 16 Dec 2026 12:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423122;
	bh=fThYnaCzv+Z7EjWnHQ8Sqct2E5WM/Q9hUWWJ3xs5BYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ru8ptwVs6UR6qTLxAV+O8KiOvPOLZQ/l20D9pCEkqj0L/SPpVf+tWq70O23PmJqoT
	 9WX1qB5XR/VDjtCZN0nKqkwOgThp6EGenqj7y1Oa6fuQbElzQWZBmUZFP6WX0NRhdu
	 FmekeGQK4n8AmnIJ/bC2f1IzTGTlkX06ZP78V/fRQ7TN67EX3OSE1WdK6CpK3JN/sf
	 m6dHlyqf1e/wdUtgbFi+TQlObRxKi6Zc+lvvvyfPxPHknCLOyVNvT28GwRd4/wybKw
	 2525KrJtRbG/CrieEGdsvZgSO5JAfzsUmKeXF1PeFqTkLCMOSkcE7rwVkiaBG+Axxv
	 LJqiAzYq1nLcw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 5/8] kprobes: Arm reused optprobe on cooling list
Date: Wed, 16 Dec 2026 07:11:54 -0500
Message-ID: <20261216030904.1672893-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030904.1672893-1-sashal@kernel.org>
References: <2026121509-shopper-crazed-3ea8@gregkh>
 <20261216030904.1672893-1-sashal@kernel.org>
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
Stable-dep-of: 4fa83c0b9e5f ("kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index ca667244e95df..b6ff971df4511 100644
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

