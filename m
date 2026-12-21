Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836559;
	b=vsTldEq/PeOmlytXw4qpnKxCK4asnSkH4MXjaJkhy1gRNLGavfexoEb173upcf8k2niM
	 0lxHjv7vo9dg4kSodaql1lRBuEjyQVHMKNP4oID5IEmcqe51DqbR5hoKfEqmWQ8jcnjVw
	 FP9jA4JPcDUTGBHSFjrMyU6lPGkFAqzWSzWurRrbPv6omCCmnEW3h2+qDiahdr75kr6zK
	 QT/bekxTgWEIRIXIY8+WqbNezr69PdKqW0eiZi6M2sfFI4VYOqR9x8kTZpihLEAuxzREJ
	 8JPR0FA/Y5sufIJsELfie/pFBTxRU8N4bsu163p0fahLx32uaae45ZWnj1lyOO2Aw0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836559;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=YOPcked5/634mYTUIMBHllOObuhpqF340mT0KczEy4GDKZyndo/JjVxOB0AuXreKk52R
	 jHBZynDMwNQrngD6QBwZqp+s47UlwaN8qucw4tnzO49NS30vtrb1a1PhQvrtKkRFoP2wz
	 r1E3jeTJmt6iU/1lhtQgc8OrGiB2o2+JVuOpjoC5c4lCv4puojE05ZOGX3AvsmSAlllN2
	 0Yr9nvCR8g8GSCLZjgB79xB2MnlHvhHOlWJis5esZvUko9nnrctgVPjeWPqVZB3HTOuAU
	 BDKS9eWMd1vX6BPrifsIt5WeJ/rQeMLQz/73Tj9JKwFnmiKII6A5yUmyqNgcxYm6HYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVPPFxEP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3B4606A336;
	Mon, 21 Dec 2026 07:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVPPFxEP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836559;
	b=W343T2ZpRYsJtO1w30Qvee2U/EuU2552gt0tB/FRSqnEWU8rebmLnuebyZlbLb4AvzaK
	 sjZtlC7nRlJm3aXUrdCOC23pHes7/zqyCr2Vd/CroGisX9c8I8pKsh3e2xaJ8MGQNLlhd
	 n9PPsKgNWF+xtHnFz2EMRw3DiAcr5c9J5ZbGsCUmHMqDjCYFPNM0YjCSe65J0J0EXEfQX
	 vQ3aEC53z73SRUO/DIg/5i0M0ZfJ96hsF8eGhad17M+eG/0S65yHAQD03cPs+u7gLulJJ
	 TVBhLudj31+5pZnM2jdDUgfon3e5GJh3z3Io/OyOQPwYFuEZ2zqEYCr44/Xm5PoldHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836559;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	b=w3k9zFcbqd/c7gadtywI+oUsSnMWugwmPVOi4SmcL+So1EK/qgSDnhI0oOvc3jrV9lF4
	 SyL3cdSu/kHdpIWzLPoI7ifL9AspWPIGb7iy8oSXCLAuBrCMLJl8hCPC1pRoQ5Pbjkt80
	 KU6kSAuZ7SHR+n97f950A5fwPgwBYjHluxEIW8TbuZ2xDVpj4+LrlZxte4SPxEVY2Ccu6
	 ZL6kz9UBlte2bJG6584yXC1euxHP1TKj5k76GkLDiaY1M/mzy6oDoWl2UR/H7Q49JJAFt
	 k9fTd1E1/qo77TdHbEKoCPcTex/ehGiOhRDxDk/kHSN3KNPMPLvRVugtycQH09kcIVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E28E21F008B4;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836558;
	bh=hLSdzCAvQITMX5jVijkInY294aZfrmfOVfZEkoz3zkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cVPPFxEPBJyCoWhJM/glrwBqpYZwkVVAXHm2w2pAsjqJzqICQFQPlYyIaL1/hi9pp
	 xT9aPCFQIwjG4HLUX2d0K5yQq1GYTlTdkviJZcz/H14C/ySM27QsbfvMlN3FRvBqdG
	 swyF1Eyl8o4/q/dYLtGsDbjgBdMiH2J/VA+5h4Gx1A/xW4ET/d8rBiCjX9U0ln9zgh
	 Q74KUazuIulNcf3pvlu61E1sZRKzQBRMuovMnY+CrSQlDVepuSSqsR7XgIIe1Dsnki
	 fbCjENMozWjlLN9roZ2gPxq+hKcE8LZZ/vRKT67qmPPdzZS1S6tbnmFRIayXFAYlaP
	 JHzOqiSJQbCXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BE2055F80;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:02:39 +0100
Subject: [PATCH v5 7/9] ntfs: do not compress a file that has clusters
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
Message-Id: <20261221-b4-ntfs-compress-fix-v5-7-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2520;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FoeoBV2KY44lFUZ1D+ZgNLrp8+WAvR0E+PDrtk4EdXE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN81ybWsUme97faRz0Q73leeGugt25Gg8Nq4NtnTi8B
 f0FUwo6SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMJHb/owMa1zuy2pHF9v2WQZn
 TDCxdFO2fnGy5aEb0weNDyd7v5TMY/jDITFpYcuLrpMu1/b2szvU6fuVxVYqndM1f6eaeuCp1kF
 GAA==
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


