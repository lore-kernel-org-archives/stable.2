Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094470;
	b=SlBjJwfkhsIWnnRoS0U8tMpiwTyXSlF57d6bDmu9JpYVOwHy/sSF8FEIxdeamYd9XVFl
	 epBbCPcJ0SoOTHLawTuGvH837UZpwBDlbUDzHjTv7wk2tA22HYPUPpau//hDaKNdhjZiT
	 hApSkYs4CMihNDC3Bz5beAJNLCLx5xBtISQT3L3jbwom+fdS0RRwqthaZfNFQJdoNH2LV
	 6iciOZXoWExlxOHCdEtm2Uc2TgFiL0lR/o1J3KGTWMzjxN0Bxq41m/TYH289OiqRBJo/x
	 69c8WRRQ4tGeZWMCldr2gCIE20EYds63yRzc0C/5KqvjwhXuvIL2rfRlUdQobuU6QDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw+tfnXiUQ=;
	b=3WZatGvHFpmb+M+XZuTUpx40edMClggVUTch72NBYhuCLe8lSkTb6Mq1BQwPUDXJMtXZ
	 kOlHqDunxmfJXemObdQQOjdka4E0JBTcIX0JVRxkShH00d2y0pyu2Vol9Bi2EMGK3iQQm
	 X1NwllK7a9yNmnVz55hQFN1lM/C2ay/ITwsFiCnp1OBA1PipxWAjWi+ADpE6GmE+n2gOG
	 gKyOZ9VQX3iiB19dd6TuhuS1nk6ilTEdT42vmkF+AkSRqe7Fd+izV+MYToGtlTXtjRPbF
	 zOepaCi7KAl9xHSBVf94/qrzYIO5ra7JBCdRxQzSjL3mKlVsNhoeBvLJXqjt/ctlXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItiR79Wf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MS8bNwUZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A00C606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A00C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItiR79Wf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MS8bNwUZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sh6I742646
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:41:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw
	+tfnXiUQ=; b=ItiR79Wfs6f4xVejPYsvTrxXErOWNPCoz3oWuCaORzUHYnQflH9
	pGBBG6kWeRiHpVxZ/H8G3yDfGADVQPFnrLWbfJy0uKLgzklfLC8RH+3s7YU5SbUt
	oyaxmDdkNNGsj4+MReatin2DfUWvhh2Uzm1dqgHywX4lO1d2GTeakjHU1st1O6i3
	w/21VRuwZf2n04MMQ979UkEMyljMQnh1yQdDbBs+kz8QQmBL5U5zAShur18gVtjc
	K4ScjX9Ccpy9B1mH+ioM8bI17lUx8sArxCCQi33vtHU99L12g262RLJlM4khC3Xo
	wVfUIgSNMbIoiKHn5ppqOf81ZZ4S498gknw==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjgq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:41:08 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-722196b4357so2790985eaf.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094467; x=1798699267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw+tfnXiUQ=;
        b=MS8bNwUZLxTc1hl+Nt9gCcxHAYInO4IRC6FdZM6rigZD1ozgA9i/VL6qtHDIQIqrik
         noAlmG30VSIYlo+m5rFgZYobB8XvWO04N/Z0y8VDGWYD9kEhnp2cRgWQi1L9AcKXjK5+
         LHBmm2raXL1Q2uotEbqgKl3T8+tlGifz16k4YKYAuBrwCiIQFJ0vG3rRtX7Yj0HpZaPo
         r2dKhA2zl2z5FDqhJwj9rBop0ZU/pnoFXv7Rqa+UWaTBCTGL6FwU0W8RKu/KhYwjEMnv
         5L37HO2qVn9BJXe2w/osznQNxWFv4Gb/p7Gq5IScj/rIu1ho9lhWTbkO2TPlNjMe5twO
         2kgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094467; x=1798699267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdnNcIVFiAhnXtMIW1I5R0vKFpTioK7CfGw+tfnXiUQ=;
        b=YV6dTEiDTmx1uuqBxWMqyO/s5+JlLcvWaaSvC1io09302sZGGCdNVct5IUH8kS0Tyr
         ZYHA/Xrape6XYP9vQYajt5rxHXkGap7tVOlRtHrAGRwAMkx8IQv71azKH4zrLNVuc4Xc
         ZVPWVf9dg2ZEE7jidGsnZ08TH6t3dEloURm9BHYf6kO4mXd5hYjbxnDaHgQFPlimGjba
         fFL24lc/VoaXXzoOhEBHQ4pLey9DXLI6j1W9v7LlNtKcqAExkQ66dietuP7/J5qhsZ+1
         CHl4cVMXlxDEkOFKKwMTz/GWsRUOXIEIT3DoE0MvWsn5ors4LvbJGbByFyS4ZPFIjAL5
         SATQ==
