Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984055;
	b=WU6JdH47HD4uqGoc3lCV7/84UefBo1pJpw+VgtSm7ynGHy5HnSdOu5L5/DUQktV7VHw4
	 FAEy/nuL0dh89gT6sCThngRToVDQ6HEzLwucDqdXgaONfO3x1RmxMCD6uyPkGr07p5G/f
	 4dClkP+COYZGDtCvTIp2kQuMqxn3pIcoFsofnVhktU0WEMVjE6GZL2WIPDtNExuVCja/X
	 ZKMG0EJtlwgYNMK5ppC0MsnDZGyLrbTX9Oz9Oi4kMv9oEQA/Lx1W/+vyWt67MsOI7cO1D
	 H9FhETOOMtlylhrM4WGCe3pPAmF/hFmjybuBaN1JOj3oPQibwVTG+9UtyGgfG7Afq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RRdrYTEb9t1ci4GGDmeaZy0MnN6ChEEv6STF/FAauJQ=;
	b=Pmw58wD63ncnDfFUYywgP9Q4BUDRKghVR4JFGh/OnUeFnu1ku9aP2Q4d0NSH3BD5of/t
	 LyTtfBZxW8vP82kcDzRS+bsOJISj3vMiTKko45gfG/koouUkv2cWC4SzYaURvrgG4ZM4+
	 //hl2kzkxNRUX/NDc1oyDowPhdMqxVdTDaSU5l+MDaIpkf6fYFz01DdpjtJUWzq7F3T+J
	 DVnaYSO+vuA1KX8rN2pPqCK93vhVFg1CU0429+niTgmaivUhIgG5eKiGuPh7g8PjnEImK
	 DbZ8b0AeA2nYbBphknL/wcmiqiH5UvNU8G3moWHYqh59BjdBFSKBoZNN9a2ov5UYC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KifJBI4B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCOuStUl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A9F606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A9F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KifJBI4B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCOuStUl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pq1K904772
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RRdrYTEb9t1ci4GGDmeaZy
	0MnN6ChEEv6STF/FAauJQ=; b=KifJBI4B0NI19ptuKWuWTncWUsFmI28bgny0lX
	rRrqAiPpPwkmyrCTU02ntAI1dIUK1y3xDXCE3LaDcSZ6zefiAMQztP59DIsc2nAv
	3kQYEMcA+hh5DX9FzQ4aRptoeEtQoCGw0bVidHjyBvgh17SF5ML8+imixAfANBAP
	eRcy7XEtmMGL3viyexBwKD+IkJJJJtRcJ/UtpsiEUX0Qu7zCKM4Fqz+Uezos4kwI
	5T3wEVeaby2BRRfQ946oI78DqrgVFSz2+8oOfYnJw2H419g/2nxPkRG23Pq09CV3
	VHoPUt+GkeYLjc0jW2Dmh8X1Ux6vlKOsfY8VCxL4nkm1VseA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9ydg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:14 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c950b47ffso8154911cf.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984053; x=1797588853; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RRdrYTEb9t1ci4GGDmeaZy0MnN6ChEEv6STF/FAauJQ=;
        b=aCOuStUlBYHGWzEyOqYOMuzeKBqvQEwbwbtYr2Q3Vg+0Km5OuAO4TZga36NegEndKf
         VIkC7gE2LSq1ODY231C995sSqIVsT2mPiAbfTvWQKo+c2yAMIYwSQM46lPpyNUL5kDpn
         obEVNxZvChHeRm2FNCUuck3GnPoyL3veqG11r0HVkTf1D5cwWsuAA9HvKqG+7YAT172K
         JARa9sCaZMPNBjk+9MW37lN8LqZl7A0J90dMX6YMYopLojF8cnd+E8wOYi8RjOZ0NRSe
         zs/bTqefjsJZAIDVKrgo0WKmesMoTAnbs8Av4TdzuktBu2ONbcX6XVLycbn6m5KrS+y9
         BROQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984053; x=1797588853;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RRdrYTEb9t1ci4GGDmeaZy0MnN6ChEEv6STF/FAauJQ=;
        b=VLt87pUpwqXs1X6Yl4Hk1X6MVb2f5vaCyR8Bcw9UFuz/ksNy/qduBojanIXlmAoW2N
         tCGptfUrj0lvu8+lc0E5kqnV/XXI8fUsVoX9H9ndUsnDu6gAVLB1z/8Du8RZaZ03VBe7
         7Ykufd0U/Sl7RD+gxzpBbcd4d9qgxOEUNdtftKFOTMIe4N/soqI14hr4NZkw3B1fwh6w
         uRD7zBvBoqTdD0ES1AzXfzuU/wvlNZ4905RWslu7+fBrlMCamyp1rwJJD905jCoJDyG5
         G6L4GGpMbBAHmqZN7OUwGn2zJrzUQpaBsZtEB7VaU4Jxn+9cFOtmPsvjsVxc/8hltDZf
         E/4A==
