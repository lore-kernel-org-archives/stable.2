Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181092;
	b=27Swk1idshKmXsrFTuVZLkhBl/f28eZkX7S8LashMig8TmzL0XOGqwbkybCHRx6DkCxb
	 bnqemxLMFLoZmNgjEBM2hv/wVydh/Ly/ux4dxW8ogO7RmnRTu9CouiE/bz+ffuqLIGclL
	 EunJmmSPredf54Io6fDb/ypEEovJ5chgzXJqtFPEAlKjN3yzq/90a1ClrYbjRYyAGFY0G
	 INjh3n5C0xskXzb8qGZrW6qJZ/IyP7RrBeTq6GFHdmuyiFqytDYf6S0rrRfaugljXZlKk
	 eEA4gbagfRb0KT6Dl6PmqAUaWpzt5mHQWlWr8fizCkRFUbDjq+oG7/nIta8Qddzx1VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P86BBfbDvrgD/ukVNgjIjdRK3d8USDUVaN1Hk5VnYic=;
	b=3CvATT5M1ulXwgJqqqIe60AACEt6mP+z6gt0Du9SiSLVCpyDAguOjgi7726EVeZYaSff
	 QFJouNJDH/13JHW4hMNR49WMUl2q3iFvzjJNswPNST0nbhp9Dn863NmZYTnDCd3thxydC
	 gqp4W/AQbmjWQBg48k7xKHb6xVhfOnsAeXlVNEAPS03BTIjWfkfIJ9d9/YZMO61U6ur3U
	 /BlX8CngC5pCedb0cbwCqYtboydgBCEDGunXMYHejuOKdOg4N/XhjQ0K/EwsJ7gxgpW+J
	 ZU+h2hKr+cDh7en3s6ZHcDjBCKZiop59ltzCR2Aaz2LFBAejrx8eX0XI/w01IShhAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=IoW4mec8;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6617606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6617606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=IoW4mec8
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 464633F1F7
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797181083;
	bh=P86BBfbDvrgD/ukVNgjIjdRK3d8USDUVaN1Hk5VnYic=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=IoW4mec87Ak8QXImncoaxD/Cr867AjVHwq6nPca/Xzitr9qTudUQ/P4knU4R1B/zN
	 84ruXJI50vKwGXeZI4iIW3fwOonhRUqVhuy9tFIxi6CVRnzcggmxr+X+W0X1CWN67V
	 MourBEQzS4nArRHtnoMtNDi6JIJtaZV1aQ/rQ0iQZFHEdKnbTDSySlNmrFPhqX0gC9
	 NXd0SPgMyUs5zghq8hH/BrjdyIAY7XNcEJPPURRd4ilPmNE2tIrfRCVzPvc3CCWQPz
	 sxIJWP6mhBSw050Ke5OGx3b9evSBPMi28Lh/ed5iHO2Qd73csmTWFNfC62V8GIjxvO
	 GsJLWr0fxTtvBtofS9Q+wekCEruHLWwPwTEGOIWJFjT4Wwjrg8pBKjMttfAC1JIJX/
	 jrZHw0EeQVm5bMIVK/f8Du+Pl/X0vKO50Jst8CHzgOwiR5nZyYZj6332a1JJu6uLXo
	 YhFSr4MLE6zL12UuTUPZ4qYwoz+kQoehzt1734Gz8vzx8cUZm0XhLdq48ij6SDItZN
	 UxV7PMWhsEmjV1RcwpkCSIlj/woXPX40mNcE+KD+TtVCjd6gbkq/U/wmBTk8PrUj6p
	 yGrC6H7m4RFZpPaGsjPsbb6OcUxL3J5hmKOeccWYbXV/4FKsVPSHK02GZ9Dk6BMzIK
	 frgp7szKWg1oE7r4JOrB2Ez0=
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4aae099f5baso1385719f8f.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:58:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181083; x=1797785883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P86BBfbDvrgD/ukVNgjIjdRK3d8USDUVaN1Hk5VnYic=;
        b=zj0U3PrMEbjFgGC43i0Dlr4rCteTFmR4f9MWtq2Rf6mZAU87ok0q92Y4wPpaOTE1aX
         tnT0ZX5MG9kJB5oqCdNwIqGDkGih75Vli2GBNL1Fu7eo6rr/7Y10r1GKC95jfuVv+xcB
         9MA6VhL2BKV6ABpalulZD31hwiW7yh/0P+eYVS9hUIKyG/dTq7643qJTF4HcAflLvfKM
         A1AcY6orkmTxzikF1ybX9MCpA2pp75esoIVXC1EPQTHtQi/6p0RpwcYEuS/OuMSCN48L
         n7rBwNave7Sr/94usXPjZrHsg5BiMqlW0/ndHaSISKmd0IOEA7MeG5xfsdQOMGCMio28
         l0nQ==
