Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329860;
	b=p4mhItGK0aBRMbX3Zb20J+3DCEcv4EhFCTM1i2NtnQ/5Lx8+hyXGl9cjCWIoN1rjpJBG
	 cyODHuM+m8/j2YsW2EmgTHdxTLvm2vZcIsinfmOSQKBv2QLt/cwah6fCiPJ6xvz90i5ZM
	 I8Gm4GEJwMAbYAIg5oa0roX6l1qrL9yl8o5sDbttICICzSmsP61+R11da79L0E7BBsU2E
	 xE74M98EScQ38C9MO9LpIWztGTVN5xCqu5PmPo4Yu0kE24KfrnW8giCi0A1AaCk+Obw8g
	 EFjuQ2QumYdr/xiuhfRToDa7khl8bpCHPR6rvfIJfwg0szbG8sBbxoxc3dFIIcZcszQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=ricEzVRisJEaJ58UJ3L1msKMhu0I7ZTS3HiVfNajTxU=;
	b=4F0QvJAxJEAQKBhslZSuIe+I81VXFyHHrTM3Po0+atFjlSua6O+fKemYLd8atT5cagv1
	 /v1t1CmtNoiGcoHtOVuBbmtNnxksUdpfBtVHrg7NSII7kK3aUJn1keOTAUpTJY1A+wW5B
	 qxXDSv7xIQgTcPuX8RHAC9uV8SL8iGERhHvwWpBpCSC56Ce8/I3BrptimuVTMds6FB/Pi
	 fKXZ6Ii7GEFuTWNZlZMniSyZRocsGZ38yOqMMIlg7QdO9clmXIU+qOEeiHk1bimHGUZWH
	 hEzGdNtTeEtOm6SSPmUE0CG8zihodTRrPhvvmj33WSkMkkQCyYxVbqR7LssNt1RqNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=XyW1BhjG;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B0E606A326;
	Tue, 15 Dec 2026 10:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B0E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=XyW1BhjG
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BF8TA7A348499;
	Tue, 15 Dec 2026 10:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=ricEzVRisJEaJ58UJ3L1msK
	Mhu0I7ZTS3HiVfNajTxU=; b=XyW1BhjGqwVbb8VDyb1tuBdORFsNkg36PNfeqf+
	YU1rvpvltgqU/HIpEnbgu0DYvy1DLeCo8jmQ1CTeZIiTX2NibPsWo0lbGbgbinid
	+IDnKPIzwhFb4ungvWoeHm34KBRmuSnZA7/OrAmnXV+PtNFKfxJzYcJ/3w3oaF9Y
	q8nk87In2YOYrquGEJFO3s978XYHp8fFVD40b4joq2C0c29D8zT7XSULPy0XjLdQ
	Usrdh7Xk85JdPcN9zK4OKNBZ1VynEL/JuRnOktt15E9l31VfbeeB6Cr5CJWVNmPh
	7z3l1VppJvx4uGpRlLlJwJOweVVx8vvtH1AYUS3E2xb5wig==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80aj9b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 15 Dec 2026 10:17:21 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 10:17:17 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH 0/2] drm/imagination: Relax padding field requirement for
 output only IOCTL
Date: Tue, 15 Dec 2026 15:47:05 +0530
Message-ID: <20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIAKETIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3fzSkoLSkvj8vJzK+Mz85JIc3eQkI8vEZMMUM4skUyWgvoKi1LT
 MCrCZ0bG1tQBtpRvsYwAAAA==
