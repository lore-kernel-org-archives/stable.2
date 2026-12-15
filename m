Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338194;
	b=knIwLhJ+LYmwrVQzF6+8ebYpKDWOYuUMYEubY2gSoidB1XQIZC/ue6WoOOuSymsqd83y
	 U4vaiXEgX6zr3pnR+pAwvlAikFpGzke2/Bj6M4IGkAKLXLY7haOu4IRLBbrVmtVhXYYms
	 100DdsZN0aLgLsFcgLFUI0/qRZSL7KbyFFbhVVcdjPXOxdMi9AbAYaQ7ab5QUE+rqZjrI
	 2/NKZlOmWf3GmN91IKXANwnfDS9ePvJx4H0hqe0HJK9Ae44DyY9hYDVYDgcNpDxjD17sF
	 Igec9XL8I4R/+zSeFau47n809AR6TjVKdoB6CfcFHDReLVp7fq0jIYN1ZeY6OOPymBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=XgjUzQNGtJLozmZHRGa9RvjUp6lpteT8yBS/6UDYyRA=;
	b=Wx+KvkD6x5lNB6KPAxo8Mk3U2gE6Q+aMJFT0ZJih0BE3hwy6xbdZbl/XpVqlG2A2GfUi
	 qvos6J2JUja+6w1DdoO1RQjTU+jQmkRqgn0JrOooXL1SFza5S4uR09kGy+MYx1YhBQDaX
	 M+7jiaa5C9xUjGxrEoqNqmsQf3AFfD0bAwnwfdlt2TLWTK2JveVtkAECyYVFFCxCfuFSr
	 zYbPoBnpqTwVsjhluc1h6JRxznnbvmm6BjT2werPp1KFyG6M8xJ41pXwr+JKjTRu2h4Mm
	 5Ljf9YQrBLy3DVJ0Ga18ajn9Zn3kfXjcUeWBvCl2H4ajIHnywvBzQCEkawyFWuQeC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=AC9pBG8S;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF210606A31F;
	Tue, 15 Dec 2026 12:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF210606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=AC9pBG8S
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BF5duwG036409;
	Tue, 15 Dec 2026 12:36:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=X
	gjUzQNGtJLozmZHRGa9RvjUp6lpteT8yBS/6UDYyRA=; b=AC9pBG8SVkIQWk8XD
	Mn4uHjef5OP570d5qm0VJq/HU1p2uQt0gfA4Ew95XJCJxM4v8FJB9AG7pMBdayQS
	NSPzF+Jy1O2p1gmSjYRCWkOlaWkr78Bg9PJXd3DC/reNUMqrImikwjtG2w2ZZGcF
	uT6CoUX1T4r59AHaiwQHlkrniKsV1NfvupSQ0wFrSZireuSxWtuY9OJEgr4fgoBy
	3XnxTBWc5fML0BAkSCQ8O1ZJlzzb1SmpUc/6NtwRKStbgZyJr+TUyfJhnw4h4mxN
	MsAmpmJIq0KFFrfBvmH/2jgApuM025HltMFtpY+ympVvTNy5dUH5EqrnTwIekous
	jQD/Q==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80anj2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 15 Dec 2026 12:36:17 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 12:36:14 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 18:05:37 +0530
Subject: [PATCH v2 3/3] drm/imagination: Relax padding field expectation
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
Message-ID: <20261215-output_only_ioctl-v2-3-90b6a90e4b7b@imgtec.com>
References: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=779;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=ZzgVPx3y22dRhRihjOCtZ25aNr1y4CXur6JECF8IFqw=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrITQ0aSfZNoVMULGcYrBttwrZtR20DUNCWZucg
 YVyccKPegmJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayE0NAAKCRDQJndZfgLx
 cIJ5D/0bEL2IZ7LPO2J33VzLOH6xlZI7H8WDURh6YKHqyG5y9uU7GqknaRQuJiqBmVBB3CsWzYW
 CObk4ZbynAUn6SMsddIgsSImTnyaao6547u9F3Rz/BJsErm4W/Lx5/ZPMYPkFeICvfB6m/5a4wu
 t+FBaF7xFhnZ01xA3xXDcItL4W4+54g7JC6JM24fxsbRb++4rKqU96tfMJ6IuT1GihvHSjalNOy
 5YSJZaMOBrTqfqslN8RdvdvV439L1Y2H42i4Y4GdRw2YxXCSxOTXD3xIcVlSVGpazAOHFQgduob
 MFLyTipet7EkswwNtszdecKkJpu8qgUZthZavVnaN7AkqhSa5AUqAZgRevVIciSTO8fyuHYSHUW
 v/XdbXn7QSKjklLUa8dzOqnlwn9e+qNMuFO22Ve1eYkZTFsTKFs67fhuYRsf6AMlH6qMZbOfM8z
 zntkNIQeXVHqnNa7gcMqg2L5Ziq0EEhpNOUcb6OdcfOBMOZGxNTJF6jkBEGEQ3OiDNp4dCZt36U
 ef5xwwfEJs9M9QKi+TM2Pn9dxKXHzAnHeSD5g4/4nkXLtuV6QlHKGybtamUIupa7KxPTgYtzFyz
 Gm+YXuZ1HrgybN9QBDB5GpvdkAGAFz1AlapzhPKR2ueDnta11gO1ufV7d3rwvsuVNJ+BMk7GclT
 zszncThftW/zIPw==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b213442 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=b8V_V5aJ3SLQabpvMZMA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: dSu7G-8eAnXbPkqmdR8z2NWmu-LrVnpJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfXxuhRSFg1i5SH
 r+flnePZeKGs00jYtrh1wNq6mFlFQPBoW43nf/tmosC93jccULmlMXn+70ve8YU9fMcQdt/6fFm
 DOK98THREZuSTrD/gKR+AgwcbmWc1vFcGo8AMTny/XR1NVlqTKN2gVZXITHR864k5JjsOk2Lhcf
 yOiDQ3221UJan38AjZ54ya78gMEqFnlSxUy7xll5+yC/oFyjYEOxE97bdPjONIfyMA6EDJhaR+W
 /SBF7c+NzseKPagIfa2NfVFtnYHXI/vi+OvDx14WKoPMAKEaYz6b56j44AJ0jlLZGW+Cmiue1iy
 +dRzO5Muo/XckjXB1b8IaRRSPDWCflJN7u9ISyA/d07QYexuJ/DXEXZhlCAaYxYcMTTpT56uhgh
 ogPlp0uZYpd77n+LAF4xXUjvnngBWDA7mdfGzAZWAJ90B3YIUNqvXzjHtnhFZ3p4W+1c6s/SjpT
 FcE/I4VrLt7dckBWjXg==
X-Proofpoint-ORIG-GUID: dSu7G-8eAnXbPkqmdR8z2NWmu-LrVnpJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfXyHXzlKU+Et34
 RLFNrDtG7P/uhYB45ExNTbkvDG8sJGmgkY0diVfm9w1p1rgOfrML0NY5Gafxos55z4ICbOEL3Wl
 vhP9iPmySD+GrJfwEIEu/SEMEMG+Amk=

Update the expectation on padding field for the GPU info query IOCTL
to match it with output only DEV_QUERY IOCTL.

Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware loading")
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

