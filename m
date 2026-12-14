Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244988;
	b=BLZNX3VnOtfBzOHf6CM2M12osKpn4MpTUWQPiYaUN1lH4vlnJ5nOS+cqy5okZNVPaq6Z
	 Lq62gXDaDOlp9M84auN5aZ++kV4i4XrqqF4df6JlhOsiMC2Hoz6jFwq1ZReRGJmI35TGf
	 XAm50sxo/D/1NaFxd8e+Y21hW/ELSd03JIIBoNiszOQg1oyOxudxpP7ysls4/KWUkIf3O
	 eNleiXW5Ayt09xVOvQeslzI0cI+vOLnde6nhmzhqWkLdK0kIdn9HdjMK5AE3T695PFnn6
	 gSBx/KauEXZTCCf0aXxTofMOGVJI2LFp2gP3RbiRw7xvoKcsdqr1Q1KtdX7QYzfbjdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244988;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=S4D5DP9F+NZZvysLwXrNsTgaTA+oY1v+tdXJGQrSn3s=;
	b=f2IWZXuz9OkwPew4n+Hed5IhifkGjLnsEJIL/W2P7Ab0mbBtTVJ8FKwMivQmJx0BTnlG
	 dqRZovqcFmPmVphWeWZnfVfKmwU1FGzm72WHuIHWq9EgTZTd2UydUEdcuocwW7OJ9/QjB
	 DK27YnsASMWKD9xBEwDyst/tONSA3EpCXFJlZGLfiZv/WrP9EgSOTdJPTA59CmhZ+B8X8
	 0zZDQ5YkGczE3mHIrjoXXkqAgLF6xWWvLGBLn1Dq1NYKBXtUMmtRVsLQqKwk5OmrNxgCK
	 hokrBWcLYu6D/lEssAp0h69VXLgjS+FDN9kYd50H898ulldcY2Aw6H/JtqdmbmLrDBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="V/UawaUy";
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A86606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=V/UawaUy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797244987; x=1828780987;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=S4D5DP9F+NZZvysLwXrNsTgaTA+oY1v+tdXJGQrSn3s=;
  b=V/UawaUy4NlHxyWz8+/kacxzHnafre7hAe7gg961UMV5An/dUYDKgwUM
   rRYLg6jjHw4+OIU+IBX15NTHa35O7v9Jg6oPh9yhLP8wIl/kK1Vn97VWJ
   6Pow5M0cqjh58OarY1g3LnA6zwI6U2RyB1+TjfRclxn4aC+T/dKKL1Kcy
   V0D2xAt50uW3TEZf0grR9PpzMfQ4Jg/Flj4p7kwkAmtmLz5HB5q+UtnOn
   dy3ZbONSRI3WmUhcbyYyDSzqiXNivAkpQ9DJfiCj8nMSjZcci3/Gjhqx2
   euLbEu6HODctmcqsFkaQXCTcLkAqdIub9Ygu0t1weeHlBe1IEFkcEBUwk
   Q==;
X-CSE-ConnectionGUID: I4tibgVOQiWtY3gqhLFIUg==
X-CSE-MsgGUID: W5wItIr5RISKKUn6k5gq7g==
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="36715775"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:43:07 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:30060]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id f2f3d8f9-87fc-4474-908b-13c29af76775; Mon, 14 Dec 2026 10:43:07 +0000 (UTC)
X-Farcaster-Flow-ID: f2f3d8f9-87fc-4474-908b-13c29af76775
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 10:43:07 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 10:43:06 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, "Bjoern
 Doebel" <doebel@amazon.de>
Subject: [PATCH 6.12.y] fs/ntfs3: disable readahead for compressed files
Date: Mon, 14 Dec 2026 10:42:57 +0000
Message-ID: <20261214104257.2787442-1-doebel@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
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
  to 6.12.y in 6.12.119 (b4feb75e4c28) without this commit; reads of
  compressed ntfs3 files then deadlock in unkillable D state
  (read_pages() calls ->read_folio() with the readahead batch still
  locked while ni_read_folio_cmpr() waits for those folios), see
  https://github.com/amazonlinux/amazon-linux-2023/issues/1172.
  Runtime-verified on a 6.12.120 build. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 fs/ntfs3/file.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index de10213ae070c..5b438b327391f 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -397,9 +397,14 @@ static int ntfs_file_mmap(struct file *file, struct vm_area_struct *vma)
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
@@ -947,9 +952,14 @@ static ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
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
@@ -969,6 +979,11 @@ static ssize_t ntfs_file_splice_read(struct file *in, loff_t *ppos,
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

