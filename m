Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749746;
	b=v1rhGgDhYQySNYnfhXMGQQ9o0E6ym+PlOApRwbMzAMiR0lq8HwOaxQU42vAjoMStFjgi
	 SZpt/0vuN58racuqehUHprU0K/2QMAFUsWb81j9IzpGOplUJdAd0oirQsEiiPLblTtVHj
	 mokxEcIkqzCitxVsxsezj5k/d3b0tgYUr2+ywDhpPQ4txKeoKyqHS7xoEuwETGJ25gYo6
	 E9VaA534UG5B2wYGSF4WLvsgaH2eBnIa5Cgv42ncfb1o7YZV4Oa1+pvlJybI3kEawEFSz
	 tEAb4R/rWS3EEw1OPJRNry9l9VFyNMjYJzDYOVFQTpEIcVBvPe8MA+kJC4DRX1eCWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vDFfeSh5vmAMBn2YjFF2JyTHN1bLEU4dOvUO765znpg=;
	b=aap6HDhyd84OnBneeCf4bg0qdvQ404Zg5HuueXPI37SkvlqQUz+TMwN43m8BrdbNShJr
	 tEV1s9vXdSSrCQwVa0DECBzXSmEyZWiwiSAoLBezO4q82HN4oVCJCbygDtW2oTOXYHHpC
	 8yh5L+ELXtGF815JDL2MEj4bNNziWhkMpcDaUOs3tD83zlfNWZ5Z/+I/2rHxS0fTlUsqF
	 9l9IvzI6WXr7mCAU6kikPbEuWmCEk2FbFE3u4fgdSJwnbRyLujWx4im3WvVrLhCzdYWak
	 5GaBoPICmf0Z3vG7lSyJjVEbQ7CLvHDGMTmYZmKVznwE6+y4FMPoB1h2H8+fnmVqJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElmiLtyF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3D5606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElmiLtyF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F2C1F00A11;
	Tue,  8 Dec 2026 17:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749746;
	bh=vDFfeSh5vmAMBn2YjFF2JyTHN1bLEU4dOvUO765znpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ElmiLtyFCQPYDqEFWAzy8qARmgA+4B5iAoqxjCNqAiqoEAS4oo03zZWNh5wy8cR5t
	 iX6fsQiE0Fivpn8Rv6ANruhQSp/9JCXHV408lmxxp/ZzRGXNJPUeoteL57Vcs75dY1
	 /nyUo8coBPHY4cjYeeHFjQmj4OrdMSp3xCRSiO+0QckmhMquBJWLNosUNuF9gb+v6/
	 UBNGpaAIv/XDxsFTpeid7VRFyl/GDcJvtMUf2j61kZXpnnQ19I3/9T/y1Ldyw1NIv1
	 wVVjqYM/cIIztmY/ObcUoRd/DVBV5dFVOSdMOINh8QjZpAxbUmUYf2PqnuUQE8+Y59
	 Q6CeKgd56Wuqw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Aleksa Sarai <cyphar@cyphar.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] namespace: allow bind mounts of ephemeral procfs files again
Date: Tue,  8 Dec 2026 12:09:04 -0500
Message-ID: <20261208170812.2808071-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120750-mosaic-trial-aeb3@gregkh>
References: <2026120750-mosaic-trial-aeb3@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
[ sashal: Split the upstream helper’s mountability check between attach_recursive_mnt() for the source and propagate_one() for propagated copies. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/dcache.c    |  4 +---
 fs/namespace.c |  9 +++++++++
 fs/pnode.c     | 15 +++++++++++++--
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 55270ad327b48..34b2ee7db3014 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1390,8 +1390,6 @@ EXPORT_SYMBOL(path_has_submounts);
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock and d_lock on dentry and ancestors.
- * Likewise for dont_mount() which marks a dentry that is being removed
- * under d_lock.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1408,7 +1406,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
diff --git a/fs/namespace.c b/fs/namespace.c
index d188ad61f40ae..8c32774b1a556 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2527,6 +2527,15 @@ static int attach_recursive_mnt(struct mount *source_mnt,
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
index 425f566e52459..a7782e4a9541b 100644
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

