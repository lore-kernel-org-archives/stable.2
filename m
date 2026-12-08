Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719420;
	b=F3/XKkDQxZHUyanCCzYoIsQmHKauW46484KVLGWwG83dm6/b9m8IZk1kLCyOgrgVXiTV
	 FAHgpMb95QKLCH+9R8n2BhXhx1wHa0xjrX9h5pmJke1hEtF0vpzgTh5Fj5pKIpqBJjpsM
	 fkixnrpWioy/h0WmKgcUMmEcTT/rWQXcnGHXB8NUndS2n7K0AJXAgqd9O4qQuLoS6ryYE
	 vrrvay4tsF2vkv6u8szeKpgaoE+YVaEza1jQouNS15+zm6jEbS+1Efqxwq59uS9x55EGX
	 c7gsTqRnKlCiXv58Imgz6kNzr0Ez4mBar3PsHAZ/FgKG0rptr+nNhI7Hk/ImG4Ppdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719420;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fitwo7w3iST9UKQ7Td4sMEX9A8DcanZoicY/hu1VCbA=;
	b=E3J45YTsCqxipdN/JCOKrxapYCcb/stI4OULMbNwSGHNeO/vo5sL8uQuU6GWtwf6P/Od
	 4rIg2e2h4wuWhtousM9xnl5vJsNoKQ287PKRVv9IE9TVkVmjEvtOqlnn/jsAPxyWd7TPW
	 QpPIAYS7OXwe7kJTwE5mgvv7VtTwJlmNeCSDPJ+ZGYVZPObHF/yofmOf+qYpNWCQoC7T6
	 sc5Ioz122FL+CJrElLqVD4CNmcoA7IB8ODfSHVFQXVCc+N087leoOvy4D9Ztw6w/WoPzZ
	 IMpQQeexuKZ1EyN/o/Jf5HHBZ3Jrg/WDQHc83NaQIj5rLYGt+piBtweJTUEBvE7o1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BS05gX+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78347606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BS05gX+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61E01F0092B;
	Tue,  8 Dec 2026 08:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796719420;
	bh=Fitwo7w3iST9UKQ7Td4sMEX9A8DcanZoicY/hu1VCbA=;
	h=Subject:To:Cc:From:Date;
	b=BS05gX+k/12urNL7vD7NmiTWqEgBjmcVbAvdQJvtef/Ts9bsJPpg6YkAinJtVzlSI
	 ZrCZQ43/YUpY4Qc1byyPxlOzF1dXC++tRg+kHyp3XcIGbqN69htxHkQ5T9dhiQhvn0
	 63/cqhdrH1Tpgx+giRtztFSATNiGvoXukSwGwYXU=
Subject: FAILED: patch "[PATCH] lsm: put the copy up creds when an LSM hook fails" failed to apply to 6.1-stable tree
To: mason@kernel.org,amir73il@gmail.com,paul@paul-moore.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 17:43:28 +0900
Message-ID: <2026120828-veto-playhouse-f002@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 1868b4bac64325bf0059bd141d0185c0de5469c7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120828-veto-playhouse-f002@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 1868b4bac64325bf0059bd141d0185c0de5469c7 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Fri, 20 Nov 2026 08:37:16 +0100
Subject: [PATCH] lsm: put the copy up creds when an LSM hook fails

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

diff --git a/security/security.c b/security/security.c
index f6583d507395..ad382afbff27 100644
--- a/security/security.c
+++ b/security/security.c
@@ -2314,18 +2314,26 @@ void security_inode_getlsmprop(struct inode *inode, struct lsm_prop *prop)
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
-	return call_int_hook(inode_copy_up, src, new);
+	int rc = call_int_hook(inode_copy_up, src, new);
+
+	/* An earlier LSM may have prepared creds before a later one failed */
+	if (unlikely(rc < 0) && *new) {
+		put_cred(*new);
+		*new = NULL;
+	}
+	return rc;
 }
 EXPORT_SYMBOL(security_inode_copy_up);
 

