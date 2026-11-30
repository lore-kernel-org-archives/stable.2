Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014358;
	b=S2ydTabTA/UsqxHHHlYUZXroQjfXYO46Lx9H4s+eEdYXGbCR1X1hJkDLD8SwJh6dVTBM
	 LiOutaUDRDSgJ+bhfeXDNXx+rJrzvVWvOX91cVP1gOo9aEkE0Z/X+XdlDFtvfVscb7sHt
	 s/XRejD40rSfbvSBmaZmk4lGBQSAdEw/BX2tOy37nsXVIOlECO4SPo2qxno/GiC38M+qc
	 EelrKJO7Reo19bSlV/ZGYC+XIDBYsGXhsmXqWKxIe8vKSxPfV6qE0jEIFY7Ye1dnpj7Uw
	 YizfGaVaGhL+giZSHXSmk2MKZ4mnG9TOVJT0pIehlOsFZxdePoRxR6ZZRpTT0q5OIog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
	b=eudLfYGd4cxUQ3CTIJuaWWSao7JAsuHsbwrZULbKJ+Szid91LsnrbUUzz5/4cJCcY0qw
	 Wg2FqK61v/RJydMXrpXTlZpL3WC9mxtPkukv5pbDIlXsSZDBu5PxNtfXobQq1ULZbMPDT
	 NL80L7wsHLpIKVHeW24bLnF39jt9rJqUSYErrSbv5ZbeQ59+EUKq14O4NqMjSVXCnD46n
	 BshnZvBIPUqjVQCdi18zRjcCL4iVdFVJxWnRgqBUcz8sLf+XuMaOyKSVftCA5FSsqba8A
	 jEBHrhx4T0rFzfm4Cx+Gp1Ct9jxhaQTS+Mi5mYXmNlbHCfozc43qEj9GqIx6UEaSYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNOuDLVu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EO0m1NJJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CF8606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CF8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNOuDLVu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EO0m1NJJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kRIM3630950
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1
	Tc2u5bXQ=; b=pNOuDLVuhfkmW1XFhQ2xfnQsptGB0c1gvRkOrYuYjcqPatfWC/J
	vdCIyATQ8lfaC0SP7gR9siBHiuTK5TjRiIepi8LTf2zGxdnygkJ+6ioCfHL+mUZe
	Fn9ClfEKtxbQ3KQMwzFlHZ0XRpkmI/9bJLCfaUJlTrHM5h1BdN7rgVrpR7lbGVWc
	n+9NWCXpJBHrFk4OYq9U3XknDoNlwPsbPEf8Y5M5vkYHl0hcS5qT1WTln0LaSH9c
	4/EjIuXLR96S3S17SFXlK6htlQvFCHTyI1v/pApIuX8EhizQvrME293W7Rfx0x4/
	P2CYaSXghoOAhO76hyRjAEf7snkdQ8v4cow==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jchbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:52:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so10898300a91.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796014356; x=1796619156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
        b=EO0m1NJJWy5fxZQrHOvWb54WgWSnr3B7O37GarZRT0SW+K+CJ7xJdP0kcSZD7pYaTg
         aryur4x5PldlxflP88WWDZEuU5PtcYHSmzALE4OM7+MBfxAQWpuCr79bESsVypQRLMeB
         Y7DSWrqty0U9qZS+YMQvc6GJJ2j0zZ94Z3TdjzjA8vvSnRi/3HQRVeMhBEifj3fVRnay
         XxX3sKe+vvuXDyFh4TuUCXd/CkdNVB95LMgB5raK1y1P5HoPqJf7pACNb7IpBxhRKl1F
         DPsmv2JWaqesgcvUcihlZ7F8riyfC7Vf4Pnfgf4pB4UEfKhOoWsaSQpuMmfzeEzv8IkU
         AXAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014356; x=1796619156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
        b=P1eWphsmMUu0aw7FewWShepBlMtvEVNsAkJPbR4USw1TrFzVG2SVlE5lVOl6rQ+2qJ
         Xlo9fuSXvBi75D0SOUxpl2+DeR27DMYgLA0APxjhd/EqnSOnmBREQehZupgLWEb/6e/R
         a2PTYksTFEkOR8qNzjW18aUu4ZEiVWCnIA6piZPeIJ0fWRrMCRXtD9nx79gLbTdXmHEe
         2NNIFossQF1n0L5E08WZaoGEY61AZKvy+inBU20LNIsjA0vpmkAElW/POA5RoEvEe5AE
         OhdRBeOpxprqiMqByth1O++hG1ZVDHfd6mYvKMm4qPdVTOIYMsEPpBoRWe44/D9JpCJV
         KJoA==
X-Forwarded-Encrypted: i=1; AL+hErEy3yASbHVneGgFdHUPmW7Bfdiq4+Ovx08vrynIU2Xg1P818Zz72w39tR9IaCoh0siez3Q1CeI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Yr+/736eIib2sdHgHdw1n3sBXFGPBxcFDAFeiq27ImtDq+IHT
	D9AFZ4mzG6vPFtNIgaMfrVFG8AP/7RNzEiDZju9FEQB9uG7b9zsmVMldn+ULKt+iUk/AOnQHhuL
	IEC6kDSf3GpqkQ8H0VvZNM/77D5qFetv9XidMBAo+3m6c7Vg6aj8UK+jAFC4=
