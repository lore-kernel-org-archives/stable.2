Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706608;
	b=0xZ/lC1wxRls6ldiBUnoh56Oqs7Wr2czVuYabem39yn8mJDGViAOdw2uZgVxFr1y2zqb
	 4Z7oCR0GTszo2sFf2QsWDQDdKRfn/y63j5eRK5pNqppYoIOrUNpPov3wGcIjH/RGTrIbe
	 Q+38Nx+pbOyLfbLasXztF8Oqp1bdPosowhxSDQ/FdrMQTj7bGqX3CPJ78509SzlbRQ7pZ
	 2pFvEDohvxL6N9JkGxz+Wgtw26hYj5FP/c2q4MCVKQJw1Yxb6HN6h5oTsE8UwuxbgO7i+
	 qksrCI5o1ZI5cZYI3PxRhy6jDXm6S/HuOTw69VuRwt4eHY5h3CNOFcsvJpLQIBXFUzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KjDHAJ6uPbyyLzAyy8O8xNdRVNOKzLffsAvOLvmpB+E=;
	b=n7UfH7U5BJzQe9Uz5XAOOsQtgVFZ7ZqHNDjq56UTZIKIB+eBhCgIBJelDAQTnhFxOrHw
	 DCNL3sBPDcCDfA1ORel+lWxVogARJ7A9ytMbikgaD0/xmS6yOFdoKSFwjsmur7t3LUMYd
	 uyVCMOk+O4W9Rjxvb+QfL2dFcZjmpOj/mgj1/rW3cj+U7dAprqXMBnZAeNO6Aiz4AH4yT
	 X/YxFQG+ttnxnurCC4lgLRxTCxAiJlvCmz9LTbhSzbNdjIp8gG2m5KM/sz5gNC/OpRttT
	 zi5dL0Qt5l67qObi7MRrrPn3+3b5Pbk8TKuic6ePv6VAoFnW/4HFaxnQ5cGX2j6uNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blPdFyNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A69F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blPdFyNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3ED1F000D9;
	Sat, 19 Dec 2026 18:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797706608;
	bh=KjDHAJ6uPbyyLzAyy8O8xNdRVNOKzLffsAvOLvmpB+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=blPdFyNlDbOV1CuGJYWn60e9+LFLfvAkq3Eilsrj/Rg85iSnC1oqTArU3yZMcj2yg
	 sMLX3n4hVcnfQ4i9rJyQHg1v2ncQj1tHfguRApzsX1TUHzH8Jp7s7ZI4z8akJIV3m6
	 FTjBtzgpOn5BrkABUjUQogRLnfxp9UiGsrYkbZNR01noDUz128V8aUlRFVk8srTY7o
	 117I5PXNKMqsfR6CBky4QQvw4WKo5Mkst7SuFdBRo2Pg0CrZQ2YAcYxDfA3im8pPTI
	 JJn2+owrFe1bTZ9UUUaEsa/tGpW5BkjnjKcl0QsyCay0PIy/mlwmuXe79H/6AbmVM7
	 qyelCmB93OwcA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] ovl: compare lower idmaps by their mappings
Date: Sat, 19 Dec 2026 13:56:46 -0500
Message-ID: <20261219185622.1279905-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121945-bartender-washbasin-9800@gregkh>
References: <2026121945-bartender-washbasin-9800@gregkh>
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
[ sashal: Adjusted context to preserve the existing non-const mount ID mapping interfaces. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/mnt_idmapping.c            | 37 +++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |  2 +-
 include/linux/mnt_idmapping.h |  1 +
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index cb61fbdb52e90..63f4a5dd7c77f 100644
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
index 475c596e14720..bb641fcac2ec8 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1140,7 +1140,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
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

