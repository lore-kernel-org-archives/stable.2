Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524025;
	b=f3LDOWHbTSN0QQ2WDkBOm9Jbm+T8rv3Y/DVGNCIiPFMFAbVPy7YKbzcEK7YQkOCgW2Wg
	 Vw+cVVhs9tC/3SZtbWZFLrP8x8AISttiJ0BjoEpuxoLPovCtLDR2HgixpLxSbDJ9raU8q
	 S6Rt9yXDDzUNXmFTSKeww35L8cZZOHSZ/0rATTKm4UiC7esG0w3Sdb/3pZ086q6x9hYkF
	 b6GF/T2RQ752jLLK7/Y3ohDPZwLIQOSNH1NSl9ZZ+r2Sm5WldqfkpJtZjKMY+zIRHQTfC
	 37FiVIFMZcLzwkTHacKB6gTi3EOKwsZeH85MXm/LaUtpTn3xwnhFqzPLnj6yYQDLOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524025;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uyllHNVPZGG89qoZ/UC43Ztlyh+CeP8q+fsog63SPZo=;
	b=LEqSt7qdqB3sWkkCyoLwpONPqKPG0wI0QXtPNCWUx6dJo9ZLb6PmRyoL4jI5PBbAWqWS
	 fmoq0hBeJh5tJWhZ3y8Wh8Kkdw+/Z86UT/EsKfjY7uaa6O6iEr+/WAc1YA0WmyA1kEoaj
	 aNvms9YHZXA5ufCts1iPJd9Xf4Uc4Mn4p8EwgkgCoWwpc19ublC39J8CdcjzCq/fr7e1/
	 GfMyqWO626nt+zXO2Yrtyvql95/2YpFWLdEsGSBHjgr4Ri0RiMyqFd8L6nATD9hgR3ETJ
	 WCeks/8q1801/6zImj3gGheG9Ue+p07L2eUXbsOT9PGDRRWa3I4OLnF64zEm3WGbbuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qw0r1sXm;
	arc=none smtp.remote-ip=91.218.175.100
Received: from out-100.mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F41606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F41606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qw0r1sXm
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CvDjykhRcLXAHkgxmcG8FNjhTqAEUEChUJu6ubap02c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524022; v=1; x=1799128822;
 b=qw0r1sXmBoPbG6ZKUkZGEI4G5yobM81KSakMHzcPRTWs4V7prniNAwIV35orCoBOKiE63ndn
 aXc3kWVranSQbFTKbg+z6q5fzmLaKp7Nt5yz5GS/TKdnUZoYHzFtaVzN38sE12Gj5ZDH7yqfpo+
 1bNhaZWdffMxZ0sCA0JsSRnw=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 29b9bd7726769fad;
	Tue, 29 Dec 2026 06:00:21 +0000
X-Mizu-Trace-ID: 29b9bd7726769fad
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
Subject: [PATCH 2/2] erofs: reject fragment mappings on the packed inode
Date: Tue, 29 Dec 2026 13:59:44 +0800
Message-ID: <20261229055945.677287-3-cui.tao@linux.dev>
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

The packed inode stores fragments of other files and can itself
be compressed.

If a corrupted image maps the packed inode's own data through
fragments, z_erofs_read_fragment() can read from the packed inode's
own page cache while filling a folio of that inode.  This can
result in a recursive folio lock and leave the task blocked
indefinitely.

Reject fragment mappings on the packed inode in z_erofs_fill_inode()
before marking the inode as initialized.  Both whole-file fragments
and tail fragments are represented by Z_EROFS_ADVISE_FRAGMENT_PCLUSTER
at this point.

Fixes: b15b2e307c3a ("erofs: support on-disk compressed fragments data")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on x86_64 QEMU with next-20261221.

Without this patch, mounting a corrupted image with a fragment
mapping on the packed inode hangs with the following call trace:

  z_erofs_read_fragment
  z_erofs_scan_folio
  z_erofs_read_folio
  erofs_bread
  erofs_read_metadata
  erofs_xattr_prefixes_init
  erofs_fill_super

With this patch, mounting the same image fails immediately with
-EFSCORRUPTED:

  erofs (device 0:64): read error -117 @ 0 of nid 2

A valid image with a compressed packed inode, created with
mkfs.erofs 1.9.4 -E fragments -z lz4, still mounts successfully
and all file contents match the originals.

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index b39eeb74a65f..89db024a9c23 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -721,6 +721,12 @@ static int z_erofs_fill_inode(struct inode *inode, struct erofs_map_blocks *map)
 			goto out_unlock;
 	}
 done:
+	if ((vi->z_advise & Z_EROFS_ADVISE_FRAGMENT_PCLUSTER) &&
+	    inode == EROFS_SB(sb)->packed_inode) {
+		err = -EFSCORRUPTED;
+		goto out_unlock;
+	}
+
 	/* paired with smp_mb() at the beginning of the function */
 	smp_mb();
 	set_bit(EROFS_I_Z_INITED_BIT, &vi->flags);
-- 
2.53.0

