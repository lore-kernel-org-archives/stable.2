Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490690;
	b=eoFIObkUqtE6k/k5Iqu4c/V3VY7CmAgQgrSM+p4iOkby9GdQDzYNXlCcq6H3LOP7Xw1L
	 z7Po6evNGMpFVF4ZRf3Md1ZarpDWj3ed13OYFvcWQxwTzKoACw/r8w05u+W1hhtku1P6O
	 k4XHM9XNpXFGl57s05Ktr2zalbhmU8PjntIvshmUIPFI2sl/5ujAYN+yE/0nKqqRXriq+
	 bBewOvGWQxoKHaq6M7XePV5DCDH7r2S2c0ZghsGOXSR3lfr4eOFVDrDZ0OgB/cdQLZijz
	 EVxhUOgY7KIT2E35zSlEBot+A9//Wpsu7f/xIgYommJBeEwukqQh573odRYE+CBKPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=;
	b=z9cNOW4/a+UwPE4EEA1slWgNFA9Y+/+sbfCk4Zc9u3rrTPMgslVBq5yNYfjakAFVOdJ9
	 hoJfNjGq9JHhLm9maDn7rbVJt5DAaRCOvq/0idknTf9SiWWOI7ndxVN0TR0dTV8YxQxaF
	 SWjYcpC3M1IoYsa+DytEkfY86iKkiOvafjmUDwbGLx+zKJS4u7+cwYwCMQ46hTV8RHmVB
	 o0zQfXHONbxaavTxmfWL2lh7UY624cQyXeb2kMe5+dJcgzUURKVrvpXnrmlFH4j/jCQ78
	 7hN4W/3aO+mRGeJU57/qFi2eWHmmfs4UEtOdvRqrkimjsADe2nuO2fSnto0ieV1QCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqKfDcu2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQm+384t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE531606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE531606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqKfDcu2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQm+384t
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b24G2231331
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=; b=EqKfDcu2hdJZw/HV
	qIft2UxiwbxRLXSrz4WH1Ec0VGpdrKHfCuJWpHN0f7dZumUGj4a0eV5MoCmP9qDd
	An34yKiKS3cOaBK3Yqn+qcGRYdQaRAcU+CfSrabRXwliuRGSA8Vwb5BL3LQhd/tu
	m+GomorXWdQT1BsoxfDlQZoNkFT3SZnVqHDOjuNM8opC+IzcSlIaC2IxnAQTHO1K
	O3/Jwx3Wf/At+GkG1MZeCYkpBnTbRll5Gif4bVnmGz+oHe+4hLoHxWyG3lai89Tl
	VsHayetW+o1C3pmUTVx9gNL3qmLp5mpxbHyH9AA9mkAxhRN+dO8x8TtwRa13AZgI
	aA/ERQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsvh03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso497392a91.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490688; x=1798095488; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=;
        b=iQm+384tQllj5Ix4omZAgNprhwNtkIv16VoFjXOBDGoJHYpTnHsjpncJt8kC9o/djA
         0dGqz7ZRq7PzStkCNVndpZYFGcHgvHCfY6pKyYY92GuOVkqxEUacunmXMvPWqtc6Aask
         2G7xGP5guyvrEWjlnxneNWdoOsVjaYJ8T9643LTOXS+Xb002iXH20XFizmbnAkOYlNTl
         ZysDamya0FFlphOHCYGCS12eEoVbw60eiAPH6nYBVfI6ga/qxOTomdFAsQ3IO/KdK0NX
         COqbrn+/xIyh1l1BBzpwbMNqd2flXkaQUzpyRUD8zRb3IMG1PPAFS93bzupSD6sNAGCf
         g2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490688; x=1798095488;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=;
        b=E3xYKDKo48SZpUSgp2Ku7OC5ufhE8wK7WABdisC6bfvx1Vc/Kf2R9Rmye4mxeJvPMS
         6peQMh2nNq8ZKvbrKrAmR1HSLAhOTmz0baTle3v7H3dD6Oz//ki9FZPRmQ1OjjcLorNA
         M2Sc9+iDqKJszka3g9J5cCjU+Bl+dLnSgepgsbnPCnZeHwj+6RZ2KB5vVlXgGupy/+W5
         qVSZduf+H6zQUEYIElFWUICYpO9M5VbZrln9eEeML5pUB7GXbF2DOcHWr9LMSObwJoAN
         TLZeMlPJNYE7fbQzKo84DOtMG1OywbLFmEbS3cR0oY+2jFV6uaflm3qBbLeSUEEImhVb
         WVWw==
