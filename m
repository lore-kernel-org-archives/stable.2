Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351635;
	b=D2PtOHRDGE03ZXWi2ZmAbXfjEjZ4eivtAiVpJc49dW+jzQjP7DMwJf1mN/JgPgT2VZXi
	 slWfJrIHvtGN1w/TIv4BVje3tLLUsQ4PlYvWG0nBSHYCs5jRSH6M3sJVkVcUeqtqXXYmk
	 JJhYXSxpkQoqw74fem6Yv5D+Y5sGvFJcteAjpr07IsjZ2m8xwwRIENsK2bV6Nua/RrDMN
	 fVggW+4fhBTV39j4EJe5VOzUYYMfe3tx/Snc+e0fWQcwFFGEE6UUm6zikX6/LyZ+0gnWS
	 6EYIKVDfT988R+m88ASVj9EmaGBUAiTiA1VhimWT+mlszP2hQ/Kih3a2xfv6CILDhQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZELR8j0E5DYZg2yX2N2CqaqzlIJNKgn86ixs6zJPbeU=;
	b=5advciT8+qyPjLH7iwOvRwin7EZR3nn+2EMPeXHDD0kPpNW4RqKswGOa/8wgrzmEHUmh
	 lAcwy8SiNo+Bij+Fc+6cVV6f9yJdfwCzgJmMJ3DMNpwxmBufvXwUY901oFKeKupAsuec9
	 hG2hWO3EL0yfQLWiPtyOme7BCwaibrKTvDpmRIrYdfLYr0eO6W/v65R4ef5Tz0QfA5e99
	 VN/1dQSqp8/ipjeOWy54bMr+z4+JLPlMvBP3mAwtCG3w7Ql2yFsqg16NLqE3RXFK01WMF
	 FDbpIGtm5e3AAC0Yp3+/1D+80eIdo/AzZrsNeYKeLCDdIeb+kqiFn5P6UQqJC+y6Y5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tfw9Gbl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+wVduj6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30AA606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tfw9Gbl9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+wVduj6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Sa7065245
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:20:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZELR8j0E5DYZg2yX2N2Cqa
	qzlIJNKgn86ixs6zJPbeU=; b=Tfw9Gbl9uMAQaotdSbCVYQvg/wx1x75L7MRSyU
	4Z2NrokC1mcgMAfl9ZPLutAZzpzjSXKyuBPavkVgdFZQ4XAkAdnqpeNpLdskSk6A
	iyadijXMgxMbDqv5OlD47FgA5fj5xFYvAudlBRCyueMKC7N42jWL4J/X5eDowSAw
	TC9rS5mkVb0px6ayKDiN6SEuYX4HZe5pXX/gUWvcbZigswD2+ofvcwhmZR4BUdJN
	8bG2ylRNZKgwh2kOtplQfzpA1ywTc1roG8dQfAH243TfwcwHQSwxXzr2xnzCqPmL
	rVT94ZiETnS137rt6Wj4rnxx+pfh2SR0i4XjZDZulwvehKgQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53981-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:20:33 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so812176c88.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797351633; x=1797956433; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZELR8j0E5DYZg2yX2N2CqaqzlIJNKgn86ixs6zJPbeU=;
        b=B+wVduj6gW0s1aozpFyf6tE2HMURVLuaQbp1jTZm0s1KQNOL9/dctxE5pernzAAhRK
         G1BLH2nI/RC6oS80DetUYSWWXSuO8unsnoo4vBwi91gYIHssIuYEj5Q/NmO9Twn1FNiy
         Kn8/49Ix5BjH50Vxepc3NLwdXrXCx7dsXJpYgzazlu6ohaLeM4YDztyacwX5pmDqWqjx
         O6TwlXCsalb1ltDgJj25rLTyM6Ln8JelC8uMCtqvYfYQ8bwGRiERXkIuPj9frEoWc9pA
         9/zBRLNGzyqvX4ZoYu8+NmtIrcEhsYLh368Wzpa3bc3BziW4eQZVYED3ZlbSl1S9iK1S
         BfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351633; x=1797956433;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZELR8j0E5DYZg2yX2N2CqaqzlIJNKgn86ixs6zJPbeU=;
        b=u410x/75BceJ8l5e47V7+LiwQ+BYAmzLWYDwI+69nujUT0Homp7BuMDirapWtYONwv
         ljYtKUIOCOBlupVODc+sM7DLoLURQ49tR5mEu/StfdP0i1B5hmqGIxl/BMKhFOAA3lmA
         jJMJyj3cr+GbsS30kfFhyLfQ3ddMrm4/Ft02nUrcYFFB592LU8QyTI8rCgL/2zcOILuX
         xSCYlpmXBssDy1az3sscvJi0GgErdfbmoyJb494UcLJpFxS9UlaV/FfxG3PdMUGITDLp
         bFfukCSRn0alnI9HslSsY6LJTEXhTnUkrOEW2IktRxZJ2JveLW9s9cYYpWmvswoBXB64
         JGYw==
