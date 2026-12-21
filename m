Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868930;
	b=5rZLdWCSaWd25bMVnPUoMgNkzOpAbuKRrMMxme7WK6mVZwfZ8ZLeQB7ryZXv2BlvF+mu
	 T43NsYiBHMj74JbY4UiJq0rBm2t3ABbKLT4isRs9eT9HzlYkMovwMKErEN7O8ZlXYJiKf
	 Jdb09Ldt8N5OL9tP2OWD9Y0UPMYjWoJUKZKajem2beqoVMmlNi48s8qSQIOjGuIPPayFs
	 osQIeR6QR/nuGrnCtcWSXnlo7Ji/B8OkS6shOWyVD6WK7oT7ZWbcEthtDs7+2pw1ueY7a
	 zRKdkV6F0MBLM6VYcKq/TGs7hxSZh/LtgdfiUvXrkKU2ozMhJMiHnGFH1liupJRBAiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868930;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=VUf6HtOMJCBNUf02uOB68H1ywE+4y9nk0YzVdB5sXC4=;
	b=qKGb8hsaJS3uPuj3wRLGMu//E7orN71KDsZm4BCeEFRDdRUmkpC/4H3TDDndrdX0PQD/
	 bTEReeYSAz3jRqXgwNXD0cHPAF0uXP9tMTpupJxYZxf+OQ1CVwO2Y8mWHreqlZbXTfXrd
	 E2OyD2Zaw5pfTd1aAAdAuIGMQyr4veGFTRQPgp1T7GUYa/sV0zWCiLoF8/eZ/XYv6uQbT
	 Sr2xkU5KK6YbWjA/rosYmQvKgonOJ3YnBPBOb/gBvleZ2Lses2JDZYty2s3Hqg0uC8pns
	 YNUFSpss7ndXivMDuGNGydS1z8txYTyg/DMgnfQ33Ucd2/S4teOG0G2UcrSRU4HIUMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tImyK5Du;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4856606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4856606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tImyK5Du
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868929; x=1829404929;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VUf6HtOMJCBNUf02uOB68H1ywE+4y9nk0YzVdB5sXC4=;
  b=tImyK5DuvUqAU14Z4W9RaHzsTuUBiQk8OmwJLOi61cYB8EY0vNSFI/kx
   aTBrFYkm8IR3k4QvLmJu1kB6lmR+9MWggLQK39v3F0RQIjlKAtQUi1jjX
   nB3CrQrWluzctUFzujQickf/0yYhtzHcxDcfKG4Xipybt0yTnkV+4dv9M
   lA18DdYvPr2XvqypVjcVysygxlnjLRHSSfLpkKqS9ZRwvd/0C63W79g4n
   Bwgp1vy5qSuOeQ52MM3Ea+Kse85x75kRo+rL2n3zSQsFrIeCT3cxEInYE
   v+WDSdDF2a1bnP0ritjvHFaUIz0phTDa1ydOglxE10qhgqOjy0wLpDRVb
   g==;
X-CSE-ConnectionGUID: v1FTrzdVRb+CUswNVnehaQ==
X-CSE-MsgGUID: kRpEl8CMSCCM7ZECBFHxeA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37525072"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 16:02:09 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:13871]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id aae92410-2793-4a7c-907d-3616587bc1f5; Mon, 21 Dec 2026 16:02:09 +0000 (UTC)
X-Farcaster-Flow-ID: aae92410-2793-4a7c-907d-3616587bc1f5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:07 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:02:07 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, Paulo Alcantara <pc@manguebit.org>, "David
 Howells" <dhowells@redhat.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y 1/3] smb: client: reject short READ responses in CIFSSMBRead()
Date: Mon, 21 Dec 2026 16:02:01 +0000
Message-ID: <20261221160045.412190-2-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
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
index 3ab798341f0f..7e9923760c50 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1441,6 +1441,13 @@ CIFSSMBRead(const unsigned int xid, struct cifs_io_parms *io_parms,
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

base-commit: 69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96
-- 
2.39.5

