Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957454;
	b=dh+6mlu/0yzV60tlnEMobLu+AjmJX+Nzn1CqtDP9RteZ1hYHTWhkNDnKiCqUudXH71YB
	 dMLMttbsgS+2Pdwn0QvOlGA7vDwPjYqlzaBYUath3MDL5pe7RLYCmj6UxFBea3NLv0G4N
	 3AvNOnqKesKkbGEV9le26jt3ReqtIPqHiJuA+1nF60R8KF40MF8i6E8POuYNeAdnliUzB
	 pHEsIz5QIRXEkH+wVaGIst3/DDIVVgQkPcLcQUssk0GEN9wLvCKXo+4FQQsY7rkENeo1K
	 UKz25sBRgRpZ7yR4/Z+P4FDprt0zgdtZAT0JmhkON3YHxl71e1egKsetg4IKT2kf3Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957454;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=4emdNKmWdzIAAThL7ojcapNTeI8fnnLsa+KqOFP+wM3jub15JPs5pktSyBhEowW/BWmd
	 X8Gn7cuBBh3iblY1se3j7vZcaaPZA2Ntd00mtJnoeOemrCT6BMQe0kYoZmwiiGbXw2bZD
	 P9UtJEIml6w5hBS21pCGdvX97ydTLTP87+pTSKo612EDHyxvMgACjCnqWo3HbTQbNYK26
	 tcRFd6YrGDuRTq4dyO587kvbMU/neeQGVEYSqXB3kdosG3nwDEVnxZ2zawDoyDlDRvIu/
	 2sWh0cLc1otp3PbOyWQPaiCXSJ+Zmh4Onv36LOrDwDtS1SGyvNGK1eBJwlPRyVEGOpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV6u23X3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EED606A686;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV6u23X3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957454;
	b=Pd5utbwwdMASu012v/rlnujtBNzMlhazmoS4sFjzyn3bIrSsXETA6oK/m48pyBRJHGPU
	 4bIR9RomVgjOAZ50VvRNehmwMT2j/1rmIhrZIoB1kDBGdRJGOqXpMZJ27FS9NakuqzHVc
	 S/iXWagx3b4FAqXde5ZWrCn+zgTDDOCRRp/7kE9jwo268kTnS58N+OvWmkGKxqEhrAgqR
	 PiEbO+ZSRYCbPcXRzUPUmCVEvOyObd1e4VzI8QE811Ejj0CedKrRh9/xx+RWDodI8CYAn
	 3Ja+542qXIKPYcvaTipMgUa7OsLet+1U0WvvBGMIJcwqqIBClfibC76bXjNlPp29deg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957454;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=pF5KXyVvC7mN6hVRgML2DrPVyPbadH3doSv4aURxlTaeU6+UpqFDwf4voHwSYd/opPVn
	 d8HA1vnJ2W9Xmee+Y8MZmo1uKpUjzpV7nzxmqUX/8O+A8v+qOU/Tc58+S787sUFc1HteA
	 LX9xE0FgZRkxxuO9SY9nNDLQej+m8jJ8nrfVtzqe9hZ1c+dkEW1/VlDTOjUElMvq80VHU
	 tgBX+gj7x3oBwXk2xdu3uW4PVQP0WYkjVq/gT2WClwgnQWt1LVg1OTwrHZMHi6v9D4P/v
	 ZTAO0yni5QQV5NiZ3quSj12ggyUHpwJ0k+jjBLXCUKwOEC99EOsLV8hj5H1qLx83Slg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6296C1F000E4;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957453;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LV6u23X3c9Vt838Cn49Qtm4NAQBDg83nfe29KI1qYea5Zjzq1ie2+qkD2BPiVAztv
	 vuv/qNQATNXnScLtPYlTz3EgFTu+PU/V2q6PE0v4LMi1C1UV/EVhveYFcRyqjjd5RO
	 vXT+mgcayhlgo5a31Z9vmc5vq9kR1Llu2CqmlTjoMT4V3FOTAaaWMkUIf8WRNYd8QF
	 p6dCk/JpgkWkdOB86hwD3Jt5ctC/Uzh8w5cb5f/J8CDK1FipW5J6oqqIm5CC232Xxb
	 EmFzDaykcDm3I5ARZVF6Mpg0tpNa8DQnUVLgz1xt/oL+S+bVzi+/ZK56VHsOPkmEbW
	 HcN7xjEfWMDGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4EC756919;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:34 +0100
Subject: [PATCH v8 08/16] ntfs: do not compress a file that has clusters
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-8-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2520;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FoeoBV2KY44lFUZ1D+ZgNLrp8+WAvR0E+PDrtk4EdXE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5R7hzx1aGe/Gvr5cyf5HfKZ8u96J61Fdlk9OBnny+
 kd9XdXdUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImEhTL893DP8rKbwTj1q9V8
 2yvz3LjE/gg/3O2yYLLUUbOSHetW5TH89zlbYWER6J9bsUVA7c+pXYwtpyRfP18o+V90zgLfoz0
 HGAA=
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