X-Forwarded-Encrypted: i=1; AL+hErGDynnLAbKiIkS0HXSuOrswpQpEdPmvnKjbP0J2H1XcHskQIBtFeUlp9EcCsQv1p6D0Amxp/VA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ELOLRR6nrNp6H+x1qNstnRMOJmm29RXnKprBsf0d3wmOPFriM
	+kxF4ank9QFrbWykAgH8Lq9bmWOLWhplGzaOn+N/nJstSUMlGBIsmIweK2TRt0a/zPSBDaKMM24
	aiL9Bor/+LJ+F0m6AdebQPGbKF2DwpexfuMAGMgSJqo6iQm20bXsddUgJCPkAQemZYXg=
X-Gm-Gg: AZFdTZcXMVymoL+oqmemf1kwqLVSwEEMvkClw44xeHSe3yj03zfnOX78Rs7fYNGtwUf
	PJl3AF9firyRYqRdyESSq+DncdCgRIAnj/QQhkb6kHOQOWHXt9yvUYCff2hTAfaOY6bklbop2ek
	0H/LCaUOMWia2V2vWtcJMIiuKrQuKMXrc6zwXO6KhFeze9pO166PrT7IpxAJ9sHtFxzQbIZqJV0
	WPPMazhwID0ZO3PBiFDDsdFISBiHpSDK4NDYFklbwgQ4OLroGR53gPO+9aCyOU9Cd4Fx0waZN/0
	f9AyUrq2FVCTs9Scabq6/O7TTccUWIPJ9Y1P03NUoVE7qgJOz2lIG/Wmf9mjmqTTYEfwM9L9lpC
	+Wi17l3/2tNxnqmI1Rk5vXAsBNHlheZbs5UV9Mh20T+rMaH/5bdzy/QsWMJy3DW8738gqPypcL2
	8z11h/O6NUUeSAO3ahuB66ub2K9ZAAIFJGrQEh1QfBMOf/VvqGNT0k9Y1Y6i28YBmSNt30h0a2b
	A==
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr36304071cf.31.1796984053386;
        Fri, 11 Dec 2026 02:14:13 -0800 (PST)
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr36303811cf.31.1796984052730;
        Fri, 11 Dec 2026 02:14:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm30881625e9.1.2026.12.11.02.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:14:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/2] gpiolib: don't pass -ENOTSUPP to user-space and
 don't warn on no .gpio_direction()
Date: Fri, 11 Dec 2026 11:14:08 +0100
Message-Id: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPHMG2sC/4WNQQ6CMBBFr0Jm7RCmIba68h6GBdIBJpEWW6waw
 t2tXMDNT95P/vsrRA7CEc7FCoGTRPEugzoU0I2tGxjFZgZVqSMpqnCYxePAC1oJ6Dy+2uBQ3Yy
 hvtaatIU8nQP38t611ybzKHHx4bO/JPq1f4SJkNAoq+uTMczUX3yM5ePZ3js/TWUOaLZt+wJl4
 a9nvwAAAA==
