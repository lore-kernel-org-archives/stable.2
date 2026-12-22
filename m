Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944363;
	b=1rPdxgZVq1HWQyF7CEe01CjIqjRURUvCNa3IF8tpszIFqia5sS5y1Hzp4tgYSh8JCJiI
	 MnBI4Uwh9jnSMfMiFMA1Vj3sXcxYVSECls5mEVtGmGvbUtmAcZqljVaNiyOqPc0xRkqve
	 c1PtE0ZrAhFoUZNXy18Jy+HSVcSV44645AZ1R8QZ1I808LVdj1AVgsZv6MLY+LfVvVS9s
	 k30yCNHEY/xzIHRzKj3OGwes1h0zO39XLr1SwEJa/Brv12kzp8U8SZB0KX7Iih9qCQRRV
	 ZuRfLe+U3hKRN7e6fkgLTn0pRgbbAFG4FcE/q7Q0fefyN6x4SGuNtsmDq2FTC/FoydQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944363;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XyYtVl27ZD7+wYdPohpabJVaF3xvhYcRg0vAsRjqUhM=;
	b=m6mDH8dUMhbgvTBcU0S5GWk1Dq6XszganhhvjtaVTd1jXBhMghj5J3Ac8YFnUtrEmcTH
	 sEsDeRBM2eSQkcSD4MHcdkRS74M93oY4hp+u3hgChYsj02iTe6fQcPKsvBbsAnHsmyTTP
	 /dtzppdWZB4hOEqkBZpQ1zoV52ayZverpJdVlnV3xpxfvFhsAUcHzUHTFNSv478kYoBwJ
	 3FbSWOizX9VMdqO2LNjkhkuezpvLUYY2frIGKSuFMnFg6lsx66lcCKt6F0YVW3JPj3ZjE
	 5HCysHoGAee5Wnc0ljX1MCpNnoKkNQusnNXyn3d8/Lisq/Rl9NX0F5467p/pkk/2syw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdjEjXR8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C946606A33D;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdjEjXR8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944363;
	b=UycT/Gy2DpJyw+5NUxyaslZgcVzv4H/8WNcEJhj2DWD7umGv4aZjAk3Cl88zj1V3TAwE
	 D5ZZMoEILo5lrvly3+eakvk7ySIHZfYCYOylGKAt0DfCg5OHVlNmgXgXs30PyKZjH8YzQ
	 bzD04MnqILcBlH+ZIb15CJs4OX4J4PSXDpb/wOKiefAyIH6tAhxkdEXy7oXQBqfemfJc4
	 8GHqAPyeOjzEkpVpsmgex46s9bLwIWkqTNMo4TJJFWR/sKzX2eIjnB+pWDMwl1EZRpbXM
	 acz/2MQCg4NyOSWftsRYrOpyDAMLR+gD9/b3J0cQWoSp2P9KTRzW80Ha9HpD8psFUJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944363;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XyYtVl27ZD7+wYdPohpabJVaF3xvhYcRg0vAsRjqUhM=;
	b=t6UQLO3oVR0NtSJ7oV8ER/7r1m8ic8Zi+bVLMay1s2/LM58MAkmcy6V9VfCzSFBX+KXG
	 SDdw4cI1LjCJnbAxzFHVk6Jd+jhAkGsC3df0q2/xKSzATS4obDRLVd509YIB7v9fSYps4
	 PD+Y1Mm8UAfyNUCCSjNCM/xYQwG9T3qKQH23Ml6rwFAghiqTrB4G8MpwAFF9Y+jhVlqtg
	 UJJKTGBROeWGfuqUGyGgNVOWrLezQP4/PCkSW1lXtCRLxuui8wqw4tepxyMKdab2r2q0/
	 K2bqGPssdfaxS6YztzxC+M71lBKCU5YoZZPb5EH2zTQNufXJwO6mOpN/LHpaRKqqZaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F1E31F000DE;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944363;
	bh=XyYtVl27ZD7+wYdPohpabJVaF3xvhYcRg0vAsRjqUhM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bdjEjXR8XizIVI2odfkOvMUsNX68576sE8m/EY/uGRfFfrMbENj0Jxt8BlG3PNpA8
	 A550VxxvI2f/nNuIMIWa/g6eHJJ/zM+kmYxjt89agNUuxINFupVIe3D+aDLhQRr3Bn
	 3JdUMcjV6tm0J3ECZG9aU6bGAwV/cIMSiy772fvxupS6FLUlSDFXe4ebzOnPVuuzIi
	 E7rkE/P01edMFLxvybmI6ehoEhXIUt9olC2K0UMGENfa9HvEEwI5Yt7B+xcdu0tlKg
	 MX9joCbiGQ2PzbT7V8JID2PSyppIgJzgSjSH3sb9jkKeciGr5qokcyZG7Hc9Q/Auap
	 afkMPatEDs4fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FF38567E0;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:20 +0100
Subject: [PATCH v7 03/14] ntfs: reserve the clusters of a compression block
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-3-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2902;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zjhUJj4OBGZKqywy0Mz5R5Ya0lydnTouxULx9m6HuwY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEvV31/ZIrMu789ZT8pF/fv+xf7wanx3f72JzKuVel
 hbJNjuho5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABPZsI7hn23dzdf8gqnLDZz+
 GS25q/nlh232m8jK+0smP76SPv9ocScjw5wj5vrzeJ+uOunlq13weY3u77hrj/dGzPy6UZjzFHN
 JDQMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Since the previous patch, a compression block takes its clusters run
by run. When several compressed writes compete for the last free
clusters of a fragmented volume, each can take a part of them. Then none
finds the rest, and all fail with -ENOSPC although there is room
for some.

With 40 clusters free in holes of two, four writers that need 16 each
should always see two writes succeed. In 141 of 300 rounds with 512-byte
clusters fewer did, and in 51 of 300 with 4 KiB clusters.

Reserve the whole block before allocating its first run, as delayed
allocation does, and take the runs out of that reservation.

Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index f5317fbc51c..79f81ed7924 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1348,7 +1348,9 @@ static void ntfs_copy_cb(struct page **pages, int pages_per_cb,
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
@@ -1362,13 +1364,28 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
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
+			down_write(&vol->lcnbmp_lock);
+			ntfs_release_dirty_clusters(vol, count - got);
+			up_write(&vol->lcnbmp_lock);
 			if (n && ntfs_cluster_free_from_rl(vol, rlc))
 				ntfs_error(vol->sb, "Failed to free hot clusters.");
 			kvfree(rlc);

-- 
2.56.1


