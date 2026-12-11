Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955095;
	b=MBg2Y0wpzEDYLd+dTpJc82idF7iHFPAHmt281mihb2OGUltbMU7lx02EDJ9lfJA7X/ii
	 vgyyVVqEOqzzy37aoRhcFwJQJ7ufQSjIZq6lGowLtGbkb+ZiAmHNBkj0o8wd4RvHvQc3N
	 uLlwGwm96hkMKamRM6si1TFROzE6U/9hjl5kWBDumwEVS5DX9sQkqzxoEnQzR6WgEkFQK
	 4P1GPv0GwqLAnswSIeSaFqpuQcF1UqM4NcG/uVHWVkRb0eLPioYHe1Hgn9RcdFMn73szv
	 /5jnVb6uOcQCeRazIUtMpRwkK/i8WsZyBzmquhJ45mOWirofK9RbcUvNrMHU4d4r85Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UUwwga+NQ0Nmg+6hja/RB2qVOdR4QWOVvBiqdfBdyYQ=;
	b=iEJ8o/Q3S5oDbdV8XxaXhC2MEEJGsRcIrG3TfSPsWubE9G0LEOjKhViZuwLLR870QMhL
	 sVNgs5cF92oTgyl2vHuHVl0j4X2QrO1Xbf0HGqlAaKGcZrUjNz9w9Mkfq6AzvkS1PsPM0
	 GXWdUm2EDJ/N4ANi+Ox3cs/WqXnAhSK+J12U19n9JoprRxJAsc0IYF5PMf09m5VeOQcf3
	 rf27wli7lBhlyBl08+V+YZhEnEBdnt4kAO5OMeZGY+IQ10qdRzmH+Q+dgrMpStCRBEcak
	 9V1ASVGao0ZJOWeCZQJbhWzCyK9f/7UQ9/b7EkOVBpX9jZobegIYBLWogvVlsW6v8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qti.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etsvejh+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BCD606A335;
	Fri, 11 Dec 2026 02:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BCD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=qti.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etsvejh+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtTGx1376164;
	Fri, 11 Dec 2026 02:11:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UUwwga+NQ0Nmg+6hja/RB2qVOdR4QWOVvBi
	qdfBdyYQ=; b=etsvejh+nmmSooWiW+dWv3yyfFVzOcCoD5OFOUnNDWB2+1JOlAm
	8R1l0TSp/8aTxnmPb448UTdj2uV2Mdai/LhWKhDmmV4SRXlAvJ1R91wOioazEkG9
	e/zcgEUGoNbcPxeTVIemg1CF/sRIOdP7iXyiFPMC08YrckOK5RGhen0rk8psGffF
	gomg3idbCcSsMVD2Qo4Jp6HuyLOKXA3dYSu4fZzJv+at5Hf5Sm1IK6WKUjemZ/Q0
	FXZanBh9ygPFJr4D6Bi/IrO8UddEdRjFe8s/CNr26qT4xtAivklrolD3mSVUmGIx
	gjArOTw/adXMD5W/u7By+h5dd3v4HDy9B4Q==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0wmn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 02:11:29 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2BQ403483130;
	Fri, 11 Dec 2026 02:11:26 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BB2BQWd3483119
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 02:11:26 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id 1D5863F2; Fri, 11 Dec 2026 10:11:26 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, Johan Hovold <johan@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@ti.com>, stable@vger.kernel.org
Subject: [PATCH v2] driver core: Don't advance the trigger count on deferred probe retries
Date: Fri, 11 Dec 2026 10:07:39 +0800
Message-ID: <20261211021123.476483-1-wenwfu@qti.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwOCBTYWx0ZWRfX06HxUOdkSLb6
 4wRpOUS/qTPeAbWEmHOw4+MTm6cPXL4gX9Kn2lrrGFygg3tZJIAx3dwTCjeu9OERjyz7M+mc/hU
 KbNVRw8IxDol/TSogpaA9P5VW48ZaFSzHj2ewCXPCodTx3bCwToUEaIrkipFG46j7V6mgq/+Ubn
 9Er9XKqTXi/EZh1xpkSmnJFBqEUXPVYDfI9zzHL50c29yhR6DndH+7hQK4pTKkrdVWJH8U15F5w
 /likBUBgNlR/qtmpWM12yCOJMimv9yVCkF3xg19lno3IDsG3wpbBANN6CLArKqMd/Z8BZu7ZTwM
 tpV92DLlEFc31b9gVVYSsCtSNsOFgxh/eXkhLrQ5ZKy2M2j4XojaNyk6tRbxrG7NvNgoP9/5s4B
 JEgvCv35U+1YgPyHNlWydavlxdRBrjyv5TxHY5SoPFE1D3TcWoLeuH4SgnLcRr6JY7uMtulMuCx
 Q7WKS6WVwsxVVJTVzag==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b5bd1 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=SrIfNUaLtTJDoGMNPhEA:9
X-Proofpoint-ORIG-GUID: w5ecXjY4xZ8pk3EmiI8QNqPxKeCzDc_S
X-Proofpoint-GUID: w5ecXjY4xZ8pk3EmiI8QNqPxKeCzDc_S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwOCBTYWx0ZWRfX9vFzB9ru7yWh
 Ml+pCaJrpcQaehK+sC5wHY0ke+Ef7pmnjZqVUeeAUuFelvp0eQv7/ut/I1TPR8SKI9V5viL1ZQR
 irqVfMc+yvYqDum3t/RYRQ2aNO0kPko=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1011 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110008

