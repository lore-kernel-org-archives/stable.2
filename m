Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028282;
	b=SNiyOnlpPLlwzq6w05gbRI8YoKiWjjpMY0FvgFQdtfPNGV0vekD9SjfEVu/WxbVFLCbM
	 94tbY9kWP8BPQyRLNQC1r6xbuCmUnjXsPaJqBEb4tCx5DU9g7vbGXcTKNUEMS0CaCQ0DX
	 Uj2LwwHrSbzqz+IauAo43nGEHRiX7qwuntX6iK+sdFXdgFlqkDargSjyuFhBbg3oB/Zke
	 YD7xpJYjhWUJBhPFn4mJbQkRygR3dytjWsnJQiqs5aV4NyaI5nqG8UnBYZ/LQMhca8NNc
	 rs1I1X/QvE5BupaCnqGpq+8gQWneT+TCXhnpfZzTLC5IquPIFJ6d5lCVm/z0jxHtHfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028282;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PcmCh+0DYb6qO7CoT5XOIXO05o24Ube+gax2wyOUW28=;
	b=Bu/mSsaK7WKFa4I6Azql1XPjLQ5G1C0Z3fHDGCOJ6wJor8gPRYkE0sPeSSSvymWwrsIY
	 L254AVv9KtAUZFoL8TmYqKmrS/2vaHIrGba2JbFvMmysIbSb4tgnH4v0Gpx6Plfq1Dsrx
	 e1YQ9dGRyuE6dycJIrPVgzx2VUZmRPbtPHUNq68n+FuNF6+aieM2L5Tia9FipQK7OVZMA
	 E97w6wV7hiW15RQG0P3F8RihtRmU2sfwdiSmhYchomGWQ+7dpfU+dT92O3gKxvu2Cjd5Y
	 sW2iwi4cuoOAG20O4agYZxyrSfEOdW/0saCJwCA+ABMq+urW9sJRvQ90O0dhsTMmD4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIav8AQ4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A55D606A31A;
	Fri, 11 Dec 2026 22:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIav8AQ4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028282;
	b=Tr2GnYgPoKmUybQpOnmBRjtWycLEEVcYeXYcbsdQoCE5IMaJ0+0k9h48F57luu5xtM/2
	 ISsBjaCSWf/z19G9SFx3HixT5Qq0w//jI/B19rMO963//fg87rhRRUejjqcLOESLIdTXk
	 WVjkO5cL3x3IGTwvgLhy00sve+hIG/iQbWmgya6WBlY8zZK+Mi3dRZMb+vhmDGw8kJ3eI
	 FQ3l3s2UBnTX6sLpmFJdu7DvXdox34EI9RJ7G73c1sJTH86PK0kdBz4zcg5gnCKOKP1S4
	 kmJ2rTgAzgX88f3F6ef/vHADAW9tscZJTm3g81h7wZvt09KHes6Yiq2z45DA8SxVrlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028282;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PcmCh+0DYb6qO7CoT5XOIXO05o24Ube+gax2wyOUW28=;
	b=ObK89tGjHEgzK6+e4yYZu4i9yEHStNqVQprsOSumuBo9oGY3TEYmnBOm9J1Ac653TSuk
	 dmnoRS3dxmncHrzSJTbCySTJAxpcQIBCjRrmpW3j6XNrLNjBq8neYHHcg+P3ruBnOf6lk
	 PBlBcWn03vaD1LIV7RuhXCiId5VowMSOL3qNXKa5tYU1i2O7+TGIcAVJr6B9Wqnu7tgaQ
	 /OjsV9bfgnNubcHuCd9v+2tkhGDaSbmCun+7aJGKNWJsldRsa8790kQEmYgwzKTniztTa
	 ky/4wbB2AU1jQe7iTg5UDdLrihvjkpVzipGWiIwNq/uab7al2UWn+doC9mRSB4Z3U1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D2991F01564;
	Fri, 11 Dec 2026 22:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028282;
	bh=PcmCh+0DYb6qO7CoT5XOIXO05o24Ube+gax2wyOUW28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nIav8AQ4UL+LPd9VgZWyAGkBAuRJrC8o10RqHvtQTNL29hpIExt3ZSJhGXB9LYwdj
	 NhOMFAi/dTu3sHAOipe/FNDsfNYKolhCCS1db6RJNfzQkXZNQGREIGhmkDGdUikXjy
	 M27yXv4e34V/fylAeCKdO8W9TS0KHarEPXqMOUGkE7VfeaIIX/ccqlE6fAEY0nfxRv
	 nurG076liEZqZ2MOmy3GHFQryP6MJwdaWsXyfAPzIcI1lST52r07JEQFDfSmh3EjFl
	 z8g4rmdriAeGP/WP1V6ZxTXUj+E1cruoeJyb1z1OEXOQbUTgUIRqlBRwCGcY6r3dGq
	 1TCYwxzcfYfKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE1C152B4B;
	Fri, 11 Dec 2026 22:31:20 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:31:20 +0100
Subject: [PATCH v3 2/6] ntfs: allow index root resizes in compressed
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
Message-Id: <20261211-b4-ntfs-compress-fix-v3-2-bb0a356aa6e2@proton.me>
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2760;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=56WQKelEcLcRgpqLu0Pzcfa2nz0vu2z2W8RypTpRQOQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZym387P9iLSbd5J+fr+HVJm8RuEKdK0fbI8pa5mxC7
 VYzAbGOUhYGMS4GWTFFlo7/N0J8Qr59Whan1Qczh5UJZAgDF6cATOR/DcP/rP+VGdqujyyyN/6Z
 zFa798eDC6cZ8mLWPi7iPdBStOO9IcM/Q6GNYWVM75w/CW1YcOTGJMvkNVpFzBXGm3Ov627dzlj
 MAQA=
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
---
 fs/ntfs/attrib.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 33ce9b81ffc..607caca193a 100644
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


