Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868607;
	b=dIBtxjSOhWd5zsT2MYDCfThNOemBb39pM/83xBTZepNUWZhaLL+5stLhHFTqIR7YZj94
	 0F8/gPjWQJwJWqx0x5DoVG95yWcmqBgzh/DgD2pinrJJOew3cRCjeFvjrVwIiqEZOhpIr
	 RKkf8okdHPiQnR6WrOat1IpEjDLG49JA0EmhHz5s9wBSpHe4qp5pb8ZJW3GD1bpmZ7ltc
	 c49r1I8BBgXNSyn20XSYhxdG4qvSLiH4D9FJXDQbHw/Tt+mleTq/UekW1Fn/A3qx2QR9I
	 pDiSjKIvQn+TmxDG6M3j+v/43ctBRiW8shm17kN0Mm3MLQHZGJksQ961jqRBhiEglbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868607;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3iUYlISLMtugEsR4azQzyR7BpKFTqP7DZ7TyuXXYCjo=;
	b=VD/u3y9qhktsivZE7Ywys4CD9gO2AVZl6MbTiDrDDtRlfoBGRyFZmUt5hNmIo3FriEKf
	 lMUTbA7cYuivndxdE55350MTo3B47hOzDEp8z+2QTHRF4E2oAMuSR4V6w9TpvUcP5YvcF
	 HC3syzu121nQTaaYo4QfDZSGNzEbY+jlhs2Yl3fb7DcdnQTXhRCzlRORr72K2tWNmec1F
	 qTlItrA/g8nQxZjoYTgzMsRrCa+xhzhQZf605Q8bsHenOm0weAnzWp0yJQm3r6suyu8Bb
	 E24oOvULwUkfzseIRB4jWkMC05UkBRbliIuG+KDSlKPKZyQEqgqE7P5JIaSi+W3mUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HXllyPOm;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D52B606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D52B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HXllyPOm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868607; x=1829404607;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3iUYlISLMtugEsR4azQzyR7BpKFTqP7DZ7TyuXXYCjo=;
  b=HXllyPOm7RGLHD1XmlRYmvGQL1DKIOkwX9ClXAdCrsbiYcyaGBIrVvrF
   OxTuAjYfKxFMhGbuiFuFiZTDzcOlVmW7VlhIGrGKz5vz08C0rv2w5uk1a
   aBjZ2YLCo8KyFqPIraPWgh+qUmcgw0wr1kbIdUXoqYFFjaJ6VKTPyh/fu
   7m9hKmCF6E6gZfsZl0OACr43ZETWE4i0L/TuzjF8T0dQfxHDMkSUqsfiI
   DhXchNulbEGfzj8O6AO9Zpzc7k8DT5QNYiWTNTjkSFEqvIxTcVkrh5j3Q
   I6+UEkcjxcykCzVQKSAHJ+dad7yjAZqxC5pLPBUAo+5c747QRg6zfIrli
   w==;
X-CSE-ConnectionGUID: nOzPdpXRQz68v98z5IlDeg==
X-CSE-MsgGUID: 6ip+N3jtTxeAqSkJQ7j5Jw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37412192"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:56:46 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:10086]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 8cf4f9ff-6601-423d-83f9-0d005a2ce82e; Mon, 21 Dec 2026 15:56:46 +0000 (UTC)
X-Farcaster-Flow-ID: 8cf4f9ff-6601-423d-83f9-0d005a2ce82e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:46 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:56:45 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, Paulo Alcantara <pc@manguebit.org>, "David
 Howells" <dhowells@redhat.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 1/3] smb: client: reject short READ responses in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:56:40 +0000
Message-ID: <20261221155630.185939-2-mkbund@amazon.com>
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
index 6f09da90df06..51f3a322d75f 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1448,6 +1448,13 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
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

base-commit: 0ad7a9343d6d5b101c34035514f78da107e48a81
-- 
2.39.5

