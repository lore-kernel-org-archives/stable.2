Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692593;
	b=jtvXORiz5jw4dZJeiM/+oiCURqvWDu1VVFxoKfijLpHNU6eNQk7iPHc3SjreUXf44Yf1
	 3mDilpjTCPOh4FtZtWGy9syN17ECl8IYN3mH0YnUlWILtfDnEkloAZd4kB44rd678tyOf
	 3YcHogKsSUlc16aprtsUk5NhjqhYeypFIUecG/xqnPAtvj0JwE5o9p4RKbr3Q4/OK6/Yw
	 fqw0P0YTE/Hmx8C76CeCglTcYd/QZjO2YLFhzKAYGLkG2GXeqL+RfhG1581+uNgdgXV51
	 KXrKb7swn3Hvmn6W8EgqXTO0jbfNn3bAFZhepxS84jovUSg1TmRZmkXI4DYhrHrTnGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692593;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I5IdJVOyzCqlkOTjZ3Fmh0wvOdPBY4x4PGpVtDcyYKE=;
	b=nwzmKA/DK7BKuwzHShlRrLsuBNeAFCLDVwDnqBjTjZ6nlzAVxMVM0/4efI0TlM5ZvOg7
	 L76TveEsdUdQ0kCzLZGj6hYFuSeyhtH7HLQ8tPKhr+m2ehnImhpy7F8Er9DXBRwXIUp97
	 +qS4xO+tJ24T6Crb0s7t5DEsIJ5EnoqwktxSYt/o7uuK0IGqU/sysrcySDpj1+mVVbpw0
	 pX1/7dBrPwEZLx/CbqVZ/mSlP1dlaHt6UOWAZY+GHZlDIIM+1OqJuOLuBz7/eQ3+zakYS
	 eKOuUSMoCfB9P30pk3ocxUsKy0Zt0dP7QSn1SvhdbeVBnZ+PLJrchgnNlH68Zg3HHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvzWdAP4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8639606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvzWdAP4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC9C1F0092B;
	Tue,  8 Dec 2026 01:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692593;
	bh=I5IdJVOyzCqlkOTjZ3Fmh0wvOdPBY4x4PGpVtDcyYKE=;
	h=Subject:To:Cc:From:Date;
	b=uvzWdAP4v/kiNeIGxDNXefzSR5d6Bjd/+HwoUJz5KFd8ph/qFXwuLWsYTZgAfhvXu
	 eoPwxZk1J19FT4eCb8ZwzoJ+UkYUvC8ytQEJ6SUacNFbgt7Nrg6IisMelqTfufxf0m
	 Ff6o6G00nb0FsR70X4lbs6jH3qtV35md3utpx2vI=
Subject: FAILED: patch "[PATCH] fhandle: only warn about disconnected directories" failed to apply to 6.12-stable tree
To: brauner@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:16:30 +0900
Message-ID: <2026120830-showcase-conflict-c896@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 7d7a30aa59b5815446466dfaa61145dfc68e12e8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120830-showcase-conflict-c896@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7d7a30aa59b5815446466dfaa61145dfc68e12e8 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Sun, 22 Nov 2026 10:44:39 +0100
Subject: [PATCH] fhandle: only warn about disconnected directories

When I relaxed the permission checks for open_by_handle_at() in
commit 620c266f3949 ("fhandle: relax open_by_handle_at() permission
checks") I added a warning for when walking up from a decoded directory
ends neither at the root of the mount fd nor at the root of the
superblock. But a superblock can have more than one root. nfs shares a
superblock between mounts of disjoint subtrees of the same server
filesystem and each of them has its own root dentry. If the decoded
directory lives below one of the other roots the walk ends there and we
warn.

Mount two subdirectories of the same export with vers=3, encode a
directory below the second mount with name_to_handle_at() and decode it
from a new user and mount namespace with open_by_handle_at() and the
first mount as the mount fd:

  WARNING: fs/fhandle.c:260 at vfs_dentry_acceptable+0x2e3/0x4b0
  Call Trace:
   <TASK>
   exportfs_decode_fh_raw+0x1de/0x840
   do_handle_open+0x46e/0xb20
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

The handle is still refused because the directory isn't reachable from
the mount fd. But an unprivileged user can trigger the warning if the
directories involved belong to them, e.g. if their home directory is
one of the mounts.

nfs isn't the only filesystem with more than one root per superblock.
Every root that d_obtain_root() creates is IS_ROOT() without
DCACHE_DISCONNECTED. reconnect_path() stops there and so does our walk.
nilfs2 shares one superblock between the current tree and all read-only
snapshot mounts and the root of each snapshot comes from
d_obtain_root(). So decoding a directory handle from a snapshot with the
main mount as the mount fd warns the same way. ceph gives the snapdir of
a snapshotted directory whose head directory was unlinked a root from
d_obtain_root() too.

What the warning is supposed to catch is a walk that ends at a
disconnected dentry, i.e., exportfs_decode_fh_raw() handing us a
directory that reconnect_path() didn't connect. The root of the
superblock and every root from d_obtain_root() are fine. So only warn if
the walk ends at a dentry with DCACHE_DISCONNECTED.

Not warning for superblocks with SB_I_MULTIROOT would work for nfs but
nilfs2 and ceph would have to raise it as well and then path_connected()
would call is_subdir() for every ".." on them.

Fixes: 620c266f3949 ("fhandle: relax open_by_handle_at() permission checks")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

diff --git a/fs/fhandle.c b/fs/fhandle.c
index 32fcff14f88f..0af3f557eaf6 100644
--- a/fs/fhandle.c
+++ b/fs/fhandle.c
@@ -254,10 +254,11 @@ static int vfs_dentry_acceptable(void *context, struct dentry *dentry)
 	/*
 	 * exportfs_decode_fh_raw() does not call acceptable() callback with
 	 * a disconnected directory dentry, so we should have reached either
-	 * mount fd directory or sb root.
+	 * mount fd directory or a root that isn't disconnected. That's the sb
+	 * root or another root from d_obtain_root().
 	 */
 	if (ctx->fh_flags & EXPORT_FH_DIR_ONLY)
-		WARN_ON_ONCE(d != root && d != root->d_sb->s_root);
+		WARN_ON_ONCE(d != root && (d->d_flags & DCACHE_DISCONNECTED));
 	dput(d);
 	return retval;
 }

