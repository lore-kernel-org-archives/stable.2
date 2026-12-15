Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297161;
	b=AGb7Z8zqlllPTJFQHorNVdhMyVVw+jTGTw+yDTJ0khDb/En5qZfaVKy2+l9HrYfm2vDb
	 a8v/heYAPMvz6ryn5lye939BIHeVbv5mQRBU+dIuT8hcBNN7IYEJYlwNrlynA/aGEZBzo
	 s3opcP9rk2oPkk8M4c6k24U6mVdc1UkULY9h528KNFlGYuQx8zRirQz2VDzaxO83HXclk
	 dqFtxY2NdGL98KM0n/JuGmuyYHaigHtZpJy+07VgTXiHrWwRY8JP1sZL2gy2AcCERjK1B
	 S1pq39WAO2XKRvlLCeK188iljC3MMwNBHR04TW/IsW7Hf8QlStBPoqN5vtecplH9KgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RwccYGTNQQ9LuOv+lXJUw29FdYos9fkAwftu5vE6pBs=;
	b=5KakSMDVDR1dQQtQDucoxhSiv2kXEHr+pwMYTKlUtMxmWlbxJte9XrOWPI9WBQ9+skX1
	 cJ2Bp1xxzOzN18rFcoIPkUbk53n0s3sJRAEk9lFG8/qV/zpXIuwz9h4itwM9HFFxPWZtp
	 HEhJGi2uJ1xidWzOY30gsxnVnrhSipBzzrbNyeU26gk5OhN95HdIQWQgoB9gI7lZDZ2iS
	 Ewe0XV30YilxdPJK2RhiERnndkV5YY93+2IOXW0A8JRtBTrPryEDM/dZe54x8s2Il4RTS
	 8YMTgVa9fat2lozLVl67mKs4w8p0T56dO+pb0Gj/pO/O9ckewEWXAkXIbWt8YK2zZJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKL04RwW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498F7606A324;
	Tue, 15 Dec 2026 01:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKL04RwW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297160;
	b=RmhoB80wrxbKdupfCyQsTW+WGCL51wanXNEmbCjwOgdl49oLz6ViS5KxGQUCXr78r/Hl
	 xxYhVXmFqpnTpaoy8WZXtbwz9JJLGkQfE/SwABR11VDg/DcXoi8Nattl/4k0j2ctnFtct
	 NtlYkXckGq9rpquEYKpwYt5AEQ50LH6S3w3EmeNBUlL98uqbyx48o8zES/F1r/SS01Xw5
	 mMoYMFtCOULq2dsbiSUk4zNvzaY96cHWfz8qak0sEX1CT2BJ2puZVYJvWsQukIuaEWIiC
	 LDXlwPpQF4J9hBGv8s/WM55nQtZHfLKIU/rk0bXaKJD7X6KIrKwHXdBajpKIaZX8pzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RwccYGTNQQ9LuOv+lXJUw29FdYos9fkAwftu5vE6pBs=;
	b=kppFN8doHiIZDvGH6HhHAPZCPOEtRcHhyYJRwpEWwvsxaKoSeJq6+mxrhw99RyWJULx3
	 LRBxVc5kXBsgZyaNZmhDkEC9osmryAj/KXyZbQx0MAVXN3+/SJJy1ZBqOSoNupd3Rex2r
	 y8s4Zbo8mh26Vnr8/ZMpzHdBLx9O5Q9GKvHJnJPvwEsp7PwLVxs46OUlG/10jOFs0gRD9
	 rIWeAiHdEdBeBCtzJOeGTQwbo/puzwXTr3NdO0SY+x6mYG11t4DpOpRTjb69L3w6WU4JM
	 Uijrg47iw84JLwI9voQ+iBqd+NbP4aXGGygNR56kchkpWRSihOPfQFVq/DGd2OP0l+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99D241F01569;
	Tue, 15 Dec 2026 01:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297160;
	bh=RwccYGTNQQ9LuOv+lXJUw29FdYos9fkAwftu5vE6pBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IKL04RwWEVD5erl1+UeIvaXDBV8oeLFcW5xHpzWMD+VuOturi3V25pshIsIVJPjHf
	 1/cY2KqGaeXLtTY9jxtaPfbNwgjo+uWoQq3vuC5XHgyrLupd+kx0E5EJ6x4qNmltvq
	 fwGmU5JmC+9/9tzRysswWD8Dsh+wQje5rGKB0m7TtvcRgU/3PXMHcmONZ5xm6KkGJ7
	 bLKDHAir7+iEk8RTtqL9WjuXiTXDqcsRR+ZGHvePLj2KCN7JrjBvnr6/c+DbrlAtdm
	 WpqimWhcDC8ReAp1FIFhQcU+f1bJFUqsTbEiMUBn5/iGilz2pttu6x5GpT4tVxgFyH
	 coGEm57/nW2zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2586B53E87;
	Tue, 15 Dec 2026 01:12:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:12:40 +0100
Subject: [PATCH v4 6/8] ntfs: hold mrec_lock while a compressed write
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
Message-Id: <20261215-b4-ntfs-compress-fix-v4-6-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3925;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=xb/fqlBGB3jxRtx299jhLrmuKL3gxLjLj5pCrTTsGic=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSxTGqc8cXx777xOiVI2p/ODjIf6214qc/zymOJ5d
 4tma/T3jlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEwkJ5KR4bHqLuOjJ11XmZZd
 38t1bM3Bf2t59l379GCB26+ZPcv6BA0ZGbalrfYSC86fLNP2vvDOORX+92v5HxZufxw477Kzz78
 OXmYA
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


