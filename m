Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482240;
	b=hrYjcLudoS7/+vu1N5mzX/Zv8t0t0SHIcF2O/MNTIYeqwfrI1XcuZs5Hy1qZjVnH/63Y
	 iWRFvbV1U7K7fMu6qbw7Fo1LhpbdwwV5S6qgjeQXQAXgPKWgaIb9rawWPLl23GyjFK5EG
	 GrBOZKWOHKdKZSLbFns3lViHyZsxzFv3N9oVBp+HeegnFKfmwR4YdWqDpNGbSaoCHhMGo
	 EQkPvkQoDl2tG0iQLrWIKx37QM/NaHHBBdrd4N+mrtxEPS1XT0qEbKzby3JMHEq3JUWK+
	 sVqa8JKsMmCUYJb0C5AgfIxuWp9CXGDOYb7VTaqdbvfRQ31GEa9mo4tV8qEi9j1h9Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482240;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xr0MVStdcMWrl1KtydCFziIMpv2AbpNa5oR94/JTyCU=;
	b=AmZ5n5J2W8swtPz0q+DRbimlHOsemLMR1K6bkj34RwGWIQOLz4hY9xaB+lXo9whfXaaf
	 pzsnCX50EoVQTA/kK26tjtqVtYuwDWt4owp0udUsgqxDO6QQ5+EreKEDrRj8kS0WBQCPz
	 qJC4JmJb1cTejJmY7bhTFFGHE3/c1CNTmfLAMENFZlI6e19IA1BQvyP7+dP1Ep7hXj0d8
	 adiu3uXyMlSsddp7a14zHw6ffkElGC870ptlYpiZWnBjlIJmXzzSoWzttIOMJJ0iJpNm0
	 XMR41tAyNIkK/pgHKKye5YWF0zSm2DQ5E+W30wGRL7qB1SY3MAhFtYzZHbc+eWJo4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=q+bm+Jc4;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A28606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=q+bm+Jc4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798482239; x=1830018239;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xr0MVStdcMWrl1KtydCFziIMpv2AbpNa5oR94/JTyCU=;
  b=q+bm+Jc4htwNic/bLRBEHjZ1X7IiuIYPUI1x2EVQw2kFU3y+IY+S5+4Y
   U//KcUXkqdzUyQ86WmPjyU+8bfDPkgl8tyQ5ODEFbTNPWO6off5YC8nb2
   JKemc+jxfpWINol4C61g9XlkcS1EvqDESYzTChDG/nRNgy6zNPLTOtG8v
   vo98tScc5AX+LRONDiDflnY2BNkckzU3bK9RwEUIPJyASASsprGuN+ML0
   DFfuzawGOuMryyXCYPk3wZ+hDIZVOTLqq3ZPFjvPz+GXIrkyRgynZiVUL
   pe66Cd4tI24OIUiT5Xih/3AcrLP3C6t3+uSl1YzisXOjhAt2F1NGYXlaP
   A==;
X-CSE-ConnectionGUID: ENqL908zTgKpkmArC0THLg==
X-CSE-MsgGUID: ehkvMlFbR6mSa95LZYZAPw==
X-IronPort-AV: E=Sophos;i="6.29,132,1794873600"; 
   d="scan'208";a="37811755"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 18:23:59 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:4742]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.7:2525] with esmtp (Farcaster)
 id f373125c-ad70-42b6-ab9b-fc2b148f9be5; Mon, 28 Dec 2026 18:23:59 +0000 (UTC)
X-Farcaster-Flow-ID: f373125c-ad70-42b6-ab9b-fc2b148f9be5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Mon, 28 Dec 2026 18:23:58 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Mon, 28 Dec 2026 18:23:58 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, David Howells <dhowells@redhat.com>, "Paulo
 Alcantara" <pc@manguebit.org>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y] smb: client: reject short or out-of-range FIND response parameters
Date: Mon, 28 Dec 2026 18:23:52 +0000
Message-ID: <20261228182350.880320-1-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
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