X-Forwarded-Encrypted: i=1; AL+hErE1duTVSmEqRbHEDRCOBcZXxmI4vrcN1dENy8c8YzvLDW2BJ+hJ8x+ahXhaPnZZ5CpABuIRoN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uECGZmqWmXFbMeCXtPVtuhUcXj0HhOO0sbit9muZ03kJUoXBpt/
	zn3ctk4jyy/2nYbVrf8ZRoQMLhiMaKgc2w8I2mpcTBPWD1TfO9RooqK1wSDemvNaxu8BcIBodJI
	F+0MxTyBkYS+GyDCkbzDt4otSDZBcH8GEaf8l3emMXaBFcDZCWGKu1p+QxxY=
X-Gm-Gg: AZFdTZf+GPPdCMSVQ7Ria2nfGGhf8SfGVhXSyzxvv7mdZp5pIfilIAfTR+EsMUZlQbX
	wUhOU5dFfASshAslstTnsPNxXs8l3wime8QluS5u9yfNv4sVce//TvCGDSt+69QSP5R9o08y8gv
	mxj5dvwyDibM4u2AJCJuFdIR3Iu/MzjSkiAOttEww+iVfl1CSTXc4sktOQdsAL8YuY6JUKBxgpk
	yC04tTnvvxCetaH9O/dMPTqT4SKmULtFFaGXjinecNW+bi5IBOjxvpAg6ebQl206wirk+8cvNF1
	z5M5abK2/BkojGI0QsgB5lNPCQJoaqGaTr49hMig8sFXIoyoJtB2FO9WG55crs6wJlY6BzP/MpV
	mGLUcLYxnTxx5hyGRFBiZIat3DUhzVcaOI9NWxDkK2r5Zmjvqhil5G07dxODcftA8XXtX576wp8
	IozlKcrXL6m96uZKs23IsrpiLKDfR+yXwZtMFWvPOWSZzbKyGGdA==
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr821026a91.41.1797490688350;
        Wed, 16 Dec 2026 22:58:08 -0800 (PST)
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr820992a91.41.1797490687828;
        Wed, 16 Dec 2026 22:58:07 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951dad0aesm4247988a91.2.2026.12.16.22.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:58:07 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:57:51 +0800
Subject: [PATCH 1/2] coresight: tmc-etr: Disable the sink when a sysfs read
 is in progress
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
Message-Id: <20261217-fix-tmc-random-crash-issue-v1-1-72d43527fa98@oss.qualcomm.com>
References: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
In-Reply-To: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490680; l=3401;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=txjaXLRTS5BGMUB7ewvyMv4GZCrumKYJ1/MnBYLFuQs=;
 b=fqCq7j/s97PZuuxkBvRXPdaJP2LTX/QFNfFJDydJDrCaIiaFhfzi+lBfsa2QM1ucawoM69F/3
 UHRRal8bfWzBg75ECq8tHjOMR89zeiKWt+Jqg5OjHJ7Yyf2z216X5Ut
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b238801 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=PowdoLhcjn69gdlJ:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=L6tj_bpyNddGSlTRIMkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 5ko56yHgOyreZVdymyxJXKBEyPWi8dbg
X-Proofpoint-ORIG-GUID: 5ko56yHgOyreZVdymyxJXKBEyPWi8dbg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX67Xo/rtJV6Q1
 g7wNvhEyhUH3QAQvcpgA9fHadQUArWvopYkprXg2JervVL8wayAsQ64Z+g619qweMJHPbK/cLQ7
 W3NST0dTc4d+znyV9ODZxKXIUc+kopmN86vakwRbedzeUjCNvQpEmv7QQnH35lXBl9IEUvGwcG2
 vUVvs1yIiaRSqJ3Blfzg4pH71LX2FZVMQvp2fhAiYII4jvKUDsFfCLITCvlfl7ZGfTSLubB9jEe
 SOfy3lBqWQblqKw30KS+Wczw1cIjcGDRcA9s84y3/OydYelIlGB8iSb6bOKskHskwt4zmVLX2Hp
 F8G+SW+uWWmPgt4i+gqXGDIHL6PIPGiD3xvrHbRK0MZ34Fk6xcrKqT8x2lPHBUlTZknL2wVvFzO
 rJVKrvA6poTHEGZSI17jk3Ey4vpP+1IVM6aKvWYxqENsv+yhVhuhdkqNkCALST42TZ72NjNFBwD
 mkIcprFQzymLUPdp7ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfXyhmgsSjBBSI2
 rujLyAZ9h6Fz8vmnDSjT6gjwUS22wPijzDZ8XQZPu/aGU5CGdQpC1aHqyeTi/Jx5H+0kQ9rNBTZ
 hhlwKOsHXknL0gwQOu3InvMdWgZMoTI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

