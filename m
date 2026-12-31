Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737099;
	b=ZO+S6qksSFWcy7t6Un2uRAx0Cg+1865D/3RdL7pThJ53AwznEW9wc/4a8dzyFd6u1tEl
	 SVS7ma80VpPYBTbrmjUL76XXUjLxyT35BVu0pSoODEMi6nnnrl9I20Qhc2nMks8Rzirji
	 ob4nHkrM7Kz1xpCiMjsT5eqfBUYODxCrWl5Txi2N1PBa7NqnXayoHtvHMzGZMOeprWO6D
	 ZnL54DuUk8j61dU/4lP0NH67SoH235anCsGmeZgPp/J5WT5XZK97Bsw/sRBYV9yFLKaur
	 kLusCOQHCjlrGnfs0JXdQuvBIGeQZzMRv5JGrhshC40v5KYv6nv+YOUd8yHm/gB20CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737099;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cxKQLzYPOORuncO7ZHD/OiQjLx2Lh3904L8hG6w2GxU=;
	b=cTjHwW7Nn0LFMA0UrwrtEN/EmDk1rb3p8hlgpZKNuh3LC401FGC/lTZOJcdRMlgz3wGj
	 xuswhXDfO0iKkSq/3fFfe05jCLKeWtFrXC/X//ajJJkSLFAS9jczJve4v/QZBrg8JmwqB
	 hIi9vHfjFkM96a973ObCmRS0B6/o+Inx9C1Zr0K64t/ltfpFscyTaTxJDlKkEMiOyZWGX
	 1dvsWxyz1FiAje4yzc7AZXuUioUf8PMSxC4ooOjCGost42cpZYs/YdbJe3jk29mZ2mCUX
	 2Bs8svv4l128CYPKVBLDZVib2mtPvB1Hal6YYMvs9+QTG9RlyWwWiCKphz50F3o/7qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGqHDbqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E961606A31F;
	Thu, 31 Dec 2026 17:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGqHDbqE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737099;
	b=2BHQeusfZGs7tAHb3ovNxNVjPcMYWByIzUa5ksSVLfyL/IUG2MvFn+wQdvTftlGVs+wV
	 XtNh6/jbE5YfdxRiF1voyeh6sg6L25ejJwCa1/KHht2215+Y27Vw48Dete4U48aKcF8ku
	 3mI1NMhZcJdWRGzA/CnyjrcQUjKv0C4DBeI0zyw4GyEnm/LrjXwNJJlxWYfG2WHUKjlqa
	 XOYlxbwY2oQvbdHaFiL8dq3Sfcbt2zIEhrKGpWlVZwALijkIDFbEsIItwHAgSopDqTFor
	 HhayeJu4OuhyhWDQMWdnelYSuplMXNgtsZIcZQtqb08HQf7MFSqAq9wnxKRUUsSikBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737099;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cxKQLzYPOORuncO7ZHD/OiQjLx2Lh3904L8hG6w2GxU=;
	b=qyvWBPkVwmiiaeOzqWhJVBy2zOcuzjIXAgDgy572QkanbWiqe2STiEv7Lkxk/fO/Q4oA
	 2b6Ie2yKABo3Ymfhr3Cs6OWehc9rboMka7N5HtqDUIOQ+q3dWFBxxIwAeQN0e+Q0CCqEy
	 Iu+EHCH3QoPsw9XhmPw5JXkPqYm30F3ZP0xXDXnlRo0iBKtMeCQTrQEyWGkQBDk1soeUn
	 fMZLuC7y2x6S0QfYqEfph6GhAKajUlIxchX1u3yJ9nzzI4lutRpPQGM/XIHYxEOySnppH
	 qO6sAl8+XWH2+5gUXGsMs758EOuI3x4vgBNRwgmiH84i+VpsJTci+KBHJtNyvVa6zdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E512D1F000D0;
	Thu, 31 Dec 2026 17:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737099;
	bh=cxKQLzYPOORuncO7ZHD/OiQjLx2Lh3904L8hG6w2GxU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FGqHDbqE28oTR43TYUvcthUE9pwXK8m6EuJtpBLYuqwGxvCjT5C/hXnCLwnD88TAi
	 f1tyoA5QbXb7BRqIXZpcukqjI2M89cnDhFtJzgw6RWceoXbfo8W9fIBE5kFJKyJrCW
	 VwY+nEhZRxLeLyapdaU3/8zDxWwXIZCIWxD04d0j1vtvMR0oU4KjQiHZ+q/uy4W8si
	 LuAW3G9V28RA7hNSRX7ycp32km3M/JC2j+/KMAOo4dQrvgiBvkVabQzPLG42GdU/XO
	 xEx28E1bsZven6oC+yZu5ucYRSRgTaMDb/8A6N0RdCNfm8359reKTuKzpYNxpFACos
	 RtDW3jguQ7cMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7582654E08;
	Thu, 31 Dec 2026 17:11:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:33 +0100
