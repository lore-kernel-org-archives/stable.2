Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936324;
	b=ldkgieLlMUIhhWfQCt7EVilpbassxlxukyempBb0nHb+QaSw45UvvdQQ3sA5Gx9Jd58Q
	 OQMCAqpVpHUtaWAF4KBI4eME5X8AG+D765KyHhumik4Q+Ofcm4iPy00hJOZgObhx7VnF8
	 10ZfOrer4f7hE9bCufIfRkIHxyUoR212oZmsKYlMfqQZPvgpkIe+MAOO2BhAj3zJDIMvR
	 LgpnhIFu/m3kIgGf/K09Xw5XCo9xHfi5bWb0MJVFIXpOMmlOZA2MNQvUVitcG0fGO2s0v
	 FMTfjR+vClRrSP+cqZCpcr/W+RX/Asqb/MIbjcStdcl85pEPYpH/0fhUfyNFiZh8xbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936324;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qqppSiRcZU5P8uNyqtGjYMMhjYaAwIGj1ak2p0TTZas=;
	b=PsdaQTCER/RNl7iJRBjtErltTZgirloSL4ITEbltlG0XEqbAVx7ann3c4+1bDcbyOSW2
	 S0Ecal9W1XPmlKxEct2D/ckXR85uM3wrFuq4SxvJSfDtQx3cYinyorq0em2jPWaMhF1kC
	 tLvLMhyIZyblEgrPtX+Gl/R3Mfg1B5hgGR1LOSY4k3RE6GESCyzW92uBV8xRajtFAY5t1
	 yDf0tSBs813Qm9LuJPV5sxxuLGUX8x4a0vKQu32MPvwSyslHW2zl2UWakoRZpGUArlPgI
	 X6qRcPw+UoErSa+Zyg2szYC9dk5a2+gfqXpnygKHd46uaFFTcFMW/JapeNrK+tUG1Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEd14sHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F23606A32F;
	Thu, 10 Dec 2026 20:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEd14sHQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936323;
	b=HmwcDhEjIYu3CHnYab0iowyjKAZJIX2GG0punLFilIzxm/SRqPeZn4gOA8/zL5twrXTG
	 KCIPHZ2GZxsNy7GmbD0G76BktlTO122jTSCYR+uy3MNo+e9xywjSIJTXT/mxToqwUsa+N
	 d8QonL0F3bDQCxOCJDJWqrIGakC+2nVj8UNbUy9GSzhDwPzdFH9g5KaiJFOKEtdc4E/gV
	 bjTlBQ+BZpeHlhstY11VtYLWkk3/ctjEKkpAHK2NXtiCYK9wYHJijiQpCtK80V2H88IMB
	 cxpSqSAaiGwR+LEiD7L2TT1matHhbEjyPyccLlh/31bV+k7lQaTK0NU3ww8u7lwJYtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936323;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qqppSiRcZU5P8uNyqtGjYMMhjYaAwIGj1ak2p0TTZas=;
	b=UrsBnuazanuNz/kPgdjWPse3s+foQFM26vBXkqw4hcyxOeoCM7p0SeHryncYXtSo4QmR
	 0B9KOw4qG4ydZtfptb3W+NbbaUo1MCwZJ+69vdBOZTnAGhPdN0H/xTfCP0FDRsZZOETSy
	 KOwNJz97fdp2BOdtMj5/9OIpLbf3voJRfVZoizAKPeQKgPUW/k5eJF6RlJgpAMYEaHTqo
	 1NFmC5yp6TpgpQFh+Bghlc+Ar/BM4c9xmsSUjlgb+tFHl+Tp9ZN4i0djcIcb22E7FG4On
	 z2BpOgzelK/dn/UjRLbE9/d5wJKKT+h2fasvs03ZmMX6RPo7S+Iw8n8htvp+LeDWMKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A7DA1F00A04;
	Thu, 10 Dec 2026 20:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936323;
	bh=qqppSiRcZU5P8uNyqtGjYMMhjYaAwIGj1ak2p0TTZas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TEd14sHQ9DKVohoisFoErov6dzF29Qa+wF0HBuJ7Mj5uVMfARkGXebUiJRPVBqV0F
	 OZAAHy1ZpP76F6EEZn0H9BYBoJ0aldQ1biIObtXEiyRKBqzZQ5POKNdGZkNaPoboAC
	 bNc3pcz5vCq4wro/Iz2TpmqvYvZHCSMVx+mVmaIS79rJ1KjLjgPU1aE3en4qRZcKio
	 lg9MUPzZu7+36joMvobIFVpCx4IXFInyxWAVOxtpFx8iOBEeVhaczfbrTj6uvAq90D
	 CHccob8LSykV3s8G71a+DJM7rcBS0W29tTWX5XBsl/bI8pVByeDOKQLNH7Cp6repW2
	 WCtPgc7MmUV0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B902B522F5;
	Thu, 10 Dec 2026 20:58:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 21:58:40 +0100
Subject: [PATCH 2/5] ntfs: allow index root resizes in compressed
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
Message-Id: <20261210-b4-ntfs-compress-fix-v1-2-e47c6b90a93d@proton.me>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2760;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=8XbJseETqOUCG9qf2uXDTzD8onFzekFKHj0mHpD2YSg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxpoXqzHr/r2TdXBjgobIid0Bpwtnr6g2PzZS9yPKneG
 bP8WppdRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbiY8LI0CpZ++z9D2VPBu/Y
 smWtHDsXlBd3ca1qa2lhUj+zc9ZHbYbf7N3iN1n/M7yt3MGrmaZ/+e61WdsT952bK7vl1WU9uVk
 /2AE=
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
index 550e2a3db38..a31299d14a5 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5049,7 +5049,9 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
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
@@ -5422,7 +5424,11 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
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


