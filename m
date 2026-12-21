Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868939;
	b=zT1pMescetupK1z+4ABIk+pRJCImLgjBVhJZNZnCgFZFatptANyaaqIkHb5wr32/6kGJ
	 rAF+OZMp2LaCjHRQaBNAhamL2b3nN3wb7bLLVF7INVleymJU/13b8sktDbEm70oZOCDdU
	 qtw4/iDYlxPHK3X+noZ56Qz73DZ5x9kg2uNK1wllUmzoSESgPPefVaND9Rc87cIJtCKAa
	 qMbUfGuj8+nGgkhU75AAgXULTyh81Ki2BTxTbIx2Kr8gJ9mGyWpsE2Hl/FuW2iJD7SYP9
	 brsyQIAf81EuWxvpuXchNiRItlLaONRiA/9fJIO8OgdV27bdNWQCtOh+hBn541mLKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868939;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=NYL0BMkrT1dDlOFywtNEQtPuPdxFN8IFmKD8d85bVzk=;
	b=JYxAaZH6JwVYDB2MhTd/Jq4a7sI8CUmsWXtRKsNJdoejcTZHEIVumRHDiCxVWVETHPns
	 5PY0h6WqsEsGkdzr57ofPCx0svOgNUEHtd0HM0EIbJ8wDfM1U/MOIFMGXnfqhTUVGgr4p
	 NIOZqqIRUeMzpfEpZBFxsMH+0lXfMHryq+aQFdTnAyEOhMjCXamogbWhdbCJdu4KpeOUR
	 FCYdfaPEKkJXk76z1nrDv1GXr1XkjQaZb7BhUDscfduzs0uhuMP0uuBwIQwX+oOMvnfw3
	 L/uO9wMl2BIfXxZ5OQGb6nM03RcC503RTBXW5DRvJpkuGvpLUgm9bPHa2m06qSxSxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="tl/KcYPs";
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8436E606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8436E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tl/KcYPs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868939; x=1829404939;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NYL0BMkrT1dDlOFywtNEQtPuPdxFN8IFmKD8d85bVzk=;
  b=tl/KcYPsN7FM2BDjTJdKvUs8G72rNZbOuvKt/b3d3IUlTxsFSrKw79ay
   hUGBYpxRfWrwZn0b71g188RT3kwX2bEmlpqgHCWCkLcp/OCszYxq/VY2U
   OJPK2yCqbgPp5jmpb+a7iSGb/jeNOYCJCJGnSPAZGzu7P7ZbwU8rSJRij
   DmmzJDQluPRBwSpy/dpAyt08tE6REcHIaCz1kzjEYd9A9DCRv3nx1HvzA
   cCDpcX+fgUyvuQZzhKgkufOsML33QjuyZPRHVQ+y3v/cojp4ai4LNvj1E
   EE8Eprc5DJbD6GhRFh0p0f6Bgatnc+wONC56ml5ep+Nw7b7+8zCU4RGTR
   g==;
X-CSE-ConnectionGUID: Kw4emk+HQ7qi7GgbovAEtw==
X-CSE-MsgGUID: zeUjn7elQWCIaj9vchJXJw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37421267"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 16:02:19 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:2801]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id f27c7d30-6b98-4dd0-8c55-de75bd2f185b; Mon, 21 Dec 2026 16:02:18 +0000 (UTC)
X-Farcaster-Flow-ID: f27c7d30-6b98-4dd0-8c55-de75bd2f185b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:18 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:18 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>, Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.1.y 3/3] smb: client: handle zero DataOffset in CIFSSMBRead()
Date: Mon, 21 Dec 2026 16:02:13 +0000
Message-ID: <20261221160045.412190-4-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221160045.412190-1-mkbund@amazon.com>
References: <20261221160045.412190-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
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
index ac89cb2b6f59..58702d6bbb35 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1455,6 +1455,9 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
 
+		if (data_offset < sizeof(*pSMBr) - 4)
+			data_offset = sizeof(*pSMBr) - 4;
+
 		/*check that DataLength would not go beyond end of SMB */
 		if ((data_length > CIFSMaxBufSize)
 				|| (data_length > count)) {
@@ -1462,8 +1465,7 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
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

