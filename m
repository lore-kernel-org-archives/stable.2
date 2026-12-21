Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868612;
	b=2o7EoGIFRFHk1HwZcJAAOyRE92WfV+ooW/CAZqb4QKLxCvKs4umQSlJSSt9tz1SMBB9S
	 E4cmnd6cPIyS4vlBtS3g5PhQqAb/h7mgSHJdNYLU3ujhnpJhLmNmKcyqi5kK6D6U55dLh
	 Sd0/hnT+2cxri3i2/RuJTq7lcqSePj4/8PCCcsrrlKr0qenJm4I4KMMo24wHeqWsW1mJa
	 8r7T1wRrT6AVbM90wEzQMuDyxKvboPdGBE/xm6fa6WwNNwXK10WEfUhxSWJGvCwIPZFoJ
	 gf7cPoh1XeYCPLera9d4Y6UADfvYejEgUuT6I43xCF/daERfG4J9e97C9vXvU2h1Cmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868612;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=XGsdqzNUT10OGujlAQbD5a755hS63InQEKG7jmiwbO8=;
	b=mCIvoieh12t1Kb50qGiFZvnblCsy5NUp/e7eEIrhM1ZEj2Gu93NDswjZeNJkn0UNtvfT
	 2svLypU1eZ5mjJvKrJ0RMiu9u1Epo6h4S7KA3duYslUyI5Nkls6lJefIRiP9mNjByJJxN
	 isVYyzcx9GRh9cGQnyJ66S/wdfzFcECTu5sVhs+tUc7o7lBWNns/ZDrD5eBEab3lYbSpB
	 5xZD/y4aHLMMrnoVJIQwOvAi9HiS5HOmU+5/Qn7YBSLAH/uKIHd2Ft+3tXca1l/5CbnoO
	 zcGKjpigdqKWyoz9auGrVSU9skX9+ii4TlEXtJODn1xR9SYbSajkJUxXGrYi1Dax6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=F4iCSUHL;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9D0606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=F4iCSUHL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868612; x=1829404612;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XGsdqzNUT10OGujlAQbD5a755hS63InQEKG7jmiwbO8=;
  b=F4iCSUHLt2bdORFUSRYYKGJ84S04MYyxhsD0RtRvMDKhXx/rv6fPrFM4
   0amaY5dvYfMbnwazwhlSc7hrS2W5IzvLN4xVGwKPc1D/IPLglmhlq9Cpb
   IEI3DuUSfxG8Z+c041Rti7GH7mE9POtdRpEylN7VWu0ROSD623ZIMlc3R
   Jy5xvtUrBhIxEBdTMNVfU/SHzHV0QY4BRwAOxk/0egoOffo9Jw5CV1DKR
   Gj2f9wkY1YFapu11R5+48hgt+XLxasgqvjARxWa/hGE83FFKAL0CTyoKz
   rf9ohkpFYDXxaERcNX+gUGiRJ1vntcLTYNrwf6D7R2mPbPnFkBWyS124L
   w==;
X-CSE-ConnectionGUID: kYN87W+9S56Y7jEwd6o0lA==
X-CSE-MsgGUID: x839x5asTzS2xop+nzrinQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37412230"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:56:52 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:7882]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id ff70e765-4487-46d5-a944-a79f80ebe257; Mon, 21 Dec 2026 15:56:51 +0000 (UTC)
X-Farcaster-Flow-ID: ff70e765-4487-46d5-a944-a79f80ebe257
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:51 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:51 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, David Howells <dhowells@redhat.com>, "Paulo
 Alcantara" <pc@manguebit.org>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 2/3] smb: client: reject out-of-bounds DataOffset in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:56:46 +0000
Message-ID: <20261221155630.185939-3-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221155630.185939-1-mkbund@amazon.com>
References: <20261221155630.185939-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Diego Oliva <diego@bynar.io>

