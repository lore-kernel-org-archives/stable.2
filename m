Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796730922;
	b=14iJTNgxC/973247kzRTe4wy47OZQlSap2ry/6wcpIksx+9Oo5lyW68C6u2w84XbqF9G
	 Z7VTnmtc8E34rU3PNX6GwAUHwoxGgMM2Rfag30n63qqoaeIoSEqetSVfrMchvva5lertR
	 mj4gSNV9u3ckrLwftzu+Epl/ZanY8ynTnjt1i5M1HPgWGgBMznMldZ4vT2MQu4xXxSjqk
	 v3fVmPI3rWHaOiYoMlHlYDduwb5nc/nBAVg+wLAVBVnvvZ2AMF7p2997Ae5B5MfiMDq/Y
	 bo+Q3Yn8S2xlR01cqrnzpspg0NQvpC1PCuyBxcD88S4YhJDIqyMkB3rFptS3h4VQImQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6/voWdcUN/HIuQAxuWx09LvfN2t/YAUH7OIVJUWbYkY=;
	b=rWNJD/TWNw+GAke7YKUH1tdqdEWZd8TysiUJZFSjdVH58+ploXoeCh0LABgQSyRxPJ/n
	 QaF6AMJY3bzEtog4eY7/P5lqimcIxF1JCElgn7Oc5aHEAULk4V5Lez7DmCIbqYcC+3EL0
	 2qH9DzMMNLdMgcEnd2KlTvscbWuWEA7Zbooo4v/BbPLGk4sUbpvAkDVrQkol5oa3RVLj2
	 cJ9UOvNdN1lkOWiW+8iXmzVqwbalJA1cLQZUUpsWIwNlnOJ/Bm6kqcpCXO+Gb3jXW48gr
	 1j0TC4OV9Sv2Nn3h4YQ0FN0fafiaeSpkkXkVbwa2eYlf3k5Xas8ukdFKJXVpPDnpq0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DY+Fi8Vo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C188606A32D;
	Tue,  8 Dec 2026 11:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DY+Fi8Vo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796730922;
	b=Qt/benri+Hm8ivOI3ffgrE/IWH205NcC9QsafzbJzBB13CYF1qT40yPG9+ZROPFH4dn1
	 MjIzLRknmLpRRHdSblI9iWYI+m29ASmwkMyaHGjjHMgNKo6qoZm9cNLKi399O4dPMOiBZ
	 t92KlB9RH3M/Ef/nAmRcAs91fz7Mfcdu09KkXEu38hlG7UC6cmBRHU6qz9Hbtosb8fPck
	 4AeEpS+2lUn3FL0MWQ06viU3se+9VcwpZK4q0yP05aoJ8lVZvVEoeIl6dcOApXEpZViHk
	 4tCUN+9pRqPSg7HNh3VaAmnw2guott/ytW8NBXmhatI551/++CTbBpMhVy6o6H1riGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6/voWdcUN/HIuQAxuWx09LvfN2t/YAUH7OIVJUWbYkY=;
	b=Cw7MXJeZMI5k5Y6jY4eb6kI+zzeLeVhwajZZgqH+FqEe88OecIPFjylmgHX/wGYI52QJ
	 1O2NTwCaaAskiTnUTDVceMlTk74es34w5sUguCd0kNlSUxI9WwOyv6ApFzqrt+6+6ejyp
	 UKbDVeDYUuykNAKCFcLCVSJEkHeFtrlDKfSVBnMqu43XOopoKS4SBZ2b7yZudnjOffPlF
	 lVJUYOLZ9pKA4GsZ7FYp3nXd9/omnHFSloILi8tJu6k9vfCgoKBzT6Vp2qOvqStAtX29W
	 LZYVEcDZXlgfdkmS1Oq1pk/QiBdB4wRb46yOgh+j1TihjLlm7jKJj1+gHhfdAqPlhvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 946B11F0092B;
	Tue,  8 Dec 2026 11:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730922;
	bh=6/voWdcUN/HIuQAxuWx09LvfN2t/YAUH7OIVJUWbYkY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DY+Fi8VoTAtAfz13hA9UNlSFsbHwmT74KOXfTgTkfVOb4d6JupBXPiLt22IXm2qxg
	 wBbI2zo7Z9KjMjt+fmUTY193TFhyFOflbaFGLyk1KlJs8drODALnup+XbIWKlIoaqF
	 KXpOEUIQDqySpbQv9qAHIoBQFSAaEOsNdJPCGx1FdGbuNX6jV+mmzmXql/Py18gjC3
	 WgslJEJp5yM718HLTPSxngNZDaFnp0LoGmyoJ3DI8CtCLfckFep5FZayVqhHv2rRN9
	 Lk2g9m25OuftmZzLkeZLzOmtOIMrjpvCMHc5Sh6oBdcCqJYqdHCgf7iU16SyD1QwQm
	 XRfRS70629k0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13DD051301;
	Tue,  8 Dec 2026 11:55:21 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 12:55:20 +0100