X-Forwarded-Encrypted: i=1; AL+hErHN4GjpCVENng0Dp46f59Jju44Q3JuTFeNQUn+PD+Yybsu80s0SsqLi9nrK95S3d7JX8hAEg/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkFLA6XBmnb1l5YEccDN1RiYFc2kDAM+y+W5II5O17B24qES2Z
	IIs0Bb0T92W8/5gwene6NytBpMGzyx9M/WjgwYErDuBhi7i5MrWvL9PH1t2hKf9AsJRCO2YYkdW
	6J2Dvp+01Jb4zdUJTeMWvLBWTg0umKakrKfyIjrhVmhErVwYpBnXwwk29W2o=
X-Gm-Gg: AZFdTZdt15/u4Gnsm/xJdbCUO6+LsGdet/2DdFwjE6jhqAonB0yvWynmJcWVU4Uj+sJ
	hyqjjuztw2G2+dSv9ndJsRZI+iLd88i5Ilztm2NK6lKJY5xEodCmGyxU37vZNGPpbZTc2nu58Mh
	g4lpMSDEdyfdI+XU2kVWn9i9J1sNxp5ddKGIC/yhPql5HDHn5aCmmej+G4z49gIJqy0heQb2B9r
	hE3YlaftKPgUviHd3z+fkx6lXmfhc5ud9Ean2UmQMjw1W5/Fwink711udiMxOnfiOjcq2R3q37t
	n/FGsT9xjZLQJwSVD/lNHz6bIl//REZ17osQLRxtmh55buTfMp8ls9nCnwKYec/5pOguRc6YGnl
	sOkbSWNNn8ILPudwKs3C7T5hkCM8G5JHNlfL5qNcgfRs4B82NsAiCb3pfHesu36/EeiMu8b5hGG
	XHn8XUFHwm0ppgh/x91KY/4Mr8Huq2jLZ/gW9jAZigMsYO5JQ=
X-Received: by 2002:a4a:d1e6:0:b0:737:7fc0:776a with SMTP id 006d021491bc7-73ac78ca6aemr4739142eaf.78.1798094467478;
        Wed, 23 Dec 2026 22:41:07 -0800 (PST)
X-Received: by 2002:a4a:d1e6:0:b0:737:7fc0:776a with SMTP id 006d021491bc7-73ac78ca6aemr4739132eaf.78.1798094467008;
        Wed, 23 Dec 2026 22:41:07 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665512736dsm14530995a34.22.2026.12.23.22.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:41:06 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: logang@deltatee.com, krzysztof.karas@intel.com,
        sebastian.brzezinka@intel.com, joerg.roedel@amd.com,
        iommu@lists.linux.dev,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        stable@vger.kernel.org