[ Upstream commit 531aa4239b0d80d7146b102b98f7aa7da989ccdd ]

CIFSFindFirst() and CIFSFindNext() read the SearchHandle, SearchCount,
EndofSearch and LastNameOffset of a TRANS2_FIND_FIRST2 or
TRANS2_FIND_NEXT2 response at ParameterOffset. validate_t2() bounds
the offset at 1024 and ParameterCount below 512, and nothing compares
them with the number of bytes SendReceive() copied into the buffer or
with the size of the response parameters. smb_init() places the
request and the response in the same cifs_request allocation and
cifs_buf_get() clears only the start of it, so a short response with a
ParameterOffset past its end has the search handle, the entry count,
the end-of-search flag and the last-entry offset read out of the
request that was just sent, or out of whatever the allocation held
before, and a ParameterCount smaller than the parameters has them read
past the end of the parameter block. The reads stay inside the
allocation, but what they return is not part of the response, and
CIFSFindFirst() then hands back a search handle the server never sent.
That handle is sent back to the server in the next FIND_NEXT2 or
FIND_CLOSE2, so two bytes of the buffer leak at an offset the server
picks.

SMB1 is not negotiated by default; reaching this code requires an
explicit vers=1.0 mount.

Reject a response whose parameter area is smaller than the response
parameters or extends past the received length, returning smb_EIO2()
with a new smb_eio_traces value for each of the two responses, like
the other response checks this file gained since v6.19. Backports to
trees before v6.19 need smb_EIO2() replaced with -EINVAL and the
trace.h hunk dropped.

A conforming server is not affected. The parameter block of a
transaction response is part of the SMB, so ParameterOffset +
ParameterCount cannot exceed the smbCalcSize() bytes that
SendReceive() copies, and the response parameters are 10 bytes for
FIND_FIRST2 and 8 bytes for FIND_NEXT2, which is what
T2_FFIRST_RSP_PARMS and T2_FNEXT_RSP_PARMS hold.

