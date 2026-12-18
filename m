Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588682;
	b=xHfM4Fu+Rw3k65W6ycoAT4bhYVOSoeMWWcoRrZUFuRBbCqLVwRUAMuKoQILG5FASpwse
	 nuQ+iYX+MCo4EtzMEahaQ7cZ4vySIC9qszqAodawkrOVc88q463BWn+61i5HJsx9++k2/
	 J/t15IAbjUVhs+g79GnvgPT5/rHUCENq0DKPWUY4lRZDHRxo5+SapVoKq9+Ux3X6op1jT
	 4v3BQUD4XRRI+WJWrHeDjikQfOOpBhyySprHdRanITQgyX0NEMSVNjDAQO0iZxq34uViu
	 iXpKcfExusRJ5ENUADoRt8xVrbx3VkWnE3rECZc+TW2VRR9aCU8G1F5EwT2JkT9EsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
	b=WCKLPXcuVJdUMW2GjtvM7M+gOfP8+quP9fR5ucZvZ9KcArYKlwCc4zgUno4MbShFHX8d
	 VUGXc8vAMMWh7kEZnGsLcnTKRLPhrxvkXqFpuzCGRblY991sOGG/Y7p06saQhhHYor2ut
	 76Ysl9MJHEJz067fiU/T5X+FOEF7Ojkag1244S+aFRTZl79dPtLZZ2Xh6mdJo40sFX6Mx
	 T7y9SN+INvB484Nu+8KQPv1yawJ0nPRfjVoAmhLbZOOkenk1eKDtRWF41Jyv+u1jEp9GG
	 IurhoWB7xAAa2rR2Ehw3zhXbo7P635Z4TZVWJJDX5RzE87lxd3UEROqJ2TcZzdurQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QS8akVLD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWDUGmg3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2456F606A6B1
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2456F606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QS8akVLD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWDUGmg3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsdP2852072
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1N2FC6tUAREK4xYcrBwS6l
	kdeJ22Z00cuc7TThNdA9Y=; b=QS8akVLDxTsMOzP4wQlRfEasrZ6lh+hwMYQwim
	JVK1zelFf5dEshGisV+pLLE2yVneICy2JjulHJ8wLc/clHA1AfD6L7ztsxST5Xx5
	Q5CehSPzJKbdSIve7vCNc/RaW9wl/qwDOOovZx3A5b5JVIXdiLL/25cfeBhPBvUd
	T39Le1NKuDd2CloNyFQUVGTux1m16X0TojfyGOOeci0lozLNPs2lkh+05NgALCQS
	nOq9M/j57B3b7LkJVpCdtCkH01k22eriKfK879xPPIjzgnBaiUADVstiNUcuQgZm
	3npk0SF4tptyNu9LA2ceX7ARMqAEIkFa2ico/X6rexgAP+4w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8w81-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so337948385a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588678; x=1798193478; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
        b=kWDUGmg3L/is11chYA0qWahzdpnikIMtloIzyVX8RwSWj3LlYzTdKfqTBKEB1x0KoV
         S/H9P24SYQYLAK7vIBgC2GWJpJ0rRk1luyR7fwjg9nDUjw78OLXTdM99potp7anOYtxj
         PikO+GddbPdFJ1z/TShs+maMsdeo1CB5tLXL5CfUET3WuCnSmqTqrp4pj3ByhWnDEv0P
         OPX36bNNNdjCLKYVp+tnU98qYYRhyz+kq5Biv5Tr5EuGZ2ak3aw9GRZfpu1rxovE84dG
         WFfGDRPUR5X5YExloSpvt16s2QWF6kPWll+g0G/c1u7c/l6Zcl9osx8Pmk77ncH3O3eh
         tQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588678; x=1798193478;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
        b=IQ7pbWPslI9wWdTMJo0bzRLRDwB4+HfWk9f07pPHWs5fn9SOaGi6OdCGXjaM8L454o
         34pF68uQI5E8hShrAZz+T34QfFQURljs9zXH3dzo7MLEjSQ51KN77SdAUAXr4JRO+1p4
         8nK+oOWftl9YwH+VUNVskwWrcgEVMfyjG2oY9MaDhFNc8hsIwUUr9IOFUetrf+Si/kjt
         Kl425WdmAcDEeq+BcbnHeIGRj/BIJD/dwVvE60uLnXg9sHTk0NTFmfYFe5HMLf8B7d6X
         jTHHr2Tnz8Gj/9NAnUjaJQ7DC7LYKPXAeOMsZuQRsGCK8RZkm/xjrH3qcO8kADWiXjB8
         k4ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFl9m1rzOybaAtxKdKS6YCdvxgysdPmtJYiIoTshqRssYUBB+ymaTT+XV9S7feRbgoUBpW2c7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY5hgyzmO4/cODaqlDTGE2q6Q4aBo4h/5TEMxuw2dA5a2tDo9g
	UPRYyNJ/vseIFoJ+pe8V+6+MGZ2eWZ/TyXkHPfoNXy7F2QlFGrrVno0fQS2CHWuf8JPrnfQd4vX
	qQml2LGw5PYIZFVk9ROTBwAFesg/xtKxYCGqPGqZ8vZm8yqlGlYmBp5zgkVw=
