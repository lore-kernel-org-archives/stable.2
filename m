Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737100;
	b=PCiQ+gQ+Q+wwtb6gl8ggDfKQhVVlmNPVkJYo2xS5t56qiEy1or4XaGmuLDcbJZRQ8WRZ
	 AJAL0EcTNZc/gj4TCd3GNiIswlWguzt/36WMnWQj7Qg62vdobMdVhI2c5lQHUeZFAkMWt
	 nOmv96+6Fry03ijMgJS/RBZVq3FQUgygixHYKZg+uCnllSIpf6zUNVpHzezU/eFyxzZxc
	 SGSO9cK5A8+agv4UeN8c8JGUwWsXetmH8Rm+5X+uLjBuKQ8KKXzd0R/OfUUmQaXKP0s0B
	 W+oR9TzFzIECSnwGpU8slfDX52o6Q7VuC+eN5frgJC2WD+e09PYzPiXu640NqQrNaTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737100;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D5pFFnCKuOdcZ023AJv69Ynaex6mmm7yPu2o1ZylRIo=;
	b=egDa51BwvCkkSe3Sscp29l/9bhoOj0EEQtEBH9yg0+My6Mb73Ugzr2d817P7TkVCbILT
	 KJaaGlyPY0trQVSO96hjrgVHsvt3CU5KDk9dBixLhH9Gq4kPg3JRAlZjvl8YqDrcn3PC3
	 JpTh47JvPvmpoRprHXNMI/XEbpNbxtTMwypvaTy1T3RUy+yiWDDVlcyLESx9BheUFyUqV
	 SryQBOPJlv1UnPwevKgCqowIzR66vEHr13vtURBT+scDiPXkR8W/tXu7BNb8cx8ql1Uta
	 lhLCGDkAmysAoaZ/M+KWI43AZiHx0w8KPDvr6GSVuE0rV3KgIaVmvW2bbo/VmtnsHXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knWC1NGH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE09606A31F;
	Thu, 31 Dec 2026 17:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knWC1NGH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737099;
	b=h0LSZYXBnwEP8Cc24OXyJgzTJ0yrLRuYSvbgeiS+qxrh89o5N6sqUxmh62KLeaB9f5eZ
	 fBrbC7OpnIu5ngdu1Z04IdHRu75ARdLBFqeHO4n7Dtdt4X5S+ZXG2w8ngnbHVo++fDqdX
	 loZcgFaaNUi6zVV8mcG2XhQmQpngz3jPHYIXOEIbVuZnZPGzyw9DoOlt4Z/gDTWzJx8KP
	 ksyPM8twvCCQGNLFHSQDqPMMJbD3F0R5fw4O3m5W28eoYMlVKH4CAV0TArLb+ewd6n9ra
	 /RCIZgYuw67cUyXhqWPgg0J4GSGL0/lQWtB5TG3vry9I2UYgEoE3NpgUTBiXGYSSHvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737099;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D5pFFnCKuOdcZ023AJv69Ynaex6mmm7yPu2o1ZylRIo=;
	b=tqAgK4h6lP+lI+O0XK7+e0PjPhnAJZGkNEZL8GDIN1Cc2dgt77UkMbmJuFY95BxWxJ/t
	 8vh8yJ+KAmLcPsvG6qZMUr9MCfW02WCvbaqMGzrh2BWJ/9FdY3d4id57kccriD+jpiUcz
	 s1FCRlp8s+I21rsn1E/gFJtYFzKEcNHVtiEJdmDbvaBA4uTOejzYGlfacu1/NGXRm4UBF
	 hWttCIqnUhDT/6LJ/yl2TWispxkuPNoc6cA/8Cepu+hOgpdt1E35Mfi5R+JFcNwy50iat
	 rOYJPLIaniKR4ZcQXSZh1AYYBstY3vcPuoh2FuxMZAe+B5lzQK+mPFRKcUVN2mmDLog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F71F1F000C4;
	Thu, 31 Dec 2026 17:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737099;
	bh=D5pFFnCKuOdcZ023AJv69Ynaex6mmm7yPu2o1ZylRIo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=knWC1NGHmeVfXbkdfVvd++7T+EtP/zBYuft0ShseQpINrXC1q9eBISONkGFqXOFxo
	 Zdsjj4KJdwQcZsq13PEWOCpnZ2euPtcH1taOp4+GWYUjusj2UnUP09EymaMhkH8HQA
	 gVm7P+GJQ49oiMMdA2aX5tTibeVb+KIKQWMTi5cfrcuh+u6ggUMZJnQKUZ6zp0HbyS
	 0M9b1V8OyaIt2EhoyGXRd68NC9NTdnBfwGRBdgnT67pQEA+Xns6NSfyMJa4Rb4iuOQ
	 GLFV9HthJ/vzcA/LmNGlaWRW24SjZh4lM24cjkJCHLJhkEbr2EIjIlwIsmj4VrUOGd
	 EWA+S+O+fKPeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFB7754E07;
	Thu, 31 Dec 2026 17:11:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:34 +0100
Subject: [PATCH v9 02/16] ntfs: do not consume delalloc reservations for
 compressed writes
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-2-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2049;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=YeziSxiALYuAONLK0UqDBW5lRQWkNEbDJzDaz8LTkm4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznmNnS3oTZJOOGG3dILpo9eY5LToBGzbXxM/ikg12y
 s9Xi3nbUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlMLGD4Z75q4r6na/LSp/gm
 6+09qhqgpnV7xclrXzduDDojEfi3dxrDf+c1lwwcjl1+uU3QUJ2xNz3mqoXX1VcBK3rYdgW6Osv
 oswIA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_cb() passes true for is_dealloc to ntfs_cluster_alloc()
as if the compressed write were writeback converting a delalloc run.
Writes to a compressed file never reserve delayed allocation. They
go to disk right away in ntfs_write_cb(). So the allocation skips
the check of the free clusters against vol->dirty_clusters, may take
clusters that are promised to the dirty data of other files, and then
subtracts what it allocated from vol->dirty_clusters, dropping those
files' reservations. Writeback of their data later fails with -ENOSPC
and the data is lost.

Reproducer: on a 64 MiB volume, a buffered write without sync takes all
but 16 free clusters. Then 512 KiB of incompressible data is written
into a compressed file. The write succeeds, and after sync and a remount
448 KiB of the buffered data is lost with 4 KiB clusters (504 KiB with
512-byte clusters).

Pass false for is_dealloc, as other allocations without a reservation
do. The compressed write now fails with -ENOSPC when too few free
clusters are left outside the reservations.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d13239a8..0decbf93517 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1431,8 +1431,12 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
 
+	/*
+	 * Compressed data is written right away and never reserved delayed
+	 * allocation: the clusters reserved for other files are not free.
+	 */
 	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
-			false, true, true);
+			false, true, false);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;

-- 
2.98.0


