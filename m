Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752512;
	b=e4lIQsHkAly11TyrOCqYezxmzbzoiECBFidI8tzw9IKowT49R4QrIp64ai2NU681ZqPu
	 2XXdJcxQlLr4kDsEOe03pYjjA16J7lohT2vKS8xRqmTidQEoRoOhR6acC9vdLbWL/mcmM
	 fhPU5ypuzh1UbDXwXmygmySq1sHJ+jcaczs9jzL+HPp5AP5o3bzRF/D+0bf3l1SNHMFvF
	 tgdv5PpOAzzRX5lB13o8g0QoAXhtkW3fsezc99rslqhfD7tZpbg3LHUWB7Xf363egYhTb
	 /BIcJ/yycffDoZ6EswXHIsUDoNRPoxhn6jhp+hLJiY856WJI8nmvx+dynUxN2jzxbGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1BQEdT6DeTHYTypV7Wk91d2gJRKIS1VybEadUQ6n4bs=;
	b=wC4me+SAENfj/oWLRTtljLlVrr3Nx7tK6nZ2gTP+2urpGIs4tCrGSU18bgBuCzSfzDQK
	 bK8iNgGDImkmPa4kAMijXUCLubcYJnNTm07wd0+adpAJiahQbrv+rZ7f/eDOWA8Glsv3K
	 oDmZFw+gXu0OfqCOqZ4UoxcjEZKglXSlD7CZJ4lHgXvpmaZTImqFKa413quAdaeS01hFX
	 dWlp55pOVdKDAcRJYI4HXZ3o7pseIK0z0guTq2MCjALBZKvS6QVdU+gXroHaMobS066qh
	 RwyLhyH+YiJv+vY9LRInOhCzy4PkEGlb0DSLsOO/i6ucJGal1PwqtDL/DoVUi0R8O0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oposWWTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BDF606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oposWWTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7A71F00936;
	Tue,  8 Dec 2026 17:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752512;
	bh=1BQEdT6DeTHYTypV7Wk91d2gJRKIS1VybEadUQ6n4bs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oposWWTV8o+DoQZ10PiXGy9ussh3B7prFPP9wIASTZsLoWUGllZKATJzimEJnQz36
	 xkCGxwwVS8lSEW9Cm1Kj58NWbUpqXbgktq5iBSN/huIzoUioZVrvB0NAvxE+hPdntq
	 6DNCbIUYEIRCJuQDNjG3KmBJITeAWJ/gF1KhDR5jFnjSYsPpUA+PYWdzGrdbHoY4gD
	 w/IOQmp/z4s48T2YrxmNYfHIyFEBauq6Y14BGec4ZuyNRX16bl3ogtEOxtRd/Ef0Bq
	 lfKzjFtHjjvfeyS+AIeE7dLflN1hFgZw+gu+JPyOvfwXr6FHMdrXQMgaGvlt/6GEd4
	 VyGz2DBwWqPlQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Aleksa Sarai <cyphar@cyphar.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] namespace: allow bind mounts of ephemeral procfs files again
Date: Tue,  8 Dec 2026 12:55:10 -0500
Message-ID: <20261208175441.3065535-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120751-thesaurus-mashed-0e98@gregkh>
References: <2026120751-thesaurus-mashed-0e98@gregkh>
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
[ sashal: Replaced mount_goes_beneath() with the existing beneath flag in attach_recursive_mnt() and a lookup under mount_lock in propagate_one(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/dcache.c    |  4 +---
 fs/namespace.c |  9 +++++++++
 fs/pnode.c     | 15 +++++++++++++--
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 818a9cb8f016d..2d828cb3d13d1 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1517,8 +1517,6 @@ EXPORT_SYMBOL(path_has_submounts);
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock and d_lock on dentry and ancestors.
- * Likewise for dont_mount() which marks a dentry that is being removed
- * under d_lock.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1535,7 +1533,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
diff --git a/fs/namespace.c b/fs/namespace.c
index 7d96beb50e835..183655898678d 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2353,6 +2353,15 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 	if (IS_ERR(smp))
 		return PTR_ERR(smp);
 
+	/*
+	 * Don't mount on top of a root that dont_mount() was called on. It's
+	 * a mountpoint now so a later detach_mounts() will find it.
+	 */
+	if (beneath && cant_mount(smp->m_dentry)) {
+		err = -ENOENT;
+		goto out;
+	}
+
 	/* Is there space to add these mounts to the mount namespace? */
 	if (!moving) {
 		err = count_mounts(ns, source_mnt);
diff --git a/fs/pnode.c b/fs/pnode.c
index daf19052d60f9..0a0f78bf53973 100644
--- a/fs/pnode.c
+++ b/fs/pnode.c
@@ -224,7 +224,7 @@ static inline bool peers(const struct mount *m1, const struct mount *m2)
 static int propagate_one(struct mount *m, struct mountpoint *dest_mp)
 {
 	struct mount *child;
-	int type;
+	int type, err;
 	/* skip ones added by this propagate_mnt() */
 	if (IS_MNT_NEW(m))
 		return 0;
@@ -268,7 +268,18 @@ static int propagate_one(struct mount *m, struct mountpoint *dest_mp)
 	last_dest = m;
 	last_source = child;
 	hlist_add_head(&child->mnt_hash, list);
-	return count_mounts(m->mnt_ns, child);
+	err = count_mounts(m->mnt_ns, child);
+	if (!err && cant_mount(child->mnt.mnt_root)) {
+		struct mount *q;
+
+		read_seqlock_excl(&mount_lock);
+		q = __lookup_mnt(&m->mnt, dest_mp->m_dentry);
+		/* A moved source is gone from there by then. */
+		if (q && q != first_source)
+			err = -ENOENT;
+		read_sequnlock_excl(&mount_lock);
+	}
+	return err;
 }
 
 /*
-- 
2.53.0

