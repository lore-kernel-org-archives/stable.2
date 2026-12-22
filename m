Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957456;
	b=I/isbCXzRc4bEOA7/CdDWaaYaEOeKD+tpgd0YF6RoE051ADRXwKI/3wZJlt/PJlCfctX
	 CSaKuzB4jkvi0AttISmaIx0KxQhsVvYpblQPyRF1WjrboGJCw7Tql93AW3trHV7hHjVVb
	 0rUbKPZ9timoYtndNYGGFeRSMZQVuiOeFibb7hstWPDXDYHHuGj1fu/q7fB61fqzrMh+w
	 kkjUEVBwd8cMknuBvZ19Cl5Mjvlo+vJim577/Bx52KnfiDb3utPisba3x9Yfi2DsLeNB3
	 omDJQ+eflZ6bkpuAQG9cHgL8p1yWDqYj+NQy8Q5e7tiuvqF856o5ILXXb0Zbc4StNEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957456;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nkYELn2MQvQAsCY4M2BUiJN/yaTRDpXOq3oDhon/DSA=;
	b=E5bvdy3btl9kXMnoOPfJlCp18K5kMcI+z7uFv7+7kT1+8sqT+QDvutKrUmJ+vhYI/T/a
	 QhSg238VMqGyelp/3QIFsLAGRgaISOQZs90go5j+dzOHSRQJMUjd9BqL1PYtJJMNd1aqB
	 iclIEyr5dUkJPUlTpamdbQgU0eir8oQPP0QmfhdUPuSH0OPRmXzKGo3I7FeSfYBcO/sSP
	 wl6jP3qGT7Fr2gvjMO8WorWev7qom53MGX30M6tvGt1Khe/rpkc2rH4JMEbq+jeSUNy4j
	 H9P2a/44u5OI/5J4grwRZO0X1WaVGvs+YFRv+L9Guv1T/9uki4Ft+qdoN4h/HA6cwag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BXf/lEaL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5F9606A685;
	Tue, 22 Dec 2026 16:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXf/lEaL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957455;
	b=cEO+pU1B/+vKHpLZPucojtiUmkf9yppvxlTzzvRJ+fCQlDKEk+cHoLaGM7thFAYJcAAw
	 XSFduF7Ke1ir1iVtkc86WvPMY4Vsz5dUZ3tRsaA//VnZG5LQ/WrbFoizNPHlymZKisN+6
	 VeibK9bI/X3c2H6/5VJXRuR4KQSG+cBHnPxxwierT68B0GcMnM1PndEoVnwzCF7RKR2+i
	 J6cgzXJ9fVuP/aMNWJGpv0E9+BBUjmdhaQodoWOweJ5WLsdGsUL0cIt28blgHIDbkDF9V
	 48+ZI/Ymi/tzRX7eaID6q/5Iv9ECJlmi1to69fmIgZYCJZISRl4y8Q+yOiLVs2rKXTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957455;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nkYELn2MQvQAsCY4M2BUiJN/yaTRDpXOq3oDhon/DSA=;
	b=LNrFwK3ZcXmUffcCc2brn40pM1MkQLAUAG7dZ7rq+3ajZe5oO0vaKHpAwEWD5PSdGSW5
	 v0f8ThYEbZjQxz0GDSRDdkCvy4x87+8k7VYeP29Qf84DgEZeH1dDrzeMpxxOg7V5Ywo48
	 sL5j6rDOJVlQSBk42q+01/DjBxJS3IrIDnRDDHYtbqrC5CjUzlUs0WmADjsJTtzrxBAVp
	 bHUAXPfvHdBdTMhzpthfUG+z11VKjSTjFVNOtmkEPGJENbrZ2SSZDjDB424qem3KCvZSR
	 S/vFCxrKwKKyzwZhTN6dTXVCUgReZEvc+KBDYsOYNrJJICr7W2TIO616HUwADk8kIDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA10E1F00AC4;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957455;
	bh=nkYELn2MQvQAsCY4M2BUiJN/yaTRDpXOq3oDhon/DSA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BXf/lEaLMmC97d7QmTmS/BtTbb2V4f8vsQ/NHNzCqMFzr+SHqO/VOnOQ7QB4/1gKx
	 zZKwruQ9RAueS6ZJpJYFR0zI+I237gKPRy45+i4ZY1izSWGs69hkHlOWNigVcxco7B
	 hYlgthJzErkKo4vcEYPvf0z2zZIvQcOs5d8iCzN+P9/ItBilgOHM42wW86z1IfIBhb
	 4K/yz2FB64jul5JU7ImgfkESm36G/gO9lfFqCd6Asy67ATJqYV9HKDjT8nLZcBm6cD
	 HF5M6HDbxOsIY1nXx4KPICpCdGWtcEQYxsbKtDnM4DJuzgFjbVJ/z1GpT7yREsm+px
	 bkWtWpOHzhmgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75D075692B;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:40 +0100
