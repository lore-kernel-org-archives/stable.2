Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759822;
	b=ETFfb58q+MKFlW1hcLWC9hS3kr7oFOS5OckpqC0ZzPCSOze8bdReymnQA80LTrOU5TkD
	 m1551rzYnMpgvb+2+SvNHdFAX5TRb46bO1grFD47j0xTDetFqx33Ub+oJCJhDp3bGtApp
	 Tkp7vlF1gatKjdaQAliiEdHBT3p3+UpclNOQFyW1ZQ9BdvarYHaG5Airk92Un8JdjaJ/y
	 rrYIOeZZaYT4vX3QwQmt1MHyK6yZj+38g/j60TIOXvY15mGcuMfAsXB+pyHFOutUyR0NF
	 Q3PAHArvYmuwnc1tYGiHRc3dVuTvJ8yKi9z92cGXObpy9oo0xdGGLy/S/DcqnMPcGYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rCivt5kpAdh5MuJuFbJNJ+O0IHxw0RCvTudZrF32Viw=;
	b=jYFrLbd/cO4hmtuyBdrXwhoUNFevITTT1F85oVV2bLypJ8JFihGgNkmy2WCY6iiYBxOT
	 qEiW0xugvGa4t7klKSg+dLYw9d9MTgwGubnN85WG3aG/g/viWaQjtCigMI+eR65lkizoX
	 4k+FPLPoEIZSHjsr6gMRss24PK4DIXDGq1Ygst0CEdzeDsmX4lSmUuDuUOp97wuyc2snR
	 xUlN9WTyjq1u3m28Sd25NcO1uWWSh0WvUZTF4fZ9R9SV9JmrPldXH4j2HAaVczEite3Go
	 kVvBGOOIhnqzcRRsY+2WoPMn+w5qaWKrDii1lctHOqchQ3HsuxKX5bE9x9E5qKA3uSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SefweIth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF09C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SefweIth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D203D1F00A11;
	Tue,  8 Dec 2026 19:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759822;
	bh=rCivt5kpAdh5MuJuFbJNJ+O0IHxw0RCvTudZrF32Viw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SefweIthuFw9eSn2+beTh7ZFVBeSiMYx6EhQsNvxkMYbwZuCHGJh1BotX8V6QirFb
	 uS0dmgz2n4WnA78UGTm+lc2verZjpa2qP5oktSGGHty67v/+aOUj9ZK5Q27hPvazlr
	 P92+LGKoFXCgcXByR8+JmxBmLexGPUbTJTGG/Ar4x3LpaMO70Yik/bqX1Qnv52+CNt
	 8MAwEQv3I2gwulyasLPSsX0fi1pxFikDhrXN7QPUOvQfDWBmRjpeyQBEYeocfIUXhV
	 7xoqgW/aAMZAgBNsiUQm+k/sJBDWq8z0rZK/fDBWPvU4PRejojvdHBL4uiYLToTAt+
	 AGd0DlLcon4qQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Jeff Layton <jlayton@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] fs: reintroduce SB_I_MULTIROOT
Date: Tue,  8 Dec 2026 14:57:00 -0500
Message-ID: <20261208195623.3538611-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120839-aversion-renewable-dfdc@gregkh>
References: <2026120839-aversion-renewable-dfdc@gregkh>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit a9f0be2c5cb901d6a3df1aa59f8fa21bd327c1c5 ]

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
[ sashal: Defined SB_I_MULTIROOT in the general filesystem header alongside the existing superblock flags. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/namei.c         | 4 ++--
 fs/nfs/super.c     | 2 ++
 include/linux/fs.h | 1 +
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index bdca82064d3d5..28bf6cebd96c4 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -659,8 +659,8 @@ static bool path_connected(struct vfsmount *mnt, struct dentry *dentry)
 {
 	struct super_block *sb = mnt->mnt_sb;
 
-	/* Bind mounts can have disconnected paths */
-	if (mnt->mnt_root == sb->s_root)
+	/* Bind mounts and multi-root filesystems can have disconnected paths */
+	if (!(sb->s_iflags & SB_I_MULTIROOT) && (mnt->mnt_root == sb->s_root))
 		return true;
 
 	return is_subdir(dentry, mnt->mnt_root);
diff --git a/fs/nfs/super.c b/fs/nfs/super.c
index 5c14c30a84c0e..fca0d69347400 100644
--- a/fs/nfs/super.c
+++ b/fs/nfs/super.c
@@ -1313,6 +1313,8 @@ int nfs_get_tree_common(struct fs_context *fc)
 		error = nfs_get_cache_cookie(s, ctx);
 		if (error < 0)
 			goto error_splat_super;
+		if (!(server->flags & NFS_MOUNT_UNSHARED))
+			s->s_iflags |= SB_I_MULTIROOT;
 	}
 
 	error = nfs_get_root(s, fc);
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 9e8cc75adceef..6c1628b4aa9ae 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1170,6 +1170,7 @@ extern int send_sigurg(struct fown_struct *fown);
 #define SB_I_PERSB_BDI	0x00000200	/* has a per-sb bdi */
 #define SB_I_TS_EXPIRY_WARNED 0x00000400 /* warned about timestamp range expiry */
 #define SB_I_RETIRED	0x00000800	/* superblock shouldn't be reused */
+#define SB_I_MULTIROOT	0x00010000	/* Multiple roots to the dentry tree */
 
 /* Possible states of 'frozen' field */
 enum {
-- 
2.53.0

