Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899135;
	b=eK5Zq50XCzwlqRQFWyscKQr+Y01cOpXVIhPo0MKxohZeTeapSWYy8LDqCsO/HP7O4b42
	 qA6mPIUibF4IM/Nu/0JrpWYLUnZWpO4IsZGma3mvKrlXL1anHUyf0V2/9PIp7tT3j8Pxc
	 m5xMyoWimWLYHoDOjzeSLp9FAcSNB+NIVnZKos90/WrVo3FEnqfoMbEVeR+AyG8U7/Je5
	 sml0COkrLde2WNjkjc0QU0dnf1l3dZJQL/HruZQVzUNAa4ASYpkKRoetn8musekWBLqyj
	 LzHDWrDJKO/lJ5SVSKrAxqe84R3sRq808sFf8I6aOwM2hLEAQ1YW9Uhm9UorkwY7YjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899135;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=M15BzfUVrJj1neyRP1Cs77Gqhp7vn2YFeLN7hg+5ZtryZCAP5Qgypkr3uaZ3jA+zBkaH
	 wZR3a2hhpVaMWIQuuPFlCfw0zgl4n3Vq9G+UJC1+TL3B/DkHG+4tPzCYVRULC54UeU48o
	 aO6RPDAojyrSLelCRVXMU3n2dMBN0mXgQlUG6jllW776c+7jb9pswy27dyaHEzRcEERvx
	 le32cHK7mBx2BVihULAjahxgbUa3h+z/nuQtnOdv07/7sy3S5uqY9cm2Vch6qAH5spRQM
	 Dyp8297XQaERZUK1vA8AFkljnZG5K7F/xnfkAz7KUDmaDF0BSWPYbhblazOaTfNCgBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2JxtXXo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900DB606A333;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2JxtXXo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899135;
	b=lrTeKLSR2QJzbYmyxZFJPxrn0oIf45LZagT94MSB5WJB4xfaxqBTV8ibMVm+voCfDMPm
	 sETwjfhwI9U1AkFnIET4NTPohn5Ri3FaNtg5CPE1yeM2pMaYG62SFKf2/5sdEuMnI8tTH
	 zyfRoF4qygUUdWTWxnDZ+FvgsFWBGSj/shRvaVvIXWqtCfk4qytHBEYKyBgH5evxSoGb5
	 Y7xD6+NBT7jNbomu0a0u4PJWdtmmycITLORtxRXPpvLXuB7cPpCXvqEERcg1GoiuRP+Jx
	 8iDXwsfV65XmDwe8uDblczC/RKoG5YNlqcX/BR/rg6GvpRzv65+KiM7Qfipzr41aHWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899135;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=3gQnYyrZFfXKaC0xd2Jjk0TGyP5WPTdUFYkNUTyDacJ/HcFyTTFOh4m1gqLnHsNLm5Qo
	 z74d9GTtPdv3iSiEQIp2Rz1CP5upVkKXx2bi0/nEu/UvNHLuHtRZm65l7Sn6ynWNiR2Ed
	 Bg6Zc+by0S4bUq6z+MQObyhyAuVMn9SdDGSucihgJzT7TDvwdLtxXJMWdRUKJoJcvZ86d
	 qqlfI8yZ03Px0m6YMyHQkLtVUuHgbOI8yLRh0QH/X04ZmZIDcj5xIOiN9guAOZE6TyuEs
	 MHBZEyASDrdhCaUIuf13xONzEFPVAaH8URdUmk+dyvXd5ymGvEMSZVHdFNjuN3ifI1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 134441F000DB;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899135;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j2JxtXXo8Kr1nVUduMkN//vReaxH8Xt30c69RePcsk0g1VKpnAV5Wgu4ZCNaOsyRF
	 9lvVahEqdC19RqSGt63VguLyp7gfXtg8usKDkt9vhorGf2LrKq/YYwwsmNGOiQ+tZV
	 fTUV8HdVMptPvdRTW4g+X7kA61wFUheL8OdoUsemAfkO23UrZ1y+pXjEh00wt2ICMu
	 Y1nH5ZDgzqJRp5IQ7F/SlX0tyr2ksl6pwmTchTMsEB5OJwt9ypTg0WPq5DU1zB6QHB
	 D7f6eOr9xzaLKAc5eymXGS+uukkRZRqNcCza9QC/Xbu730XRnfpfYD+FHZcSQEOT0V
	 lOT983Iq0578A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 957F356525;
	Tue, 22 Dec 2026 00:25:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:31 +0100
Subject: [PATCH v6 02/11] ntfs: allow index root resizes in compressed
 directories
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-2-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2854;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=b2cbxbtl+pjhw2AZODPjOjz7ciCe5A7WYn3jv19uT1U=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw1W3zIwqQu+F9tTfDvyhdnjf+g8Pm7qm32N4tilJQ
 UB6elJGRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZSmM7I8Kvo0t68OpE1jus3
 75G8YSTZ9nbWRDMdL4YHDwUskvJN+xkZZvaltXp5yRl9jLh8tFU1L0I8yVpmdutx67tfY75osMz
 nBwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A directory marked compressed has ATTR_IS_COMPRESSED set
on its $INDEX_ROOT, which on NTFS only means that new files
in the directory should be compressed. ntfs_read_locked_inode() turns
it into NInoCompressed() on the directory inode, whose attribute is that
$INDEX_ROOT, and ntfs_attr_truncate_i_locked() refuses to resize any
attribute of a compressed inode. Adding or removing an index entry
resizes the index root, so creating a file in such a directory fails
with -EOPNOTSUPP and logs:

  ntfs: Failed to truncate compressed attribute
  ntfs: (device loop0): ntfs_ir_truncate(): Failed to truncate INDEX_ROOT

Windows, ntfs-3g and ntfs3 allow it.

Refuse the resize only for a compressed $DATA attribute. With only that
change, ntfs_resident_attr_resize() stores the new size
in attr_ni->itype.compressed.size for the compressed directory inode.
For a directory itype holds the index geometry instead, so that store
overwrites the index block size, and the next lookup
in the directory fails:

  ntfs_index_block_inconsistent(): Corrupt index block : s64 (0) of
  inode 64 has a size (4096) differing from the index specified size (528)

Update the compressed size only for $DATA as well. New files
in the directory are created uncompressed for now.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc1dc7..3ba1b9f87e8 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5082,7 +5082,9 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 			/* Update attribute size everywhere. */
 			attr_ni->data_size = attr_ni->initialized_size = newsize;
 			attr_ni->allocated_size = (newsize + 7) & ~7;
-			if (NInoCompressed(attr_ni) || NInoSparse(attr_ni))
+			/* itype holds the index geometry of a directory. */
+			if (attr_ni->type == AT_DATA &&
+			    (NInoCompressed(attr_ni) || NInoSparse(attr_ni)))
 				attr_ni->itype.compressed.size = attr_ni->allocated_size;
 			if (attr_ni->type == AT_DATA && attr_ni->name == AT_UNNAMED)
 				NInoSetFileNameDirty(attr_ni);
@@ -5455,7 +5457,11 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 		return -EACCES;
 	}
 
-	if (NInoCompressed(ni)) {
+	/*
+	 * On a directory the compression flag of $INDEX_ROOT only marks new
+	 * files for compression; the index itself is not compressed.
+	 */
+	if (NInoCompressed(ni) && ni->type == AT_DATA) {
 		pr_err("Failed to truncate compressed attribute\n");
 		return -EOPNOTSUPP;
 	}

-- 
2.56.1


