Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543413;
	b=AltS8iwENxQfUoc3Dwof140hL5sFjQ9rAz2mo9FaCNwD6DJL/OYIAQouIB4cSZ/2fibu
	 kGVMFItWRdClfCUg3IxqLVx9kFfHEkVqjbv5WG2bdSMqejBoISWXKHa/ayLWRoC1hFaQe
	 gBT6YEVUYgbMjiMsR8PsVynF+T1FG1RlUKbUUJJ6N+YQaVA9yWRvr0muDG16bo5LosL1a
	 LtonI54KnrO53a7HpVZZFRdCaQITSrRd7tj7fbgWLvzU8eQGUpyzj9HXzyPX7WP5itUN9
	 pjUOMUMDQwHnyA2tmsKw9cTwlmwDHNXu1nnvaUR/kUvmlSx34PuCjXUcJpF3PrFDFHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sBjX8ysUP8gdBFvoHBI8YnnwWIQGzJaT7UNQgbh7AdM=;
	b=dR1zKbxy9N/8r12TFx4qjnqfx9r9Ma4U+JO7cQfLt+wy3xjx1TtID8NvwcQj0zBUMEvh
	 ZO03CZZqmj2qbQdsmpqfsd3gpNwIHoqwx6LzpXPzTmjCaCCkf8mtfuCnmglRp7vQ7ityF
	 exJj/yMFdzk/Bi2UBCjtN0ffn5kJ9tLzhZeqrY5xGTkxL269XRKG9bAv+/oaEKRkmlzAh
	 xL2rP2uYi/UJ0HCpyJNRwSCygzgCOeTJKnTdVpLWpfFM+MA+1Pw6igs2SOKZ21N/Xn2CK
	 7YL4x1ko0cCuOUDIs9vnkFLH4dm3aV83VifcYbWtMkC75DAAiBqAUQK1qnC3Iv4nN3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTaKvQuK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA9E606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTaKvQuK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614181F000D9;
	Thu, 17 Dec 2026 21:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543413;
	bh=sBjX8ysUP8gdBFvoHBI8YnnwWIQGzJaT7UNQgbh7AdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KTaKvQuKEPYtagstDMf4GeUQ1dY2a75VE5LF61NhWrTY9hT0162yY3KcZbikjoNSd
	 VRsGhHNMt6WmQZ7U4ia89sk21k98D788Wl7Gj25kRKoDvKx+P0MOp31sVd6Y5cDnT7
	 7vTrbVEtyGWEYeXBuYHHyj8Dl+zaDUYK/LSW+Z6vbvt5jw81Er/M1tAWb9tZxherxB
	 DrJMTyyWHp0LVD0GB5FncwpbnX/CLsyoMDTWkD1E78lNVEpVEdov55eV+YUbaPnIgj
	 8q2MasA0d71wp6iKx1SGvQ3dnJAee9KM34uuvbEVjQ7mWQRznMfFUzKinfajXJxXe6
	 Sgi4cdkY0VJAQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] selinux: prevent stale AVC insertions after policy changes
Date: Thu, 17 Dec 2026 16:36:50 -0500
Message-ID: <20261217213403.668757-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121653-body-morbidity-f745@gregkh>
References: <2026121653-body-morbidity-f745@gregkh>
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

From: Christian Göttsche <cgzones@googlemail.com>

[ Upstream commit de870d5d7396362b521d790cf4c0c70ba4c43d08 ]

A cache miss can compute a decision under the old policy and pass the
latest_notif check in avc_insert(), then be delayed until after a policy
change has flushed the AVC and updated latest_notif.  Inserting the old
decision at that point allows subsequent cache hits to keep using the
old permissions, including permissions revoked by the new policy.

Keep security_compute_av() and avc_insert() in one RCU read-side
critical section.  Both selinux_policy_commit() and security_set_bools()
publish the new policy and wait for an RCU grace period before flushing
the AVC.  This ensures that insertions based on the old policy finish
before the flush.  The sequence-number check alone cannot provide that
guarantee, even when it takes the notification lock.

The insertion path uses nonblocking allocations and already runs under
RCU when called from avc_has_extended_perms(), where the new read-side
critical section simply nests within the existing one.

Cc: stable@vger.kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
[ sashal: Removed the RCU unlock/relock pair in avc_compute_av() because callers already hold the read lock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/selinux/avc.c         | 9 ++++++---
 security/selinux/ss/services.c | 9 +++++++--
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index e26f9b01b7305..657b5718492a3 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -992,7 +992,7 @@ int avc_ss_reset(struct selinux_avc *avc, u32 seqno)
  * Slow-path helper function for avc_has_perm_noaudit,
  * when the avc_node lookup fails. We get called with
  * the RCU read lock held, and need to return with it
- * still held, but drop if for the security compute.
+ * still held.
  *
  * Don't inline this, since it's the slow-path and just
  * results in a bigger stack frame.
@@ -1003,10 +1003,13 @@ struct avc_node *avc_compute_av(struct selinux_state *state,
 				u16 tclass, struct av_decision *avd,
 				struct avc_xperms_node *xp_node)
 {
-	rcu_read_unlock();
 	INIT_LIST_HEAD(&xp_node->xpd_head);
+	/*
+	 * Compute and insert under one RCU read lock: policy changes wait
+	 * for a grace period before flushing the AVC, so a decision based
+	 * on the old policy cannot be inserted after the flush.
+	 */
 	security_compute_av(state, ssid, tsid, tclass, avd, &xp_node->xp);
-	rcu_read_lock();
 	return avc_insert(state->avc, ssid, tsid, tclass, avd, xp_node);
 }
 
diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index ba33ae5314a1d..6eef56f163e8a 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -2269,7 +2269,10 @@ void selinux_policy_commit(struct selinux_state *state,
 		selinux_complete_init();
 	}
 
-	/* Free the old policy */
+	/*
+	 * Free the old policy.  The grace period must also precede the AVC
+	 * flush (see avc_compute_av()); do not convert to call_rcu().
+	 */
 	synchronize_rcu();
 	selinux_policy_free(oldpolicy);
 	kfree(load_state->convert_data);
@@ -3143,7 +3146,9 @@ int security_set_bools(struct selinux_state *state, u32 len, int *values)
 	/*
 	 * Free the conditional portions of the old policydb
 	 * that were copied for the new policy, and the oldpolicy
-	 * structure itself but not what it references.
+	 * structure itself but not what it references.  The grace
+	 * period must also precede the AVC flush (see avc_compute_av());
+	 * do not convert to call_rcu().
 	 */
 	synchronize_rcu();
 	selinux_policy_cond_free(oldpolicy);
-- 
2.53.0