X-Forwarded-Encrypted: i=1; AL+hErGK24T7iDNoX3fuwtxYuVIqJPxhLHlSq0cYTR8fCVPIHbTdJgcbk9XRQEbMOEfJIRDmkoGuJaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDB0OXKlFY5lOS3Pq0PbI+6PyrL44smSwu5lTNiePi8QiD3cGh
	/EoKXz1QNwEJhc8ePMMpjFejhXXqnq0mlWUo6/xhQyy41he+UJ8gdEX9Q27dQBaiNfctfn3S9jg
	g3O0Tv2zOS/bXf/jDMtQw/9Ajy+lLCyUBHMLFWdLu+5QmtUmQsjoeVkofej0=
X-Gm-Gg: AZFdTZfn+PiU/YMeG2Fqnz1OnTasXf68kf695H1PsZ7aajmdOyBt7KhGluX7mL8/MlB
	Qcal1BbPovZcJu/1OChLG0KHq9uskFFB30VO+T1TOTC5j23bfpHkpcJMr14ouD3n1NkKStnUnFC
	zFDPuqwWCPW/YAShfeFIwKDsggfSdf4SIqU1I+53Mttc9b5Dw6NbcSV6hFiwkfGjgw2o1Iuykgp
	4ClTuiQ2xCtEa6Csa87AqO9UkE8R+Fb2j4HkV+m1eLomDMz9VEvSpOohb+FVoqyNsBCJ18xci1X
	Ug3n8XYgFqQqpr1l0oncNRkStFCpCuM5U7Ot8wu7kSCDWh3sYBvc+F4DP4r8x8tg0kzGfX3aqpM
	LSTVSj+HfcovtQn+rUgg8bJo5fMCs2Td/N/5yUw6GqVqgGSX5chDtHdGKZt73flSOY5kcIpoL
X-Received: by 2002:a05:7023:e52:20b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b855c2697bmr35256c88.4.1797351632355;
        Tue, 15 Dec 2026 08:20:32 -0800 (PST)
X-Received: by 2002:a05:7023:e52:20b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b855c2697bmr35215c88.4.1797351631686;
        Tue, 15 Dec 2026 08:20:31 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm4681676c88.6.2026.12.15.08.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:20:31 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 00:19:45 +0800
Subject: [PATCH] pinctrl: pinmux: fix GPIO ownership checks in strict mode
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
Message-Id: <20261216-zehuang-pinctrl-strict-gpio-ownership-v1-1-e14a4dfb3643@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKBoIWsC/y2OwQ6CMBBEf4Xs2TVtg6j8iuEAdZU10tZtQSPh3
 63i8U0mb2aGSMIUoS5mEJo4sncZ9KYA27fuSsjnzGCUqbTRO3xTP+YcAzub5I4xCduE18Ae/dO
 RxJ4D6kq1yhh1rA4lZFcQuvDrt3NqVo5jdyObvvJ/Q+gx5gNprUHXRkLrh4FTXUz7bYliDTTL8
 gF8szFotQAAAA==
