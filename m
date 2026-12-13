Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172918;
	b=w5xS4N1dcOn9z5mWYb9Bb6gXSAuuCVEqtcJCdsBr95M6JYdyZu2Lty3T2d8jKcuCuZQD
	 ttJ+pTMgF1LNykGzKal3c9hGiuxjrH9GSUNuwnpJAmfhTFaf5t0/i3RhK8GH98k6DRVSF
	 VvBpyutr8e5X5MzxKgaBYHmCEWhf6mZEtWR0/h6M8BH4Nt5w33mxgn98hcnJOCUjEjeiL
	 JbI88GavWOHYla9V8AL7r3CiEq4Q9ukJ5l0ETDxdctdy+qFAW2cIAIJ7laaxRn/do8Q8Y
	 7Jh8lRRjnzV+JHZRQdh0BggXWfKVF4YB+iPF07AKO9lFFV3TrhQce9dARHf6mI0pfQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
	b=SR/IeBb5wzOGWve3xceNg+6Ys/BP2Hd9RYXVq8QDM8C0wPkQF1bUfI1SHRnEDSWTz7UH
	 GTr/kHXBIxR8Y42gRj0c7RNliW9svqW39oN18AkHOarpdXzYDGi8z7ZqKWm9IyKD/IrQF
	 ADuGiTfjZEbFR3cxq/3e7bpMv3q6LTr7ulQjbvBvB4vw7twaPBVzqap4KRGrQAhyAM2x5
	 DsB+nyUJpqhlO0AhtIR+UnsreITpjvYctu+CVVwQe4IaAyF+qvSM8stCRHqSeBOSEJWkc
	 m/sitAqnxm3P13dJspJC/h4qv/MailQlrtex8T3RS43c2clBuf3NBwpa+FcwcdOLttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZNiIoHA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDiosxbc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B55B606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B55B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZNiIoHA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDiosxbc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD19Qb41847925
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:41:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=; b=kZNiIoHAB9dA8Q+s
	TTYZDjgbtj6kMPSEhg/5FtYUJOh2TPQ+DjJwbDRPREZ0hdjALuGAHQl7AtNYNjuv
	rqnwNTnjFEs9CoZlTbPiwOPEcgjkdtZ6H9EbHDrfP9UMIlcRt5BTA9/eqmF6lgZh
	diDmzJTHHmWnl+dIMFHz1iaeYUbgvUr1GVM0Uene/+3SeEQf5N4O4aW5cVRc4a1n
	GZ8vjioOOGZsmDy88zxruK8B/h/cpDAKwkiWFlmdPuXQTy8WIH129AH+EDNdrczm
	k9XEJ3UVFmAGaHJTkdPRUJ2WxzkNdRbK4LdIa3YWcGPH10Rc1uQ/X1sUNICdVf7S
	2B7lnQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvauxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:41:57 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so6008047eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172917; x=1797777717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
        b=TDiosxbc/L7zCy/VhYcK8LFjXpe0zFVuPh/Torz1RNwNkm2Ce5d92ql0oUA5ig4LtH
         ScysbTOLxXgpN7ST/DmrnOZ91txgxYuRqDbS5fTXjo7roLE57Iu8eUUL7vBE97N2oQ0o
         MXuQg76+Be9L/v7j5UtV8N8PcS5ok4DCFGW1xFUwDzecq58u+VIcbYWpSyjt4ufKaKU/
         AQ/WNKJGT0QwwMA3DV+ei9EUsfeLq4kie8q8LJE5ZX7kJIwe+4IUjiC7TCXf4FGpPjWt
         UmSoc4fQcjosrVo5lx0TXi5Eon+j7THU3XtxlizXJASGkEIN5AvSvSkQdEaGaWmBqkJu
         9PXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172917; x=1797777717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
        b=biudCM//6uVNufmKdGR1Kq0LX3IttEEDdPMTWlkJ4E70lxllWa+7qvTG0Hftqq527u
         b//zqegcXygqLKumHkSNPh9djoU5Ms2l+9pFC+U7OKJwdtNDVXlhj30lEIZjR4/mGLT7
         U7aB3eirTbC80UOOfiLcgMZIUoF3IPDFLbTxjYqn7r1D636Q7STvkiLhwnG0VBx/d9/Y
         lIWG6XnqokULjbKsbDxKW5qkptDwXyGMMzUUJVddg2L9YKHCcuNhy/vsWihRCBOmIM2M
         LYPlFVyPEhQglAzZy1hMYSQqQr8WUBnbVSWMzFJ/ja0Uq6AkmxeTWyeuFJQruXVuSG3g
         iyOA==
