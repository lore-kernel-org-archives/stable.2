Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214319;
	b=VEUAK6WxZ3pZrYBXKZakNcoP5RQE3gv1WYRbxALuvcVZFO2P26i4lRxMSyQuYZo/REDq
	 D1Gew3bl3q1+Q40SDZ/k9xPZPuklmol5yoSwjaxKbWksfWo5eHYPHutJReib9iFfq8NNt
	 jSqnC04/4kryPQyBGC3y+jI+VNq3EX1+IfDnOmDKdK4dvRG+8AY7b+0I7LMo5yOQSVT6i
	 tM4ah+4vtXDtyu7eKwIHlMDtUPZF62IXVB40CKjDnT10bxGoaOIGFcyKXmAfgE7CMZpqu
	 JwwxKt17+39R8U4nkR+YFCGZ6kwbNzzIV3kidSrsSUDZOjX4w3+eBAeMS19m9GjfFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214319;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=wZfJAVZOwjXYb0n8ynzE+t71932Hm2kVlzeeHB6oe9o=;
	b=ej9aVE8QkEypFc1OJzrtDa5a21eLix4pMgU9gL1graqn3p0saxLGdPj/otl4GIJ3lVWe
	 iRyl8zq27PzuC5MCvSCBYh0TTRr0XrS8SB+V8UMwjwnhn2pLHFXgeLBsuwwMpnOo8n7if
	 X2HEzNb+k5+CyEHn8qvcx1PGZAa+/j69KUVp2pCAvNLDk7bpORvuPSR32LwAvvqhvRuZu
	 kbGBkd6inxetfAp5MtZHJ9AwBVxkl5AHOTifotC365U9rJvnhzUIc+rn63DziltQxQvas
	 5o5rfsTHld5Njq3HyuFzpCmThwwBGOBc6jbr7uNZZTWOBp88AjuU179HAR3Owis94Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=GviJliAn;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2B7606A31D;
	Mon, 14 Dec 2026 02:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=GviJliAn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797214147;
	bh=wZfJAVZOwjXYb0n8ynzE+t71932Hm2kVlzeeHB6oe9o=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=GviJliAnpB/f7EpYjP/DJsGwCu41aqf5L3H5mrmiJ1jP7W7BvlT8jYx3fQwjEzEnG
	 7USss3GV2wEErwznypx7XSK88ju5OSS4uvCtln5PkYfXAK/f1K1tG6dNVOzEfQv4w/
	 LV7SrG8jdtGw8cDXBogYwKAtuaUyllLA6JHm6eoY=
X-QQ-mid: zesmtpgz5t1797214145tb1dcbb62
X-QQ-Originating-IP: CdN01uKa94vh468iv11AoK5vSmQlR6gE5I+4eSXWezo=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 10:09:02 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 263858686777848989
From: xuehaolin@uniontech.com
To: aahringo@redhat.com,
	teigland@redhat.com
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/3] dlm: add rcom length check at dlm_receive_rcom() entry
Date: Mon, 14 Dec 2026 10:08:48 +0800
Message-Id: <20261214020849.550590-3-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N4v6+FKJca2p8k4EXXRM50hUlh5UQUzKLHARD2tBNhl4dVBUjMkKqbFf
	ToUzsjkkdqRz+Ko/w9e/d9VXlDbPCDe1F8t0hsieA9OxLvKuCIcFLli6Zem1ITeXXdBQH0f
	Hz9iUmVwq+/pHmBYpvb8XRJlqFtfgwsWB373m5+eBbycdL0dRFUKCmYBUjx2UnEKBzfXm5z
	FDwyUezq36FyxGDVxf4TZjSDoJ6RpTlV6xJdkXnV6ulGusUvqNg7yxaV3FGrA1WggffGA4f
	UNRW8McARMZ2h0tiWa8X7lvtCI7OXg/X31BrYcrjf2IFHsL90riZR1j0vBo5fKpuMJcRbmS
	9pKWl2atVmL9vhoFKkJLHF7XAzAvpr1019SdRTJ1IIhjxQToDZbnu99O4KvWTIjuofa4sBX
	nFsOmZgsuUDpG4h0heU7DNcTixN4ivqSfR2LWtmtGw5gUoZ5VTePFVyP4NufEo4o6ELGe8X
	rcRmXsdSu4vemG56zSpxTyvkr8I/jo/bGp8gBMoPg10QFVvBGRABb1hSy2H5N0D0pGyoqxw
	xZjE/7T/sr68ouu//n+dFyJCYAVmGuEp4C33vrFRU6aQR5iEZo4OCwPcn2hiYpt0DcOAq8y
	oOfPu05MR7+Cuncgr340J8HtJBcDHyUXVpiIzQ8DW0NQDQ10OwUXKp+2YA/+/ISRDSImWj4
	1W+C36HbiqHbwCQPGM6p1tNBMGNHf/sJRNwQP/nKyUhBbkR1utC0e5d6DiRlvKXW4TTeKqc
	shOGHMx97cHEh+u/mmAYWT4BA046t34jgExUnbOwBsF9IQTio1oyyDFJdoQFmGvPAKMNsJI
	pIN92hymWTara9XCGWr4VGPLIOUPhU8RRz/roobm/4USAlbNvWhnITyF9O5Lscx8AoC3SbQ
	TATQ467ZvPY1vFEM8oqQWeyoJpwHW+VLGub9Sbrb6Uf7+WBaWZ9jYFta6u4kLi/XfuuDhXI
	xZpOHhjXF8fJ8VqSw9wTubmpW8greEXuAbJTdIuTAgk3Wf/u7wB0bI6cdxplo2N2QzPS5Yc
	ZV29CO0rlDa3TWHQoVWnDAB0gNfgMUgaIuU6aZ2NXERCiSzxZt
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

From: xuehaolin <xuehaolin@uniontech.com>

As defense-in-depth, add a sizeof(struct dlm_rcom) length check at the
entry of dlm_receive_rcom() in rcom.c.  This covers all rcom entry
paths in case the midcomms layer validation is bypassed or a future
code change introduces a new entry path without the check.

The rejection log references only the h_length field from the validated
16-byte dlm_header, not rc_type (which sits at offset 20, beyond the
16 bytes that dlm_validate_incoming_buffer() guarantees).

Found by an internal automated security research pipeline (static
analysis scan with automated triage and audit).  The fix was drafted
within the same pipeline and is submitted after review by the human
signer.  Reproduction was confirmed on a test VM with a kernel module
demonstrating the out-of-bounds read.

Fixes: e7fd41792fc0 ("[DLM] The core of the DLM for GFS2/CLVM")
Cc: stable@vger.kernel.org
Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
---
 fs/dlm/rcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/dlm/rcom.c b/fs/dlm/rcom.c
index be1a71a6303a..fe23b92a3faf 100644
--- a/fs/dlm/rcom.c
+++ b/fs/dlm/rcom.c
@@ -586,6 +586,12 @@ void dlm_receive_rcom(struct dlm_ls *ls, const struct dlm_rcom *rc, int nodeid)
 	uint32_t status;
 	uint64_t seq;
 
+	if (le16_to_cpu(rc->rc_header.h_length) < sizeof(struct dlm_rcom)) {
+		log_error(ls, "rcom message from %d is too short (%u bytes)",
+			  nodeid, le16_to_cpu(rc->rc_header.h_length));
+		return;
+	}
+
 	switch (rc->rc_type) {
 	case cpu_to_le32(DLM_RCOM_STATUS_REPLY):
 		reply = 1;
-- 
2.43.0

