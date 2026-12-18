Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588671;
	b=ByZXDuDplA4/TsGmDI7VdWRdiIvUG3fP6zWyK3WCRPrt/deSoWXRhnJepaOdhc2An0Oz
	 dqy6LrsKgqQFmPvVV3FjBzILGTvXYy/Apw5eUK987CMHRLyKULyECZsDhql2WkduCMsnQ
	 JgX/P9WmYoe3xDA15Qi7ljshUw2qcKfQcZx7dmq/Ro3DlOQwn68Y3WDSlKfu+Z//qwTkE
	 hUv6MzSvkvowzQPegS06TRF6O4mBUcrlDKHP5VNQDZ/5AhZrRPY9QEwaMykOtfgaZDySm
	 TKG+QYgSRLJWE/cFj60nNdwcHameU+HI1ZOBj3K6Dxc98KvR1CE/QZJNI/IViy0MNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
	b=moHBu9y37xZbuJh//uGiyBDHneHvA445Uf+ijAVC3BA9NTpHbQ+pjZwKe4PUDTm/PCsi
	 xXGrO3SE2hulNjgAmqPincXZUm8aDTcFl2IxAfQwooxEY1bG83f+ohITHrwoLfwwx+6l3
	 9qZ04k6CL77thrjfY9V/VAomLSyP9jAtp/9eJ0i/byPwKbuLhY1xaOHaqjRsaE5RY4ppI
	 TpjUjkmwQldli9JUX6FgbOR7esEmh2tLd9ozos3mkgfcd3JkiuTVL9x0REcLhp6Z0Diye
	 WZWBLxhr22RsqLLYJspfMwe3/J6F8TAFgTVakN4uSRAo48gnpi+Q9+Nwi/n23F8EIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WmLf/OMy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A09606A68A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A09606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLf/OMy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwF22852140
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=; b=QeLNLfiY8wwdDJuP
	8mKJUZQW3zEN/0J8ETAJqXT9uwKozm+IKU17EbLNoSDpdbSTTQQI+UYAL5zbzE5v
	+HOz51Hsd4eB0lkdB0N3n2bFTFug0k5N+jzDKEQR6EEQwLYf7M4l928q03c9xJwu
	3iEEbVLwagYPt90wVAx3Gqzeg5F7L9u5g+U2S50X+f1yrbPX0K8+yLpAgjYYWMad
	v7QEGgph8iDoxvmcfw9AC6ne8GD0vKe24ZwCLOprwmluw0+6B71a4OFniiWqITMH
	eraNHEAI2x1YrQpzgpdGyW+vcm/syu/MshvFm+RxoYlNLEE0OPydLIutt33rNc9T
	AsNfNA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8w6q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso154427485a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588668; x=1798193468; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=WmLf/OMyR7Dmk+NYEv4pnRq7SjGz988F8akCDNOf1iuEgtg5foP+3fc3ZNvxmOxUbU
         xdAgYQIGY3FppnukxqawqYCVzD2brTdDMxSwMyXFnT/yMv7gufk7Xeb5XekB8EQjFrka
         m2sJin9UkmkwbHfDyj+ryYTFYq0ZcsdfK8mdD71Uf3hNJNCPxkkp7eR+R+H5ClSYZP6H
         jUaketMD4FSZvQ6KpCFdFxDIZeuB0Klpx+AMPF65cYvouEZo041OX0eof2fxsb5qugjn
         o8Or0i2LdehY7WcvU1uC2SborvIfajj/XkkCm8z2JsOmXwsRweE6YHa+UTe9RnghC/YV
         YbBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588668; x=1798193468;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=zXIFnchcHwDbraCGZp9y07VxOzG1BNND8I713JrUVQznb0qQaQc66XEv+1kGRNwR51
         PJqGf84TIsDX6YGFzd1OAkASMPlln5VoNy8cTEU+JjTLWeq4pXnjTPIW6LvzJx/IOK/Z
         AS3tSxPyPkwKz6QD3Kc4z2dSV32z8U3bcvXMzPLMenJhe5fQjYZDvqlXIbaxiFdPE887
         UMTdrKek70LFabrR2+KfMX9bMsVqbGUdgJ4Thd58FS0EL0EPYCQafkyReFzYS6bXx528
         CvttmbXpC0gqAO/4ZVsVWWmP6tRjGpAxHFNTHOuNcL8LuwC3xM8TuRXBZyvWA5B9kDiR
         +ZhA==
