Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737102;
	b=G38x5CO4LkK5E+47q4KXEGqeNqqbIixTkuxS9vwIqjImjY/zGlSInT8TP9z3RBnhQymC
	 VxEOJFdYmuwQG/KswNN5vyGN0qXFLJ6EuP90wgFwYxnrTiGBZ8Iy3rHsLgRu8VfgF1CBc
	 40eXtO1FX4hwH3BfsDu+1mDQLI9E2yqjqUhc9Bh4zB10H5bi++LR6zr2R2oI37oo0O3LH
	 dXSa74/gHGtEwYS5MB5ARXaJPYOsHJ39qN3QTCeeYCbZRNibbvMMxcm9aKJ2x0tuhhMqT
	 dkY1of0Lr0BJN+Q6J/d7Wc5S6fV9qz4pHa0Ke2RGzrHgqWwY3qPGxt4Mpgydg1VHnnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737102;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VRHHdUypzzwMvwjXBukk/gsACZqhkINJ57gYcIoeqYA=;
	b=EbHQdfSPd+idGM+VKYRBBifFw0XtU5UZmac+XZTHVZgt41Nay/s4yKm9P2Wh6zQiMFW5
	 Sj1QVwZ8IdqA3bBGdpfxZccErPpp68CKV6Qn3apnzimCB+w9wxyJhM7OUQ8qZ8Jg5ztDS
	 hmH27FA71JSgyBe277ieNAlo5zt0Shqt7SEgD5hf1t7cG338WJA6PjndAG6emeq/lsKxZ
	 80IgsDO9eLU0nzB56dGrJ+UgZqxQHI80wqZrONtgt2wfHWM4iYqLujScqP709tOg2oT42
	 eaDQroX/Th6x1eCvUhPIDdFnZ1kLygBKVefpHOqjWmELzs3af8kr6UcDywln+ms5m+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZfczfb2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6B1606A31F;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZfczfb2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737102;
	b=VdqHbCG84kPx0AiFpG39a2ZDxzYbbFIHdRvSp0ny6b8r03OI9PLpWsILM9k0l6YANXEe
	 kPZdC7gVrSV6aZzAfO2Icfg67S/PG48npY4HNSZC2wmiEYA9tpiaylyvOFL2y7ldG73vf
	 +jJ6mJMvOO/VkcYApXqygMP1+XdcCIcQOP93hIqpqEU9weWxX1DGHoVFl+rnPYj3RLXBH
	 Yey1KHJBKo7imbHQFUxyEyumZMwwLPBbZ2s03cUcfQuyyTDmwYV/UQuWIPXQT8Ff3xxo1
	 Du3WdeWEUBk+rtLn3X/X0KKpYK0koOnAgHqEPIQEHplQ8QWPB6ZfUzJkMoZVhF5WgWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VRHHdUypzzwMvwjXBukk/gsACZqhkINJ57gYcIoeqYA=;
	b=x7w92aLjcavvwSUOy6qSRsOB+H0Pamhx+iNobFIMyML5qDLGku6IvjDIpDNyxHYw9b/X
	 7wvu7EvMs8pzN/GU1KPH3bOc58098UmJb4raCKB2uz8oW0HiAbns0oQYUud9yDgoLwCe8
	 HRulIHKkr6x01lLDX2gYK5N8emINze/G1OILAV6SCKeKUffBtHrUzVwBBOaRqzc/G2nCv
	 6wnTwRCS0nDDAblGIbRAQZjJ4jxrFwvDT3G9N2a3SGEcp79rjm7SlBRphfdVRKmPaYhQb
	 TUkCDIEYnks860yTftiJC++kFceSCcTKwmM6yUd/M6Zy4TPvKd+e/mYNj4b0Mx6wZCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80E281F000D2;
	Thu, 31 Dec 2026 17:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737102;
	bh=VRHHdUypzzwMvwjXBukk/gsACZqhkINJ57gYcIoeqYA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BZfczfb2YVWsVhZAlKYm8zhQW9nzN8Dcq1yIvf0CtJXInGAQWj2C/+xw1u2e7uJEx
	 7TfdKqUBRv2RU6Gq16BjwyYLm3fWbtJ0YR0jP987zxESrkzxvudfV8k2Pj0KFB1N5D
	 UwlCOYe43hYkVMgMtlbL5/L6NRyo1x4ZlrFCZbn6ihe+fmuRFamDT2CZbmJq8AvRPU
	 rloh52UUSL7SOII2cnETQp71eGKV0mpRjpceFSvtJRKxgvpHdh9HFqGHo8o89X2MGo
	 GU8E1j+QFE7TnthDqK6E7kHQPnrIVj8VHITOpaFOKWB/xxaQ0bpTD7wjW+8oH+lIgc
	 N9t4gct6L5nbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 114BC54E24;
	Thu, 31 Dec 2026 17:11:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:42 +0100
