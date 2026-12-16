Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426204;
	b=4L5EV1c5pKwX/tfOVfyvzkoTVtZESPYvL4QpCmvZll1WNRXsgdJmMTeQx/kBt2FZFIBW
	 kKz6oZPQtIdq+cVqD+ns83kb5o5Hm7Kg0z4uihCfG7G9obK9lduL8msqTTSZvKyRFPjOF
	 3602GkL8aorDoymSk4boSIPEPFA+gBYCjOERR+fYkaP2K8UjIIXI2qSUEaMDhA1rK3+1o
	 CGyW5naUo5pWkEoiGmI+UUgcqLmHISFSvz/lquZ5rVlfF+OF8LYETFokvVJdo/JRXc73m
	 Dklx/C+A1+kQXHe7tZ6GX6Ag4SHMBs+E7B5U+mnbamqLoTBu346uNvUgPgZ2zHveeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426204;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fv932+JKyy2wByPKJFl1nw0Vw0zO8FKptg5ddcI4elg=;
	b=uU3gk0oWPXSmN9XOp3bviMBa7z/fnNvMEhgFCYeunUTIlpbbueHbvz9RJp5Kc++NpzW9
	 EB+RLPOJXllHHm+7oHhMUSfQP9depm8fl773h25taJ6EZQuWEUF1sdH1Wcqggcvv/xtqe
	 EGgReY8He+R8D/frTXbaFP+Hl3nXnA12rHxOb2LAOGS4cEdPtxvOHQXWPuXQU3FnEtV2V
	 lvzeJ6pDQDMB6xHW1yIVj6cGev7o3O1KjpVQzM2Q1Qf8eZ05xAlLH47F7g4NmzAPWiy8k
	 NEfWDwYMsh6rAZpZr6LzYqNCP1vQ5VNglo2uRgSaaWddD5UzUsVqaQp2Y28XgZPLS+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=02WqJtat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40324606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=02WqJtat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5671F00936;
	Wed, 16 Dec 2026 13:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426204;
	bh=Fv932+JKyy2wByPKJFl1nw0Vw0zO8FKptg5ddcI4elg=;
	h=Subject:To:Cc:From:Date;
	b=02WqJtat+tj4TwNfv2eeXzTBbq/59Ftf6qoPysHKFKI8cRm+mTTElYlqjVGQ+DNgm
	 VC/0WkJ2QIwXx2ZmhOamrm/o6lzFkAWLC5o4zsU5DRL++yyVKXXtrAzKE1fjtE99Rc
	 gxMHpCdeHzirB6Wj0j16hyybiBNVoahPXsa7CxvM=
Subject: FAILED: patch "[PATCH] selinux: do not cache permissive grants after enabling" failed to apply to 6.1-stable tree
To: cgzones@googlemail.com,paul@paul-moore.com,stephen.smalley.work@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 13:05:10 +0100
Message-ID: <2026121610-wrought-facebook-07b5@gregkh>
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
git cherry-pick -x 0d688f79f6753346ec04e2f2c5583e11a72f27d9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121610-wrought-facebook-07b5@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0d688f79f6753346ec04e2f2c5583e11a72f27d9 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Date: Mon, 9 Nov 2026 16:38:01 +0100
Subject: [PATCH] selinux: do not cache permissive grants after enabling
 enforcing mode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In permissive mode avc_denied() allows a denied access and records the
grant in the AVC node via avc_update_node(AVC_CALLBACK_GRANT).  Enabling
enforcing mode relies on the subsequent avc_ss_reset() to flush such
grants.  The enforcing check and the node update are not atomic though:

  CPU A (permissive check)     CPU B (setenforce 1)  CPU C (same access)
  avc_denied()
    enforcing_enabled() false
                               enforcing_set(1)
                               avc_flush()
                                                     cache miss,
                                                     avc_insert()
    avc_update_node(GRANT)
      finds the new node

Toggling enforcing mode does not change the policy seqno, so the node
inserted by CPU C has the same seqno as the decision CPU A checked, and
the seqno check in avc_update_node() does not catch it.  The grant then
stays cached in enforcing mode, and subsequent checks allow the access
without a denial until the node is flushed or reclaimed.  The same
applies to extended permission grants.

Recheck the enforcing mode under the bucket lock before applying a
grant, unless the domain is permissive.  avc_flush() takes every bucket
lock after enforcing_set(), so an update that takes the lock after the
flush of its bucket observes enforcing mode, while any grant applied
before is removed by the flush.  The current access is still allowed,
as it was checked before the switch; only the grant is not cached.

Cc: stable@vger.kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 6dcb4b354d7c..9064f688f553 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -872,6 +872,19 @@ static int avc_update_node(u32 event, u32 perms, u8 driver, u8 base_perm,
 		goto out_unlock;
 	}
 
+	/*
+	 * A grant made in permissive mode must not be cached once enforcing
+	 * mode is enabled.  A concurrent switch to enforcing mode can flush
+	 * the node checked by avc_denied(), after which a new node with the
+	 * same seqno can be inserted.  avc_flush() takes every bucket lock
+	 * after enforcing_set(), so checking again under the lock suffices.
+	 */
+	if (event == AVC_CALLBACK_GRANT && enforcing_enabled() &&
+	    !(orig->ae.avd.flags & AVD_FLAGS_PERMISSIVE)) {
+		avc_node_kill(node);
+		goto out_unlock;
+	}
+
 	/*
 	 * Copy and replace original node.
 	 */

