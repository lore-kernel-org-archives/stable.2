Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868103;
	b=tGB3ZepX6YHJlB8ucc/Oiy/bK+K0LZeVSJfiG60zSfCBgdvE/HjHjX3VYxhXvXPCkjEv
	 zRDHBoszcrfkrAijuBeAuEKEVYg+e4Jz/kgt8cHOkCipAdFC5g4N+t99Izvzyv664FloT
	 DYs5liofuqFQgrO+ve0l7IcnUwXeVD9hWgxTuT9nHtbTK8pR7iAzDRXdPJWcDEvuKdS6h
	 VLtvEQFqSXH7/D6DTyn8kIUZmmQrkwlx9ecoeBOCP/v207X/BWDntR+gL9Z9RNmV9HddJ
	 Zx3ijaeMxDBbu3TScDpM3gt55VPQeRV9Qmc7qDECvHg/ybTFkuJj9NPNa0PFWR+tRmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868103;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=IW0Wbak5/3Me5hwhjb5RMDq9aZvohwGB+AfrngEctpE=;
	b=VlgEjIxtZ1fZlLmRZiBcwn7sN6dZIq0krTWLBDsVu3XNQ2O9OFkWj8T7KNDnTv1lNaqv
	 1cZVa/3ebMy92U+t8G/Vao6c0oD2nOGfysxFOldWtOdluY4g7pMDrHTrS0muVhEs0z1oa
	 vwXO92OjRZoY2Tgd0iy23voXh7hi5DW5HZtSQuX373Gc8MSvVjz6cKcDCkGhhW8+4HQUK
	 sp9BcwuvHV3YS1qaslfFw4NmCYLLe4nXE5NFwrGMp8CaEq8VZEsof/cqIFvNjd9R/1GgF
	 5+6FnsOJdGgEhMNboSpGbNneZDauPB0m9Zz/0Pz7YO2B93MCkgbUXyy3mLssExvBMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TTr0ddzG;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56189606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56189606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TTr0ddzG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868103; x=1829404103;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IW0Wbak5/3Me5hwhjb5RMDq9aZvohwGB+AfrngEctpE=;
  b=TTr0ddzGn9S0x+C+wyN8eJVJSXWH7sfLSys0cF6mzCpS8ok+gvUsLPij
   EM5X1ZSWg0odp7cRlSF88FC/EzuskQI9rw35XPVuzXjegsBvua/ttbiaq
   SLOVhFraQ/eCbZzowrBycQaqsp9EMA3IwNo1AhmGkmiCF5Cp33BU0JSVt
   VyyuwekUip1652ozDDhKv8u7X+6gAJMjivWudAvCpsDDHW7G884RLTJ6w
   0V+hnjHfL0gxwdykigCX6kHn3lzX4WKmw1scVW3NdAnSfj73fvouuAltS
   g47K0/VpY6kkbrZT1J8GFGIhHGXP5PqHowvEv/CC71pB8JpNAQX5I013B
   A==;
X-CSE-ConnectionGUID: GiWyyPY+SBCFujrnDZt/Sw==
X-CSE-MsgGUID: wTIvRMtzRxqF6JexMBLloA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37322669"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:48:22 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:18208]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id f6f56b79-8711-4784-a0b7-2772ce12a51c; Mon, 21 Dec 2026 15:48:22 +0000 (UTC)
X-Farcaster-Flow-ID: f6f56b79-8711-4784-a0b7-2772ce12a51c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:48:22 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:48:22 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, David Howells <dhowells@redhat.com>, "Paulo
 Alcantara" <pc@manguebit.org>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.18.y 1/2] smb: client: reject out-of-bounds DataOffset in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:48:16 +0000
Message-ID: <20261221154118.463639-2-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221154118.463639-1-mkbund@amazon.com>
References: <20261221154118.463639-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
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
[ - 6.18 78e718c5aa14 ("cifs: Remove the RFC1002 header from smb_hdr")
    on this branch kept the 4-byte RFC1002 length in smb_hdr and
    rsp_iov, so the DataOffset bounds here account for those 4 bytes.
  - Context differs due to commit: f80ac7eda1cf ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/smb/client/cifssmb.c | 19 ++++++++++++++-----
 fs/smb/client/trace.h   |  1 +
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 8a9352ddfb6c..e72357396dcf 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1705,7 +1705,8 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 			      rsp_iov.iov_len, tcon->ses->server->vals->read_rsp_size);
 		*nbytes = 0;
 	} else {
-		int data_length = le16_to_cpu(pSMBr->DataLengthHigh);
+		unsigned int data_length = le16_to_cpu(pSMBr->DataLengthHigh);
+		__u16 data_offset = le16_to_cpu(pSMBr->DataOffset);
 		data_length = data_length << 16;
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
@@ -1713,13 +1714,21 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		/*check that DataLength would not go beyond end of SMB */
 		if ((data_length > CIFSMaxBufSize)
 				|| (data_length > count)) {
-			cifs_dbg(FYI, "bad length %d for count %d\n",
-				 data_length, count);
+			cifs_dbg(FYI, "%s: bad length %u for count %u\n",
+				 __func__, data_length, count);
 			rc = -EIO;
 			*nbytes = 0;
+		} else if (data_offset < sizeof(*pSMBr) - 4 ||
+			   (size_t)data_offset + 4 + data_length > rsp_iov.iov_len) {
+			/* check that the data lies within the received response */
+			/* (DataOffset is relative to Protocol, past the 4-byte length) */
+			cifs_dbg(FYI, "%s: bad data offset %u length %u for response of %zu\n",
+				 __func__, data_offset, data_length, rsp_iov.iov_len);
+			rc = smb_EIO2(smb_eio_trace_read_bad_offset,
+				      data_offset, data_length);
+			*nbytes = 0;
 		} else {
-			pReadData = (char *) (&pSMBr->hdr.Protocol) +
-					le16_to_cpu(pSMBr->DataOffset);
+			pReadData = (char *) (&pSMBr->hdr.Protocol) + data_offset;
 /*			if (rc = copy_to_user(buf, pReadData, data_length)) {
 				cifs_dbg(VFS, "Faulting on read rc = %d\n",rc);
 				rc = -EFAULT;
diff --git a/fs/smb/client/trace.h b/fs/smb/client/trace.h
index 6552058c3f39..fa5054b2b677 100644
--- a/fs/smb/client/trace.h
+++ b/fs/smb/client/trace.h
@@ -83,6 +83,7 @@
 	EM(smb_eio_trace_qreparse_setup_count,		"qreparse_setup_count") \
 	EM(smb_eio_trace_qreparse_sizes_wrong,		"qreparse_sizes_wrong") \
 	EM(smb_eio_trace_qsym_bcc_too_small,		"qsym_bcc_too_small") \
+	EM(smb_eio_trace_read_bad_offset,		"read_bad_offset") \
 	EM(smb_eio_trace_read_mid_state_unknown,	"read_mid_state_unknown") \
 	EM(smb_eio_trace_read_overlarge,		"read_overlarge") \
 	EM(smb_eio_trace_read_rsp_malformed,		"read_rsp_malformed") \

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.39.5

