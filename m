Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692658;
	b=KZ01fyb2pyB6yhxa6gVhL38WTuiQiH5ks5DWJ2/syYtOOnwX6KacMxgK8I+QyrYavIkY
	 wlshtV7L4v9SPk3XN5s12kJtFhLsVLnhc0YFad4nIORmQdGCgtIgbidQ7qYKf9VhCcRvV
	 LoBiJGk5XDCPyB6JdOztbVdPCLo468rN3KPMD6YgKZcQnyJ+flNt/wmI8v7xLkF6Ylr8U
	 0VGSyCSChO6iMCSCgCJebrEW+2GV3ziQ6Tyt8V6aSaXhVcnPJDRQK+s0rX/0E9x+xCaMb
	 DMHjBHzzaLpu7Hi2Gyyu15XC8eRKxuC+oHvT1fTHTM1sFMt2cjxBuzq27yGlzd+9Ndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692658;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pKgC5nfnZ2rDrKFXAIFxSAFASbBnutdoK1CygefxDLk=;
	b=HcVTHUIva3k9z2QYJp2PHuCQOpKL8cG+FZfyNpje8DTqs/eMvGUb66Cs7ttZSDWlEp1M
	 zMxXPUVB0QCARxa+3Xz03lfSBVV/yTuOhrLS3L1qqvld2OdwyENkjVYfPbZUqyDGm51XU
	 DliYJMjUriMjgS27Pw9xLTKLqIpk9BaqnlnPSRKOiusu17FCH2H87BkMvaNlAg5dn7LyH
	 G2EfOk/taB4q3HCaSEbkdTXQEPpshICikpPcrwmpKA/ph7MLqFGLTJWQ/wdE0cctorhVo
	 j+24RY1x/th1jdJn/NfxaKX7/gnyRnEAES2Ao3pa5FqkwF2O+9W5IYGeiddQ9FOd6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cLQUMeXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA06606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cLQUMeXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2261F00936;
	Tue,  8 Dec 2026 01:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692658;
	bh=pKgC5nfnZ2rDrKFXAIFxSAFASbBnutdoK1CygefxDLk=;
	h=Subject:To:Cc:From:Date;
	b=cLQUMeXun+JqEy1IqDGcECq+FJZ4Ti1zGOCrjR3gY+t+fJ8CNWofMqSPL2tZGoq+5
	 8Tmbzc+FJI1tqOrgImZ6hMW7ZUfDeCsgHPx8/6xHKxuy92BfVVhe9fAv7KvGTH3697
	 qiaoIAp8upjPXmisKcmVdaObzKx4hYAPewwtFDo4=
Subject: FAILED: patch "[PATCH] fs: reintroduce SB_I_MULTIROOT" failed to apply to 6.18-stable tree
To: brauner@kernel.org,anna.schumaker@hammerspace.com,jlayton@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:17:35 +0900
Message-ID: <2026120835-magical-goofiness-65ee@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x a9f0be2c5cb901d6a3df1aa59f8fa21bd327c1c5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120835-magical-goofiness-65ee@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a9f0be2c5cb901d6a3df1aa59f8fa21bd327c1c5 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 18 Nov 2026 14:16:17 +0100
Subject: [PATCH] fs: reintroduce SB_I_MULTIROOT

On NFSv2 and NFSv3 ".." can walk out of a mount and out of a chroot as
well (again).

