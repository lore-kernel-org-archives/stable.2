Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713995;
	b=jGGi13+9wApPrA1sszndy4LjipZvnQjMGBwyhhyS2b6akF8hbRnhWYQdgRb2PV4RXH2F
	 TZvfiBU+iCK3X/9CDuM4DH7Hpm7mDJE4YChpnLji7Y/NKQAqPID8CzqCQyyGQkF4/8MuC
	 3Yu0OHngZR26kF3P0R/W7IGfs7tAwdj/jZRqWqllBifqp4vz1f8IIllJja/YCK5tqy9mz
	 nDDFkAoRwvkwBz3aDoVTj8wEsUSlpgREsump2INOwJfAAFiNdCDZsFZMhdErjafXwTKw7
	 8El2Oo6outyGkWKVNKAoAW36WIPSflwnixt7Kdyzgl8pDVj7e2wzjxm3B8Gxi5jH9jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=Uw0GcxDhqkncizwJa4iiE3jvRJ9NxGCKvzba37jttfI=;
	b=TsNBwE4OPvAejMoT+XzPDsLInT92UFwl4mt/ZzhqOnrjSPwoqbCcrBwL0fmHK0XVfV8l
	 sQdHNHHRj+mvT8ojig1WRb1ZZ3xCVd6weMq9p45Zrli43udsRldm5xE2X5WjDg5iX3y+S
	 1O3gJLZsFVe0ETGirJuHVokpM4UQ18bXT9sWM7O7UHnf0oztb/s20T61DbSO4vIGElOLZ
	 9YYt2vsESbpfAxe5SVqn9bjPnU7B/c14PSJAPhKh5IJ44nzTJk5ilTCvrjAxc8aBNPuKw
	 dR9+0WqJQ1H87YuKYiOpcY0cspIsdGxEPhV0rD5FVp1JzIDgEPPdvHB/rNa3UYJs1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b="CJHvlA/F";
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A79606A31D;
	Tue,  8 Dec 2026 07:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=CJHvlA/F
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B86CRcE2388559;
	Tue, 8 Dec 2026 07:12:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=Uw0GcxDhqkncizwJa4iiE3j
	vRJ9NxGCKvzba37jttfI=; b=CJHvlA/Ft3R9IPmgYgzqdks7HuShXe1Z6m3QhzD
	6xcsKvODxE5JPFgxKTKGO5TxwRRIjftJ++hO54sFp68WZs+kPYxltT/bNCA3fw9f
	8Dz3JJhatJsYGiN4CR0Wr9dIGez5MfAbxUKeRm8HB5huDbDQYeoPqyddGuDHqMg9
	uzTttIrw8X4mVapu7yhkEn9VxMoSXchgEswvoP5djhfzvt8c/LFdxwKRpc36HXW/
	pJ6zAAwPjYCl+dYeQ51PsAMcZ/afhVNX6cZiyesVXziRymjzHVmq0qXFno+3qbQL
	vXtHq1StNhAWgyBtM2hhVfGthP9PKhhLJKQ1YteR38IPa3A==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff0dxa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 08 Dec 2026 07:12:52 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 07:12:48 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v2 0/2] drm/imagination: Zero padding field check for GPU
 info in dev_query IOCTL