[ Upstream commit 5be5bdda5863eacc964b609ba927764f253431b3 ]

The SMB1 synchronous read helper CIFSSMBRead() validates the server's
DataLength against CIFSMaxBufSize and the caller's count, but never
validates DataOffset. The copy source is formed as

	&pSMBr->hdr.Protocol + le16_to_cpu(pSMBr->DataOffset)

and memcpy()'d for DataLength bytes with no check that the
[DataOffset, DataOffset + DataLength) range lies within the response
actually received from the server.

A malicious or compromised SMB1 server can return a response carrying
an in-range DataLength and a large DataOffset, driving the source
pointer past the end of the response buffer. The memcpy() then copies
adjacent kernel heap into the caller's read buffer (information
disclosure), or reads unmapped memory and oopses (denial of service).
SMB1 is not negotiated by default; reaching this code requires an
explicit vers=1.0 mount.

Both DataOffset and the received response length recorded in
rsp_iov.iov_len are relative to the start of the SMB header, so reject
the response unless DataOffset + DataLength fits within that length,
using overflow-safe arithmetic, before forming the source pointer.
The response length has been validated by the previous patch, so the
DataOffset and DataLength fields can be read safely here.

While here, make data_length unsigned. It holds a length derived from
unsigned on-the-wire fields and is only ever compared against unsigned
quantities; print it with %u accordingly, and add __func__ to the
cifs_dbg() calls in this function.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.19.x
Assisted-by: Bynario AI
Signed-off-by: Diego Oliva <diego@bynar.io>
Reviewed-by: David Howells <dhowells@redhat.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ - f80ac7eda1cf ("cifs: Add a tracepoint to log EIO errors") is not
    backported because it converts -EIO returns to smb_EIO*() calls in
    27 files, so checks it would convert return plain -EIO.
  - 83bfbd0bb902 ("cifs: Remove the RFC1002 header from smb_hdr") is not
    backported because it reworks SMB1 framing in 19 files, so the
    DataOffset bounds account for the 4-byte length in rsp_iov. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/smb/client/cifssmb.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 51f3a322d75f..15ba7c779802 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1456,7 +1456,8 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		rc = -EIO;
 		*nbytes = 0;
 	} else {
-		int data_length = le16_to_cpu(pSMBr->DataLengthHigh);
+		unsigned int data_length = le16_to_cpu(pSMBr->DataLengthHigh);
+		__u16 data_offset = le16_to_cpu(pSMBr->DataOffset);
 		data_length = data_length << 16;
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
@@ -1464,13 +1465,20 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		/*check that DataLength would not go beyond end of SMB */
 		if ((data_length > CIFSMaxBufSize)
 				|| (data_length > count)) {
-			cifs_dbg(FYI, "bad length %d for count %d\n",
-				 data_length, count);
+			cifs_dbg(FYI, "%s: bad length %u for count %u\n",
+				 __func__, data_length, count);
+			rc = -EIO;
+			*nbytes = 0;
+		} else if (data_offset < sizeof(*pSMBr) - 4 ||
+			   (size_t)data_offset + 4 + data_length > rsp_iov.iov_len) {
+			/* check that the data lies within the received response */
+			/* (DataOffset is relative to Protocol, past the 4-byte length) */
+			cifs_dbg(FYI, "%s: bad data offset %u length %u for response of %zu\n",
+				 __func__, data_offset, data_length, rsp_iov.iov_len);
 			rc = -EIO;
 			*nbytes = 0;
 		} else {
-			pReadData = (char *) (&pSMBr->hdr.Protocol) +
-					le16_to_cpu(pSMBr->DataOffset);
+			pReadData = (char *) (&pSMBr->hdr.Protocol) + data_offset;
 /*			if (rc = copy_to_user(buf, pReadData, data_length)) {
 				cifs_dbg(VFS, "Faulting on read rc = %d\n",rc);
 				rc = -EFAULT;
-- 
2.39.5