X-Forwarded-Encrypted: i=1; AL+hErExXaKO3BNmXqPzuwIaB4MZabOUuQoUf46XAtTxRpqpETmbPkUHdD1VsAuBLMGrXQEyopSS/ZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE28QsVnRQpGCw/3NP8xHPLtEEZ1kQZYX1bq4kUewt94CX/CogF
	Y6IbuwAnRiIcE33gaf3QttxnA/W9jTDwnn+fne4dLPSx8D2AJUNDQxsDKevHA9HCX2uH7t++lWo
	/wf08wmjPj7EGSV+jo/9585ObHeFfG/CTAZStaO887ZRT2NSMxGfN7qfJt5w=
X-Gm-Gg: AZFdTZdioYRry63RtEdUBNM5LalywB96uaOUxNaZLmFU7zTaKr0Lhtlc0dAeppxVThY
	76CmmGJZ2M+U4ZfD5TuNDbNm7CMf1mxSnNNe2Dp5Y6Y9YzvokU5SnHVtth7Pz98C3E8NHW5Vvy0
	SEFT/r5Hi7ifoIfk4Xr9K2Yorpys3jXx122shSs7juR2WkkeY7NSZ2n9iJ4p9x2++VJsfUmxlkL
	LB2qPdpgM7q/vl6HLjo38FJdYgehf67tS5qCjOQheP+3bebK+PQt3lHx/zGAXNKMUn645/ky41C
	bDC/K+j19+abPPUq9/Hs5EQOq6ooWmsJd5lQG52Tw+dpQ+1RLQGNearvXtKH+amLcle9M1dm03y
	PKIHCX3unDkfBDytGOJqAys6SQnE/YxPkNRJM3VaUuI+XQoNjD15hSYHp5xXvd9NocpCoqvd7ch
	15HJemq60wYeFs158P3yFCUPUIWHQLu9AGQo9DOKWxuZI=
X-Received: by 2002:a05:693c:3942:b0:389:c27a:e550 with SMTP id 5a478bee46e88-389fc968377mr4072177eec.25.1797172916690;
        Sun, 13 Dec 2026 06:41:56 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:389:c27a:e550 with SMTP id 5a478bee46e88-389fc968377mr4072147eec.25.1797172916096;
        Sun, 13 Dec 2026 06:41:56 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:41:55 -0800 (PST)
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
Subject: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across channel removal
Date: Sun, 13 Dec 2026 22:41:38 +0800
Message-ID: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX6e+ClJ/l2VbM
 FgSSjmQve+JMZKUlEwcjnJ9fKcCaFlGUhJWzQ76bgJFUPhNhFj155qSPN8kxrDtkU4F+SmuxLsa
 oHvy6i187O+9V5IcceUivY04rm6zfw8=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1eaeb5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=Xfhmjqaibvg-2en31TYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: A3QHYUzfnkKjdS01PvqD3nEpKoZdWPFW
X-Proofpoint-GUID: A3QHYUzfnkKjdS01PvqD3nEpKoZdWPFW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfXy7SSVEeOxDoV
 nMZGNXCKAT+M0OBvD4VIwyZvYuAralf4bl/2Hi21ngllMfWpLAYKQmfi2es4d5qbVSF75aMVluU
 6dAhitFB6vcwVuAsjOWSMNrHv2sQWwNsvtpyyO4zEI4UPXzeYyt1HJjL2DQX861dY8jt2LSFi/X
 4yn42sZSCwW9/iBbMqtLWw40O2awaqw3v4jvtiDokq92lqFSJltGqfiCsHLs/U75d9Y6RSiDZw4
 O62gzaeWM6U/Q6Y+p6BNlgCUp5XQxWH5pPfJ+OCGOtcNSbw0LNzItkwRMmuu9ExYLqmO5wvm0tR
 bkDwS/ZMRqxnmEJfiRSOhbqvsXyWpwfQF9Xot2SDMh4CACuyS/SsDwUP3p/16I1NR17+TrkcUdE
 ZJE0DmjGyEfDXKhfKbm5h9g0xT+tmhOzEdguDm5NRe2sRrJK6jXb30Ao8A2vW+I+Hfx5HKam+XY
 o4C5jxaawlaQHYmG1XQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130057