path_connected() makes ".." fail with ENOENT when the parent isn't
reachable from the root of the mount anymore. It was added in
commit 397d425dc26d ("vfs: Test for and handle paths that are
unreachable from their mnt_root") for directories that get renamed out
from under a bind mount. To avoid calling is_subdir() for every ".." it
takes a shortcut. If the root of the mount is the root of the superblock
every dentry is assumed to be reachable and the check is skipped.

That doesn't hold for nfs. By default the client shares a single
superblock between mounts of the same server filesystem, i.e. mounts
that report the same filesystem identifier and use the same mount
options. Those mounts can be of disjoint subtrees, e.g. two
subdirectories of one export. NFSv2 and NFSv3 provide no way to find
the common root of these trees so s_root is simply the root of whatever
subtree got mounted first. For that mount mnt_root == s_root and
path_connected() never calls is_subdir().

This was fixed in commit 95dd77580ccd ("fs: Teach path_connected to
handle nfs filesystems with multiple roots."). That added SB_I_MULTIROOT
which nfs raised on every superblock it might share, and
path_connected() stopped taking the shortcut for such superblocks.

When nfs was converted to the new mount api in commit f2aedb713c28
("NFS: Add fs_context support.") nfs_fs_mount_common() was rewritten
into nfs_get_tree_common() and the two lines raising SB_I_MULTIROOT got
lost on the way. The changelog doesn't mention it. Nothing else raised
the flag so from v5.6 onwards path_connected() took the shortcut for nfs
again.

Then commit 402dd2cf46b1 ("fs: remove the unused SB_I_MULTIROOT flag")
noticed that the flag was dead, named the fs_context conversion as the
commit that removed its last user, and removed the flag together with
the check in path_connected().

But the flag was only unused because the conversion had dropped it by
accident. Et voila, we're back in 2018. Mount two disjoint
subdirectories of the same export with vers=3 and without nosharecache:

    mount -t nfs -o vers=3 srv:/export/a /mnt/a
    mount -t nfs -o vers=3 srv:/export/b/sub /mnt/b

Both mounts share a superblock and s_root is the root of /mnt/a. A
process sits in /mnt/a/D1/D. Someone with write access to both trees
renames D into b/sub, either on the server, through another client or
through a mount of a common parent on the same client. For a rename on
the server it's enough that anyone looks up /mnt/b/D afterwards.
nfs_lookup() finds the cached directory inode and d_splice_alias()
moves the existing dentry under the root of /mnt/b.

Now ".." from the old working directory lands in /mnt/b which isn't
reachable from /mnt/a at all. That works from inside a chroot to /mnt/a
as well. And if the root of the export is mounted too and someone walks
down to b/sub through it then the root of /mnt/b gets spliced in below
it and ".." climbs all the way up to the root of the exported
filesystem.

This reproduces on v7.4-rc3 with a single ext4 filesystem exported by
knfsd and both subdirectories mounted over loopback. With this patch
applied ".." fails with ENOENT instead.

Only mounts whose root is s_root are affected, i.e. the subtree that got
mounted first and bind mounts of its root. Mounts with nosharecache get
their own superblock.

Reintroduce SB_I_MULTIROOT and raise it again in nfs_get_tree_common()
where nfs_fs_mount_common() used to raise it. Like before nfs raises it
on every superblock it may share, independent of the protocol version.
That means ".." on such superblocks always goes through is_subdir()
again.

Fixes: f2aedb713c28 ("NFS: Add fs_context support.")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118-work-nfs-multiroot-v1-1-66e4458b7d32@kernel.org
Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

diff --git a/fs/namei.c b/fs/namei.c
index 925aeb63bfa1..a08c93369f4f 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -822,8 +822,8 @@ static bool path_connected(struct vfsmount *mnt, struct dentry *dentry)
 {
 	struct super_block *sb = mnt->mnt_sb;
 
-	/* Bind mounts can have disconnected paths */
-	if (mnt->mnt_root == sb->s_root)
+	/* Bind mounts and multi-root filesystems can have disconnected paths */
+	if (!(sb->s_iflags & SB_I_MULTIROOT) && (mnt->mnt_root == sb->s_root))
 		return true;
 
 	return is_subdir(dentry, mnt->mnt_root);
diff --git a/fs/nfs/super.c b/fs/nfs/super.c
index 23292680adbd..99e883e7a489 100644
--- a/fs/nfs/super.c
+++ b/fs/nfs/super.c
@@ -1315,6 +1315,8 @@ int nfs_get_tree_common(struct fs_context *fc)
 		error = nfs_get_cache_cookie(s, ctx);
 		if (error < 0)
 			goto error_splat_super;
+		if (!(server->flags & NFS_MOUNT_UNSHARED))
+			s->s_iflags |= SB_I_MULTIROOT;
 	}
 
 	error = nfs_get_root(s, fc);
diff --git a/include/linux/fs/super_types.h b/include/linux/fs/super_types.h
index 6ce105fe8359..b09e8b208725 100644
--- a/include/linux/fs/super_types.h
+++ b/include/linux/fs/super_types.h
@@ -359,5 +359,6 @@ struct super_block {
 #define SB_I_NOIDMAP	0x00002000	/* No idmapped mounts on this superblock */
 #define SB_I_ALLOW_HSM	0x00004000	/* Allow HSM events on this superblock */
 #define SB_I_NO_DATA_INTEGRITY	0x00008000 /* fs cannot guarantee data persistence on sync */
+#define SB_I_MULTIROOT	0x00010000	/* Multiple roots to the dentry tree */
 
 #endif /* _LINUX_FS_SUPER_TYPES_H */

