Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192071;
	b=BaHjPkN3rCQdxFYuthTcv7qA6pWh60TL9q4g8a3MXB0EvLn9OYsX/LvnsBYbNEk7ZAhk
	 bywGqhvz5na6Un7STyna8uqU4nCnJSHJnAVOaXbyICm5zvv33F1U4aDh6O1Sw0icL8JXr
	 kf6HN0Zcn54UT6C9cqlUlaz8603trCL+d6kJiiMrFBZlG3a/ywazo0BZ/lO6HKAgB2YOn
	 GdPJYJvG+c4QvMbSSisgqZOTYFzzlk+HWBkPuMqWdpplYpMXU7zl1vS0pdtGeZ9fgHVpt
	 1n9pfvPaTP5Q7C67VBhFxLJmsXRkHcKYHBkB0tck7NvUNcKyWhcNxqHz7MN9jAJwmIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=in2NGPRXztZG+RP8ZooLfqhRW1/k0yvvXisii7Yv0+g=;
	b=cC/7Gm8c3BAiwlM9r9S7mvndqJvTcPd3CiSKNhPvSH6x9M5tI2XUt+aRfzqd4h+uut60
	 g68IxRjPSXCcd4TyvOIw88U57PV6taZkD1+WkgL0JcF9Jfd1jEggtp8HKjJmPI630mT7r
	 9hdixREy9b2Cye0Ds2zw+8GMicyIdLZKy2nmNsVtuoUOeB7WiQgHBaiHNkAMDzEsxi+VI
	 EkfaXfRgVkovslwX5E74fngc1LFC4WdCVZZp4GAoplf3BXBJRZLFNJKEcBwCUWNQe+pxu
	 VQybMeslqe6GydptbrMQt+vLCzukbClq6Czd/ZhzNCApKjVsj8DGf1ASihnIzAdsfEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b="vMavr/Hh";
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5580A606A338;
	Wed,  2 Dec 2026 06:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5580A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=vMavr/Hh
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B25RBGb3291345;
	Wed, 2 Dec 2026 06:13:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=in2NGPRXztZG+RP8ZooLfqh
	RW1/k0yvvXisii7Yv0+g=; b=vMavr/HhOFJjUAyN4xP+Zzd7heyyMI91aDRX0h3
	k4c164JWU/TTq13g/bYW7JnoMB+BBlLTM1pKCWBO5iI5O7ZgHOfOGU2Qc5Zlvha2
	XFFAaCsuE6K0kKKlPGxsRgXjVQsAEr5kQIkYTQZUWlJduJTFwlVcvQqge5H8uAJb
	/Qb1SRckPdmn/tv6dABYIllYueJW7ogFidiOpE3m9wRXwNPrMW7SuD4I81VMx8kx
	9Bxa4SfpvSsdQXCyHeLEMGMzkypEClNRTYtHu9+ZeNg2Vfj8LMsfn6Mr5LiNVoZO
	VVjHrwaiRw/oXiGTH4inrV8b+OUe05A3zHP2wahthyGFyYQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utntg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 02 Dec 2026 06:13:52 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:13:48 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Wed, 2 Dec 2026 11:42:51 +0530
