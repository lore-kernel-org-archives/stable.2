Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686797;
	b=GQEFsVNA5Ahzxl0WjkmTKoBjX3w+T1KR3+T+VdQ8K6zReFd7GzyR479W183KfwKykb/g
	 6LIh2DTlma9IkR5c97oYb9PufZr6zEkLP4UOgcrHzmBgW2o122RjXqqlZVbWpoWz4haX+
	 PbKGmpguU5vvs0bD1qPyqdUFTr8lTqMncb4GWr+lw/FbdWBdVcsoTUhD9nW3yobPSUYYl
	 k/ju8ZQAU8b31NHzGily/5luD8Ygx1ofgsk9ajonxDlmxReqrEElOmnajfPkEaea5HbGJ
	 11sRmteTX3WVCme7aP4Lbfqt8+gvZ8OwsDOUDmR2piWAvDgcoUT2pUX3X2Hw8NTYwVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686797;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3Jd/8tHCeUPoUcAL2nuZLqg+/u0yl+PJxpFXt0+A2Hc=;
	b=Fba26EHKOWhUaIBx/9JhUVLoRz2gnpcWLca+mjy9cjr6ZzBCGvuj/sSODfL3jb8RgyP+
	 49mnsyUuNv7wxyltI+1m4YCmUchbaZB8sestAfZ/5FVDDy1pzIWpwzMOFbs7jnJBR8rMN
	 wtFu7CAqaA2hrw8e3fs64cKDpBeE1TcJonTd1WYhNgEkWDRrMC+nBXl3/b7J2hDWmjIbY
	 4wbxlf4YHd8yFYRRRQ0JF5xLc8IdUVTy1DJ4HRPlca/12D2yQnGOuEOaaLiUfhXvwmhVD
	 KdacsAjdGaycPJtZVQdjZgnixl3GyIMbjD3u5+ekb63acfTDZMRQjhxpN6Z7TMTyKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QUIfvMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3328D606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QUIfvMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EE71F000D9;
	Sat, 19 Dec 2026 13:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686797;
	bh=3Jd/8tHCeUPoUcAL2nuZLqg+/u0yl+PJxpFXt0+A2Hc=;
	h=Subject:To:Cc:From:Date;
	b=0QUIfvMG/L/I8ohyg636EQQt4pbPDbcLc783OLkRAppqRunxZ0tAGZNwLsALh3rlM
	 vnUoljhIf6p88JyhThN7mL7jlCMLrqrPQGGwnDwqfVsMjQ3GqoPH+GQu4+Ay4y88Zi
	 6fXopqt7H5Z65RSJULTM0KIMkFlv74fFz/r5vVQo=
Subject: FAILED: patch "[PATCH] ovl: check ownership before changing system.* xattrs" failed to apply to 6.1-stable tree
To: mason@kernel.org,amir73il@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:19:48 +0100
Message-ID: <2026121948-chest-crying-f5f4@gregkh>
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
git cherry-pick -x 355f76d45b4bddf95e15aab6f2ea9a036450386c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121948-chest-crying-f5f4@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 355f76d45b4bddf95e15aab6f2ea9a036450386c Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Thu, 19 Nov 2026 08:50:37 +0000
Subject: [PATCH] ovl: check ownership before changing system.* xattrs

A missing permission check for system.* xattrs can let a task copy up
files that it doesn't own, and change xattrs that the upper fs reserves
for the owner.

overlayfs works on the layers with the mounter's creds, so it has to
check the caller on the overlay inode first. But xattr_permission()
leaves system.* names to the filesystem, and only the POSIX ACLs get a
check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:

    vfs_setxattr()
      xattr_permission()                  0 for system.*
      ovl_other_xattr_set()
        ovl_xattr_set()
          ovl_copy_up()                   as the mounter
          ovl_do_setxattr()               as the mounter
            f2fs_xattr_advise_set()
              inode_owner_or_capable()    tests the mounter

The copy up stays even if the upper fs doesn't support the name.

The fix used here is to require the owner or CAP_FOWNER on the overlay
inode first, as ovl_set_acl() does.

Other tasks can no longer set or remove these xattrs on a fuse or NTFS
upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
EOVERFLOW, they now fail with EPERM.

Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in mounter's context")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>

diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index acc54f6138ef..8f3d3f51fbee 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 

