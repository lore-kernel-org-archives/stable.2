Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737100;
	b=OZ61eJYXyLSjqaYVdPVYR1/p12MH9UJkWgvMDesRyjzVSxgar6m+bv/t76JusstpOv1y
	 LQUjvxvO5oZ3eccfAi4TFjJ/puc+SgxwwHVYkivSVu8G7fHH25kc/P8wyz499cb9LBMrF
	 5iZxoGNbuQ7GfLMtgSzuksvCzfgtvfo/sfM/wUyTod+ZNk5r1REnm81DgIXPKHnym1W5t
	 ikTTFKhUfvV1ONvStoDNIOi3nXXvXQ4TWr2YnyQV9hDltm3Bl08mmBYay6mxurcSHW9mt
	 ZOz+XWZFd/xm2lc1dlVZOhq/xBWdxz4QVFXu1t/Wi/5fJP1IQGoSzqI0VESwTV61sCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737100;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tIt/NvcVvTOWDRXgk0JfeUgb3/RDJUxauQnnjljyQ90=;
	b=yh8V9oLz7GWJQscJVzGnj1wbQttPldPR7QYFtLHa1iGlXTAYK52tXVrmHBY4YaZQfJXB
	 RDUaxkHxrIFlEpChM6vD4xzhgjsYaTlPpFZqPSDW4PoICuregtSuk6TAZ4DjaKhkVAEn6
	 v3udOEaoin0QiGLitJPNQD+ubQ9YV70A4znjF/sZ54Z3v8jP+ZfsMpixpbqgPpXGLZ5p7
	 zUDdZy0yLL2AvNVyytmTmVI6KKuBT1cPmAqbdS23pNqYF2oLkRcQka2gmzUjDKCrG0dWf
	 5sk7/0aTZE01B15q8St1PhCLZdWOSIqWjz0tRuONsNqW2VS+5c7rkFOh4J5krZWDcbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQBM89G6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8836606A685;
	Thu, 31 Dec 2026 17:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQBM89G6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737100;
	b=CsMmb7UYeHKXy2Qu1Tg+SkqIiQXTXUZ3ph41xie5zQ6iygv2JR7QR8XKrsE6C+K5H7n7
	 /fKT7gtx8j9gyTURw4m2SdGRkeb1iOe403vcZU5tSvsGg+aRA//cU/qW4uRfPSlZ0/TYF
	 8X5pT7IisdX5E3+dPfUCo+cIiq8rtViCHZexwgri8OMOFRSi2PBaW684zKHh1KUIrJwaj
	 4pW2/PiICgPa6FR2P4jyQnG8rcplVKUJreL6uUgLlsXuUTyftj6QyTdmqHATap18m0suj
	 3ijWuzQBhPzMEFb/jb+qJdhvUNeMZiBWm82rawystNmwUQgHN1Rsxrtab5WsEqACCHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tIt/NvcVvTOWDRXgk0JfeUgb3/RDJUxauQnnjljyQ90=;
	b=xIBiIxYyMfeb4nfRlL/J3Y6K+3KHmVyeL3BlYLxPhftMl0T/MxUUWIkgMooTcqq0FOpx
	 dvkvcmbLRonTJI37QVeOhxHMgco6eDV1WWHDF4OB4qKaupF021i9i7CrfDTh8iHRP7Ohn
	 hAbl6ACKTeQhNz8ni0zS4P7/5Ue0EYF6CYxR+Y4HAh/8PcT1lFG0p44aSFEaox80lTKGJ
	 7+/sNLm7qmmgoulyzdFW8gXFT9pWRPv8vd/pe/YlyVai6qyBvkxX64u6152XLsS7q7ovH
	 qYAqTMpOWrc/vzBVSacKjO7wwss/1sgrrjg9jHoXcJj0BswbuwY0gikrfKX9ga/LctA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 106FC1F000D2;
	Thu, 31 Dec 2026 17:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737100;
	bh=tIt/NvcVvTOWDRXgk0JfeUgb3/RDJUxauQnnjljyQ90=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FQBM89G6w0l73A9CS/573pi+VZtCoVTcF5m2sYgf3NqK6l7yZuHdvsM9iPcJOIXo7
	 rzHXGBjxY9UZzFtuYgJKrqLlJ4E8LYHPKnjOZl72bAF3y/tnChSQA/Z0xMrqeHIzz0
	 5lk1jo/MgOlrJRUa+NKX8ybR8Y+wT5FXrU8D/p3ktP3NcxMOcYlf0w6OhO3IV0w3HW
	 EK+/bqx4q6jxEpZN+bLc1l+BBDfWbopsUR16xW777H6jzJ02cgz+XdIgYc5VJZ6Uod
	 DOIbAhLKNs8HbOD/eGpJJbiFOmoM5xpPlqaB2UYjXtZKwuorSTDCbhUNNidKiEwr/T
	 +de/OPFh+iyqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9397A54E14;
	Thu, 31 Dec 2026 17:11:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:37 +0100
Subject: [PATCH v9 05/16] ntfs: allow index root resizes in compressed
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-5-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2854;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=T8kyZomZeRF5R33Pk+5A1EPqOmHSR1hFTWC5tyvtGgU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznmNeGlbC3Y6a+3dcM5ZR1ZnBG7xNZOs689x8Xe0uK
 9H4ys0dpSwMYlwMsmKKLB3/b4T4hHz7tCxOqw9mDisTyBAGLk4BmAj7E4b/9fHhpZ+W6jl3Kczi
 mPryaLXpXbVHK+eUOM+pTvbd9jViOyPDqUc1LR5mgjlarwL6jPm/x62pZmf69Pvu4XaTNae/XUt
 lAAA=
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
index 45c01b10a7d..8c8d117c099 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5089,7 +5089,9 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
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
@@ -5462,7 +5464,11 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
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
2.98.0