The memory of an exported dma-buf, of an invoke context and of the init,
map and mmap buffers of a fastrpc_user is allocated against a compute-cb
device. Userspace may release it only after the channel has been removed,
e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
devices right away. Once a device is deleted, iommu_deinit_device()
frees its IOMMU domain and clears its dma_iommu flag, so the later
dma_free_coherent() is handed a freed device:

  Unable to handle kernel paging request at virtual address 0000d4d5dddf6748
  ...
  CPU: 7 UID: 0 PID: 735 Comm: cdsprpcd ...
  pc : dma_free_attrs+0xbc/0xfc
  lr : dma_free_attrs+0x50/0xfc
  Call trace:
   dma_free_attrs+0xbc/0xfc (P)
   fastrpc_release+0x28/0x40 [fastrpc]
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   fput_close_sync+0x40/0x100
   __arm64_sys_close+0x38/0x7c

A reference on the device would not help, as the IOMMU domain goes away
at device_del() regardless, and the buffers can't be freed at channel
removal either, as userspace may still have them mapped.

Keep the compute-cb devices for as long as the module is loaded instead.
Create them without a parent, so that they don't hang off the rpmsg
device, reuse them on a later probe of the channel, and only invalidate
the sessions on removal. Destroy them at module exit, by which time the
exported dma-bufs and open fastrpc files, which pin the module, are all
gone. A device that failed DMA/IOMMU configuration is still destroyed
straight away, as nothing can have used it.

The issue is seen on Nord Ride by crashing a CDSP while cdsprpcd holds
a fastrpc dma-buf.

Loïc Minier found that it also fixes SoC resets on ADSP recovery on the
Glymur CRD with v7.4-rc6. fastrpc_rpmsg_remove() runs before the remote
processor is stopped, so destroying the compute-cb devices tears down
their IOMMU domains while the DSP may still be accessing them.

The change builds on the driver creating the compute-cb devices itself,
so it depends on "misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver", both queued for v7.5.

Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Cc: stable@vger.kernel.org
Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210
Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 77 ++++++++++++++++++++++++++++--------------
 1 file changed, 52 insertions(+), 25 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 0833dec76799..d7f069d7d42f 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2455,9 +2455,9 @@ static const struct file_operations fastrpc_fops = {
 	.compat_ioctl = fastrpc_device_ioctl,
 };
 
-static int fastrpc_cb_init(struct platform_device *pdev)
+static int fastrpc_cb_init(struct fastrpc_channel_ctx *cctx,
+			   struct platform_device *pdev)
 {
-	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_session_ctx *sess;
 	struct device *dev = &pdev->dev;
 	unsigned long flags;
@@ -2465,10 +2465,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	u32 sid = 0;
 	int rc;
 
-	cctx = dev_get_drvdata(dev->parent);
-	if (!cctx)
-		return -EINVAL;
-
 	if (of_property_read_u32(dev->of_node, "reg", &sid))
 		dev_info(dev, "FastRPC Session ID not specified in DT\n");
 
@@ -2498,10 +2494,8 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	return 0;
 }
 
-static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
+static void fastrpc_cb_sessions_invalidate(struct fastrpc_channel_ctx *cctx)
 {
-	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
-	struct device *rdev = &rpdev->dev;
 	unsigned long flags;
 	int i;
 
@@ -2509,12 +2503,21 @@ static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
 	for (i = 0; i < cctx->sesscount; i++)
 		cctx->session[i].valid = false;
 	spin_unlock_irqrestore(&cctx->lock, flags);
-
-	device_for_each_child_reverse(rdev, NULL, of_platform_device_destroy);
 }
 
