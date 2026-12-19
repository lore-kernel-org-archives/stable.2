Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797710799;
	b=Q8U01yRPTPshKORJZszbbECZs9ec0I3GrvkmOpuwEehJoSTpOSt3MZ5gHTQ99Pcm1xMu
	 Aozp/qYH0tKry+9RuNAk1jZQqfvRWZO+jSTOaXNQGN5Tqk5DxaTagQV9UG/2/qryNqhja
	 1NORJkJkIytiyCyag5isB1sggAIL1VFOW9swMqDgrBUJb+auqvjls05DdI4yuokSXn9v5
	 2o84Cs80xXlVoxgr6ulnPrn8otpLHO7+GB2APrXKHnjkUGy9tBjvtTgrHMHzMgo/mt84L
	 HbyAZNBTRUKCvlxw1F0DveaLlF8koihwuFTKZhzd5qLTaEOzBSzjnCXKCmw/jWTBz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hUum/wFwzqReSMH4FLuxEG1vgKYnVtUarLriyyRoIhI=;
	b=b5Pgl5oRaQvTeU14FNGPgTjRfon58L/evrzpeaCI3eaaybNZqw7LdRePIn7+TyCMFD+D
	 yEtcgP6c2spy+awrM1P84baTVoa0DKgWJ5c82vLgDnkFzWlUFlnbGDKqXoCaDGIdoP7EL
	 Bm7i9K3BQ/YqGHmCYk1hAuSNKWMeeuH4O+nFbuNbcK4V+MfGzYepV9nv923Mly5FHZfwd
	 LdIzMBb2rN2dtUzjEGrTKFsLO48fHKOY0/HJ/CcYRDhX/Lmfjj+9mazjUDmA7dTVMVoWh
	 zHTXq6nWY3Q/v9dmy1QpwwGHP9SX40/wUUxtyn4al6bu+PnmHUviN/9bdLILJC0fWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRpaKU0N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD87E606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRpaKU0N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46D41F000D9;
	Sat, 19 Dec 2026 20:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710799;
	bh=hUum/wFwzqReSMH4FLuxEG1vgKYnVtUarLriyyRoIhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PRpaKU0Np+hP5418Sf9ZVW2Co4QjUoqBvTU5HJJdlkT521LXGX5UVdKzY7H+ygFnW
	 eQBNh1sD6s9AjSkqpvvJVzgJ74Q+g3qoBxlD48ISjG/aptifMzpbllbvVACajJgPjn
	 /yq0NNgb3VM3JMi/NYEY+IrxfnegONHEs7xz8JaUpZYXoN+l0+VdbfTG7luxiRACfb
	 OOWRhu631Waz14FlwsvuFA8W1zr9O36CWnXej9//Rin4aKS2kO9I0qM0uZVm0AesIm
	 pMBy3pQg6/iopV7kYYi6ONnwTDS3ZoiCN/s+93G/FIElN+jlptLm6tEjHabIHekxUj
	 d8VmYgP3L3Yfg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ovl: compare lower idmaps by their mappings
Date: Sat, 19 Dec 2026 15:06:37 -0500
Message-ID: <20261219200611.1745035-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121956-jaws-porcupine-493e@gregkh>
References: <2026121956-jaws-porcupine-493e@gregkh>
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
[ sashal: replaced the unavailable is_valid_mnt_idmap() helper with direct comparisons against nop_mnt_idmap and invalid_mnt_idmap ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/mnt_idmapping.c            | 38 +++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |  2 +-
 include/linux/mnt_idmapping.h |  1 +
 3 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index 7b1df8cc2821d..0cb1485b1a866 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -334,3 +334,41 @@ void mnt_idmap_put(struct mnt_idmap *idmap)
 		free_mnt_idmap(idmap);
 }
 EXPORT_SYMBOL_GPL(mnt_idmap_put);
+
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
+	if (a == &nop_mnt_idmap || a == &invalid_mnt_idmap ||
+	    b == &nop_mnt_idmap || b == &invalid_mnt_idmap)
+		return false;
+	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
+	       uid_gid_map_equal(&a->gid_map, &b->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 70f2a750ae3df..0aa4e010926eb 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1069,7 +1069,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index b1b219bc34224..89d274d1421fd 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -118,6 +118,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 struct mnt_idmap *mnt_idmap_get(struct mnt_idmap *idmap);
 void mnt_idmap_put(struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);
-- 
2.53.0

