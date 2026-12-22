Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944366;
	b=Nby1M0Db9Rnuxjjc4c5BmeDH/E02w5rX0Lsfm2U6ocPz9acxbB7vr8ViJqDqog+1DUSb
	 mMZ5x81ythCsH9U5L/vaxxtIZPJkbtGAsyA1vqx+qZ2z6hE1mEg7S1ep0P5zpncKoZ4Wu
	 82Fnyn9Ps80IauZ4mdAwHCKeZFdv6i8icuj2g/RrbDVlk1bExjG+9+Lx/Rl4bxjFC5wzX
	 CgJPRF5fijyQm/8/f2r82rHz+U547UJz1CBvWuHZQr3Q5+ySoljhRifZvy4vbkVYYKcQO
	 ElRPQu3hMSAVN3saII1d4JO5RyFPyct2ext3GmBcW905UgsHSHx91yH+JCRRuhZAY3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944366;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gD/HJr5x/stDkrzdvTwg4kxDzS/zbFrPIumLulVcD3U=;
	b=tmVuCNMyQrtoowg633dVX31SXwzoD0wHenfMcBR6dlKDCZcLSfYVQI8BFM/dJ3Lo5iL5
	 AHHR9VcWXBvYOAoBOJrn77iwuj2nV4QBzBJ0GHrM6QYtVysaQcowDNTM0HhthHZP4nKbQ
	 y8QqYG7h7KImanp3jUMeQkTgvOQYOd3nGQXEHJZ2jF5SPTF4W7NUHIuUb6rjMXwe+Tg4r
	 +3NW/S8ZsNAJX8pRKJh3H1558Swu/lXErtsImezwirmR2lZRal8EM6VoM6JpUCCYrfUC/
	 MRUz2NCc6l2sJFNXaWOIXEXaSn4qg5rYczpHkW5gHZDHPaHysBrdYdsdNSj9aMnp5AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eO3FHf6d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5840E606A6A3;
	Tue, 22 Dec 2026 12:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eO3FHf6d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944366;
	b=e5FlzY50d5HUzYS1voc6ikkP1Kca7Sn/9TiQkM0J7KlsPOwDDtgnCayf2iMw0x+6QPsp
	 TRQPS8GqOxLdroaABymOG5iJzfSOtA5hXh41mlgtw7HrK5CkDJMLUA5MstFUwxJQx6kug
	 1GCxZzhra5yic/Da/r+CMm7KE0Vd9mTxxo3mNmgy+7Fg5OzBS4iCZ3/cp0F8B2ln4eg06
	 fxRuzoTtQJX07BHFQoTIqezCnL777o7R4ISJ6NlsmFEnE/bRxKZz+Xx2o33EjCj572l1x
	 WiQIIDbLWMUUsEl4o2kYKDv7g6qBtZJySqy4eT8qIaSo27nPVJQQDviIdLksfLpQeDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944366;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gD/HJr5x/stDkrzdvTwg4kxDzS/zbFrPIumLulVcD3U=;
	b=WUTkrV3DEeljmO96XXpTYZ93fO86IT8rXfN+XRIs1LEkySSGy0xcpPj3/jgdiTik6qTy
	 SfcnVxN24QEF0V3If+q+XgJkKCRJKgHEFj51wOpjNv1dYgeYxMldybqljg2hu/uDqauGW
	 FJchHmgBj38yiB6KuGlMj4rCN2TzCK/OiErgxXjexrrn8uupgd6zPDHK/wQu+1/0KTneF
	 9SuDseImetceiG35Xv4M+IP0l3zzBPgR1/rnfVjW/j2RM7QCWsetDt6dQfysxVUgMCMaF
	 kMObKHg4FxvRvsns3mHvAFwEPZxoHInZuqsSn76NflurrhpjK9LkmBOyJzBWheaJneQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D0A01F00AEB;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944366;
	bh=gD/HJr5x/stDkrzdvTwg4kxDzS/zbFrPIumLulVcD3U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eO3FHf6dCsFjMF832l340/QgEcC+KGvXM35ppCKt0N7DGP6lyMQI58U8Xnzp2wQHX
	 3LPqQxz5Jw3XedUTK9/YBQ6VyUgAODG46nqDpxluCC7ohxOrqjpTpTymzML3bEDmxb
	 FsUzVoS5aM1MdxZZwLnYVPwuJYrE22XeYYjsb6M50nf4Xf1NqjV3lM2iINzcDrs5H2
	 EjZt0/0/PxUU+w800eIBln/YTA0Run2NGtWVu9sPenbFqvWBdYm2j0uYjGuhS8L+ru
	 mdH/E9+1DW0xG+ToxM2LOODqARjIOBp9uzXZU8zmmJjLc1bwMfKp2BwzkxpFfF5RUx
	 bMB2pKwZPiNiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DCC81567FC;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:28 +0100