+/*
+ * Buffers allocated against a CB device, e.g. an exported dma-buf or the
+ * init memory of a fastrpc_user, can outlive the channel that created the
+ * device: userspace may keep them across a remoteproc restart and only
+ * release them afterwards. Freeing them takes the device's IOMMU domain,
+ * which is torn down once the device is deleted, so a CB device is never
+ * destroyed along with its channel. It is created by the first probe of
+ * the channel, without a parent so that it doesn't hang off the rpmsg
+ * device, reused by every later probe and destroyed at module exit only.
+ */
 static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 {
+	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
 	struct device *rdev = &rpdev->dev;
 	struct platform_device *pdev;
 	struct device_node *np;
@@ -2524,10 +2527,16 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		if (!of_device_is_compatible(np, "qcom,fastrpc-compute-cb"))
 			continue;
 
-		pdev = of_platform_device_create(np, NULL, rdev);
+		pdev = of_find_device_by_node(np);
+		if (pdev) {
+			/* Still registered, so the reference isn't needed */
+			put_device(&pdev->dev);
+			goto init;
+		}
+
+		pdev = of_platform_device_create(np, NULL, NULL);
 		if (!pdev) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return -ENODEV;
 		}
 
@@ -2545,22 +2554,20 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		    !device_iommu_mapped(&pdev->dev))
 			err = -ENODEV;
 		if (err) {
+			of_platform_device_destroy(&pdev->dev, NULL);
 			if (err == -EPROBE_DEFER) {
 				of_node_put(np);
-				fastrpc_cb_devices_destroy(rpdev);
 				return err;
 			}
 
 			dev_err(rdev, "skipping %pOF: failed to configure DMA/IOMMU: %d\n",
 				np, err);
-			of_platform_device_destroy(&pdev->dev, NULL);
 			continue;
 		}
-
-		err = fastrpc_cb_init(pdev);
+init:
+		err = fastrpc_cb_init(cctx, pdev);
 		if (err) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return err;
 		}
 	}
@@ -2568,6 +2575,14 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 	return 0;
 }
 
+static int fastrpc_cb_device_destroy(struct device *dev, void *data)
+{
+	if (of_device_is_compatible(dev->of_node, "qcom,fastrpc-compute-cb"))
+		of_platform_device_destroy(dev, NULL);
+
+	return 0;
+}
+
 static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ctx *cctx,
 				   bool is_secured, const char *domain)
 {
@@ -2794,7 +2809,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		data->unsigned_support = false;
 		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
 		if (err)
-			goto err_depopulate;
+			goto err_notify;
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
@@ -2802,7 +2817,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, data, true, domain);
 		if (err)
-			goto err_depopulate;
+			goto err_notify;
 
 		err = fastrpc_device_register(rdev, data, false, domain);
 		if (err)
@@ -2810,7 +2825,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		break;
 	default:
 		err = -EINVAL;
-		goto err_depopulate;
+		goto err_notify;
 	}
 
 	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
@@ -2837,7 +2852,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (data->secure_fdevice)
 		misc_deregister(&data->secure_fdevice->miscdev);
 
-err_depopulate:
+err_notify:
 	/*
 	 * A registered device node may already have been opened, so a user
 	 * can hold a cctx reference. Drop only our reference instead of
@@ -2849,7 +2864,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&data->lock, flags);
 
-	of_platform_depopulate(rdev);
+	fastrpc_cb_sessions_invalidate(data);
 	fastrpc_channel_ctx_put(data);
 	return err;
 
@@ -2897,7 +2912,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
 	}
 
-	fastrpc_cb_devices_destroy(rpdev);
+	fastrpc_cb_sessions_invalidate(cctx);
 
 	fastrpc_channel_ctx_put(cctx);
 }
@@ -2984,7 +2999,19 @@ static struct rpmsg_driver fastrpc_driver = {
 	},
 };
 
-module_rpmsg_driver(fastrpc_driver);
+static int __init fastrpc_init(void)
+{
+	return register_rpmsg_driver(&fastrpc_driver);
+}
+module_init(fastrpc_init);
+
+static void __exit fastrpc_exit(void)
+{
+	unregister_rpmsg_driver(&fastrpc_driver);
+	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
+	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
+}
+module_exit(fastrpc_exit);
 
 MODULE_DESCRIPTION("Qualcomm FastRPC");
 MODULE_LICENSE("GPL v2");
-- 
2.43.0

