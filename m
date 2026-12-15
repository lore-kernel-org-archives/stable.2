Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341591;
	b=FKmPHaT3Be3xWba4V+hjFc0otWq4XLWCNoo32SLtVEm+NWxHvcA8o/gfoGa/X2x6ioQT
	 XMbbhRrkekhqrmWtguJ5ivd6r+OcysRAuYfCjXIdAGx6ck+nB7HihI2v6xxRGevzR+w20
	 7V/jW1X5eI4UJPMNVz9myWsL6vOI12XFFbNZqgm4SXtOErPbzQ9LiP6flThd3PVLe31l5
	 BeVoqVxLRalt7//o/QXjw57ecE8ci0ZYdNPwLvojJqF/Ova69Ac+McpdTEoqQaEHBwi76
	 F9hLmMsgFD7NIUxezCvkJitvkxdr7TUayCYgycw4OhKVSCGlI3BLIMSmAES+0VFpZPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=8V1uxiqQTKYYUBjz15jTT2zhVzb9YdXDrub1h2AZoM4=;
	b=MdbMihb9CzjFvPcXjHEfHzig1t6aOuCuvMShDB5lM916bheWtDjqGLhCixD6CQvhfM2V
	 Oybt/FhdsFNEkbXHnOEJlM/ZVNakn/oGMeBkCSs/8cZXfdENqWVy/laLa49cVDoPcYJse
	 RqCwn3q0GdoBV8O44K3fMYvTbWPFyv8l/S03lmhhk7CbAhxyZ/hnxF1Ayn/Wopy6pjzck
	 eMHJYEjXx8411Ao/XcfqymgL3KVsy3AEV9ydQHPJLgGQufwc/+Cuk6l1c6CDwFPyRq45P
	 CixYQUQhR4EDi+2KKVxJXCNDWvNx3ZEkQbuBeKjaamOO530+j8jbXgPtuhymYc56b8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Ac2St5Rq;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6712606A322;
	Tue, 15 Dec 2026 13:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6712606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Ac2St5Rq
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BF7j9fp266977;
	Tue, 15 Dec 2026 13:32:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=8V1uxiqQTKYYUBjz15jTT2z
	hVzb9YdXDrub1h2AZoM4=; b=Ac2St5RqV/FeMK4ka6IivHdZQ6YLhOyg3b5eMKw
	vVyA6qyf8lwyCPF/vJwnuKnWmtepq/ihJQwJwpjXBRC7JC9/Ma4ghpTqtKqxgXkS
	dlb55ha64SAPdYUA+zK3/DcfXV6G/voTsZ0AZ/+0OLW88qX5TgbXe51RXHxjKr2s
	ou1QtpaALDrNlDi5rlkqWr8ECRQrBqmPzvXyFvNdjNHK7XUKAMOu53zjvF9lbVMa
	whvzUidfBr/gl+43w8IivQPfVJNfL/fNOZWbFPa8fvcfugw4AshkgKo78snifFnJ
	ppawd1n6rtpeY3II1dQEOKEpbaY8PO3KQZ47V8VCM1RGX9w==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80apr4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 15 Dec 2026 13:32:50 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 13:32:46 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v3 0/3] drm/imagination: Relax padding requirement for
 output only DEV_QUERY IOCTL