Subject: [PATCH v9 01/16] ntfs: do not compress a file that has clusters
 allocated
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-1-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3099;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=vDFZtfcs+zhAkM3NXpTuTPk5MEq+7ruxzfsqemWLZB0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznqOvo/dy793uuDVWPv3uVaODXOzeInrXfQSni/4pX
 PX0jEpTRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaiOpGR4UfgoyuxpzmZj/e+
 +54X4rKOo3+njui/9ckLuxd+esu+QYLhn/3bwgPn9eXsjNlVd9tEr54XsiLmptSeaRbzH2xn5HS
 S4gYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Setting FILE_ATTR_COMPRESSED through the system.ntfs_attrib extended
attribute is refused for a file that holds data. It is allowed
for an empty file with clusters that fallocate() with
FALLOC_FL_KEEP_SIZE allocated past the end of the file. Compressed data
is kept in blocks of 16 clusters, and nothing makes that allocation end
on such a block.

A write that stays within the allocated size does not extend
the allocation. ntfs_write_cb() replaces the runs of the whole block all
the same, also the part that is not allocated. When the data needs more
clusters than were allocated, the runlist ends past the allocated size.
The driver then calls the attribute corrupt after a remount, and
unlinking the file leaves its clusters marked as used in $Bitmap.

This happens today when the allocation starts with a hole. When it does
not, reading the rest of the block first fails with -EIO at the end
of the allocation, and the write fails with it. A later patch fixes that
read, so close this first.

To reproduce it, fallocate() the second cluster of an empty file with
FALLOC_FL_KEEP_SIZE, set the compressed attribute, write two clusters
of random data and unmount.

Refuse to compress a file that has clusters allocated. Also refuse
to write to a compressed file whose allocation does not end
on a compression block, because a volume can already hold such a file.
This also refuses a first write of exactly one whole block, which worked
before. Another later patch replaces a whole block in the runlist
at once and relies on this.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/ea.c   | 9 +++++++++
 fs/ntfs/file.c | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index c3066941f37..f9ceac57eac 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -759,6 +759,15 @@ static int ntfs_new_attr_flags(struct ntfs_inode *ni, __le32 fattr)
 			err = -EOPNOTSUPP;
 			goto err_out;
 		}
+		/*
+		 * fallocate() can have allocated clusters past the end of the
+		 * file.  They need not end on a compression block, and
+		 * they hold no compressed data.
+		 */
+		if ((new_aflags & ATTR_IS_COMPRESSED) && ni->allocated_size) {
+			err = -EOPNOTSUPP;
+			goto err_out;
+		}
 	}
 
 	old_name_ofs = le16_to_cpu(a->name_offset);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed348b..c3640e7e465 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1137,6 +1137,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		goto out_lock;
 	}
 
+	/* Compressed data is written in whole compression blocks. */
+	if (NInoNonResident(ni) && NInoCompressed(ni) &&
+	    ni->allocated_size & (ni->itype.compressed.block_size - 1)) {
+		ntfs_warning(vi->i_sb, "Inode 0x%llx has a partly allocated compression block",
+			     ni->mft_no);
+		ret = -EIO;
+		goto out_lock;
+	}
+
 	err = ntfs_file_modified(iocb);
 	if (err) {
 		ret = err;

-- 
2.98.0


