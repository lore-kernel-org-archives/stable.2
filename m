Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944367;
	b=0zQf+REX00vH5j9NGPN5BlUjWF2cf9xv1FQqYeYHZceTm3Z33RiQ1/kCMg1mKFSVzk1j
	 DIYdq6hfi0JpHw/f99aC4D/YTUDJP+JfGDgvnV38R1jUpuF3AjYtrQ6YS/O0j72bD6gNb
	 4sVtrNi2iT2sCy2Pr6f/dq7v18K5M2dtsWXjNzFDEZcCvMwGv76Z5BU1QlGGzxLJLevMq
	 8dfW/db/SQ0F7N130e/KwlTgNG32PNC+bmyvBAYRLIVjdlnXXhdYegwjGsciXMTBPGrjk
	 o8az/jIuS+noMV5J2/b2RdVpxqONqieJLYNfbonxD9Ekomvuin4J7YGM6qtsfHOFbuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944367;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FQIs24EuuPoctSLyt3e4y0FrtrTYW0/YRQeKvPf6kFY=;
	b=DBt9OyeC0//m+8VOoQFQT2R38Qt5Wi432AjmjgaG5BtFc9Z+UnFW0UaCHVdIKkuJq1mY
	 4HXurcoTdZXhrmIYMtYHxUol9Ibl6yRHc7Wr9JkNaA3T8SDU7NJMj3C/rDB19WKDQpgab
	 VWQOsSRps+XcPfZnxYF4S6pgcYnYUnPT2xnm3nTT/qnuIbDaocaZ6C65fUGuJMGvh8Py7
	 OpYqqY296jXuk7XS0dukJomv/lY27/x6aLolUX182FMsz29uj7ctFi3uOEKDqFIZKqJUM
	 d571HekhDnu1gGOYof/Kq7rweM2IalXf+IOAFxZxQ24eau/xtT9GZfbQAwu2g7xYrmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEzPAds3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3793B606A691;
	Tue, 22 Dec 2026 12:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEzPAds3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944367;
	b=r/Umt/9uLAwsnnOVj4SX3m20tBTlD2evnP5ctYZgSRlPYlF6UmX7lMlxQn/Lq6kW3pnI
	 V1RQnQjZSvWLaTo86i2QktLJqpSxt4aFeoA7tQjl+d36XAwxp6INFd+ctP2f+2u9gUDSz
	 ZLYVO7JP37C4yUACNv/vDCg0gNCOOHoGgcQQPQ/+8RiAQHJvO37GGwGAJH+tO75Yr0CjQ
	 n4cnLYCZggAgA9ULW6lloC3hZcM5YtDueAO1xRmDanKnYfV/i4sfrbgkHjKLN40U81a4B
	 cZtHkjkeLTNTJ1psFmcaAZ22IGgW5AiKazwgXxRu1HnaEB3fS2iCYX4EbcZVAXc14/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FQIs24EuuPoctSLyt3e4y0FrtrTYW0/YRQeKvPf6kFY=;
	b=jskcFZJzgUDM4HZ/+HddlVdEC9Un6UKu1N/RvuzdJ4brKUjaGBxAt+7wlPhOECBzeETI
	 fmkiPSe3OW4FX5N91Dai6eJhjYfKBTTwK1iM1mrEKWN6YyY1/G67b9X2eGMARV5U5lnCr
	 GMaFDJOnB+eloPMsJFDPwGfrPi9GdOUn/mqNME6H+/ExrpzEaNiAoaAi72ARoIBvQQgKX
	 JQz9bhsh/Ty9JZrRdNtdkRPGuesn3GRmCJVIsLL1pjUfvsQsg/u27pLv27C2KSFT5yEpQ
	 ooiQKdLRuXKWoG2jIXQplJt4f6zuCGNQ6+jNRLlRQqaGA8lR1EsHFygjQY1FGhW5Bqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A4421F000DE;
	Tue, 22 Dec 2026 12:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944367;
	bh=FQIs24EuuPoctSLyt3e4y0FrtrTYW0/YRQeKvPf6kFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cEzPAds3ir14Iay1LzNivVyHsNe7z/PkxYLhr2MOXgAyvrhfkonjZ8p8eS/ix45AG
	 Za80fwwug+Xwzt6uqU/lYj+1ISdPLJjtYKi2HezMTw0uR5PnmLg8bV+GXTwo3BIR/W
	 IclYkMzRB3SSJ6exHYKMwk9Gf5Wvuu7TXrhZnAItb8Uoi8E/JCABql5PcMQ5NwF0/u
	 apqlnk//A3mZzfVyaqmSk5F+7U6I8GEakv5VauRsLmkS0EIIUNK2ZM/Ndrs/WbTs3A
	 LzyM3okiRmTVbxcnULNbQSNuuTUlZ7J8JVlM8sCbj29IDjsdhWIR+hKW6OatiBLXOv
	 EaXweWiyudkYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4EB5756804;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:30 +0100
Subject: [PATCH v7 13/14] ntfs: zero what a compressed write leaves before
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-13-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2884;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Ax+tGvwHCjxXn5ulJw1rujuG1Jst4wjm5gkYc2Gibms=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEo2/JYc2KvetOdhQ9Yvv7OUl1Q+2+G6q31B+vnWf3
 rKy7NBFHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjI8WUM/92Wzw1e8pZH/VpI
 e2S9iezLw3U5Ikvqmjgq+BicD3zyjGL4Z3Y1NuPs6XsLv0uceHDv139vgwuvJDn3vxXsEvyytub
 rY34A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A compressed write past the initialized size raises that size to its own
end. For other files, the range in between is zeroed first, but not
for compressed ones. If blocks there have clusters, reads then return
what the clusters hold, for example data that was in the file before it
was truncated and extended again, which Windows does without writing
the block.

Write the block that has the old initialized size again, with zeroes
past it, and punch out the whole blocks between it and the write.

tests/ntfs_compressed_gap.sh in linux-ntfs [1] fails without this
change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index ccec106a5de..cd996f4cb29 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1615,6 +1615,40 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	return err;
 }
 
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
+		iov_iter_kvec(&iter, ITER_SOURCE, &zero, 1, 1);
+		err = ntfs_compress_write(ni, init_size, 1, &iter);
+		if (err < 0)
+			return err;
+	}
+	if (start >= end)
+		return 0;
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
@@ -1630,6 +1664,12 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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