X-Forwarded-Encrypted: i=1; AL+hErHpp/eib9AkzenZPZW3/qT9NmTFXvmQJtSOQs+giS2koEHCLz7BBBSXpalD5XLejxgtlnkYq0E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YTxsOvUdQ8/bOuOIoP6oipgjed1YVnnH/2pFEA8WRVMKQC+zO
	xMp2HKDDwVx7iWcB3T/k12yCDH/e32aooMV8BaGyrWlANnczk+4pwjkK+HBgc3Fijh6v4PbaAuy
	LPMB4zEdJ5PKdWN2VgHZKdQUjdl8WDaC+K6IbU8vrn3EnTGOBxxjNof+a1O5MehtGuXPnAYCe96
	mgvvlqqMOg
X-Gm-Gg: AZFdTZe7CPv3dIcO3OxQPeAWlYyl1OEGqQ1wFgUKWiSgSuGt7ib3bliHrRqEIwr79/J
	zsg66eyw0dRlNp51FIJdyeLillxQICDHCuJu6VXZULCX9uLYyB8Vrn/j2y6dduYO4yYp65qxbY/
	m2PzTq8oeD2yNBRCQLPAPH0NovGFhGXBaQj+OZAhHjUmDZtKuwESbm1icHe3RS1MBDUc/MIvJCJ
	z2Sj7tVOVCDJCukZJuLF/uCoQ5YSYznaX6Ak2/jH29eMoEOsj/XkMGaUbKQBnKdtIZnSPip2AJD
	kQC2RapuVNP11vu1eq8aF/QiM0On2EbZSPfih/LvlTIU1JTp4H3bqygmlvDqDlAK8FJzZbXag7z
	/3P9tNYNna0MbdMte7ie1oEIqwcy7fhyUpms1JXOWKkBl45K+3yjZ+1nw0LtbK5qYKAXtkcv6oJ
	PY0R6Twf19uXLTw8zwuIuTEhdeyMBOfVcoAfiICyrVocuY9m2XMUYG6mcfT4NvjsTUsBhm8QRGk
	gB0DQEGbWg=
X-Received: by 2002:a05:600c:4f82:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bc34d58b34mr89762955e9.23.1797181082748;
        Sun, 13 Dec 2026 08:58:02 -0800 (PST)
X-Received: by 2002:a05:600c:4f82:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bc34d58b34mr89762745e9.23.1797181082325;
        Sun, 13 Dec 2026 08:58:02 -0800 (PST)