Date: Tue, 15 Dec 2026 19:02:32 +0530
Message-ID: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIAHBBIWsC/4XNQQ6DIBCF4asY1qUBWq101Xs0jZFhVBIVA0hqj
 HcvuuumXf4vmW9W4tEZ9OSercRhNN7YMcXllBHo6rFFanRqIpgouOA5tXOY5lDZsV8qYyH0FJS
 QNXBdlCon6W5y2Jj3YT5fqTvjg3XL8SLyff2lRU4Z1Q0oRKlVCfAwQxsQzmAHsnNR/CVEIiRTR
 S0ZXtVNfRHbtn0AH4u5IvYAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1767;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=rjY4Y+lwiTqcb/faS9Il/qQy7SOzAgAaDYDm4zeUbX0=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUF8kDJHSWgcdgL0fXd9uNbuRMAZcsTVoXhw2
 B6u7Wx4DI2JAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFBfAAKCRDQJndZfgLx
 cJ1eEADUK6OXrGyA03abEDOzCzvtrS/xeg64OSt9elgfVif+lBEhc/A0ik8pC+nAfW2i7AfqrPN
 FD4XTrGsFyIdp2OD9EU+6C+kNw6qcx/5+5oRwDUvf7B89RTNGnwydOHbM4j/gOHjfLpi8t/BFiV
 aNCg63m6jGdn+T18Nikpkk1C2SJF7fwn3dPeZXDMVZ8Y6I+AiakjyMCE6aWXQccuylhS/NBWLNT
 LSa6nZvZNws/6IH989GkRELiORp+4eOFy+L2To3EDm2+u35B3u07gdPPPLwY6T3iRDNeYnS3rPc
 KhKqxFDd8zp+gwfAOqr/qfxWmxWa/C9Gme4KDI115STK1htH2kqeOAN42XOv/LK2Q5O0Xm+0qBy
 ru1sYquLTewTCQOKRJjRNb39PBYSJMeG589lYWmggDEBbCIPjEHmrqGC6gpXYmebHq6UajV2iuc
 c8b6d/rnhOGt/UfcIXO8rKDhm6Oq8WU+1QBGKPbol20vm4uW0p9Mgsp7T9FsquohLmFljnZv6ms
 T/Riwlyncq6CnHNndbtl6udaqXQFqAGnE0GXF/UrlyKj2tERacF5gzMZUQa1bqSIjMd2iiP7uKe
 K8ohz19eEmdaIGu9M7UgwJSQCMbi8S6SfUYTPOXueTjp9Hpx77Bq2bH1uqWFLlPQDPvlKthfwa6
 Ct4acpfIYUChZaA==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b214182 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=VwQbUJbxAAAA:8 a=r_1tXGB3AAAA:8 a=bC-a23v3AAAA:8 a=CQj461ePjVDZif4WjUgA:9
 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 5TAm-ZFffh3bCoOZ4k1wQ3JKB4mbXLIR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX8+PTwSM/1PRZ
 3INXMn7wImmE+Jsgsh0TY6IHHhDaRKPjrI/MWsPfj2SLEA414s5iDBQ6OqgBZGTKdtghGaE1iSY
 bEmudyYb3PdHILgKur5ZlGJQn8P+EKYf5tRIHfZKmVcqtRLTwF7o/qUzt4lLOzbyQA7z2xUiNfE
 weqUC/lAv+DO1JqK66AoanvGhxrYZiF6W2vlUhiOU0PzCpuJfr2pCC19u3iPTQX3vFRDwOLjApo
 5Cxj2/b/a98uqULztgfcuoyU8n2UQD1T0YeWEA8hjA+aZw6O70fjpIEXFQKOdBe+HR9FRC/2uO6
 FaFqqXKrIGNvJtgWy9egjQigBG//XT7xa6vhJqASeW381tdPg+jDkB41SmwFUKoSBNLkCXvIDZS
 NV0ASS4jHMlV0tU28DI05t4uJHcByuqYBKLDz9tJxigHQSYR9+9IpUzVcTP5ApJ2UddyU/7vQG+
 IixXHXvHYieYw+4fN6g==
X-Proofpoint-ORIG-GUID: 5TAm-ZFffh3bCoOZ4k1wQ3JKB4mbXLIR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX8nNnrenC5nyB
 WxY+pugnzHRva1GLBtWn3Y5PaaobD2U6PkJ/Zet6NcknvHG4lUPydXPr0K80T739TZJifeBLdUG
 Enfne8S45sNMnRDZznuLIkIpxWKahlg=

Update zero-initialized padding field requirement on input parameters
for output only DEV_QUERY IOCTLs.

FW info DEV_QUERY IOCTL is not included in any released kernel yet.

Reference to an earlier attempt to enfore zero padding field
requirement for all cases is in
https://lore.kernel.org/dri-devel/20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com/.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Changes in v3:
- Update fixes tag for GPU info DEV_QUERY as reported by Sashiko.
- Fix return type for FW info DEV_QUERY as reported by Sashiko.
- Link to v2: https://patch.msgid.link/20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com

Changes in v2:
- Restrict dropping zero-padding field validation requirement to output
  only DEV_QUERY IOCTL as reported by Sashiko.
- Update return value for FW info DEV_QUERY IOCTL after dropping zero
  padding field check as reported by Sashiko.
- Update expectation on query info DEV_QUERY IiOCTL params as reported
  by Sashiko.
- Link to v1: https://patch.msgid.link/20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com

---
Brajesh Gupta (3):
      drm/imagination: Relax zero-padding requirements for DEV_QUERY IOCTL
      drm/imagination: Relax padding field expectation for FW info query IOCTL
      drm/imagination: Relax padding field expectation for GPU info query IOCTL

 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 drivers/gpu/drm/imagination/pvr_fw.c  | 9 +--------
 include/uapi/drm/pvr_drm.h            | 9 +++++----
 3 files changed, 7 insertions(+), 13 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261215-output_only_ioctl-cb29ac1d68b5

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

