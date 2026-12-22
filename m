Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957452;
	b=I8lUwdZ0GMPEGuiu+/LUxsYY8CtKjRzpSX3gJatL64Hq0nOFXpfiVCC/1D2zlw3F8DhM
	 /s6dxLLSMsr3In/qS2gwYjyPmwUvSZOJH4vnha2ZOdm5b1gZDAWT7wGDGHg5gvw+O2ta8
	 MG6/F6gpKlVrcN45aVHb1YyoaR/QM51DLqJizXP/th3n4cs9V9TFUCHJf46Qd3nuVzpOZ
	 y0lus9CO7mFlNE3KPoRdjVqo1UYqD+P9DQ7sB45IvIyxBKN4Fwi1b8JHpxZjzXtJSTTLp
	 v00oR1L/gAWyBWTOAPothsWl/f8T0f/ThOOc6ESBRMehT4a08MtZZB1ZsTeMEIMVh2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957452;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I/4ceqZeHTXjx7698tKVUFUNyUwe58Y3NAufpDAwOzM=;
	b=kFjhZo/kPDNw5Iyft0OjKkiY1JyTbXSfRIR6jyrE7Lxxs3XryjS8vWA4oF2SmGBMT5tH
	 yUOzNrz2WhLm0VkVGoOKzUccP9MCehtGk0lyED5gwAitSMWYJ0hvxZ1Ly9iF0fwK1Df60
	 3z6bCMANoNpYEI9ALSFAihSg0p+X2deWFL9rPMr7e1G3fS3sFU4SPNMHWt5PgOiaHT8fh
	 CgPy76t9LgdyG0hz6/rjOQl/WB6+tqkenJj9mItOkBXtKloZAK1islL/Vh6MlYMyM7LkW
	 N8L5PgBiJ5k3PrWFMMp29cpPqI9B04eU8XTT9KoinCeZjwO6qsE00FpjinJ5g2oqLrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCLJ21Oj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E5D606A31A;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCLJ21Oj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957452;
	b=Zzj1IJaz1mOFRpSZJoAUPIeDxMw+Om48dZCmKa4rYH1raLbE74fisV+z6qv/Mu4jFg7y
	 PYacgLw7Rkph1XjUtcRw/eCuiwqSSKUn3OQorlpwkP6qPObathVJwth5Qh4Hd5AQnelR4
	 Cd8T5uaSm/sUqG8nWYqg/DtD9BavMRTamhgfiD0oaTQ2kiyLeQ5z1v+/M1fuRkxLUDA0g
	 gCUgb+VS2lirLw8J4RKCcQtdf5NLnC7qbWmVcO1hMMHLL78zuBF+jgMpQSLgmlRkxwbVp
	 /5pT4eWpdyJJhJYf8tIaDDBu8D98rEqG0miI1/+or4UkzgXKwb9U693YCca86bDhvQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957452;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I/4ceqZeHTXjx7698tKVUFUNyUwe58Y3NAufpDAwOzM=;
	b=Y0UHMPymDvzlAs9av9gm6ibo47lusiEjhzoN77G4vyfHH1hzupkDg320XTUK4eBsA1z/
	 2EaqFvsyroSftBENQtlbSlnZilzs4npnsBfaEQ0vCbeEKUrxPOM8AyDD0RoXs/10f6mky
	 3m2yulAIf8Gx9UQZpc9FQeQVvAOEtJ1A56nxsk63RFm+fkIl0K0vAQvPEVhUiFkEV60QL
	 fbu24fjl74i5hA/jjbKS0Sr+OWOGwi78221A4jWEdqiafhIOm5RpckS6FIh5kvuaSjUTt
	 vTeY/V++75RsJ34T6eZihQ2XioiNEztn9npAum64BgnG74S2eJUhfgHgrwzKWazjKqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97BF11F000DA;
	Tue, 22 Dec 2026 16:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957452;
	bh=I/4ceqZeHTXjx7698tKVUFUNyUwe58Y3NAufpDAwOzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bCLJ21OjCbwGWSArRYyeAcRlKXk2WeT/yY5E3mrwhWI7aq8Is5AOD2DBEVKEEOsLV
	 Tk/OBcebjTIhoEsQZpvkRVpfm5CLYQyr/uVbCnAE6BaQql07n0n28fAOw4cQkJNdSA
	 T42Q3P3v3V7KNvWTJt6j3EVM9wrkgRuwvYV6JnorA6/r+7s0Ma2Y2SxXiGcI1nWQ0r
	 2CoGq+blBG1NY3S91RtXlmRdq0vu4M902Q+BD8IZX/hfoXqoHtJXAWNn/EYrmdsQQn
	 C0Y5Axb8hueU5YiutEGp4k94/DJQg3+gZD3rMMgNW7UaLgUQ1dXCGh1+hy5dgMeOMx
	 Km+ujLRPkfq9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25A4F56900;
	Tue, 22 Dec 2026 16:37:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:27 +0100
Subject: [PATCH v8 01/16] ntfs: do not consume delalloc reservations for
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-1-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2049;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=0CgGKy1isyCMiG3O6Va+nf7gAhQ7BvOTBIrwxVAnjo4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5e6sitX2hn/r579m3egqP4d5j6DXrKU+wTIGSQ+Wv
 a7ytnrWUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIkYnmRkWM6996DTnKMz2Fl6
 pLVZLu/ZV39eweTVQUZRr5dN3X1fFzH8z178wPugWt4GWw/uN/sTchlE/GrCXijd6tB7N8m54AM
 nKwA=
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


