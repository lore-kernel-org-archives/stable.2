Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425567;
	b=sCsrEFuv6wmU+/Z3va+iAoRPEoxYzaQp5AV9fLMd4fSKwAV6prR1JQ4HtXM+Vkiy+qCr
	 uc0dVw9nHMJI2g4OmObhpeg7W/DgPKzM0kWEDdxD1TmK6Y7EIprZQg3FFEJaCsf0cSYel
	 5raysxCsnCBs/YWJ36NbaXBFH7eazPvX1WNFlmLbpvQ2D07dVHcNj+UuMh3FOXNpWywBc
	 k4vYvEs9aQ333DRmFPOTcZUfXCOJsChlE2lIpVSUWfm0WrhRilLkfRD3gqeoJxEBCmgnL
	 FOUOah5DbXWJ8Z0QP24wGGdTynfRXHZhgfs4YV74H2dBiF809ztKsXzSAj8xqhO4SxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425567;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VQcW5fRCvKm+ONsGMBmUyQvYzQFetPbAyF8QzCDlmCI=;
	b=ssfl9ymBtBiL/5Fzhe9kPci9RAGInzeHlyPTXYnqjFLAvf76ChfbFyvh9Be+meiok0w5
	 4xr+Dee77kKUoZvhMYTBdnPOvT46kVgz7XDuwBxmfRrM0O/VXggLpZ6HuVbg5u+6x1ZKg
	 y56Ir9OD1bsBwEKCg96Fi/0ys/TEGGMHDkA2YqJiuW4ZYcE0MRhCKKq8IlaJAI8qffzGS
	 pn/ulAjLQwBu73fvDLDFPztAotw6BZoQ+wlJPTPo2hf8Pe0Nc2LPQOv7z4qU5Of4G9GO1
	 WGZl+L0kTLVz8jgLak/8VVLuVjOmb59iNh8SszIMj4oiIROxzpCyo5A3obZnKAufPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AZcfgt0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE25D606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AZcfgt0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBF51F00936;
	Wed, 16 Dec 2026 12:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425567;
	bh=VQcW5fRCvKm+ONsGMBmUyQvYzQFetPbAyF8QzCDlmCI=;
	h=Subject:To:Cc:From:Date;
	b=AZcfgt0ZZuMuA+ehgjI14e/vTghpsqwOcaLhvHk7zr1c0+BlhQ9RkrKWByQnJXSIf
	 8bzMFWbieyQ8xsQBJZvh2+1ROED8lg9U2mS3N3+gqMbey/nwvEBbPG+MQsxYkKsigw
	 T43LMIBMsunnV0N32+lmqKhsCs+lAbe3u25OODB8=
Subject: FAILED: patch "[PATCH] selinux: zero-initialize permission name array in masked av" failed to apply to 6.6-stable tree
To: cgzones@googlemail.com,paul@paul-moore.com,stephen.smalley.work@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:05:31 +0100
Message-ID: <2026121631-reverend-dumping-0099@gregkh>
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
git cherry-pick -x 6a471ad2f7da23c42dce84b44bf104ff9d1d2ecf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121631-reverend-dumping-0099@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6a471ad2f7da23c42dce84b44bf104ff9d1d2ecf Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Date: Mon, 9 Nov 2026 16:38:02 +0100
Subject: [PATCH] selinux: zero-initialize permission name array in masked av
 dump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security_dump_masked_av() declares an on-stack array

	char *permission_names[SEL_VEC_MAX];

and only fills the entries that correspond to permissions actually
defined for the target class (and its common) via hashtab_map() and
dump_masked_av_helper().  It then walks the set bits of the masked
access vector and logs, for each bit, permission_names[index] or the
"????" fallback when the slot is NULL.

The array is never initialized, so any set bit whose index has no
defined permission for the class reads an uninitialized stack pointer,
which is then passed to audit_log_format("%s").

Zero-initialize the array so undefined slots are NULL and are reported
as "????", exactly as the existing fallback intends.  Rejecting such AV
rules at load time is deliberately not done here: it would break
policies that older toolchains legitimately produced.

Cc: stable@vger.kernel.org
Fixes: 44c2d9bdd702 ("Add audit messages on type boundary violations")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>

diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index 0a08e57288e2..3301cde5abd8 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -464,7 +464,7 @@ static void security_dump_masked_av(struct policydb *policydb,
 	const char *tclass_name;
 	char *scontext_name = NULL;
 	char *tcontext_name = NULL;
-	char *permission_names[SEL_VEC_MAX];
+	char *permission_names[SEL_VEC_MAX] = {};
 	int index;
 	u32 length;
 	bool need_comma = false;

