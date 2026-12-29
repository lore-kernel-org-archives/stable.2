Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534400;
	b=YrYJhkFJeTmS0vnaDAT9LrgcHoVwrnOjIe+zIvXhpjGftCwTPHf8kJCELchyWW5Lpt1s
	 UOZCUjYKX+dhL53RHFBXaJmQ1uVZ6DJo47RbJa+37sIjhJ8vouh5Br+9c4RRfJebdSUO8
	 aM5E1MYe9VkoernihqmJs8XGiz+q0U3ZxjwshOgeB7f+lR0tgYS5YnlL/TGBp4xOLU92x
	 jI/6VioxO6vO2Ys/Qcab/NY3Ma+Fl27IplO39nV2/v0ObU1ZU+cKp5eGiJvtI5J00Y6xo
	 ZBIkCx7qlq/l+g+3fRPU6fa8yJYsyyIGIyxz85CFugslzAem37hEjxpgpKIYE2ce6QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Wb18XVkRxVBFJDtbZ+tz1pMk7eJQ608ooYB2iFrppkA=;
	b=Z9DistNEZ5ogmnIHdj7dq8hjGwWKSxL2TZTKYu8BWrH/VHBpfya0+xwgjjp+HgmqSZlY
	 eOcQ7oWpi9Ixn5GNlTKUw1OMQaEUuNDnScWVwZ4HNpuhH9TtrWWaqVqgzS8iNQdPuWvM3
	 YFsEVQ2o9iSGmoIXdZcxFaRscZt40L3tfpdXOBjABrRHmS/4eOSGMNA93gmc+v/gpNXuG
	 JsR0H+r9i/n+X+zpXNt6778zxj1ZLRXX9j8pKUCZO7XzfjVDFolKn1g0iuJBMkVPebPq8
	 l5mYINJMOnr/1DgZ0cIzm0GzRHDSh9R+RNXpr/vfqtbQruUUNvdP/JQ0oBQzWc9CWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O7U5h96i;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB55606A6B8
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB55606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O7U5h96i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wb
	18XVkRxVBFJDtbZ+tz1pMk7eJQ608ooYB2iFrppkA=; b=O7U5h96ig8I/WhmmgI
	nFfRjfqApNltIhLMQ1B3peEVJAj36n7ZQy84BMhK9DpbDrEnUcWuMe3jF7JVp3Ab
	TwqA+P3AO7GHijoxMJgvPgu0aZKkkJbvQokU+T9rmKxEaPyPcw8ym0HnFnRE5N0M
	GFCCCk8PAMXvbzQzK6NBblrQ8=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnb6vndDNr7u+vRA--.16708S4;
	Tue, 29 Dec 2026 16:52:57 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH 2/2] f2fs: enforce quota limits during move range
Date: Tue, 29 Dec 2026 16:52:54 +0800
Message-ID: <20261229085254.3232230-3-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261229085254.3232230-1-foresthhys@163.com>
References: <20261229085254.3232230-1-foresthhys@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnb6vndDNr7u+vRA--.16708S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7try7XF48ZF1DKr18Kw15urg_yoW8AF47pF
	y3Cr15K3s5GryIgF4vyw1avFySgFyxWr4rJF4kXwn7Zr45Xa1SvFZ2ya1Yvr1jqrWfX3Z0
	qFWUGFyUur4UCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bnT5LUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0An+BmszdOlOQAAA3q

When move-range installs a block from a different inode,
__clone_blkaddrs() accounts the destination through
f2fs_i_blocks_write(..., false). The quota accounting used by that helper
was introduced with plain user/group quota support and invokes
dquot_alloc_block_nofail(), which ignores hard quota limits and allows an
unprivileged move into a file whose quota is already exhausted.

Reserve one destination block before changing its mapping and claim that
reservation when accounting the new block. A reservation failure therefore
occurs before truncation and returns the quota error without changing the
destination. Same-inode moves do not change quota usage and retain the
existing accounting path.

Fixes: 0abd675e97e6 ("f2fs: support plain user/group quota")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

 fs/f2fs/file.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 4d99847e843d..2546c7d581d4 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1528,13 +1528,20 @@ static int __clone_blkaddrs(struct inode *src_inode, struct inode *dst_inode,
 						dn.ofs_in_node, len - i);
 			do {
 				dn.data_blkaddr = f2fs_data_blkaddr(&dn);
+				if (do_replace[i] && src_inode != dst_inode) {
+					ret = dquot_reserve_block(dst_inode, 1);
+					if (ret) {
+						f2fs_put_dnode(&dn);
+						return ret;
+					}
+				}
 				f2fs_truncate_data_blocks_range(&dn, 1);
 
 				if (do_replace[i]) {
 					f2fs_i_blocks_write(src_inode,
 							1, false, false);
 					f2fs_i_blocks_write(dst_inode,
-							1, true, false);
+							1, true, src_inode != dst_inode);
 					f2fs_replace_block(sbi, &dn, dn.data_blkaddr,
 					blkaddr[i], ni.version, true, false);
 
-- 
2.45.2

