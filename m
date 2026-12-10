Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936323;
	b=FKmGniKHvNCY5kQ2k1S12WeYINYOdSFyQ4jVogUXXtrtPtCsQsRl/qiFb7q0HToAr0s1
	 gGhG6zTNFwF/toW0zmZG1u/C5XF3x3yC5hQxl86dIqvUJSNWG6jNKKeO8Elbh1KF2W3Tu
	 AtUDZ4BprZmqDnnPYh+ekeHm5maB+FlfvbVoCX59xncgJ9zo18Kvpn5d1C7AmKBGUDjmh
	 fBBOSPQCJO0lpvfNqIArHI7w5Q8oIBx2XhhX7qOPk5Q8anA8CH7O2+d83aGgWqr8qCiAw
	 cu5aJzA8AUGVDrTLLYXK4ovnZEay4gax4OdLY1jaSI83sUSn4+eD3QgICKe51Bolnaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936323;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8sSHj0K2hQKFS9Ejh0DtXVFmT3fijBBZlMuR1miV30=;
	b=0Hu+MbYavYYSjJfgS5sFeq/jyvtfoivxGp1O+w/ZX+v7z8wrC/l6IlzQmoeufquhUa9s
	 DkOaULVe5A+dF2IbzaD86PiIIr5ROr5HIKM1YsIAGuHCZjhEQWzoEzuYwk5y/eiGg1osA
	 9nF8fdRpGKenBYltx9Vzf2UUlCNkgMCqya9h5l332sGiDijcwJztQF9AKdIggYN/HJuod
	 tVl3doWt92LA1euc7ho3b3GruQ4KWZbCicSbpr7Yokb9l8Xjdaf+iKmffZrJL8hnLXBAG
	 CmMXkTCDeZv2T9TDO4UmV5YO+Ri85MvbHCAaA9ezeesmVPzXKr8j9uJ/qdbjLom4j3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRPTGlON;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B6C606A31A;
	Thu, 10 Dec 2026 20:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRPTGlON
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936323;
	b=jVH44oQeJ2P95TWEsRyzW1bGetiZu1FgIZFooj3vimYeMSPXxzMzX5++/tb7WnJyXSdH
	 T/soBt7jxBc47OHp8/wDROsNGWLdGpgsSDrq+j8Izy32XYrqRGropyP7rGYIjyXjb7ole
	 L2fek4tcprVLFLLdBGMIfD9qeXUMnjCRhVegM3vsbSNAFbEBv8Keq0ApsK35FeOdLRN+H
	 yA8Yq9/Rn0nL760C4Wh4QKJdGt8iMzfOrerTpvcRnrY1aavUAY77/eIn0gDchP3bQZ6g4
	 yjEx8S2DGbiZ//5FTTBBGSfz7ZQ72oR6g69yPjquYuxmuQrPKf7gbGdsfg7gCltgRHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936323;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8sSHj0K2hQKFS9Ejh0DtXVFmT3fijBBZlMuR1miV30=;
	b=Cf7JKIu/BinbtdKWlvw5fzYkc+hLtZG2ASBuaj1n9jdLS31M2Xgky7yQYQPQML7KonIL
	 T9/7iARmQdk2STi8wp1XtpJSch+wujS0I4yoogkvgDTcU1GbDPNxbbDmU22o4YVQ+4iDJ
	 b/n3VlRM8rxbZY3ruPTXpTjEiepIeMho1Dtke1wimWEH+jNe+PQ7yViUFjzg+zdLLMxJo
	 TpgVOxqfaviJITn3RBT+Ptn35AvtSgfQbU+ri2N8dX9HVcL1kVGbocsQqzXZ34QrhGqqB
	 sNPAWSLNsn21ttsbUrrLzQJnkOs7dLdFM2jHmmRnOLa21WQMM/4CmSvcHMnlbgeZpLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B5621F00A10;
	Thu, 10 Dec 2026 20:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936323;
	bh=O8sSHj0K2hQKFS9Ejh0DtXVFmT3fijBBZlMuR1miV30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iRPTGlONylw+9PiOGQGCQd1cyWmDhzf6cIpezzktVn0deR3yr0R3X2bZtvub8nCS+
	 5CjklUU5uSkJg5fqokw3I5UmJl+U0o55UgTHhhApQvuEGnD6RTdBXBbCkIIKR1SGoW
	 zg+JCUU68Aua1xcH8q2Bqsh06CKyogPvgF7COL95fYVw/aeIKcUKNxLFjce2xuvZpx
	 r5X8jVmVyl5kQn6hhC6qotM3p4XXe1zhWl2UIuiiLj/6QKxSBSFqINCRYbn2DkYtcs
	 h3QJks/17Frt4c1WicSdi9nD26MO1y5zm0VBL2zUc7G0dAfZ1iqQfLKljuRNoXu3SI
	 nh6n2b+ULIEcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21E80522FD;
	Thu, 10 Dec 2026 20:58:42 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 21:58:42 +0100
Subject: [PATCH 4/5] ntfs: do not consume delalloc reservations for
 compressed writes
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
Message-Id: <20261210-b4-ntfs-compress-fix-v1-4-e47c6b90a93d@proton.me>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2077;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=4sMy3i79VdL6W3O8iOVQM6Z6RWd+TldRAkewG52wius=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxpofqnSVcOZZT1JzXoBX670S50a9M+No7Nh9Sr9hi2L
 rrnW9PYUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIkozWBkuKNhwNNxuPs835zZ
 ledMwy+cu+CQo7a2aPYSnlLXhT4TjRj+u7rO3v7G9Me534/fpgfPL5mif+L+vba0v5u0JJ/0yPg
 eZgMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_cb_cluster_alloc() passes true for is_dealloc
to ntfs_cluster_alloc() as if the compressed write were writeback
converting a delalloc run. Writes to a compressed file never reserve
delayed allocation. They go to disk right away in ntfs_write_cb().
So the allocation skips the check of the free clusters against
vol->dirty_clusters, may take clusters that are promised to the dirty
data of other files, and then subtracts what it allocated from
vol->dirty_clusters, dropping those files' reservations. Writeback
of their data later fails with -ENOSPC and the data is lost.

Reproducer: on a 64 MiB volume, a buffered write without sync takes all
but 16 free clusters. Then 512 KiB of incompressible data is written
into a compressed file. The write succeeds, and after sync and a remount
448 KiB of the buffered data is lost with 4 KiB clusters (504 KiB with
512-byte clusters).

Pass false for is_dealloc, as other allocations without a reservation
do. The compressed write now fails with -ENOSPC when too few free
clusters are left outside the reservations.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 485c202565a..e8000b4f2c4 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1366,9 +1366,13 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
 	if (!rlc)
 		return ERR_PTR(-ENOMEM);
 
+	/*
+	 * Compressed data is written right away and never reserved delayed
+	 * allocation: the clusters reserved for other files are not free.
+	 */
 	while (got < count) {
 		rl = ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
-					DATA_ZONE, false, true, true);
+					DATA_ZONE, false, true, false);
 		if (IS_ERR(rl)) {
 			if (n && ntfs_cluster_free_from_rl(vol, rlc))
 				ntfs_error(vol->sb, "Failed to free hot clusters.");

-- 
2.56.1


