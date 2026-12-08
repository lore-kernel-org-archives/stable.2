Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697003;
	b=CdKc/yq/GGqxbC/j9eD7DnS9P+0pIxcUcsmu/Q7P9VRIue0eyC+2d5e5sbOxaomhewFz
	 qVXmF4UHnDKvyp7i9/ASWRCOrsuMnoG36BjaxJ4OlubfbPIhYXx8bB6GrV0W9rEflTGav
	 3AZk2CGPeydM710gZPacKjdg8ASfFeVNYUt9oIslcnRbtIQCA1Th6qXfm75rv1uqdefBD
	 abJM6pPflFtS7ZjK8QfiFLkTqiA/zQ5To83eh5lXAnzX1QtoT5I0NbKN3Why260ZW8b+F
	 UZh4o3VfAYX/bsxrr1SIqVlH9ZZlpr5P+V4iKKZrNARmO3IyQh3WCPhbiOBOLYQ3I0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697003;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b4bvcYRmxu6yU1M7TPsJrmIq3bNr6CsM7EBMk2FQG5o=;
	b=Gu43m+0G4+77WJZ6kWA1SHeC34M9XsJwIxQDlho3uQJJlNlMKVtPLOjNyoSNxrAEtOMB
	 hBtzz9G5TOuqFhzDiPGhNyX34ECx68DjnzDlEVatcK+9J9i7Djr2/dRAJJaVb10bhmrax
	 TyI4GuKk30ftv+YBRFrSPoIVUpZJiyC5B63k/LvmkNbGCvzE8vSyLgIPwtnjnaugTWvYT
	 VYoWLatYSIgrs2tB341xC5jWfW5gUNXk1Rb5byicGTYqR0WaBt4v0QAJudjnZdRkH/JV6
	 o26oJK7NPtjklLoZEbXUus8SG29pbDFIhMcHBngFWw+WdKxAGLdPG3GwgUr+FYwrP2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvHTPfRK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE2B606A31D;
	Tue,  8 Dec 2026 02:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvHTPfRK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796697002;
	b=B7RmORxll1ekW2Chq2YK9IQ+0xB4Wg4zht9eWtd8gVYZX89ybSyfqMYF4OhtXYh963X/
	 SRAlfykRihnL8ULmWu6UC43w3b8UJLQkVdH1LFF2mJiCjT9S/lkYI/Dn2KEJjAg6TrDf/
	 0hB/TBtH61qSd+1CoAX3PlGs9/GaIwhHfVzwEgkfT4eiPbCw4+ON/MojeyqN36wBWTvHu
	 UERwqdzI6DGYuhNfqJbHJzstGqbbs7amaSnnxv7+8jeRVohRpdt5N2T7ys+2G+62UG7Dq
	 Yob6w12cc9/mp40FY0SDThRVORE+rIT+d1PGC+jARxBKEwbus4ILTHTz0TY/9yu1xzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796697002;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b4bvcYRmxu6yU1M7TPsJrmIq3bNr6CsM7EBMk2FQG5o=;
	b=tNxmOEBLAZW6u+9df7B/ty74rct9G9XDjqre0aBJ4NEYrVE8Yj1hSqk/fAeDJziv+can
	 G8sh4kzJ9g0LeeRzB0Z1wbIPU4Q3SGUCqIGFuPaXmPaW/X+pexGBMqHaQ6Z0rX+xtdn4P
	 vfnYwI1FvXmsM8fMPwF0P41yNBEBN2qjWgX8NuTsXyWQmebSD4rmHwFwsp244lkiL2POV
	 8fw9SRD8XsWyfQ1EedMO7Q61GaWnEj0gk7ofzNC/Mu3u+VYaD3HBXgjiI3k2HAzKi9GVA
	 GbxcXkR6BSfTHNsh93Z37tuLxM+MTnfDzpAVV8XDw1JYwSaFFaeW3WyEA6LJyVU2j8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15A3A1F00936;
	Tue,  8 Dec 2026 02:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697002;
	bh=b4bvcYRmxu6yU1M7TPsJrmIq3bNr6CsM7EBMk2FQG5o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bvHTPfRKpt+6p7/JeEFJP7DeZAtPD/MZmuS6CtXw+2hgSpd7A3jHmLO9f8QXMJGKW
	 cM/NQx7WKaP/4fl8Z994AkP7zS6+OwsdzRPATUrY+oZpSqqHvlxZhr5D3is83nSqJA
	 tuBNz+OZx8NSzlZJvpiPWxiyin2k0/nVADKVeIthhmnssTJWTzMQbUmpbYU/76Jwoy
	 yxhYShrWpguSeNSZDYWZzDky0Ozz7HCxDabd8AChwylry73sU9PHciOoR9958daGWq
	 8lI16sB+XQiKyssPD/N5w/6sDrLv99qS8WoA7I5KWLZcWOOeaAxahmp6zvQPgQPkZD
	 TufAg9DxdkvMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 679A2510A9;
	Tue,  8 Dec 2026 02:30:01 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 03:30:01 +0100
