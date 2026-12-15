Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343878;
	b=Pt6z9V1vQoQPQMpy1KYRau/AV4txUREdVYJ/aySblhNe04EGPaQXgtvYJ2/PHaegiIfZ
	 efpLK4C4ITtIttSkMJLtqtVUlwC5uy59hLVny0junuiAJO8Pdl4HQ9Y6V1BVnBBVO1DGB
	 PT/3sRRaQTTQDnkVD/rOd1eypLtytlc01KMDXNBHFI1z8qjX7H/JFtmw8/IGQ1FYt97LO
	 24NAspdAJTK0H+EHrUVE93o6Fe4Ycz4/hxeEcGgYLWr7VVwkwBo8PRgQ/X3Cvs4JpkaGY
	 qgsxpaL+Ef82aD4e1pmwFe9Q8KEWjK5QtRmfoRB7Sx+fabf70hsQ4pBqKDVPxVEzeDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=LjlKydom9pC3Us0wjPIaeOgKTZ4c809dlVeMNNvryE8=;
	b=WA0MYZjT3SQvpJwQz4Mr4gCf4NELZ3sRum2u7f2Hi48RbvWYfngRlZ1l1eK+bHTBDN+W
	 I3tfQVjy1Lu+Gr8Qg1Dr30tt9cAeZzt9Jad2zOYFe1DdN8ULJKvZojpmsdqZBF8GPkelZ
	 FouWbW8L0X9Taa5EiI6429oMcFPvItPALsA8FyCUUNOS1r6e/g+19DGcWrZrnK74IVfxi
	 I0q3SK6rex8yCkux34HW2m414zLRmT0gHzf1Bxwo1fUnAq3jwYgh9nIrGYHnKfBzYsUZs
	 aNp066wnTJ12f8zzJZJJR5XuOkQeZhZLuizIx33BjoTf3MfrQesv6VZ7HWB0toPQT8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=H2EGlzDv;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB33606A31D;
	Tue, 15 Dec 2026 14:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=H2EGlzDv
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BF6YBN4003296;
	Tue, 15 Dec 2026 14:10:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=LjlKydom9pC3Us0wjPIaeOg
	KTZ4c809dlVeMNNvryE8=; b=H2EGlzDv80AS3kvSYSzbH73vaJhQiCIpEVmEEBX
	HU5g+VlnbdchW9uot9vG/5o01H39lQ84vG4kjZdD4vfS5PbXtHwaS9q2CJAqYoZj
	AmMruFsFUWrmM6pB06m3f1ycO43/IuXgI95efAP07S63YdgA/3m0ykAyuVE98Rsa
	TzSa07+1hfkbXogvKcCowtGkQsq9UxqW9BjfUhhOUURhGDkYOIZEFMzFDjOvnET7
	9+KsJWCj7Ue8UjvIytQrupHaJkAv2rPXWtx3/Oh8ALcgBpR7PMPU72upEfbPCYf7
	tfVs8PzPH0D4nyFf+mECycvoEVIUSB4KM1Odrz14Xkxfuag==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwjf4r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 15 Dec 2026 14:10:59 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 14:10:55 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v4 0/3] drm/imagination: Relax padding requirement for
 output only DEV_QUERY IOCTL
