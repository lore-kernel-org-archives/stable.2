Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998605;
	b=duN7L379K8UEl/HZA28TYpqDI16UA5hfK4JmNDapwhR2XSrf0lFG6ZEiv3SUuQqLWA5w
	 axVA8XnkVKk3xTxIO7AB7wtZv43AL1jq3YUUbDtrUYAV/LBq6j6y+PyppRzDV6LcQd9+7
	 w+yWGqcvtnVC00v0y8mj90kgRuWLhMhpL2AgHeHrqGwy2eK9W+CPOj0Fht53ydZsa3Bi8
	 IHrtMUXWBMlZRVxmZj00jmdwn3VSTUpkJJhnSx6XfNizH15sbtL5WoWj4Cukl7QlAgAAm
	 1w50Fk0jS0TexQFDQrfA5IzmyeZJ0h73DzXNp7ahPj1zFUns5sq+saLiLyS3BWcIfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
	b=t2Zz7ethZ2TKb0drD5CFtfsaV3FYNJHoez2r5bkrrF7D+JoNJrT8cCBJBxg/fWxjLMd6
	 upOL6Fr2AJ2vjEk1NUE1oM65jV/WeUvmNR8hbuTDKecTfNC6ZypoA8iyL+rAmU1O1Kgop
	 c0Nc8yKR4YoWYpt+GtP4PRfJGW3io4hsOfRtZ4WSU6FGABg+1cPNB7l+o5D7O8+4DwNXc
	 /K3hwKMCk3AJgtfMeRWcRM0QqfCTDQYJxR4eqIGQ7EfjBm4RgDZCcx9T95+E/nY49o2Ap
	 BOaQLxIWJQlY/gJqr8IPUWPYPgR9X7wvQaH9hbdc9B4YsbwDwS2hho3jI1lECD8X3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKmrrcG6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJxVEGkG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D71606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D71606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKmrrcG6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJxVEGkG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDaJ2380357
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=; b=TKmrrcG6A2zpmiae
	ye92U1xJEssIl97pyvl3iM5b6zyjBdzU9q6gSI7pSrjD/olTizz0N9s9lyzS+Wlk
	vvIijONRTmReb7gnXQzIq+QbDHY53AgOhENZRfIGJcGJniC33/74rnIrN+U3f02C
	x4Ci1+tFp30Rshxo+3t3Qo0thpJtWMrMFeitVLIA/1KG9isSGtmVPZDedLY+XvBb
	NRsTioIaujLPPYzBzfv4YETaPaDixnZmDVdgGRugrPGIJinkh9rL5ftxnyiKaWby
	klz56BvJa4pIPZKE4zylm1CbJO02yDH/M42ApVBuT2upieJptlg3NtJOr9KOsFH0
	B029iw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbapw1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so52214137.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998602; x=1797603402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=SJxVEGkG0l3WfznCTebFx7ZAzj04xwgcEYPtR1NkdwR7ITZX2oUutT2JDnITkJLoUK
         TKA1I2q8EoxFMmb71a4aMq4sk2gOne1sgyFJoJB+oCWix3qSweDF62faO2x2lpPR3A39
         w0YM2p/9yuuSJZ+ECYxlGIldTzKqUWxvgd6wU6xWE4pnGD7wCOYge92ZeN35vC7YRhCa
         30vfFXB07/Pl2RLbFqUopuxgPhBGltOel5Ew6YwkZBwreQ8nMVS1YfPtxkTtMrnFy5H+
         AP+sU7zbHB/f8r6WdUARIbOjvw5cjMg9VKkATPzu2HUQVgSNSVHzD2nrxk+KjPVuNIRM
         KgNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998602; x=1797603402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=NeD113Ccs9HHcG8Nxh0Ox0I7+xcjq16c9cqXplLS4us8joSBs3jz0dO0GJiMlLTSxQ
         x7T1KzrDP/i7NNsNhaDwoRUKcepqEcgBrRe2j0l1taFDzYPm0N3gXdcTijMYSxbPdwBk
         pFM6byJrbExLZpNvgDJ/sbaFEYQXwkJa3u2lDubhlJlgFJ//umFLQPjO9PQari20mtWI
         ifZtO5yMjFkKaAiFVRHyAbidTDuWRmLDEdG5m2LayJ6ja0AVV2e6bjkmJHGcxv/iKp5z
         9DcCvRb8a2MHpZE7zqT9AWw0we0EghjUP9gJEQC+x1Mgya1lE1LACkc76mQennWBjUMD
         GWFQ==
