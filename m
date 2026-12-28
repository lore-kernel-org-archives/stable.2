Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482183;
	b=bOt1C+aqlQHnUc2bp3akU7YZti/DNVCqHe1489TBFaf0Yepm4YySK67g7W2yqYzsMBM7
	 uTSbSRY7sZE9FaYrXi/hd2KE3ElCozPAafUNe2+SuzvIy1CQ15anGwdMIi60ipyR8xHuq
	 6COAlAg8x/CFYEYwV00TR3Na2BR7K5XuSZ4XUl3YICY6ygWUnZl8F5lVLrblT3hP4WCLv
	 3P92MxT4HX0ddvtEsR4F0LzmAdN68C/9FNdu8IDKbb3Lok1ZDVNMoZnyH5NlgQNtwoDvJ
	 ImYxXs2Yj2rB6XdVTZul+E2UlE49oRzqJJe6Oo7/zpzycWAxhmpyOwfdOXmNpFemwng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482183;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YQNEuhGL2dCY0mIAq8DgNfMwQDRuKdwybspeCf2r0hw=;
	b=Y0slx1AOR3G8JRLiJsGCEuCkU+kxUg2Vg2ZGp+t0ewlt/vFjs0677zh9xzi5l80fcSC4
	 wNuddvuXXIRyx3zukHoOj1ShUVyKX7XLHhemw/cV0NoJcOFJxVYq7G2/v4106I/yxP3I7
	 Yw7KqasIcPwhnhHLmuiawYXh3fkETUUPXQUredBEpQ7imQTXD88MG6R5lsDR2rPPSrG8L
	 19UVjnikyU4CpMr+drterZFgIAQ0q9iU9z1RKk6hom+N5kmYxeagSZE6fRXDbVWSb13X9
	 dNIJ0VcXhSV8+vGJRk0f81+a+Vw5cRsLAlg3RURw0/2bQZx8uhI7CVEAwROOjucKu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qQAqHa7o;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F055606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F055606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qQAqHa7o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798482183; x=1830018183;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=YQNEuhGL2dCY0mIAq8DgNfMwQDRuKdwybspeCf2r0hw=;
  b=qQAqHa7oJ8Mo4fl5luJlr53MDd0FL0e5nK9chzbbGukxiy1zu7XIT/Ut
   zaA//Dx/Zf9px4rim6Mt2Mry6l1buIXgTajBy25Vdx6QW2N5PZaeK9Q7l
   POHn2WFyuIKIQC/0L4UJAiufrILrEeSSwWI+avf0j1lYemee0Ap/Bq8/U
   7EVfixUHFwQo91E2o6pmZdGviGXxgV75QH+PIJwQ2lOcOhsQFFUxRSxPD
   DcAIqlQh4+xBWpW3KoGEm9iZjB9fck0uCu/bWVJfYNlPIFaF9Eag+W0IX
   fkpC5v2fm9ga5BQ9o6LHJb7mtuiWxdpPOGYew1fKhgwJN+qLDBipkxRCZ
   Q==;
X-CSE-ConnectionGUID: M8vbKOgdSfGjalRJNT+fIg==
X-CSE-MsgGUID: bOZd8yURQTmr7SIi8fcyNw==
X-IronPort-AV: E=Sophos;i="6.29,132,1794873600"; 
   d="scan'208";a="38358071"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 18:23:02 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:4321]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.29.92:2525] with esmtp (Farcaster)
 id 03ea48d2-2090-4521-a15e-6b3e62b2b09b; Mon, 28 Dec 2026 18:23:02 +0000 (UTC)
X-Farcaster-Flow-ID: 03ea48d2-2090-4521-a15e-6b3e62b2b09b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Mon, 28 Dec 2026 18:23:02 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Mon, 28 Dec 2026 18:23:02 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Diego Oliva <diego@bynar.io>, David Howells <dhowells@redhat.com>, "Paulo
 Alcantara" <pc@manguebit.org>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.12.y] smb: client: reject short or out-of-range FIND response parameters
Date: Mon, 28 Dec 2026 18:22:56 +0000
Message-ID: <20261228182254.440981-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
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
index c893b9fed8a0..0269c652ad52 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -4003,9 +4003,10 @@ CIFSFindFirst(const unsigned int xid, struct cifs_tcon *tcon,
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
@@ -4126,6 +4127,18 @@ CIFSFindFirst(const unsigned int xid, struct cifs_tcon *tcon,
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
@@ -4140,8 +4153,7 @@ CIFSFindFirst(const unsigned int xid, struct cifs_tcon *tcon,
 	psrch_inf->smallBuf = false;
 	psrch_inf->srch_entries_start = (char *)&pSMBr->hdr.Protocol + data_off;
 
-	parms = (T2_FFIRST_RSP_PARMS *)((char *)&pSMBr->hdr.Protocol +
-					le16_to_cpu(pSMBr->t2.ParameterOffset));
+	parms = (T2_FFIRST_RSP_PARMS *)((char *)&pSMBr->hdr.Protocol + parm_off);
 	psrch_inf->endOfSearch = !!parms->EndofSearch;
 
 	psrch_inf->entries_in_buffer = le16_to_cpu(parms->SearchCount);
@@ -4169,9 +4181,10 @@ int CIFSFindNext(const unsigned int xid, struct cifs_tcon *tcon,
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
@@ -4257,6 +4270,18 @@ int CIFSFindNext(const unsigned int xid, struct cifs_tcon *tcon,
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
@@ -4268,8 +4293,7 @@ int CIFSFindNext(const unsigned int xid, struct cifs_tcon *tcon,
 
 	/* BB fixme add lock for file (srch_info) struct here */
 	psrch_inf->unicode = !!(pSMBr->hdr.Flags2 & SMBFLG2_UNICODE);
-	response_data = (char *)&pSMBr->hdr.Protocol +
-		le16_to_cpu(pSMBr->t2.ParameterOffset);
+	response_data = (char *)&pSMBr->hdr.Protocol + parm_off;
 	parms = (T2_FNEXT_RSP_PARMS *)response_data;
 	response_data = (char *)&pSMBr->hdr.Protocol + data_off;
 

base-commit: 013075f5de70b3c9e3d12bd3fd15e18faad91552
-- 
2.39.5

