Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715096;
	b=keMNhvy8pK8aRESZC+0An3XvCsqMRMCBakFGuBWbuCQOVRQn/ZR5Yy3ZbYjAv92WZ6SP
	 pqv/Xr2S0Cb2+k37rQ/zPpjKmbpXZz5hqRXpKTiJ6/l1lCw2ng603OjGYQ9QKeXiD3WQK
	 hqWGXOIdQHv2CYUjFiQ2DuXD3584KD/HidiMzT9UbATxdIZbbIIBb9Cs+2Z7Zq6d4xteb
	 BmbI2ScjtKYziWrPpdBc5OYevqRsYEdfqV5cCPxGjbxbn+zv20cuB/UEUrL+Lhy29+cni
	 Ufco+BAm55Xol6VHf/QrmBhDzSR/hdh40R0d5AlxEAHoTW71HunI1UfiUBNwKbvcu5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=jjVRwWQ+BuQ83o4BJrZPjtmaTylR4Tsoy5iifm996PI=;
	b=1XjT6lRd7NQG/iaaSKy9VNN0WRBBZnRVLODSnyQnpYp4Z3ocKvCuTCgrQ+8Ttk4FhbIX
	 mux3Mk0ZtumomA3IMbtLcD/PXP3MJxW9V9DAwf36lV6yEd9Sj5TglrD+mMA0vNLuIYVTA
	 +d/Fo1IFsg6FkPYT9uDM7r5cYR9qBSYyVY0Nf847ayU8dp2HmDnRN1nZ69NfYJFW8Eo0B
	 25pVIgc2NI0jvBFgQ8FCNvs5LOMCKZ1N1nZvbk2RXXS7I5VczYScrFIwpK1XQDUlg+avX
	 qiqbX7DDka1x8wEaWN3bYXNGzSdm+JaeQTiIz+b0W/tqka3FYD0JoCq8YV0hI7j7umg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=xqmSpFwb;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4926F606A31D;
	Tue,  8 Dec 2026 07:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4926F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=xqmSpFwb
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B85vbdI2361078;
	Tue, 8 Dec 2026 07:31:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=jjVRwWQ+BuQ83o4BJrZPjtm
	aTylR4Tsoy5iifm996PI=; b=xqmSpFwbnqAewCbqEBHsJA28X/iqPEl5JvGaL3n
	qEu6YqoXd5vVmU2at0Qj8yvKzOKvIHqC3S44fatoY84vfxnR3bjfiOXKQMVMtSsz
	nB0M27MgNS/zOmE2y6JnvZSylsnzChQYVCvbJgK0yy54ZiKh2med16cO/0BSTnj0
	ERMFxAUA8Xw1ZQSUSqg8ASCPPE02I27c9eYkTrKecrGhpTYJM+0GwiOaaVFXymb6
	+yg73q36doDhqJw6spkhkga9mN9OYFacvRYTONkrmoJRf+pCipvPMIvr2IcoK2KQ
	4J3K4qKDwe01WSfyn9jtMpUT2d3jjaMmsPAm1zE3tjtPPPw==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff0ea8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 08 Dec 2026 07:31:15 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 07:31:12 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v3 0/2] drm/imagination: Zero padding field check for GPU
 info in dev_query IOCTL
Date: Tue, 8 Dec 2026 13:00:56 +0530
Message-ID: <20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIADCyF2sC/32Nyw6CMBBFf4V0bU0fPIor/8MYAsMINQLalkZC+
 HcLbjQxbiY5k3vPnYlFo9GSQzQTg15bPfQB5C4i0JZ9g1TXgYlgIuXh0Bp98RjRTIUewN2Ki35
 SpiAXeZnwNI5JaN4NhvdmPZ3fbMfqiuBW1ZpotXWDmbZZz9fc/wXPKacqkQBMqiyusqPuGoewh
 6Ej64QXnxL1WyIoo1mpMiWFBK7yL8myLC8uCnV/DgEAAA==
