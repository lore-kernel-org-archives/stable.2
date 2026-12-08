Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719412;
	b=UE9nKYnEWOBYcZCdgvg8AgkqvFhMu5CqiyyMMICuoz2xdF54hHk3StDEH//2BCHn/6oV
	 joUkis6FXNI/mx9ywjfAcMx/ZgXOn88BThfV2kkVvCWElgMkF1hn4a8x+5pt+y+bfzdJe
	 QIlCCIEA3bSckWr9f6/dp2Lwom+A1CjJyHQyf44yOwkVWxmgLKxVN49iy0yFr7brdsHBX
	 +xpwllghF9z9eJVgzDh8fQWQl+LGxIYGeg6eW4lMOQ1wQe9kMjedEe1Ni/4tJVjsXYC+e
	 A1O2+bp89OipRMyCthHg5L+2TK+e5Us0xfsEGfgyobJOFU80i6wWJajiprActjPjpbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719412;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=21+hYHhLxaJ0k3zaGLt8uVSAYmCaIo1xo4D6mcakDr4=;
	b=LFFYSIuyJs4bAnIEt31mYEmDkH2O4tK6YfcH8xlI35dMR/gIxFbfFo7+50xoJgzyVH/i
	 KMLVqd5PgsjuPR/k3XRxkJbPz4S9cHe/yDyg0rbWgkDa8e7UFKWKIBvvBjEYcBqMFkXOU
	 1IjATM6Iv0dKVW1x1W7F3xbMU7q2wNcR0ifYIi75wwnTePVQ9WY0L3qiubbE7qcPLz54o
	 fdsvD5ItS33PZVJrzzSZOu5O1PFLosEiDLNcezKHWch4pq8B9xMZ90mRBCKXUVl29hZd4
	 3j+yDTXgBrwVGapHJYelfGeX8OQb8og8Pn5MisXVX3oNEQs4UZK+DeQsT8XLUVtg1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EOVrMxTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82D4606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EOVrMxTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD381F00A07;
	Tue,  8 Dec 2026 08:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796719411;
	bh=21+hYHhLxaJ0k3zaGLt8uVSAYmCaIo1xo4D6mcakDr4=;
	h=Subject:To:Cc:From:Date;
	b=EOVrMxTCDU5U9VNw3KiQYr70VUIioBz5DG12Y/CcsLRvxF81rr4q/7QWb22mRAr4r
	 xnrFe3Bbych9s8XOKYAuZQwSfrl3Cw7zb51HX+uOdXwF4xflvxoTfstE7Xbsh0VG1t
	 EYxoAC+9RTCq4hEUQphzYQ0HHiU4fegWhrZIGa9A=
Subject: FAILED: patch "[PATCH] lsm: put the copy up creds when an LSM hook fails" failed to apply to 6.6-stable tree
To: mason@kernel.org,amir73il@gmail.com,paul@paul-moore.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 17:43:27 +0900
Message-ID: <2026120827-unstuffed-wistful-30ec@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 1868b4bac64325bf0059bd141d0185c0de5469c7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120827-unstuffed-wistful-30ec@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

