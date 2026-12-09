Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825628;
	b=JtuDaN+FPPger12pOrb+r7+3lVTfBZ2OCDgHXJM+sCHNq2Uk6dL0PC8fF9igAjTSznSl
	 WO7M2mWMLiqvdSfcN2l+McMCqoj9Ll2YeejUx/o7q8k/Ni9Ps4PyDdzcLe88wos4/aGNa
	 S0Fvbf+LyKmPgDOKvSYuQL6dTHToKfXW+C9tiNARyhIWMawXSZUTCESW8Y/oPk8alWZeI
	 9+QVRPArPF0fTj+XD5d6U0UOF7753GFgMY+ZTpe7Dil4Btcg9IAlv5c8G2sXFbUeEmhOz
	 QkwFqkG2EkROg+aJdK+j2ZNR80KxAN/xIUn10Wg4NFen3LOnwganjdybRRTJFgL9jxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
	b=ZKYBRXpgB6aEhjfrlgieR0Aso5vf9Zu8iiO8gPcpNuOM9G5bScxrxtFgPjTmxEWV5isf
	 cJc1RxwMf/FjViKifXpxPfg+Bbr98vk0AOBrnO2hge5InqfPXUSAwaicgefoq2BG45fgV
	 iaUUe9bfNKxfwHhQgHuV3hIM7AiuSXhF+FK7LOEmDkmHC/+51U6rJMahxN+xlAjJ2Q8A3
	 YNRmnR+NJXqVTnLkS9jRawg+uxOdUmmFPu44kjQ9lSHywXZDvoL70UboqMEl2RcqtSPBK
	 5aXbR0gVwa3HHgiFpDc6y0faB8vObO2GYBEHyiIXLgQehpdwRwJwJZycC8FKo6KrwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5En8B5x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7Vj4tqL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B2D606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B2D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5En8B5x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7Vj4tqL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKi1423132
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 14:13:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=; b=o5En8B5xDmJiIfiq
	++n+zhzwS/ox2guvQrg49mQQvdNSrmraUdnzGmMYRJNiMYem+Okjjpm0xw+sKW4G
	G8Mf631Kimou+fPo/Ats1GWZRICCxNqIEF8Tu70MNlcPjYEpE3QgU1qyIHF0PmAF
	qs7yC65XAhwNmDpo/BD4oGu3PNQjeLesmNYlZVyXDrp4XCpiKcpPjXuYpBikb/Xp
	xDsA/mHgrYxtaGUpwlwPfENFGhvc+hbYM0SEXyrB0C9/geQYPMIq5XTWs5OhmCct
	zJvuSX7Wo3euUt/RxhzCKakcOPc5Kb9J5oVRLkCZPQL5dhoYZE0SoZd/9O7BZPMC
	aR6nJw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv446d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:13:47 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so134441241.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825627; x=1797430427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
        b=Z7Vj4tqL2nPYkhHUFW9LRaW0PF2SinhSVACmROaMMM/iVGghdUVGqQSJ1fq/xm9C54
         5C3n0cqA0VXhocHkfn4XRNi1/bxkRx6M4Ae6ye8R/yOahRO3gIeeUs8tkp3KVMXFMmV6
         1nUUhnbQHR4yj9fqZBaj/+4JSCdc4+vMMFboFmIqFjUwAHtn4opKPsY8JLiUtyOdzfTo
         XBT2nAZeBI/xjT/OdtbiiNwyg4L8OvNrndKnV1M0+X57wxh4opM2yQh2k1zwryagYmxf
         /mYEj2ID5QC3nt+4PljOJZwI6WdflqJXXo5x+2gDdKLanWB6m//VdInHcxt8iAvPCl1J
         e2ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825627; x=1797430427;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
        b=epfhIMXMvzEqrgIZtq3H42+T9aRLy0wia9SeftooGeBBc+LLno5w1b6iCXumR8vNzc
         tOotJjVZDuopEG1ucwukFG/ujmZ2FuI+SvWTTyuzESyYFHXJUXxtYNsxMTi4YKmarlv/
         t7E/9tnmLA55Kdanry8KrYXxUB3zmhiOn/imiAebUVLFWvgXNrfKe5W5E39jj/cd3Of/
         LAMISMR/ALlpPErko319EBxdOHPkGyBAo3msp07wfLnuUHqwXCUUXnKl/VqmLfVwLdm9
         aAiEyiaO+Ht4vycJj+eKHCaOz3LgoYKE8IYrGCFoV7R49sElY1veh4Q+6DSXxp+i4VZa
         +APA==
X-Forwarded-Encrypted: i=1; AL+hErEpapft4Z2O1HF+B5A+eQUEozWaEp6Inf0+CHP89LH/g6C9LrP7Nncj3aQbOKnDnvj3Bp4W078=@vger.kernel.org
X-Gm-Message-State: AB4q+uEETvH/cxHzkTLySI2FYynVWSycZ7WuZmuTwP05So49gUM0A9PZ
	WFzlHTtG7NDLUsvrteUm+KR6utxKifUljgn91PEqI1m+lgjeJpBOAxh8ZbETxpbFRx3GZFx4mJQ
	kCpx+mwypNFiWSxFxBL28c+/eudl2gBOnTfpdoTAqOwgybsj9mto6sAoPRCA=
