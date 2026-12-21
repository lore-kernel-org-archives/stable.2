Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836558;
	b=EkRqI1TVCdOR6PZpxxd+rj6Cds8/tYtZdFpgrOGqoU0xHbrhzAgjhmHm1P25YSSl1xax
	 UycnK+4w9QUfz/EeNrOYkKRnWyLXea6u602tYDL1WNoxh4Qanq4v2mh1PTB3H5FTVrXE2
	 t4kXyK58XDTUXIaG1oDgqt3at6dqKEhLcVxO6E//2vN1sJNQt0KwhpxKGMrbGUX5NpqsM
	 8yftqef3uvmK1p7wNqLwgwRucfxWhqFSivOKCCKd1HroypHVjtwHH+wSGNCr/G81ZM7Ts
	 hL3RQj6euhT9FuVei93nxQy14ZVhvp/p0Y7j0IgzfduR2ppncavm+SCcu4/an8t3ctg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vgx5LriER0rnumfUpjplALdHNj7wGytNopf9fMVbLII=;
	b=NqVVKLDm927bytOeBScI2q0LwBsfrTwyMq9PvMonA9TYluO1HgS2fn3+cZT4vk+Sq0xS
	 CdFykixtUHt3vII16bSU4Y9nkFCnAe/EghcuwVNZyjfj8cwJOUVyQzolmjykHvEsTJhWD
	 C412/Wpj9oiLKRG4Wm+9zuvZ3r/b3dgUJsrJkDBZVyM58wceWquQL1v7WPI8Y2xD9qM05
	 u9z0bgQ04HLq3OeTFF9zEfMur+KsMQkS2pK++uKCpPEVJVDeXTHuDo0HywzcptO2XWaOe
	 o4d1oaRP5NWdpo8snbhpaOW7Hq7hQ7j6kSiMlvZCJVrPcXb2qrN1nbSoUWNQfTIRJkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMxHxYqY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6847606A33F;
	Mon, 21 Dec 2026 07:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMxHxYqY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836558;
	b=y10xEioWC9EuZvjHjodwd8o6vTHzwCwmXk7JI6Ib7E6SRKxyl8lORGPXHiJGB0lWspvU
	 48og0lhjnK/u6C63sah0JixGDCuIIeLTo4CnTTqtzgOB10uGFbfma1OZ6J0nzMo/cXwJg
	 hQmaIACvy2h/Bcn0p3x0Vs2smtShH1eww1wheMgk/MENcpZUMB+MJE1bZZI6e1jzrmXyf
	 mHBuRVO2Ab9zU0JepgRGkP/sHCSzylUP+8pl2QbU+kMuihZ+/rXiIB9aMZwDXRDsOqJGc
	 i1CyZNEFLi5q9wCQGc1Oo9WjrvU35M/h6kz3HU3z2dXa27fU20IYvFGz3I3NxNF6TQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836558;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vgx5LriER0rnumfUpjplALdHNj7wGytNopf9fMVbLII=;
	b=y9LbyNZvx9S7JRUnqHRwZkd40vpHkpicPKx3WKikDzAsh+fidFb0saeWMXBQ5oSmcj5e
	 Deo4iK1AMPTbR5g+53ax/HZDcFcqf5yH0HDZWDiGPBLN8+sx6NbaoBAKWQLG9OQ13QqHh
	 vqHPcbGNxWTPkX1/icJuIcmqtGHUAPIWB2YLW5g7+NZCqv2Qg+n24YTigfCkRJLXzH/Kp
	 +nE3J9HqF1rBaYaS62rMnkjUNEQEPy9VwRhPmJ6KPhWv5pYKnoH6k1J3saKk5BHNCXp44
	 Bah1VTT1xaURvBs+kA0dVkaJMI0bUYLpOY6qtAxNQYHc+MrsB7PDUwt9PdM7fBip9/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8E9E1F000DD;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836558;
	bh=vgx5LriER0rnumfUpjplALdHNj7wGytNopf9fMVbLII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cMxHxYqYNUvsdc//rBSQRGFBs/slUgt5xP59y8kRmjrYeJPWavdcwnuqm38q/AKpx
	 yR1GavDtaqMeNgJfBI/vrSQ72fEZUpEMXzXkYczjV8NmtoY6CiCGUBnUXc24iuUME5
	 68rS56HDBPEyQhsoskfLQfPMcz80onwaN871Aq4EeWQJMn71NY1wgRloN6JRQCwzXD
	 DRmRIfy/xEHHYiKGRX1PW9o+EYJSgKM6E9Gh1jzIQPxPMqNXLthelvOO/YT5nOoj02
	 DbZYK8XRWFRsOP/UXXkwRLbFIS4AACPhLkWFg1kPXXulsi5h++l+boRXBYbwEelh+t
	 dCm4xTqXXeMuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3153355F7C;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:02:38 +0100