Subject: [PATCH v9 10/16] ntfs: restore the runlist when a hole punch
 cannot be written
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-10-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3959;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=50+hfFoVK0KcHJbNdwzHvlAi2JkauhUpyHm/oTAQNFw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznuOFizg+phVF/35sdjX3CSfPhT6Ra+cOsrWKn7t5T
 p7x7GPVjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEwku4HhrwAbj7B/VLvHgXvx
 OavkIybbHElc+yPtzpIc7v1m+rXTJjP8d9FTyk3XZv09xzfyfeO1b2zd/h/yhGQ/fdFZKCWTku3
 IDwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_non_resident_attr_punch_hole() punches the range in the in-memory
runlist, frees the old runlist and only then writes the mapping pairs.
When writing the mapping pairs fails, the runlist keeps the hole while
the MFT record still describes the old runs. The caller gets the error,
but until the inode is read from disk again the range reads as zeroes.
After that, it returns the old data. The same happens when
ntfs_write_cb() writes a compression block of zeroes, which it does
by punching the block.

Reproducer (fault injection): punch 256 KiB out of a 1 MiB file with
fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE), or overwrite
64 KiB of a compressed file with zeroes, with /proc/thread-self/fail-nth
set to 1, 2, 3, ... and the file kept open. Then read it with the page
cache dropped and again after a remount. On ntfs-next, the punch has one
fault site at each cluster size tested (512 bytes, 4 KiB, 16 KiB and
64 KiB) where the first read gives zeroes and the second the old data.
The compressed write has one such site with 4 KiB clusters. With
512-byte clusters, where it covers eight compression blocks,
8 of its 41 fault sites leave the file different in memory and on disk.

Use ntfs_attr_replace_clusters() from the previous patch. It keeps
the old runlist while writing the new mapping pairs, and frees
the clusters of the range only after that succeeds. If writing the new
mapping pairs fails, it puts the old runlist back and rewrites
its mapping pairs. If freeing the clusters fails after that point,
the error is logged and the volume is marked with errors, but the error
is no longer returned, since the hole is already in place.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 44 ++++----------------------------------------
 1 file changed, 4 insertions(+), 40 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 2ffb3c73e28..baaa5fcc7d3 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6147,11 +6147,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
-	struct runlist_element *punch_rl, *rl;
 	s64 end_vcn;
-	int dst_cnt;
 	int ret;
-	size_t new_rl_count;
 
 	if (ni->type != AT_DATA)
 		return -EOPNOTSUPP;
@@ -6160,46 +6157,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 	if (start_vcn >= end_vcn)
 		return -EINVAL;
 
-	down_write(&ni->runlist.lock);
-	ret = ntfs_attr_map_whole_runlist(ni);
-	if (ret) {
-		up_write(&ni->runlist.lock);
-		return ret;
-	}
-
-	len = min(len, end_vcn - start_vcn + 1);
-	for (rl = ni->runlist.rl, dst_cnt = 0; rl && rl->length; rl++)
-		dst_cnt++;
-	rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, start_vcn);
-	if (!rl) {
-		up_write(&ni->runlist.lock);
-		return -EIO;
-	}
-
-	rl = ntfs_rl_punch_hole_keep_dst(ni->runlist.rl, dst_cnt + 1, start_vcn,
-					 len, &punch_rl, &new_rl_count);
-	if (IS_ERR(rl)) {
-		up_write(&ni->runlist.lock);
-		return PTR_ERR(rl);
-	}
-	kvfree(ni->runlist.rl);
-	ni->runlist.rl = rl;
-	ni->runlist.count = new_rl_count;
-
-	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
-	up_write(&ni->runlist.lock);
-	if (ret) {
-		kvfree(punch_rl);
-		return ret;
-	}
-
-	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
+	len = min(len, end_vcn - start_vcn);
+	ret = ntfs_attr_replace_clusters(ni, start_vcn, len, NULL);
 	if (ret)
-		ntfs_error(vol->sb, "Freeing of clusters failed");
+		return ret;
 
-	kvfree(punch_rl);
 	mark_mft_record_dirty(base_ni);
-	return ret;
+	return 0;
 }
 
 int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bool keep_size)

-- 
2.98.0


