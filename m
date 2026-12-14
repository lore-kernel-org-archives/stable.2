Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267641;
	b=MvlQfjjR6FG76UdhDOOJdiWHW5+34MLU9Au1Q5agyaXWxqTt0yQwyX1vY7SXp+1QljEM
	 wjE4xzafTi6pezyz7e7OaNUtpr3UmDwhYuYuOQQ9B8jMzj2kkUt8TAMmzVmC0FJM9MKJW
	 +UA6GGKjWBNg+l/Ns9O83ZFbqOjiyQJW9klaeQo1YtVMxsiE5dG/hAsHOi+DHaGtJ6ANW
	 dv4Gn9hx9IPSyMtyyUGlbBhymbLRnfxsNBU8tqf9WC0nHkab3oIe0t7KaqJlyqhabhKzn
	 SdGkwuGOwMBmRhKEhOu6PPVbUtAkGMMbIJTc7Vv4L1SCWWDjMxTXgNss8VDQs7hI9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4uTg9ZT5Xc14AfE08alZKgeAn3c4DhKGY0V80QBT7hM=;
	b=iKWT9t0oOuJxmEpmBN1dVQVOrrVfV8tWURjS5n1YmdddCRJ8Lks9XmXoPb6+df7HlHwm
	 ylQo0DPi2Egp+DGsdICagbph9FukhmlC0C3Rk9J/rkzHRCFf9wR9ESSPJLsUUoSV/0/5W
	 g0ncf1tcDDC3o96CnxgcOu4coDOQXXPjJnT1paTKu//lfzIqA6IKgFu5AHUT0I0vVoXCn
	 ghNDIkTfayeuGtpFdG0owPIj6YVehew60nu9DVZ4klDH22GEabIlLj+PcP5j7oe1dY3Qc
	 l/oxu57jxzeCs/0XWKAnkYMg7yumXFrfh+SDNIg5nUbPsppFU2iseaTa3JMv8HhHgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQtUGwsC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMLbexsj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A74A606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A74A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQtUGwsC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMLbexsj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAqjM2657740
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:00:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4uTg9ZT5Xc14AfE08alZKg
	eAn3c4DhKGY0V80QBT7hM=; b=oQtUGwsCsItuqmLA0LggZQtoK9GTo3FI1SRg3W
	BCTN49vocCDwJas9soZUVIgolrrWXo/8AETbT/gr/ZX5P+f4QYWHqDCD3N/lYjJk
	jexhoxUDOG/GhfoYk9T+lC6DoHFpOBNl46EMMmtbH9CaGE/30qCTaob6od2GWuEr
	rxWWKG0Gr9H6ay0MHjsCQ5scKzHM84jl4WIWHvZRSCXn7nCo5j5uZYuIWXMwfTEA
	FgK2q2bc/SobrHSvs623ExL5xkgSJzyCaj/9t6BUkAbGaD2z1aNe7tCez3XANUwx
	Myn6S30HNuLtJhMGX182/7tTIXso/QAXHrt41q6KSQsMcGpg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw24wa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:00:40 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ecff433dso3047522137.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267639; x=1797872439; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4uTg9ZT5Xc14AfE08alZKgeAn3c4DhKGY0V80QBT7hM=;
        b=DMLbexsjeVkHYNHBzKCDEIuUAZFrIxmMIP34eIvJr9vSHRcKrpYfC1UvK58uQ7ePHa
         wBxXc8t7In/856I6pE9R35RvNmfNT49nxhM/hF5PtKiyzuMNFDFgcPvUTVQhfpMNkrC7
         G4RuGn/ovMBDAj1Bh/vuyrLm0z2SVPjMkd8R5eQ7D6zn7QNkDWMYOsJVuDMccT2MC2Rj
         CPI/BT0osbv5L/xJrUNkXxb1RSgrMnIemyApGvzMbYz4DRwpxIJakOFY4EsQMR6xB5Su
         R9pt/cEIWP4NTZdK/6HqEthrgfbGzRmAiC01qiNK5eoF1vKkU+zT4++mRgnOQwzDXYt6
         KjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267639; x=1797872439;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4uTg9ZT5Xc14AfE08alZKgeAn3c4DhKGY0V80QBT7hM=;
        b=Zpekk6YEppC34dId4lC2NIXqrE5W/gZRNHmCGBCeW4Xzs8jqHYc5PuoH086d6JqOjb
         yHwAhDRUoig//qLHVNqb43BHGDnZuI8NU7Ed7Uo1fkUs10ZZ+2EqlHYMHgFOdoEYXGFY
         d72gMwCZDQ49R/WT5HqRYQV5u+hU2kyVUBUWJLUWxLCl2xNIjUEuPtpqp/j8sFB2XG6T
         55Y5AKXFIaYCd1CXEVlmBnxl0PI87EBifc5ugzaWmMRTnmO59JT6yMBrNW+dQxkKkEey
         1Q75ACMZVZJSSV9RjBbwnfx3+ujCP7hiGl3amRu6iJHZ76ShL5S1/3n0eobfRRcWuU0l
         RuyQ==
