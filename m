Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244974;
	b=v2P+AHpi75gE8bBOHOHM1WGS15/cJFFjK8zu+hyUtX8NW1iyJJaklkue8Z3Fgqq+Aduz
	 mZNTZox2llogSCvH647jdgkdfiynCOCB5ht9+THGVF2OZGnPVFnoCE4VuFlUN7yFHuEqv
	 KQn8n5WRR2WMRZaXeNvyB/54Z6Dna5hpE8wZgWpkimAkf5waJNzPDefukRsK3+Qy8nU+C
	 hSocKt0w5+98YQv9wN4THoPIqcfuJk1FVEypi7b6Z9VukmChbzOviej+hbvnC7c7ojeux
	 Y2+o3ix6jLf3NM7+owVJv7JZ0AtQA67SJvfGfjxHchFvSu+9Wr6gYea89JoLDeU1X6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244974;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=UAbz3CM2+QbbfaJL/IwTU+NyfGUdf81CEwh7lpXRoCE=;
	b=4rgtARj3u8G2vCwxyA1Tfebj/KgwNStQnaX/F5DRSPkbPc2zTUVnr7E6Uz+3QDotrNak
	 fDwRmNpCzHIqvTXkIit65fIrIkIll1gau9SwEVdhMfDBcfVny9E/esm0uyOsaW0G+0K36
	 S0o8YKp0buHaHQgL2pucjR/ybklObqkS+P8tLie2FkXdA2TYc0ycDMka8dNdIGxl/iIRo
	 SPWto8g0OmaAUhUM4uv0lyoJ8ozXEYERR1oIy57sBiaLNV6Bs86cNrXwNUzrOsdBqUMX4
	 3rPxXoqvDUEyupoK9MbKUEt+B787yoP71N3VPlAJmeYZYqGNp27wNt10sbjCegqA/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=oc2N4XbI;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBC7606A334
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBC7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=oc2N4XbI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797244974; x=1828780974;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=UAbz3CM2+QbbfaJL/IwTU+NyfGUdf81CEwh7lpXRoCE=;
  b=oc2N4XbI3MoGAZ0h3Mj2KBS9sbBMQu9rXrerAFulECjMkMN9y+72sObM
   xgxEdLHigvXjB7qlRaFl+kWszjoEsir8kI23deA6Jc1nDCHkNMGsYvxWY
   zwyfgQr1lsMYNRUvrjyxMQBa6cc9X+LpycUhNgsmuyX81kTPmI5TkAAUm
   lWGmutcJ6Tgqzo/yenu1kCzQEjPpuAlXHP81g26f4ootOYpERn57hMgr8
   NYvjOue9oCAzOIymVbYgWjIlclYDVxlHLl1nNkOn7itB9aM8UDWD/MbO8
   OABh6nFqxrL9efMlTuPODC1mpZjuexQRi6aBkBgfoBv90zpb6eFmgKwkl
   g==;
X-CSE-ConnectionGUID: qw94yy8YQAK8g8XgiRvfLg==
X-CSE-MsgGUID: Cu4HiefpQC6DnQxwq2ATUw==
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="36715760"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:42:46 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:27877]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 307776ea-0aa9-4b23-8483-6fea99678b1a; Mon, 14 Dec 2026 10:42:45 +0000 (UTC)
X-Farcaster-Flow-ID: 307776ea-0aa9-4b23-8483-6fea99678b1a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 10:42:45 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 10:42:44 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, "Bjoern
 Doebel" <doebel@amazon.de>
Subject: [PATCH 6.18.y] fs/ntfs3: disable readahead for compressed files
Date: Mon, 14 Dec 2026 10:42:31 +0000
Message-ID: <20261214104231.2786326-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

[ Upstream commit 1ff28f36eb2f3b22b07c4f233f01b3a166108d1c ]

Reading large compressed files is extremely slow when readahead is enabled.
For example, reading a 4 GB XPRESS-4K compressed file (compression ratio
≈ 4:1) takes about 230 minutes with readahead enabled, but only around 3
minutes when readahead is disabled.

The issue was first observed in January 2025 and is reproducible with large
compressed NTFS files. Disabling readahead for compressed files avoids this
performance regression, although this may not be the ideal long-term fix.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
(cherry picked from commit 1ff28f36eb2f3b22b07c4f233f01b3a166108d1c)
[ Backport: the companion rework f35590ee26f5 ("fs/ntfs3: remove
  ntfs_bio_pages and use page cache for compressed I/O") was backported
  to 6.18.y in 6.18.65 (587996f1a779) without this commit; reads of
  compressed ntfs3 files then deadlock in unkillable D state
  (read_pages() calls ->read_folio() with the readahead batch still
  locked while ni_read_folio_cmpr() waits for those folios), see
  https://github.com/amazonlinux/amazon-linux-2023/issues/1172.
  Runtime-verified on 6.18.65. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 fs/ntfs3/file.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 5ff7d86aad5fd..f7a14df1e94a2 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -328,9 +328,14 @@ static int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		return -EOPNOTSUPP;
 	}
 
-	if (is_compressed(ni) && rw) {
-		ntfs_inode_warn(inode, "mmap(write) compressed not supported");
-		return -EOPNOTSUPP;
+	if (is_compressed(ni)) {
+		if (rw) {
+			ntfs_inode_warn(inode,
+					"mmap(write) compressed not supported");
+			return -EOPNOTSUPP;
+		}
+		/* Turn off readahead for compressed files. */
+		file->f_ra.ra_pages = 0;
 	}
 
 	if (rw) {
@@ -885,9 +890,14 @@ static ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
 	if (err)
 		return err;
 
-	if (is_compressed(ni) && (iocb->ki_flags & IOCB_DIRECT)) {
-		ntfs_inode_warn(inode, "direct i/o + compressed not supported");
-		return -EOPNOTSUPP;
+	if (is_compressed(ni)) {
+		if (iocb->ki_flags & IOCB_DIRECT) {
+			ntfs_inode_warn(
+				inode, "direct i/o + compressed not supported");
+			return -EOPNOTSUPP;
+		}
+		/* Turn off readahead for compressed files. */
+		file->f_ra.ra_pages = 0;
 	}
 
 	return generic_file_read_iter(iocb, iter);
@@ -907,6 +917,11 @@ static ssize_t ntfs_file_splice_read(struct file *in, loff_t *ppos,
 	if (err)
 		return err;
 
+	if (is_compressed(ntfs_i(inode))) {
+		/* Turn off readahead for compressed files. */
+		in->f_ra.ra_pages = 0;
+	}
+
 	return filemap_splice_read(in, ppos, pipe, len, flags);
 }
 
-- 
2.50.1

