Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895532;
	b=BRHtW/DCwWXBrVmwR1yzzQYTL5+YkI00aZ8vwIS9nE2X7v+hOMg7Ewp8+6GnqHIAHrjc
	 MmoW78egJRD7FGA1w0J0/IvG6tEFxv8X1mt6nfKzLoA3LgZ5XYhqMKeQUpa+osPleqyrF
	 +lwyD6zdw+SunlPOH44H0XILvbnZxzk8/krYUNjymZnrzaPokrbOWsJneGy0rRtNPmAHg
	 g4ac4822fX4wq6lJ/0EcQVtJIm3qUUBRUJKjlfn11/ycv7zcIaAGIfAGrGJwinKV2p6nL
	 U67wiBdmoXn3hl1ot1Usn5WzFk7jWD7fw5YbfsaLu4+4smJfeth4FaA63QOWx8eLuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ttoeQR534J4JpfWe1polrvXlWGyX/IHtmoFv3ap893s=;
	b=2EqTYYnMcVP4Xl7z1ekFMFmyttqhqilTUslMMuFuwpSA0D2/3jYQefLC5JpEkqffI75R
	 bpEah/ItrolU+vJvQLewLQLwFYmjBYGeEpNzG2q+axJPFNtOZ06eyBeTBlYySGonvLBr3
	 hVG2fGdFVVU22e4+thtjYXeLBf7wf4hShnY8S9CY3FsZBR+eYeHYFlDLf8nophTCNfnt5
	 DQY/SCkeUNkaNmX7QuNA1pWESJA6X2vfDSogfnIST+G9IHcujs5rr75eTZWdnHS8TcnUr
	 AU2RHJNk/mQXhF+ff+Y7xbdAnW7AdeKypXpGvCQkrzVjYR0V8ud5A08nUUS8+euG7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOGPtzyK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYtDuAGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C00A606A685
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C00A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOGPtzyK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYtDuAGk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7ONgK3749543
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:38:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ttoeQR534J4JpfWe1polrv
	XlWGyX/IHtmoFv3ap893s=; b=SOGPtzyKvdXWenczUw6gpMFY/XL0K6xbO7MmpV
	Ogjjb2q9FZycbol48ZIIgRo+yTVdtRj2NjlHENP6KYaMHzCDhcBC2vCOGENxwqrF
	Q1gmkOHb6ab6+azoBmzohfE9UMtQTiqR5XO7xJY03/KGutxZfTf0yZXZOAf4nYsx
	/r4tbJalbHPeIKapZT0vaGnyIhvq2bpbKe2HFiw//xtL3QMPA+7JhQ1yAQiBvjwV
	InOBxv3HyHH7jZNNyoNqjl18htAVCT1hF9VNnmIO8Llvi+kL0Ng30V+JiaQl+WWQ
	EwmETv8xlRLrd6iItrW6bjhDtfYybZDgOwQ2hXgkWOrE6Qug==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgh31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:38:50 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990ca9607c3so923196241.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895530; x=1797500330; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ttoeQR534J4JpfWe1polrvXlWGyX/IHtmoFv3ap893s=;
        b=DYtDuAGkgwa0nRG/jPxqXht3ZZ3kBSbZbS+H+2RP42IM+qVFwoSmCFBkCEODdnUsqS
         PJmad91GqoE8VVXAyrcXU1gWGJua06kBlwlpdsJo5ukJKfBycmLdjPGvUrpL9JYUMRWM
         2Cb/tEkhtJv/sQFkyn18iT1CA29MXJVY94SG1FDdS6AdsFnQ55aPtGEuTsgcj7M0h/PS
         5e7I+lbovTAYCseDBAdVcDIqbuMKMrdaakawoBhUwMsIfbjlPObWNkUZcMCj2TnZJzcP
         +ZUX2bZPAPzS73BKtmqrP+zEOn7/U230JqWL2/WS0f0td5JxqEmUKvfyUwBAKKqoOVqv
         nABw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895530; x=1797500330;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ttoeQR534J4JpfWe1polrvXlWGyX/IHtmoFv3ap893s=;
        b=E2HefJomX9VF34tX1Huddw4IxhJFxbgxVJTp42rm4Vbxf1f/sgSLo/gLfGm9/XHRP3
         Fs4GobeOC+TLx80coZ2b1fvZMJUvxPoXrjNcd0obVC5fysxlCeMObrD03rHDYJiJRlrk
         jVW7e/K+deja6Sv2ARblYQ1E4nnB7Kp/yOwhMY6iyO9H3orgQP2E1u0fWXxRdlrw3Yzt
         Me2O91U1TfS7FisBHuIYc13U9gdLJCrHvVGGppmlp0Gs2oz3sLdLn5asbitTF59ohQ4Q
         7p17IMCpJP4X5quqTiPrscm7ttT2TiL1km7tKMN7jBNU6HD/v/4d2RHdtzBjBNpN171R
         Xtog==