This patch depends on "smb: client: reject FIND data areas that run
past the received response", whose declarations it extends.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.19.x
Assisted-by: Bynario AI
Signed-off-by: Diego Oliva <diego@bynar.io>
Reviewed-by: David Howells <dhowells@redhat.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ - 83bfbd0bb902 ("cifs: Remove the RFC1002 header from smb_hdr") is not
    backported because it reworks SMB1 buffers in 19 files and changes
    bytes_returned, so the bound is min(bytes_returned, smbCalcSize() -
    4), as in 6.18.y.
  - f80ac7eda1cf ("cifs: Add a tracepoint to log EIO errors") is not
    backported because it adds the smb_EIO2() tracepoint infrastructure
    across 27 files, so -EINVAL is returned and the trace.h hunk is
    dropped. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/smb/client/cifssmb.c | 36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 6f09da90df06..13ae6889eb9b 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3967,9 +3967,10 @@ CIFSFindFirst(const unsigned int xid, struct cifs_tcon *tcon,
 	      struct cifs_search_info *psrch_inf, bool msearch)
 {
 /* level 257 SMB_ */
+	unsigned int parm_off, parm_count, data_off, data_count;
+	unsigned int rsp_len;
 	TRANSACTION2_FFIRST_REQ *pSMB = NULL;
 	TRANSACTION2_FFIRST_RSP *pSMBr = NULL;
-	unsigned int data_off, data_count;
 	struct nls_table *nls_codepage;
 	T2_FFIRST_RSP_PARMS *parms;
 	unsigned int lnoff;
@@ -4090,6 +4091,18 @@ CIFSFindFirst(const unsigned int xid, struct cifs_tcon *tcon,
 		return rc;
 	}
 
+	rsp_len = min_t(unsigned int, bytes_returned,
+			smbCalcSize(&pSMBr->hdr) - offsetof(struct smb_hdr, Protocol));
+	parm_off = le16_to_cpu(pSMBr->t2.ParameterOffset);
+	parm_count = le16_to_cpu(pSMBr->t2.ParameterCount);
+	if (parm_count < sizeof(*parms) ||
+	    parm_off + parm_count > rsp_len) {
+		cifs_dbg(FYI, "%s: bad parameter area offset %u count %u for response of %u\n",
+			 __func__, parm_off, parm_count, rsp_len);
+		cifs_buf_release(pSMB);
+		return -EINVAL;
+	}
+
 	data_off = le16_to_cpu(pSMBr->t2.DataOffset);
 	data_count = le16_to_cpu(pSMBr->t2.DataCount);
 	if (data_off + data_count > (unsigned int)bytes_returned) {
@@ -4104,8 +4117,7 @@ CIFSFindFirst(const unsigned int xid, struct cifs_tcon *tcon,
 	psrch_inf->smallBuf = false;
 	psrch_inf->srch_entries_start = (char *)&pSMBr->hdr.Protocol + data_off;
 
-	parms = (T2_FFIRST_RSP_PARMS *)((char *)&pSMBr->hdr.Protocol +
-					le16_to_cpu(pSMBr->t2.ParameterOffset));
+	parms = (T2_FFIRST_RSP_PARMS *)((char *)&pSMBr->hdr.Protocol + parm_off);
 	psrch_inf->endOfSearch = !!parms->EndofSearch;
 
 	psrch_inf->entries_in_buffer = le16_to_cpu(parms->SearchCount);
@@ -4133,9 +4145,10 @@ int CIFSFindNext(const unsigned int xid, struct cifs_tcon *tcon,
 		 __u16 searchHandle, __u16 search_flags,
 		 struct cifs_search_info *psrch_inf)
 {
+	unsigned int parm_off, parm_count, data_off, data_count;
+	unsigned int rsp_len;
 	TRANSACTION2_FNEXT_REQ *pSMB = NULL;
 	TRANSACTION2_FNEXT_RSP *pSMBr = NULL;
-	unsigned int data_off, data_count;
 	unsigned int name_len;
 	T2_FNEXT_RSP_PARMS *parms;
 	unsigned int lnoff;
@@ -4221,6 +4234,18 @@ int CIFSFindNext(const unsigned int xid, struct cifs_tcon *tcon,
 		return rc;
 	}
 
+	rsp_len = min_t(unsigned int, bytes_returned,
+			smbCalcSize(&pSMBr->hdr) - offsetof(struct smb_hdr, Protocol));
+	parm_off = le16_to_cpu(pSMBr->t2.ParameterOffset);
+	parm_count = le16_to_cpu(pSMBr->t2.ParameterCount);
+	if (parm_count < sizeof(*parms) ||
+	    parm_off + parm_count > rsp_len) {
+		cifs_dbg(FYI, "%s: bad parameter area offset %u count %u for response of %u\n",
+			 __func__, parm_off, parm_count, rsp_len);
+		cifs_buf_release(pSMB);
+		return -EINVAL;
+	}
+
 	data_off = le16_to_cpu(pSMBr->t2.DataOffset);
 	data_count = le16_to_cpu(pSMBr->t2.DataCount);
 	if (data_off + data_count > (unsigned int)bytes_returned) {
@@ -4232,8 +4257,7 @@ int CIFSFindNext(const unsigned int xid, struct cifs_tcon *tcon,
 
 	/* BB fixme add lock for file (srch_info) struct here */
 	psrch_inf->unicode = !!(pSMBr->hdr.Flags2 & SMBFLG2_UNICODE);
-	response_data = (char *)&pSMBr->hdr.Protocol +
-		le16_to_cpu(pSMBr->t2.ParameterOffset);
+	response_data = (char *)&pSMBr->hdr.Protocol + parm_off;
 	parms = (T2_FNEXT_RSP_PARMS *)response_data;
 	response_data = (char *)&pSMBr->hdr.Protocol + data_off;
 

base-commit: 92d8838b168bf8ed26c1ac4cc2704287f121cb75
-- 
2.39.5

