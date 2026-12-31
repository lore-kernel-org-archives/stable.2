Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737100;
	b=PhZ3jbgxxH0EhIi2MAQixG0S+EeHTZFQYxM/PW7k3SXnSmuaKmU2gKgL5+GoooFYl/+0
	 yXZpE5QW5cIHCFirDl7uwwEhP+4SgmUbwIbh64hel/UKy7JJKxiYvVNwk3En0CJ2VfRBb
	 MFoRoh5JKvzdSH/sgwYVgVQbNhrLeA2jt6kKwASEfXXAhS52CCcjFseeihovrTMuOeu4j
	 Hl2YEDgE9xj29h6BDRdwHgXoPguJLd899t7P5g611iG9RB3Vm5JFDAfIhPNhSddqObi7t
	 oYHkhwqTEGWx+2GYA6kRKJfPnJV1c1bBUxFO0f5g2iK6EpRf5rysmcOqqTYLC/5h/hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737100;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7cintfPCnzZw+l83Hx9/JjoN4sAhMG6S8HNSIRjDBJY=;
	b=2lW1FTqFB71tSwNRFT4zf0nKJvuv3nJ4Zlxjb5+gnq+40Mn9zAi9bUPIl/Um3AGBMgwc
	 R9hQ6FDwBcCyaTbgLCUZeeOf5q9kidLoGNVX6/rRbpmtQr8g5XyKRld83cEuqVST1oEwx
	 Fjf/RG+I3Kykz/DQMG/i5bYZAo8MHWTe+1k77Sl9mRCyHMldpzyOmOmZErMEavl+DJ+wl
	 g84mWS/XsuWZHGhrU0yDDcaogdGwvUXVlt7g0K7WLkEdcagtlq9MM8dNdRwO6acobpeNb
	 P+1jsYS1HXIlLEugE+uQFGv6ML9XAiIDFS2uHvqaytUTWmJ7UtO2hGb3+1WxEkbRHqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsbqA9ra;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBC9606A688;
	Thu, 31 Dec 2026 17:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsbqA9ra
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737100;
	b=Em7MT4sZu59YSFglPwzzbCH5hvKfInV7hQ4Ne+pHoRFrY7nP8OcJj8vbozNRbEWBe16N
	 Hy/OezkikwnWAbSuXou86CvnUf+MKg7k5dJy0PZjx0vsJisr0XJ7BCgcoVlPuEn9ojEzS
	 C1W/3y0jFOlajUtObLnvQ3RmxXgn01QZ110RIex+6JfcGGaxYngL/eLl8EYruxyA9P7jt
	 ilWB7hjLASOb8peMQkB8uiaZZR3psrRLeUcXw0te4NJ6WYvAItYsDa8uLaeCzuaHwHfKe
	 xaNu5UMslCnrQhi77tGkV+/FJa/UQ7Vd+WNtjkYc8g3gevno6JoiT426Ml2QMzGcRJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7cintfPCnzZw+l83Hx9/JjoN4sAhMG6S8HNSIRjDBJY=;
	b=vRxh0VC0vvzmOdBcG+J5GXmgtX+R9FFuH4R2R2Gd6cKV9K7J55r1uIdIt0+XMFC0zcZT
	 OuCdZyTEU3zCVHv/b5YZSBkbd4EyvfoZsgKEC8wfow3UDvRQ8E4xbNjB96Wxw5ryZtiMv
	 05HoBlT8waKRMR7SjzEHA9ARLkJpP2Gi/grV6V4yGYr0ZqLflI6DO8NBVo7lDHToqAg6I
	 yo/nmeNRhXjmzjrkGY1+pYn49yl7L/u6UXh2NQqXF1xjqgNcBpiSfB+0WoRmhYHQC2aaj
	 6v4/IMKJ/MWyla1nhjNZg1P0SfOaPoN0SA1wnWV+Tc5lc/bY8lUhAIx02Oa+3aLv+Sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C37081F000D0;
	Thu, 31 Dec 2026 17:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737100;
	bh=7cintfPCnzZw+l83Hx9/JjoN4sAhMG6S8HNSIRjDBJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LsbqA9raW51mDF0wBiPdyKj/+2MLISOUo5Ak3VY24m82G9aU0QQRrzMSpIGCEGIDI
	 f83UGMby15itiLYNyrSQgVyVgr2T3qwjRcLn/5ym60gXIlHYWtYAa6Gag8Pb/Nof4j
	 gTFxDN5ffwaqbetrP5RQKORLW62cRzYtUwcZKK/EnKxT848MDYuz2bWN39iB2fLgnh
	 +apsR561F8SJW/bNJ6rdfdlQVtZsvI9LrFrWnV6E2YU1KPY2VkqbIXx+xOeCsy6OYu
	 bNf5ZqzzgdnuXccX6S8lGN8IyN4fDY/a5RV7N8qiupFp1vfEZgOFGQ8yD71LPlUEut
	 jX5QLCcyANWTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FCE954E10;
	Thu, 31 Dec 2026 17:11:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:36 +0100
Subject: [PATCH v9 04/16] ntfs: reserve the clusters of a compression block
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-4-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2902;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=bK3vtd6mwugR/iYtMm30YJEUFtwLO5uDq+D66n+hfGg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznmNa6zx+VeT4JWkvvfYsaCYbo9iGCz4suyTdaxMyw
 9/VP3nbUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgInMncvI0FPw8sI1r0UH7yfu
 6liX1V104lI3W4RE5eE7q8tCldaqLGNkmHSv0/tOxrXI7ZpTCt20Cpl9j8w4cPz3g9UOD6TY/2+
 9xAYA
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
2.98.0


