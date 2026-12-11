Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998606;
	b=bPDityP0O/S7WJaEV+hbcNTLeNRMzwgZm6mulOkkn5DUEplYo2IPmCt079ML2fmKcToY
	 j7k5teOA11HbeAAjKu7n1tJnOOHlz+GPUU2zleCMqg1Yzi5WqGZbo/XL0I0jp1tHI1d7P
	 un+KRScfDD8y5KGLDTpL8crCj/pziSPUfJSvleyZMAVH9HphTzJFbdVcoDACcSaQyHARM
	 SuhkupaaeQh/+c3Nad6nuOefWJf6hAbbfdM3kAd76p0fhqApteBFcxQGEiTzk7tLF0uVx
	 BghSvwEnbnxUSzmx/ZCapAyH2IZscOBMZkxJyDfcUo6E6aQGj+JcXzRYEtcCalU+IOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
	b=jC+fWmeE/sZSZUBaeB3tAcUGP2bjLKlV1ZEVy2xx5LOpPtHED4N7tj8Bndy2MYKXvNVt
	 MG7cJzN8O3AvhdSobYRm6YecZKSikn4rt9DMep/mbzCnhBNTQc4XC8Ze2oBB/i/w1nHe6
	 IAKHri7laJlT11gvJQZWCDYrnDjozpnfudwj9cpW81I77j0ONK1K9vIyWLCX3ahSfeHYE
	 HSZ1T8a/Zjk4sMMSMSHYJ9E8X3EP435r1dG+oDsLT+2oWMlDpJsizI/9bAjx4jTjqeqXo
	 tPvn4oA76sKzB0iJxaoar3y5wRktDvfP7RPhbntSWoEj4DKCkvJ1nimI4EfyDPM9N6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKSpkbWT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQtAHR5D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD9B606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD9B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKSpkbWT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQtAHR5D
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pr3G904784
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=; b=WKSpkbWTCUQ7K2gB
	k9wOojIabG32j3X+n9JAuywaZyKPKHaaSEjD2SON+mlYy6TqDWm22XkPo9XGmbwZ
	qfd48tfYVDI2Q8TnQd+rUXX3Z7mOloonildImlQG8V2E7i2nTciELX4lQjQCA/2A
	5HebtLxpkwjSyn2RYdBMRgwB/3l45vESvSFdtz7A8pKfqd9NhpWgzp7I9ozoZQvP
	OZPM8sGad6z/y9US4LAZviiQFLGxKEqFY0W9W9U2DEdcR+FTtpgshb1t6jbOxTFl
	TwBGwmWg+QfeAyl9zgLwLjSuX5EXIV87d246BoNEwyBcQ/eLEo96GC1Vdyw7FhZB
	ooOuUw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaqq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:44 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc3a482af7so739406137.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998604; x=1797603404; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
        b=ZQtAHR5D7tG2i+TZCi55rHAo9Sp6XwXSA2eI0IHQnOyJear4tGkh/P+/MoSUTl+TEg
         Su+TzucWpRt6ruDw9IEAXgjXmP2Ns10I3vnl7II3yfdvFmGna2jdhWppqsxKFVnyPkmg
         l0i2kFWMZEIbFxa5UF8WISkogt2yGCTfFGbZX2e9H6cvrvEDe5XkOJxsOWG/M0w07Yna
         8KoY8TtDv9vRKruLMTqTUxUGPp7QtLi/VoCeT6WCS9KHIxv8/iz6IHm5b3mhhsxpp4a8
         wTU/1cOrhkSRdeYHU/Yk5NUIJU5Ma9tlbTm7Mrhzk9Y1qTYXvRKF9vLy5XL5UiQ4E+Nc
         BJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998604; x=1797603404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
        b=dCiZCnYbQIIr4c78rn7iCXFkCUgDc8Cmv0ZUbRvsnglGe/N1UnV9DSo7xfratgljlK
         2k3T+5UY+kYaSxsE/hGK7j/VpZBU8E9gkg+JiT2zaQ6dpcnJ+YXDA6Gxx8jFKtGgFsoY
         Lzh8MbCWvIT/dzk7MqyYi0XNgJERWp4kgddwO6zKMr/wBlbMXBz7eAjaQd9NpnUFsOhp
         6HR/gffEOfNKEARJFFfAqbYf3S56Unvz15yE+pp2FFk9+g/hz000m11AeUkrF3Sba0q7
         5wBZOt4yPkZYtjhvtczdz5LHwg8prnFbCt7JZdnFvl8eA63/uAOLNpuSHTJSpPzeZgFU
         BWNw==
