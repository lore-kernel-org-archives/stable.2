Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944367;
	b=D8w0i0fYLJcXqb0iLETR5LAyDMtZPvPRQSSbNqUc5MA0kaDgMdcH3b65Guj/wompYg8J
	 9uhk/PzHsTtH5fxa4elFpmkrsyFvWXN+qsrS4FBNLQRVAKdvay5gmMUXR+U+R5bNpVslc
	 RWR+/p9XLhg1LXMdZkdR/1iXVt5V/eePtt3RAhEWN7DngaK/qSk/okrwBuSFmC/+kCaVx
	 u6SDbEDk4AqmNxi+lbB1FfK1/aL7szB6KVDT807rdk807ROniGwd6gIXNVAkq8tu++U0C
	 3dZJgV+1k6pxV5XLBBsJQx9mxRap3gYEj+9gcQoOV303bc+mHgBB9VWUOgNidzn0yAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944367;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=4Jmm/qaVBEeZ+c5yI7zlkk3+grbbnKqFM5RamuCanQE0Ucymc5Bfnosfv36tmC+dTdpk
	 +BXIHrE7Iz78Nlh2XP4Y96hH/KsOS6pSrMYBmKVTD8F6sMHPjmM85WmzOC5g/zSl33LVS
	 xJy0ojzDngentRsTXINK0W3Z/jNr2C2UzzPe/sdYchq8nU6A8piT4qMj8mFnyCxDObDk5
	 mnz4xsiqvYh/DouZ1jgTJmHvqi238elLUBhcTLWePu2vsJQng6exokugf+PLxkkuEkFuZ
	 iXWw/D2amPPRs/TqptalKni0NWy+lSgvt1D7JVIPwqI+Q7P9v4FG3lLd27g7SV9hpjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhrHQG1M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF18606A6AF;
	Tue, 22 Dec 2026 12:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhrHQG1M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944367;
	b=VsimdOULn/345MiNEgworLZ0OAW1Di+ZLgzWXS2LFameYfvE6/4VAYdfXMI6LkltS1ZH
	 RGQ1vTyxTGJsqe3eQEBwMnvmz3UanhE4JWlX/xIQhPl8avj5zQkhqyMtsuEiliYNUpIWB
	 Yxr7cMdHtP1k+8CkH+LhC/S6H95yzRYPTx8g7x0nvqqTUMaByrgck5JuieoIMGQorDqaE
	 LC6ZCBJ+K4mrSc/G7uBj02dYDb2ypXyr7cyRvRj5gs1yYglwI9od+z0/7+BrfsQqHUded
	 WzWZIIQyJVaPaBbCfECAbnNCGjM8PXh9CxlAN5auEfECrJQ3UtF5tQJYF3aKz89I+og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=ilL9vAHVsf9avlb1eFo8m3qmPr2ktw3Bv9bXAKVkE0x/MNOnDirxLNOotQRpufQG0YYQ
	 sOKbzn/nBsQQeu5MONphUQwsswzOEqyYwN3TNujAIeH7rgSTfoLqCp9IH4ooWHyEwH5Kn
	 ZgbhO9T2G/xGy3WWBtrbQHABaMjTwOfbsqeuHp6IQejiL0YuN2jGpsOukZqznnjnNrO/f
	 GQLFvpXEt0HogxCC4ChPLu74xiZ+7OyL4sMyVWRTJM8CQzBHSHR0pPZLlZ4OJG8fQPUYb
	 5qMsaFYJ2unRX9RBe4vcHMqKyC7q4YWNaOhSo1Yl6kjs0fEwyzyaBdqD5wF8A3Oe33A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B3DF41F000DC;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944367;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MhrHQG1MCAYOuONeSXnWgkkPcx4pwCGLWZGr681dBmB12n4UgkKSWXMz71HArJV81
	 1p7oz5JiU/iHilNiKhWCbfNZxvVQPG5Hjaa+GvkMI1FHZ1uy/iMIQ/XhmHOhE031hi
	 Emhy9kqCT/zh2rhxhRxTgIMFf7B8NWOQwOrzas4566c5tjmWXPjG5ARxjI3C0t6kMt
	 2t96krT3tO/mx2oyYoaKQmcd/nwTiuEk26s5EVGGsrfPWY5o9Zp2P9OoC6gMzCVyFW
	 i6DUKEJTR+ILDP4PprQKFJ3VDKzS7k1dFWejNEEn81Uk4q8l+S34Invemlq+bSnZfO
	 MaKLHCUVhohHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41C9C567F2;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:25 +0100
Subject: [PATCH v7 08/14] ntfs: do not compress a file that has clusters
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-8-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2520;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FoeoBV2KY44lFUZ1D+ZgNLrp8+WAvR0E+PDrtk4EdXE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEvWe6D0xim+/d81/Md/Efc6KK6fPxb1ZJ+vv9ME/I
 Kjxqy5TRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZScoyR4eLOQ/M+x+kUeLrk
 x3xPXX2yY8fS5IflU1POK8lxb9Q9KMHIsOnoch3LNz+y301Y80Zw/bagYysFTO78lW3Q73764d3
 bCH4A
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


