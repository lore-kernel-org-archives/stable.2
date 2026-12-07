Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649484;
	b=rkPCGWNUuUJRMhXiwsHhfRRHl30OXimZ6Y7CZHsE8cOZcCxEt9k0pvssSalW54rMAwFP
	 8n8VQPHxAqZAJa02kSPAUbAZ6QY+7Yii7h+oWDNX/npx/Eww3NMJS3afGnS6IGJQqvV5f
	 Kq5MThHEbxDxvMBJn4cesy+MLb2220KLPYChX79/Pc/wf/RKeJRh3vF224kst1CeWgOxX
	 xMMxStNpB6J9jUC7jF2S6zRPMf/hDLYE2hUYSntL7z6UunY0WeFvPwTDXCBnn/suh4qlq
	 IJn+5PFw7FysVo5hBCz59hp6YVryaWNrGv3DnJR0P6uejvlrvl/QB5fMEh8S8ed329w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649484;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=G2dvRVjtMlUQlkVtLZ9vU1CYiAceutg7g2XZ3ElDR8I=;
	b=moTMvbtKL3cvKE26TV37coTr41va6isIhgaZmUKu34rjA3f+YGpFy562dA1iXRz/Bc6V
	 DkoPcZRcOAepEwx7amrP2zArwxp4mvAYcQX8qKk8CinzldtTbIK9rn7q3TF7WjAWutIp9
	 6nSFg673eCzz15CsPrGXC4LYoocSQjlmtgZGWn4Vw8JI+AT3Yzk9Z7GGWCSIk8Dw7to5W
	 6pflEREJWjwtU7opwjMxcYmQ9bKH5CdJboJJan/CA7goRt3NqK4Gjfyr11h/1q7LnMvzf
	 kA67n/n6x9PgQX+hd6gfUWw8xwq86nSKXgsM3qctuqwSnzBAXTP4YOQwqkBQmh+kk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AYaLgk/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3133B606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AYaLgk/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1D31F00936;
	Mon,  7 Dec 2026 13:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649484;
	bh=G2dvRVjtMlUQlkVtLZ9vU1CYiAceutg7g2XZ3ElDR8I=;
	h=Subject:To:Cc:From:Date;
	b=AYaLgk/gxecD8hSNnb/UQPFWtzYb54KAKaiaeZtPrAVLQz7oa63SReNAJMJERoPd0
	 XtlG9nVyf/1h12hZjktBSrG5QFWjdXP849e/UzXp0YVUInzdRo+OHxGJdweVjRL0QS
	 Hvb4RqAb+MZOfKuhVrA5ZZ87RL71ig/rWPULFyME=
Subject: FAILED: patch "[PATCH] namespace: allow bind mounts of ephemeral procfs files again" failed to apply to 6.1-stable tree
To: brauner@kernel.org,alex@amutable.com,cyphar@cyphar.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:17:52 +0900
Message-ID: <2026120752-ferment-blunderer-6d00@gregkh>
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
git cherry-pick -x aad0a8ec0312234fb5d52598399c5cb7a2ad1a3b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120752-ferment-blunderer-6d00@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From aad0a8ec0312234fb5d52598399c5cb7a2ad1a3b Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 26 Nov 2026 12:40:33 +0100
Subject: [PATCH] namespace: allow bind mounts of ephemeral procfs files again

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

diff --git a/fs/dcache.c b/fs/dcache.c
index ba17f49f8a63..b734ce65e637 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1628,8 +1628,7 @@ static __cacheline_aligned_in_smp DEFINE_SEQLOCK(d_set_mounted_lock);
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock, d_set_mounted_lock and d_lock on dentry
- * and ancestors.  Likewise for dont_mount() which marks a dentry that
- * is being removed under d_lock.
+ * and ancestors.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1647,7 +1646,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
diff --git a/fs/namespace.c b/fs/namespace.c
index 7df79a3bcefb..229b9be6d610 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2567,6 +2567,21 @@ int count_mounts(struct mnt_namespace *ns, struct mount *mnt)
 	return 0;
 }
 
+/*
+ * Would @source_mnt or a copy of it go beneath a mount that is already at
+ * @mp on @parent? Call under namespace_sem, without mount_lock.
+ */
+bool mount_goes_beneath(struct mount *parent, struct mountpoint *mp,
+			struct mount *source_mnt)
+{
+	struct mount *q;
+
+	guard(mount_locked_reader)();
+	q = __lookup_mnt(&parent->mnt, mp->m_dentry);
+	/* a moved @source_mnt is gone from there by then */
+	return q && q != source_mnt;
+}
+
 enum mnt_tree_flags_t {
 	MNT_TREE_BENEATH = BIT(0),
 	MNT_TREE_PROPAGATION = BIT(1),
@@ -2683,6 +2698,16 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 	if (err)
 		return err;
 
+	/*
+	 * Don't mount on top of a root that dont_mount() was called on. It's
+	 * a mountpoint now so a later detach_mounts() will find it.
+	 */
+	if (cant_mount(root.mp->m_dentry) &&
+	    mount_goes_beneath(dest_mnt, dest_mp, source_mnt)) {
+		err = -ENOENT;
+		goto out;
+	}
+
 	/* Is there space to add these mounts to the mount namespace? */
 	if (!moving) {
 		err = count_mounts(ns, source_mnt);
diff --git a/fs/pnode.c b/fs/pnode.c
index 5f07fa14099b..4514e7531197 100644
--- a/fs/pnode.c
+++ b/fs/pnode.c
@@ -351,6 +351,12 @@ int propagate_mnt(struct mount *dest_mnt, struct mountpoint *dest_mp,
 			err = count_mounts(n->mnt_ns, this);
 			if (err)
 				break;
+			/* what is already there would end up on this root */
+			if (cant_mount(topmost_overmount(this)->mnt.mnt_root) &&
+			    mount_goes_beneath(n, dest_mp, source_mnt)) {
+				err = -ENOENT;
+				break;
+			}
 			type = CL_MAKE_SHARED;
 		} while ((n = next_peer(n)) != m);
 	}
diff --git a/fs/pnode.h b/fs/pnode.h
index b029db225f33..0fb217c48f17 100644
--- a/fs/pnode.h
+++ b/fs/pnode.h
@@ -59,6 +59,8 @@ struct mount *copy_tree(struct mount *, struct dentry *, int);
 bool is_path_reachable(struct mount *, struct dentry *,
 			 const struct path *root);
 int count_mounts(struct mnt_namespace *ns, struct mount *mnt);
+bool mount_goes_beneath(struct mount *parent, struct mountpoint *mp,
+			struct mount *source_mnt);
 bool propagation_would_overmount(const struct mount *from,
 				 const struct mount *to,
 				 const struct mountpoint *mp);

