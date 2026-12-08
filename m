Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758687;
	b=jD9Iwaweiu1G6LykxYCq5kP7hjy6s9NZTdAvd4cAzYVouegSFEPAFkklVbj2Fd6zLfaI
	 w6VOZrWnKMcJ5oEXFQAMgOOku+F2XM4zBFDbXjLvc7Guv/PvI5vKxhbojySr8bSYi5PXS
	 FxoYv6OVIpvOhA55qy0Hy5TSXSDu2vs7/iDL25mVB9nWN97aR6A8GvGCrAdF332yg/eyC
	 vDxyGkKH33zByZiQRGM0ZYIRvhENakXK6td/mXcvVJurcgcu3u0boRSCc3y9BdFTzqW73
	 qu2uxNksNr+sMQiLPfVE5720/JAIWRMMzQrzCBRt/SGBgFJUeBnq72LKpa7jEi+nxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wDh2F1L4eSEoqyCUXkTu9JIF5JT/hJ+XtuQiDe5EIZ4=;
	b=ufzigD3548B26xFadLkrEgBGPdiSYP1hpBJL2ukClOckVgEx0f87vICEawopmSpPlHTm
	 KFb1A+1r0mQMT7p1yOBQSlmpHVZtOtAS0xDEhdjLs1Z+Q6lyEpHPCI7kk9tYgJYj7VAEv
	 Bbg603qjbdPgaGLKmvsas56tgjAoRw5Jps1XZTFEvazrLJcn0U/hVssj7+Bi5xwxISFUn
	 fh7418zdrHSScBJZa11lJoWbr0bGKfLRkVPUCJzLDYQuVK3fDpPxWAZnsX++t5LEHSOaT
	 Dn2JPYVqcO2scOoPOYmZMzUlY4Iiwh8/J6cpj/pzdYrjigByo0nkzkZrTJ/vwhHsd/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnxrbG24;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB6D606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnxrbG24
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14B71F00936;
	Tue,  8 Dec 2026 19:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758687;
	bh=wDh2F1L4eSEoqyCUXkTu9JIF5JT/hJ+XtuQiDe5EIZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mnxrbG24oAOAhAbsydTPkYCtdn1ahSQzhAF5vE5Y0DJ5Fl60bC8ww8cvgRFI6X94k
	 BY2llqn1PdSiEWVL5i+OH/iIV9+X6eKIoiCtewbpnuFfb6ucDVpzBgLJQi0TYFfgYK
	 m+ZXEz1IStjgO3xJmN8ktDQ5NBUVsGt9loJR+Rdte9QZ/0OidzF5tBeT8bPWCAkdFS
	 kEVXGCo+HWQCKwgzl//iSF0TnGei1XJykkYyi+Lx8W8mdEqN8+es2h/YseOACTFvGq
	 8dYzX7gjncmxnThhw2Y18wf32qWIGlaXxnV/vfbkGURdST2h8mCh4cUTyGGE6sKL0Z
	 9PCM96TXj6Wmg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] lsm: put the copy up creds when an LSM hook fails
Date: Tue,  8 Dec 2026 14:38:05 -0500
Message-ID: <20261208193748.3574718-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120827-unstuffed-wistful-30ec@gregkh>
References: <2026120827-unstuffed-wistful-30ec@gregkh>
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
[ sashal: Retained the explicit default return value of 0 required by call_int_hook() in security_inode_copy_up(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/security.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/security/security.c b/security/security.c
index 517bd61269456..7c17766c79d26 100644
--- a/security/security.c
+++ b/security/security.c
@@ -2532,18 +2532,26 @@ void security_inode_getsecid(struct inode *inode, u32 *secid)
 /**
  * security_inode_copy_up() - Create new creds for an overlayfs copy-up op
  * @src: union dentry of copy-up file
- * @new: newly created creds
+ * @new: newly created creds, must point to NULL on entry
  *
  * A file is about to be copied up from lower layer to upper layer of overlay
  * filesystem. Security module can prepare a set of new creds and modify as
  * need be and return new creds. Caller will switch to new creds temporarily to
  * create new file and release newly allocated creds.
  *
- * Return: Returns 0 on success or a negative error code on error.
+ * Return: Returns 0 on success or a negative error code on error, in which
+ *         case @new is left pointing to NULL.
  */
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

