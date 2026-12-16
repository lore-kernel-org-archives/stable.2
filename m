Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425565;
	b=hgADpqPjuqSsI0iFgqeaZndOFhxOBDeo0Zq0Cg7lV/9ZmCmL7xUYfFAzx+x0qVbOpeEh
	 s+N2XjI6VQY8R5TVXOh3Opww+XF+qX93hd6BOkHBnE3VG+vu8wZ/qPjLUkUiwru+VdPIC
	 F4xyccF1571oYJn8Nr9iKQL4Euhf+sglvNm3mdg24h262r9NXw2LwRX1k5ewd99221Pz+
	 sHignDVDlvwjmvb7SZUFRntt9pPALPrJG7oJsPVtwAKRzbretmy+zH8t0uMIya3LbQ8FL
	 6Kr1cQXPmVA9OVaM14NwPnTjTAqgA/OxLworG22g0Q8iappgmVmO2x1JEBex9y7kqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425565;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DV+NhO0xWBodCUFCRLTh1p9k3RkZWkaYvlHPrYiQVXc=;
	b=JujdadCA/ocm6t5ygmBnkgPnkkWcRAT8HC+J/qVwFql95rbhDJrszugbSvcG7rAz80Ei
	 iJ3C9ls3WLjYCUOyTwB6i+MIuOhsm361ilgfzxgrr1Vu/7zHgP69pklsdVnUfHmciT7Hq
	 khmAGJxz7Wd8xw42TmMgpsjnSsWh7OrfD0qzxZJhKLNqA6EqnGNVWFCci183otvbnhjpS
	 tS6dDb2H8GarFKcNYfko4XwVqCQspJs2rLdVgQ4WwQtsVcwhR8C1//QyH0OCKfFseZ5BL
	 DZxzKlF6q2SNjbSb9alhGtlPRCEVdugcgTbDZP9bdIa7XfxAoT1KywG3O/Q8J+mkIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nlEQHMQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219F9606A33F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nlEQHMQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C671F01568;
	Wed, 16 Dec 2026 12:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425565;
	bh=DV+NhO0xWBodCUFCRLTh1p9k3RkZWkaYvlHPrYiQVXc=;
	h=Subject:To:Cc:From:Date;
	b=nlEQHMQOhSQIbWYhaO9zochSJLBZlFfoVUr0m4gDjr9shG6iyqw7JdUm0YqX1ceM4
	 j0v1JMht7hoiPKxGbJy0NnIVZEyFwaSeuq5WIcsnFZ3TYGBze8hBO9uW8SDFXWixI5
	 5rkoGWmxOU12UPlC+gTpF7kzJktvQhpDTOdAvBZc=
Subject: FAILED: patch "[PATCH] selinux: prevent stale AVC insertions after policy changes" failed to apply to 6.1-stable tree
To: cgzones@googlemail.com,paul@paul-moore.com,stephen.smalley.work@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:04:53 +0100
Message-ID: <2026121653-body-morbidity-f745@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x de870d5d7396362b521d790cf4c0c70ba4c43d08
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121653-body-morbidity-f745@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From de870d5d7396362b521d790cf4c0c70ba4c43d08 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Date: Mon, 9 Nov 2026 16:37:59 +0100
Subject: [PATCH] selinux: prevent stale AVC insertions after policy changes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 2a9d4888384b..6dcb4b354d7c 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -993,8 +993,15 @@ static noinline void avc_compute_av(u32 ssid, u32 tsid, u16 tclass,
 				    struct avc_xperms_node *xp_node)
 {
 	INIT_LIST_HEAD(&xp_node->xpd_head);
+	/*
+	 * Compute and insert under one RCU read lock: policy changes wait
+	 * for a grace period before flushing the AVC, so a decision based
+	 * on the old policy cannot be inserted after the flush.
+	 */
+	rcu_read_lock();
 	security_compute_av(ssid, tsid, tclass, avd, &xp_node->xp);
 	avc_insert(ssid, tsid, tclass, avd, xp_node);
+	rcu_read_unlock();
 }
 
 static noinline int avc_denied(u32 ssid, u32 tsid, u16 tclass, u32 requested,
diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index 1a7043d52b17..6bc120ce23a7 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -2288,7 +2288,10 @@ void selinux_policy_commit(struct selinux_load_state *load_state)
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
@@ -3037,7 +3040,9 @@ int security_set_bools(u32 len, const int *values)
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