Date: Tue, 15 Dec 2026 19:40:35 +0530
Message-ID: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIAFxKIWsC/4XNTQqDMBCG4atI1k0x8Tdd9R6liJmMGrBGTAwV8
 e6N7kqhLt8P5pmVWJw0WnKLVjKh11abIUR6iQh09dAi1So04THPGWcZNbMbZ1eZoV8qbcD1FCQ
 XNTCVlzIj4W6csNHvw3w8Q3faOjMtxwvP9vWf5hmNqWpAIgolS4C7frUO4QrmRXbO81OCB0LEM
 q9FjKks5A+RnBJJIECoTIIoEsDsi9i27QPNxm+2OQEAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1947;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=jpOlR4FrXLye3vpx6nf93LZCb0Jz0USXhQVJsLSshQQ=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUptbi0YlDAuUnDmJvMATVdFaYZi4Gf+4P1j4
 8XWx3TQ2fqJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFKbQAKCRDQJndZfgLx
 cFj3D/4r/D4GhgIGyqRPvaysdkdT/dTkqMWwe2yTMsIezSwttXY4C30tZFjSJhkeBif6j9E0FYn
 S9PK136WJJ39ODmzo1fj+mmf7m6idiBUyOqADfrSTMc2QPW8/BcosXKaTXQSYwWkMDhEfu3aory
 XyzmucwYeOyDWNXiQxXBqSY1y1sOuCxH+8uvfgxL7dawMYkswY0Ncy2QHJw5Oo9/7Xp0wqC84Da
 AKyMHcbaQR8ZIKc1WeeamRjzygQ93Onkd8WhhnNQArMHaWYa5sXNpn373CNyb45n0tzVApBTsLp
 7kcleD2dg+7O0e2CHk0Mks/uLtOOio1/vpG6+Qt4ZqGXfd4Fdi4DtkaRpaFIrUFjHL+16eCXJRA
 H8+dyKWzj9SDH/tb7urpguv8A+WibDNT9wFF+JXod/khLymRQuNMmbx3rKnaRfdsKpXbzWgXpuY
 rhovbHy+8BVuAfZOd0cpLAwHWwk/CbDZjIcpQ3EwVQ6F6IcpChU+DxFyD1F+oPNTtA8T9VAYuag
 +cHuyDp9SJ3xTrOxmWnPWWXvg/QJymjv3Ve2AccpklSfLG7MPf3yHtVKGU8VkY98KH21WMi9mEk
 kJJC5rjqONjA3PF6xWawnNrt2C378vH0jDNsavFlFNuSsa5a7ZoJWDu+dsj8FU9QIjEYa1uMU+x
 HYDcrx9wxQ7vXmQ==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b214a73 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=VwQbUJbxAAAA:8 a=r_1tXGB3AAAA:8 a=bC-a23v3AAAA:8 a=CQj461ePjVDZif4WjUgA:9
 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: XSP36ql8F4YVraA7V2pWdSJRGBWU4Q2I
X-Proofpoint-GUID: XSP36ql8F4YVraA7V2pWdSJRGBWU4Q2I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX3uz+Y3r3YriL
 8f1lonlPHsFquDFjZwLRz2upF2P0J1ILKZdbEak3bysmruoI04aRN1T4h2GIJbHHdThgtJI2tdH
 h7KGP5v1oeY9nUxorInlltskBE53QKpbFZfJDmxKjVdOa2UHGRXqAjTwkAeLv/YA2UAuL/wZSmj
 wbgNjflQc+5Zzx2C2jnEhY+u/ejJV1RAbdYY89RxVZW0Q8v4P67pO6KcpD/lV8VhzP3gDN8ZVZ6
 kin0AuQcaN3b86/o2Z5Z3dR8g/tCKDi/9uugsoDdsHJNCAcKeU80y32l1DXBZWQPU77IoC3AHOK
 l2PNfbeG023X6GKPwZhmO2muSLnwEL2aTR2DaE85QJWkDEf7fhjqlOcZB/kpp9YZyGkRVblwcye
 ++5LLOlig+Wq/1F/WSm5CLcxkceaeazDt37tTbyQTzmZeUJaLYpTaa8zHOLDR3UPRq0hhqYaL89
 V1enycZ61FJGU2Q38PQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX8y/qTkp7R2Ai
 Z5AEq+JUgAeVDQd/50IqnArV6u67XHA91CpReDK8uB3kFsw3igKAMmA6TDKJx33UAVab6s2UdS/
 FDc3FCMLN56104SuW7Qws7jFvvIpU00=

Update zero-initialized padding field requirement on input parameters
for output only DEV_QUERY IOCTLs.

FW info DEV_QUERY IOCTL is not included in any released kernel yet.

Reference to an earlier attempt to enfore zero padding field
requirement for all cases is in
https://lore.kernel.org/dri-devel/20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com/.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Changes in v4:
- Fix extra UTF-8 in FW info query commit as pointed by Sashiko.
- Link to v3: https://patch.msgid.link/20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com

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

