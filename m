Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522780;
	b=mwPr43TIa45CyD09Mu5KwnmYFWX7kXSkqlMN37x6MSnEVaRYkJVc7z5si48eGgAkTi5s
	 RubO3RNpM8k6o8Jvx2/wvc3/Y3WMu7FPEx8+T00FvLPQQ6kiizu2b0rVGYrLrhjvrUWtE
	 ZHjMxJ+cqTZJeGLo7/yWKR/qDxE/lNT/VqCQQyCS9deCoAqML9hmoFohnwvpHkZR/aaNU
	 nEI3C1YyZQz7779cfPL70jhHioIV46Yy5OYrwyNYyAUguRKqCbHKTJE+kgSYLJGnqWx6K
	 qjrY8AIjUawMIv1ZvS3powKJNQzeeEjMMtXGnIkiZzn0azy73tHuTxG8oGxKWg/TpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522780;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YNa7t5fd7wbRrlgDfqeDEoCNl0aVPpMvfGVFbr9j6Xo=;
	b=37/761+T0OMiySqxh16T8IaxG9nxFSy2GDBmnAiFzto9xm0oU28pxM8PigG3xwJ0Ljmx
	 bDVaz2Z50B7FsuCb0ToawmrioY9tIEvVwlPcQCc5WoduQ5xi3/lHDpIjDCdRgIv4hTF/E
	 TR132kN9mzr9QVz7eXKc8kSCUUC19gfhq13K7zzo7wQHWqUeL66MXxWXrtezdjCACDXzc
	 BX+nh6jw3xlXI7Tr1XXPn4C1OkAXzoB8fzOzCbOcs26CUouSfU8MNXsAOWZb1gjiW7Fix
	 sDyHwKJSN7bpIYb7/MLb34KRQMSJBTWko5yxejMV2nJqciehzDsTQY4SF0k41ZgSGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v30JP5NL;
	arc=none smtp.remote-ip=91.218.175.184
Received: from out-184.mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACF0606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 05:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACF0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v30JP5NL
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ln41DFo8QYLqWzp3BWzNaRI0NuDBoVz/BuC1+uS6RNU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798522777; v=1; x=1799127577;
 b=v30JP5NLeN7L2xTYLbpYSP+0ATpzxbTp59sm42wwWAL2o1gvqtBusZAxiYpog5MWRKjg88FF
 +ICpv/YkIIQXW1uZOCZHl+2SG6j6EoP44e8dv/hfcIS60AYUWRx404sHpNMf2hNYFR0mc/GUvNm
 ms0rgvcF48AFfNxbgmw4j2zQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f3812ee3e42f2c51;
	Tue, 29 Dec 2026 05:39:36 +0000
X-Mizu-Trace-ID: f3812ee3e42f2c51
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Binglei Wang <l3b2w1@gmail.com>,
	Sheng Yong <shengyong1@xiaomi.com>,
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
Subject: [PATCH] erofs: account for fsoffset when decompressing tailpacked data
Date: Tue, 29 Dec 2026 13:39:24 +0800
Message-ID: <20261229053924.674324-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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

For a tailpacked pcluster, z_erofs_pcluster_begin() calls
erofs_bread() to get the page containing the compressed data.
While erofs_bread() takes buf->off into account when looking
up the page, z_erofs_pcluster_begin() computes the in-page
input offset from map->m_pa alone.

On block device mounts with a filesystem block size smaller
than PAGE_SIZE and a non-page-aligned fsoffset, this causes
the decompressor to read from the wrong offset within the
page, which can lead to read failures or incorrect file
contents.

Include map->buf.off when computing pageofs_in, as erofs_bread()
already does for mapped metadata.

Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on QEMU x86_64 with 4 KiB pages, using a 1 KiB block
size, LZ4 compression and ztailpacking.  SHA256 verification
of 519 files failed with fsoffset=1024 and fsoffset=2048
before the fix and passed afterwards.  No regressions were
observed with page-aligned offsets or ztailpacking disabled.

diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index 88ee75c0c4af..73d0ae7b5a04 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -871,7 +871,7 @@ static int z_erofs_pcluster_begin(struct z_erofs_frontend *fe)
 	} else {
 		folio_get(page_folio((struct page *)ptr));
 		WRITE_ONCE(fe->pcl->compressed_bvecs[0].page, ptr);
-		fe->pcl->pageofs_in = map->m_pa & ~PAGE_MASK;
+		fe->pcl->pageofs_in = (map->buf.off + map->m_pa) & ~PAGE_MASK;
 		fe->mode = Z_EROFS_PCLUSTER_FOLLOWED_NOINPLACE;
 	}
 	/* file-backed inplace I/O pages are traversed in reverse order */
-- 
2.53.0

