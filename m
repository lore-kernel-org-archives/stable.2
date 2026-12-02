Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220979;
	b=p8eL7mBWzV/PTzRcUdQ39VTTJD7ONow5Deu3nV5uHthRZ6Z2pPnT1z6XHKidAbbur4uf
	 ECahgduPk2UmX6Qgas0M7ngkw87sUa/4lIPLRul06F1dIW1dfOeGKbIVxnW0ZoefjX8Tl
	 9qlx0tH0do9VS3CmejNcHxDjZPJ4EqGn4rEY+TSg5DaaRyIvn4kGmfp7EcchYFyFt4y6t
	 Q7Brau6xXiaxpsdQJ2B1H37D+EAVDMbR1W8l5enqtMIWcRCRqG4LvwCLcitB3xCofZ/SS
	 7CIFVCdlFwlOwtuu+hRHb3pFPHCauynSoPpJB3oMTl2brMCpI31AQUSedlxn8b/sRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220979;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zeqYN3lDr1SzxIwaddJuFLILdivtOCjfJxq20bbCQPc=;
	b=BZwLS+4xpOoSBFhxNxSFpkANqlqs7ZBe4vFftVpMQ56fp8Y0SYluPT2r8gbrRgPosYWm
	 sH/OnJozaCRdDj3AgflB2IINoDLOA20/g76ISuVPqFIgkP3leU08xgDSvMVlTnfh1j2gO
	 OvBdfSAvmPIvzS5t7jpDmAE295ILKcbthjF+4ae2lJhhLSPRC9KHIqTptUm99q1QbYoXQ
	 6sjGan5NnamMFl6Gdo5V6HWYEtAhwRfCBrlmOqdiEHHyw3PtBcgCkywHTlBK8Z65EReQC
	 IMuGeR8DiPOULp8axEaEZGqOOLwtBbJ7vjk5/B3hF008PTH7s7aH14eOvmZATrJ6OtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQBzuexI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE2B606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQBzuexI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0319F1F00899;
	Wed,  2 Dec 2026 14:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220979;
	bh=zeqYN3lDr1SzxIwaddJuFLILdivtOCjfJxq20bbCQPc=;
	h=Subject:To:Cc:From:Date;
	b=RQBzuexItv7AlXDwPZZ8qZx1cbY1UABFMHj29Qzv5IIal0H89mcmF3CnkygW1RkAW
	 9yNjrHGu8yAdR0BHX2e9Sp4jAMOeFVb4aNKNylN3/o0R4/nV5iwDBsJCw2ylRRgdnS
	 n1lGSyB5acB1yaQkjAMUhHSWBBjtZlZ1RMDLo6ng=
Subject: FAILED: patch "[PATCH] capabilities: Check PR_SET_SECUREBITS with ns_capable()" failed to apply to 6.6-stable tree
To: mic@digikod.net,brauner@kernel.org,gnoack@google.com,jmorris@namei.org,john.johansen@canonical.com,kpsingh@kernel.org,matt@bobrowski.net,paul@paul-moore.com,serge@hallyn.com,sergeh@kernel.org,stephen.smalley.work@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:59:22 +0100
Message-ID: <2026120222-aspirin-anyplace-2c7d@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 2ff5a29db0f542226d5bd029459de9703fc2a2ae
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120222-aspirin-anyplace-2c7d@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2ff5a29db0f542226d5bd029459de9703fc2a2ae Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Date: Wed, 18 Nov 2026 15:54:28 +0100
Subject: [PATCH] capabilities: Check PR_SET_SECUREBITS with ns_capable()
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR_SET_SECUREBITS checks CAP_SETPCAP with cap_capable(), which skips the
LSM capable hooks, so a task can change privileged securebits despite an
LSM denial.

Use ns_capable() instead, as PR_CAPBSET_DROP already does.  Move the
check to a helper that only requires CAP_SETPCAP when needed, so that
changes limited to the unprivileged securebits still do not reach the
LSMs or set PF_SUPERPRIV.

Cc: Christian Brauner <brauner@kernel.org>
Cc: Günther Noack <gnoack@google.com>
Cc: James Morris <jmorris@namei.org>
Cc: John Johansen <john.johansen@canonical.com>
Cc: KP Singh <kpsingh@kernel.org>
Cc: Matt Bobrowski <matt@bobrowski.net>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Serge Hallyn <serge@hallyn.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Fixes: 3898b1b4ebff ("capabilities: implement per-process securebits")
Link: https://patch.msgid.link/20261118145431.2551578-2-mic@digikod.net
Signed-off-by: Mickaël Salaün <mic@digikod.net>

diff --git a/security/commoncap.c b/security/commoncap.c
index d47ab3022343..9794a594bdd9 100644
--- a/security/commoncap.c
+++ b/security/commoncap.c
@@ -1283,6 +1283,26 @@ static int cap_prctl_drop(unsigned long cap)
 	return commit_creds(new);
 }
 
+/*
+ * Doing anything with securebits requires privilege (go read about the
+ * "sendmail capabilities bug"), except for unprivileged bits.  Indeed, the
+ * SECURE_ALL_UNPRIVILEGED bits are not restrictions enforced by the kernel but
+ * by user space on itself.  Only checking CAP_SETPCAP when it is needed keeps
+ * LSMs from seeing (and logging) a capability check for unprivileged changes.
+ */
+static bool securebits_need_setpcap(unsigned long old, unsigned long new)
+{
+	const unsigned long unpriv_and_locks = SECURE_ALL_UNPRIVILEGED |
+					       SECURE_ALL_UNPRIVILEGED << 1;
+	const unsigned long changed = old ^ new;
+
+	/* For legacy reasons, a non-change requires privilege. */
+	if (!changed)
+		return true;
+
+	return changed & ~unpriv_and_locks;
+}
+
 /**
  * cap_task_prctl - Implement process control functions for this security module
  * @option: The process control function requested
@@ -1346,28 +1366,9 @@ int cap_task_prctl(int option, unsigned long arg2, unsigned long arg3,
 			/* cannot change a locked bit */
 			return -EPERM;
 
-		/*
-		 * Doing anything requires privilege (go read about the
-		 * "sendmail capabilities bug"), except for unprivileged bits.
-		 * Indeed, the SECURE_ALL_UNPRIVILEGED bits are not
-		 * restrictions enforced by the kernel but by user space on
-		 * itself.
-		 */
-		if (cap_capable(current_cred(), current_cred()->user_ns,
-				CAP_SETPCAP, CAP_OPT_NONE) != 0) {
-			const unsigned long unpriv_and_locks =
-				SECURE_ALL_UNPRIVILEGED |
-				SECURE_ALL_UNPRIVILEGED << 1;
-			const unsigned long changed = old->securebits ^ arg2;
-
-			/* For legacy reason, denies non-change. */
-			if (!changed)
-				return -EPERM;
-
-			/* Denies privileged changes. */
-			if (changed & ~unpriv_and_locks)
-				return -EPERM;
-		}
+		if (securebits_need_setpcap(old->securebits, arg2) &&
+		    !ns_capable(current_user_ns(), CAP_SETPCAP))
+			return -EPERM;
 
 		new = prepare_creds();
 		if (!new)