Received: from t-14 (2a01cb040dd62200acd87ec2fba55acc.ipv6.abo.wanadoo.fr. [2a01:cb04:dd6:2200:acd8:7ec2:fba5:5acc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47d8e8sm180010255e9.7.2026.12.13.08.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:01 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: John Johansen <john.johansen@canonical.com>,
	John Johansen <john@apparmor.net>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] apparmor: keep the onexec stack flag out of the change_hat token
Date: Sun, 13 Dec 2026 17:57:51 +0100
Message-ID: <20261213165752.1477921-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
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

struct aa_task_ctx uses its token field for two things. While a task
is in a hat, ctx->token holds the secret that aa_change_hat() requires
before it returns the task to ctx->previous. aa_set_current_onexec()
also stores the stack flag of a pending onexec transition there, and
apparmor_bprm_creds_for_exec() passes ctx->token to handle_onexec() as
that flag.

So when a task in a hat sets an onexec transition, the secret is
replaced with 1 for a stacked target or 0 otherwise. Code running in
the hat then no longer needs the secret to return to the parent
profile (stacked case) or to switch to a sibling hat (non-stacked
case), and the kill on a token mismatch, which defends against
guessing, is not reached. The hat's profile has to allow the onexec
transition: it needs a change_profile rule that matches the stacked
("&"-prefixed) target in the first case and the plain target in the
second. A hat whose rules also allow a plain change_profile to the
parent, such as "change_profile -> **,", can already leave without the
token, so the defect matters for hats whose rules only allow stacked or
specific targets.

This has been possible since commit 3b529a7600d8 ("apparmor: move task
domain change info to task security"), v4.17. Before it,
aa_set_current_onexec() cleared the whole transition state, including
ctx->previous, before writing the flag.

Store the flag in its own onexec_stack field, cleared wherever
ctx->onexec is cleared and copied in aa_dup_task_ctx(), so that
setting an onexec transition no longer changes the change_hat token.

Found with AWP (https://github.com/canonical/awp) using the
Common Criteria driver (--driver cc).
AWP drives the Frama-C analyzer; the analysis, the fix and this
changelog were prepared with AI assistance (Claude Opus 5.5).

Fixes: 3b529a7600d8 ("apparmor: move task domain change info to task security")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---
Testing: v7.4-rc6 was built with and without this patch (Ubuntu
config reduced with localmodconfig; W=1 build of security/apparmor/
has no warnings) and run in a QEMU guest with Ubuntu 26.10 userspace.
Without the patch, a task in a hat whose only change_profile rule is
"change_profile -> &X," (or "-> &**,") gets back to its parent profile
without the token, and one with "change_profile -> X," can switch to a
sibling hat. With the patch, both hit the existing token-mismatch
kill. change_hat round trips with the token, and stacked and plain
onexec transitions followed by exec, behave as before. A reproducer
and a detailed report go separately to the AppArmor maintainers.

Affected: v4.17 (the first release with 3b529a7600d8) through
v7.4-rc6 and torvalds/master 09a36f3815fa. The patch applies to both.
For stable: trees before v7.3 lack label_replacement_tw and
label_replacement_pending in struct aa_task_ctx and copy the context
with "*new = *old" in aa_dup_task_ctx(), so the backport drops the
aa_dup_task_ctx() hunk and needs the struct hunk adjusted.

 security/apparmor/domain.c       | 5 +++--
 security/apparmor/include/task.h | 4 ++++
 security/apparmor/task.c         | 3 ++-
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/security/apparmor/domain.c b/security/apparmor/domain.c
index af9e8431e..3da75478d 100644
--- a/security/apparmor/domain.c
+++ b/security/apparmor/domain.c
@@ -1026,8 +1026,9 @@ int apparmor_bprm_creds_for_exec(struct linux_binprm *bprm)
 
 	/* Test for onexec first as onexec override other x transitions. */
 	if (ctx->onexec)
-		new = handle_onexec(subj_cred, label, ctx->onexec, ctx->token,
-				    bprm, buffer, &cond, &unsafe);
+		new = handle_onexec(subj_cred, label, ctx->onexec,
+				    ctx->onexec_stack, bprm, buffer, &cond,
+				    &unsafe);
 	else
 		new = fn_label_build(label, profile, GFP_KERNEL,
 				profile_transition(subj_cred, profile, bprm,
diff --git a/security/apparmor/include/task.h b/security/apparmor/include/task.h
index a8030ed78..9ea5a7a6d 100644
--- a/security/apparmor/include/task.h
+++ b/security/apparmor/include/task.h
@@ -28,6 +28,7 @@ static inline struct aa_task_ctx *task_ctx(struct task_struct *task)
  * @token: magic value the task must know for returning to @previous_profile
  * @label_replacement_tw: for aa_schedule_stale_label_replacement()
  * @label_replacement_pending: is @label_replacement_tw pending?
+ * @onexec_stack: whether @onexec is to be stacked at exec
  *
  * When changing this, check if aa_dup_task_ctx() needs to be updated.
  */
@@ -38,6 +39,7 @@ struct aa_task_ctx {
 	u64 token;
 	struct callback_head label_replacement_tw;
 	bool label_replacement_pending;
+	bool onexec_stack;
 };
 
 int aa_replace_current_label(struct aa_label *label);
@@ -72,6 +74,7 @@ static inline void aa_dup_task_ctx(struct aa_task_ctx *new,
 	new->onexec = aa_get_label(old->onexec);
 	new->previous = aa_get_label(old->previous);
 	new->token = old->token;
+	new->onexec_stack = old->onexec_stack;
 }
 
 /**
@@ -87,6 +90,7 @@ static inline void aa_clear_task_ctx_trans(struct aa_task_ctx *ctx)
 	ctx->previous = NULL;
 	ctx->onexec = NULL;
 	ctx->token = 0;
+	ctx->onexec_stack = false;
 }
 
 #define AA_PTRACE_TRACE		MAY_WRITE
diff --git a/security/apparmor/task.c b/security/apparmor/task.c
index e16ff4130..b8a6739e8 100644
--- a/security/apparmor/task.c
+++ b/security/apparmor/task.c
@@ -129,7 +129,7 @@ void aa_set_current_onexec(struct aa_label *label, bool stack)
 	aa_get_label(label);
 	aa_put_label(ctx->onexec);
 	ctx->onexec = label;
-	ctx->token = stack;
+	ctx->onexec_stack = stack;
 }
 
 /**
@@ -168,6 +168,7 @@ int aa_set_current_hat(struct aa_label *label, u64 token)
 	/* clear exec on switching context */
 	aa_put_label(ctx->onexec);
 	ctx->onexec = NULL;
+	ctx->onexec_stack = false;
 
 	commit_creds(new);
 	return 0;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

