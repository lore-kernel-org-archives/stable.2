Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875466;
	b=bUsb+6rAyeV20LMsVFRSMf+tEbvkArHgLUZI2NYIeFVYxFLSKWLfn8DzbPL+bvI2cEiA
	 74lG/Qm+ot1HjshOqf3imn81lcw9kt+J7Pq+340IOnFYjGbPdhtcnZiUtpaWDhUJ7mzrs
	 aW8mBOoN9bNn1QjkIo12+1JEjhhrXWuRf+OIcTfwdJ7K3MrbKBEWpVVUx2bRIAaCzflEc
	 tikii0Tzpe+QduZ8x5cXLkryEGU5ouRJ0khlgtXxc2gDCTrajtiZZoJyv7ZQULSaOuF20
	 BrGD7iHYzVUl4bwPvRUnoa/PQsE0M+APj9682//TI4SONxL9CvX3jCTU0XS2K+ZfvnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875466;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=z6s59DxvqElmh7SuuR4lYbK3ewFT5rU5seECh8zLY/8=;
	b=U+u61/KPkN57CEr28Su6uD0Q4QUxkAIfVLokKbvoLtQE8IhWKyJtD866hFxDTyidotc8
	 +Z/7RhFsekEH8WnBlZ94ZE1IAwDvKg6QD1ifeiOGPp+lIeQCWmsIWFuBtLakqp56Q0b9y
	 l9JpNq0kfOwDUwcmHSuDtAPlGPK2rX57WVpIlbLvbIMjeKftEPWdKe/VV0mSv0nEaTISl
	 EiGdpcl9Vng3XIzI1dxJj/+CGwqqNcY1jW8gfQRsEok/b9dHLS7dLSyXeUw3SdmTGbGsY
	 xM9NULd5AKD6/ZDiNz6W4UrhZn1hDRtyGaG0K/+G4bNY7WMVD1iMQGjuUQADQulCaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qNDdOlYY;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEE1606A31F;
	Sat,  2 Jan 2027 07:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qNDdOlYY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=z6
	s59DxvqElmh7SuuR4lYbK3ewFT5rU5seECh8zLY/8=; b=qNDdOlYYGrIlqCsH2C
	noYQgC04QRLUwB/Qp89o2B6i57E8uQM1VMP2U1BqRkvRWObgHyDx1XhkiTbyxnyU
	BHa+qqDsghskEgDF9ItZP1doxK2K/vDHwdUFzl0jXquHoDvJjHi60z8eLq/ftlLl
	locikEU8G9mMJmCUc3BNV5n7A=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBnbpcbqThrXboBSA--.15688S2;
	Sat, 02 Jan 2027 15:36:59 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: dwmw2@infradead.org,
	richard@nod.at
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] jffs2: use per-call buffers in jffs2_compress()
Date: Sat,  2 Jan 2027 15:36:58 +0800
Message-ID: <20270102073658.3214610-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wBnbpcbqThrXboBSA--.15688S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jry8Wrykur1kCryftF4kXrb_yoW7GFyfp3
	sxGry3tF48XFnrXrs5Jr48KrySgrW0gF4jgr4xt34ayF4Fqr97Xw18t3s2vrW5JrZaqw1v
	ya1UJr15Jw4UXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZF4iUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BtZ7Gs4qRuPyQAA3x

In JFFS2_COMPR_MODE_SIZE and JFFS2_COMPR_MODE_FAVOURLZO,
jffs2_compress() stores scratch output buffers on the shared struct
jffs2_compressor and drops jffs2_compressor_list_lock while freeing,
allocating, and compressing into this->compr_buf. Concurrent writers
and GC threads can race on the same pointer, causing double-free,
use-after-free, NULL dereferences, data corruption, or memory leaks.

Allocate per-call work_buf and best_buf buffers with GFP_NOFS (avoiding
recursive reclaim under f->sem), swap them when a better compression
result is found, and remove the now-unused compr_buf and compr_buf_size
fields from struct jffs2_compressor.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 fs/jffs2/compr.c | 48 +++++++++++++++++-------------------------------
 fs/jffs2/compr.h |  2 --
 2 files changed, 17 insertions(+), 33 deletions(-)

diff --git a/fs/jffs2/compr.c b/fs/jffs2/compr.c
index 764f19d..baac8f3 100644
--- a/fs/jffs2/compr.c
+++ b/fs/jffs2/compr.c
@@ -152,7 +152,7 @@ uint16_t jffs2_compress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 	int ret = JFFS2_COMPR_NONE;
 	int mode, compr_ret;
 	struct jffs2_compressor *this, *best=NULL;