X-Change-ID: 20261215-zehuang-pinctrl-strict-gpio-ownership-160a02209684
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797351599; l=6708;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=XwXEYhrHfupWPaB2kGfEvep3OHJlCl/BqEjgOaU6Kt4=;
 b=n8gmIUzV6hr6q/RTdijdpCzLEIvzgQhB/LJUThmhvDPDvOX8ZxsqU0qMWd14G8nu7+5Haufw6
 APQhF5SaEcaDuNPCvzTaapcW6HZnOhI7eporAW15qlmAcGHOvP6MD20
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2168d1 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GRMscn5DGkBm4xWzlZEA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfXwBmxQmoPRDP3
 HFYi6Pj9PTODtLdg25fRWrvd6zoUoiOv9JDdXaj+jsbQBd9zg0YblZ/GtT/HiXE53JrYOOgiHrC
 f6vxAogWgpl80atVGiCDyIv4O0eRIQxjiYPV4NBWOpgj/JeZOfeI1fm8lcf7rEH0PpFJiNMVs79
 N1Jh+PE8eegM41qPcLkofnPxo4shogxtW1cW/BnDIkDlaTk57LJ8vqqMdbKQM8ykJw8AU8MHuex
 WJRxUq4weANKtaYfIaeP7OuA7J657Xo0EU3bh8VBj3d6TeNwWqH/AECKe1ChjjfYDRdBkejxQOC
 x0T1Hfe+y8yu1FBs5/SXgWE4iIdxkkHFMJZeYIQ8WiEGbVD/7p7bGbl42wfHd9pDRKe9j+Sec1A
 2ForrvwtWs6XSf53MKIIlPJW5XEY1jWkZQsLhEGKJJh7F/5Pzmr6HzzNp0XpoUcjdg95k2SMto7
 CYoNyYUqqIvLYJChLXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX/WnDdxPc6n5c
 bcmjXZZqIZOED5Aft9t6I0jCA+oSPsOrIywXalHkYVWp4M+3mo73GBsWnkJKM/u9zUenpn7nWvL
 5XEdKIR0s9d3AQmkbWB3cL4Pz9gtoCM=
X-Proofpoint-ORIG-GUID: PMM0Qgh8Wj5ZAHPpGFU2CZkOWLHP3OHX
X-Proofpoint-GUID: PMM0Qgh8Wj5ZAHPpGFU2CZkOWLHP3OHX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150065

A GPIO request sets gpio_owner without installing a mux setting.
If mux_setting is NULL, a subsequent mux request causes pin_request()
to set gpio_ok and skip the GPIO ownership check. Even in strict
mode, a UART driver can then mux the pin to TX while gpioset still
holds the line.

In strict mode, allow GPIO and mux consumers to share a pin only
when the mux function is a GPIO function. For GPIO requests, check
the existing mux setting under mux_lock. For mux requests, pass the
requested mux setting to pin_request() and check it instead.

Always reject duplicate GPIO requests and conflicting mux owners,
regardless of the mux function.

Fixes: 11aa02d6a9c2 ("pinctrl: allow to mark pin functions as requestable GPIOs")
Cc: stable@vger.kernel.org
Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 drivers/pinctrl/pinmux.c | 86 ++++++++++++++++++++++++++----------------------
 1 file changed, 46 insertions(+), 40 deletions(-)

diff --git a/drivers/pinctrl/pinmux.c b/drivers/pinctrl/pinmux.c
index 3d4d39db51f8..d8d5929c507a 100644
--- a/drivers/pinctrl/pinmux.c
+++ b/drivers/pinctrl/pinmux.c
@@ -20,6 +20,7 @@
 #include <linux/err.h>
 #include <linux/init.h>
 #include <linux/list.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/radix-tree.h>
 #include <linux/seq_file.h>
@@ -75,57 +76,69 @@ int pinmux_validate_map(const struct pinctrl_map *map, int i)
 	return 0;
 }
 
