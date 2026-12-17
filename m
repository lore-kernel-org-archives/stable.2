Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546440;
	b=rc4qnC5aV5+nr9SxNNG6kVLWC3hO1sampIkOYZJXRqarCG6Jw5nYs7cpteWHcJInDnzX
	 w4QnhIPwPzTqEPLQNvx65hlW4Ow/kqpLKWUxAucAhSU01phKmlz9QC2HTDU2J3NBYIf5J
	 Gi56UCaB8L4fROuZjfZ3rQeJwVDilEQEf42A8c01LemivcpwXDx8e4TcfMtPdC54X8VCG
	 dD8VGzK1N2vfgLCwctfl3CrY+xZws4Cu4AfYorD2ywkOnqGaFXIxyx2Mxn18B7vc0dNzn
	 T1K+r1uhoDrT4Nekd0PxeJmpHw7FZDclynwF3FPV33/MBdFAY4iRwEGYf7JutQ2Gc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546440;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=S0LiUhrXUJ/L2F53AdHLG852IFO8GMBJSYxOkMH1jd8=;
	b=VbFzKJnzzumT0F5G+EWPYjxHRd2DnoC5bXaZ2me9DjUbtUnB+g5Vm2iIJwahd8j8+i6o
	 O0Gu0s00PCkVS+cSumYXjpxctuCePVBZQL8Uo1VdFitbgFPVBYGPG88h6TDpajOFaNaq0
	 vwDnEwGHzrLqx7O88XmXpepb0BsehLKSSdiuh+OrXZeANa+5DiO0HGPBC0+DDIOXBpWOV
	 CzwbFMH5aF+cDZLAW1/d1t2OizuVdG2jsoB25ovS0RqrmfKRnvU8iPt7y/xG7xoLTYUNd
	 stptAzWjqxl+6lVx9mmIpIJXyG8rbBaSV6u66DNlWspOCsp3SDw9Unx5rPwNb/aZJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=VtxSs0M3;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C54606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=VtxSs0M3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797546440; x=1829082440;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=S0LiUhrXUJ/L2F53AdHLG852IFO8GMBJSYxOkMH1jd8=;
  b=VtxSs0M3NC35Z1pHKpD9Si5FntDRtlwoX6mskCSUSWmd6OZXn3GsNyJ0
   kSgv35OdEDLQmezPGt/NatR1UTjf+UqxN4XkIJghe3gQpd50083pDr5f9
   H4yffgF0k/8aGOQ7TJD9MyWV11d0yjdqNuyzMZzYZf2jpiUxxA92jw9bF
   Agj/+VflXgILE7VbIPRJBoSRij+Kf9Y89poLSq0wGGbZBI0BJZaTUh1M/
   ufwOw7Gm1GIZJcxPNDIV3dcoKf0sVI5PtUDdJrpyKUkhZT7lzIl2nLmUi
   xB2fIkwBuK6WO2PUh6i+qrSxS4wb6qH/F3IjuxqHKkrfwKQmBXnZ6txCN
   Q==;
X-CSE-ConnectionGUID: Q4/jPC3qTRqzOjHShjIs+g==
X-CSE-MsgGUID: wjWAzGQiTl6uki+qU+0hZw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37040384"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:27:19 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:2491]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 9df85735-f58d-4370-ab07-7911f47e4cd9; Thu, 17 Dec 2026 22:27:19 +0000 (UTC)
X-Farcaster-Flow-ID: 9df85735-f58d-4370-ab07-7911f47e4cd9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 22:27:19 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 22:27:19 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>, Namjae Jeon
	<linkinjeon@kernel.org>, Paulo Alcantara <pc@manguebit.org>, Mark Bundschuh
	<mkbund@amazon.com>
Subject: [PATCH 6.1.y] smb: client: validate NT transaction response layout and offsets
Date: Thu, 17 Dec 2026 22:27:13 +0000
Message-ID: <20261217222705.359087-1-mkbund@amazon.com>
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

From: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>

[ Upstream commit 83d0d5e0ca22233c75daf139ec0063b9d2ff1ac7 ]

validate_ntransact() assumes that the response uses the fixed 18-word NT
transaction layout. A different WordCount makes get_bcc() locate the byte
count at a different offset from pSMBr->ByteCount, allowing the subsequent
bounds checks to use inconsistent response boundaries.

