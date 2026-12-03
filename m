Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316705;
	b=LHFfmNikWl8O1QD/Z3CyLlgwH3aoFvqz3TCcm1XQdvna7jNitilWd2f8+PdfvZwyjk0U
	 dYExeUk1fPkXG4I53eI0M3+goKgnfYWCDMu4IQdFFbr2Oc/J2X7DVbdMZ4U1+mehI16j6
	 AyorwvUFWhqs2lMVRHXePbFVe5nlCemzN7BY4O6Sl1bLEq+PCwYQhickQrY+2JSo8GEiP
	 HfWrhTYca/9nZhfQZ0Iasc6l6dlGAfj7Pf5WryM4j3QYCIoVUKj3BHRZPu9Mj8etjwV6E
	 dLfMs6V5a+RVlAk8lMM4bSri5AIbJGAwv5DEYktvXZVIO6nFEm2FKLCYiiZjNkkqVNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
	b=wrzNQYiDLmNY6aSYO67X4Ptf4ZJx1ctzuImRjVyqwBWin+DPXJRNEMayEMr++ZCDrN60
	 Ndut6pT7EdBp8dLeWzb8VjESU+EUSDsv/2uPGwlOV3rwnqO13Tpl21Wfw5FhVUXmSUyOj
	 lITVATeKOudGatjLpewvm7VbUrA69BZxaeLJs80ufFdCC9jrMq28DC3gbzv8Uon+eIjCY
	 6su/jU5LHrsEgQ6SUpL0MOG0vxUjDKrksbnZUkbbHLJ+iOdiW/ntWxjHerbD+z8JQF/Df
	 skvJzFhIl4ZyhJ2K6a/ex77VPb0P20NK+mk5NfuZoVUAnja1FZER91I2SHCkBQBUcIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LL3/757W";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrWolJ3u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAE1606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LL3/757W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrWolJ3u
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmNpB2433019
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 16:51:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmK
	U6/5SREU=; b=LL3/757WpYep0mrX6l2MBIdKNh5QZDLPOJ+F+Cczv/psmE9MFyy
	C17SjlsfyA+RrE150ISVc7UtMFzDhgFCSW7Xi0CVVoh+r2Pn2GkorLvNnHOi6Yjm
	pdPlV2YpgGssCBPZ8A1y9XqUbh/xLGQ8N26ZwBC/8cS6e8MDNtbyAVamreVYPi2N
	RNuQXhIFYlzkbmtWrv4ZhuvR4b31kPpA+r5ODq3vOR+ebmXXdOOfeYAD7iLO5ocO
	kQTBuZ5jGeszsVJVICgs7Fno4a5HWGV7hO9gwzRK16cjq3fD17WWa1EYLCgH2fh8
	JChJtUbKv6gkzPfQkMfp5E/HM/TuoaFH7HQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dusp9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:51:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so2855315285a.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316703; x=1796921503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=NrWolJ3uOWASfAJGoLX1QR12XSok3vk4bsITPkkVr+zV63SQcJ82EHk3LkzrTq3c/g
         aqK356oxmtWPko7f63YeowZsphzeR7i2jg8/l009k+jQRGt1J3wV1dLKRzIVbL9OskFT
         bO6ZAwGPi7LVdGKNWJDGHx5Uuw0GPcLfqcI5y3BgyLME2jtigvwLYS9Ys31gjeVXOSAj
         WOxewYka5oxmXNg+LPErtvb4kCxThS0R7S81O4GIqdm/E8nFdNDhUmjhiD8BoRJv4ZRi
         5JNxoKCrrmHb+qzQ04nj36wj+pC+1iCJizluJf3pNq4xO1+T6MIMUjZhfuG41EwyVbvO
         qb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316703; x=1796921503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=KC2ZcOb9tcTeix5JXFZiAWIO69rf5pE2sG3gfLLjlxdSOijxsmlp/AWtU2GjVKAUo+
         xVxv87DeigGT2rjaSTCudgOMGdNfKahOkKHFi2lzVAg4RHLbwUeE3hHgBdmqRpXyBHAR
         wLn1RlTW7/nsIUA2Mj9Opvsob4NMIB3hL/bg2EGYFWt/JsYIdGzXraYBTwnII7vNQTdl
         94euHFbfnj5Ux2HdECopYEH3uFYXL6CzosY1ASIbOHQ97U3yaJAZsmNQETFHHY8UQ8Kb
         JMVPtZbw7tVYE9KKtGUgJWCQ4EfE8HfjPtTnttTNj1sSOKoqTFhAxZ1EKTYjJUwRLhR5
         jKlA==
