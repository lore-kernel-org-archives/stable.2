Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755782;
	b=AoWqNakNU67Dw2p0gygKG2ll2aGQu1Q4SiuUmzqFzyBnj+MEPS0uR7ZUCxMDd978x5t6
	 fBgCWSKnwPqJ6xJNHo3A7hVBC96KoDqSzcNIHMCaG/faLGLJeVcZMGXPX5ZypN20TDsPY
	 w0Ra/HUgEJk6hFXfho8jmJpumvaPcwqZu54r1sfY11A7q83llQ3rFcB9bz1LshqQwkjtV
	 Ju2fGKcL8AcYJae/hcv7ASEuvD4PMDGPzF4G0V0SsR5WiulQu9dAA2MdPafa/byu3/efy
	 0/TzC6NXoIHLocnjgUDp5n3jVqHMB0KGzPQ6QhOABv5VQToUkOR/rUJUzzDw16KSNog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PibhIDcRCA78N+YgtEu3982kWbTNG+1eGcD91MPps6Q=;
	b=g8EfWMuLjoP43Kd6PtHg6YvufvUm0j9OQq1f+wCMQ4pN+JbUWZl5iB+pQiC24gyFsmKf
	 OhkfFEhKtaF1rFi8ZyQq9V7mIgCAD4sPNWRfoQZmKQ/aA2UzDF52XHGEABPI97ptrCV05
	 grFI0WdytLS7M8+lsSYqd1JsQZvZpMwWB3hcEu4iq2rwAarKis75JrZQGGAua06Znl3ul
	 U0MECJRdZZdB5MHGgXsqqNBTiFjdBlk2oDMcz5PN7ayICetLA1GalLbYWJ3yU1zUC5wqk
	 wkYaPq1fCKTP8m7vGm/82SOish8rR4vXs9nmMkzXPVmzhH/35qVYeZ4pZ07b7e7QI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzP3IQfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3627606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzP3IQfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B721F0092B;
	Tue,  8 Dec 2026 18:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755781;
	bh=PibhIDcRCA78N+YgtEu3982kWbTNG+1eGcD91MPps6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FzP3IQfWa51SRKv+WfCkXPH+LA80lopW/nwXZvv6dxnKAPgpSJj7vUo3YEKN3zXPL
	 Gx5xVBCN/8yT03mTinGXLR6sj2ZflU4JBTmzNFq1nqnRrHXb6gsMiU/u/4j8ZJA+CE
	 uK3BpwwCsqTI+NeXIyuhwSJ2r1T1FhMCqU6ro7F3Tx8ELsbRWHyuNiYRsoWuKhxj1p
	 ug/KRU19gIzfdK2+CLr9gNpPLNCBsDLQx+ZMLyy0jgn/Ja8zKA0nO9FjBzBL9YevBC
	 kF7pSQ7h0XlsW5xX5f+TS3+KXaMoAVQJYI8XyH0exNcEZgAOalbGfvA9qGVF8hkNuF
	 5OloSNTUduYEg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Aleksa Sarai <cyphar@cyphar.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] namespace: allow bind mounts of ephemeral procfs files again
Date: Tue,  8 Dec 2026 13:49:39 -0500
Message-ID: <20261208184913.3270851-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120752-ferment-blunderer-6d00@gregkh>
References: <2026120752-ferment-blunderer-6d00@gregkh>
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

[ Upstream commit aad0a8ec0312234fb5d52598399c5cb7a2ad1a3b ]

Commit 75f4197f1e11 ("dcache: don't put a mountpoint on a dentry that's
being removed") made d_set_mounted() refuse dentries that dont_mount()
was called on. I overlooked that procfs calls dont_mount() on the files
in /proc/<pid>/{fd,fdinfo,map_files} and below /proc/<pid>/net when it
creates them and that attach_recursive_mnt() makes a mountpoint out of
the root of every source in case it goes beneath a mount. So
bind-mounting one of these files fails with ENOENT now. libpathrs does
that in its tests, e.g., by bind-mounting /proc/1/fd/0 over
/proc/self/exe.

Nothing may be mounted on top of these files but they can be the source
of a mount. So drop the check from d_set_mounted() again and refuse such
a root only if the source or one of its copies would go beneath a mount
that is already there. attach_recursive_mnt() checks the source and
propagate_mnt() checks each copy right after making it. The root is a
mountpoint by then so either we see the flag or detach_mounts() finds
the mount, same as before.

Fixes: 75f4197f1e11 ("dcache: don't put a mountpoint on a dentry that's being removed")
Cc: stable@vger.kernel.org
Reported-by: Aleksa Sarai <cyphar@cyphar.com>
Link: https://patch.msgid.link/20261126-work-mount-cant_mount-v1-1-781d911a32e1@kernel.org
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Moved the cant_mount() check from d_set_mounted() to propagate_one() because bind mounts reserve a mountpoint on the source root. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/dcache.c |  4 +---
 fs/pnode.c  | 17 ++++++++++++++---
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 111ada96c33b0..ea37743bfe9d5 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1514,8 +1514,6 @@ EXPORT_SYMBOL(path_has_submounts);
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock and d_lock on dentry and ancestors.
- * Likewise for dont_mount() which marks a dentry that is being removed
- * under d_lock.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1532,7 +1530,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
diff --git a/fs/pnode.c b/fs/pnode.c
index 468e4e65a615d..f4b6508a802cd 100644
--- a/fs/pnode.c
+++ b/fs/pnode.c
@@ -224,8 +224,8 @@ static inline bool peers(struct mount *m1, struct mount *m2)
 
 static int propagate_one(struct mount *m)
 {
-	struct mount *child;
-	int type;
+	struct mount *child, *q;
+	int type, err;
 	/* skip ones added by this propagate_mnt() */
 	if (IS_MNT_NEW(m))
 		return 0;
@@ -269,7 +269,18 @@ static int propagate_one(struct mount *m)
 	last_dest = m;
 	last_source = child;
 	hlist_add_head(&child->mnt_hash, list);
-	return count_mounts(m->mnt_ns, child);
+	err = count_mounts(m->mnt_ns, child);
+	if (err || !cant_mount(child->mnt.mnt_root))
+		return err;
+
+	/* What is already there would end up on this root. */
+	read_seqlock_excl(&mount_lock);
+	q = __lookup_mnt(&m->mnt, mp->m_dentry);
+	/* A moved first_source is gone from there by then. */
+	if (q && q != first_source)
+		err = -ENOENT;
+	read_sequnlock_excl(&mount_lock);
+	return err;
 }
 
 /*
-- 
2.53.0