The function also turns the 32-bit ParameterOffset and DataOffset fields
into pointers before checking their bounds. On a 32-bit client, a large
offset can wrap the pointer below end_of_smb and pass the one-sided pointer
comparison. The caller then dereferences the parameter pointer or copies
from the data pointer.

Require the expected WordCount before reading the byte count. Check each
offset and count against the received SMB length as integers before forming
either pointer. Use subtraction after validating the offset so that the
range checks cannot overflow.

Reported-by: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>
Fixes: 0a4b92c05ed0 ("[CIFS] Add worker function for Get ACL cifs style")
Cc: stable@vger.kernel.org
Signed-off-by: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ 83bfbd0bb902 ("cifs: Remove the RFC1002 header from smb_hdr") is not
  backported because it spans all of SMB1, so offsets count from
  hdr.Protocol, past the RFC1002 length. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 fs/smb/client/cifssmb.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 3ab798341f0f..abe09991f4cf 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3313,9 +3313,10 @@ static int
 validate_ntransact(char *buf, char **ppparm, char **ppdata,
 		   __u32 *pparmlen, __u32 *pdatalen)
 {
-	char *end_of_smb;
 	__u32 data_count, data_offset, parm_count, parm_offset;
 	struct smb_com_ntransact_rsp *pSMBr;
+	size_t buflen;
+	char *end_buf;
 	u16 bcc;
 
 	*pdatalen = 0;
@@ -3326,37 +3327,42 @@ validate_ntransact(char *buf, char **ppparm, char **ppdata,
 
 	pSMBr = (struct smb_com_ntransact_rsp *)buf;
 
+	if (pSMBr->hdr.WordCount != 18) {
+		cifs_dbg(FYI, "invalid NT transaction WordCount %u\n",
+			 pSMBr->hdr.WordCount);
+		return -EINVAL;
+	}
+
 	bcc = get_bcc(&pSMBr->hdr);
-	end_of_smb = 2 /* sizeof byte count */ + bcc +
-			(char *)&pSMBr->ByteCount;
+	end_buf = 2 /* sizeof byte count */ + bcc + (char *)&pSMBr->ByteCount;
+	buflen = end_buf - (char *)&pSMBr->hdr.Protocol;
 
 	data_offset = le32_to_cpu(pSMBr->DataOffset);
 	data_count = le32_to_cpu(pSMBr->DataCount);
 	parm_offset = le32_to_cpu(pSMBr->ParameterOffset);
 	parm_count = le32_to_cpu(pSMBr->ParameterCount);
 
-	*ppparm = (char *)&pSMBr->hdr.Protocol + parm_offset;
-	*ppdata = (char *)&pSMBr->hdr.Protocol + data_offset;
-
 	/* should we also check that parm and data areas do not overlap? */
-	if (*ppparm > end_of_smb) {
+	if (parm_offset > buflen) {
 		cifs_dbg(FYI, "parms start after end of smb\n");
 		return -EINVAL;
-	} else if (parm_count + *ppparm > end_of_smb) {
+	} else if (parm_count > buflen - parm_offset) {
 		cifs_dbg(FYI, "parm end after end of smb\n");
 		return -EINVAL;
-	} else if (*ppdata > end_of_smb) {
+	} else if (data_offset > buflen) {
 		cifs_dbg(FYI, "data starts after end of smb\n");
 		return -EINVAL;
-	} else if (data_count + *ppdata > end_of_smb) {
-		cifs_dbg(FYI, "data %p + count %d (%p) past smb end %p start %p\n",
-			 *ppdata, data_count, (data_count + *ppdata),
-			 end_of_smb, pSMBr);
+	} else if (data_count > buflen - data_offset) {
+		cifs_dbg(FYI, "data offset %u + count %u past smb length %zu\n",
+			 data_offset, data_count, buflen);
 		return -EINVAL;
 	} else if (parm_count + data_count > bcc) {
 		cifs_dbg(FYI, "parm count and data count larger than SMB\n");
 		return -EINVAL;
 	}
+
+	*ppparm = (char *)&pSMBr->hdr.Protocol + parm_offset;
+	*ppdata = (char *)&pSMBr->hdr.Protocol + data_offset;
 	*pdatalen = data_count;
 	*pparmlen = parm_count;
 	return 0;

base-commit: 69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96
-- 
2.39.5

