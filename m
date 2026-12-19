Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686818;
	b=FPLyDMlPWOXyTJcawvdCpv4DwLsPP46EaE+/f04k7616Dih4GHl25hcivmkPxQ2OfzI5
	 oT3geI0KKKxAzN04V3gOUW2kOxDcW7TT0PwfOAYHrpbTB+x5delhoE+FD011iKD2BU5EI
	 ICY7ayIzrYKxPDlHY1E7XBpuo8ugKYxM06k/N281FyFdXwSRGTrPcOLukrNQttX6YmBD/
	 fjaTxi0CzdLkoPp4mlqpypzXOpqA9wZ3EPJSHPpOeRgTFPeDo2X+euRgDZ8x2GuiH+5YD
	 vVdVN8YMY17f9ohz0uwE0CDruRgyQlIqWHlECCLLCA5HdQfgXuJtp9lTVamEvYsJCFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686818;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NHAxo4N6kHYZnSvyaCCdbWhRZ3FyfMCfmw7qfIpZa2o=;
	b=r9TqLTPj9bx9cDTNAC/B7lsNgX3vGY9ZX7I28HU3lswsygd5AyBAoIMM4WqxMt2RD5YC
	 dmHhbhdNRo+Kectp8kkUDM/MpCFnTbPxylmp8CHtQW5etjHivTlYoc355aCZT5OS1cm8N
	 RYItzwoVHrpAEVVdJIRI2yXAq4/NJq3trEMrf3v/NjwsPRKeMuxrI0crnf6RGNy1vbqu2
	 03YGZQ6kia9DAcQOmU50HL3lTSh0xkz66YYc0oNkbVJLQ8fKwxtCyMhDEI7yWOqUkof4m
	 8aZrXHBmACMCuZrS0P2cawPcxX0yGIialdC+1KAGvvsEoIywxrnfnk6Iaey9lZLtxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yQ0lDapQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1C2606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yQ0lDapQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A29F1F000D9;
	Sat, 19 Dec 2026 13:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686818;
	bh=NHAxo4N6kHYZnSvyaCCdbWhRZ3FyfMCfmw7qfIpZa2o=;
	h=Subject:To:Cc:From:Date;
	b=yQ0lDapQJFN8quycv3N0U7cphrGhWWx5lsvxvm7Ngx8mQNRzdM3ZuuIlrdU/neO6h
	 RDb/p5CKlFt+TR23flrzxkPMv02pZ6Fm9DOyMSZXXbDNIyRsEqYh4dGehnRhtQjyY4
	 4rLwSSdvuFrSNEFlzpUGVsMTuuu8jWveEFeV3rOg=
Subject: FAILED: patch "[PATCH] ovl: compare lower idmaps by their mappings" failed to apply to 6.18-stable tree
To: amir73il@gmail.com,Jeremy.Jean@oss.cyber.gouv.fr,alex@amutable.com,brauner@kernel.org,giuseppe@scrivano.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:20:49 +0100
Message-ID: <2026121949-trimmer-junkyard-61eb@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 2eaf29389c66ce87d08ddd3e23357e0809235a4f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121949-trimmer-junkyard-61eb@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2eaf29389c66ce87d08ddd3e23357e0809235a4f Mon Sep 17 00:00:00 2001
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 8 Dec 2026 11:08:06 +0100
Subject: [PATCH] ovl: compare lower idmaps by their mappings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index bed57094cef0..70c3ff74933f 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -340,6 +340,43 @@ void mnt_idmap_put(const struct mnt_idmap *idmap)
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
 int statmount_mnt_idmap(const struct mnt_idmap *idmap, struct seq_file *seq, bool uid_map)
 {
 	const struct uid_gid_map *map;
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 94e1d00ced48..4b13999c12ba 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1161,7 +1161,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 78eeef4c2996..79f159ae20e3 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 const struct mnt_idmap *mnt_idmap_get(const struct mnt_idmap *idmap);
 void mnt_idmap_put(const struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(const struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);