Subject: [PATCH] iommu/dma: Only restore the scatterlist entries that were prepared
Date: Wed, 23 Dec 2026 22:41:03 -0800
Message-Id: <20261224064103.3521954-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: clBPKfsES5k1WYblVHszlo6ZNN6INjgr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX7Ultj1zo3GdS
 CvnDC2o2sJkksdi2JJZmQqln3ezGHP+wg7UkJ6j11qDGzsdUl1hmE3P2BnAnCkkWK594YmrBAXy
 Dje9wXPmA8Zcc6hJytOokK6g4YDEAmyhQRPc0ouDleqrBHrpLaA4HO8m1cF1WcX7MqtTNigd1eC
 JeHZPq3K+O5UZUWlsXBucNGAtCBh8TsRuR9drSn/jzdcrOKwyaRvKr6ajaLt3Vgd71JUIzk+NCc
 9qdEBmFDjRkNGAThG/ge2PeNqi6pHZSPd6uRz3revSKmRpryGExftgAB2bY8VwRXkNziLIANTr5
 xV8F6y1keYeY6Adw6Xh0vAKpdX1mXBXNC3GeqImvY53092PgXoOMZZtWn4qLS8BLxCB+qyWclz5
 7Q6qoEyo3sBEf53rqxDG66uCI2NCCeMQJb3kT5AF3IEIdRT/1OWpMc3VlrAGM+zBovNyULksRsd
 p9Sy4qzcMs/UQwR+vtg==
X-Proofpoint-ORIG-GUID: clBPKfsES5k1WYblVHszlo6ZNN6INjgr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfXyPLBEINnmT50
 GKMoExpMc+c7PJFwRAEyvpVYQKcWzPKcjZrXqCeCAQOj+sPGd+c1zBJlNkXE4pF85O1l9cjMzat
 MvqcSylo1+lGi9OxojYz94FLkQwZgVs=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cbe84 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZBN0mS99MAN4pFM-lhQA:9 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240026

iommu_dma_map_sg() stashes the IOVA offset and length of each entry in
its DMA fields and adjusts offset and length in a first pass. When that
pass fails part way (P2PDMA not supported, or a length overflow),
__invalidate_sg() is still run over all nents entries, and it adds
sg_dma_address() back to s->offset and replaces s->length with
sg_dma_len() for every one of them.

Entries the pass never reached still hold whatever the caller left in
their DMA fields. For a list that was mapped and unmapped before, that
is the old IOVA and length, so the caller gets back a list with
corrupted offsets and lengths.

Restore only the entries that were modified.

Fixes: 30280eee2db1 ("iommu/dma: support PCI P2PDMA pages in dma-iommu map_sg")
Fixes: 1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows")
Cc: stable@vger.kernel.org
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/dma-iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 4af537120236..509cafff22ec 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1433,7 +1433,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 	size_t iova_len = 0;
 	unsigned long mask = dma_get_seg_boundary(dev);
 	ssize_t ret;
-	int i;
+	int i, prepared = nents;
 
 	if (static_branch_unlikely(&iommu_deferred_attach_enabled)) {
 		ret = iommu_deferred_attach(dev, domain);
@@ -1481,6 +1481,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 			continue;
 		default:
 			ret = -EREMOTEIO;
+			prepared = i;
 			goto out_restore_sg;
 		}
 
@@ -1490,7 +1491,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 		s_length = iova_align(iovad, s_length + s_iova_off);
 		if (overflows_type(s_length, s->length)) {
 			ret = -EOVERFLOW;
-
+			prepared = i + 1;
 			goto out_restore_sg;
 		}
 		s->length = s_length;
@@ -1518,7 +1519,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 			 */
 			if (check_add_overflow(prev->length, pad_len, &new_prev_len)) {
 				ret = -EOVERFLOW;
-
+				prepared = i + 1;
 				goto out_restore_sg;
 			}
 
@@ -1552,7 +1553,7 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 out_free_iova:
 	iommu_dma_free_iova(domain, iova, iova_len, NULL);
 out_restore_sg:
-	__invalidate_sg(sg, nents);
+	__invalidate_sg(sg, prepared);
 out:
 	if (ret != -ENOMEM && ret != -EREMOTEIO)
 		return -EINVAL;
-- 
2.34.1