Subject: [PATCH] drm/imagination: Add padding field check for GPU info
 query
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
Message-ID: <20261202-dev_query_ioctl_fix-v1-1-853cc03874b7@imgtec.com>
X-B4-Tracking: v=1; b=H4sIAOK2D2sC/yWM3QpAQBBGX0VzbctuCK8ibazBSH52Ecm7G9x8d
 b465wKHltBB5l1gcSdH08ggfQ9MV44tCqqZQQUqljyixl0vG9pT02TWQTd0iCAxqUrLSMZhCGz
 OFvn+qnnxs9uqHs36puC+Hw6yzK53AAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=pIINtyI+HBeNkmlLJ2539560cmbMbw6sSZSOhNiycWk=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrD7ccx0ixg6gLkqxDGsPGD7MZ/pS3bsY7vRPfv
 icPhYxBfPqJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaw+3HAAKCRDQJndZfgLx
 cDnKD/4kSv+GLGZqbJOKUDWc7aGj+M6eLUPbrALlkQxig/vA4VAFsgwDbf5RUq/pgzk56K3J/dK
 MOdGKiNdey4QuEH35wJxxjUlbEo60RtNSY8CR2WUgT1pfzo+0ljFNCJiyN/OLi6VK0LVLn0SS78
 KYQ/EnHKf7vvPmiAlHVEhBQ2MkRZiOPytZkUDomXG/AOn/cnTwJFVqTrWgN0kRM8JaodW0LcWYs
 iu62zZGt1j6V0dZLnreJHUyUgB3YKdb35m9Jqo0cgEXrnDEHfNSDdX4mRydbxveTIk0YOiMIREu
 Qkwiw+Z4ADcN/LIpU3bDXzz9aAvVyr960bjiXcWVGhlSPxQRIVgbv7scmc3EF58i0s51ue9Dcsy
 7kNBS+44eCDnxHuAqFsCxxvAqM1mhcJFb91MEo+KULaNeBzHz568RC9cRY3ki+SO0Ddj054X+oO
 LVD9SxpP2u1fxxO1Bi5WbIj+gj/N+GV0FWbsxAc3xS4qXkO70iISxZ3g8Ost0Zc17Rnc3Z1/lHc
 sdk4d5x2Pjk3apvSZ7/cZ27qSi7bsarHg8cYr4ADXX39Q5Rjv6OpD4lJaxPlfdVvv/rIqOEXSTW
 kbE1+59nZwYChWx70e1J8DSL6L/6e69d6st18LNqClwTC4b1Zp5KZE7EqlPIep5KreVLMQKRZ51
 08G+DWzdUm/w5aw==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-ORIG-GUID: J-FdUhPJQPERJzZqq4Ta5u_bkXmqblQ5
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fb720 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=UomxNyvIUvY7Kk8kaWEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: J-FdUhPJQPERJzZqq4Ta5u_bkXmqblQ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX5ETD8IFeHjQj
 r+K8cZZ0zxnkm3q9VWy34RbsnmicdJp3tEW+bNvDjs8Dch4wGYVbSzenLjDfWwYTlVxyW/Xv5Xf
 jS9P4bAWKEJFM1F6fgfcGeBslA8fE4CFzjPyNNn+pjyjCKAJ5ZCk7SF4zxNXcUKRy2dAFJfmfaS
 h7cJa1uK26V7VFtYmsyxKTFLDWTH7vQL+JqtCzWSIqKgCKU+tZVwjKQnva2RC1A+EjeDbAgY5yE
 zcgY10ymCPu0TvVHGtjcYG3LOnSuUshOODlxuJhpqYb3VFX7ms+tEsED1ARkfrxS0/8biJ8hhGR
 9w+Gxh4YL0UkRUii2jGMT4JntgPMC9wugP99Q1d/PX0Y7LSHffrejUstAq19t30jJQKx245g21A
 HlbHixji9YuNtSdtFGklt+5XFKWwnF9N42VU8ZNmtErvK9sA2Ij94neYvt25Mosfuhh/z9yyywX
 kemIlpRMXUdClvcq7Dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXx8XzOgwVormX
 45JyEn/jAdpffs2EYvEdI3girYnJmGNXgQenK2nlJ3WixCBkPGIe/NV/UzhnNWTCyXH8ColPaU6
 XNZrRamaFD+sAwYWpPlW8/cA+yXb51A=

Update pvr_dev_query_gpu_info_get to check and handle the non zero
padding field.

Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware loading")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 2d522a8e46ad..566d5d373862 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -365,6 +365,12 @@ pvr_dev_query_gpu_info_get(struct pvr_device *pvr_dev,
 		return 0;
 	}
 
+	err = PVR_UOBJ_GET(gpu_info, args->size, args->pointer);
+	if (err < 0)
+		return err;
+	if (gpu_info._padding_c)
+		return -EINVAL;
+
 	gpu_info.gpu_id =
 		pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id);
 	gpu_info.num_phantoms = rogue_get_num_phantoms(pvr_dev);

---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261202-dev_query_ioctl_fix-08c929a51644

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

