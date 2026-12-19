Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686793;
	b=hT0iR8OkFpHVPM2g8GK/GCLJMAHYUA5C6/vUCPtoS9C7r9+2dNcAvWbUdvwsv1YgdZ8c
	 uNmg37yOo9uPA1EEVYEMNQrUX7qcaz8T16RPChB9pNqfJG9fwbfXl4L/Ku+zuA58buZVo
	 RY/EwTfDacSaUDq4DSa+I1AaMscvbG7+anJWjsI+hze2nieApAd/JmdQ1Q1YMREC117Ms
	 GoMw4igvsVcILOlbmwLtokm0jlhWyWDdTlyxuUQtARONwoX4mklJc9oz4bqjhHqaAgJyo
	 pw614Zp9/F4oNN8HigZuswBlEn02nR84CU+fEquN3j4UM7vrQ2xZDKOywpSILOdd3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686793;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wwZIqQ2numSCM7pv7uXMW8KEZPu4q/o2BSyu0jItFUU=;
	b=E+Ztz98HD8nABJzXYJTW2sRPsfnPOgQ6ODmfd3P0uFE5su0oeu0fH5oikc3Taw17+8kA
	 D0yQ1Zv1Wd6oaZ81ZG1zuz41pzj606PJGjk1fd4FddQlT9hfRucQP42pS21IGFmZRjeSJ
	 8Q3Jiu902cRYNmxpR+tMG5oLVfl7l/0+E/USr0BSaL+IIF8om0DG/4qukHmWOrMt++Kcr
	 aap1kuqdYsxz4sy+xofKCbUFcG9sjyCD/i/fTQUgjJsbjuFAC8+gL7b9l6J2CjBX0kyMo
	 w0z09LNCyYIoOv4qoqlkaSLrJMrmBAT8vsVurw9XbWBaHEFEoaDE5NZMJY5DTLrZjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pvKFfN5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E838606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pvKFfN5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABEF11F000D9;
	Sat, 19 Dec 2026 13:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686793;
	bh=wwZIqQ2numSCM7pv7uXMW8KEZPu4q/o2BSyu0jItFUU=;
	h=Subject:To:Cc:From:Date;
	b=pvKFfN5XwpHi8REbniGjieAubRczdca67XZ3tvbFgrEGju+8pJikb0y+t6qBITzy7
	 RLc0RZmQITXkFArTyJcLSgpRHn6yJqYJIvQmrSVkywW8Qe9XmwNfRVMYa/Dfm3I9bo
	 56FyllL9+La0AvO2LTA3lg5QuS63A/7R4CojeEHw=
Subject: FAILED: patch "[PATCH] ovl: check ownership before changing system.* xattrs" failed to apply to 6.6-stable tree
To: mason@kernel.org,amir73il@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:19:43 +0100
Message-ID: <2026121943-platinum-photo-ac2c@gregkh>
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
git cherry-pick -x 355f76d45b4bddf95e15aab6f2ea9a036450386c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121943-platinum-photo-ac2c@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