Subject: [PATCH v7 11/14] ntfs: do not write uninitialized pages after a
 short copy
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-11-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2751;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=MPRMjgeJtCqWwOE0vfvOteO/WeQgxMkY+Q7maHewiZk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEo13arUrjDa5W2+TWJ/34EC8Y55Ju6J/yA2O8kvH5
 Fa+k97SUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgInk72Rk+KNoKFn75H/R5XMR
 Dn/3mCTJzaoM/sJ21/pU4qMFB1aeimX4Z1G3WYBN+cVqx7oVF9I3CRsXKXYlm18PVhaft0Rwz40
 OVgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_compress_write() does not read the pages of a compression block
that a write covers completely. If the source is paged out or unmapped
again after fault_in_iov_iter_readable(), the copy stops early.
The block is then written to disk with whatever the rest of its pages
held. The next round usually repairs this, but when it fails with
-EFAULT, the file has lost its old data and can show memory
of the kernel.

Start over after such a copy, and read the pages first. Also start over
when nothing was copied, instead of failing a write whose source
is valid.

tests/compressed_short_copy.sh in linux-ntfs [1] fails without this
change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 5b676a77f3e4 ("ntfs: skip reads for full compression unit overwrites")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 41de7f5b7a5..581d4536a5b 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1627,6 +1627,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	int i, ip;
 	loff_t cb_off;
 	size_t written = 0;
+	bool short_copy = false;
 	struct address_space *mapping = VFS_I(ni)->i_mapping;
 
 	pages_per_cb = DIV_ROUND_UP(offset_in_page(pos & ~(cb_size - 1)) +
@@ -1664,7 +1665,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		pages_per_cb = DIV_ROUND_UP(page_offset + cb_size, PAGE_SIZE);
 		index = cb_off >> PAGE_SHIFT;
 		full_cb = !off && bytes == cb_size && !page_offset &&
-				!(cb_size & (PAGE_SIZE - 1));
+				!(cb_size & (PAGE_SIZE - 1)) && !short_copy;
 
 		if (unlikely(fault_in_iov_iter_readable(from, bytes))) {
 			err = -EFAULT;
@@ -1716,7 +1717,14 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 			}
 		}
 
-		if (!copied) {
+		/*
+		 * The source can be paged out again after it was faulted in.
+		 * The pages of a whole block were not read, so do not write
+		 * what the copy missed.
+		 */
+		short_copy = !copied || (full_cb && bytes);
+		if (short_copy) {
+			iov_iter_revert(from, copied);
 			err = -EFAULT;
 			goto release_pages;
 		}
@@ -1741,10 +1749,13 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 			folio_put(folio);
 		}
 
+		cond_resched();
+		/* Start over, and read the pages of a whole block this time. */
+		if (short_copy && !fatal_signal_pending(current))
+			continue;
 		if (err)
 			goto out;
 
-		cond_resched();
 		pos += copied;
 		written += copied;
 		count = iov_iter_count(from);

-- 
2.56.1


