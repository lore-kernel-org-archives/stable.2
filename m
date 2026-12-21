Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868618;
	b=d+CMBO55+/QwNWI8jft1zR7bped6juA9Gjtpp3WGZXRPivlsDsT4SGkuuvt21lqKHNWU
	 MKi08eMt3+6LFsmfKsVrRjlyLnOpNMN6tyVXUxJQYPu8ln/E8CkX4VpUxYziszFCLhhdh
	 FO4NbfoDeV/Chd8ZBPpXNFiQSu/lSeaFD/aQGW/n5sqr5IWI8JjlvcdlAvO1NVh05Vj2p
	 jQUW7nek+JCU7iUFcP+dYMIHA93PRvlPMZjrumBu/QHvd7Ku4Jg/LT4CtTZYFm9lDEF+s
	 Cznnazna2fdnk5bb7s+nUT+CviV/k+MzFRDoY87GgqrUdbhxxZlZiuCNO4jk3lg4SLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868618;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ByBmAri25o9m67csys3wNqYYFxe4rXk63CqYqRmGo24=;
	b=gvawTiz4QQpPHYA5LgrGFADEgMaufYEdS0JUR4qcMirGEQ0gEaEijTUeF6tHpVMwkIGy
	 iaGAE4gGiPxOcR6X7jI8gTd5dzjw/N0WWlrL8mg76DQDxoHnQMAIX+hyBpIALrhw379L6
	 w9oKvsfHw1tbDbS68OYf/s1addyZEM6Ocx8ZZY/FD0/kaX0dcPJmUbRkBYvJHLnOQuLAQ
	 SV5OhMpg+qPBhJ7lXVe5ChAUCe9DvFBU5JzqY+eTixqk3pp8SdMI3u4NDYt4MKKQ4qzKC
	 fYFPu2UQWkBIYWVyyF8rg/dEkhYF73c4LnyDcNVc+gvbXMWv0vJcTLdVMXEsrhPUZog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Om4LviD0;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4552D606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4552D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Om4LviD0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868618; x=1829404618;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ByBmAri25o9m67csys3wNqYYFxe4rXk63CqYqRmGo24=;
  b=Om4LviD0S4v8tQDsNF/uWdXG0U4SlY4YuQHwJ4L+BCuuGa89szc969sQ
   0vwa/LRZ3Y2NB0Pd2rn3U6chlcXj3yUmsq/tgHoHb0xteWSYA4b+4nvgt
   B1rCCIrZDj9sX5v1McAmQWbHdbO13ZIxYikCkvVyPWrZ9O5Yc72/1u5Et
   HcFDFp+xZCAQBFgvgapQnncMJcNMxVt8pPKO4lHw2Ib/SnvM2AEZAlHnm
   l3JOywfCkOqPwUDvC34Lfx7tMUJzZbe6Kh2ltDWy5N30oM0TgUVh25WWX
   5loQK937ZtPpUYWPNkKYOxD3v9GDpVAp5z6Rh5QCBBYTivpmdEvt+spBG
   w==;
X-CSE-ConnectionGUID: jVkK3z6xSguLkJJY32ebgA==
X-CSE-MsgGUID: tr5QBsDHTh2ofzk6rZcTqg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37441084"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:56:57 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:8178]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id c2a67a6e-cd6f-4485-9c73-33030950c213; Mon, 21 Dec 2026 15:56:57 +0000 (UTC)
X-Farcaster-Flow-ID: c2a67a6e-cd6f-4485-9c73-33030950c213
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:57 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:56 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>, Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.6.y 3/3] smb: client: handle zero DataOffset in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:56:51 +0000
Message-ID: <20261221155630.185939-4-mkbund@amazon.com>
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
index 15ba7c779802..9696d19316aa 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1462,6 +1462,9 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
 
+		if (data_offset < sizeof(*pSMBr) - 4)
+			data_offset = sizeof(*pSMBr) - 4;
+
 		/*check that DataLength would not go beyond end of SMB */
 		if ((data_length > CIFSMaxBufSize)
 				|| (data_length > count)) {
@@ -1469,8 +1472,7 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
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

