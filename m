Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957455;
	b=mzqS9fEsdUYSJ1nCxDw4VX4+h63B5ebd3ZPFIuGhP4wInc1z0m0LZlpDpDyDEFOkmh1w
	 S+bA5qJbwADfA/th6ejBqQOFifoALZLUiv91E3b8SOKw13kX3VHfJbdfoh0u1QcI+2krW
	 iE0DcqdOg7W1klwx5E4Piyix13x+UQzvQxMGNE858L6bS2Onh/6da2Up2Nvawgpsl8POP
	 VteGECxnVVJgJjoasXJtWDSLATC8g+s7hbosSVMq+Lr8mHbEsoBMKq9m468ZS03k+1Qji
	 u5PZzeEct24OE5H1NlNVDwHZiSxmLC7+G2WVc/6BXcP3uUFA2sN+1BNvMZeIAdawUUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957455;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WW64Yc82tAgshG8k6Ea9fivBznYraWWqBaVWf8t74zQ=;
	b=EtJc5fuLlkCisTZ1viSaW1ujxtwhvaA2cc352PTtSGK/9v3VwHfQ5M08agh0++3HxFjF
	 rD46HODctDg5u5sCbdjeMGETXJKs8w/7ahzkp5FZfNt7dqK54+2gHFaEEDvqGa40F9DmX
	 FzqH/hRkZIdUmVjEOKuLhafY44l4Pl8u152m8asF8xMNGm3OLlQUh4tD4880nQujB7Oyv
	 7a5515oUjq0TVSJoXxGNcwUPLdFWN8pd2nYyIghueNL6gJy9sS8RkjUUgMj55yqLA2VyJ
	 UdgTHgzeMRvGcO2ipV+BqIs6iYuOhww1hzCRXw0RJGchi83nIRCEx/ar0c3FVpCdJfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF2uvy9H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FC5606A334;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF2uvy9H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957454;
	b=mF5rLS9wqLWxX9CyxGkj3Jfn9jZKPFOvocOxnReUnVKOeUihnHuuW567PzjvznD+/WSH
	 wm10Ka8fzAOzFgnW5qpah/xT8FCB5pUYUnzimOSg0Gvzn8hDq45HnlRu39L8FpIAiCdG+
	 WmbdQwG3wR53InftzF7514bhqr/8WNFuICfJ54mGvrQUMRbBD1PCpWq768phsHGtV+nlJ
	 SRdr69zCLq7Vi+nUW+R9frrTGmpM4+vwvTBKpcNQQb0w3PF3xaRhqbwdpkgE5fzNO7ne6
	 YadiLPqDkGeDBPzJHABgeTMhKaNGWLxUD4yXZJsc8NYnQxazj1QgNc6wFL+Qn7zQvaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957454;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WW64Yc82tAgshG8k6Ea9fivBznYraWWqBaVWf8t74zQ=;
	b=NmFW6hv7rmXEPFjh+ARhCOlNQ7/CzdJSWSnZj+5iF/93bWjDymzq8RtBQGiiENdbr1mu
	 TJjSoSPaivL3FvD8Wpd15dlVuEAq2wGQO8xVFhyaZ7P5TGArgQqSiAQ/eGmKkomUK+vir
	 dLTMXW5CDPDaPvJzSqYUBgFEIJHyuWRMtekj0T27hQlexkNymrGHmCSPCx39tnPkRkTlA
	 hVcnvjZFKS3rW6VqJZgjiJ24MTc659ZvBODEj6qiP2yQRmg8S4XMoSgjdCIzRItLdmYXb
	 S1rncVhzK8wqE8e19BGDevEi53BmmYSMR5/+X8F+h7C80m3WXuTP5DKYWxaGiqbAhgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF6D31F000DA;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957454;
	bh=WW64Yc82tAgshG8k6Ea9fivBznYraWWqBaVWf8t74zQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EF2uvy9HdfdCEFsXqzGX/clmBdd0ww/j/8gWiXGYezPnhP7uWWh7ggXdHbImkCF0b
	 J1oQ/HZIHkkoG7I9iAPlicAcjk6etTQec+/eSFLDFPBbFJM1kRc02KN9/+rJm9KEfQ
	 ueYO7HiF7v9+Eo/cF/3D2mnf0XtiR2VInnM3IRh5IFbhOHftGvfF3m6M59mMIIsz0y
	 UyZ5FguFuMUXQOIlLvj1HJKSQ5uwzsAy7k8C3PWwSpmb4jdEpzd3feQhaeZRmRu7nk
	 iOfraEG9tlxNz49+PZnjRJwTrUj+YMFgOutin3xvI8EH3htCRExhYP2+HkFFOA9lXP
	 3uWrb90UjBIrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C3E956920;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:36 +0100
Subject: [PATCH v8 10/16] ntfs: restore the runlist when a hole punch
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-10-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3959;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=V6EpWjfOSBAVHIOqtZ+yAs5ACTYyXEJQYfJSx6/jU0s=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5R57rGrOJv3PsmXLjQ3oTpPSNU1cr/C9Y9mSb31iK
 ntuHk3oKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwETMORkZ1oYu92fl+tgv9Mdv
 nXR3+wa9qEz9b1c/5H7SlxRnSKmwYfif/ebhsz/Pj9naXb7a91WRI0r5Z7RrkIvjnpatavc12HO
 ZAA==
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
index 7dd6a71334f..d8c42a26f53 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6135,11 +6135,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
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
@@ -6148,46 +6145,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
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
2.56.1