Subject: [PATCH v2] ntfs: write new sizes before freeing clusters when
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
Message-Id: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBBFr2K6drSFCOrKexgWlE5tNbZkphKUc
 HcpHsBkNm/y/8ufBCN5ZHHeTIJw8OxjWKDYbkTn2nBD8GZhUciiUoU8QkiWgR358AD2H4RIBgl
 OZWfLajlptVjKPaH14yq+Nj/ml75jl7ItJ3TLCJra0Ln8yt79Kg84phxwnlOk9zptUFn0d8WgQ
 EFZG3tQRsqqrS89xRTD7omimef5C7ZotpHvAAAA
X-Change-ID: 20261208-ntfs-shrink-size-order-93cf36f360fb
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9191;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=DHWw1GgywfpgcNhVcTb1fnocq4fZThB4YaMtaesyvuE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzxDxq5e1fFeSU3764qOir+01lkjkN7KZ/prjP2+zavZ
 1v3+YdURykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaS8IyRYaU7E1fOdnPJFFPf
 tPDK4pjVj3hMQ2Uqu5zMEj0uin6VY2R4bXCk9IDwqywBvpVd3Odn91R9d1z86cfRQ46feJ/GX0r
 lAwA=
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
freeing the clusters, and only lower them. The rollback of a failed write
can pass a size larger than the data size to keep the clusters allocated
before the write, so these sizes must not be raised. If freeing the
clusters fails afterwards, the attribute is left with more clusters than
its data size needs, which is valid.

Truncate the page cache past the new size after updating the sizes in
the attribute record and before freeing the clusters. Because a shrink
can now fail after the data size is updated, make ntfs_setattr_size()
and ntfs_attr_truncate_i_locked() set the inode size on error to the
data size in the record, as ntfs_write_rollback() already does. If
looking up the attribute again before making it resident fails, log the
error and leave the attribute non-resident.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
Tested with tests/truncate_shrink_failure.sh from
https://github.com/xerrni/linux-ntfs on a debug kernel (KASAN, lockdep).
It injects a failure at each allocation of a shrinking ftruncate(),
remounts and runs ntfsck. On ntfs-next the file then fails to open with
EIO; with this patch it opens with the old or the new size, and ntfsck
is clean at 512 to 65536 byte clusters.
---
Changes in v2:
- Only lower the data and initialized sizes in the shrink. A rollback
  can pass a size above the data size, and a later failure left the
  file longer than before.
- Set the attribute inode size from the data size on error in
  ntfs_attr_truncate_i_locked() too.
- Log a failed lookup before making the attribute resident (Baolin).
- Link to v1: https://patch.msgid.link/20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me
---
 fs/ntfs/attrib.c | 132 ++++++++++++++++++++++++++++++++++---------------------
 fs/ntfs/file.c   |   7 ++-
 2 files changed, 87 insertions(+), 52 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 54335472048..550e2a3db38 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4480,6 +4480,59 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 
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
+	/*
+	 * Update data and initialized size.  A rollback can pass a size
+	 * above the data size to keep preallocated clusters, so never raise
+	 * them.
+	 */
+	if (newsize < ni->data_size) {
+		ni->data_size = newsize;
+		ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
+	}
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
@@ -4551,63 +4604,36 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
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
+		ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
+		if (IS_ERR(ctx)) {
+			ntfs_error(vol->sb, "%s: Failed to get search context",
+				   __func__);
+			return 0;
+		}
+		err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
+				       CASE_SENSITIVE, 0, NULL, 0, ctx);
 		if (err) {
-			/* If couldn't make resident, just continue. */
-			if (err != -EPERM)
+			ntfs_error(vol->sb,
+				   "Lookup of the shrunk attribute failed (%d), leaving it non-resident",
+				   err);
+		} else {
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
@@ -5410,8 +5436,12 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 					ni, newsize, locked_ni, false);
 	} else
 		err = ntfs_resident_attr_resize(ni, newsize, 0, holes);
-	if (!err && NInoAttr(ni))
-		i_size_write(VFS_I(ni), newsize);
+	/*
+	 * A failed shrink can come after the new size was written, so stay
+	 * on the size in the record.
+	 */
+	if (NInoAttr(ni))
+		i_size_write(VFS_I(ni), err ? ni->data_size : newsize);
 	ntfs_debug("Return status %d\n", err);
 	return err;
 }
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


