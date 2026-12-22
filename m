Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899136;
	b=2Yp5+to3pu/k/UFe4a4XNFNNCcB14FjqpY0XlyYE+XieEpeAXGTCgqAYvQsIn/8fDpor
	 y5l1bv5gzRCZpq8N/yUbKU1NFiEaPQSoHYdkO4bIbbA7edcgq4e98TbV0JA6AUXAX5Vbm
	 i8AzKgGOzDoJ2S8jABHQ6JSiY36Nq3Iq28CSDujOOgehh3P+fiu96dH7c9JO92MSiXbhi
	 aGXWuLHQwQE4hv9sfdAPpXKgN7TpsTAg+wr3be9bsLzPI1ToLStnTF0ZOytlnk5sHRNUM
	 PPAJP+tYXqe4zG9gLKg8p7+mHOFZN6ibVXNbmwCrR4uiLAaCjdg24l686q4LmAbI6DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899136;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=B92EBT58XglZA2AQNlgkDVopvYkmTBQOokavxNPQq1+ddMXFSQJpDg0InslJsDOzB4hb
	 7mShKVND8IXdyCyB6NL7AQQd7pHn752c9y4tIQ1pICCz2SGTNucR867giL5UQZSoHauO/
	 8HOMp5nMqOp8CYIS9RPv1oOJXs8IDEl2Ee8BadPITJl4MxDBFQiZBskkaT0s6W3ob4SDP
	 v12y3ILlypD0FTbk8XS+zFTRVsKwNvgYI9JUQhMA0ZEJ6XjHMgAWLo3Gs3wnvT1TEsDcM
	 QWfq2LZcQMgjSAeu7gL9TS5cFR4ciqRS8jAoJbSRDskdv0vdHxKh4Hb4PhF4cSW8QIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AflPICck;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF8C606A33B;
	Tue, 22 Dec 2026 00:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AflPICck
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899136;
	b=GuW/HH9A2rX0tD/r31zKXz+0X7plSxPbj55P8jVFD9veOTu1XL32KlWivXk4c5gR3oY+
	 G9PR7TtNLfouKpTsCtZPysKUsESepSawiSmmjawaTaZxJ6V09meyOAZbgnt+KFk837SG0
	 5PzJgwxwSa07V6EdJBGCXuCHNF3EbMllfJ/I2otrwLyhBfZp4zYJmlJ8s6VXiMbTYYHTS
	 F+h2ezYbrY0SJWOKSDpVNG3RI0FUK76NiR1y+IiDQ4vPg6Mgj/weMoQWV9xZfsa3rCglU
	 DNrZ6Biy6IEO7kyQWxMUrUInhlJNfW1PxBkVNVDB/PbuU4wvtYgXNtT1PKgYDbKtFHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=s+iQ/ltVx1RmhyzXMIKWcO7twIWmaHF+OBWFB9DPEos4GteW2Kfa1IAYH1y/x5IqM3f0
	 v+vWukUdyVXIPH2PFiIjbFXxoaQwoxiRPv3JVV06cYYvgKG1ahqNG854ihsU6vr8sa1Ze
	 Re7XkRhHXOgT/412zlpJyLTaJ+Tye+hNrLtKwu0s+frrey9Ytkwmpil3VHwzlj/Y1MPAW
	 wbyuMr3qomQme12KbyVXvnSN5Q6zFkScOa390GsnKg/xKGAflvVgmMgCsCqcjMaQf4/7Z
	 xEoAtuy5Lyobj6muZxvWh2p4DKGYY4T3DckKeihw7WdpmKZ7YwSCG+3zHuGr8BlCxsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C47E1F000E8;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899135;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AflPICckbzL/Lz4B8+64g4Yq8fijb8YOcVUSfoE/ToKUxrknacaB2XCRppqdrLNlR
	 +jbzxkxrJUjof3jC10+Or9V+nls9OBgnS+8TazBkk52ekNvPU9uoQn1tEoymqrnpyM
	 dDaedQsPyIjsSus6RL6jlhLs1WolTzl7f3c8BunkVVQjmpDMX8ov7LMAct7ZdG7PPI
	 haDqSaA/mHJzep3LP+IgFTmmrgscHv92zwyR1KtyJ9/ZDxxvKJ3Ox2+M/O8hNi8p9F
	 t7B/p2h57sF1dJ6Pw/6Fg1d1N04VlKgMLb3Q4cXAdxCF4zXf/VA1JJCjpfSkSG10YJ
	 ilSM++d9gdvfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C086956538;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:36 +0100
Subject: [PATCH v6 07/11] ntfs: do not compress a file that has clusters
 allocated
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-7-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2520;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FoeoBV2KY44lFUZ1D+ZgNLrp8+WAvR0E+PDrtk4EdXE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw1V53u90LHb3aCpOWesr/FGl73rhlZk2WvUsgbKrX
 kozdu7uKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwER+HGD4H3Js+bI1KTWl7rv+
 rGe4LXlnSsvvtUL6dr8NnZv+OQhLrWJkOGbA9NarwVdqjtEB8ZebZ5eKrDB8GCSgxsZ8f1Z1wpv
 jLAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Setting FILE_ATTR_COMPRESSED through the system.ntfs_attrib extended
attribute is refused for a file that holds data. It is allowed
for an empty file with clusters that fallocate() with
FALLOC_FL_KEEP_SIZE allocated past the end of the file. Compressed data
is kept in blocks of 16 clusters, and nothing makes that allocation end
on such a block.

A write that stays within the allocated size does not extend
the allocation, so ntfs_write_cb() tries to replace the runs of a whole
block that is allocated only in part, and the write fails with -EIO.

To reproduce it, fallocate() one cluster of an empty file with
FALLOC_FL_KEEP_SIZE, set the compressed attribute, and write one
cluster.

Refuse to compress a file that has clusters allocated. Also refuse
to write to a compressed file whose allocation does not end
on a compression block, because a volume can already hold such a file.
A later patch replaces a whole block in the runlist at once and relies
on this.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/ea.c   | 9 +++++++++
 fs/ntfs/file.c | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 63c705a01df..1a49038e44b 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -759,6 +759,15 @@ static int ntfs_new_attr_flags(struct ntfs_inode *ni, __le32 fattr)
 			err = -EOPNOTSUPP;
 			goto err_out;
 		}
+		/*
+		 * fallocate() can have allocated clusters past the end of the
+		 * file.  They need not end on a compression block, and
+		 * they hold no compressed data.
+		 */
+		if ((new_aflags & ATTR_IS_COMPRESSED) && ni->allocated_size) {
+			err = -EOPNOTSUPP;
+			goto err_out;
+		}
 	}
 
 	old_name_ofs = le16_to_cpu(a->name_offset);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108cec..82c3b2f205e 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1125,6 +1125,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		goto out_lock;
 	}
 
+	/* Compressed data is written in whole compression blocks. */
+	if (NInoNonResident(ni) && NInoCompressed(ni) &&
+	    ni->allocated_size & (ni->itype.compressed.block_size - 1)) {
+		ntfs_error(vi->i_sb, "Inode 0x%llx has a partly allocated compression block",
+			   ni->mft_no);
+		ret = -EIO;
+		goto out_lock;
+	}
+
 	err = ntfs_file_modified(iocb);
 	if (err) {
 		ret = err;

-- 
2.56.1


