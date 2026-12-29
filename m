Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524015;
	b=IRvhtU7tMbaFTix9l+rLZEdiMz/DjLFQRpx3+YwOKk2naIL88EhewqpMReUbbYdrH0tU
	 HT6rzK243lqD2IKhzLh1UwIOengcjCoG6locSRFfbaQdjAdyVJAE6edOApZKck1n2BKv6
	 gmgXR3hIBLeYZhzunrcR5+/Kl6s/f5XpePHnBSHDiaB++92PKFQspAjkII++hKLUORPT4
	 GtkPlx8cK2qIF4eWIrAqTCEUQY6rAV56jvRoEaGgRDSEBt9gd+On25fFhBdGlwm5PCdu2
	 92CJWX8mzi8/vuGl2ulga81/ZJWkHamNzx7VI/bAYic2iSH1OA1PwwsUxKVcZMqNMtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524015;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOoc+eykscfwZDslOOhtoJPCRgTrMyXCnY5HtLYtmH8=;
	b=V5i/S4g7cLdlloxtg+a7XSFlDcYV/h/6v3zO8UN8iSjYjGCsH3CuxavasH1H/CID9mim
	 PvtfpLQoOZX1JZEZEIv6zRdVcOa4PEgINc55jZbjhm/6UFTOrTvZs2hJhSFKLCET2mkuc
	 PfMx7dtnsgnlBSbMQCwmEskbi7zihZwfkhbZpdwb4tVUCgZPth6W2KGdBmErL4CW2y78S
	 LcdOT+tWXC74CRIRydWpt01dHyG9tAwVKR9ZdyJLGYqjRYxZP5uJyso8GFiL2ib3kyeGT
	 4iAwsIGLYxozHRPVrWKQsoxvyi73GnRNvgFm2W9SDXnRgxMB7YQTbw6HoFc1gBzw6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hnGP3+Jr;
	arc=none smtp.remote-ip=95.215.58.51
Received: from out-51.mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550D6606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hnGP3+Jr
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NIa9qgmXl+QbLWznnSmQdnKtcyuyo/G/MTLUeI129J8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524012; v=1; x=1799128812;
 b=hnGP3+JrOZQyyA+FrixDOwxTsOlyZ2iE2vtvOqEN9p1RHczvvT1ib3840nlJys8wWxKbRILo
 I0zAvEMJiUgJvMadtFpYvlC3du0L4v5DHR4V+qEicw/XK3GM/PMAwsC9nMYZqqybfvIrecLfFQO
 9wjo1zVGT0EOEk9AODOY0BW4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 072bb70c0e3c6ee8;
	Tue, 29 Dec 2026 06:00:11 +0000
X-Mizu-Trace-ID: 072bb70c0e3c6ee8
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH 1/2] erofs: reject invalid physical addresses in 4-byte extent records
Date: Tue, 29 Dec 2026 13:59:43 +0800
Message-ID: <20261229055945.677287-2-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229055945.677287-1-cui.tao@linux.dev>
References: <20261229055945.677287-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

For 4-byte extent records, the physical address is derived from
a shared 8-byte base address and the physical lengths of preceding
extents.  Only the encoded length is stored in each record.

However, z_erofs_map_blocks_ext() uses EROFS_NULL_ADDR to distinguish
these records from 8-byte records that store a physical address in
pstart_lo.

If a corrupted image supplies a base address of EROFS_NULL_ADDR,
z_erofs_map_blocks_ext() reads pstart_lo past the end of the
4-byte record.  When the record ends at a page boundary, this
results in a four-byte out-of-bounds read.  The resulting physical
address can be reported to userspace through FIEMAP.

Reject EROFS_NULL_ADDR when reading the shared base address.
Also check that the record contains pstart_lo before accessing it,
since accumulating physical lengths can also cause the running
physical address to reach EROFS_NULL_ADDR.

Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on x86_64 QEMU with next-20261221.

Before this patch, FIEMAP reports fe_physical=1 for a malformed
image with 4-byte extent records and a shared base physical address
of EROFS_NULL_ADDR.  Reading the file also returns data from an
incorrect physical offset.

With this patch, z_erofs_map_blocks_ext() rejects the invalid
base address with -EFSCORRUPTED and FIEMAP fails as expected.

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..b39eeb74a65f 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -533,6 +533,8 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (IS_ERR(ext))
 				return PTR_ERR(ext);
 			pa = le64_to_cpu(*(__le64 *)ext);
+			if (pa == EROFS_NULL_ADDR)
+				return -EFSCORRUPTED;
 			pos += sizeof(__le64);
 			lstart = 0;
 		} else {
@@ -549,8 +551,11 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (pa != EROFS_NULL_ADDR) {
 				map->m_pa = pa;
 				pa += map->m_plen & Z_EROFS_EXTENT_PLEN_MASK;
-			} else {
+			} else if (recsz > offsetof(struct z_erofs_extent,
+						   pstart_lo)) {
 				map->m_pa = le32_to_cpu(ext->pstart_lo);
+			} else {
+				return -EFSCORRUPTED;
 			}
 			pos += recsz;
 		}
-- 
2.53.0

