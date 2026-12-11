Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011556;
	b=JMaTTnW8EL7bp3aGxnFk8D5hnPdlr1YkbexUkMYFG6HL5jtCcgbzj9/HYwe3wddA4jUO
	 vxSarZNDxTMUN78Mo98+4fON/e/s+O5DsIWY8ZV0YO/pA25JXZ/BwtJsVl9AH0BmbGGX2
	 RGNVnTjS3F8XvCedXsD+ltWNd6ZaPv1GbOFh2/AcJACquXGT6fHMPahc7c9euycUx4shG
	 9HD0hm5Rn4BuT/MDJj/Gl3tms6HKazjI1CI0Y6bPJ2XK3ml83UDfPUmlTr4erGsSt25/x
	 cgSJZgQLOTbfxtg/r7mh0fC6f4WvtY7MQgUW6K4prYPzsOdu0HGkIT8WYmHpFbf+pbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PcmCh+0DYb6qO7CoT5XOIXO05o24Ube+gax2wyOUW28=;
	b=jak3QHZ4vGMZqHUyp0dS/hGZh494MgIUIl707uuDr8XOf2Mg3nqr81WJ4ZHlGtPBSFY+
	 0HE5YtlQtILPqem6/TDf70gsdr8qB8B/vJwsyqhPtDxfvTok2YZ0HeCzs3uWxi6yHxfj8
	 ep5xDboDIAdcaxR05UN+2AAT+rITwZQewSJaS7QlDPnaBuWtgi6SvyCcCXCxIs+FiN7kp
	 0CJb0meNSZOHgrn/9Ck6/qhP5/+K5SNxgpT2ySH8nFM99iX0kLG+IX4BPD4dAvmnQM6L/
	 ntrfjd32wRJDiJxGlXRsZWLyQ5ZvXeGjQTLW9DQDdcD2ahWpzNhaDeMirWTeaB3mQTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHqnUdlA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C416606A692;
	Fri, 11 Dec 2026 17:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHqnUdlA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797011556;
	b=nJ0szRl9hAduOkYsHN7Y4kRUBcVghNYfPRNmtm7qDxbBvg/us5UgiSg1qK7YdlSh6XJ8
	 H/BviZbi3bVepFT/CVpFNqaPIjNOmGviLbTQaTUrGRyynUpCx9oj9X/6+SJxx6ldojWtj
	 jwmjyWQ5dSd6rJeBmnUdH+EZ1/I2B/ZMd6hmzNQmgQhekjiM137ExiwvL2Tg0ypyyJGMZ
	 jbPIpY60wXt4MDMEjRb2muHePJbGcW4c/LVZn3tML4Ff0thvuScQMZoWkz7SGbe9MOuna
	 q5svunfU3j13u+zdLbVn6OuHkF7OfxY9aRQfLMXmEJt9lAONreAGDdjcJDs0xrmVuQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PcmCh+0DYb6qO7CoT5XOIXO05o24Ube+gax2wyOUW28=;
	b=V7wyy1AeewC9/PHdOyRs3byE4PbSxO4fRPtgJ4F99OE9x9pABebXcc0LQdtJWrCn4Rk+
	 jr0qsEPntt6hts3+ZNtnAJVRXg1ADNqy0W4C+A1T+o6bRV2uYBD6VTy9klLlEZwO+R3rp
	 Hjb3K8bOr+m58Ry6+CQkIfUsbXwYBJ41tMTm9DTBq6gNkzsOw5Rg9rV4w4JWl//I533Tf
	 Y8EH752SjFu4CPU9sDZ+OTd+l4MyORB095JLvOECORroBP2q9ilWPvqKDKSzrMGFMiSOP
	 MdoMFwrUJP6bUufcVIsdj3qU8wjSf0HX/P0juJSLxRdCA/dQ2jqsEh5D+/NMYubRfJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EEE31F01564;
	Fri, 11 Dec 2026 17:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011555;
	bh=PcmCh+0DYb6qO7CoT5XOIXO05o24Ube+gax2wyOUW28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XHqnUdlA2Lb33Vq7qhUk1OzcBnMYWhW+2hpsS5MdL29A0E7qPGLgKjaM8THYvWZLI
	 DctBy3osMg6r1/DuKOSLFPoaY5P5q1/Nxl9VA7jJdn56y14+AXbJCuxWjMs76JyR8D
	 Q/YYz2WN7R/NLZxChmrleINCzU0rf6vdca5NyVv7r5OB+fX3Olt+Pmse/QIFGJMds2
	 KZ+hRB+izTNhnknrSBgG6B/eazES7PsFBVecekRNR/XqNkrVGdp2SLIyK/l0YRH7nL
	 +gH1E95I/EbuZzOKBdyBYhE8JPMDKy1DC+VieNryzK3OvWK51+EscIuiMsbiTkF61n
	 CEAx7R7JiiYyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF7E95296A;
	Fri, 11 Dec 2026 17:52:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 18:52:33 +0100
Subject: [PATCH v2 2/6] ntfs: allow index root resizes in compressed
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
Message-Id: <20261211-b4-ntfs-compress-fix-v2-2-58a968045aa7@proton.me>
References: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2760;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=56WQKelEcLcRgpqLu0Pzcfa2nz0vu2z2W8RypTpRQOQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmwZiwTpuUI3p22Y7vvVufvYbo1Neod0726/45eXHW8Xx
 Tzhe9vijlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzk212G/2WbHP4Lae8P922y
 +TTvSs2rkNDJeowe/TOz6vbv0YmJNGL471qe4f3xVd1tPe1EwyuqnwSYRQwfX/z47CRz7gvFu6L
 NvAA=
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