A sysfs read of the ETR stops the ETR and syncs its buffer when the sink
is enabled in sysfs mode, and restarts the ETR when the read file is
closed. If the trace path is disabled while the read file is open,
tmc_disable_etr_sink() returns -EBUSY and leaves the sink enabled in
sysfs mode. coresight_disable_path() ignores the error, and the path
drops its runtime PM reference on the ETR anyway. Closing the read file
then restarts an ETR whose clocks may be off: the TMC_STS read in
tmc_wait_for_tmcready() takes a synchronous external abort with the
spinlock held and interrupts disabled, and the system is reset by the
watchdog:

  coresight_timeout_action+0x58
  coresight_timeout+0x14
  tmc_wait_for_tmcready
  __tmc_etr_enable_hw
  tmc_read_unprepare_etr
  tmc_release
  __fput
  __arm64_sys_close

The early return also skips the refcount decrement, so a perf session
that disables the sink while a sysfs read file is open leaves the sink
enabled in perf mode, and it can't be enabled in sysfs mode anymore.

Disable the sink while a read is in progress as well. In sysfs mode the
read has already stopped the ETR and synced the buffer it is reading,
so only release the claim and drop the etr_buf there, and leave the
buffer to the read. When the read file is closed, the sink is seen as
disabled and the buffer is freed instead of the ETR being restarted.

Fixes: 6c6ed1e244c0 ("coresight: tmc: splitting driver in ETB/ETF and ETR components")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..8a5d56c78f6c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1807,11 +1807,6 @@ static int tmc_disable_etr_sink(struct coresight_device *csdev)
 
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 
-	if (drvdata->reading) {
-		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
-		return -EBUSY;
-	}
-
 	csdev->refcnt--;
 	if (csdev->refcnt) {
 		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
@@ -1820,7 +1815,21 @@ static int tmc_disable_etr_sink(struct coresight_device *csdev)
 
 	/* Complain if we (somehow) got out of sync */
 	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
-	tmc_etr_disable_hw(drvdata);
+	/*
+	 * A sysfs read session has already stopped the ETR and synced the
+	 * sysfs_buf, which it may still be reading: only release the claim
+	 * and the etr_buf then, stopping the ETR again would sync the buffer
+	 * under the reader. The sink is disabled while it's read too, as the
+	 * path drops its runtime PM reference on the ETR, and the session
+	 * frees the buffer when it ends instead of restarting the ETR. In
+	 * perf mode the session doesn't stop the ETR, disable it as usual.
+	 */
+	if (drvdata->reading && coresight_get_mode(csdev) == CS_MODE_SYSFS) {
+		coresight_disclaim_device(drvdata->csdev);
+		drvdata->etr_buf = NULL;
+	} else {
+		tmc_etr_disable_hw(drvdata);
+	}
 	/* Dissociate from monitored process. */
 	drvdata->pid = -1;
 	coresight_set_mode(csdev, CS_MODE_DISABLED);

-- 
2.34.1