X-Forwarded-Encrypted: i=1; AL+hErFEjJOfbaljVWNsHfnvYtEoWUzqP7XnBnFLPV3y8wfh+JsmluGLlE2rtkBnhXgTMe0tn74JB3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnE6CgxIZ2bVtGRYYiiNo0yIZ8a1+H4aY6OQKVZmnPrS02W1qw
	/ZaHBcSHEEdfgefEBkOrsxJvD5Vl3di9vwDqAJK7xaXPv7bG0JkDt1jxFK5whBpC5Qpj2mBc8Qq
	Aj74ErS5tU0p0ixFj2YZ0eqVf4GNGf5f0XdmPVIDVv9x7dunPzeSLRJoBI0M=
X-Gm-Gg: AZFdTZdPbSVS8nn1v9myh9Y+fRsnZXcqvca4hdhp7fYXhcr2crBJWsDnPVL0kHuHNTq
	gGlw9l2gM7Olsrr/kXV3W2GR99MaWfF2ohgb1r4Emf4WRNgW/Me+iGtO1lYtoYtS9annTisvLn4
	LCiQ0kk0MP7eMYU3B4qhbdhP8RLQk4hZoBLsqV5N5I9ecV3YA7RB9ATR9Y6P+pvZm26nlGpt9w/
	4V5Bx2q7jWJCuu/fHozNlOvNOdpuQH71mS9d6KPVAGbu3+wsddxGrJbfBcPqdMHI5qYPoOu9Rmt
	T0suB9ZhWtbWk367C6tlcIvLPkNNqpUhY9NRqGdK0Jj9/LDhTtDyzI49N78MSu4NMqA+Zh1SWRD
	GUDqqXItkEhH7pdbx9YgAbZiu2yAf3cj2oIiFt1Y32UtVzEs/ty1JhbKPgGUvM9OTS0abCwM8Sv
	+bWFPaJdIpUnFQperQDLgOsokgN7JSoSsIBppMgugPmmxs8OySXss9ZskZhqZ2aNggWKwhIGm8Y
	hx4RuGIIrwumA==
X-Received: by 2002:a05:6102:808e:b0:7c3:2b19:6267 with SMTP id ada2fe7eead31-7db8e1f1744mr3801984137.32.1797267639091;
        Mon, 14 Dec 2026 09:00:39 -0800 (PST)
X-Received: by 2002:a05:6102:808e:b0:7c3:2b19:6267 with SMTP id ada2fe7eead31-7db8e1f1744mr3801961137.32.1797267638451;
        Mon, 14 Dec 2026 09:00:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm10921896f8f.59.2026.12.14.09.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:00:37 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:00:37 +0100
Subject: [PATCH] media: videobuf2: dma-contig: Sync non-coherent buffers on
 CPU access
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-non-coherent-fix-v1-1-797ff380c36c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMBCE4VeRPbvQhFhSX6V4aOJYt4eNJCoF8
 d2btsdvYP6DCrKgUN8clLFLkaQVpm0ozg99gmWsJnuxV2ONY03KMc3I0JUnebMHupvzPtjJUb0
 tGXX+Je/D32ULL8T126Hz/ADHxHsYdAAAAA==