X-Gm-Gg: AZFdTZdHZtD7ZQ+7ujeSOSdgTY0WPNITgsykaQeLjCdeOnqDAW7j2u/aQj/jhO4h0E5
	RbVdkijxSldOhyEnlQXP6iudBOIhtTlHyCBYI3HKabiuyTb38AF1yHyS7pKus8B3w9hSbwbNm2m
	1ij88OhIeuJic+STeym04W8ROt/r6OzqFY2TVY0Aj2YFMhZFOMW2j3ZW4D9gNHoJZn0f7f3ssZG
	+X9A87HVscV4eo2yagyf4HBIgeHEzd1xQZTvOD89rk61pvuXsj1zuiH/SsjfVSPePgk5VGu7nEz
	j2mh0Zl4e8wB+Hw42gZmOf1i0AMvL7Igxtj/xhWtICVE9LyzopPBEVwFFYU7QE97nEw2LC7bLe/
	TRRPcArbDBDCsyJz42I14t2TcRsNckTzbFW3p8Mdg1MRGFG9XJ1w7UG/IdZftDQh1VhTUGMxZk1
	NS7Bh/kODd1ovHj0AVCuN53ebDkmfNugKC9rmV+0uCP883/C0Q6Wzw6sC+D/Ny/1ZnbRqDoF7bG
	Q==
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr922430485a.75.1797588678473;
        Fri, 18 Dec 2026 02:11:18 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr922427285a.75.1797588677979;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm13191216f8f.16.2026.12.18.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:12 +0100
Subject: [PATCH v2] gpio: shared-proxy: make the module built-in if
 building the onboard USB hub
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
Message-Id: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAL8GJWsC/5WNQQ6CMBBFr0K6dgjTohBX3sOwKLSFRu1gRwiEc
 HcrN3Dzk/cX722CbfSWxTXbRLSzZ08hgTxloht06C14k1jIQl5QIkI/egIedLQGxkjLCo+OgvM
 9TNwChZZ0NFAodcbayboqjUiuMVrnl6NzbxIPnj8U1yM74+/9tzAjICipFbqqLI1xN2LO35N+d
 vR65WlEs+/7F3aXkojhAAAA