X-Forwarded-Encrypted: i=1; AL+hErHKWly8gnfWBe/ssq7K1yFUREilpevuzC5i3+qyHqvvM/5yHBo8+ND0izdkaUOOzpnMMaXG6Xg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKzuTp/PWQF/2fI/gZ66gvI94TB4VClIW+I1iqfrmCoTCdcruz
	oJ19nON9z72y5szDPOEjQbhMhaluYrHCmtCT32FUhQSUDah0pJ5d+YLRsN/2Z0XCPxH2BSNnp+Q
	D4v0GOKXcg73BhkkMblMZFpFwc0ElI0/JjSeao/8weM1UgzAM7pSM1YOt2HbD/xgulfo=
X-Gm-Gg: AZFdTZeiIBAukqZ+oIErIZgQ3/4re0mOuHWRWltwyPrA+S/Img4nQJdFYAW3Cy+efCO
	QgRh9nVfKDkeJTzbEwxll5bSvDvCQ8EcnKyC0DL7zAh7TkwtrPUqkhh6H32h6w/ylc1a3Div9NA
	mxjqueCHzmp5GMH0+kD2p9+yzr+mWq1ELqFWkyrZmhMUjKkrkfKU4B+50KKDQUKngFU7mKxR5bE
	lcFw/jb+PVwv8vqyatlW8HHFIc+K8IZRCiajPBdQytJxSutY7LmXWzT30S3OOTaw6U2+DDyiyS3
	2RzVgk8gJys+eXb+M9u4FSNrDfgbTRhfbD+7d/p1t32WLHxpMnHgB3xt3gI1tKHMmdItakhwRoQ
	NMnDFdwakcbVaBYkGIlOld1CtJs2cwUSxCRbuRgVBMMeD41pRYeL41xlOZcyuZFnBO7Glc5Lvxz
	QpXsZlbynmhCqo0SUmgZXeRax26/wCODAKSK3MSIqKAYWTOkTEnBTujK1fThlz+5k=
X-Received: by 2002:a05:6102:5093:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db48ad531amr3691353137.3.1796895529860;
        Thu, 10 Dec 2026 01:38:49 -0800 (PST)
X-Received: by 2002:a05:6102:5093:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db48ad531amr3691335137.3.1796895529409;
        Thu, 10 Dec 2026 01:38:49 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm996339f8f.38.2026.12.10.01.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:38:48 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:38:45 +0100
Subject: [PATCH] Revert "gpiolib: remove redundant callback check"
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
Message-Id: <20261210-gpio-get-dir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACRzGmsC/x3MMQqAMAxA0atIZgOmiBWvIg5qY83SSioqFO9uc
 XzD/xkSq3CCocqgfEmSGAqormDd5+AZxRWDaUxHhhr0h0T0fKITxRDxnjWgWfqettZasg5Keih
 v8vzbcXrfD8/DvHpmAAAA