X-Change-ID: 20261214-non-coherent-fix-8ee59488b2f4
To: Marek Szyprowski <m.szyprowski@samsung.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sergey Senozhatsky <senozhatsky@chromium.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, bryan.odonoghue@linaro.org,
        stable@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: hafSeyutvdJVWiZE9mkctpqhNOfVn6tD
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2020b8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-3Zume3jI7Wj-hRSok4A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: hafSeyutvdJVWiZE9mkctpqhNOfVn6tD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX1PEBV4JADgEE
 392SUFcbrTYjTaRzXD9+b2x8F42gneyzlL1W4HwQyeWjjS+lZSSL51XzOGzz/1tGLXE1HAniubp
 Y2hxVzmIPhRB/0ueQyE53D/ox042I6zlxCWaMk8cdPSxVkgjHwY0d/8jou6ey2pnaMPrI5f6mVQ
 OfAOfl8HluYngU04oLnegp6YAQYaoimW8aQQ13Xt/n/jF1oEah3jozdWGObd3FBE1lyZHQEHj/P
 j1yapMAY48evNh1aBQe8uRVsjAR4FQT7dTX+YbVpKuGnf1YGR9h6UbWH7SXFH5Z6C++Yu1Pwajx
 zYrDJVH7/fc389eevrl+4AAPB+p9L/w6gr0BngI57Hl+gk2K9AWRznMasyw6Bj1PzNQpfZ6cJqW
 WAa2sbNdi1KrUpwYr5hJ6lDdRD5cAhfa83qnb4nXHvbxNdQX2T3vNrIsTVpXOdzAWrZqfraAAC6
 moz1xVRtA4kz0eRW37w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX2WJ1aklfAA+j
 1njngtFI+vJnoUGZpbaOTcSOvrwVfZvdu531wbS7613pp/Q1zP1tua4lkqoZ6jHoG8uc8RkylDr
 FEt7Qf3pYZHvuzSFwgn+j+Qku7O1g04=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

The begin_cpu_access() and end_cpu_access() dma-buf operations of
vb2-dma-contig are no-ops since commit 129134e5415d ("media:
media/v4l2: remove V4L2_FLAG_MEMORY_NON_CONSISTENT flag"). When
support for non-coherent memory was reintroduced with
V4L2_MEMORY_FLAG_NON_COHERENT, cache maintenance was only
implemented in the vb2 prepare and finish operations, called when
buffers are queued and dequeued.

This is not sufficient when userspace skips that cache maintenance
with the V4L2_BUF_FLAG_NO_CACHE_INVALIDATE or
V4L2_BUF_FLAG_NO_CACHE_CLEAN buffer flags, and synchronizes the
caches with DMA_BUF_IOCTL_SYNC when the buffer content is actually
accessed by the CPU, as required by the dma-buf API. Since the sync
ioctl is a no-op, the CPU may read stale data, or the device may
miss CPU writes.

Implement the begin_cpu_access() and end_cpu_access() operations
for non-coherent buffers, mirroring the vb2 finish and prepare
operations. Coherent buffers don't need any cache maintenance and
are left unchanged.

Fixes: de27891f675e ("media: videobuf2: handle non-contiguous DMA allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/common/videobuf2/videobuf2-dma-contig.c    | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/media/common/videobuf2/videobuf2-dma-contig.c b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
index d4f5e06ee04f..ceb3e6d24475 100644
--- a/drivers/media/common/videobuf2/videobuf2-dma-contig.c
+++ b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
@@ -428,6 +428,16 @@ static int
 vb2_dc_dmabuf_ops_begin_cpu_access(struct dma_buf *dbuf,
 				   enum dma_data_direction direction)
 {
+	struct vb2_dc_buf *buf = dbuf->priv;
+
+	if (!buf->non_coherent_mem)
+		return 0;
+
+	if (buf->vaddr)
+		invalidate_kernel_vmap_range(buf->vaddr, buf->size);
+
+	dma_sync_sgtable_for_cpu(buf->dev, buf->dma_sgt, buf->dma_dir);
+
 	return 0;
 }
 
@@ -435,6 +445,16 @@ static int
 vb2_dc_dmabuf_ops_end_cpu_access(struct dma_buf *dbuf,
 				 enum dma_data_direction direction)
 {
+	struct vb2_dc_buf *buf = dbuf->priv;
+
+	if (!buf->non_coherent_mem)
+		return 0;
+
+	if (buf->vaddr)
+		flush_kernel_vmap_range(buf->vaddr, buf->size);
+
+	dma_sync_sgtable_for_device(buf->dev, buf->dma_sgt, buf->dma_dir);
+
 	return 0;
 }
 

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261214-non-coherent-fix-8ee59488b2f4

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

