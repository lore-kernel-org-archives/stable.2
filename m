Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868347;
	b=112d3NUMgzxoligulZHJiAfpxJ4mHfGqbhGL+Ne/UbbcViw/2NjsSyXfZa1RvJOtlAeL
	 MGLiX4sJE51PQ4imutIvOplwfyJl1XV584z9/xklFwU1GRdM6HFyItnJ54VqyKM6/rzl7
	 o2zVn8MREY/GpjwXSZrLyKtu2fGzzFRobcwAlXgnQ+WelhzQFT4g1SVstw4LY0n5Zn/5a
	 rure0LEjIhLtjcbSQUXOPn8BmXQzAI5zS71Z3oA8VXU0yiORah+EPyXBHMiUje6tnOiRz
	 KdVYmmjSRmLHeoijOCGd8cINrXXDaLQ2gQQy9KclvADa+cCyIUTedTgrWg1EtRgfQxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868347;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=4Jq1o8//tvv4Q/Wp1tYB5EuGSsPS0e8JtcVKP9A+pi8=;
	b=3uEC2ABcP6+B4iiMhesxzdGW66JpqpdGM6VUGYWIQRQSTMfNmhsHfJ0pGhNRaksSBdrd
	 5ObFYaylrs7emIaXcO8PBS+d+DYrlo0Te52nOc0dcNWzAYpg3j9tC96R2uPpAzmCQMx43
	 jbOsr978Xcqz4Y4ZFxcZgpJbd3knkT3JQcbhEsPBjQErVM+N5YDREeKyD7wsHUILqS3o5
	 sLp/pFWV7tZSuVe8CZArqBl8rrjvR6MDigq5dr2LGC+WC+0rl/S0HTVDzvA2gxIuUpFR8
	 ldcgn3zuzLL/H6f/qMGjbF4X7kMSCwtRHfo4H9QgRtaIQWOSKCqpteZu0XgDjoJKg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=X8BfMRfz;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43628606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43628606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=X8BfMRfz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868346; x=1829404346;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4Jq1o8//tvv4Q/Wp1tYB5EuGSsPS0e8JtcVKP9A+pi8=;
  b=X8BfMRfzQ1YLoE0SGdbhVFmR3nxP/bx/do7typIdo32y5xUM/7+vCXdQ
   6u9gfBPJERBGhQ2SSApjQzSCoti4m0ig+ZyZLwDgl+lT8V/jI8EcE4QjL
   yol35g2hoVDx3d6R9oE4RxxapcTzJFg1J9heVLBnG6KQ/0/q5Pud21Xdk
   lyVUk20A+MMMUwK1u+aJVvm2va/Ef+hHVrMw+NYB8thS98G8tKQfeMzI3
   QaLms6IRZzKZAYqh2Jx/afw5ckzePDT51ROrXoK1EId2KGxr6U9C0ryUA
   BIsjzvWL3YqNT5u63KsLkRJnRj7o5bgWTkRnFPAa+8HRFT1d6zKMyuA+M
   w==;
X-CSE-ConnectionGUID: u8n191DtSHGrLI4eaNYUEg==
X-CSE-MsgGUID: UpAjwB5cQ3+mEUa9NO0Qzw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37435179"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:52:26 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:13675]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 9291e03e-61a5-42bf-934c-74071aab08b1; Mon, 21 Dec 2026 15:52:25 +0000 (UTC)
X-Farcaster-Flow-ID: 9291e03e-61a5-42bf-934c-74071aab08b1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:52:25 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:52:17 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>, Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.12.y 3/3] smb: client: handle zero DataOffset in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:52:12 +0000
Message-ID: <20261221154943.773279-4-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221154943.773279-1-mkbund@amazon.com>
References: <20261221154943.773279-1-mkbund@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

[ Upstream commit 5449fa133d3aa0e0fe497b1fe793496b5c8f499f ]

commit 5be5bdda5863 ("smb: client: reject out-of-bounds DataOffset in
CIFSSMBRead()") rejects any reply whose DataOffset points inside the
READ_ANDX header, including a DataOffset of 0. Windows sends a DataOffset
of 0 for a read at or beyond EOF, which cifs_readv_receive() and
SMB2_read() both accept by treating the data as starting right after the
header.

Handle it the same way in CIFSSMBRead() rather than rejecting it, and
keep the check that DataOffset + DataLength lies within the received
response.

Fixes: 5be5bdda5863 ("smb: client: reject out-of-bounds DataOffset in CIFSSMBRead()")
Cc: stable@vger.kernel.org # 6.19.x
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ - 83bfbd0bb902 ("cifs: Remove the RFC1002 header from smb_hdr") is not
    backported because it reworks SMB1 framing in 19 files, so the
    DataOffset bounds account for the 4-byte length in rsp_iov.
  - Context differs due to commit: f80ac7eda1cf ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/smb/client/cifssmb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index de8781ccbc69..91675ed67e5d 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1482,6 +1482,9 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
 
+		if (data_offset < sizeof(*pSMBr) - 4)
+			data_offset = sizeof(*pSMBr) - 4;
+
 		/*check that DataLength would not go beyond end of SMB */
 		if ((data_length > CIFSMaxBufSize)
 				|| (data_length > count)) {
@@ -1489,8 +1492,7 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 				 __func__, data_length, count);
 			rc = -EIO;
 			*nbytes = 0;
-		} else if (data_offset < sizeof(*pSMBr) - 4 ||
-			   (size_t)data_offset + 4 + data_length > rsp_iov.iov_len) {
+		} else if ((size_t)data_offset + 4 + data_length > rsp_iov.iov_len) {
 			/* check that the data lies within the received response */
 			/* (DataOffset is relative to Protocol, past the 4-byte length) */
 			cifs_dbg(FYI, "%s: bad data offset %u length %u for response of %zu\n",
-- 
2.39.5