X-Gm-Gg: AZFdTZdy88JFbuEsTII+E16ZJKnYHNgdO8qoXf9Ch95VcDKIbxktVCvjGV2BzSfd8te
	XY24OCAOdplqL86orMF02KKbRoTLqUCez1QPClNMDTMTPK9S9kSV9IBHFluODbMDEtF9/7O9QOA
	pUcUoLjRGNaQLrFg5FSIvJqx8LHbGXdDEsvHRN8f4rHA1IQfCCybH9WziL9RBqkfCjlTlg8h5mw
	UvFjv8CLA9f/xjJNp0R8mt4PsCuHY6dhAetbz9P20UDNBQrMLegTOFwvhL18/u4zh/hvJzbPTDM
	RxEst68GyeG6d4SpsZRnmxZWEqyouLxfm9LUshqWclxcSELq2gw4pdMds8+TSuuF2qNHNV1D3lJ
	I7eilW9qqjinG/hRDDjG5nNofzDzAJ+fOTBjubtQdWAzuxH/V5C0eDF+eysnq0J2m9vGQ6vBTXX
	II3uXGKaQE838aKaCExKhfydQfrvgu7Tje3bB/
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr32607386a91.1.1796014356390;
        Sun, 29 Nov 2026 20:52:36 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr32607368a91.1.1796014355894;
        Sun, 29 Nov 2026 20:52:35 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm49758276a91.7.2026.11.29.20.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:52:35 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Mon, 30 Nov 2026 12:52:27 +0800
Message-ID: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: VoqQr9_WwZT6sDkCVwW7-yR2k0PFcRHt
X-Proofpoint-GUID: VoqQr9_WwZT6sDkCVwW7-yR2k0PFcRHt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfX4kb5bRTqqEQE
 bHUPXboW+fcFtJhmIqVqbIEnt2YcZSk2zavmsG7ghSjr8hAigsAbLas2eVkSheNFzH3/W+6Opb5
 LMAZaKNjTPqFUNdHJMFEwZtT15eb3BI3xb3GSdK5FPAk4l3O1KVRRvkPMw/+ChBEccmfwB9282e
 uhuvLX5pmcsFlXqhITdN50ZQjc89QiNn6xYqCf4c2X39eJip2Na8H/o63K+aZMhWAtEpzrBioty
 JEHRFwExIVXd0+9/iOoV7IyZgvDTSRs11XulnnG/tXkBs06Az1DulYRkBbqZUnmdxy2UdrO1beQ
 SjKDt2fuJBZW5YsGhqhLrl7LIZO2x80z+t5/wX9GFy9qmiocQ/7R+uujXklqRVBAPgMppkBhZet
 OjW2i3z8Au2TEUQ/+AtO4YqzCLjbgCKSDpps3ZGW0IaKA3srbgZRnbKd5E46Gmqia9lF7xl1PlJ
 do20w3F5DJGfoa0BjhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfXwRxxe5yGwkjQ
 nWLj6r/asUCqgi6UQyHHEh1vP0thIKKuAVCIuhS8ayzLJtDFTtJ4kbMRtWXD+9MT3YcJqIIU8DC
 FdqM3uaXMFs/zwP/8w1tzwJx4iowDps=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d0115 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kF0whcv5XOhB4-z-mFgA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300019

A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
dma-buf that can outlive the fastrpc file it was allocated from, but
it holds no reference on that file's fastrpc_user. The dma-buf
release, attach and mmap ops nevertheless dereference buf->fl->cctx
to strip the SID bits from the DSP address. If the fastrpc fd is
closed first, e.g. when the remoteproc is stopped, the dma-buf release
reads freed memory:

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
  ...
  Workqueue: events delayed_fput
  pc : fastrpc_release+0x34/0x70 [fastrpc]
  lr : dma_buf_release+0x40/0xa0
  Call trace:
   fastrpc_release+0x34/0x70 [fastrpc] (P)
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   delayed_fput+0x4c/0x68

Taking a reference on fastrpc_user from the dma-buf would create a
cycle, as fl->maps can hold the same dma-buf and is only released when
fastrpc_user is freed. Instead, save the handle returned by
dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
that the dma-buf ops no longer need fastrpc_user. Remove
fastrpc_ipa_to_dma_addr(), which has no users left.

The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
among many test cycles. Whether it happens depends on the dma-buf being
released after the fastrpc fd and on the freed fastrpc_user having been
reused.

Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index be183e55faa1..67a16b2368ba 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -230,6 +230,8 @@ struct fastrpc_buf {
 	struct device *dev;
 	void *virt;
 	dma_addr_t dma_addr;
+	/* Handle from dma_alloc_coherent(), without the SID bits */
+	dma_addr_t dma_handle;
 	u64 size;
 	/* Lock for dma buf attachments */
 	struct mutex lock;
@@ -371,14 +373,6 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
-/* Extract SMMU PA from consolidated IOVA */
-static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
-{
-	if (!cctx->soc_data->sid_pos)
-		return 0;
-	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
-}
-
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -482,8 +476,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -515,6 +508,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_handle = buf->dma_addr;
 	*obuf = buf;
 
 	return 0;
@@ -896,8 +890,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -945,8 +938,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
+				 size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
-- 
2.43.0