Subject: [PATCH] ntfs: write new sizes before freeing clusters when
 shrinking
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBBEf6Xs2cU0haL+inhI0o1ZhVR2oxRL/
 92kwlzeMPNWUBImhUu3gtCHledcoT90EJLLd0KeKoM1duytOWEuUVGTcH6i8pdwlokEz0OIw1h
 jood6fglFXnbx9fZnffsHhdJsbeGdEnpxOaRWNe9xl2daCmzbDwNZYrmbAAAA
X-Change-ID: 20261208-ntfs-shrink-size-order-93cf36f360fb
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7097;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=h+XEi+KV+p+97KaE4w6PAArU1+Gs0vxzUTBBfL18uvA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx7BV9gqalJVcLp1y3Fyt5fdI0RchY0Lv1i8Nczim7W
 baYvb7eUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgInEZTIy/GriqZ35/K73Sn37
 5gcnvt3w/ZX7OWiyk+ufZoXGNberJzAybFRezjjjrLsPRzv/qTUsHLNV75otF/285WCP/RwFga/
 y3AA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_non_resident_attr_shrink() first frees the clusters past the new
size and writes the smaller allocated size to the attribute record.
After that, it allocates a new search context and looks up the attribute
record to write the data and initialized sizes. If that allocation or
lookup fails, the record is left with the old data size larger than the
new allocated size. After a remount, the inode is rejected as corrupt
with -EIO, and ntfsck reports the corruption. A truncate reaches this
path through ntfs_setattr_size(), and a failed buffered write through
ntfs_write_rollback().

Write the new data and initialized sizes to the attribute record before
freeing the clusters. If freeing the clusters fails afterwards, the
attribute is left with more clusters than its data size needs, which is
valid. Drop the page cache past the new size after the size update and
before freeing the clusters. Because a failure can now happen after the
data size changed, make ntfs_setattr_size() restore the inode size from
the data size in the record instead of the old size, as
ntfs_write_rollback() already does.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 113 +++++++++++++++++++++++++++++++------------------------
 fs/ntfs/file.c   |   7 +++-
 2 files changed, 69 insertions(+), 51 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 54335472048..89a4ca63353 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4480,6 +4480,53 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 
 	if (first_free_vcn < 0)
 		return -EINVAL;
