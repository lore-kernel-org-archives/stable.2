Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419505;
	b=1ELcOXv4hvK/dm26QRQvXvZSe/+MVe8PTrA3iNhc6tlmR8sI3Ot00fd9v3Hxw1i1oi//
	 y6er3ys0hFZmMg3ujkvHFbvDAuZo/yC8ozM1jKbJRBby9yUM+9D5Z0Wel/b8gFhVOgeBD
	 DtNkI7R4cQeDEwU88ZgYoeV8oq5pS4jaP/NyoKtMP7n0Ms1hefY7c0nUGBB927OAMyndk
	 ga4aIMXRQzac22eUFAXQLYKIcvVz8si05vKCuztXuoTIFoSaGXvLFbSGfs5LWkCmz8aIV
	 YOdlPK4nUo8qpqi/K6Fz0u+AwO0t0MMCE8P8CtcJgzPrDkA/0PYPJokqB2dvn2bCOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=skcEfiFZucPYBl4bw6MnhqLaG5MoZnmvrRSteTKWUKY=;
	b=ZNJrXS/s0RLbTLq5+IV0NEsGQa5oXqr5i6y4hgNfI0hobsN5jNIJGkz1ozt16WJ6Ctc3
	 dPtjcUPoEp3m2gtF93Db0Dc9VUcLoIiQcCwpMvOP2zovHJ+UpvxenAwXoWp07RBP3ln5N
	 Ru6RvXwgGMR2yTQ+G+e4cfr/lHmLAPdfyPb2w8gGE5rZIu9JdhrKPSmLmNq51AyrBkB8Z
	 MiI1lyABREzYk2MlKTo4UoPVDCsg6fOcvEA/4qYgX6/iClIOnI4jCABiYW0b29i6LZawG
	 xTlRwbDtKF3rulMvFSmUlGTCMLYHZHRPx+N8jxd8skTDPqGOP83v5+LTzr1L5xPvJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XWCFTnJ3;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FBC606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FBC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XWCFTnJ3
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UH0N3252169
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:11:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=skcEfiFZucPYBl4bw
	6MnhqLaG5MoZnmvrRSteTKWUKY=; b=XWCFTnJ3n8nn9NTHLaK8RxKu+hBJUmucD
	M3zSxbBEbBS6lm6bgk/61urY1Pc3E9nszEUBWIADkipah9IZ/m12BSAawQNzwvcq
	+lFp6HSWCSjRFIJzV3hw/MYbbdDw8MPI4NqCFD3mpJ+Nvm6Jqo4xrsAIpQUBZewd
	IvP2AyP7MgUof0CxJ7kdk5SBDl1ydfPd5gBu4f7mJkbpkXthxa4CncScf+IxKKNm
	fJQUBxQ1HXjqAoynySHn4RrdWPu9MfK5N1KWpFwJFDFjYBpOUkBed/yYF+RCDaCL
	FYUU7/zpDPh9Y9rVGO08ppEPJ6v9h/URRelg0V3xZAQeGeo2w/vCw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmms4e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:11:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JGpg1066544
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:11:43 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k357ac-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:11:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGBBekT19923596
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 11:11:40 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5C4A958058;
	Wed, 16 Dec 2026 11:11:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0006958062;
	Wed, 16 Dec 2026 11:11:38 +0000 (GMT)
Received: from a46lp05.lnxne.boe (unknown [9.87.84.240])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 11:11:38 +0000 (GMT)
From: Eduard Shishkin <edward6@linux.ibm.com>
To: linux390-list@tuxmaker.boeblingen.de.ibm.com,
        kvm390-list@tuxmaker.boeblingen.de.ibm.com, sth@linux.ibm.com,
        hoeppner@linux.ibm.com
Cc: oberpar@linux.ibm.com, Eduard Shishkin <edward6@linux.ibm.com>,
        Volkan Unal <vunal@linux.ibm.com>, stable@vger.kernel.org
