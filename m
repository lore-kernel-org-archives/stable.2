Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008043;
	b=4Nx16inKET3qET2MJzFeoDbvFPzzXizj7Nz3LX9egcZIVFpK6wcnV7bNW9IXEaw3N2+5
	 CsMb3LfpPPCt5jJ3UyRVH37mb+C/QWRD6fzi/lCpcr0peOLr0PrVF/qv5cXC1GopDwapj
	 kTlF7r9OXnZ/1ho5a59mIm9GDbr4sr3FhT00uVxE9zAmzfWkFcuYx8hU/XvR68dw1xVBX
	 7+rQ7pXTywelBw2zIFgsEnUfPqvSI/aPFf2S/klby1g3NhZCds6BGDzhJSTuVXKTZkHPK
	 no1Gp+xq4vDphvdrZh8y+lf7zj8CvuyA/pPZ27OL2BEUZmuGY5ah+Z0xpDBRaXnG8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008043;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GSFTpM5F8EpRgMRp/n5vqWg9euDdAvJG5UU5MAwnz50=;
	b=lMoVinYXhDAqRHs7v+uZ+KYhhQgoTWOdlti2DYrYQTTExO0q27tlULrGk4T/YDN7AvAM
	 c99VcykUlUxBsuzVL3WxPRIdznHAr8ecdd5bM2Y88ZkoPi54f6uq74/QwRucec6hIKK2o
	 PTRBpjs5CMcLroC0RajeBD2gNP4CeSuVc9do5bOioZrQEsSf/EMu/Y15Fzq2b9vm885GL
	 d9A3MuodyuzCQ0iiq/BsKvGTe24Gq+yn/PMhYV6zNR93c/5YxLEkIRYIqDVBmiKPvL9/F
	 XXZbz3MONGrPh3k44S9lGuK+/vc5Aba4z6G+OZABcvMfYJfSEcEFZa45NHDY7UNFgnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99660606A325;
	Mon, 30 Nov 2026 03:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99660606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 24fc2096ec6b11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c22afa37-65cb-4ceb-ad18-82515e08a7e8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:09ad6005c90af0f138420c3dd7672c21,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 24fc2096ec6b11f19a56ed5b684f684d-20261130
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2121327050; Mon, 30 Nov 2026 11:07:15 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 6/6] ntfs: read initialized_size under size_lock in the mmap prepare path
Date: Mon, 30 Nov 2026 11:07:08 +0800
Message-Id: <20261130030708.59798-7-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130030708.59798-1-zenghongling@kylinos.cn>
References: <20261130030708.59798-1-zenghongling@kylinos.cn>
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

ntfs_file_mmap_prepare() reads ni->initialized_size without the
size lock when deciding whether a shared writable mapping needs
its initialized size extended before the faults start. The field
is published under size_lock, so the read is a data race on the
protocol the other readers follow: a stale low value causes a
redundant call that __ntfs_extend_initialized_size() re-checks
under the lock, and a stale high value skips the extension and
leaves it to the write faults.

Take the snapshot under size_lock like the other readers.

Fixes: 9c87959601e8 ("ntfs: update file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/file.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 956aad92cc72..d6b2fd186b92 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1048,14 +1048,20 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 
 	if (vma_desc_test_all(desc, VMA_SHARED_BIT, VMA_MAYWRITE_BIT)) {
 		struct inode *inode = file_inode(file);
+		struct ntfs_inode *ni = NTFS_I(inode);
 		loff_t from, to;
+		loff_t initialized_size;
+		unsigned long flags;
 		int err;
 
 		from = ((loff_t)desc->pgoff << PAGE_SHIFT);
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
 
-		if (NTFS_I(inode)->initialized_size < to) {
+		read_lock_irqsave(&ni->size_lock, flags);
+		initialized_size = ni->initialized_size;
+		read_unlock_irqrestore(&ni->size_lock, flags);
+		if (initialized_size < to) {
 			err = ntfs_extend_initialized_size(inode, to, to);
 			if (err)
 				return err;
-- 
2.25.1

