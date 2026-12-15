Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343884;
	b=BHvv75EbJ3Dl+Kd2d7+KqNXsLLpSRFqcEPbFz+yGREt6vCxmP1jW61oAQDuq83TMEPxs
	 os9LUDwUrxyITKDZ923tc1MtKCZ/bbftEQf/2GXFAhB76/jtKlsZQZwc5Ye01HjxvZOHX
	 f7mNyupui6B2SYVccxVUetdWS2Y4ksj1myhtXY5IqB7a3wSbWOpTn56e/5GJk69XEgL+R
	 WQ4pX7+NIu2ZimO5VDj/TwZ5aqm3H9dnGzDAbjpSIDNaEwrFDmdokaPkyigU8SDMc2GMd
	 YXDAY8zQXHycLjDD2sHbARTZaxqPa4HE8v9hjcJw38WuQYhOi527V07/88Za9EMe2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=hYLAhxofmKqXA2SQjmnQspTh03lucDRj8nH9o+MvHuQ=;
	b=1C+I2szyErIwW96GNLlOXdmBg8NTHYQ6mPmpxaXNFcy9fsL+4RpuRnCn9W36lGzDKxXg
	 fKEon+1PVDWDo7BqEr8umHkcm4KIIyjRJlGWyQodeu44U6iPkLqmvoOQ4MW2MiMypwnrF
	 Z1cD1kZ8WLZDjmohcL66dfzV6NvCNfvEq3AHb9qjzWtHtTyvBkbn8DHwKwCFD6DAnwqgY
	 hbvfnPujyqeN+/aRRgKawHCOvDVcqSLboBmFNpOpsvb5RTskz3xptm54SjXiwly9AU2q0
	 ahJYvgwNQj2PJphp82gFJouqg0FidY1OAwxWulDYpCC+avdqvoIQvY11ELJuXbTc+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=nsJLq6ro;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BF3606A31D;
	Tue, 15 Dec 2026 14:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=nsJLq6ro
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BFCwZoh716864;
	Tue, 15 Dec 2026 14:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=h
	YLAhxofmKqXA2SQjmnQspTh03lucDRj8nH9o+MvHuQ=; b=nsJLq6rogBCEwc47u
	z53QZP4YrwS6WSGDLgvLMC87RyVD9b2Zdm+byv2CfDiRIqTC7AerQ/DPffzF5fxq
	6+Ps5jLKnTQZXxrpz/KZyMgQ7eT2gd8TlU8fcoh24ofFmmiWZr5gy7LGIdkhPtHx
	dYjhuIhxgHmcdgSEyfnvwB/LS1Vv3o7iqfc/hvfLp8NS1csmQrWMbyRFOdhEN5sF
	zAB2Kp/2L+NcFYwXg4Egvh/dFx+kYh1r6DOkAzozF+y1RAjgOO/ZZG7U6VMuaBDS
	oGkEn8Ag7gU1ojbWr9xsENEZuMgLq6RiyusSRJP7m3g80S+qWb9V9xZaSCa5l+S8
	uNIjA==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwjf50-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 15 Dec 2026 14:11:09 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 14:11:06 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 19:40:38 +0530
