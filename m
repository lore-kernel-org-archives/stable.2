Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984059;
	b=gYCeb9WV2FFsIcpJuDlxAHZOTLU7t2TxkMTARtiIt85Wp3nK4cpWH42CayaW++DbCBEk
	 mb+ONcqL3qA40cbJcp/ndJZ+zlxkU/2InHtVz7nNL34bAzWmzbhcvJBzHB7JsB1S0gCjK
	 UT19TYG53SEzrbrhAsrMjE5RXn3FWVruJDH4b30IrAYmbVp9SRv2whkpkwpaRDQU0qv5N
	 yGsUubL/c3tR1kP8Mn35G1EosgjGwV2LQGZF/BM0khZp0shJFeuaZYppOIinYG2XFHI5t
	 pCU6ReAhKX1STkKXtYzv4jrumapXqwUIl8oQ35nbAnazvqnQpkxkSWwhG6MWJ963NYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=;
	b=n56tRkZA8oKM8g0ATSPp/hC+auiFQtWPJSo3Uj1Umx/yQis+QgiaqdNYaTo2j6WQNvCL
	 2eyLwupWug4EmvEfz/LTEmmv8yBG5wDwouOEE9Nh9eLeaqF13AdYnw9j6H30Ybh2cfTIU
	 CcEWwfouY0HTHbFvWR9EmP+9ikaQ0UWISXvFkAUDKNBllcHYAQpw5HC74jidMzSRflxLA
	 GM73p6rNJlPzd+NfRmuGSgA6rLS9XYIjOmR0+JQ959DbDkINpzgIIolfaoMV/0O3xWdb+
	 Uodi6k+vrFqYblAivRgb1ES6cMNgjIFrDnYO5tDP+S+N4YWJr9Nox1CJl+0c5Nwx5pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNDKBq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gn9zeDDL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D936606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D936606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNDKBq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gn9zeDDL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCJe074219
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=; b=itJNDKBq202q0R06
	cqF8WlMbCT6wpoWaC6xnaRLIMJABXeDOim9dhtZL4+EBpKPSJ0OLKHTxiBU+krGz
	XnPpmbCk0x7gbgsSdf0PBlsUs9EsHUjc3KmDn+zM/egRW5n/+QI9x7xYyuhM3HGT
	/xJX74JQQZ07i3zDbobKP63SCD7lmSQp5B9jYH1Ijy4zndkgGXnKS1ZKAzaxbdca
	uNTYOn/8nCFiG7jCZ9aIiPwJDWaWCaWQx1HOH3aPvnhMJZl8RTuC6hOuAfTfImJ1
	Win1puo60tJTr2vcaRWSCg+snf6Uw9M0tXK9zUMl227c71lYdsB12fbAEVwNp6nS
	snqcZw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90ut2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e8d663d7aso27632451cf.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984057; x=1797588857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=;
        b=gn9zeDDL2hZ/3C3fQxNPcU75+tNETP8oM1CEP9hT8BCeB6oTNgFdKM4zQLrLDu6IH1
         yTOX37MbpvZfo217O9XAyg3Avs5qvyFGUVfim6kSZY4xhOCkddfCuHjYRwIR/u12eIum
         EzJl29mA4X+a9bNfkVdt5ih06q/hHqJEHUPTQSOibHZHdWCMge7IcLxdTyr5y05hKCuO
         26/VPJS2smrOfY3mCMGz/snfvr3+arjN2Ql5a/i48ZK1VPC6GDVffA37KBI9X+rcsygM
         yzXW4m5MQ7zglD8Ftb33uwq5QpjY9zMXsA+UOEeMmo5jnBD4IBacle3CuWOc2BXfRiVH
         wfTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984057; x=1797588857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=;
        b=sW0XxrqJw9DFQItqvp0XV1CIIbUfeiA0T+rCaArOu/zKvrs0oHSRq021qCAtJ0yZ8u
         KWhS9g8Z2ZOna/EGse5ZmqirkJvRAGrujCRJpHYypwA/LYh1wDbPSfnKkSJEOTocXmFW
         a8caYeUQg5hHxOvV77dxdEQBdSyxr5OXhx2mDDL+P+W6UPWewOT6CyTBc8WrE2bZnrMI
         pbJa0mqMPbGYBCaWlPWJ1wqSE8OOr2vtjJSgMqt1XR+4HuZAZ2WuilVcpldcpvIqQ/GE
         r0VBgwKAWaniBkG+JmHQksshdUefdf0nQMqOtYth0TSCJOHUId7vGuXfF7TCoum1r7ub
         VTGA==
