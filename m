Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944362;
	b=DV4rt/CEKBFg9DSaJDyo2mOSPprLEiRknZ4jC+jTdJni00xFVyWUMNXJeLf+OtLbyVQx
	 WU2TBJRcp1syDosN63CsV8Nu+RACXhR11jNDMlWhN8hdjNKpdpY6jfIDx98tVQhtVWwVi
	 e5KGuFHzCvaiD7N1OB2g64xcTKi9LGQYiqQrxp/EKAHaEfRvxBdZ9frggDVKYZnGW8iMY
	 cO7faTPTUHuz9Fvs47MGcB+y+TDJHu+1BL5hFZsKp4oBWD+CDemqUWbTvU5jx5BATSN3Q
	 NgK9NjA7hePCkiGlI3uZfFDFuw1LCoUuNdbsdAtwpLb4O7C+4TZhdS/Yn2AydYCKcAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944362;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I/4ceqZeHTXjx7698tKVUFUNyUwe58Y3NAufpDAwOzM=;
	b=LFF/2cHm0rJ4c2cN4OlfsjK+hS1DePNmrkkR3Ya/MXlYWTeDx7YobaA1rRA0Ltwh/xXI
	 bKuHp1g7uU9yevWNCtwPPSDsT9rgSWcf0o6SsIMvdfhi7k6Wn9TA8tsf7g0CAkB1KYJJc
	 wd+PDnAGNfbZHrqdRsXNJYmAlVIzog1EOueUcgy+OysOUfG657p90USnV30qtArO1e4Pa
	 JH21ny/XHq34q9F+jQtS5WGskPzjDkICxCmeR8guhcZGUoPKTCR147ubqDP+scJwTIpiZ
	 M6Oae/jJwUfu4PIczuCJJly0vuSxUaBxVA0NpNNjvtbwLuyRHE2CZkz5K/i4KQFVNSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odlZHXgT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D968A606A338;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odlZHXgT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944362;
	b=CwjvCS7EWvIWXRy9CFJtRRJD4DxHBObfKuS5yDxBXRULccWyJpkKXTYyxWQ7QlrUw6Ru
	 Ep5m1q0LP7K5Y7q+DsawkUNzlFDmpeVf5gC/SXbV3zpkwqyNsr5XpFNqlzoXBeAYqTErS
	 O58K0hoAzq7fMyKjLeELOkVwphcuqV9VreG3DaaIGALKlC6ZtqUwBWnfp6Hjx15zKdeDB
	 y8/9Qqy6rL7FXJ3/PuZrm3+5Ne3ki2aYxhzjwrvE+eP6WtIyhCHEfuReG1hGr1n1vcVeZ
	 62FZY/GMzcwMtWGQALoUf8r0ZEUUJi0/A0nOdTKe3cPIYNbhRUjm2pCgGIyxI8TUvOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I/4ceqZeHTXjx7698tKVUFUNyUwe58Y3NAufpDAwOzM=;
	b=jYr43d3Fr53wfTJU8YaqqkvrdPHdo3WRXaaRP5ErzlcmFPJ4TPqDJkqosu7sWfn4JnQr
	 HMDTR3GDlFT+PgW9TdYkMBMbfvAPmq5gXe9atSnITbVhaCt+4MOwnlkXxuMryx+uaViJs
	 6DOjXaNO1d8F6ahsYsBIZwtU0MiIE0cQTnPuJe5y2wi78/DB8w30ahb0tlXsJYVBN+IYk
	 lIDkh+MyXmIXVtiXq2By+Wf4Bi9GJ45wOZftYDx90iAHrgxrV9uWgqRTdb+FDKNknblmU
	 yHColpqvFsMLVrbh1R+Lt2BrgTNIEraWjk34owBE3wTCUZqOdcibYFBe/91XOknHDDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 361CB1F000DA;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944362;
	bh=I/4ceqZeHTXjx7698tKVUFUNyUwe58Y3NAufpDAwOzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=odlZHXgTBMNP2ts3xf5dN26ui1fNeBrzfijMnGQO4/GNIza+xrG5tyM8Ssuk2eVI8
	 sezg4nlV3FRSuIkYBQituSyRLNz04q9h4RgSQe4t5ng4vcYHQDKDp0JueRMjGWyXFY
	 6ot0zJ7pHqF/tuNlBe7vecP2DyKvEZxXsnHc9gAlUmf3BD7HN3ZBmt16w6BglEu8XH
	 oe4e3uNUsfZBlblghSp6o8r00nv135bd+WhYEUgcZkyH5P9JpiwL6ZADHu2R7Fzu8D
	 uArqSr+hAeT4moUEiGzA8MnYEWMYTG96WWV8zl3q5fU9OYSGrRFPCoUeD9DV5qgBTH
	 T2Q1xV4aNGWHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC3E4567D8;
	Tue, 22 Dec 2026 12:59:21 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:18 +0100
Subject: [PATCH v7 01/14] ntfs: do not consume delalloc reservations for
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-1-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2049;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=0CgGKy1isyCMiG3O6Va+nf7gAhQ7BvOTBIrwxVAnjo4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytErW+aXMOF9yOf9MfaZjWmrswetauVPvjvradKu+u7
 LnZeaSjo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOpWcXwT/2Z5kMehvOvGY0l
 ox7/OVbno1+x5cLtCO+rO8sv5J4W0WL4n3+P54ZmIl/QPrb6x190mPQubTBcE2wSIcF8hvm/okg
 5EwA=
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
2.56.1