X-Change-ID: 20261202-dev_query_ioctl_fix-08c929a51644
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Frank Binns <frank.binns@imgtec.com>,
        "Matt
 Coster" <opensource@mtcoster.net>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        Brajesh Gupta
	<brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1015;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=YaYjhScA5p2Zhz9y2h4P+H9HjThi6GM5ikLO12GlXfM=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrF7I+nqR9iU+z5Z03pv72Sx0SAcBmY/mQ60nqP
 mWeXi+bqRWJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaxeyPgAKCRDQJndZfgLx
 cKWMEAC7AVre3UB9zPi3jDnTJNMZ7R9wY0of/5+ZNrueKsw0n/TqQ0809SyxbTDuUiTxUN2p1ps
 8+X4II2Gg9pMR6j3pYw4O6NOtEfg+WRVh47cMh056R1s4+M0IEJv1kUOA+IWBoY5qgX+pQe7COQ
 RcSC0MPt/H+BbxkVF2ixEDqD71a+yRDmHFqt6XhD5tlXIU68tpxfl3P8/xUNDeHjrz2uNTYwr5J
 +vb/wJ1ny6/2kZSFV6R/mOyp9VQEtLToIY8gLeu0jKGfVDeiCq4EhAPuC9btleVV3/V1XHFXIp8
 L946eM0gEkvcPpRKkMJXGuBb1QjNjuQzYWgjwKdKbCnSSuC7hfDn/LQQWEb6DMkc6QjGOI96GmI
 AQQ+tFaPdPbVjnrjaWsE/gp7oshGhpqW6f6+jgdqAQmn6xJcztSx76P8qLbXUiXgsC6X7aX12PI
 o48elF46AVM6g7c6s9IvfQ1gwut6MXJtzELxIasLr/Iuqs8mFg2bsDhxlX4WkTCkB6t1TRA1QCh
 sWu4NRUnirSQRyifTwp515l1j6SkUXpsDX7SIMpQDsG62UsewNWUNcD7V5CboVoGoxydCxwb+YA
 DxP/u58qhpb4a4lesl2rOQtRxK2DwnP0DR6cBiI0feltgHpbfnveQ16/HuJoq7MpKYzvbH9CZhO
 4Jqvlasvnm4f3zw==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b17b243 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=zKCsWUtxrBWCoqWNUSMA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX3ZuztOY9C5fv
 70gyBs2BoFkYp5irqLBRhqwTB5ryck+0inwxxiFSdHoIx+ulf3MDD9yaKkN2/hZmfdT5cAziypR
 bTf0z2HBepTYVi9UBkJl0uLCvzSWYsonIaPkt4ZkkmJ5bXzhjK7VE77ibmgGH1v6YMs0jjFYl84
 vHV8A6iO5phtFBrzwVU4UfYzAnWm2M0U/626c2xPkfPsUT15uV6QpDgId1ejQlYwiLrx0r9Dgis
 qwzbfmZhCxnSURA+6GoN9Q1MQlOoaZwiUJ2PgWTZinzGq0JVeJ6fqE51vv7twpodKCAg0ViB5Se
 isKsauDWXVw4nDhOJOFLQl9xhyEx/Fa9na6QxFcjxoiJIadwxCojz/q7ByaajBHY+lhCplAkMj/
 2BQue0QCof8j0xmD3oXrORSp2ZTeI36Cd5UXmAeN1KWdThAsRqZOK+kiiMECvI47FqQTORzk1Z0
 I3xj8beavecOQAp6C5Q==
X-Proofpoint-GUID: 5T1doPfeTP1-u87nh3aKCF_jmJ3K_Zwy
X-Proofpoint-ORIG-GUID: 5T1doPfeTP1-u87nh3aKCF_jmJ3K_Zwy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX6vAxZE4MEPWy
 C0qwsVE8QjH41tRLap1pIkhgg1sDNK4LkjR8hXZAmiP7evZMzSKbIRB1fIHNXH4VatCGSzxKn8m
 FQVh0ugzmnoNxiPNEwCRDmKHnfrDBbI=

Update GPU info type handling under dev_query IOCTL to enforce
zero padding field expectation.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Changes in v3:
- Fix wrong commit message for the commit added in v2.
- Link to v2: https://patch.msgid.link/20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com

Changes in v2:
- Resolved the issue raised by Sashiko related to GPU info input reading.
- Link to v1: https://patch.msgid.link/20261202-dev_query_ioctl_fix-v1-1-853cc03874b7@imgtec.com

---
Brajesh Gupta (2):
      drm/imagination: Read complete input struct for GPU info query
      drm/imagination: Add padding field check for GPU info query

 drivers/gpu/drm/imagination/pvr_drv.c | 6 ++++++
 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261202-dev_query_ioctl_fix-08c929a51644

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

