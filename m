Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868328;
	b=caJdkUeXcQq/SFBLPFS8yE4AIkIqhPcOE24RMjzj2DPI0pq7QM84VWU2dtObE/woWbbx
	 vdyR5hNPy8u2U6sHBRTYNUE8YbywwQmVCfnfeWBhOPE/LFA0n8cgz+QHN8GDcXgA1cp1b
	 I6G6naoO4+QUrj/qEMGKflZ2vtzeFxPS7HRzz3A0QpiLHjV8OJLXb8ln1oQw+/eZ5bZtu
	 NoR1DMTjujugaCHWZ5XMDegXXlSWXtJeMKCi12cIFNiDXbDiyUwZg0wvF6jW88FoefDWR
	 vBdtRJv/G2GSHfDp0i4Hn+a5kBdT+YbaH+epU8lVqJpx8trW8wgr7kthrcl62AF1DRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868328;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YNUEsTfDWvr5DjzRy4sUkS8xAOV2LCIh5FBJlZGHolQ=;
	b=wMtyCa5Jc1dYuf0xYisL7PYiC8e1xzoTKn1Ov8BCMWDahc7/J5BQ7YYYv87F2xwwMS4d
	 6KCeE/43dpw5Id1fjI+Uc469Elt2KGMVqK7xQRZ2Y1dZYOFyRU0CZYOmfxPNFkbsHNjKA
	 FtrMs7IR/ux6R2JQNrly9WJGMlT0lPPHfcKspsv1R5KY+eNIEhhPKus7QcJR4dxdodAiv
	 aa2X6+1CfAaip5/le+RwK5lmOJJf5ggW6cGzDyez+OZ8ptbaPImk+/Jm/ecWWaJxPnBBI
	 XuW2UZYFM2ClBrh3gFK03XPp7No88sVCgqjAoApFQ9iOSk3EER8kYzi7IAzWfjAfrMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="ZLS0/T9c";
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A3E606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZLS0/T9c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868328; x=1829404328;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YNUEsTfDWvr5DjzRy4sUkS8xAOV2LCIh5FBJlZGHolQ=;
  b=ZLS0/T9cz8oLZ6hH1bf3vjpvVKp7tWAIWgqmTHGAArmIMQYe474lch3x
   lJEBoCovDvKMdf32vEz764F86yfp9Bu3X5wY3XOKthuBMd0UIjecCZR8W
   IbenszhjQiM80oJPfte8ikhvIhs2fCCTM2jz/cE1fcUOeVlOyttGDnzl5
   odWhl9xpD3vJqSRYRVwUCfBoU0dfPcUAQdtufoTSLR5OfpfMVI74DG2gF
   8dNzeyhun+Hw/o5PZPEy3Enx+bI/gO7i7Q52U7+OStZO4L+atxw5M8XDV
   UAVEYmx/VlOq5YbmhUpJJPyfqjrDClMHebrwzbITz+P++n2mZqCv02H8w
   g==;
X-CSE-ConnectionGUID: Tgy8l3RxQaC77UCqDjDOcg==
X-CSE-MsgGUID: OKhqJbIMT5qALvcBrluHZw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37565230"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:52:07 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:2387]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 5c35a83f-a1e0-4005-8587-7445b37e627e; Mon, 21 Dec 2026 15:52:07 +0000 (UTC)
X-Farcaster-Flow-ID: 5c35a83f-a1e0-4005-8587-7445b37e627e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:52:06 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:52:06 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, Paulo Alcantara <pc@manguebit.org>, "David
 Howells" <dhowells@redhat.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.12.y 1/3] smb: client: reject short READ responses in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:52:00 +0000
Message-ID: <20261221154943.773279-2-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Diego Oliva <diego@bynar.io>

[ Upstream commit e6142a8bfc230c7263eb8b0475249c958ce49367 ]

CIFSSMBRead() reads DataLengthHigh, DataLength and DataOffset out of
the READ_RSP returned by the server without first checking that a
whole READ_RSP was actually received. The length of the response is
recorded in rsp_iov.iov_len, but nothing constrains it to be at least
read_rsp_size before those fields are dereferenced.

A malicious or compromised SMB1 server can return a response shorter
than the READ_RSP header, so that parsing the header itself reads past
the end of the receive buffer. SMB1 is not negotiated by default;
reaching this code requires an explicit vers=1.0 mount.

Reject the response unless it is at least read_rsp_size bytes long.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Paulo Alcantara <pc@manguebit.org>
Cc: stable@vger.kernel.org # 6.19.x
Assisted-by: Bynario AI
Signed-off-by: Diego Oliva <diego@bynar.io>
Reviewed-by: David Howells <dhowells@redhat.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ f80ac7eda1cf ("cifs: Add a tracepoint to log EIO errors") is not
  backported because it adds the smb_EIO*() EIO tracepoint
  infrastructure across 27 files, so a short response returns plain
  -EIO, as the nearby checks do. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/smb/client/cifssmb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index c893b9fed8a0..2a85367cc137 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1468,6 +1468,13 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 	pSMBr = (READ_RSP *)rsp_iov.iov_base;
 	if (rc) {
 		cifs_dbg(VFS, "Send error in read = %d\n", rc);
+	} else if (rsp_iov.iov_len < tcon->ses->server->vals->read_rsp_size) {
+		/* check that the received response can hold a whole READ_RSP */
+		cifs_dbg(FYI, "%s: server returned short header. got=%zu expected=%zu\n",
+			 __func__, rsp_iov.iov_len,
+			 tcon->ses->server->vals->read_rsp_size);
+		rc = -EIO;
+		*nbytes = 0;
 	} else {
 		int data_length = le16_to_cpu(pSMBr->DataLengthHigh);
 		data_length = data_length << 16;

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.39.5