X-Forwarded-Encrypted: i=1; AL+hErGeQhYCBgnG1QDWIdYsm5HhrRhXXo5yYASsZjc81EeolTPU1Gs/W4rCOQqLDXjbD0HI/hkZlVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z940dgmDfMSbUnzC2bhqqaoOnDaLXD1OFbh0nHuoMPQjfyQW6QQ
	pzmeuHNG6xfE8iKVkfrcreQ/LCdmPyxNMi2rlCIxt4DjMejCQB8SuifOgL0/F8TU37PiUJS3izj
	7GfeFBujWst2JLnppUeifyyKc9Sk7UzQZ/MZeR30fdxI98KZVb964ya5q/u8=
X-Gm-Gg: AZFdTZfb4mf0ajLs3yqLtULW0gh/1SjC4RMOss2a+1hC/HHevGl2CyLY0Pqeqsmf9wQ
	sfZzmCZPzngkZBe7/wJm4MD3bm5GgVM9vbexkuUGXJraluv9JyNx7k5+zUX3ysMpaTmhRwnY6j0
	YcnjtN8iFwdOOimWUSuQg1ppZaFGU1xQG2raISzkt3NiqnpXEEiGp+xy1aC6IOAldK/aecAuyXr
	eXpARlgt0tEdQNpS+xExcxCQpOx9JMXg8auWZve1b3n8t8GysnxW/GXMO3f/qbVuMKDtuDAbFMd
	HY1xGixPeTi7ZY3pKJSpePvobNx0ePJv0OIe95lEnS4gBCdKt2WJVZkOvO3nXREUcjgKOfbQ+jK
	MW+S24kE1TIQ2iIdmz0foTJkIshAFltbbtS0doEa1p+MVeY14RHJeWSa6kicfi2qP5k7LLpubKu
	feRPZDBkSfVI9IHsueoY8mn5j8/ILKHb1iPQ1D3TA/czeHWxlCpKMf030YAQP9oZxF+WaqDm6Jc
	A==
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr39764041cf.42.1796984056856;
        Fri, 11 Dec 2026 02:14:16 -0800 (PST)
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr39763581cf.42.1796984056195;
        Fri, 11 Dec 2026 02:14:16 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm30881625e9.1.2026.12.11.02.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:14:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:14:10 +0100
