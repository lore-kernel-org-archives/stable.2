Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957452;
	b=p5QyexJjB0x4pnFQ+s+vTw5tq9lM/bJiKAMRJp1BVsibiyA8wstgEjfOeVb4WPoE7duA
	 2RUaTjlPWOUYAMGAcMJ+Qb0t6Qb07SIOtKi5o37mdIBdV777hNhce0KdnK8U36N5gxrBR
	 STpQ+5PBLZa5S4zNuiU1Ht83dYoHWwEZyn1huftjJ0of/1SThCg+VTrsT7q5wc0H0mD7P
	 Y5s4v5wqGd5WNap0a2UWeX3f8NyP1Se5Jd4xp3HvIp8vqx3WDViauZgtwQANb/Y06JFVY
	 hCIsu3APWhbrFIlNnDpfNHRaRNllEqiQRlXVuU8LygfC9J9FPtG4UuSC9drfe4kUBxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957452;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XyYtVl27ZD7+wYdPohpabJVaF3xvhYcRg0vAsRjqUhM=;
	b=Nqu3Ap3sfPRqshtV/KBVovqxZ820S6RxTkui+resoNo9AU1RuMx+qZwa8grnQIcURr78
	 Qu35WNqPzJaalye+ReAy+yrRvu6RA4i5s+qlpiNjvlSv6G2QrPyFcOXuFNgayYUfFsQDV
	 T4nnKu9P1dmkCKED4YvOZm16remILxzKRV+7XbRp41RoOzzlUuT74Ox4llLnoMXS7EubM
	 kdnbPuIQk7ofDkd9yI8DdyssYfIrzdzS79lusGrZLYRzAedw0XWCEOynttNdnpG8P137K
	 W/jZ0Bkw4xi3zWHiRcyUr2HR5fM5El6852guQbUKIas6uopzwuHTeclZTdg2m7vOdxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbZlT0iK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04CA606A333;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbZlT0iK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957452;
	b=Mq9UhzcAezV5dibvB8oaxll68bm28lSHqPAiXNkLqBpG/UW0ZtcJcwRXYi5xEayaoONg
	 rtDj+2lUyLOSqAtblDAPotXy+Mq8Z5zFi9RZx8LIr8vNhKH+nPPl/sYWHZ9CHsdfIlFg6
	 HMYXuBpgMZ1rDtTf0VG61ewLvfYEoWZNUZP07RKBuLtwM7jwjRkiCHKrKY4y+OD7X7wOA
	 VQ3PQcifBQMVYUHEC9zUuhituszKqsDOJJUU2hlWSQuQBNR64RQK3lzbPBivImZKGjZng
	 tggzn0WBMfV9mtDOOPWFAfcijt5dTyOO6PSJlphAbDCRY+zO01F/bTFkA1a+VPLRtTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957452;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XyYtVl27ZD7+wYdPohpabJVaF3xvhYcRg0vAsRjqUhM=;
	b=ZUGJL5vvnT0oK5siLpM7yQfqtJQm1L81ZbiNpMaH4907pH7GoVz0aDi5ZAEJ3DOxm7Y0
	 ZwnkSQuRTYN5zbn96+45jaovUGHDsUlAu+QZ49itogMJr3U3BmnA5klFLjrpQqo4HSjj1
	 4HjkO/GBiZM64D1gSI5GBliX/b8+XH+8ac96vzuLVOpQGu8Nvp6xoUB9/tgumtK1arXCa
	 CshAZQAZmguJNRwQ18yVU5heLmEGtaTxuBAV0hyvkyIgq3NSh28RglxbtVtR1pyn7LZUJ
	 J7X02GSdCQLd0MC+86gY6ojasufMXHCsyC1Ak8Vm6Rtsd1eBSeWmzTSLK6rc37VPMbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2358A1F000DC;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957452;
	bh=XyYtVl27ZD7+wYdPohpabJVaF3xvhYcRg0vAsRjqUhM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LbZlT0iK5n12SDW0yqT7+9aoVNoIlg1eUl8a3PObCrmi8OoY7Qn+uY17wnpA6f1VB
	 XXKho07G4APJCdJtC6m4YMfYhYS899aQH2fsfSFuy0VYIvHWoM7Q1IXJhPehW8wc+z
	 sBpYLbNYtHRZmW1j+/foOfzJXq60TaO/Gh+D0joxsAsmHov5bXBpa9cJsvR3keo/lz
	 IImuzJ5up/ybfqunqKJkRxFZlnXafoG2lr8PUihQSrZVK/wyEiE89rpXtwE1xRa30k
	 e/lOTrduY7I1CjrQkIUuAdMIgVbO8OZ0AfCUj8cQ87aYDRpOY/t85O5kZRO6AiYL1R
	 FNSupzn3YIHFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4F5356907;
	Tue, 22 Dec 2026 16:37:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:29 +0100
Subject: [PATCH v8 03/16] ntfs: reserve the clusters of a compression block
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-3-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2902;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zjhUJj4OBGZKqywy0Mz5R5Ya0lydnTouxULx9m6HuwY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5R63L5hmVum15PRuU5u1di7b1oWP05yVjXQLgt5aF
 nb8LZ/aUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgInUJjIyHPgknDxL1kFYePWa
 +TL++0T/qXAwqU3+u6skR1m8hDOkm+F/mlbU+wbTGUvD34pMnlS+KKxtW1yCno76E82m+S/Oxf5
 jAgA=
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