X-Forwarded-Encrypted: i=1; AL+hErGy8x2/a0NDNffZJYDuLLyvDTvD6CUzPw9R3Gs+80+rz71DAzeAjOGpW0VHH40fAhr6JKJj5pA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WI9bfI3/2bFVzg7UEkS9DpE8G8MAHtBPKTDHmFB9OaOvTETQi
	but4+3A0suwbBFxnT4zZMM15hhArvuTTyYGVBgCHuNq1Ntcb/OH7D+bN0N2eHzAllSgjbfJv1x/
	V0rr6mIPR8HhWGYTIjV34nJlKrYNxIB0yBusXRA5dFRER/s6VZxlyXSwCsoU=
X-Gm-Gg: AZFdTZcAA0vXWLPkTnmtOF2wobkOoB1NDv/Et5K+aWQGlik7yOZngwftV+qxF4/wyd3
	5QhrAijsrTDYXMeZ8YCXXP9yBMgzJ7Ay+UGznU73TSjTZL/cLuqa/dkt/zEeOlw2CcBYBLmqogl
	bwixwgw3yiJsh3gvV962hTb2O93ir2Q1KMLGvgUVIiO59+21hx3BJP1UkuxOIrP9WaFLhT6rHO/
	enC1ISS0/6oQYcUZfxpsfbhz1jkreZlEmh3HqyM7WRHJRW1YaYNO8XE9qSjloQkzxHECh5YzHg2
	2onKmRQkkc6vqV8oi08xeG59Pegd5e5L3y5gXhSAN2Yb7b1sB5D+Ss2MbpI0Gsj/h7gIjcBbNri
	1JEp40agXFAGHi+zHde2psQ3p96ndkjLtiMEu5djiFEayYmyAq3s4TXyQJ6m1UDlDEhW3mLFyQJ
	nGYzt4B1bBYwQd9QQw8g8pDVyVPfrp7lE=
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005481885a.32.1796316702701;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005476285a.32.1796316702142;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3804eesm2994066b.13.2026.12.03.08.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:51:41 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] driver core: Fix potential use-after-free for devs in deferred_sync list
Date: Thu,  3 Dec 2026 17:51:32 +0100
Message-ID: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: j01ske54ufNFgE2TGMmuW2NENsucOdJt
X-Proofpoint-ORIG-GUID: j01ske54ufNFgE2TGMmuW2NENsucOdJt
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b119e1f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=inQTvom55eQ5NzjN4NoA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX7Ao/fDTqt7YG
 16Gm84j4ahBYAZEp56+CgwDir20+tusd/ALVW9toAI/M+TKMOUCaUZ13CE2gLt6+8Vu9UOSmfK9
 WCQDEfSyJGLIGufGDC9NeSDMxZtuZZQh3q/fD39X4AW5FHK7B97/nFZaXEQWbNgoaBRcFp98xG/
 oID3tOsZ1E9k7SPnb5HBUpP7U1ZCuUUd7/Fg+ygU4AV76ar+q9WwytoOnymYDK2Qq+98N2PBbrz
 DCnRDNMTmPQvlTZo/Tmm+u20ucxMdxMoSjcJfxZ0wY9YPjVmHtyewD8odEQ7yf7ocnnkmQ+Mytg
 dRbL66NVUFA5A+qWcrHIReTMkRD+HVldTAG9UOddv3H2RAYvS2izmlVmQTxXXW52y5+o7zTebSy
 sNa1wa8KhXFs7VZbXOcS1eUqcOTwaYw5ealYdeZX8dWEo9qq8lqnkPc6G5VK8jkFWWzwmXMxaZI
 7gRVNCgNvE/QlC/eQLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX4A8EFdtvYoNT
 OXz/jYH7nQ8Kgr6CT9gx7IdMIqDR8WigUIGzWqqj3T31TygkyuvRcALvnKPvqblf9ikERUCKT7Z
 dK3hY6pqfe35T10ek2hGRlhabLKBrNc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

In case sync_state has been temporarily paused, a supplier device may be put
on the deferred_sync list to be handled when sync_state is resumed. The
device could be removed before that happens, which would lead to a
use-after-free.