-	unsigned char *output_buf = NULL, *tmp_buf;
+	unsigned char *work_buf, *best_buf;
 	uint32_t orig_slen, orig_dlen;
 	uint32_t best_slen=0, best_dlen=0;
 
@@ -172,38 +172,25 @@ uint16_t jffs2_compress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 	case JFFS2_COMPR_MODE_FAVOURLZO:
 		orig_slen = *datalen;
 		orig_dlen = *cdatalen;
+		work_buf = kmalloc(orig_slen, GFP_NOFS);
+		best_buf = kmalloc(orig_slen, GFP_NOFS);
+		if (!work_buf || !best_buf) {
+			pr_warn("No memory for compressor allocation. (%d bytes)\n",
+				orig_slen);
+			kfree(work_buf);
+			kfree(best_buf);
+			break;
+		}
 		spin_lock(&jffs2_compressor_list_lock);
 		list_for_each_entry(this, &jffs2_compressor_list, list) {
 			/* Skip decompress-only backwards-compatibility and disabled modules */
-			if ((!this->compress)||(this->disabled))
+			if (!this->compress || this->disabled)
 				continue;
-			/* Allocating memory for output buffer if necessary */
-			if ((this->compr_buf_size < orig_slen) && (this->compr_buf)) {
-				spin_unlock(&jffs2_compressor_list_lock);
-				kfree(this->compr_buf);
-				spin_lock(&jffs2_compressor_list_lock);
-				this->compr_buf_size=0;
-				this->compr_buf=NULL;
-			}
-			if (!this->compr_buf) {
-				spin_unlock(&jffs2_compressor_list_lock);
-				tmp_buf = kmalloc(orig_slen, GFP_KERNEL);
-				spin_lock(&jffs2_compressor_list_lock);
-				if (!tmp_buf) {
-					pr_warn("No memory for compressor allocation. (%d bytes)\n",
-						orig_slen);
-					continue;
-				}
-				else {
-					this->compr_buf = tmp_buf;
-					this->compr_buf_size = orig_slen;
-				}
-			}
 			this->usecount++;
 			spin_unlock(&jffs2_compressor_list_lock);
 			*datalen  = orig_slen;
 			*cdatalen = orig_dlen;
-			compr_ret = this->compress(data_in, this->compr_buf, datalen, cdatalen);
+			compr_ret = this->compress(data_in, work_buf, datalen, cdatalen);
 			spin_lock(&jffs2_compressor_list_lock);
 			this->usecount--;
 			if (!compr_ret) {
@@ -212,22 +199,23 @@ uint16_t jffs2_compress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 					best_dlen = *cdatalen;
 					best_slen = *datalen;
 					best = this;
+					swap(work_buf, best_buf);
 				}
 			}
 		}
 		if (best_dlen) {
 			*cdatalen = best_dlen;
 			*datalen  = best_slen;
-			output_buf = best->compr_buf;
-			best->compr_buf = NULL;
-			best->compr_buf_size = 0;
 			best->stat_compr_blocks++;
 			best->stat_compr_orig_size += best_slen;
 			best->stat_compr_new_size  += best_dlen;
 			ret = best->compr;
-			*cpage_out = output_buf;
+			*cpage_out = best_buf;
+			best_buf = NULL;
 		}
 		spin_unlock(&jffs2_compressor_list_lock);
+		kfree(work_buf);
+		kfree(best_buf);
 		break;
 	case JFFS2_COMPR_MODE_FORCELZO:
 		ret = jffs2_selected_compress(JFFS2_COMPR_LZO, data_in,
@@ -306,8 +294,6 @@ int jffs2_register_compressor(struct jffs2_compressor *comp)
 		pr_warn("NULL compressor name at registering JFFS2 compressor. Failed.\n");
 		return -1;
 	}
-	comp->compr_buf_size=0;
-	comp->compr_buf=NULL;
 	comp->usecount=0;
 	comp->stat_compr_orig_size=0;
 	comp->stat_compr_new_size=0;
diff --git a/fs/jffs2/compr.h b/fs/jffs2/compr.h
index 3716b6b..42ec8ac 100644
--- a/fs/jffs2/compr.h
+++ b/fs/jffs2/compr.h
@@ -56,8 +56,6 @@ struct jffs2_compressor {
 			  uint32_t cdatalen, uint32_t datalen);
 	int usecount;
 	int disabled;		/* if set the compressor won't compress */
-	unsigned char *compr_buf;	/* used by size compr. mode */
-	uint32_t compr_buf_size;	/* used by size compr. mode */
 	uint32_t stat_compr_orig_size;
 	uint32_t stat_compr_new_size;
 	uint32_t stat_compr_blocks;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