Subject: [PATCH v4 3/3] drm/imagination: Relax padding field expectation
 for GPU info query IOCTL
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
Message-ID: <20261215-output_only_ioctl-v4-3-e66fa74df5d0@imgtec.com>
References: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        Brajesh Gupta
	<brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=768;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=8KxcL6ufZwgFm+vzOsJJ4TkqaM+KEibF8qFkAXOSLPM=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUpueKAUKZR8EzaipK2lxUnWzrlmqhNAIPFT/
 Va/7g6qRRSJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFKbgAKCRDQJndZfgLx
 cDZNEACfQyLEgriFG3FvLQnmKiCDMesD21jEPIlR0XwkwbDuDS1I7CoowvAcYjdNyZ65z/y7TpN
 +NXiXJAXOQqKoQz9DM2iwI/iFFrcRHm9OzESvjhtCbg9VaRqgGF6z+H49U2hA7K9zNJS4mU2I4y
 pDjZ3hdWOavUUb3PaJIocTIlBZG7ZD5Jg9Bf7mEmqI+avX/hptMNb+UiljI/BipKb0jPNXC4ti1
 y6bC2u7vqqSD0r9w3O1j+hmIei8C6Vqtb6KMkK1SWCsAESF7CazZJpgzNV+k0cQ4VtihugdkU+S
 VWLvY5mtOZGrJi1fjhm3xGIx+T57TzTzycRXMJvkYnofjwmwiV9c1iA6pykYluy6wpYQS/41WRQ
 PDyk9XVT8w27UalNZDMMebk/BHVKuvcWn0pgsFTF6j3ldGA0m1hUW1X3pgTXIFMcTu6vfZ9q2Qz
 j+KBXifH3W48rP72AlA7IdUnT8xBTWp4RWRCKzGQukMPKw4xSLzyF0sTX9QNqq+ge6+r/y6tvSP
 7CoUuIP4Qly9YxugXfI5ezfH0nKQapJYpmK7VNoIpqt1VGHl7Ll3xk56sFiNeWzPH2PFEuSKjrx
 HTKafe9i+aRP1AtiEuKIhK0WnEmAky6EglWnxVK8eTQG7AmX5kdmyaQuWrQDETF3z+CpyLXHIgS
 wEMgiyXfB3gZVIQ==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b214a7d cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=v8baZ3WQn9LyLK2oJEsA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: Q47UnlAiOvnlQL92AJrbV8B1Cr43hixo
X-Proofpoint-GUID: Q47UnlAiOvnlQL92AJrbV8B1Cr43hixo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX/idfjzNq4KCH
 Kp2DPO40Z4aaA9SHMa4NMggup6xq7gEUJEiTc62NrX2SsZ/KRco/Qk2TdJD8O4Arhs8leEEVLfN
 4RxelJmq0FKdDqER36yajZYMb7/VIeqVlTJGP9be2DWwRUnifqI4EhwjP/qPeU1zAvBS0vvlXH0
 XHefjJG3huGljjLyh412p9a/DYTh324vFj07+LSKHyerMhMXKJcFXMN2o5rKzqHcZpicQZB/WzY
 f5As+W+TGFhoq1wvF7giH6L/oWvkoViTpO24CFDuGDhdOP9MK4FpS0sSx2ws0TjuQh4dmpqpfWo
 sjaWyhoITpj2+i8Y2f6yt5YfAPVN4uzZYG/QJ2X4ZFzT5BHQUksAWYJe4te6SDHePni0bcAVlrv
 lTppmGK72SoszguanZsVrr1Aim7hMO2AqeFWMKkEyRqD4v+xlC0mDC5VBvvs0J+HcScSaacSnHc
 h2ccUsy/dQYvdpXELIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX8ou9mUrlAmT4
 EvKXlv6FTGZH/D3PyY2NnwQc8brjqYgqSsSrkc26djnf7ksNNUkoEIlSeTVKu/tr5vfeQEIylTV
 GLhDrofPkopW/ussbqVLEieNLIo7rXI=

Update the expectation on padding field for the GPU info query IOCTL
to match it with output only DEV_QUERY IOCTL.

Fixes: 1088d89e5515 ("drm/imagination/uapi: Add PowerVR driver UAPI")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 include/uapi/drm/pvr_drm.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/drm/pvr_drm.h b/include/uapi/drm/pvr_drm.h
index e6e856282630..69c44bce18e5 100644
--- a/include/uapi/drm/pvr_drm.h
+++ b/include/uapi/drm/pvr_drm.h
@@ -141,7 +141,7 @@ struct drm_pvr_dev_query_gpu_info {
 	 */
 	__u32 num_phantoms;
 
-	/** @_padding_c: Reserved. This field must be zeroed. */
+	/** @_padding_c: Reserved. Will be zero on return. */
 	__u32 _padding_c;
 };
 

-- 
2.43.0

