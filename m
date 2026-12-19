Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708797;
	b=mnzUpg0oSFZAS4rONbMsBgRstD05TsPH4mDnvElVvAOmJhnkgoHJGJZxLIuR5UN9eSHl
	 K/kIvYTmH4o7TETgbePzz5qI5+dIHpBEFWHYr/VEwqANtCJjqdd/U+Jfn7FkWSwoSGzOV
	 JcePr2dL+MiSR/2GEECLSUSRgNDQ36WBHrwpJ/vMxjLqKowP9ct1fpkEtoHVje2fsAJiT
	 O1HzCEFOkiIZYLS++Qi6LXjbLBw107ar2PgLurF+dzQn+kHRwlfR+VKxnET6AU9+1M0sX
	 fMS0TfOsD+tOM92cMY/b/a8zlosqNsvkwVg4mmdkX3MEwWONBDhfOZfsDT5MbCF7pNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DULLOClVw2LVRwsbvcz6wHBqlQK0HqnqQRW0KlYCfSo=;
	b=aVrnS5v+ejCn8RnpRjR98Fb62NyEHQe2dm1OZ4TlHW2alCU2bWxnVkLXANL6WqT/dEDO
	 md5me92EqdZokndmFRE2nxgcwe87g7DDEPwkP7+UlxRLWYsWWjXUPtqLBqiqGoZ1p2xkv
	 zapcyIwMM04v1zMUpKYFVirixcQW3KE+t8VgNSnYCDkJAJpiT/PUIQv1duZfznKA3yAOR
	 i9a+saxLwnvfRUMS6Aqck5br+gU+PciXqN3BDaIMBbFsacRhp0oMUf7LmV0NymhEn+PGp
	 97JeNtTFU/5QCpeXOdghR+qpV1bATZbLn8SvuT+Te0TSE9+cOis1AHJFIZFwQElk8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CG26gP0a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8618606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CG26gP0a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFE9E1F000DA;
	Sat, 19 Dec 2026 19:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708796;
	bh=DULLOClVw2LVRwsbvcz6wHBqlQK0HqnqQRW0KlYCfSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CG26gP0aU3JPZBBMmT10sH/KhOviasppIIuugoY6RNq/zWeQEkumpA+1SHb1XGbbl
	 yrj4zY6OcaXwix06gg/JafiJSdF2daIeMleYd8/Jb0gIzfPSsgZ+2EqiKbQuqO5Y7N
	 aP631/Fx9Dj3+tcjkG6yT9i6uN+ew75DJOac5FrxMVhRzs636r7JOfaWCtO4nvPiVs
	 xwzSh4Pxn80N8ToQFMObTgBX/5fZA6AD2UG1yEyw3Mr9V//iT7cMB3UWiAemijUKse
	 ec91+PAKc3fqMbm1xyOVxVLAuzX18nRae/4pWvSqVrrkr/HoGIi1Neg4P/aIpxfyFY
	 HjQgmKh7c71gQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ovl: compare lower idmaps by their mappings
Date: Sat, 19 Dec 2026 14:33:14 -0500
Message-ID: <20261219193250.1494033-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121949-trimmer-junkyard-61eb@gregkh>
References: <2026121949-trimmer-junkyard-61eb@gregkh>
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

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit 2eaf29389c66ce87d08ddd3e23357e0809235a4f ]

With index=on or nfs_export=on, overlayfs fails the mount if two lower
layers on the same filesystem have different idmaps.  It compares the
idmap objects, but every mount_setattr(MOUNT_ATTR_IDMAP) call allocates
a new idmap object, even for the same user namespace.  Container
runtimes, such as podman with --userns=auto, idmap each lower layer
with its own mount_setattr() call, using the same user namespace, so
their mount now fails, although all the layers map the same ids.

Add mnt_idmap_equal(), which compares the uid and gid mappings of two
idmaps, and use it to compare the lower idmaps.

Fixes: 720f40c05b27 ("ovl: reject different lower idmaps on the same fs")
Closes: https://github.com/podman-container-tools/podman/issues/30442
Cc: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Link: https://patch.msgid.link/20261208100808.1221072-2-amir73il@gmail.com
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Giuseppe Scrivano <giuseppe@scrivano.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Adjusted context to match existing non-const mnt_idmap function signatures. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/mnt_idmapping.c            | 37 +++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |  2 +-
 include/linux/mnt_idmapping.h |  1 +
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index 3640230a4d43b..f872115528496 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -336,6 +336,43 @@ void mnt_idmap_put(struct mnt_idmap *idmap)
 }
 EXPORT_SYMBOL_GPL(mnt_idmap_put);
 
+static bool uid_gid_map_equal(const struct uid_gid_map *a,
+			      const struct uid_gid_map *b)
+{
+	u32 nr_extents = a->nr_extents;
+
+	if (nr_extents != b->nr_extents)
+		return false;
+	if (nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+		return !memcmp(a->extent, b->extent,
+			       nr_extents * sizeof(a->extent[0]));
+	return !memcmp(a->forward, b->forward,
+		       nr_extents * sizeof(a->forward[0]));
+}
+
+/**
+ * mnt_idmap_equal - check whether two idmappings map the same ids
+ * @a: the first idmapping
+ * @b: the second idmapping
+ *
+ * Each idmapped mount created by mount_setattr() gets its own copy of the
+ * idmapping, so two mounts idmapped with the same user namespace have
+ * different idmapping objects.  Compare the mappings themselves.
+ *
+ * Return: true if @a and @b map the same ids, false otherwise.
+ */
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b)
+{
+	if (a == b)
+		return true;
+	/* The nop and invalid idmappings have empty maps */
+	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
+		return false;
+	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
+	       uid_gid_map_equal(&a->gid_map, &b->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
+
 int statmount_mnt_idmap(struct mnt_idmap *idmap, struct seq_file *seq, bool uid_map)
 {
 	struct uid_gid_map *map, *map_up;
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 3e122805165b3..a27cccacbbedb 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1144,7 +1144,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index e71a6070a8f8c..47c18f9ace20f 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 struct mnt_idmap *mnt_idmap_get(struct mnt_idmap *idmap);
 void mnt_idmap_put(struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);
-- 
2.53.0

