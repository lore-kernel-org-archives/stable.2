Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868934;
	b=BsyenKDDEMXvSWsCPzZJAmQ4V9JNCokCbGq86oZjmCKYNZ+SvDdkBHV0/QMStIzWexr+
	 X/QQbyb772Vgs7iDi9UWrkXBpPJNskGakl0RHb980v0J412tbuYhHyS0M614B/XOR9yHf
	 lzJjZESF4ejmN5Uamu5Z4hiDWgqqVN3EN5lBFOregNrr+GdxmhZLtpmeOzTAWlkTu64zp
	 J8gF3pi5Za9xJD02JW8Ioxs8MXXMMeae4swGSUDHterWlB1Qu6bAnWA0erlVRx0y+8auy
	 EZS0E+AUkR49dCIxhVx1hdZht7+276AC1z548UocG4BxqmHQZxk2HkKPG79eEQddJrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868934;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=fjffA+2OB7Fm105h1R4UbjlyMVDeXLGWAKw8pp2CDz4=;
	b=RoD/sjbxf+eIydSvHqArFKfl49R+woai1zsZ8tiA1i9GOtPAL8ePnVckrrqzYHeU80/n
	 WJy3ChQkzBXxsmoe4t3eGt7sIRwkrZbbapF6Yw+CGz5VI9h1laOXXx4u2Ba4lji1VsoXh
	 wxJKkzR2WkFcCuF1aKy2TAM/bB4byWPclv+xu9BhNFLrytEMbgz9YqyUKVP8GfsWm487d
	 OZt8c4xhKZei011NT6oVBXKN/EcJAFuPKEEq9m7ZR34OrmkljV+eCIMUfkPfZFkSqAfL6
	 5RRfVsSFLvmOk9PjbBPTeHGcuVet5cEnmoMYhfL1uULo2TukgMdFC3S6RBa9fjReieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iHLIGgIL;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E79B606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E79B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iHLIGgIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868934; x=1829404934;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=fjffA+2OB7Fm105h1R4UbjlyMVDeXLGWAKw8pp2CDz4=;
  b=iHLIGgIL5IkEh3+nWwWaICjSQRBJBg4AKkvODKAE/4T8TvoSstcdx85/
   BwGq1VShx+JC0nSambXAw8Ogq/6375eNPYU1RcwfptQLqN/Ck1TfL2HoU
   656clKTAy7VrMItm7F6akzq3RjEnFA4lRVjOwYZOKCU83K7s/z9ZMkK17
   K2ESgX8FnAZqZY3eLzDxHpjvojKwVbency1zoozbFKM7CbXbtSlAXBAH+
   o/y0w7Ywb3ca+6a3560PWGahmfTWGHrZ8K0+kx7tlTTL49wq9fDpYGn3J
   3eiL4gJQQrWrFZogjMnYwzhnL4ynK1fTMF8SnXVpEtFIujRINzX0HEQ1D
   w==;
X-CSE-ConnectionGUID: E6+FPgktSuS3JtEacebAXg==
X-CSE-MsgGUID: wwzgLrHLSXKAz2kASwgGUg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37663939"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 16:02:13 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:5586]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 8e9bbd4a-90e9-420e-82eb-051c28ff96f0; Mon, 21 Dec 2026 16:02:13 +0000 (UTC)
X-Farcaster-Flow-ID: 8e9bbd4a-90e9-420e-82eb-051c28ff96f0
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:13 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:12 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, David Howells <dhowells@redhat.com>, "Paulo
 Alcantara" <pc@manguebit.org>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 2/3] smb: client: reject out-of-bounds DataOffset in CIFSSMBRead()
Date: Mon, 21 Dec 2026 16:02:07 +0000
Message-ID: <20261221160045.412190-3-mkbund@amazon.com>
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
index 7e9923760c50..ac89cb2b6f59 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1449,7 +1449,8 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		rc = -EIO;
 		*nbytes = 0;
 	} else {
-		int data_length = le16_to_cpu(pSMBr->DataLengthHigh);
+		unsigned int data_length = le16_to_cpu(pSMBr->DataLengthHigh);
+		__u16 data_offset = le16_to_cpu(pSMBr->DataOffset);
 		data_length = data_length << 16;
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
@@ -1457,13 +1458,20 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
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