Fix this by holding a reference to the device while it's on deferred_sync
list. Let's drop the reference when it's removed from the list in
device_links_supplier_sync_state_resume() or from
device_links_driver_cleanup().

Now as dev->links.defer_sync is shared between deferred_sync and the
transient lists used to call sync_state, the two cases can't easily be
distinguished when deciding who owns the reference for the device. Let's
therefore add a separate list node, links.sync_list, for the transient
lists, so each node and its reference have a single owner.

Note that, the put_device() calls are done outside device_links_lock to
prevent a potential deadlock, in case it triggers the release path to run
for the device.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Move the calls to put_device() outside of device_links_lock. Sashiko.

---
 drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
 include/linux/device.h |  2 ++
 2 files changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..1c394714d6b1 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(struct device *dev,
 	 */
 	dev_set_state_synced(dev);
 
-	if (WARN_ON(!list_empty(&dev->links.defer_sync)))
+	if (WARN_ON(!list_empty(&dev->links.sync_list)))
 		return;
 
 	get_device(dev);
-	list_add_tail(&dev->links.defer_sync, list);
+	list_add_tail(&dev->links.sync_list, list);
 }
 
 /**
@@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct list_head *list,
 {
 	struct device *dev, *tmp;
 
-	list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
-		list_del_init(&dev->links.defer_sync);
+	list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
+		list_del_init(&dev->links.sync_list);
 
 		if (dev != dont_lock_dev)
 			device_lock(dev);
@@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
 
 void device_links_supplier_sync_state_resume(void)
 {
-	struct device *dev, *tmp;
+	struct device *dev;
 	LIST_HEAD(sync_list);
 
 	device_links_write_lock();
@@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(void)
 		goto out;
 	}
 	defer_sync_state_count--;
-	if (defer_sync_state_count)
-		goto out;
 
-	list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sync) {
-		/*
-		 * Delete from deferred_sync list before queuing it to
-		 * sync_list because defer_sync is used for both lists.
-		 */
+	 /* Stop if sync_state got paused while unlocked. */
+	while (!defer_sync_state_count) {
+		dev = list_first_entry_or_null(&deferred_sync, struct device,
+					       links.defer_sync);
+		if (!dev)
+			break;
+
 		list_del_init(&dev->links.defer_sync);
 		__device_links_queue_sync_state(dev, &sync_list);
+
+		device_links_write_unlock();
+		put_device(dev);
+		device_links_write_lock();
 	}
 out:
 	device_links_write_unlock();
@@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
 
 static void __device_links_supplier_defer_sync(struct device *sup)
 {
-	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup))
+	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)) {
+		get_device(sup);
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
+	}
 }
 
 static void device_link_drop_managed(struct device_link *link)
@@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	bool put = false;
 
 	device_links_write_lock();
 
@@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	if (!list_empty(&dev->links.defer_sync)) {
+		list_del_init(&dev->links.defer_sync);
+		put = true;
+	}
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
+
+	if (put)
+		put_device(dev);
 }
 
 /**
@@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 	dev_warn(sup, "Timed out. Forcing sync_state()\n");
 	dev_set_state_synced(sup);
 	get_device(sup);
-	list_add_tail(&sup->links.defer_sync, data);
+	list_add_tail(&sup->links.sync_list, data);
 
 	return 0;
 }
@@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
 	INIT_LIST_HEAD(&dev->links.consumers);
 	INIT_LIST_HEAD(&dev->links.suppliers);
 	INIT_LIST_HEAD(&dev->links.defer_sync);
+	INIT_LIST_HEAD(&dev->links.sync_list);
 	dev->links.status = DL_DEV_NO_DRIVER;
 	dev_assign_dma_coherent(dev, dma_default_coherent);
 	swiotlb_dev_init(dev);
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..ba6879502b60 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -485,12 +485,14 @@ enum device_removable {
  * @suppliers: List of links to supplier devices.
  * @consumers: List of links to consumer devices.
  * @defer_sync: Hook to global list of devices that have deferred sync_state.
+ * @sync_list: Hook to a transient list of devices queued for sync_state.
  * @status: Driver status information.
  */
 struct dev_links_info {
 	struct list_head suppliers;
 	struct list_head consumers;
 	struct list_head defer_sync;
+	struct list_head sync_list;
 	enum dl_dev_state status;
 };
 
-- 
2.43.0