Subject: [PATCH v8 14/16] ntfs: zero what a compressed write leaves before
 it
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-14-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3772;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=wNxt3b5ScYqBEVB+R598TBtrT8q3SNaTwGyZem9X9lo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5Z4R5sVlV/8e6i3b2NT8eLa+25m1tYq9D8o8hG2/P
 nqR9HxqRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaSqMnwP6jy2s/IF4LnDL6u
 OlMa9dWVNc1IyOLZ2sR3jraZ/4/4LGJkaFotun67h7F4wuTzk3hbjq/m+aVVt8fW/suXj7YpT/K
 6uAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A compressed write past the initialized size raises that size to its own
end. For other files, the range in between is zeroed first, but
not for compressed ones. If blocks there have clusters, reads then
return what the clusters hold, for example data that was in the file
before it was truncated and extended again, which Windows does without
writing the block.

Write the block that has the old initialized size again, with zeroes
past it, and punch out the whole blocks between it and the write.

tests/ntfs_compressed_gap.sh in linux-ntfs [1] fails without this
change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 66 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 0f12beffcef..d3fa1eb4e99 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1615,6 +1615,66 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	return err;
 }
 
+/* Return 1 if [@start, @end) has clusters, 0 if not, or an error. */
+static int ntfs_range_has_clusters(struct ntfs_inode *ni, loff_t start,
+				   loff_t end)
+{
+	s64 vcn = ntfs_bytes_to_cluster(ni->vol, start);
+	s64 end_vcn = ntfs_bytes_to_cluster(ni->vol, end);
+	const struct runlist_element *rl;
+	int ret;
+
+	mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
+	down_write(&ni->runlist.lock);
+	ret = ntfs_attr_map_whole_runlist(ni);
+	for (rl = ni->runlist.rl; !ret && rl && rl->length && rl->vcn < end_vcn;
+	     rl++)
+		ret = rl->lcn >= 0 && rl->vcn + rl->length > vcn;
+	up_write(&ni->runlist.lock);
+	mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
+	return ret;
+}
+
+/*
+ * A write at @pos raises the initialized size over the range before it.  What
+ * clusters have there past the old size is not data of the file.  Write the
+ * block that the old size is in again: its pages are read with zeroes past
+ * that size.  Punch out the blocks after it.  The block of @pos is written
+ * whole anyway.
+ */
+static int ntfs_compress_zero_gap(struct ntfs_inode *ni, loff_t pos)
+{
+	loff_t cb_size = ni->itype.compressed.block_size;
+	loff_t init_size = ni->initialized_size;
+	loff_t start = round_up(init_size, cb_size);
+	loff_t end = round_down(pos, cb_size);
+	struct kvec zero = { page_address(ZERO_PAGE(0)), 1 };
+	struct iov_iter iter;
+	int err;
+
+	if (init_size < start && start <= end) {
+		err = ntfs_range_has_clusters(ni, start - cb_size, start);
+		if (err > 0) {
+			iov_iter_kvec(&iter, ITER_SOURCE, &zero, 1, 1);
+			err = ntfs_compress_write(ni, init_size, 1, &iter);
+		}
+		if (err < 0)
+			return err;
+	}
+	if (start >= end)
+		return 0;
+	err = ntfs_range_has_clusters(ni, start, end);
+	if (err <= 0)
+		return err;
+
+	mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
+	err = ntfs_non_resident_attr_punch_hole(ni,
+			ntfs_bytes_to_cluster(ni->vol, start),
+			ntfs_bytes_to_cluster(ni->vol, end - start));
+	mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
+	return err;
+}
+
 int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		struct iov_iter *from)
 {
@@ -1630,6 +1690,12 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	bool short_copy = false;
 	struct address_space *mapping = VFS_I(ni)->i_mapping;
 
+	if (pos > ni->initialized_size) {
+		err = ntfs_compress_zero_gap(ni, pos);
+		if (err)
+			return err;
+	}
+
 	pages_per_cb = DIV_ROUND_UP(offset_in_page(pos & ~(cb_size - 1)) +
 			cb_size, PAGE_SIZE);
 

-- 
2.56.1