X-Forwarded-Encrypted: i=1; AL+hErH1bvlzVuoyIGr6XWjOIXPEhgZzhWfJQGNeZHixtrUuAbKP5XYClgIAVu9a8+cMGnl41vOOn9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8zGT+AzGb9SYP6hOg0rGjIMYnsCkw4rk2zi7CwAUQz/EyS9eE
	QwcYx6Audh0AlKY6xZeSfyUX1d1/XjFI4SCnvnGIR6WTd4FqHITqNJpvEIMAJxN2wLpk/Fk6P4o
	nSw5DyQ/S6nKxO++tzpkn7oSrvlG0dBXNhUIqQQ1vGjeQr6D760tAB11Mgho=
X-Gm-Gg: AZFdTZfbKMd+3fXcQN5cRfaW+08zF5M+k2VZAYDK4oujWg8K8hpsb8ONbZ6XOJtYSc6
	Lsdgmv+5AVjRcmPJPypC8vX7POx/ZqMWu7XeXRjoYrAmo7mUxSHqsXsEVVYkUcKBaEqD1f1ujJE
	UyDiT896xuqeWl9nzfm8atwYyTLbaYrv+pYVkCwHZm/dkvyQj8Retroxfz61eZRL52f9kLMu3JX
	F+OHggV/yvX+bovOxBGnfaRkPkX0jeZonlOjvim14O03gLdhH6+hqZs0b36bOOz/iYrqSKlfkVp
	ZbFGaTtI7zOcgGXwAv8jCAa8117QguFEvifaTeeASbx3pNRIy4SahTtIL1C7L1UbIgrY9dKwtwE
	IeUDzEkvHPcH+3ieiXDtNtZE99e0OmLsZqR+NsZyqGC8WuX3u6/dI3I2BL8t6hlvqZyYY5vMT8O
	MfvzgYL+H1a+etWsjPOXmmZLg2CchE+yOhhCR55CGuSFVWzWPHBKUguRlUzPviGqsaykiixiFJ3
	Ze4t0UuWxPq+OjtjhbAG8QPeQhgh+AabpACfSI=
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939233985a.29.1797588668519;
        Fri, 18 Dec 2026 02:11:08 -0800 (PST)
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939229885a.29.1797588667844;
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:04 +0100
Subject: [PATCH v10 1/9] i2c: qcom-cci: Hold a runtime PM reference while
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
Message-Id: <20261218-cci-imp-v10-1-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: HExKa-MhAlcf9owP-zepV1s_WjAWXtxA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7VNgpvQKsAC/
 gfi0SRfT+C2Kha+QydpHbE1YCfJRzT+f62qmMpWMrkdO1x93ys6jbWPKwRLhP18031TNJwH/wQF
 fR2T0IgMyfug9Wi9xhDjX1+7oPvMAS8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7fNQ31VKMMgp
 9H+SBbfbZC4gZ0kka5Bh0dDbJ0dyU7/YCPGCG8LafD2serk6YhPhDjRAP/oeVJV3yrOlcAW7ONN
 mYMaSxswUUH/o5nKdfMjjifBjR/0rK5BE1eHiN159pGSY9sREYmMl8+EwFoG3j9/u15lG84H5di
 8VMGAXwgCkLwnquU1EowjAVq5m6kL34I5SlQLSTMfqbDMjNVDaYLcOBakNZg3Q6bVvW45cUBR0N
 QKssr3MMS+QPj7NuqoT8ZNKdMHa02EGg99zK2wn6LWYd2WKfiqzJKKR5Q9CjTya0sJf0vr2mbo4
 A1770EZwmXK7aSFikjJP0Vg6vuaPmjrgW4+EFOw7+HagI0b0MBaxt/500MNliBa1LnIsl4Z4c4D
 L/VsBuvJu27oONJ+y97gfSUx58v7Pnfcx/RnAOZW3z6qNBce+T3wV5OYrB8H3oZNZlTbDTnU3iq
 cw6IaHCFp78lIR2rjvg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2506bd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: HExKa-MhAlcf9owP-zepV1s_WjAWXtxA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

An unclocked register access raises a NoC error, which hangs the platform
until the watchdog resets it. The one-second autosuspend delay usually
masks the window, so a plain unbind looks clean. But writing 0 to
power/autosuspend_delay_ms before unbinding hangs (tested on UnoQ).

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