Subject: [PATCH v5 6/9] ntfs: hold mrec_lock while a compressed write
 updates the mapping pairs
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
Message-Id: <20261221-b4-ntfs-compress-fix-v5-6-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3973;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=PwaK87PSp+MqyRsFXys8Xxazt34rzz0UgP/BJEHAUQ4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN81xL5XQnSclfXLXPuzM3MkF7Gv+aI7pmrKeO2mku2
 utbMn9ZRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaSw8XI8PDgItn5T0uOl364
 /vPVxYWznnaeLfX7MoW1zPPqdIO1jS8ZGd7H7WF+vXhzUWfFvd0/8qfnGH3oXvky8U3TpJ1rXQs
 strAAAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_cb() punches the old compression block, merges the new runs
and writes the mapping pairs with only the runlist lock held. These
steps change the MFT record and, when the mapping pairs need another
extent record, replace the in-memory attribute list. mrec_lock protects
both, and every other path that writes mapping pairs takes it before
the runlist lock. ntfs_compress_write() takes it only later, to set
the initialized size, and for a named stream it locks the mrec_lock
of the stream's own inode instead of the base inode's, which protects
nothing.

A lookup that holds mrec_lock can therefore run at the same time.
ntfs_getxattr() walks base_ni->attr_list while ntfs_attrlist_entry_add()
frees it, which KASAN reports as a use-after-free in ntfs_attr_lookup().
Three processes calling getxattr() while a fourth rewrites a 4 MiB
compressed file on a volume with 512-byte clusters and fragmented free
space trigger it within 30 seconds.

Take the base inode's mrec_lock around these updates, and use
it in ntfs_compress_write() as well. The folios of the compression block
are already locked there, and mrec_lock nests inside the folio lock
as it does on the iomap paths.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 76ff1ec7e4f..f7a9fd8633e 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1476,6 +1476,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		int pages_per_cb, unsigned int page_offset,
 		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
 {
+	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
 	char *outbuf = ws->outbuf, *pbuf;
 	u32 compsz, p, insz = ni->itype.compressed.block_size;
@@ -1553,7 +1554,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		memset(&outbuf[compsz], 0, rounded - compsz);
 		bio_size = rounded;
 	} else if (allzeroes) {
+		mutex_lock(&base_ni->mrec_lock);
 		err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
+		mutex_unlock(&base_ni->mrec_lock);
 		goto out;
 	} else {
 		ntfs_copy_cb(pages, pages_per_cb, page_offset, ws, insz);
@@ -1573,14 +1576,18 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		goto free_rlc;
 
 	/* Do not discard the old compression block until the new one is safe. */
+	mutex_lock(&base_ni->mrec_lock);
 	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
-	if (err)
+	if (err) {
+		mutex_unlock(&base_ni->mrec_lock);
 		goto free_rlc;
+	}
 
 	down_write(&ni->runlist.lock);
 	rl = ntfs_runlists_merge(&ni->runlist, rlc, 0, &new_rl_count);
 	if (IS_ERR(rl)) {
 		up_write(&ni->runlist.lock);
+		mutex_unlock(&base_ni->mrec_lock);
 		ntfs_error(vol->sb, "Failed to merge runlists");
 		err = PTR_ERR(rl);
 		goto free_rlc;
@@ -1592,6 +1599,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
 	up_write(&ni->runlist.lock);
+	mutex_unlock(&base_ni->mrec_lock);
 	if (err)
 		err = -EIO;
 	goto out;
@@ -1715,9 +1723,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 
 		err = ntfs_write_cb(ni, pos, pages, pages_per_cb, page_offset, ctx, &ws);
 		if (!err && pos + copied > ni->initialized_size) {
-			mutex_lock(&ni->mrec_lock);
+			mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
 			err = ntfs_attr_set_initialized_size(ni, pos + copied);
-			mutex_unlock(&ni->mrec_lock);
+			mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
 		}
 
 release_pages:

-- 
2.56.1