Subject: [PATCH 1/2] s390/dasd: Fix the leak of references on DASD discipline module
Date: Wed, 16 Dec 2026 12:11:22 +0100
Message-ID: <20261216111123.60233-2-edward6@linux.ibm.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261216111123.60233-1-edward6@linux.ibm.com>
References: <20261216111123.60233-1-edward6@linux.ibm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b2271ef cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=6DgnVkiGh2xwanU8t6sA:9
X-Proofpoint-ORIG-GUID: w0ttS0dZ614_pAZL5hcxwTpSwSJnNIm7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXzuK2xN1bsOZM
 BUJFd+KtUvc+6KueSQDxlWDAPP5FX+PEr0jccI1Knk4vsw+lAPrXbqwj7PoRyBZTZn58ExGAYR5
 SHdu/rjTVYRBUe2IxqWzgf3HUXr+j00=
X-Proofpoint-GUID: w0ttS0dZ614_pAZL5hcxwTpSwSJnNIm7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX0QVgSCMEF8Mi
 or17VRdpVac1yZzISNpEo/0o913ZmIptm26Yl2W/ous3NWj0V2Z2/Wj42H25x+LKIb2KneYrOzX
 tLBksyT7Uoucvl/OJA/qdfhLz7AB6SOBnEvoA5tL6vFOXBFi3oH2NbHSbEuLLesR4i9Oq3N61vu
 sGuFhPFsTXOSCQbVd/5kh6QGEUhNGbX8XsaHaYdNs7xg+/zQUzKwAUuhZj/VQITZJ0QwAJOZd0Y
 m4e5KPik0FR7YEytB/0hcbdl0pqzD8DQyo8Jt6L7oHYaFceMKvRE0QOENIJQLsHz7wwyiK/RrJ1
 nHb8icEiH6gb3lTHahB1azdY1cf/J+Hcz0vvtCOVxmKOA0b1WvWNDj3UbBaAtIdx7DRGDUmsBDk
 oGAP6CbIBGmyBJg3SF8XEbp4zCCQ/NUjI7H3aNGW2IIkLxOXrIHMOoUrsPuOohJ58mEwZJwbiwo
 zryNLRxw3sjUXTkbCCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160043

In dasd_destroy_partitions() instead of fput() use its synchronous
version __fput_sync(). Otherwise, dasd_delete_device() can be called
before dasd_release(), which makes the last one not release the
captured resources, as the associated dasd_device doesn't longer
exist. In particular, the reference to dasd_eckd_mod is not dropped,
reasons why the module cannot be unloaded.
Steps to reproduce the problem:

\# lsmod | grep dasd
dasd_eckd_mod         180224  0
\# echo 1 > /sys/bus/ccw/devices/0.0.ef01/online
\# echo 0 > /sys/bus/ccw/devices/0.0.ef01/online
\# lsmod | grep dasd
dasd_eckd_mod         180224  1

Fixes: c8e108d80cd8 ("s390: port block device access to file")
Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Tested-by: Volkan Unal <vunal@linux.ibm.com>
Signed-off-by: Eduard Shishkin <edward6@linux.ibm.com>
Cc: stable@vger.kernel.org
---
 drivers/s390/block/dasd_genhd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/s390/block/dasd_genhd.c b/drivers/s390/block/dasd_genhd.c
index 930b47acdb8d..8a878c346799 100644
--- a/drivers/s390/block/dasd_genhd.c
+++ b/drivers/s390/block/dasd_genhd.c
@@ -213,7 +213,7 @@ void dasd_destroy_partitions(struct dasd_block *block)
 	mutex_unlock(&file_bdev(bdev_file)->bd_disk->open_mutex);
 
 	/* Matching blkdev_put to the blkdev_get in dasd_scan_partitions. */
-	fput(bdev_file);
+	__fput_sync(bdev_file);
 }
 
 int dasd_gendisk_init(void)
-- 
2.48.1

