Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759208;
	b=dxUUtVCfHLIf5fZui9P70VkcmDWE26QWuY15lVprpBYHD3dkStLw4CmH6/XmnXuDiO+P
	 THwb5UZUTTANb+kqsJ3ItMKFvCz9K3ZEZ4NlUO7/2l0g103po8KM5evEN+gJz3ufeEUEf
	 ilEA6nkxNcDtb36XWxwJLPZsyNYZZEUe7YWFStzEWDepmyUas8wne2FE/usJZayCF5x2j
	 DH6LZKXq6exQHhzHcO4p0jlVGK37LVk2D5JwvyzEXW6uwDasaVn7nRuf/ZJaD+AeJgtu7
	 pzQCcwaqW0GzG2003rHXr9XU23OmZ1ZXpXUGX8CuY4k9gQZ39E2IT1zWF0b83vKaphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N6wUq8DWG3eu0Sym8p6HXysRHfvE5bQaixFfSBT1Le4=;
	b=W9SLei6NIAzRhexGXzRaSoQpO/GC0iz/1vSYXHYvIona2Cc98ZoYRFxXyG5VFbI6D3+s
	 X/3FhOYoHoleSRhjj5BbS4YpIJVXK8gSwdWLlVWLr4HcLyafay4EXdcXT2lOB6EEjBj8i
	 bp0SRzEgepeSl3XN504vDE9L+IAB4wqtrhigSy+adRqrLje5SiKNeqXHxKqCRJjmrxJVP
	 76RR3aaO8LbLtbA/fIDYFzCo4rMxWID95dpkSJTVEoP7F6R2Od2WZcRZIP0RW/GTQuFee
	 s+bLNpLXLlUehQMG5YWg2pFnNnlsMeS/ruexYczWwO2AyIJRqLNI+ORGkIsXsBU8/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e7/CeLcS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93019606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7/CeLcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43971F0092B;
	Tue,  8 Dec 2026 19:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759208;
	bh=N6wUq8DWG3eu0Sym8p6HXysRHfvE5bQaixFfSBT1Le4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e7/CeLcS4dSQ5Znppqx2Bm4zRs83JtYAAKLIAEJdIuk7F1Qv+AXgFax9uvYMTbfm7
	 kfh4x90WlA7EmQ8tA4xVVE8ZH3TlEiY6Ru/wZhWD9jBvUSNDYJIp63FldXAiB+ORku
	 otqp1fk5BabTZ/JiAN/eaBTIBn8jj+G/8T4Mwu/n/GAqx4tI1AeO2EATh8KxWgNnVo
	 3FZUauz8YJhJl3o8rjEbbdp6ZyURcV2tsmp4eTJ/ArsBDkz//zTuLlzZJ+Zr1fNn2w
	 ArBf7nE4VLCd/a4KYStsjqSxEwzRQhgHkb8tCH5+slipLou+XmBBQ41zCbGQvCMFon
	 ZeWndSoVIulvg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] lsm: put the copy up creds when an LSM hook fails
Date: Tue,  8 Dec 2026 14:46:46 -0500
Message-ID: <20261208194628.3588460-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120828-veto-playhouse-f002@gregkh>
References: <2026120828-veto-playhouse-f002@gregkh>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 1868b4bac64325bf0059bd141d0185c0de5469c7 ]

security_inode_copy_up() leaks a struct cred when one LSM allocates new
creds for an overlayfs copy up and a later LSM then denies the copy up.
One such pair is SELinux and a BPF LSM program that denies
inode_copy_up. Enabling both LSMs and loading the program requires
root. After that, each denied copy up leaks one struct cred, no matter
which user triggers it.

The hook calls each enabled LSM in turn. SELinux or Smack allocates the
creds and returns them through a pointer argument of the hook. A later
LSM can still return an error, and the hook then returns that error with
the creds still allocated. Its kernel-doc does not say that the caller
owns them on error, and the only caller, overlayfs, does not put them.

Reproduced with SELinux and such a BPF LSM program: 36000 failed opens
and chmods by an unprivileged user on an overlayfs mount left 36000
struct cred objects allocated, which kmemleak reported.

Fix this by putting the creds in security_inode_copy_up() when the hook
fails, so the caller gets either creds that it owns or none.

Cc: stable@vger.kernel.org
Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook for unioned files")
Signed-off-by: Chris Mason <mason@kernel.org>
[amir: put the creds in security_inode_copy_up() instead of in overlayfs]
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
[ sashal: Retained the explicit 0 default return value required by call_int_hook() in security_inode_copy_up(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/security.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/security/security.c b/security/security.c
index 86c7659fc203b..388d6b802b963 100644
--- a/security/security.c
+++ b/security/security.c
@@ -1498,9 +1498,29 @@ void security_inode_getsecid(struct inode *inode, u32 *secid)
 	call_void_hook(inode_getsecid, inode, secid);
 }
 
+/**
+ * security_inode_copy_up() - Create new creds for an overlayfs copy-up op
+ * @src: union dentry of copy-up file
+ * @new: newly created creds, must point to NULL on entry
+ *
+ * A file is about to be copied up from lower layer to upper layer of overlay
+ * filesystem. Security module can prepare a set of new creds and modify as
+ * need be and return new creds. Caller will switch to new creds temporarily to
+ * create new file and release newly allocated creds.
+ *
+ * Return: Returns 0 on success or a negative error code on error, in which
+ *         case @new is left pointing to NULL.
+ */
 int security_inode_copy_up(struct dentry *src, struct cred **new)
 {
-	return call_int_hook(inode_copy_up, 0, src, new);
+	int rc = call_int_hook(inode_copy_up, 0, src, new);
+
+	/* An earlier LSM may have prepared creds before a later one failed */
+	if (unlikely(rc < 0) && *new) {
+		put_cred(*new);
+		*new = NULL;
+	}
+	return rc;
 }
 EXPORT_SYMBOL(security_inode_copy_up);
 
-- 
2.53.0