Date: Tue, 8 Dec 2026 12:42:19 +0530
Message-ID: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIANOtF2sC/32Nyw6CMBBFf4V0bQ0tb1f+hyENDCOMEaptaSSEf
 7fg3s1Nzs19rMyiIbTsEq3MoCdLegogTxGDoZl65NQFZjKWuQjCO/TqPaNZFGlwT3WnD49LqGT
 VZCJPUxaaL4PBPlZv9Y/t3D4Q3D61JwayTpvluPViz/1/8IILXmYJQJyURdoWVxp7h3AGPbJ62
 7YvueS9nMkAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=847;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=ig0iqaRTgmTi5p+RFq1lC1ysfvcu8r9NGQyAd8K2x+U=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrF63uMuCzl7xekjNJ3F4D4xOf564TSxBZGDSSz
 vsaeUdHTUaJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaxet7gAKCRDQJndZfgLx
 cPt+D/9WhrkeB6L3hCkVuInRkXOqXtfgVt45hxztWqdqfRG6XevM0w4G5kx8Sy4Ln1Iqn+3wAmx
 WIUrUefyDKbJodQ+RSxqYc11IipAAGTFcf/WY6okNh7V/gfYFBRD5HXtKsex1gWGPCH79NOjF/U
 H8IqA0eaXmh/rTGUdBq7JliPgc2a6P3/tJ6lnTNg7nCEsYkNDdSKt6KAvf6exPv+HYXUWtZXuNU
 Mntd7naxwvdmQBT6JMfDLv1Swl1YnmB9jzZj8L2/mctoQ75StFllqzOhDPMevlsKXy9/3FTL+tZ
 EYJktc4tsRe7p1xYq9sG1rprJt5Cu+03zKqGUtFrqR6S9bX3RZjFwWB7fGoi4gMi5xZpYqBR2B0
 xNWdh/fVaug4RnsQ5AmW3YFkQqP/qw/QLlcMlweC+1FNlBBfpT0EIc4LwSH1P1ZyZaM0aiJLpwA
 qi2V6flTtV8fAiRr1e5gbdsTS5/F6IQTxeDLQLL4NYjGa+ItbhQwEIRM+dwfmPgrWPVeazFpaIV
 eKxB5JMxsgfIQ9AgHKpcCtACBNBiIG9L8Cdd2fgiA3JcGY6kJV1TdvI9is1xMlGD2q6FvV75qXR
 rQWkMVYcMhlyqGyfHCoTZjTgYC93U8ZJFFeNMYOkDqhZqMc2fZCx3KrFAdXdVj8V+t1hJW6cyDj
 HPDyhbIL1UqPl6A==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b17adf4 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=zKCsWUtxrBWCoqWNUSMA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX783aO09i+dgU
 1kMzGAybj74o1b8UR7PwgysnPhFAH0vttwMqNHjxLQZ2bfztxYd5UCaolY90nfIXGmb2ITMXfpb
 Gx38NRO6BALWmSng2hT+6scy3mpD26Kri1vCT9CJNswz0ZW5uZc+asLeZSugYWgYBxx5FLAVRtC
 32+kczJ+4jdUsoCWEvvGx/y5uXAGNjofFEbUoJSd7aBIVAlzsi49uCOB104fxJO6AObGmkMJWmW
 CNJg2aA2Fsm9Tb/g6MbvmoXrGqHm6fLSZup9z+7LKVWK0xrhyGHOYxuOScOwbkn7STjnoism/AN
 etzCXTuk44p0FjWQL4wodpURRsPCzbe/VqY8SweqgyWg3hvvBjt2lUs6PvjjdZyEUr9r7MJ0A9H
 zDHbO0Jl+rV0HbyVLUXsq4ugM5chk2kDtz8FKn9Tj5ZO7X7zLFzWm4YpLTJMIMT/zGyHhgiKDsk
 Dg6itv232D0Gn1CjF3A==
X-Proofpoint-GUID: 7IeArxeeZOEIjVbseS1tpOX4bDFPYBTA
X-Proofpoint-ORIG-GUID: 7IeArxeeZOEIjVbseS1tpOX4bDFPYBTA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX1Oov/+danYF+
 oLAtklFnQmMWWEAg/JRPQDa4m/BddvPUKFYXZAmPyed/aKgk7gIosf+DMfTFIK5Gp3AcRhXol5c
 +qnTvyL7LjQI7hMLY5O2+UyKVwQ3Et8=

Update GPU info type handling under dev_query IOCTL to enforce
zero padding field expectation.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Changes in v2:
- Resolved the issue raised by Sashiko related to GPU info input reading.
- Link to v1: https://patch.msgid.link/20261202-dev_query_ioctl_fix-v1-1-853cc03874b7@imgtec.com

---
Brajesh Gupta (2):
      drm/imagination: Read complete input struct for runtime info query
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