X-Change-ID: 20261215-output_only_ioctl-cb29ac1d68b5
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=962;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=8P9KOhP/7BA6cogt4J3YiVI86/jXUzt2eoX6gyrFsOs=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIROswkWCSDbzyuo/FP5FfosmaiYvNWxJcVJG/
 K0a2n/DIGeJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayETrAAKCRDQJndZfgLx
 cDNiEACcWbQxnmv9ZxmVklM592x9EyN8tbFtk4k12R5l3VmF/p//0X0Ler5/FchYsGBk57Tz7Vg
 RleHf+0FhKrzip44vsrIdPpsOaOUcjhRF4iI2krNXLHbeE2kyewgl2N2AwBFMx9/fH8+IDtNk+C
 ivYHX6xFkeCvBZVTL8fDpLzDm2sHKSIvCxG0VCPEEui/bV4+smL3IdpXl2OkRj1rBUNg9KK+zLa
 a+ORBS4KJqpyB1OYq4qu4JCbY+xnelDZl3vy0nDmrvdl8iFr0h3zYy+L0d5YnPP+yGsUFY5AFJz
 4wtp1liu/07hydfyf5oe37SC+jhIC7hDvf+lywvdJu8oCyctd2qU51GugsohMnFGwGG8kXf+8do
 QlyWFidLC62ixx/wCxSjdiwxvw3NXckj0AQuy9Cj8XvH3e7byRWPizmg912CQcMw7okNETF+d3R
 RDYRJpczRSEf+kKEo+dURX/ypd6Zg3JXC9ZY+G+WgiYCeuFyQIc/nj5IHwq1vYZWZYhZp+F+ybd
 kGUefnPJPBwsmDNUZqGEQF5tBkuhgLr7gZp8cqWo0vv38Lshq6MwSXfzCcgoI8aVP/qWLp1UcWL
 il7QLkpibcxb3fGrvcHbJZmfIjYmwa7FExpwDL2/nmMWSONCqHl8fcU+D2aN1eKhExB1FNE2CCC
 Gl9w7E5ZK3LhCjg==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b2113b1 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=VwQbUJbxAAAA:8 a=r_1tXGB3AAAA:8 a=THlvDosI4x8bb12dancA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: ZMEBJqULD0XAOyTjk-EqBNBfqyeaCTFY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX36Pcz5AhO8A7
 rsqNKF6Sj5Z3aMYLEtosvY2LFvy40no0Dbvg/vTIhSW1GjW7JLPO+xJ35YneDEPmpHv4F05kgYP
 u8y35+xXmL5Ch/ZbSLxMwyVWg4j0JBBgPSYcg1iopzi56gTd6EjMAF++wZfL9v1WEeL4Ux8nTTk
 ojnHiCtZpgu3hn/WQJHWh/ha1LOuEl2NHhYL6aEu1SnweGqXCGV5w4K6BcM7yltn177tluDtj0k
 pcTMpyocnO89csGN4JaX6sFbOGi3xIsgR19koquEghxQodiEi5I+f/TnuF4cJb7kHraVjPnRkYC
 XGHTtpl+OjyHFgUy+j9D3sONwRvnHRoaDfKbWh+LSkRiV/2x2kJ/vN4wqSdAotAKKP+s3ZwVHJ3
 gXZzIc5wGwvICN7gF3f7eOxItvJaGyI3etyEc2sSwSJHgzVk3SaAbbjPc53mEGwycoOqQya4LTv
 seG8E4bVw3jfBWw5U4g==
X-Proofpoint-ORIG-GUID: ZMEBJqULD0XAOyTjk-EqBNBfqyeaCTFY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX9uc7MaOJtXOz
 ejqUYiXMi/I/Wwd3wlKRW/saVZvMgTuNRvIYmx/FC/r7Sfzwbw8s0mI3g0NLMxZVUYQcrFyzfm/
 lbVBRCzm4ZTfiVHMPsi5CYMCYrWORgs=

Update zero-initialized padding field requirement on input params for
output only IOCTLs.`

FW info query is not included in any released kernel yet.

Reference to an earlier attempt to enfore zero padding field
requirement for all cases is in
https://lore.kernel.org/dri-devel/20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com/.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Brajesh Gupta (2):
      drm/imagination: Relax zero-padding requirements for output-only IOCTL
      drm/imagination: Relax padding expectation for FW info query IOCTL

 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 drivers/gpu/drm/imagination/pvr_fw.c  | 6 ------
 include/uapi/drm/pvr_drm.h            | 6 +++---
 3 files changed, 4 insertions(+), 10 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261215-output_only_ioctl-cb29ac1d68b5

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