X-Gm-Gg: AZFdTZdn4Ql2mx6tR6vYtfINBq4v5CokKt+ZoIw2PWFuvwcqhRf/G9c3UjTUDBLOdmo
	Am9M8Fg3IesTXQeEufvtqBLLCAOBLMNObZQg6VMGgEMU9+WGPfrkiBFbBLn8nNr0wCRAad1LXF0
	d7dzGK5FW/E1n+qSIcby17sCR+dDKJaah/Cks86gtfaMxSryvxmVJ4OIWXacELj0YOBv/O/0lfh
	V284v5kgZZpccpMKmnqqJI/DR6DXrIrHK43bGbux5Ci7QDRg0Xj5hzhtYRkIbJ0TEg2IwRjAGC+
	jjSccEKM/8VBUU3wjGs1FMMDhLrQyFIEbyHdV4RVWK9e3SMBAztzsISuNzi5wiHVYgRViTrMojV
	mmlaQysoqX2GWr1Al8FWfiDxuFh6yIPGT7LGHepraZmCUre6L+f3+9hc4TpSARr6RGwUm3+wn1C
	Ip5SXydK3koHUjPuxyqGJUCVSMtjGCsJf/U7bEB+HIodHzZHU3XfhhTaNgXBwK0A==
X-Received: by 2002:a05:6122:7d1:b0:5f0:4c45:79f9 with SMTP id 71dfb90a1353d-5f0532b4cd0mr903574e0c.5.1796825626637;
        Wed, 09 Dec 2026 06:13:46 -0800 (PST)
X-Received: by 2002:a05:6122:7d1:b0:5f0:4c45:79f9 with SMTP id 71dfb90a1353d-5f0532b4cd0mr903530e0c.5.1796825626199;
        Wed, 09 Dec 2026 06:13:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm6932756f8f.37.2026.12.09.06.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:13:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Benson Leung <bleung@chromium.org>,
        Guenter Roeck <groeck@chromium.org>,
        Stephen Boyd <swboyd@chromium.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
        chrome-platform@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Date: Wed,  9 Dec 2026 15:13:42 +0100
Message-ID: <179682561941.60750.11879208105143838005.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: MiWb2avdozvW6vzQkvgxTOPKatOhB7IR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX0/fXAWbnho3g
 yrYOyLl/FTlC7+kmjN1np+meMKCwx5aD2UaguSTK55KZUOvZlJ2KqBoP7Xd30Ic36ZltGVnyMdI
 kwccNnYKdxLuJPWYBJeiCo8vGjmQxD6ZxKrur9NLa+j8Qid2ATlBXNDVdwWIhZC8jsMIUPJqY7o
 1T9fnvRPp4oBKWXJVzDQ7l5oBURP7yULIDI91c0IssJDlWGytgthqQEREOj+b+AqAsdaansmXWE
 RU/Z4yxlsD9x9IWn/t1F7rltFkqWAabg6W7e1pUeN184N3HFKya8sY5+uKnfOXNfartCjujvor1
 PDyseQ7XFQBE7Tz4+wZKMcyYFGs+Z5+mGQBFF+pAsCfkvl+hmT8Evskuz7HajrnJEMJM/mAOFK0
 LmfeS1c+tcU+vXniCY6rg7adX3H1qrWcF8WqQhaWfudQkBfizh425ZD1Kl5TFXqkcXXuoqyt9m2
 MHyM3bmg/3Tktx9rNGQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b19621b cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=l1JXMoQDoIAOFqskHboA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: MiWb2avdozvW6vzQkvgxTOPKatOhB7IR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX6yk8nYU52aBx
 bxZqkeFWFFEC7y/rVbZUClVNfg3InckPk1ESxYVfS44GWG5u62leAwHaQxLcj5T6NYgz5yhmfj2
 kJC3+NQ1CavuLHz2F9/TFkA002UQAzI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053


On Wed, 02 Dec 2026 22:45:45 -0800, Dmitry Torokhov wrote:
> Several GPIO platform drivers attach a parent MFD or underlying protocol
> device's firmware node to their own platform device using
> device_set_node() without taking a reference. On platform device
> teardown, platform_device_release() drops a firmware node reference and
> removes any attached software node, underflowing the parent or protocol
> device's reference count and prematurely tearing down an attached
> software node.
> 
> [...]

Applied, thanks!

[1/6] gpio: arizona: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/8edce2e7f1d290d35a51655346ac688586626085
[2/6] gpio: tps6586x: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/50bba14282a4310dee292d6d915454bac4a94825
[3/6] gpio: tps65910: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/00fdbd466ed9d96d7e4b3443cf616e222118bc34
[4/6] gpio: twl6040: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/c34e9d5ef37bc50fd37dbb4667c6314140ce8336
[5/6] gpio: wm831x: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/6c1b116560b1173598d32418526df872fc77c861
[6/6] gpio: cros-ec: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/f4ee27857a15981315d22368eada361cc21a988e

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