X-Forwarded-Encrypted: i=1; AL+hErE17ITU3l3GB3NLGULHqI8t68vSOKkCOu3FxG/NOztChg2eF1GULB4W8E+utBUU58RbX6V47RU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHczSm02qsIw5xuJSk7EUDszKWhEDcbmLr5P67I7acB091+D3yd
	lhyrFtD9QbdwNPbiWocUm+rCq0yWTmjcGdXJkztwCrmmJ1OrDFJpPcS0epBC2hLzOHDfQhUO4c/
	N9q5Da3EoIATcztfVYv7u8mP7Im/Tl0CBwjG3naqVa8jY6cb0QZL2jeI1OJqozi/hwp+ndA==
X-Gm-Gg: AZFdTZfMUrzG0ryzWPJYDVwsQm83H7Kw0r5h+50SE8GWVVETRfcDiKhVs9oPYMvS9tG
	sYp70Jtqh/Xyin9ki7fxS1Lx79g9iIIkhfY9/cfBGLoHs9vomiWo3XqXKMq4zdvoqMld7oxZsQU
	ZwURkdreld7/2y26vqXEqeQ5bviiThpSdNJH4NRoRAzlKUN5b87POHAq4fU3DOBplE0sj/2FDJ0
	+8L6yP2+AeCO4KEJowEAh+/MmkfM9ov/Y5Q7YxK0PkqJoQLgRao/ic2k+VbiHUeApZzTJZxxI1Q
	wEiJu0d9930ao+si2urhDhFhoiWFhLQDis5q+iEar4Fgmw0gye/AalB23q7y2P7QCd1nvZhV3J2
	kVz8UUat7BdyzMD1eBFacxPIWJGUpSzQDp2g1zqX+UEWOEo8uLPg1uR6VGoDqjW/p+Az+Fr6SJA
	MgmkT0kjP9ao8D1novLlu/tW68tjanfm7j/Wqs6CIh7R0k5xYL32auSE0aQkZHuInyu3rWQ3qNI
	JyYnxa6CGEhnO5Y94Wi0f/wcvKlZIPWF8kkx1c=
X-Received: by 2002:a05:6102:578c:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db7343a0c9mr2117164137.37.1796998603622;
        Fri, 11 Dec 2026 06:16:43 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db7343a0c9mr2117141137.37.1796998603063;
        Fri, 11 Dec 2026 06:16:43 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:42 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:37 +0100
Subject: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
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
Message-Id: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/5F7rp8q1Woz
 luIvCuA0oygy+2Jmm1pYkcbRRN97BVWphDk49Z0caLx+jlgzvsGK9V9IdM/8M/HtBxsWNKBmMzF
 cFkBd913YKsu+4TPRATUSr4AFu/vUgE=
X-Proofpoint-GUID: Ukj-r8OoEM6UTF8uW4d2toJfUqkVTdTo
X-Proofpoint-ORIG-GUID: Ukj-r8OoEM6UTF8uW4d2toJfUqkVTdTo
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c05cc cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZWNgk8IprpU05pjxKp4A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4splnJ9vRTYu
 OPl/QrSOXla8UdWm38bmRw1DUMZgHBz1dW+i8awWcs7EnnFt6UWY6of6CDTWvCry4PF18vrHoi1
 SF3I2PiyLIAKQcqxqhN6mWw9rl3E2VLLlqeNyLTEgSd0lah9vumagO0cQN6kFaE3dhYaZifumqi
 o3qlf7OZU2jD+z5sW79mQzcSodNl+Uv04Q+KiHwy8xMjuXETMbNy6AFNHM8wxNcaCt7KVKA3A84
 4xwsaCfh26SbNpDzVUlJg68K3uEgeSt71eRWdYmXRe0nc547HVBhxo3JTcPmHd/R0ePyEy8MQgH
 CsoJVSdHcOTrCm1N1g9FNXUoFFSwhHQuF6+NAML+Be64x89yYG85Vg2Mg10Qlkw82VbKcYGV2Z1
 IyM9SGxMAPgrCG1IyqpaezTbEmcjhYcDK46zQm29b1WIoE6kyI3oB2AGu3+6VgNOD2jTgU8uoGt
 P01lxPm8eNSPEyPtXkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. The error_i2c path
therefore has nothing left to undo and must not fall through the clk
disabling.

With CONFIG_PM=n there is no such cleanup, as
devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
on for the lifetime of the device, so the error path still has to disable
them itself.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a0428b9c3090481e8436 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+
+	/*
+	 * Runtime PM owns the clocks from here on and releases them from its
+	 * devres cleanup, unless runtime PM is not built in.
+	 */
+	if (IS_ENABLED(CONFIG_PM))
+		return ret;
+
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