Subject: [PATCH v2 2/2] Revert "gpiolib: remove redundant callback check"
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
Message-Id: <20261211-gpio-get-dir-no-warn-v2-2-6da3cbf3896f@oss.qualcomm.com>
References: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
In-Reply-To: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1419;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kOMbdiwUtbmyWtR8sNTXNKJcZAVk0EZXdC1UrSPTXjI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG8zz+wXO0DDLr2p4NEErfIFosHy1O6/oUbXdM
 Czf0RrAYSaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxvM8wAKCRAFnS7L/zaE
 w7ETD/9+cZiih7MY4d0bNtzW8aOPyQOXxRmk+RjksTSSgMp3G9yVS6J5oKSTIW/KT47u4jKZGro
 sHBbIGVEkYqBdXJvp//Ta/UFoYPcrTwd+XeP4DiW10sWUmrUplhNnZb5dOUkoxEehHi3NHy7HsL
 /z43IbpN1i7XkWuH25C/Ph90ZkuGOHdbfGJm8QfaFrUNDl5kSi9ca9HL9T5JMw2nmTwWAi3slLM
 DyGwu1ZSZ1dP5zx6AbaOtdpUByzJX2ovOO/2wB1csjADTy4+awDawB9p/fmdBgsOGVGnSJW7hDq
 CR+y71dj1eU6I6ZidrJAe7LXUfrIP8l6wM9GXBDss0STfNmElVy22FP5zFTBe6ORScRRDP2C8yX
 gyIpXjYsuIf4E9JyVvRjwemjzp+gr9H5AjivMCYHLKG0l4Zh0x8w0fiy0pePgGnmcUrzsSSWBl3
 CzGPu2GGCyQDw/HBkx57XImWS9XaptAR9riqQV5xqMNgQDIdpbQnUclQeV3cLLr2Vlu7oXC4Vlr
 HthVlGzUdybrX1qKcqiYdbUCEz5/E973EuU5Yqsx/LqvbMLdfLkpjppPfpPBfXrmHYBqj/5r45k
 RxKrN2NVTV5meuROkgA8Fhwn3+RMCtxXR3OV/i3O2LfjO3ti30r7yM5c72N7NQudVTCVUIal1U0
 KR68zlOzfQIBBDg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXwhovhpHdWv1t
 UTCGiglIxM8uXS2K502Dv+ozEF5aIP7DGaeRtrKhS9R57MJiY0Ah+CG/qWvPLZWkwa9Tih2fTkc
 Mp9LtrQ9YMqwT7AD7v/tkoi4LjWAMxM=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bccf9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=JlS5jYRV6AchapvMYk8A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: gp5XG1boSuuV_Y4mWRXs0wKsJhZCNFqP
X-Proofpoint-ORIG-GUID: gp5XG1boSuuV_Y4mWRXs0wKsJhZCNFqP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX3UpTCfybCfaV
 tTFtZULiVptvEXvh4p6aeNYKq+odrKS1YhPWtDQc0SbNSDpFZNuNlqTQcFP+KQHP/eSCLnywwsU
 iWReMN9TtamKUmfk3hwVmvm0pIxTX+sxmdjy4ryIMh8CjldznhqmhORHLyy1LypraVkasXUdxRI
 NEhPIMqSgXdilmsdkyHtXydGynL8JZ3m7n5mMaVW3n3UGHqh3+V2rLjvYngWnxN5LXN7rr8mdun
 6Te4H+o6lMhePizt2OxvR6bbjf7XoxQwTuSnzfcs643jnBXXgj2CnhGUOlv/aF5ohHCuyF2HC8p
 6QaEEqIl5zrJ7frj2QDyLZWI0j47fBSabekTQ9anNX+K8P6vljANwjPpjAxPeqfEi3bFvH4ywLr
 Lj6WHOXAD6qXhSOTUmpK2VGg2SRT8AN6VAk1mpQLl2usL9uIpwnxa7USHqR3n+E41TWQWOFgyPZ
 Pop3ZHZp0qGND96FXUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

This reverts commit 471e998c0e31206ff0eac7202b2659698cf9b46e.

It's become apparent that we cannot reliably provide the
.get_direction() callback for all GPIO providers and external users of
gpiod_get_direction() trigger kernel splats due to the WARN_ON() in
gpiochip_get_directon().

Restore the non-warning check in gpiod_get_direction(). Return -EOPNOTSUPP
instead of the -ENOTSUPP used before, as the latter is a kernel-internal
error code and can reach user-space via gpio-virtuser or gpio-shared-proxy.

Cc: stable@vger.kernel.org
Fixes: 471e998c0e31 ("gpiolib: remove redundant callback check")
Reported-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Closes: https://lore.kernel.org/all/20261205165253.4264-1-25031212351@stu.xidian.edu.cn/
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index e0262281116a881b21613014b334727915321514..2d64bda6748b549cd230cf57b10b92a29d09295d 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -487,6 +487,9 @@ int gpiod_get_direction(struct gpio_desc *desc)
 	    test_bit(GPIOD_FLAG_IS_OUT, &flags))
 		return 0;
 
+	if (!guard.gc->get_direction)
+		return -EOPNOTSUPP;
+
 	ret = gpiochip_get_direction(guard.gc, offset);
 	if (ret < 0)
 		return ret;

-- 
2.47.3