X-Change-ID: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Chen-Yu Tsai <wenst@chromium.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>,
        Arnd Bergmann <arnd@arndb.de>, Will Deacon <will@kernel.org>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1938;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2uZOujc2csyAfKnrAmxQNDnLMqoNaKg4SGcjRD9kuuY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQbE1dFwM1Y6+mOm8UjiFo1FUHGS+6eubBrFt
 cdK8FqUl9WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUGxAAKCRAFnS7L/zaE
 w/6oEACA8TFbEajDTZHleHffSgGVB0+pHT2F6pJQ1wELKjGbe+IVmQp29I8umNGGx6ncme3QEsz
 WB0h03ZnpiiqXUl6/RU55E7vLFRvX9Q5zJdAS97/NGhJqFqGxjoBbbzarNtzaSbvbogCovBztZG
 idVM1AARwRytu5tk5YMZCEIwpmd5WiRmB6ZG1wrNkUuWZK8se9sHNYdcjAb9LNJEdW67QEsrmgG
 ToAhM3svJ+av7WqclXLs+rTz/qRwNwiPOmPA3bglbR7Th3xYC5ZnNkELOua4tTRpZ6S+5HyeY6M
 0P19/rareUehyRap0QkqHaT2WkLKAYSc/QMQET2TlDp3YUG+d8WXpz4Q857BZjeF3d8wTp9fBCH
 9I6TPsXdkmeUKfuVQa3ejMPR4gHhUgiqXuWcK0jPM4CZ6InJJEl95cXbtGCOaCyNrgiMBNCFVth
 gMDxaehrLaGq8CA6v00NlPld3ZFYy5+1j1a7x9M3lqaJEEJj6Um+XM6YTGsmFgLjpjgNF78tZR8
 /eeROkO98DqaGyotlWLMVlYxySh/D6mzemZrNLwwDKaE7IlyGpcHvAvyr4rhPmvBtH+i67T498X
 JNS2ogqLzVdpwg2DlyxIruDc/Hjh3UvEeRM5YnqTwV7+k5vD5vSWFVY4xvI5ocImKzOwE9Gwzq6
 QmrsPqPAd2rGTMQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: FfON5_cDD8eLk_TWxXW_faXCuJdsbd04
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8h2OrETvG5bz
 5YTf3L1FLBFuyl79Xa/q5mRLoxYrnku/fidxhfKCwn0kQGtTMoHWWlv0OZrGvmS1Oau1gkRxaXV
 6+mPbQeSHG7ljUQUPEAURrfMPXINzCo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXxU2wfH9VtC/D
 so+hqX2AuIqho5yemo5d1T9uXdbkYxsMND8txIONYbSm12rp+9VVyEBQb89ev7OZYbZABmE1Ccj
 tWa82JhpOaUHt2wFtxyQHsxi3eEHzX2L9/SR5qGJnEvgi8wpzQRL1RxHJH/sDSDQRn5a+zyiiDR
 DxV/Oa1i8wije3ppmZJGIAUXYyY7ymXpIeMDhsseiWGZNPfzBzJLDC8hX1xZeOV+IdVtlK8fEL9
 /UG9Q/9yp2aGF1HooS+QM/6ttMzDB8S084bnmLL4NHExv79XVXT0LW/x2LO0z3/xjYV9cTuiDPA
 EkouFrGas3ZsaE417NmhVGCyYQFn+TqqphOFQuZ27+rQMZfdsFRMWsGKclXhT5eyv7m5SuugdXh
 FkMNvSBvNR8y1XuFpVHI8dyte3Xj8ZGhEuOr+vk+qBGpblA8LbSWPGUpRFi/GXa9+urPWW2TxVf
 10wCIe6ZPmtrBYcYl7Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2506c7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8
 a=bSWYRtQkPsN6Q-GNILYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: FfON5_cDD8eLk_TWxXW_faXCuJdsbd04
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

If the onboard hub platform device driver needs to request a shared GPIO
manaded by gpio-shared-proxy as its reset pin and the shared-proxy
driver is a loadable module, the hub driver will enter an endless
deferred probe loop.

Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Cc: stable@vger.kernel.org
Fixes: e992d54c6f97 ("gpio: shared-proxy: implement the shared GPIO proxy driver")
Suggested-by: Arnd Bergmann <arnd@arndb.de>
Reported-by: Chen-Yu Tsai <wenst@chromium.org>
Closes: https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com/
Tested-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
FWIW this could work as the alternative to reverting "arm64: enable
HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
sailed...
---
Changes in v2:
- Don't leave 'm' as a valid option if USB_ONBOARD_HUB is built-in
- Link to v1: https://patch.msgid.link/20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com
---
 drivers/gpio/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c27681e7c750fd8dd60f0b72240feac1..2c046e873e6e51d63a948e5f202459cd50e4ab3f 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2223,7 +2223,8 @@ config GPIO_SIM
 	  driver.
 
 config GPIO_SHARED_PROXY
-	tristate "Proxy driver for non-exclusive GPIOs"
+	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
+	default y if USB_ONBOARD_DEV=y
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

