Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713995;
	b=n344erLcOtEKnnMsb4dIsUvcKBQfebzqEDbCU0OzJEAvoaWx0zaairIgEc5Ewhhx9Xa8
	 czjcZjjACBi2uhGwQdOKAXLzzQruumstIeY+hjBgO8JPB9jB4BrEW0+mXU/12eD87BmFX
	 ihqW4PFdrGJh+P3uu7vG4Gz+li5Fkod5pyL5Nap4EJ+Y6tMMlBIoZb4TiB7maSr2G8xEi
	 whpmgUG8wdsi/k2z1FAc8eFmx7i5yBRK7GL20VA8DZIzqSHQcNCM3yCp30mKnBUosdeVP
	 Ki3E2pn4qvvbRKBejxXZYG4Jffn6VKCPuAll1wAE7HCw4J3R2Bsj7VP1K39C48rnfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=JJCie7ZIxIAPDGXyxiPm0IgWlPHDYSBpyeNKo6rucH8=;
	b=mBV9YjDHrCuzVQykYrV30aBmnYLs5JKZPDWAMcolYk2DlpXFAxoZvQ2QlDLNTzqKBgZ3
	 kUGoWaKdI93PhNjNhhiUqD5KdFKC0LgbzkyRtndfrO0N1KDQ5WC8uH1NoOwSa59EDMvpu
	 cMkkWQbjFRIhOaj5TvB+gC6OjD7XrrtT5K3E7cFVEkyv3adlrS79UB79bNI6DLVDGzPt4
	 v7dLOKpci39zn6bGWQEFINDAk3cciNCd+bQhwHzjzpoPdvxbEL7/LYxiZ2qti/sz91n2m
	 9gXN7gpNy+yS7QNSj1aJNojTzZb/RZk3nA6gNEbBq6ASX4/7ymWOM8ht7deoMKEj67w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=v7NEBqQb;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF73606A32D;
	Tue,  8 Dec 2026 07:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF73606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=v7NEBqQb
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B86OVZK2410724;
	Tue, 8 Dec 2026 07:12:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=J
	JCie7ZIxIAPDGXyxiPm0IgWlPHDYSBpyeNKo6rucH8=; b=v7NEBqQbFrAE0SdCp
	Oqr38c6g5tqF9OsfchkrPhl2Sx/fi6PJ6BL/gM6NQ0oJjZht2IYd2CyNLRPbDE55
	7DbDfwVLNug+DhWYfmXmqD5q6xccF+sK3gPfdhqLvM0lxlxfDogmNYTQBhkJLMSL
	gsazs0k9HBR1TR7rHjBq306gJBoQOs4XcMX8gWkOg7ngVoLyCZQiQ+A5YyZWJWI2
	AMvoPQK1s032/F+MdZUjzZ+4EBBXW70Sb+FH1RAUkI69pzNoEl9sOYl9dc5qfqCU
	vaiRo24tt200RjkkPoUN9/EJP00oWYD59GAJhtI4nuhrxqGZqaZy9Q39K8oRJH9F
	QeBjQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff0dxc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 08 Dec 2026 07:12:58 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 07:12:55 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 8 Dec 2026 12:42:21 +0530
Subject: [PATCH v2 2/2] drm/imagination: Add padding field check for GPU
 info query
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
Message-ID: <20261208-dev_query_ioctl_fix-v2-2-7a878323c189@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
In-Reply-To: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=927;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=pJxUxpI6giJYucGQkmtaJ31wvQGjDalK7My5sYZG87Y=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrF63vZ3GAi9YOTgGix3Tncbi7bjlP4m9oic5eH
 mubLUmTvguJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaxet7wAKCRDQJndZfgLx
 cKRmEACzYlY/UGLcThfU/ig1Cihuv+x8gYV+v1/kqO6e8mqL4BJLgP79BA4xvv8mkYfubuVQPD1
 ShCZgXrW6DWc30AJ0ekiG2PAoGCFvcmi9UmZbo84m6ScgMF2Sxqa7LKjbf4akdZXg9/54glpmRZ
 Ki22UsMy3wKmwp8FmGESJ1rJ3B1zSv2N3k3iFEhbOTJoLjTrYLKwcmTQVJgOOZFp2JlGhoxiLF/
 gT6FiLkhC1LnmpiGsxu8y5im5lkVUPBGh4xF47F+FLs9GI7OA4va0KSEQpb6JS+oQIAO3E8xphq
 g1yu7GZQTdBpSfkEUV+Gghh0bf7LyEw99mnzlGbihwsqNUU6i3pkMW2I+sZ5nlTEmVNxsF0SPqN
 Hy4n+L5+eGh12pQDQKWJLpI9VP/HgrqGCGUk7M5PiaJ7ybWeZv+3Q1AQf6Aq1z3VvCMuiHVnEgp
 92SCkN4efPVrK9TK6JkQuFjA4UY98MDxOO9Krrh8FE9FileBm5/yiH/w90KSJ7jc8511wub0txw
 kXRkm7Z6JE0aTw0rSTcxI4OyQv3XoQnzzL0ZzFwCsNHHCj8KOrvEa+XW1i6u712vvZ7DDBflCs/
 VUO2olk10yV/Miht33R+HCyEjcGvE1MG9CMTm3jADc5wiSjHIyqkpgQr723ltfHreOJBAEsH+nA
 x9xVp8+jbFUG10A==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b17adfa cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=b8V_V5aJ3SLQabpvMZMA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX6Ap3ipFY+BNd
 WYlE6W3kJJ3OKX5fknbGKpTDtT8suv1XjkzTrCOazhyi4PyGMH22e+W2R3xjpzsN8PRlZuHPXPQ
 q1okdZyVK3mLjbv4XXird5ZV+HKVugSfXTEWXn7/zxFtMF8dKLIkYhcR7lrr3TZLrNtsQoLW0Jo
 VcRbS4Rtcwnerr86Z6dSpCaazYQCkaGh5VCCGyM7Jp2WwI2nlMG3nBipISmF27rT76m6tS4kEkP
 XPmzYFIRWZsQk/Bk5KPG4Hq44ifl5RoR94+s8fPiAWgHtI1vghyRBMVgYa4/OjggjdFND5g4O2/
 ir9TKyi3+xqEHQPsJQShnwOAkIlQHMLhKdUNA9iR1MZxpjUA7sATAM8vrcPKCQbfxbNgN1XoDsA
 BIQ85VT0hYQ0t6BU3y4BRLO4si7nYPqQ3VAyJkdOXuINjhySonmy7N7FzRKP7VVJM1ErZSMWEmo
 FFaM+032HKL24OI1aUQ==
X-Proofpoint-GUID: cWcC7WX5_C1xqHQtRy_Hv0tiD4U29A8v
X-Proofpoint-ORIG-GUID: cWcC7WX5_C1xqHQtRy_Hv0tiD4U29A8v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX556AlDK/WkX4
 VJXI315K/huj4fCGxw/8X0APSfKGsJMkfxlYR2IhxABLTgXQwnhxQYKj7l/LVW3TTC5Dy07CTKC
 Ycp6ujGT1LmR7A3bxLQSaFFciNhBR2I=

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

-- 
2.43.0

