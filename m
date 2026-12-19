Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713257;
	b=LQ9Ao+ghf+UYEt3f1xaZY/E94zm+wtE5csYMF+lQvy4PgJd3ck//a9GKfaGe6CNGnyAd
	 rG20gZiruzifmPjRgJhfcZQ0xxIYJhgL8VafWT09w82BznmwQuLKTpQnKSK9sTrfDPSBt
	 KAOEINZA5WGC/J5V+s8yOnwqUDRZFg4+wPABnFFVqTjSDGUkjYzehASxr1SYnfqt7iPgD
	 jSm0pOxFHz7YEIaWcHABNGqp0Zh8TrGjzuIFl507y3cDG5FgufTIlZ/43bv5yR3A/Sllw
	 ywFswSvEwHPp4tDZaHSIm8lgsDo+dwdUOXmSzsFbEqVvSntJ8OVbwjk84423XmP+ugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dV3SKBZ0irNBDVsQTP6dVVSLyhnkVVEAkXKqK9WEylk=;
	b=bM5dLyBKb3IDVK5T3Wcm+C8JAZqGHEoX56AqyJS217CO/sab1YwC3pOXw402FFcLNRry
	 C8ILWV39TThw8kilUN32mNg5yRbJIwBRlc8PMS3fcxMjivIRYzoWWpe81q6LN22MCqmwX
	 lQfgMlXjenTDePACsdP0hpiB7DHjzGLs8mYEgvo5W6FA5my+RN2OzUMRtzNW9WRl6Qg7L
	 Hw542+XJ2Cp5A0Xihg5JNrF2ITc3xDONebSkZeS/K3ySGCELYUbgvGk3FIfCwci73WNKq
	 TTQxR2YPLa7NhYF+IbuZQlyVeC+MnTHDcP37FqQk7FL9Aq8tdcsTu5p4IRtCkbgCT5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDuGx4R0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F06F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDuGx4R0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67141F000DA;
	Sat, 19 Dec 2026 20:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713256;
	bh=dV3SKBZ0irNBDVsQTP6dVVSLyhnkVVEAkXKqK9WEylk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PDuGx4R04vX0eKPBVSCI2H4hyOMIbltRoT6MLzaWDW4fYbY9aKv47XGjitGIKuvs6
	 nfPnc28adIU1ynr+HGqQ4F107ARDm2olReFL7dCX8hIappT7wdW+I5krxnrpFAZMuK
	 oeJCuxVTAtrPfN03yaXLzqrgoJg77UFIVW+Wy2c7skivBMg65uD1lSP3CB9KRTvN8I
	 wDFlIj/wsannaFvfxAxBzCp9viw/T1b1mxX6ym/Ktth7Y8UyNJ9xQfDssvYAFwccq/
	 f5ua/MwdpYuWiJmRm2T98epqgUop0vPIX+jbUqpsVFlfCIurDLfRuC4kh2TNg8TS6O
	 UC3j9KLakxacg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ovl: compare lower idmaps by their mappings
Date: Sat, 19 Dec 2026 15:47:34 -0500
Message-ID: <20261219204706.2008051-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121914-shadily-efficient-4ba0@gregkh>
References: <2026121914-shadily-efficient-4ba0@gregkh>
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
[ sashal: Adapted UID and GID mapping access to use idmap->owner instead of direct mnt_idmap fields. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/mnt_idmapping.c            | 41 +++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |  2 +-
 include/linux/mnt_idmapping.h |  2 ++
 3 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index 4905665c47d0d..65443901d114c 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -271,3 +271,44 @@ void mnt_idmap_put(struct mnt_idmap *idmap)
 		kfree(idmap);
 	}
 }
+
+static bool uid_gid_map_equal(const struct uid_gid_map *a,
+			      const struct uid_gid_map *b)
+{
+	u32 nr_extents = READ_ONCE(a->nr_extents);
+
+	/* Empty maps in different user namespaces can still diverge. */
+	if (!nr_extents || nr_extents != READ_ONCE(b->nr_extents))
+		return false;
+	/* Pairs with smp_wmb() in map_write(). */
+	smp_rmb();
+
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
+ * Separate mount_setattr() calls allocate different idmapping objects
+ * even for the same user namespace.  Compare the mappings themselves.
+ *
+ * Return: true if @a and @b map the same ids, false otherwise.
+ */
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b)
+{
+	if (a == b)
+		return true;
+	if (a == &nop_mnt_idmap || b == &nop_mnt_idmap)
+		return false;
+	if (a->owner == b->owner)
+		return true;
+	return uid_gid_map_equal(&a->owner->uid_map, &b->owner->uid_map) &&
+	       uid_gid_map_equal(&a->owner->gid_map, &b->owner->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 8f902ef3aadbe..f3d9ff423a13e 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1130,7 +1130,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 057c89867aa2f..10cb42f0baba6 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -115,6 +115,8 @@ static inline bool vfsgid_eq_kgid(vfsgid_t vfsgid, kgid_t kgid)
 
 int vfsgid_in_group_p(vfsgid_t vfsgid);
 
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
+
 vfsuid_t make_vfsuid(struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);
 
-- 
2.53.0