X-Change-ID: 20261210-gpio-get-dir-no-warn-2b881f47717d
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, stable@vger.kernel.org,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1492;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vZcLOvNEFC3xsU43Sp8tmpsV5KQH2exRNcndCZZx4i0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGnMnLlnlcCjEBNEhX1tLtKUtgwSpaRm75GiW9
 utkm9WfVCCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxpzJwAKCRAFnS7L/zaE
 w6p+EACaMCZ7sDgm+EyjqUknLmdWg64nbZ1/uUaCK291kqj3AWzWKI+BGGVbmRsb/7Zn6Uso2Z4
 Hwrwr9btq1EKIfgo8pN+K/20Qi3SNnLwPUAxcotKMtt02gel5a46CXZKoSlxja/daIAB/U3qmTs
 94dWgdWJy5JDGgibsQsDTYYYDqIaRcddeTkyur+7wTvLjjNlTVgLR8sdDkTJgILEJgB2uq06Bea
 6H19njtqO5o4nsrzdnlaQtJM5d+l51cgZBFgzqkpSVAwZDSTznruEUVH1oJbk/MXPnCBNebY4Fb
 tyjHcjtPCNYxIYeF682oGw8qgMihZcwGClxb9Z5EYsHopvwoA11M4GRpA+OehqFKgNbHtJEMGla
 M8Gtb8AEzaKR8HRDDG21J5d8N/qd02Mb7bU1F4izs/KqTuqJKQxFa3uKeJHL2ALA5lo/iZKUfeU
 kZMpls5a/LbFhgmYYA7a4Ht9QP5/bStt3V5V0tNe9QZZvtoeeiJzpgia2hltoWLBXIBkJJ9hPoU
 aQ6VIc1WWKeTvLCXORxoMBbK7cCyZUImUG/9G/ZV8kXupZytGhNOWtXFT7XmJqEdFD2HN1za89v
 2XAutPTAiPZgauYhWPKE6lc6aNIxVyEmyZRWYOuxnfkTOf+DyYgAyyo/fO6Ee21zJYUOXhfElVE
 HTzEdUzXy17ffIQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX3fv9Lk3g30md
 dj84I81JB1WSMuBHiVS7VL/4cRiG51312f+Fw6GioTyGMZKLkbTHdBMgvIjxLBCA7/P2KB4UJLz
 y4wiZyeTf/gPHA6nF3VqNBF40Y5vY0Yk/gKWdWW4g6A5p5Y2SLXiPnQ+61h9G75NS6XfilPke8C
 EVJKLmiuZCsTF9Irey+poWOR/XhWkCdxniFFeijHjrFKcZiqa/buG/M/YoHpGOOxAhls/dFoyae
 vIJTM6Qfz2CWj8EFN8zf6MHd9aPWFDeA420r+oJsyYK8k9N1wMhN/482pusHu4Y3PaDJMYSo0gE
 NZNpD4vjVhEjYzVCcRTk/Oe9nNzC1qZqoOzZEJMe+2aFKyVWFTwmsi91jxbHrtQ6taF4nkwqktm
 cuwxZxeq3H6ugUDFNfXleUS30TFFVDg0p6/WWM4Hapums5aEi7JM5YPtEWVqsOJN4ln2o4ERxNO
 m2rg1ZRP+uIUjrtQEdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXyAVXgCbxXC6o
 0zOQsOEAJPGZ6Jg8BCCwCQdytYAbuDE/w80CHeNkJxE2GmH08oNXLzqUv3Z9ZWXwqkXDQAUB/Wf
 2rrwM8DNoxjBewndiHRJoP6BMhImjS0=
X-Proofpoint-ORIG-GUID: Hj0z-9gHSy1sa2kre9YbqqrBaC3hHtoL
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a732a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hb--XeXlimBT7yJYhVgA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: Hj0z-9gHSy1sa2kre9YbqqrBaC3hHtoL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

This reverts commit 471e998c0e31206ff0eac7202b2659698cf9b46e.

It's become apparent that we cannot reliably provide the
.get_direction() callback for all GPIO providers and external users of
gpiod_get_direction() trigger kernel splats due to the WARN_ON() in
gpiochip_get_directon().

Restore the non-warning check in gpiod_get_direction() and simply return
-ENOTSUPP if the callback is not provided.

Cc: stable@vger.kernel.org
Fixes: 471e998c0e31 ("gpiolib: remove redundant callback check")
Reported-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Closes: https://lore.kernel.org/all/20261205165253.4264-1-25031212351@stu.xidian.edu.cn/
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index fe2d67c5f8a47e8fa2c4fc4e7cb5e548480852c8..844b598c4dfdcc35768e1a9127f9d0e996875374 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -478,6 +478,9 @@ int gpiod_get_direction(struct gpio_desc *desc)
 	    test_bit(GPIOD_FLAG_IS_OUT, &flags))
 		return 0;
 
+	if (!guard.gc->get_direction)
+		return -ENOTSUPP;
+
 	ret = gpiochip_get_direction(guard.gc, offset);
 	if (ret < 0)
 		return ret;

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-gpio-get-dir-no-warn-2b881f47717d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