Concurrent probes that return -EPROBE_DEFER can keep retriggering each
other. driver_probe_device() detects a changed deferred_trigger_count
and calls driver_deferred_probe_trigger(), which increments that same
counter. The retry therefore looks like a new event to any other
in-flight probe, even though no supplier has become ready. This can
keep asynchronous probe work running and delay async_synchronize_full()
before /init.

This was observed on a Qualcomm QCS8300 board running 6.18.63 after the
geni i2c driver switched to PROBE_PREFER_ASYNCHRONOUS. geni i2c defers
while its firmware is unavailable, and unrelated pending devices are
retried together with it in a steady ~41 ms cycle with no device being
bound in between:

  [   60.615831] geni_i2c 980000.i2c: Direct firmware load for qcom/qcs8300/qupv3fw.elf failed with error -2
  [   60.626237] qcom-pcie 1c00000.pci: supply vddpe-3v3 not found, using dummy regulator
  [   60.639600] geni_i2c 980000.i2c: Bus frequency not specified, default to 100kHz.
  [   60.639781] qcom-pcie 1c10000.pci: supply vdda not found, using dummy regulator
  [   60.657319] geni_i2c 980000.i2c: Direct firmware load for qcom/qcs8300/qupv3fw.elf failed with error -2
  [   60.667757] qcom-pcie 1c10000.pci: supply vddpe-3v3 not found, using dummy regulator
  [   60.698837] geni_i2c 980000.i2c: Direct firmware load for qcom/qcs8300/qupv3fw.elf failed with error -2
  [   60.709263] qcom-pcie 1c00000.pci: supply vddpe-3v3 not found, using dummy regulator

The firmware request fails hundreds of times before /init, which is
reached much later than on boots where the retries stop early. The
retrigger logic involved is unchanged in mainline, and the same pattern
can occur with any asynchronously probed drivers that defer
concurrently.

Advance the trigger count only for genuine trigger events, and re-kick
the deferred probe work without incrementing it when a trigger was
missed during probe.

Fixes: 58b116bce136 ("drivercore: deferral race condition fix")
Cc: stable@vger.kernel.org
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
Changes in v2:
- Replace the harness and implementation paragraphs with a brief note
  on the fix in imperative mood (Danilo)
- Add Cc: stable (Danilo)
- Drop the Assisted-by tag (Danilo)
- Link to v1: https://lore.kernel.org/all/20261210093729.4052540-1-wenwfu@qti.qualcomm.com/

 drivers/base/dd.c | 52 ++++++++++++++++++++++++++++-------------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 52123251965de..e19ab4124b3be 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -156,6 +156,31 @@ void driver_deferred_probe_del(struct device *dev)
 }
 
 static bool driver_deferred_probe_enable;
+
+static void __driver_deferred_probe_trigger(bool new_event)
+{
+	if (!driver_deferred_probe_enable)
+		return;
+
+	/*
+	 * A successful probe means that all the devices in the pending list
+	 * should be triggered to be reprobed.  Move all the deferred devices
+	 * into the active list so they can be retried by the workqueue
+	 */
+	mutex_lock(&deferred_probe_mutex);
+	if (new_event)
+		atomic_inc(&deferred_trigger_count);
+	list_splice_tail_init(&deferred_probe_pending_list,
+			      &deferred_probe_active_list);
+	mutex_unlock(&deferred_probe_mutex);
+
+	/*
+	 * Kick the re-probe thread.  It may already be scheduled, but it is
+	 * safe to kick it again.
+	 */
+	queue_work(system_dfl_wq, &deferred_probe_work);
+}
+
 /**
  * driver_deferred_probe_trigger() - Kick off re-probing deferred devices
  *
@@ -176,25 +201,7 @@ static bool driver_deferred_probe_enable;
  */
 void driver_deferred_probe_trigger(void)
 {
-	if (!driver_deferred_probe_enable)
-		return;
-
-	/*
-	 * A successful probe means that all the devices in the pending list
-	 * should be triggered to be reprobed.  Move all the deferred devices
-	 * into the active list so they can be retried by the workqueue
-	 */
-	mutex_lock(&deferred_probe_mutex);
-	atomic_inc(&deferred_trigger_count);
-	list_splice_tail_init(&deferred_probe_pending_list,
-			      &deferred_probe_active_list);
-	mutex_unlock(&deferred_probe_mutex);
-
-	/*
-	 * Kick the re-probe thread.  It may already be scheduled, but it is
-	 * safe to kick it again.
-	 */
-	queue_work(system_dfl_wq, &deferred_probe_work);
+	__driver_deferred_probe_trigger(true);
 }
 
 /**
@@ -901,11 +908,14 @@ static int driver_probe_device(const struct device_driver *drv, struct device *d
 		driver_deferred_probe_add(dev);
 
 		/*
-		 * Did a trigger occur while probing? Need to re-trigger if yes
+		 * Did a trigger occur while probing? Need to re-trigger if yes.
+		 * Don't advance the trigger count: this retry is not a new
+		 * event, and doing so would make other in-flight probes
+		 * retrigger in turn.
 		 */
 		if (trigger_count != atomic_read(&deferred_trigger_count) &&
 		    !defer_all_probes)
-			driver_deferred_probe_trigger();
+			__driver_deferred_probe_trigger(false);
 	}
 	atomic_dec(&probe_count);
 	wake_up_all(&probe_waitqueue);
-- 
2.43.0

