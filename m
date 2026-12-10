Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.196.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940450;
	b=AOOw4GQDFcyjzxxt4eOV9LYq5Xcp5E1gfZqtY3d5bVg+gAKEsHcAKyzhcm78qGKqCBo2
	 0Wp32dp7gqbq01T7/MKxxyU3RoTQD+LhjdZy9XAHeXjFXKhBaJK+EoFE6RWun8ibhOpCy
	 +7tpiImMiSmbAdGm5WNZdCKYPu4gIvA8jV2LQ3WfarCCtCjU10fP6O/P7LBb9JteNvQ8e
	 TzCAwIE4+Ob1DL04WzdeTcigSRVo2f7wQ/bAIM7zWkG5240rcXggGaypMAF4siwAqfgCc
	 +2+KcOVZ3kltRSrNVssGT/jVsbCnZKNmr8W9Fn4r1PWQT9Wdwjc3gFkk0ZrV3Z5PMkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940450;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HXIQViwnLJoQJSr4aPF2zhjsRiHP24LUTt0MJX4f0ag=;
	b=BK1nYtha20QkOcC8PC+NaaHHbl7Y+Ha/jeWehuTvyT9SDLJwJvW6T2TKebqggwN8F5oP
	 lhq+DuvMsOnvpsIgVP1Pp56s4zCMkAXq26r4grj2H5htoDaSXaB9hj47gUAqBtDexetnO
	 I93yrsYYdCb5RdOXjSclqCcZ8Tv1CgWJ+Ly2VSFdlt9OWNtOG17fAuodz624TtkY2gQC6
	 /ZjOfdQc5YfOeF/KvOdYZ+yyC7zyznnWxnVhFzm9iqM7kOxnwhJKKYfckC65XbU8Mh1ah
	 SeC55gFFZOhY2kxqT5uImoAidUxcyd99tILm7c+ohLazX1H8lS/y13hIjOmgCZTCX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corebit.ru;
	spf=pass smtp.mailfrom=corebit.ru;
	dkim=pass header.d=corebit.ru header.i=@corebit.ru header.a=rsa-sha256 header.s=dkim header.b=CxxBeJxT;
	arc=none smtp.remote-ip=31.31.196.101
Received: from server138.hosting.reg.ru (server138.hosting.reg.ru [31.31.196.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86229606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86229606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corebit.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corebit.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=corebit.ru header.i=@corebit.ru header.a=rsa-sha256 header.s=dkim header.b=CxxBeJxT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=corebit.ru;
	s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
	To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HXIQViwnLJoQJSr4aPF2zhjsRiHP24LUTt0MJX4f0ag=; b=CxxBeJxTYMG7Nr2W7YyhW75H6v
	9RIhYf0hf9xUIOUfTWbNmO1Y/Bk9VZ6xk9TATDc5hg9AwKuybEG/UvIvSymmVmd7iwu2F+Ubo3JDC
	lquO7hYpgcyUzqDOw2I7L6vihYAgA7xus6oqJ8QcZWSr8RtrLGVuhcFlGLgXR1zbBl7o=;
Received: from mail1.hosting.reg.ru ([31.31.194.16] helo=mail.hosting.reg.ru)
	by server138.hosting.reg.ru with esmtp  
	(envelope-from <aivanov@corebit.ru>)
	id 1xbmIP-00000007Fjx-3kBu;
	Fri, 11 Dec 2026 01:07:27 +0300
From: Anton Ivanov <aivanov@corebit.ru>
To: lvc-patches@linuxtesting.ru
Cc: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 5.10] smb: client: validate NT transaction response layout and offsets
Date: Fri, 11 Dec 2026 01:06:55 +0300
Message-ID: <20261210220657.102361-1-aivanov@corebit.ru>
X-Mailer: git-send-email 2.47.3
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

From: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>

commit 83d0d5e0ca22233c75daf139ec0063b9d2ff1ac7 upstream.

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
Signed-off-by: Anton Ivanov <aivanov@corebit.ru>
---
Backport fix for CVE-2026-99380
 fs/cifs/cifssmb.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/fs/cifs/cifssmb.c b/fs/cifs/cifssmb.c
index c60338c0e4287..f42ad416c7f47 100644
--- a/fs/cifs/cifssmb.c
+++ b/fs/cifs/cifssmb.c
@@ -3843,9 +3843,10 @@ static int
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
@@ -3856,37 +3857,42 @@ validate_ntransact(char *buf, char **ppparm, char **ppdata,
 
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
+	buflen = end_buf - buf;
 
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
+	*ppparm = buf + parm_offset;
+	*ppdata = buf + data_offset;
 	*pdatalen = data_count;
 	*pparmlen = parm_count;
 	return 0;
-- 
2.47.3

