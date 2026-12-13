Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172914;
	b=gmpG4x2kir2KJi5ZPn7o4mxL6vVPK2oD4PLx4MJNbVb14tcivXdYiUDjT1KadrKYROaF
	 nykdRXr7w8K+zSqAwB4oiRMbWx+DBDyhOl6lBEC2sqhPooDsPlrAPjUa9vgPPLc8YJ1y2
	 ZTqMcMb3CVznyon8mK8DFSSe5y7TzuUuQ5AR/QivZl2occQ2cz4z7zt9DNkpNrx2MONWk
	 oHcHbbTxkiNA//AdzNW7ZpenOBe0SE+wNWeC7U+cvY7mOkVT/uyPBuX1nIKp2jew+d16d
	 lMoZjRZBVlMrgUPhGvV2WpK7skcBOF25mXp47vkkMJvjSI/8sskbyLKAk7c7kZXZusw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
	b=N5x+loNMdGEFX6r5wnxp5MxKW2MeBJzYYAnCxEJe4PO7ps93B5afW2uiMqrrARR/5dgL
	 aqQp6B4QG3aPf1ja18atbAnuXBx9wqNFoqfQPo7oJiHuo1Bq8t0Vd7ytGL1dolKdU6vWE
	 UEGJiaZIcd8ZrQflBFNy6IpWTU+J9uPwltp+k+bp81UKKVisBsniLx5yU4VhpOY6s+IYY
	 Klc+THi8u8ffk9mjkUID0h+EdKRgKPgwyUWuc9xUc9YOdotsMlrfcAb7aghDvIz5vBz0X
	 dpNlOtCw4GFo96aoN01HMbeiVorStyzT/58JVhi/5guP94/AAZfAPZ6LbWVJcWtHNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj82qkB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="My1VMTX/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5EF606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj82qkB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My1VMTX/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD1SVXu4130933
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QCyIsVRhDlC
	4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=; b=jj82qkB45Qd9FfHAXXeJOlqJ9JN
	pSGMdbKhWaAlgxd+lKXMUlMFLJa/YqVqNJzx0gT3SY2LKOpjnCkeA0z5vAcOS01P
	YTDakctIq1sq5lidLakQ2raiPgGdVllWKchN8S3p79+tAt/RDJ1F/tlhyhwMBr7j
	mZH/HcNzt82n1xJz7+TRS9aQds79Yc2ZF6kRlI22FWYZAmWNkVWCx29+Ndtmaipr
	0yC/7FpPJb1tnDTp6hLKFZ9+rStQOpC8WvKJ5CChbfkGSNzmnjVY1blPl0FHesE9
	Np/WcnVJmr/jsTw7snkWMJM0IvkHwk5GuPUP38Fw7oFvUDtm9XzhhS1xTew==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjntvjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:41:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso3395228eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172912; x=1797777712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
        b=My1VMTX/ZUdzJzBJvFP2HVjMRla0XD6QO4MFpZfqPFapl4ZbXjRisZgiY4dl2Dt7z+
         LNkZlmdgzHwWQxZbMPXpUoBSuxhlVhlBkLNjB/BXBUPgY6NFZKLdiZsTXFFkcXkzU57y
         Tx4S1/WzP85K2D2a/ssxshOuAlzgX/ounS2p1viqYOOlr86K6cqY95waGpv//nAhkpJF
         ICe2qlNlOKmp1gFy5Az/vICs2VVEBBul1w7GrXJERTYKCp0M9ZrKUOM2VNLqDad1fwxd
         dwsnKCkpR0OhhshFZjkbWYlCZ+0JAXWaIh3/g/YRcQJ8gc4UeAOTD4Xmrvjqc/xYnBTd
         I09g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172912; x=1797777712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
        b=LrJu8nWbJw+yJhZOFgCJljCrJL+5EhRTegeYKnX9gY4tQZHAIZJ6a4cXuudApiu1+d
         GQZeO19KRY9fS0bNFl2cQhcQlT0fjxoeNXgc/iytZ01MBx1y5vkc/ASMF123xVc0HsIJ
         jTwJjbmznHeQcRpdNcM4sBWAMq6bDFdpTBMZGefzZ/fAquvrXtTJUukiOdwgYwE2POe6
         4UXs9emIWJ2CF92Onzh3p2QY7dgkI8UELDxAmP30RxGxALIuLl6m6TmuPWZZ0TWz17OZ
         roNmwKph1iVUU56YbUN3wi/09JsCGGa+mweUXNzBg8UuNDWtS41YjOxMtRxqkIqWv+nd
         BrNQ==