X-Forwarded-Encrypted: i=1; AL+hErGY2W8sPDrvuJJBJEBs6te5s1BfXedv2+bi+VJcF3fSPFCNCTGef6jY1PD/LsVkmEtaTtpahbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhltOlfPRctopz/GkZVwar04ZlgO6bZ/7vKcOBTzIQLZ/7NUde
	+DBfhhIZIpIL1C3Q4HCon2hzwE6eL6JyovRXfT4Da3MmAF9ucy6ng4oCduOvLmx8zNV+8sjC/sv
	zgnXMoMI2G+6EUpjaq9qq1f16EvGCbJL0MLaKo2v3N//Y2Irh/G5YlIogHfGxiwQ25pvFRA==
X-Gm-Gg: AZFdTZfkpOgC+LYD3/1krr+wEPXc4geisyHeE41/joqW5G2cFPVuK5Cn24ka10FEZvk
	KExU0bOmBgjBaxaKyfSlRC58eHsC8dg5T+NwbdEqwyPC/YGbv0xg6m1JUpLArrdfLFUPxtEcY3r
	BRD239UYwGGAlrMx4IOEIHV0SIN5TdG6GFNJmCBjQh0jTD0C4RLnmiQ47c8jmM8MG9aWyvrPERI
	qc0nD2rWa08coOF+S1q7lhqsDLSpqcw2f1EmhUDkqwxOE4ldVrzExghTg1OFJjfR2QyrgtWNV96
	67H8V/bTk4dIKC5HS+cxfkpNzqxqxivVt3QDLwzqKIjgOnJaJj1CPqTr2A41RW/Kc6rr3Ys4+Wg
	/j9U9oRrPTkCfgcCJrGSk0yroBPkg+lfOIk0ErVXY9EN4Hg1lMPi8k2VMmh4+I6s0/xfUpBbyN/
	LpIQZVw8QRsiLrm5Vb2Fho9sFg34xUvNL62IdE2GdJZB/gyZfMwbEqGNy88endcnAi8HVk7KxyW
	8o7AovFLVuGBS4a7Gewbk0wYjXxNIHN9zrxPZ0=
X-Received: by 2002:a05:6102:dc6:b0:7db:1611:487f with SMTP id ada2fe7eead31-7db732a5528mr2134961137.23.1796998602150;
        Fri, 11 Dec 2026 06:16:42 -0800 (PST)
X-Received: by 2002:a05:6102:dc6:b0:7db:1611:487f with SMTP id ada2fe7eead31-7db732a5528mr2134927137.23.1796998601607;
        Fri, 11 Dec 2026 06:16:41 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:36 +0100
Subject: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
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
Message-Id: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX69jlnnAc9O5i
 z0lcvDxQkdfNOvHexd1qe/RRMeCh5xF5uDniJ+v9eyXv16bG+DjnUSCvY0LplLcDfeUuH4xTUK+
 d9HbjrOtgJUBRuDSnttvjucRRMYndFU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/yfvDtnP0G1G
 cVz2wy/f6OT2KJK277z3x2WSNwi2zWQ4FvpF6vropmdeT96Y0pY4Gr6D2BvxaiAuOtpAv9De5AE
 uroeAR106BN9m9GkU7NsNT6mcBQTbAvGf+0sqJQCVJNiFJxVufeI0SG9Bf1WtZ6Mo7quOy9+afE
 6kOiXMT0U5Wx+6MVCTWVyhqZDrK0KEr1KLGzsWRYF3Z8FGJ7YIT9CwfWm32ppJjXrdiBvjMD/3b
 2bbd6kDTwGg2rHiMHgSBSOnxT9NtD33fYaeNvySc27vyys5OhV3RNvVB0j/KLUWBLAHobHAxhFf
 HcGLYI8G4bZVRGIy5c3C+aeplZLlZnTV1zl5/yxwBUI+1B1dv6ntvr/Em3iEPebSsd1RCXwzoeC
 we3OthFC93BeJx+31bj61/QyDGEc8fHX7zbH7On45NTW1b/WT4G6tlbAEel7u/SQk3PKm02VZ1m
 if7558Himd/fZEvTubA==
X-Proofpoint-ORIG-GUID: uLQe45gQkSOk7yGszVh_BnFAksJDc31j
X-Proofpoint-GUID: uLQe45gQkSOk7yGszVh_BnFAksJDc31j
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c05cb cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
 static void cci_remove(struct platform_device *pdev)
 {
 	struct cci *cci = platform_get_drvdata(pdev);
-	int i;
+	int i, ret;
+
+	/* Ensure the device is clocked before issuing the halt requests */
+	ret = pm_runtime_get_sync(cci->dev);
 
 	for (i = 0; i < cci->data->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
-			cci_halt(cci, i);
+			if (ret >= 0)
+				cci_halt(cci, i);
 		}
 	}
+
+	pm_runtime_put_sync(cci->dev);
 }
 
 static const struct cci_data cci_v1_data = {

-- 
2.34.1

