Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737104;
	b=LY8AnYWMiIC4Bz1iRyTQsCwJN40LvJNlo1Aaz42G+Rh1JsSd4/TB3KtG6rwY7+MprZbC
	 wUM20OoDQXWC9Yy98A5Ibsbr7eiBSWn4+XILS1D0I/rkjg3mQTYhSUsxn8lYFvFNWqy5Q
	 Mr8zHMvaSfO2s7vI7Bo2UaLIp0I/7BcBzElbx2TY6m2XnulFGoUfGdgtwrz2vSpwx60yt
	 vPZVKcqQ+lNH55VJfrR9cwFc51/GETNu9Rrd6ht3yVRgiKgp0kHMSCefjE4pgdhcDnzbL
	 oX8xTpi+HHuFeQy4miyyn/5hmYasBlnvigzHahVfdoAkMoqsmO40HwcULy7L9aF2D5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737104;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BwSlONUF/fiYnVfikS6CwB+WbKPbHhQKvmMzkHCju9k=;
	b=fbGRKFRu+DNGLgG70YktqqknxTYi4rVaxR/m6wN78B+xrBZzcxRSlTkJkCmU7MZJw0OZ
	 9LMEtcdHpu4gfSc7ylYfGvW0pnFqHG/TXvHKBA/rorKfH7Ay5yOonHk042evj8Hv9Rs3Q
	 X2rX/n65UWs22V45Om+QMVgYapvWx9KRmvmlVKZrjsfKQnxJCiLwNmvU3TQsGnr8GLBws
	 tXHD54bxhdeN/jZaPT7h+FzIdNunXyftLSeb4UJLvq/W+8RDdVVPzoBZwhiDHuoCc17hG
	 hx/o6ThO+k1i2QYc3H4QzSj+Vq4YzJ3qgU5DuK71PDpOT/BPztDxOYoJtau4Y/xSKyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQpl9CY0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415EC606A684;
	Thu, 31 Dec 2026 17:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQpl9CY0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737104;
	b=X3vkou/vY9EwwucWuI7SyzknCeTEkK5PDenSxE1tp22XvoiP3wXA0rRJppJID7iBYFkg
	 /dHaaM7883iSizWb7ebLNjN0TbDCvB68rV4JCGf8Pal5S8xOJb7b8QEnkgIMc3PBnu9Zl
	 rrLpr/yp+ikGA34eTcZOdDRo2EEEYccFYC2+3laGAqIHDVFJFdMCKaTOEMO6gSyvIo/Bw
	 c1kON8O+gFPqmtkp16AZsHK9I/nrk87CEqaboym+8CPRJzAhpshCts8UF0mQDp2rVSggY
	 eK8Bvt9zKD2KlYmpbhKlR5gFNq5SMRoS6CzQQXL3StAFqSJeqdA+X3FUIYkCNb7D/wQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737104;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BwSlONUF/fiYnVfikS6CwB+WbKPbHhQKvmMzkHCju9k=;
	b=Cx/m3nsjzqt7Eu8iORgku1mOVvXliGiPpqbPaHb/LK+3kPS9oPv7XWChgjnpfUm2koLU
	 7ZFyQ+bINrDoH2cei27vpGaPS2pVlvx2IuoxfhsYuphdgEklfFZXusoCyqjlPk77dM3dN
	 Jf27V11x3xGZlXku/puEhmRDCa6W56uS6RuICIE5HlaLXFuO+M2CVYRcwPA1lOj/KxnNP
	 BbjNai5tN42hAdKMxYwUbsjDdSSrRH3mIVb3ASaFyFTjAfvkn9VkS5imRY4DQe3XNY9Kh
	 DqHGOdg3fX/dtLaYd2V8q195QrnJ4k+nurenXEzvgvM71GQa+bLU7iNHTZpvirO+feg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E75701F000E6;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737104;
	bh=BwSlONUF/fiYnVfikS6CwB+WbKPbHhQKvmMzkHCju9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aQpl9CY0uTckxc+m6gxe1qdqKHRRod9d6C3uq/2EC3qoc0odk8aorhGi6vU9fMssZ
	 r1ElNJvsldResXj8U/9w35BupcmKTmNJLgJJJb/68jke6tncUeDoaEhlWLcbCNSLPs
	 Hre+4VnV72ptlISG2YwSgjS1kuC612y/UUmvx8AEBpfweZwTSTaaEYB9ZkNU/phml4
	 tAfhKAdQXv2THXKBZkxTrMMtywuFEDoMvWU/2AAGnZfboYvEZcxYzlXkXJOgFFpubf
	 0BwgEZsNaz4I0GVd5WJwIGcAnL7e9kGERKlhHPuKraYxmOnJofYDbh9XAZG0qQQ8po
	 179kUdqKJOXCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7778654E35;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:47 +0100
Subject: [PATCH v9 15/16] ntfs: do not give a small compressed file 4 GiB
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-15-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1561;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=2tVGa4f8BrBD6N3ff0OItNUprsYJtj7r2VrFV1Ji7Bw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznuPTV38QPn5Nozr92XqTLt2UTH/X+xqZ6u9j3Fy7t
 3smlv/vKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwER6VzP8U7slKmkb4jyj29+A
 Z8aHT57uy7uO7nvGqySgJfTovVSXO8P/6gObfgfnX1+XVa4qVm/tddJbyqo4vnjd6f/tfxonR/5
 nBAA=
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
index 7ffbff08292..76d0db82737 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -869,9 +869,13 @@ static int ntfs_expand_for_write(struct ntfs_inode *ni, loff_t end)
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
2.98.0


