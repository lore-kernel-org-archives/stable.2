Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868109;
	b=EXENKyxT0mQjUwissZXn852OvDUz2JEaQQTQDyZ7gQyZ9CyS3TdTeC/MRQSg9X85LzTj
	 0P88NDs1SGp7dkhCLazSJpp3YFhLOVzYhQX9Z7L+u9Ho8F23oOIluacpx6/gcZdv4mQWP
	 cbWtaAd1Uw9ZdfweMie+FX0lVcdtTDgHXI1xaGKmI2YsmdlCWT5d5x2HKuwJl9XylwNGa
	 3QIEV+6BMaRaRtR+x3m+8MDEN26zzVI4MnLqY2n5mQpUXvNb9fjjF0NplsmGtNckBjOUl
	 Q87PQZ5abdvv0Rrx1MCIdXmb11TI7ZdN2JJ3jBYDjjM3ot6NIUK5mo85lX342lh5wSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868109;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=rW9lbt754wnypttZVku6vOmWDkZt4pMjGEPsFYH/mfg=;
	b=NKKYQW6Nknf8iv12EdCKrvw0LPelmsoJZ2HMlXXyxEhORfNf/fxdXIteL9fZcdBeW3om
	 BxBnjRU1XAJdaE+snb3WHKEDfidOFq3/4oUrM4bMb3x4ETL0xoJNsA6dj9O65lpLbw9uX
	 rYepyoMb3l9b/j3uZ2lit+EArcdSUvuYsNEXKTgNla3aV4CCs64C+QA1puoAnHOsz9wPu
	 Yoa1hhJ27GbQiYiGZCP9ZeuQgQDI5+qnhvvYypcs/vtkp3rhktrmou1/A0KuHjf0cMVBY
	 MtEctlTuyJirUiqkpf42mK7KrVKDta8XJgh1HJFEmaTJKkMQ4HpVp8Q8bTfUuQmjxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=E55Ko0fp;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F47606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=E55Ko0fp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868108; x=1829404108;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rW9lbt754wnypttZVku6vOmWDkZt4pMjGEPsFYH/mfg=;
  b=E55Ko0fpHkjEYdvtYvaFUxKxtpZ9CFIDeiwxCefR6c2pccHJ+YBAYKy2
   xRDPsK90XazfxvJ7SZiTW9UYo7+/RcJAF9hlWgCZv4Iljq2CED3w8rCLf
   GkltGh2t8nnDjHq294l8cXqEAiAhsC8GFn6ub9ssduKAjJhzhPUEtAqio
   3Vi1hn8sXVj4GobsZAJqDD3VOuGLJhjzCeOsMor5gZYv9iwYXObyL21RW
   XQKZHJwk795DkiLYmrfZRozNO246FkNOMAaud6Hr5i5g7VGLCxTEvGbzG
   TbnwUSz+zfYvsLyhBUpFMjXeu/FiwuR5SPQNERenJS72YnCEzipekV1yn
   w==;
X-CSE-ConnectionGUID: hJquo44YRmixKwXzeRwBxA==
X-CSE-MsgGUID: sxeIZ9gfSwC2G4UpIdmOmg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37419995"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:48:28 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:23422]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 37ae6682-4252-43c5-897d-4f2624573c71; Mon, 21 Dec 2026 15:48:28 +0000 (UTC)
X-Farcaster-Flow-ID: 37ae6682-4252-43c5-897d-4f2624573c71
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:48:27 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:48:27 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>, Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.18.y 2/2] smb: client: handle zero DataOffset in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:48:22 +0000
Message-ID: <20261221154118.463639-3-mkbund@amazon.com>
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
[ - 6.18 78e718c5aa14 ("cifs: Remove the RFC1002 header from smb_hdr")
    on this branch kept the 4-byte RFC1002 length in smb_hdr and
    rsp_iov, so the DataOffset bounds here account for those 4 bytes.
  - Context differs due to commit: f80ac7eda1cf ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/smb/client/cifssmb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index e72357396dcf..c72b3b0d61c3 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1711,6 +1711,9 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
 
+		if (data_offset < sizeof(*pSMBr) - 4)
+			data_offset = sizeof(*pSMBr) - 4;
+
 		/*check that DataLength would not go beyond end of SMB */
 		if ((data_length > CIFSMaxBufSize)
 				|| (data_length > count)) {
@@ -1718,8 +1721,7 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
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