+static bool pinmux_setting_allows_gpio(struct pinctrl_dev *pctldev,
+				       const struct pinctrl_setting_mux *setting)
+{
+	const struct pinmux_ops *ops = pctldev->desc->pmxops;
+
+	if (!ops->strict)
+		return true;
+
+	/* A mux claim can precede installation of its setting. */
+	return setting && ops->function_is_gpio &&
+	       ops->function_is_gpio(pctldev, setting->func);
+}
+
+/* Return the owner blocking a GPIO request, or NULL if the pin is available. */
+static const char *pinmux_gpio_conflict(struct pin_desc *desc)
+{
+	lockdep_assert_held(&desc->mux_lock);
+
+	if (desc->mux_usecount &&
+	    !pinmux_setting_allows_gpio(desc->pctldev, desc->mux_setting))
+		return desc->mux_owner;
+
+	return desc->gpio_owner;
+}
+
 /**
- * pinmux_can_be_used_for_gpio() - check if a specific pin
- *	is either muxed to a different function or used as gpio.
- *
+ * pinmux_can_be_used_for_gpio() - check pin availability for GPIO
  * @pctldev: the associated pin controller device
  * @pin: the pin number in the global pin space
  *
- * Controllers not defined as strict will always return true,
- * menaning that the gpio can be used.
+ * Non-strict controllers always report the pin as usable.
  */
 bool pinmux_can_be_used_for_gpio(struct pinctrl_dev *pctldev, unsigned int pin)
 {
 	struct pin_desc *desc = pin_desc_get(pctldev, pin);
 	const struct pinmux_ops *ops = pctldev->desc->pmxops;
-	const struct pinctrl_setting_mux *mux_setting;
-	bool func_is_gpio = false;
 
-	/* Can't inspect pin, assume it can be used */
 	if (!desc || !ops)
 		return true;
 
-	mux_setting = desc->mux_setting;
-
 	guard(mutex)(&desc->mux_lock);
-	if (mux_setting && ops->function_is_gpio)
-		func_is_gpio = ops->function_is_gpio(pctldev, mux_setting->func);
-
-	if (ops->strict && desc->mux_usecount && !func_is_gpio)
-		return false;
 
-	return !(ops->strict && !!desc->gpio_owner);
+	return !ops->strict || !pinmux_gpio_conflict(desc);
 }
 
 /**
- * pin_request() - request a single pin to be muxed in, typically for GPIO
+ * pin_request() - request a single pin for muxing or GPIO
  * @pctldev: the associated pin controller device
  * @pin: the pin number in the global pin space
  * @owner: a representation of the owner of this pin; typically the device
  *	name that controls its mux function, or the requested GPIO name
  * @gpio_range: the range matching the GPIO pin if this is a request for a
  *	single GPIO pin
+ * @requested_mux: the requested mux setting, or NULL for a GPIO request
  */
 static int pin_request(struct pinctrl_dev *pctldev,
 		       int pin, const char *owner,
-		       struct pinctrl_gpio_range *gpio_range)
+		       struct pinctrl_gpio_range *gpio_range,
+		       const struct pinctrl_setting_mux *requested_mux)
 {
 	struct pin_desc *desc;
 	const struct pinmux_ops *ops = pctldev->desc->pmxops;
-	const struct pinctrl_setting_mux *mux_setting;
 	int status = -EINVAL;
-	bool gpio_ok = false;
 
 	desc = pin_desc_get(pctldev, pin);
 	if (desc == NULL) {
@@ -135,32 +148,24 @@ static int pin_request(struct pinctrl_dev *pctldev,
 		goto out;
 	}
 
-	mux_setting = desc->mux_setting;
-
 	dev_dbg(pctldev->dev, "request pin %d (%s) for %s\n",
 		pin, desc->name, owner);
 
 	scoped_guard(mutex, &desc->mux_lock) {
-		if (mux_setting) {
-			if (ops->function_is_gpio)
-				gpio_ok = ops->function_is_gpio(pctldev,
-								mux_setting->func);
-		} else {
-			gpio_ok = true;
-		}
+		const char *conflict = NULL;
 
-		if ((!gpio_range || ops->strict) && !gpio_ok &&
-		    desc->mux_usecount && strcmp(desc->mux_owner, owner)) {
-			dev_err(pctldev->dev,
-				"pin %s already requested by %s; cannot claim for %s\n",
-				desc->name, desc->mux_owner, owner);
-			goto out;
-		}
+		if (gpio_range)
+			conflict = pinmux_gpio_conflict(desc);
+		else if (desc->mux_usecount && strcmp(desc->mux_owner, owner))
+			conflict = desc->mux_owner;
+		else if (desc->gpio_owner &&
+			 !pinmux_setting_allows_gpio(pctldev, requested_mux))
+			conflict = desc->gpio_owner;
 
-		if ((gpio_range || ops->strict) && !gpio_ok && desc->gpio_owner) {
+		if (conflict) {
 			dev_err(pctldev->dev,
 				"pin %s already requested by %s; cannot claim for %s\n",
-				desc->name, desc->gpio_owner, owner);
+				desc->name, conflict, owner);
 			goto out;
 		}
 
@@ -299,7 +304,7 @@ int pinmux_request_gpio(struct pinctrl_dev *pctldev,
 	if (!owner)
 		return -ENOMEM;
 
-	ret = pin_request(pctldev, pin, owner, range);
+	ret = pin_request(pctldev, pin, owner, range, NULL);
 	if (ret < 0)
 		kfree(owner);
 
@@ -459,7 +464,8 @@ int pinmux_enable_setting(const struct pinctrl_setting *setting)
 
 	/* Try to allocate all pins in this group, one by one */
 	for (i = 0; i < num_pins; i++) {
-		ret = pin_request(pctldev, pins[i], setting->dev_name, NULL);
+		ret = pin_request(pctldev, pins[i], setting->dev_name, NULL,
+				  &setting->data.mux);
 		if (ret) {
 			const char *gname;
 			const char *pname;

---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261215-zehuang-pinctrl-strict-gpio-ownership-160a02209684

Best regards,
--  
Ze Huang <ze.huang@oss.qualcomm.com>

