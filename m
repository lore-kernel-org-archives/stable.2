Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899137;
	b=gN58AFNi66HHJsFddhocuDKB8mj7xEDVx/xs6ofMkpyWXW7pXvfpVwtDlbgOolmPMDek
	 1ZVO+ljLc9TOR0YbAL4jAiM/gvFrSZCzrahysKPpkR6lyBfta4v0frIG7iUifyTUkxHEm
	 QAlnrnfES+/w6zkEuva1hLqSDN5/w6T6I4sMeMYnFXA2R2J39qRo3+xQK/mA7YNfxq4YL
	 c2sjBcG/c/7IDdpzxkiC1MXb7ThwoQt4rJ+4UCS015tJsVyjM9jK2+CDiTM7o0bsU8Vtv
	 I9cbJbaigx130eqQkLKNpU0LyHvoEbilWeovnLzxH1kaw5LAOvcd/h1LDdywN4yALKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DRK+XCPPgkwiBB63oM5VQavtRyzBX8tioLbUdaiwmUk=;
	b=qYDr7JMQMDzsnt6ATUZXDhKL4ws2g55nhdLy7oTLXOfnV6OkSX3YeClYIPsKgHpxq6vk
	 Hcv+Iy8YrrVvCYiU4gbGRQZVGfXa916QN1/U4ox6ZwCcKkIAI+bP6wsqcz2s4QXlvMfPf
	 L5D1VYrwgtIKIELUF6P2L5r/llitXoHtF9uH4WUsGQQXw/i7r2IWZSMUgETSD8PSNmgup
	 PaAsUNx4HVRRppX/NHAegawB/iriQMJ6jXQHBWdKc9qg4gHe5xSZXNQzyP72n43PeRaYv
	 3jgglcaeRa1tBD4ZRre/3xB7+1xfUMNurJUrHJYd1cnwEkgWWfk+wtRHzXwjcF5vDnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F2/WS62L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61359606A339;
	Tue, 22 Dec 2026 00:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2/WS62L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899137;
	b=p1gjKRtaOm5dsZh6llO/WyC8f5s7FZsB8osvwNGe2Qst7wsZv4IdQ04EoYI9S1nt9gqq
	 bDf2SolHajmJSYB1h+6Ip2H+4GjUhfzYs1YY/KHJkYR0FyvRC1g4oSqWD8LEGleKHzPIW
	 I8bBwH4bdW2Lu+g74a5sOoOddNLchSfq2uUr2setFxkoDitUzxuBHdgZZEPQwvvVj/WL3
	 vCLCgVb72SRz0kE5DhM+EttLE9x2ue9l+eaXS7EKXwBWMzLGzmnRicdouB+W6/+jWvR8N
	 tPEVeNMvSHYyAtW4BxIRtsZL6SC8xZdbhywqkvy3K9p2FczrBsdjT28UwFqzGi9WWsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899137;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DRK+XCPPgkwiBB63oM5VQavtRyzBX8tioLbUdaiwmUk=;
	b=Lcarr7+gxw4OqSEvxCOwm7HWm6vdlvgTPH/QSv+oGMVQbCu9mgwjCVwwpzujvpv3Quk+
	 TDVQNF8KzzAUvjy8jqKqIrIV5QXDOxFZQGcVv2S/owWBZhmUQ8+2pRDCORl43sAY1ef+B
	 S6n93nIhrPZgB7FmZml3pA3rqdFdYE4eP31ZztG4StVLb5x8EdRpiq8qZPlPH0KOz1oce
	 OP5XhE+Xj6H9XWLZP+76xZsq1bx0AoEWuqXQpWVUiqOUJoSvjVWZSsae2NWQdd7h1Z9Pb
	 PV5L3dLE1ARMQ30z4/4X9+LDVyVmNqDh7EwPDB0DxNahtnGu6/nl8MOY5M7V/uaS1sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F6AF1F00AC4;
	Tue, 22 Dec 2026 00:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899137;
	bh=DRK+XCPPgkwiBB63oM5VQavtRyzBX8tioLbUdaiwmUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F2/WS62LsgCr4Q9w34BRHNY19aJP4q7LxJ1ZtQxZm3WsNL+gZt1y4xKbh0DUQzgmP
	 bIVJ2KYwVyjNFGAFY6WiGz56zUOzAxR/8FbKIpPIoqCRcoVUvndt5JC2947oeV0yNv
	 TQ6P7V69UYoCJQAkfI+2zSDe0wIs+tYHAeeOOEStlVdnM6y3b8KtIeQz3FTRRUubDX
	 wqgwolR4f+yWZLJwOagoLw25IAtomca+19giIOANUEC7Z2vCvWc3ZsupeyU9TCsBb1
	 HnAgjD/qMz73KuMEffx2OhQ4fiyEwHmp33K49VB0QxVgIsdeBuult+0u+Xh/6gBwJq
	 pzHRsGM0IUa8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B428556545;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:40 +0100
