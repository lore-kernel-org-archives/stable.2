Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757268;
	b=uh8dns9i7kEBcLyZEdZXEzCH2i6/aJBz6vZNKlPE46ZBLuwKaXCcSwR8kTVH1kQRnkql
	 7dBzyQaJRkG5aicbvJ9TxDyInVnC+Lc8H7Mv9rk+DlTDmrLd099t0k6oKDIRhr8QDVlQf
	 Chaa/prpHYbtFWVws4pivmxuRHH43udtHSGKYX5mNRPkNylnCM3YTbgfgBu9wDLTVthzM
	 vgGd9FoGv0ceVJZ7qwX0OKcQxmfQbIHTp6+zllWS6KgLCxHfaFgV+WptnlcUzaXoQ7AEi
	 Xc+Uby4pKPAdb2ueDyCUshSBfc58HOwv6wLfR2j3+Vb9ymb6TxkxO2xd21CoDvYA7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z/jfm7XlXe1rir7fF5QiSD2q8MLZXM9aebDbq7CkMAU=;
	b=dpEIGuvdRTHRyUw7bFIRSCuGtkbx0TBzx4QZss7YTQWTi63eXtCi5bnIr/uX8l8//rwS
	 6sdZgU4r1xaIHsGp5eEsak3MP51fW/DaH8Sp/dZYz/UH2EpQdlskUVAL8m/y7zYPeMYiY
	 pEBNjlZB1nnENLtWObSfjFXfQdZHlYL3dJQhYxn0QM2Zb6FcezAgJHD45yImesMWURh0a
	 1Z/ejTY9M+Ig8Kz5csjnlOvN7l5BPwOTNievHU80eX6xYEBKITuG3eEKh+VyrVIHoCEfN
	 9V0E7Zm56rkBEuJRkOrX7yu15uJCqWyxwNVnsZFA54/fSmGITV/vEk3zcHiwa/9m7Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZwmqJOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414B4606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZwmqJOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB6E1F0092B;
	Tue,  8 Dec 2026 19:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757267;
	bh=Z/jfm7XlXe1rir7fF5QiSD2q8MLZXM9aebDbq7CkMAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nZwmqJODhyMCgqom/bJyE7k/qD6qw8mP2MLIfO8Wj07gUW9KpjwemIULBvJzf8B6S
	 yrN+2B2GZ7Yq+fzpU6B2z/6Xh25iHdY6lXyShQUqh+6eaRVCBnPqgcG727akloQ0k/
	 7gDBCr5W7cDLHQrFmGAHD4vA5VXi4BQXMw7NCax0/CcsYTFkHt+8SO1qT07oJwSREJ
	 wMTVrhVSNDA+BEQVswhdiEoOcWtA5t/QOG2s5Sx1mstJWhHFnyG9C/yq8xGCy14uli
	 1ARmjAttuLj7l55DtQq+svY8NTfzQJEr+2kl4rBf0cfj9phFvfX+DJ2dcA6qtiYeiP
	 NzGme1W47kB+Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Jeff Layton <jlayton@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] fs: reintroduce SB_I_MULTIROOT
Date: Tue,  8 Dec 2026 14:14:25 -0500
Message-ID: <20261208191358.3416769-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120837-argue-mom-aa62@gregkh>
References: <2026120837-argue-mom-aa62@gregkh>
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
[ sashal: Moved the SB_I_MULTIROOT definition from the dedicated superblock header to the general filesystem header. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/namei.c         | 4 ++--
 fs/nfs/super.c     | 2 ++
 include/linux/fs.h | 1 +
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 767a83566bdbe..5bca6bc93df92 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -665,8 +665,8 @@ static bool path_connected(struct vfsmount *mnt, struct dentry *dentry)
 {
 	struct super_block *sb = mnt->mnt_sb;
 
-	/* Bind mounts can have disconnected paths */
-	if (mnt->mnt_root == sb->s_root)
+	/* Bind mounts and multi-root filesystems can have disconnected paths */
+	if (!(sb->s_iflags & SB_I_MULTIROOT) && (mnt->mnt_root == sb->s_root))
 		return true;
 
 	return is_subdir(dentry, mnt->mnt_root);
diff --git a/fs/nfs/super.c b/fs/nfs/super.c
index 079393dc10956..42b1601657878 100644
--- a/fs/nfs/super.c
+++ b/fs/nfs/super.c
@@ -1339,6 +1339,8 @@ int nfs_get_tree_common(struct fs_context *fc)
 		error = nfs_get_cache_cookie(s, ctx);
 		if (error < 0)
 			goto error_splat_super;
+		if (!(server->flags & NFS_MOUNT_UNSHARED))
+			s->s_iflags |= SB_I_MULTIROOT;
 	}
 
 	error = nfs_get_root(s, fc);
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 57a9f2e1e23ca..ff99d710dd94f 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1283,6 +1283,7 @@ extern int send_sigurg(struct file *file);
 #define SB_I_RETIRED	0x00000800	/* superblock shouldn't be reused */
 #define SB_I_NOUMASK	0x00001000	/* VFS does not apply umask */
 #define SB_I_NOIDMAP	0x00002000	/* No idmapped mounts on this superblock */
+#define SB_I_MULTIROOT	0x00010000	/* Multiple roots to the dentry tree */
 
 /* Possible states of 'frozen' field */
 enum {
-- 
2.53.0

