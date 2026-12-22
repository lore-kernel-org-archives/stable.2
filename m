Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957455;
	b=GRxIgiJfqlMZ5fuTXYN3yFfcJ0KieauIjqeqguh+9ik06OpJysYNaXhIjKaroqAGRuVx
	 QBmRfvm6nkQvdPDPUPmzdSlCaYEL7p+dBZZDyTkNbjz8w6ClNfzvnlLEjTG0hsMCQmlm6
	 5D+xN25mkjqz/yDLmfgXbOd1teTOTfJrnd/exeAKOGhkjlEBVNb71CINclYJcEn6vF7Lg
	 x27WIlIMGfJTacx+aQ+uotrI+Dt1lXvzEvmU8UF+dJSHhrhi7k5EzLoGzTgsQPenfB7/j
	 GpAu8aOOlxFAIrr578utJcna407PgDAE2arZI1AkxXwS675o0w45VB4o0uxLi4Xkjrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957455;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KNJMPijBjEezf+FnwI/NfdtakEjD89dmA1KzxzQPlv4=;
	b=XWJnUtA9ByR99aIlHRoQ6WYmmCc+SrCQXksDCkKU7po/NYCrUANrq/6np4GaoeGa38Cl
	 TKXOUepzh5Ghv/vLNl7hkYtsgcZH8bW7hecNVQoBVU3nYzb/7prrQP9K0/NwY25AtQiOZ
	 f4eVgDVJrh0fXS0fW1CNfosRy14OeBzOv2x9wOTNnD9vZ5GZVbZwv4Iv5I8epjU5tAsx1
	 uNISZDodHQnCJX7QM/ty0YtuKsuQ87Fwr2HYd27dl5BQlb1h1BSPvr4Q5RSXjgLfbL/Z8
	 eKYcKQRwJYSdznPedZfmYFbt1YYGKITX9NDQEYaJad8a1bfrE3CfrNj5TVnN832Q2iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrlJ7o8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3436606A33D;
	Tue, 22 Dec 2026 16:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrlJ7o8m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957455;
	b=PYNydRhcMACUntCvmrk14nsMuI1WQ3KyV5WCr3BUbvTmLNpgRGVOlUTHLbmn+UTGAcpF
	 UFS9XhRi21zWH107bjOISCCHK0ZGndRMR4NlgIFLibnzlt6DEse76tacS6oV2q9Tq93Qb
	 v4d2V03xNTezxk0TW9vMw46lLSAK6YDkPvhcPoQqTTzRMdqVuCQ8tZ6DdoE6pDV6ynR4A
	 SEscHnopxubl78+fj5t0hELRphrR/vUFvX69ROZ6MkNOTgc8SHF53PpgQHYxkCmm9K7RV
	 xFEpzaa1D9N+hq2IGlRk2ggaCDjysCZ2H2oS3fjhD0przV8D0OANMWAdrXbnQVt7UaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957455;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KNJMPijBjEezf+FnwI/NfdtakEjD89dmA1KzxzQPlv4=;
	b=BZw4BTahr6w/vRqfce9yS42G5viYScwKIT/WsexfXXKRp5O+MMiHUsORL9IsgNVbf6Ez
	 /BXsEW6Xy1H2Ths8gm2xfiZoFMrpNDK5NIkzr+YSDSOUwN8y8NsIDp7v+hozh+e2aqGrC
	 cunChu7DzkjtQ9o2KbZtpwC9C266nNHsihP6vvT19i9X5ddmuk0UCgizuj36TTbDdTQjX
	 o+BhwKbzSvOwqJLAThoCpX0qGqG0gFG8IHXlHX0SlpLYFLF5V3t5gz0A1VVnDaW56BwE7
	 XOVpfG0j8DNDCDD1ljWsCqEbP1PPQLxWSePBzi1uyTJwXSX5U+Zd/jLrs8/pU8Ebi7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 376121F000DB;
	Tue, 22 Dec 2026 16:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957455;
	bh=KNJMPijBjEezf+FnwI/NfdtakEjD89dmA1KzxzQPlv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RrlJ7o8m9CbrozXzRbQL5fyrug4Gz6b6gbNSMuHAXKMwC1iGa0YTr/7k5XcoCshR0
	 fZpgnTgvcMTy9+IdadRqw0DfbhTaNm09LODkB609AppNV4JHx6gNLDjgvUjfpg1Q0W
	 c6zex0JIJqPGsDQvdBSfCwXJcdZvGxo0t2lmzZcsthxlgXznc/BY/12SV+bHBVJEZp
	 Fe3q/dAZaYfdzlLep1sZB5BjcJy0sO1IOKfYBnGN0BJ6wngIO8I+3mdIdPqsUzitgJ
	 WNv4UJjtUB2h7SQnOM7izfU10RjcVdZrQtojFdNLESGf+njB49Kr6qfZNzM7o/tJ5t
	 yo0ITnFEsx2EQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B87235692E;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:41 +0100
Subject: [PATCH v8 15/16] ntfs: do not give a small compressed file 4 GiB
 of allocated size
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-15-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1561;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=gSSCuD8hDXZPgu6G112eWSUtJ4G/HgP0tdBRYgEahj0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5Z43z79YcoV/qf4q5zXZj1m5lrYc9pTIVp61h/+7+
 47p6wo1OkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRiWcYGf4+3v3M0eWAXlHp
 LvHWvxX6CZu6JLe/3vO9YOJcN9G8sIkMf6V6BYS6Pk/Y+1rnxCzvB+x1OzMr492+bN5iuPznQY5
 sPRYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_expand_for_write() rounds the new size of a compressed file up
to its compression block. A resident file has no compression unit yet,
so the block size is zero and round_up() returns 4 GiB. When a write
makes such a file non-resident, it gets an allocated size of 4 GiB. No
clusters are lost, since all but the first block is a hole.

Use the unit that the conversion sets.

Reproducer: create a 100 byte file in a compressed directory with
ntfs-3g and append 700 bytes to it with this driver.

Fixes: fbd74e665e18 ("ntfs: file extension before write submission")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 1d900eeb45a..65bca709ba0 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -858,9 +858,13 @@ static int ntfs_expand_for_write(struct ntfs_inode *ni, loff_t end)
 		return 0;
 
 	if (NInoCompressed(ni)) {
+		u32 cb_size = ni->itype.compressed.block_size;
+
+		/* Not set for a resident file, which has no unit yet. */
+		if (!cb_size)
+			cb_size = vol->cluster_size << STANDARD_COMPRESSION_UNIT;
 		if (end > ni->allocated_size)
-			prealloc_size = round_up(end,
-						 ni->itype.compressed.block_size);
+			prealloc_size = round_up(end, cb_size);
 	} else if (end > ni->allocated_size &&
 		   end < ni->allocated_size + vol->preallocated_size) {
 		prealloc_size = ni->allocated_size + vol->preallocated_size;

-- 
2.56.1