X-Forwarded-Encrypted: i=1; AL+hErESoFTgErN4SDM55kfgw69aDSUU0vq//rc2wXjyEixbHdBi4Itq5W+eT37tvK+5cYOC2JAjgJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz1oLdPuXe+qbi3VtIYytu+ZlyCFMVzF7ZNS/xFHpUShJmN61P
	5+01qM1fNfGv8frKyE3n5auXZ8KHH5MU2tVbJ6wVg+OObR4nR1mG3WE2tCrjTh6JoA4m9F6bJZW
	08voGdRSqUFrv0XeNxg1WsRb/DQmGz7Re8IbURxU1JcyRQ3qXqUEJnt9sp1A=
X-Gm-Gg: AZFdTZdQs/G8KCFeieoFq2zDlReKGdeq+8Au+cX2P7F1VKJB3JdBZ16UupSO+ZZxGLg
	KE6vqEU3mx+P5u7ABVFWwGDQoZxLsRJUt+33N0JfijX8MQGVoJePFBQIr8J4vC2P02mkQWNFlvf
	mK1Y8mXiIDfz0tmZDSYXM2QrAC4sAKOPZSou2Xnmm4pmh8uZsS4PF5WtaJf0f/DKBp18+F75+wC
	K2IBtl2ZGh9UlZIDLaI6b44Sai8DD63FDrDc1uwWPZHkn+kQCCriZvAV9kxN0Tzdhh1nS0Z/Fav
	YcwTFPFcdnEPpPlThIQf0yDRpP1aRnoYwwGzAwXekn3kWQ5bdQ/RXj6kL2vhU620LCKgvikLZOT
	rsu4zfBgihyaRhL9Fb7WfH8H2VS4YPaGqOkCFTwFRncz8gqueQwBUc3X9kmCW5N9hwra986354l
	7XUFEi6Lre7vNNGKKT6YfIpvZeUiNlBTfDYQkPZONxh0w=
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr5949070eec.27.1797172911988;
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr5949026eec.27.1797172911401;
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Sun, 13 Dec 2026 22:41:37 +0800
Message-ID: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfXz5CsvxVSG/HO
 Q6GXnqoRgnfW0iRjkoBT6t8S/4ExYJuc6UPFVIQmp+0U+eIPO2azA4DZcxNSHGMU0P8SIXx0wTI
 0vF+pBhklr8LwiBot6XcxqXPyioMBpw/SznIwIYny0y5j91dI/1JdCP94/STrbRoBo6XldGVWx8
 gdOJXlBuNrbMr+TCqD4UBNvzKi9MDp/aUBGQgXq05E0Itlv9AtCzekgdAE1lOYF78p2k6qK74Ye
 aMQfFYb0WKrcXWC7IVh44Q1J/lA7fQhXpZ60ziZlfU0a6eEeO8DarqkyLgEA+HJZNhfVY9E0+aa
 NZcnXHGQWUQY30W/DBBX2yW27FjdPagixZSwpq1wQ0vi2YiGseSTQIkJQwNcTN8R/9fdaWPU7F8
 WNufVePWNJJ+yCKTWTJUMTRKJbEWaVFbDd83z6QGM//U2cmTi0PwhGbaxLsYZz/NQSyF0Gcod09
 Ioejx1czuztQirkb7eQ==
X-Proofpoint-GUID: jRWAEwYn_Le840hWH76xs7-_Z_wbrPnX
X-Proofpoint-ORIG-GUID: jRWAEwYn_Le840hWH76xs7-_Z_wbrPnX
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1eaeb0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=dZbOZ2KzAAAA:8 a=18y8kf0zGk2ujNoxRt4A:9
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfXw9IUSw+xoipw
 lz8lX31w6gyX8NfutW/RLgCS/RafpKuUeoBLF3WvjsdiZaIW8Q8/HBEdzbtHnoY6icESXZgHdiM
 CPHyIgwmmCiInLwKrYbi3gMQ0f6OYrA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130057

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
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
Tested-by: Gray David <3059305632@qq.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..0833dec76799 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -231,7 +231,10 @@ struct fastrpc_buf {
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* DSP-visible IOVA, may include SID bits */
 	dma_addr_t dma_addr;
+	/* Handle from dma_alloc_coherent(), without the SID bits */
+	dma_addr_t dma_handle;
 	u64 size;
 	/* Lock for dma buf attachments */
 	struct mutex lock;
@@ -372,14 +375,6 @@ struct fastrpc_user {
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
@@ -483,8 +478,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -516,6 +510,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_handle = buf->dma_addr;
 	*obuf = buf;
 
 	return 0;
@@ -887,8 +882,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -936,8 +930,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
+				 size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
-- 
2.43.0

