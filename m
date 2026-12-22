Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944368;
	b=ALx/186MK7NUtd9H8s6qW44nmhoNKcZY1WAgKNx8R86mp8IttHHIyD3YKctUE0wJ+8iW
	 cHHGx8Hys6SmYJ1o8qjiRxA2xyQc29rVFzozS5e8kBqs87fnwN4vwZjQmmG/XT5e0YbXE
	 GWEsbmjOULAPVrOt1CgytU9tBrg12hWEuLA3o6ERx6SLWLQ6Y6SvhXeazjdNicnTOotB7
	 7NCb1to2F2zx5FXi+JqRjYNBsrLdZt5/6GTajSj/lixCQBHHQ2LYDf4KyLC5rgkExcrZD
	 /lNT94RelcaYkoFPmeoT86arnSe3Aky+KXw+ykXeiJ9hCnWjVPB1CY2gQqCbaqNOjdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=NY2fFRotKhV8a/q8Lcul/bG7D0MLImvWn8n12yTAblvG8Pa+6Phloy53iyfrDqfQHEAp
	 GSMN5xLDEeBWq7ZNu9wRONqcy71hVr16KDsTa5MfGc6+grDMPHsuOwsCM/zAiMx5um7nz
	 djCX0nvrVhAFFKgi58jMi4fQX3iNJLWbZvb5rYh0iWAqdtarFsvR873mhZ1HbWjpeNXXg
	 jzpOcJJPY/775qsqWmuHXVtY//ErS3skeRJaXJInVZ/XQeoo5FlVdPeTtkKMa+8nI2RD2
	 ruNbHKrLDqrOOcl+9rPVop0inOHaSTCO16nlAM1OQ9BUEbDeCdB0HApJ4rS3AlKEMRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aalae9FZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A637B606A69E;
	Tue, 22 Dec 2026 12:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aalae9FZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944368;
	b=tPx2UA5MkKBqu+21SDZ+kD5Sf5m1HazQuN+dEBPumiR8dnGpU6IkiEw/fy0rPe/1SC1R
	 eG9acfjj9DImAefTXpf7BCnw5EQNXiIR+agATV4HgYDzzV/T978M1cAmrGtO0xlgA2PXI
	 /gaDwEtUQrejqVhtS1jRjKCAHUDrsWXKfkuU+d5CpI+o0lzS5KvNjXxJjTQAIXaVApbMX
	 ho+hmRsifaCleVU5dMhTzpjsF1I9RvYo28o+cPiCK6mhRSoHoNkN/SbCpdF1PqoT3Q4AY
	 cb/6OQUCsm+Hs0HGCiEvI06OTH3QSpvbjqRgHgF6fA6BDrskHH2gk44s8JY7BnjRffA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944368;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=wsNX6VrlupbdFiAhfMps65jIQeKMY5r4LnxK23TqBeRffnWMTGIsWIwci76wEpY0QVZY
	 nuGnTPlYMnr3mWaf76p5aIEiSLwLqvcTU8LFhu4Ep9dte8oHPqETlGcVXHOoFZDjvKmvw
	 Qw6ZgTipfZo9j9ptqKm1gQZnWv4Gm3MzPY0rSU4eK1joAKl1WEyKqc8bAcrKnZaX+Y+wf
	 QFYnPJIUF01m4770BC0ccwEs4KcHYZE2wfsMBB2/WPioUufQUjcHhCaAMB/Gt+2LyPvXb
	 A1Tsd/m4nvRMlH+v3gdCL4RW0sW4V1PxSy/Vu39ZRmIzrRgCB8SZwUKfyedq2dHNMbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D227B1F000E4;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944368;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aalae9FZU+3QQrEzPNPv0GQcXVByElxitmtIQZdZCOpFQdTxXDRIcYk1WUYLYFgoQ
	 DJWiGft8LWC+E5vDOb2CVRmjCENhtT/XsLWRSP0cZ6vV9pb3FA8gAt7xBjBKLq0tH4
	 K8K+cVphNeLamsZuW7HRifRAEycr314Wc4vApePr2oftUdjY6RWIa/uma3WBrmt39a
	 jXEqswAUaXDWbRSVNEbR6fICQ7xay5hf//mx/jrbwP1ONvFEaOlODoX8ynpO8n7Nv+
	 lJidIK3AzRgDtLzmuPMe+qo1bgrMBNkeEqRXGHcyMmtwqZL8+NscSiHEQYkOuNRhK8
	 mJuqfyfREVt1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63978567E4;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:21 +0100
Subject: [PATCH v7 04/14] ntfs: allow index root resizes in compressed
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-4-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2854;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=b2cbxbtl+pjhw2AZODPjOjz7ciCe5A7WYn3jv19uT1U=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEvXUnQIFu95enXZ86tI6/q6bv3zuq3PcUHrrXK3RG
 PqHK4K7o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABO5/Z3hf/zpfe3TTireZLph
 2haUd7h33qlOpS8FTNOTdCdFtQXd3c3wP7ivzFuKSaWu8J7mvtKU8wemck+fEsbIH8y3YOqG3pv
 enAA=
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


