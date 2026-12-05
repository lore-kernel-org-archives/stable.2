Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495236;
	b=C/bWSNo5o5Iouhi07uY+8chPlM9RRObv00TH09ZBzeRwhNYomLmkDFFGgFkjM8edhn1r
	 lqxRc9HoHMiGYkLT9iNy8W5Jt0Zwv9qnk1tElS8Nk4yQVH+zbBcET+DOWnnjhHqJvjPdA
	 AuIdgtDzGJj948853NEi6t769aOCGHiRXiLIShV8ox1SE6yvcRPBHzaK+sr1EI73RX9g/
	 hT7y992oasqfImckuoImn03SPAgiEnf9UXq429puqEiJ5u+K0XqsEhwEQiKmoqyGScljH
	 8i/g9SqbOdeCJRSR77r9eA2QILE4ge/Dl/WTj7Aaqd/LcFXTz2bEX2VOjFhdoD06Y+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495236;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5tv2HVKqPUWuZvazmWBiAapRLAPbopdt1SUBNrjcxOM=;
	b=RZKQU9a+7V5DAg4nH2T3NeFcUfZHKNAIzlWMVxxYb1YS0VNv6x6WzKWvPzD6mM30Eevw
	 gaEgZZQBwCkwY2SXx+09AbE2Yq2T2IiJGE+J5J6vw432qDWBjaA+q6e3ohwBkUmHTaVkL
	 G6sXj1gXcmqEuKAw3Nck3GcFv9TycbVAbgQmgE+80DXSUTziStnJDZlkCVz4ms0YA1dl+
	 5wrKJSI/iqSWif9KgXGd2ceqM5pgfP8nrzyMzyZizgf/ZxEobXoXtRNrNbmF17l9UbE39
	 k9J3SU5FtIzek5VqCV9ymASClrdj+7mbTgdeO3PQ7suqWhK3p9MvSXA1WqGQFCDuzBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJZI0dcs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3AD606A337;
	Sat,  5 Dec 2026 18:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJZI0dcs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796495236;
	b=sXCsM0NdriB/bu26TbI00t599ToFJyd1LMCSYDK7P9f6yYrQI1LinkW6IQtRvKtgLh/R
	 7MKo+m6ExGTutMMv5COONGAqdfYiELjoX7xj8O8vA+aa08KpMpHZJfMwoqmYEFEE9JbMP
	 Us84Nh6uKEgGMpSekbmzhPSo7F+a/ukSVVmG9yVP1YAtnNV135mLtpsU8tE+v6rT1IHmk
	 ObPHLiiCsrGTyy91qb2GK9hEIv1A6AksptHsDhrEoOseyF+Cl8n0t9d1GPT7qhuBzodJD
	 QfDfKgb5I1o1uuO+tqLAAWVRgzSVPuqxGM5X8awY85Coe71MR/I/GIaLlYv+tsLuzoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796495236;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5tv2HVKqPUWuZvazmWBiAapRLAPbopdt1SUBNrjcxOM=;
	b=WulRdTeuVBSUmHne9CRPgxK7YkNOg8bTNtbU492XUEILzNkeFJtD0GErFMpCJZoIYdOU
	 Xn5r+YZaSdKJlZkh0H188sQGCQUa37DIhfhGkM57wkxCGJrA4tkhnnpoYEsZUnqhgxe2+
	 r/cQSCzhTmu0y3Dps1Uj1ZLOGC++MYmvn9OB0lWgnPDTvD1eogf1Gq4W7Bq9yVAzUrAWA
	 2pCteGm0V3iLvmVAse8zbtYliW67SpqyO3j8pE3V3fcLKZ6OYFm2GJYczh6mJpddP9Hn5
	 /qB2zel/AJUO5B4IkBqyZ4b1eIFNA+5yPRHor1KdP0gvxK1bXHdLGKRn8NLcIWQj+WQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A75351F00A11;
	Sat,  5 Dec 2026 18:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495236;
	bh=5tv2HVKqPUWuZvazmWBiAapRLAPbopdt1SUBNrjcxOM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oJZI0dcsbmAvCEPVlJixRW6hdrRoZZNCPUncPnSdP+taTRDip2iKh5RkEcV+VgOce
	 aoaGPHE+vvzKxzCUC0K91PLeX7ogdFp8ehg/4rH0hKr/Ynn31WiiwmiDbOn/aqBhEY
	 6FIDMVosqXvExrTleiuiSw+/MWXJoRM1eRJm8J4oQfQpMLiQ54p+HLUV16RBNhjFpa
	 ECPSjHfjqyfPxle7eyYyXKLT+6MKHwGQekjgFyO40w+CDg1K1WWPVmv0oUU3JSR0DX
	 6z9iCuGTDtzC4EI4mzELReh7gC6vy31EWRcl6IQyhzEF8T7RpkE5Q9PxFoRUbVPKn9
	 SiTNC28TBlI1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3687A50435;
	Sat,  5 Dec 2026 18:27:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sat, 05 Dec 2026 19:27:15 +0100
Subject: [PATCH v2 3/3] fs/ntfs3: do not require compression unit 0 in
 later attribute segments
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
Message-Id: <20261205-b4-ntfs3-extent-checks-v2-3-dc320696db6a@proton.me>
References: <20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me>
In-Reply-To: <20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2143;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=xNRKFHy9pfUErH3/4kbcMCf7k3oAwwGKN2MkgLLl1dE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyR8Eah3+fjLLwcjRMOn0gSamcX1I1I1Ck5Z3V71W7zg
 Kl9vqs6SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMBHTqYwMvxP3hW8RiDE/9UMv
 ZPadyuScpv4Ha37MybloKzPfYH/veYb/lTt+TEtpMfN0NG/eIDh/s9f0l49cny3Ic+36pholvmM
 fKwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

mi_enum_attr() requires the compression unit of every non-resident
attribute segment except the first one of a sparse or compressed
attribute to be 0. ntfs-3g (libntfs ntfs_non_resident_attr_record_add())
writes the standard compression unit (4) into every segment of a
compressed attribute, so a compressed file whose runs no longer fit in
one MFT record cannot be read by ntfs3:

  ntfs3(loop0): ino=7011, mi_enum_attr

and every read returns -EINVAL, while ntfs-3g, the ntfs driver and
ntfsck read and check the file fine. The segment was silently skipped
instead before
commit 2afd4d267e6d ("fs/ntfs3: Mark inode as bad as soon as error detected in mi_enum_attr()").

ntfs3 never uses the compression unit of a later segment.
attr_is_frame_compressed() and the other users take it from the first
segment, and since the previous patch a later segment is never taken
for the first one, also in a record without an attribute list. Check it
only in the first segment of an attribute that is neither sparse nor
compressed.

Reproduced on a 64 MiB volume with 512-byte clusters and fragmented free
space: ntfs-3g writes a 3 MB compressible file into a compressed
directory; its $DATA takes three MFT records, all with compression unit
4.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs3/record.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index 050af1b0019..b24a7cccc78 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -381,7 +381,12 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (tot_size > alloc_size)
 			goto out;
 	} else {
-		if (attr->nres.c_unit)
+		/*
+		 * Only the compression unit of the first segment is used.
+		 * ntfs-3g also stores it in the later segments of a compressed
+		 * attribute, so do not insist on 0 there.
+		 */
+		if (!svcn && attr->nres.c_unit)
 			goto out;
 
 		if (alloc_size > mi->sbi->volume.size)

-- 
2.56.1


