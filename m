Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836557;
	b=D1HzoMXFUwvYISFgIK8XxDZ7gjsW9OJw1wZmHU/qv1bSeiB8okmaPry1LNL9KlDaOlFI
	 I7jEwE+VtYATypCXvDgh5MT0lLGp8hvI+hV1+68dBUs5/R1gQLY/BGk5X7SB0WZyYQ/cu
	 hStPm2qds5pLqM1s8xaftrTuP8Wo+a2a8QNdk76a/jdmJ4CbhxJeS6U9kJ2W7BM9h8Mwd
	 5vutSj+0yiR8r3tK3cYB6LskgXUqO2c+az2+91W2PN5ocj+v80JUzq6hWndfiVse28goh
	 v2RdTSUCYbUqO9yZULigXARVTzxEVyjZRLDuJbltwW2asvnS+5YNzlaESk7cMVhwu6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=qwBAx8kzsxLf76KIYX+tsnpw1ji6rx2AxdX+6hza/qdutlhKKbv5T4mqPAVPbtvjSsnl
	 uBnjctmgxtLImiRJmo54ntnDq7g57PfxW1RQ2tEydIXa4nCjz6yVXmhT2u7b6ce/BmmH5
	 wRrABn3KO2p6bDCTR0CcCjufte2AjUC0PRDKVZCJilVEsS6USll9kZHCKAfy8nOX/wnfJ
	 y9uaV9lsYlFb9D+etpxCckfGLre0gjSuP0lW7Tew4r544xHiEOmfJVNGuJ3IkcQE8yfo7
	 a15uigOlyO/m9hyp2HkqbAB5wXcrc01llQhnwHtXMFRWmykcyMVrDC/LKjey5pNfqDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8IJOFMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46B9606A33A;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8IJOFMh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836557;
	b=05aWzzcxRJTSu7o34dFIGyM9cjDZq3FXqV+mJqXxJHPvQFBTSBQGb8eDlEjJw7kqrHwE
	 xTMWxnw+Ws9PIcyiOsiJ5RjZwnoC94fiu7abWHqMqFENLlQyhxNpJQc2xf2G8sf9PchpL
	 YFAQ/xAsU3E1UHGnFqs1FBR9ig3RACyU+xBkj7eGnEjEoQapFDc1svTTH5waeEF/kVaXA
	 iZ1eUm75C1xrgcC31vndye5pCJulsouu2eYet5u/RUMrH+apifyrOYznbfM2kXQqQS/47
	 Bht7pXBjfPlg/8wrs3nWkAJHBAq+WnAVs8fCt+qIUpz7kxlsMvLdRm6MncKiD7mlpqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=j3aBd39l9+aY7ON61sKy54K72j8WuyO98BTtIzRhhIRIbuEnT2M01Relr+TrNeNe6FbY
	 BAWA80CZnEnAhytquEI42jCcz47PFHhEPeWQsIWEP36Ro1qPBuOTS4uWF0D5ILLlYqO6z
	 zcrvzWp/x41Ln6fQIQ8WYLax/fNyjExDH7VlBmohzT7PyL916ExfnIPJEABBP1KtvHpmB
	 8fnm28RrGvc0kRpaV60z5FVMmkIQybvucrGvcLd2E0OW0cs6USsy/8aZX7Ch2KspSG+AQ
	 pP22N7tDGzE7shV4IZ7n0YVrJ0gwgfacUkZRNgJ7mTZwFJ/b4QW28b2Yi5HNwzLk6xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2F991F000DB;
	Mon, 21 Dec 2026 07:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836557;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H8IJOFMhV7Fqjl/ZC4DBXDfM3sGk5GulSyN6iITZi0wzrfud0ZR+qIkdCnl1Tyx21
	 AHsiiphlTvwMZsMtsvIRS0IV+6twUPHS27ueSAB+LWXM4vxg/nBaEv3Rt1lJ4xFA6r
	 gVOnjGLnyPesPJxkYa+qxccBwNL9Jyv12BpSXmbgyF2PwTwvipJsPZ3iTniozqoO+y
	 s6DLPuQ0+wrR1HqICEtlhydPeyYzecgr0XiqQHV1/bly4S+plVr2idKlZ6j25h6XwF
	 QWC6w1odTOkNvW1aHgJgrNwIWk4LoYWlmoc011KedOFWu2jBEyz8mwfXPCuYN2eMst
	 0Ww58/cCiLQzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DB2B55F6C;
	Mon, 21 Dec 2026 07:02:36 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:02:34 +0100
Subject: [PATCH v5 2/9] ntfs: allow index root resizes in compressed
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
Message-Id: <20261221-b4-ntfs-compress-fix-v5-2-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2854;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=b2cbxbtl+pjhw2AZODPjOjz7ciCe5A7WYn3jv19uT1U=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN85yn9ObWKi6okWOY5Ne8SiV/z+Tq4w58Ck2iCUtn6
 11gEzrZUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlceMzwP/lsjO6n246Kq49c
 P5Lg2L7aLcA6ntfnYpin/7F9Dxndaxl+MQf5Jt2VkzskVv5E5sBLzX0PxVifL+85sdhpilBp+Zl
 ODgA=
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