X-Change-ID: 20261210-gpio-get-dir-no-warn-2b881f47717d
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
        Kent Gibson <warthog618@gmail.com>,
        Alexander Shiyan <shc_work@mail.ru>,
        Alexandre Courbot <acourbot@nvidia.com>,
        Andrew Jeffery <andrew@aj.id.au>,
        Russell King <rmk+kernel@armlinux.org.uk>,
        =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cormier <jcormier@criticallink.com>,
        Andy Shevchenko <andy.shevchenko@gmail.com>,
        Jerome Neanne <jneanne@baylibre.com>,
        William Breathitt Gray <wbg@kernel.org>,
        Michael Walle <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=750;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x1bEV1AFKZHt/Lo9WaIMxv7KDhcwJKcTff0fD6GMwxg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG8zyvqZbZPr41imwyzWbuaYQS7XgrcTAItR3t
 ynYCwYb70KJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxvM8gAKCRAFnS7L/zaE
 wxeNEAC3bPEBy5eGjEIuFXoPsu0p1Gnd3jyOxkmQEKE4hiJFVSK1NWYfIe3l09dKS32iue6gHiH
 Bw5GikDQqouGa0zIeuuWolO2COFMETh0YEEigiTUcQaK9kFHaCA7jtkL34lseKv7KW11GA/T5ps
 DJlN6iOHj9+fK0bJeNZstUT/+9d9Awpcja8yGGxBe5lun336fpboG/hpyLeFVXIlpgL1Sj6KRJ7
 6fyAFpwGSwRtK3qC32rje+2HJK8L1jqch7hbLWBXh+sGz96R/DCaYHrSI/SaoFIpsIjm4ftXn8m
 qpbWZZI0YJbu1szkkIBs338/RCxWTK4ldhtPm7x/y3IxCLnkbFKyOpfN4iZIqUMINQ6KToUuJZL
 VEJYKrEaPOBaI//wgc5TATJF2maR7QKOTY8b7ZYYozh0aRjGOjUVsPVYg5dRyq2T8+E5gZqP+qh
 Y3LszjPoZMGhtpGmfcIOOT3TMHWC8pnXcX9orS75m1c2b+tn6n16PYTVwQcAH1UMksRLFrwFPYR
 9r21JWgILK9jnVvZH/Kv3YeiEfz/Ug2Tz3z46QVDP1jA3Map2/Dj871ZWZEIrszx0eFiCMv8807
 5pUKbdJ0OWUrRCaPhLXE//2H0QAmX6h3RPdPpGsQYW6ERPVwMqUuVh9pj8Ky3lDD5mIJ3OY0VX4
 pUkR7gUhWY64V+Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXwbPSfTqCozRj
 rI9h2otOwbpBfFQPdw9JGFKpcd9Ucuvq8o3RdlCTtQQ/8pjUiBiapDUpn1NAdloa4qCzfjmX+Po
 Ac8UcSDGbGp2ssj2CCSbM+UgbufZ58g=
X-Proofpoint-GUID: YCdg-XXYfWhCuWswle2LytfBF2HgFRZk
X-Proofpoint-ORIG-GUID: YCdg-XXYfWhCuWswle2LytfBF2HgFRZk
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bccf6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=2pGFk3KREiMbc17ABowA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXxWHlsfUp+5CM
 VHswGKQgrhueRd3TaX2P0bXmQXRcb7J654NfLG0BaWgA4VniyU1evm32Hw3GcjWhIOOqotGIJew
 +Gtl+rmTUv8o25ceTEvjluI5eKUxeZ17URO+p4koSN14MBSwn2mDmjE4/YMn4Cdw1znTLEL3t6y
 EOXy5m/39JYmAgNVl0i5SxM2NmHjYMvMk05qFgCo7SBqfuh3ConC5Shqm77xKSJ97WXCpS56+EQ
 qjqUZJzy7y8VCzYcFLCvdNkvEg1FDN3AeN7N7StHSOdAc4DQs37jXkkFSviXsUyg2fobGxzuo1U
 LZNxaIHhNS+q0qLET3n8K0RMFTjcvyZ4QR2IjJhl4ykOr4U1hR+Vpn7kR3AU21M0K5TF3kyTCk1
 7LvzuOtqzhxhv7DXix3Kt7WtdSE8LwphCLOZEZJcz3kxTixHYjkZVNABdz9rFtOsKl9ItN9DLu3
 r47BCmsc2EZWynzNODg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Add a patch fixing other instances of returning -ENOTSUPP to
  user-space
- Link to v1: https://patch.msgid.link/20261210-gpio-get-dir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
      Revert "gpiolib: remove redundant callback check"

 drivers/gpio/gpiolib.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261210-gpio-get-dir-no-warn-2b881f47717d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

