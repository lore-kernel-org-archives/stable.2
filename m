Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329864;
	b=vzj502VhfwhErv8o1ARvOsG8Nr+MT77mRVuVm1wDqLYsJRbmNeEwEESxgSBMh8GAH7Io
	 qq6TZJ4CnNXa1sTaAD3opoTJgn/PKL/wXdO1w4kzvGKb18u1TqI8WfaAyUX05KZ2vabYd
	 DHIHESxUNAcTgPNkAGgood8IrciX0e2e+5mhooSFa20htC/lpBRpHAGLxqKLlotWdmsrF
	 I5lYATEs6k6u2hzqfppP/NnG00vQmKJ0YjAAVSLfnO66BM3LCD08SxsyTQB29ouwispBD
	 5LLilj9u2KoA0/Uu8CJRcK0+glpWYI9dp8D2qcxxwENQe0CvECbyw5c+2a0eK0+BY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=8EcPgY9cAZuV1aqgUFiFUtT1pUhkiOa16Lvbd1vrRvg=;
	b=ZsxWVta3f+I3BXc7lt9w6L8+twG/gFMHiAhIBYFHFSiD5R+vjVijzhC/mGe+uOm0Yw8R
	 qHPNU9be85LpGYtIp1UtZJoj4COxH8jhGm0n7XzAThk/UzG1jKJlLwA3vhaSx7iGHeO9X
	 hYCnxTg3CcnHX0pCzys7z2k9ix/QhKQO5DoLgw0FDjgznCeZDi8wMVUhE5vfdqEcUdCGK
	 9XQkt8SYbhQXRxObE6ZaJbsOLLhcLVbXAPqru8r6fLdZt1RPJlOknj6O8jXv1Rx9pU1gf
	 SpgWHAxVvDd+m+eysuBdERc3lfrBYglIXaA5Kaanl8RHaBCO11NdHaj7HklKd7oAnoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=wuaDGLae;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F040606A31D;
	Tue, 15 Dec 2026 10:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F040606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=wuaDGLae
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BF6gj0i151655;
	Tue, 15 Dec 2026 10:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=8
	EcPgY9cAZuV1aqgUFiFUtT1pUhkiOa16Lvbd1vrRvg=; b=wuaDGLaeBe3X1C+Eu
	+u52jtCxgRr90agEwkQl+GlS+3POkNescsqg9YVMgiIrp2MncxJ8DRGY13rs0Rn4
	tq9f2SVl6/yTgZUsRZhKBgLzOOVQwIiBROv0Z1sxmJTor+xuKkWD+eTJtiIYgzWC
	0kTMVVlQyBrNyU54W+035p4vnXgPg8qlOLaKyfXH93K7alGFYIK3XFmNfVs6KqJx
	hJKtToIGwcPvCdYU0g/MkVVXIVUKH/2x9YmnDv51P41GEIBOBplNR1IC3WgPw/Xt
	o7BEo0sxgbnY0eTMXWqCBVT8mJ6MD2c4B56c7oUeLYerJ79qs12k3EGaUwpRWoBo
	+0fig==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80aj9d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 15 Dec 2026 10:17:26 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 10:17:23 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 15:47:07 +0530