Subject: [PATCH v6 11/11] ntfs: reserve the clusters of a compression block
 before allocating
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-11-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2887;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=tx3N/6XRxZHGcM2OW3hSVYm9LJjKjLfHAMzKcrFAPIE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw9UPWORPbexZG/T8kUlHpEqTbrnUPCGZFUvmaKxcu
 PLrl4qfHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiIXSXDL6aT8zS+Mt7l2/vg
 5H/tDIfvDIkFFmrrdQ2vtKdfWbRHaj3DP+UOeel7THtjVVvWFGplXn+xZ4nXOgaje7dOLvf7f/7
 qZUYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_cb_cluster_alloc() takes the clusters of a compression block run
by run. When several compressed writes compete for the last free
clusters of a fragmented volume, each can take a part of them. Then none
finds the rest, and all fail with -ENOSPC although there is room
for some.

With 40 clusters free in holes of two, four writers that need 16 each
should always see two writes succeed. In 141 of 300 rounds with 512-byte
clusters fewer did, and in 51 of 300 with 4 KiB clusters.

Reserve the whole block before allocating its first run, as delayed
allocation does, and take the runs out of that reservation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 95f65810a6d..d69d2df4e31 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1353,7 +1353,9 @@ static void ntfs_copy_cb(struct page **pages, int pages_per_cb,
  *
  * A contiguous request returns a single run, which can be shorter than asked
  * for when the free space is fragmented.  Ask again for the rest until @count
- * clusters are allocated, and return them as one runlist.
+ * clusters are allocated, and return them as one runlist.  All of them are
+ * reserved first, so that writers that compete for the last free clusters do
+ * not each take a part and then all fail.
  */
 static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
 						     s64 vcn, s64 count)
@@ -1367,13 +1369,26 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
 		return ERR_PTR(-ENOMEM);
 
 	/*
-	 * Compressed data is written right away and never reserved delayed
-	 * allocation: the clusters reserved for other files are not free.
+	 * The clusters reserved for the delayed allocation of other files are
+	 * not free.  The lock keeps the check and the reservation together.
 	 */
+	if (!NVolFreeClusterKnown(vol))
+		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
+	down_write(&vol->lcnbmp_lock);
+	if (ntfs_available_clusters_count(vol, count) < count) {
+		up_write(&vol->lcnbmp_lock);
+		kvfree(rlc);
+		return ERR_PTR(-ENOSPC);
+	}
+	ntfs_hold_dirty_clusters(vol, count);
+	up_write(&vol->lcnbmp_lock);
+
 	while (got < count) {
+		/* This takes the clusters out of the reservation. */
 		rl = ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
-					DATA_ZONE, false, true, false);
+					DATA_ZONE, false, true, true);
 		if (IS_ERR(rl)) {
+			ntfs_release_dirty_clusters(vol, count - got);
 			if (n && ntfs_cluster_free_from_rl(vol, rlc))
 				ntfs_error(vol->sb, "Failed to free hot clusters.");
 			kvfree(rlc);

-- 
2.56.1