+
+	/*
+	 * Write the new sizes before freeing the clusters past them.  A
+	 * failure after that leaves the attribute with more clusters than its
+	 * size needs, which is valid.  Freeing first left the old data size
+	 * above the new allocated size when the size update failed, and the
+	 * inode then failed to load as corrupt.
+	 */
+	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
+	if (IS_ERR(ctx)) {
+		ntfs_error(vol->sb, "%s: Failed to get search context", __func__);
+		return PTR_ERR(ctx);
+	}
+
+	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
+			       CASE_SENSITIVE, 0, NULL, 0, ctx);
+	if (err) {
+		if (err == -ENOENT)
+			err = -EIO;
+		ntfs_debug("Eeek! Lookup of first attribute extent failed.\n");
+		goto put_err_out;
+	}
+
+	/* Update data and initialized size. */
+	ni->data_size = newsize;
+	ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
+	if (newsize < ni->initialized_size) {
+		ni->initialized_size = newsize;
+		ctx->attr->data.non_resident.initialized_size = cpu_to_le64(newsize);
+	}
+	mark_mft_record_dirty(ctx->ntfs_ino);
+	ntfs_attr_put_search_ctx(ctx);
+
+	/* Update data size in the index. */
+	if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
+		NInoSetFileNameDirty(ni);
+
+	/*
+	 * Drop any page-cache folios that now lie beyond the shrunk
+	 * attribute. The clusters backing them are freed below and the
+	 * runlist truncated, so leaving stale dirty folios around makes a
+	 * later writeback map a vcn past the new allocation, which fails with
+	 * -ENOENT and loses the write.
+	 */
+	if (!pagecache_truncated)
+		truncate_inode_pages(VFS_I(ni)->i_mapping, newsize);
+
 	/*
 	 * Compare the new allocation with the old one and only deallocate
 	 * clusters if there is a change.
@@ -4551,63 +4598,29 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 			up_write(&ni->runlist.lock);
 	}
 
-	/* Get the first attribute record. */
-	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
-	if (IS_ERR(ctx)) {
-		ntfs_error(vol->sb, "%s: Failed to get search context", __func__);
-		return PTR_ERR(ctx);
-	}
-
-	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
-				CASE_SENSITIVE, 0, NULL, 0, ctx);
-	if (err) {
-		if (err == -ENOENT)
-			err = -EIO;
-		ntfs_debug("Eeek! Lookup of first attribute extent failed. Leaving inconstant metadata.\n");
-		goto put_err_out;
-	}
-
-	/* Update data and initialized size. */
-	ni->data_size = newsize;
-	ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
-	if (newsize < ni->initialized_size) {
-		ni->initialized_size = newsize;
-		ctx->attr->data.non_resident.initialized_size = cpu_to_le64(newsize);
-	}
-
 	/*
-	 * Drop any page-cache folios that now lie beyond the shrunk
-	 * attribute. The clusters backing them have just been freed and the
-	 * runlist truncated, so leaving stale dirty folios around makes a
-	 * later writeback map a vcn past the new allocation, which fails with
-	 * -ENOENT and loses the write.
+	 * If the attribute now has zero size, make it resident.  This is
+	 * optional, so a failure leaves it non-resident.
 	 */
-	if (!pagecache_truncated)
-		truncate_inode_pages(VFS_I(ni)->i_mapping, newsize);
-
-	/* Update data size in the index. */
-	if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
-		NInoSetFileNameDirty(ni);
-
-	/* If the attribute now has zero size, make it resident. */
 	if (!newsize && !NInoEncrypted(ni) && !NInoCompressed(ni)) {
-		if (!runlist_locked)
-			down_write(&ni->runlist.lock);
-		err = ntfs_attr_make_resident(ni, ctx);
-		if (!runlist_locked)
-			up_write(&ni->runlist.lock);
-		if (err) {
-			/* If couldn't make resident, just continue. */
-			if (err != -EPERM)
+		ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
+		if (IS_ERR(ctx))
+			return 0;
+		err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
+				       CASE_SENSITIVE, 0, NULL, 0, ctx);
+		if (!err) {
+			if (!runlist_locked)
+				down_write(&ni->runlist.lock);
+			err = ntfs_attr_make_resident(ni, ctx);
+			if (!runlist_locked)
+				up_write(&ni->runlist.lock);
+			if (err && err != -EPERM)
 				ntfs_error(ni->vol->sb,
 					"Failed to make attribute resident. Leaving as is...\n");
+			mark_mft_record_dirty(ctx->ntfs_ino);
 		}
+		ntfs_attr_put_search_ctx(ctx);
 	}
-
-	/* Set the inode dirty so it is written out later. */
-	mark_mft_record_dirty(ctx->ntfs_ino);
-	/* Done! */
-	ntfs_attr_put_search_ctx(ctx);
 	return 0;
 put_err_out:
 	ntfs_attr_put_search_ctx(ctx);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e0..de82f9de3f9 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -515,7 +515,12 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 		err = ntfs_truncate_vfs(vi, attr->ia_size, old_size);
 	}
 	if (err) {
-		i_size_write(vi, old_size);
+		/*
+		 * A shrink writes the new size before it frees the clusters
+		 * past it, so a failure can come after the size changed.
+		 * Stay on the durable size, as ntfs_write_rollback() does.
+		 */
+		i_size_write(vi, ni->data_size);
 		goto out_unlock_mapping;
 	}
 

---
base-commit: dfefdcb22d581ba4606caf43720efbca72d6dd59
change-id: 20261208-ntfs-shrink-size-order-93cf36f360fb

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