Subject: [PATCH 2/2] drm/imagination: Relax padding expectation for FW info
 query IOCTL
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
Message-ID: <20261215-output_only_ioctl-v1-2-dfcbee9db8cc@imgtec.com>
References: <20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2153;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=UvT5ojfSXit1auyKSFMmYh0H29RtgV/rP4gYX2p7zUY=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIROtbqp7u1HaNc6OML8YdpmhTGGjeVuGxCdSi
 dtuM66GJzWJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayETrQAKCRDQJndZfgLx
 cA9rEACAybERibC6Ohb/QwwD7WbKvkH9gR1e4UJywr9+sEnCmRUITxxAaz4eN9KiHsQjpLU60LG
 /Y75n6jbGeTfrrnnyLT7VYkivqbUAfcQmE4h7KUvOG/CX8+pSIkY7edr65bPqE95Uxo3OGazn6M
 MzfWx6GpmAjGopFRmZvKamwZ2+7DIebM+uDWPRPRWzP/Xc5QFfXYXDeYrY8ueGNZ5QhrxOhLWO9
 pb4Nzzy+GDSWgI0pleVaFOked/D2a4uDSU1q2NBfbZ6DVTfb8noMxm/D8Ungto0UaboLCm40guB
 KS1K6OkE3ZPa5HVPWycTTLdl1Pcx1/ji8tpFMgQg5YnKyQFHscpsGnwh0OoFKAeG/u25m4Jpd2s
 GucMvMOnlGPar4a1F/NdRNIqvDhYYcuqfOn20Zg46NiyWf4ympHWdwuZTbi0zhGB3Csh9VpF+80
 pJsQLxm8I0FpzkhWGpnHG+vlUFtuMG2rh5HumfOb/yb21sf8Nlat5CPWADuQ6fhmUCYIxp9ukQt
 f/H0OykChATc41K6IoEcYg8hMbIdRw/dRQHOBfeGLjL4uVwz5aEjyPbwchPbGk4Qq62df1moDr+
 uEZqRASYVBT3eIFbrpEinjZEJIEarjfHcGAdbl5wnS/VMY0CnTn3VWIuWhHLU4wDJBJk0dorufD
 ntNrWNI61ktDXYg==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b2113b7 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=rgd_OF89eNYr-Cz0qhwA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: 8Af0UroxeQRUeuBErqOhStCFXU7HCTLf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX9jZG1LLSbZzS
 IVyvPYJpdJPLbWkFwx205I3z6TpztEAhJDAMWhMnBDvoRwJcYsKabP8y7rpchrlo+jBMEMX6OqD
 N52TzIpSJx9swcNBFRTq7F17yW7YB2YFDC5Oh3JN4J14WReoZsVw2hHoFYecduN3dVKWLDx4T6v
 yJ+BvtNZ8gI2gG0+1J7E34FWdax7R9wrDbVOOkIEo7IJ2GBxjDNJ1a+Zcl5MusUTJBvcyCDXjcu
 oZkIqtWyPcJsl4wW9QlbBlXdid+BhlLc8UIFD6mKEMa84GCUa3gkWA0IpSWmERFhcJdMJVquLNe
 0zFWkOmPYHD7zNLyTURAYf7XjDiIWJmtUxUr+hGEv0BFSVDUY4TtP/KsVuiI92F3ircQzkRwDXD
 fvNy18gnNGhlNdnoMVabl72TcsSJSnCZNzJthzM/zrfCCs87DMbifSgd9Fi6jX35fwIJMYWYoaz
 7lurNXlX7CP4fBHFhKA==
X-Proofpoint-ORIG-GUID: 8Af0UroxeQRUeuBErqOhStCFXU7HCTLf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX7X51MDcW8/yY
 A32uM7JQ+SE4Bqtg0daIY44Smq54k+HrXgxwdTiLkzzv4GKs3dh5z0mVTPDjCcHRWMqD6apVDkG
 sfWBWIEWCOiIRBP+MyoyKX1q3tZVKEg=

Drop zero padding field check on input parameter for output only FW info
query IOCTL.

Fixes: de30740dccd8 ("drm/imagination: Support for querying Firmware information")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 drivers/gpu/drm/imagination/pvr_fw.c  | 6 ------
 include/uapi/drm/pvr_drm.h            | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.h b/drivers/gpu/drm/imagination/pvr_drv.h
index 31b86286d348..09eb77441e04 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.h
+++ b/drivers/gpu/drm/imagination/pvr_drv.h
@@ -69,7 +69,7 @@ int pvr_set_uobj_array(const struct drm_pvr_obj_array *out, u32 min_stride, u32
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_heap_info, heaps) \
 	PVR_UOBJ_DECL(struct drm_pvr_static_data_area, offset) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_static_data_areas, static_data_areas) \
-	PVR_UOBJ_DECL(struct drm_pvr_dev_query_fw_info, _padding_4) \
+	PVR_UOBJ_DECL(struct drm_pvr_dev_query_fw_info, minor_version) \
 	)
 
 /*
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index d620141b5df0..2516ba0d0ad7 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -1542,12 +1542,6 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
 		return 0;
 	}
 
-	err = PVR_UOBJ_GET(fw_info, args->size, args->pointer);
-	if (err < 0)
-		return err;
-	if (fw_info._padding_4)
-		return -EINVAL;
-
 	fw_info.major_version = pvr_dev->fw_version.major;
 	fw_info.minor_version = pvr_dev->fw_version.minor;
 
diff --git a/include/uapi/drm/pvr_drm.h b/include/uapi/drm/pvr_drm.h
index 9872dfbe3b0d..4e76902644b8 100644
--- a/include/uapi/drm/pvr_drm.h
+++ b/include/uapi/drm/pvr_drm.h
@@ -503,7 +503,7 @@ struct drm_pvr_dev_query_fw_info {
 	/** @minor_version: Minor version of the Firmware. */
 	__u16 minor_version;
 
-	/** @_padding_4: Reserved. This field must be zeroed. */
+	/** @_padding_4: Reserved. Will be zero on return. */
 	__u32 _padding_4;
 };
 

-- 
2.43.0

