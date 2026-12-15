Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342360;
	b=IWCMpDZ3YzDAzBEo5VAy8aqjnWiWZ74GD0211V0jnqenuVlK7GDtPqrS22VX7VgIv33c
	 Yvo0M0iKcDs1z7a9E+orggVUqbmd4yAcXiKQl/ox1Wphclt7U9Jjo3wxhX2QFS78nFmWT
	 RTX0A0sn9I9RoIY70ldwpv7mWDSexMQ5uORNi5gCKhbn9/1SGfsJiwrwOeSozjt1SJyDQ
	 rRjWESgLq3U7JK1+GDUmxHznkK/Ekbw4WxbsWhar1a4GkVXzgPcQotK1OZpqTOh3B8M4d
	 hLFE1sthJmxwCPUo1atwbFOxzilwpD70HVvNNTpl7YamBfj+jv9N8Q0Fv3sCdvlqpTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=;
	b=mw/x3yOG+5D413C1H+D/Hq+8cNt+YnsSCVoPLMrzJ/ez268Y0I2T6Rgti1asng1m50bw
	 Ap1KrlvCRByVCZp6MtIUDplEPuEEeNJMJTyDb4lrqH1+vxNaFerGMAYW6PBFBHC6kM8ji
	 1qjNS4o1JYmihfTNXscjSdB8iBbW1u4DHI6KSU+yFjxBLBpgKlkV+boULD4+X7LtsHIm9
	 AsQDytWK9pNRbZjeDa7STvrBFH+bfMU5FZS3XZEsRXUHpjKPouNjUuvsLpe+Cj/KhXS/S
	 LhmG0e2fe8YowzIZeLTkzJ9N2tGY+PkOKWHXxnai/h9CoHlEDyQ8Q/IqFJkGe+tyqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOhuNszb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QaphsYiV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F269606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F269606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOhuNszb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QaphsYiV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fih867153
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:45:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=; b=lOhuNszbyu0HoonQ
	vkQ4RORdNF3ifZmV5CvzZmPgwJRNkekJlntgzLJncKEqxl5yBsnQyWsclf9+pHZe
	56ri7EQafJPBDtSYVbXKZCOdKxggK20utdJV2jUIZQa/IDc+tA+kSdGRjZU3iq51
	EAAznQyRCaUSj7Bt59nDGYmyrpw83xTETIDkGuXgewDypjloNUjwIOzbHlxJp36I
	4eRUhBHIRQMRoYWfDpgQLkTSnIcwXWfVYgeTJ3XRwAWTgoC7EHJLY9l39h+SBhWG
	eceApJZ0ytLnHK6jIAi+I9ZXfQxVqx611NzgbAhG5zf7QivbUFGvvshNXeGCD/Sa
	YMHgBw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a4cv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:45:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso458421241.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342358; x=1797947158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=;
        b=QaphsYiVcDgkPEvXO5ZSkOnLwA9rZ7m/GrCAisHkiRMHTOvMkEFLeNBJ6NO8tpNdYP
         5H8G6aWXhlS+0yNZbyw6fMcL05u+NTysD/iE3CQz4oGoZQa0fR6WDl5ZXAvRnpB6iOPQ
         OBN/w4Pz1b5Rtfvy0nZUzw2plAX9G8c6xJhk0ZKdOm4giUp0moa4N07M64crKOK9yQdp
         49JOyqu+gr65xnIr7ytDDj6DIb51hRjk8ON/bOx+JdBX+3AkbF+iOJRwcs/TxfNmodEh
         oWbQdA9RO4AMCLLs47JGBRJ2/GFB7ARZ1ve03azQybmT57263hMLoJeABLUV0nRpilrb
         xLNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342358; x=1797947158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=;
        b=pOa1l1M/KyK//tBXEoSObtrj7XCTzEANxewrzpabTLogVN3sV94+aRzSJ/cXCRcvPm
         DS0Bex2rPzcjWi2+CoO76cVz7rQKA2nx7T8rfMQr4b3r4LoKm2+u1tpM/heQjsOrqekE
         +KPcO2Lkj1gVKaNt3RzKOWUgUiHJaoEYH7mjU7xcoPXmBEmkAL8I+O1W+16w4pocKB+8
         cZzYHtxuo0XC837ghaUSrJLQhkTwEX8wzPYqGEIk6pNWjnOCbKjzazK3V6viSKm6DW+K
         v6kap4rFhptsGkw1j7EkUWnZSJou3NqWgDDuzZ6C0PT5dWlGxSZ9csJulg/act/Zw2qS
         HAlw==
X-Forwarded-Encrypted: i=1; AL+hErEd/3TD9QPethBkY0GkDJaUdiHNassfbHKduDh+HJwKjQPhZndvngj04ksk49E9HFUL26UdeOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMyHOAkkAyDnuajYCieOGYGfLGqsvwAx+xu/u4Gxi7eiKn63eH
	p+cL2balTHDeDspfc4AmH+z09AY30NuP+B5QLMXCs1ZSIN/H33NrT3KdEvDuPE/5UuGQG35StIV
	li1NWgJMFKgTPFvLrB7K2R0wS2roq8UGHisw3n8cUltagTNN5vdUaF9HdKaw=
X-Gm-Gg: AZFdTZeVOFrAcsa6m0EvCBgv7/YCMIPhecyJAnR7L5TAiP258NBdIbwUP5bcFsoIDgo
	7/UUsrU6yflhN3TPLRnMXAvoDZn745RqjYDFWm388YUUyDbsZn37YO48pQhfZ6BdlkWelssNzgV
	H2FK5bZADtBpKTPGFugJYV5JCbJYLu29igAjrkyd4p6ISXSgezH0EHpqgfI3njTNNydd76qQmrT
	mbQArVfvjXI1KmgmlVMG3Hh9+MbuaUAM0uHn0WNPEcl0GC3iK6KIWEBUrqiWHTZK7lJG4lKhKjx
	AqA46zsoeAEb5jqgUHLPAuov9Wm7KQI+lSXcxZDtVk5mOhNPEdruhHeGw8HiUkDIpIh35pUQ/fe
	ogT9ESOk+vKGS3KriKim/tX4DqL6Ghhu/ojdT6PyiYCVC8vJrMh8OlKh8+EetZ01Yr8L0wqvhZ7
	PAM7Us8bZ61A6ue4If2p1LQRvYOCE3YtUrkBLotPz25+FG+JCMOa1zW62sGWAfczSh3lGQVF02
X-Received: by 2002:a05:6102:510b:b0:7db:28b6:e598 with SMTP id ada2fe7eead31-7dbbf360759mr766995137.24.1797342358122;
        Tue, 15 Dec 2026 05:45:58 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7db:28b6:e598 with SMTP id ada2fe7eead31-7dbbf360759mr766976137.24.1797342357640;
        Tue, 15 Dec 2026 05:45:57 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295279sm3398658f8f.50.2026.12.15.05.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:45:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
        Kent Gibson <warthog618@gmail.com>,
        Alexander Shiyan <shc_work@mail.ru>,
        Alexandre Courbot <acourbot@nvidia.com>,
        Andrew Jeffery <andrew@aj.id.au>,
        Russell King <rmk+kernel@armlinux.org.uk>,
        =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cormier <jcormier@criticallink.com>,
        Andy Shevchenko <andy.shevchenko@gmail.com>,
        Jerome Neanne <jneanne@baylibre.com>,
        William Breathitt Gray <wbg@kernel.org>,
        Michael Walle <mwalle@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] gpiolib: don't pass -ENOTSUPP to user-space and don't warn on no .gpio_direction()
Date: Tue, 15 Dec 2026 14:45:54 +0100
Message-ID: <179734234382.46550.2871547340583462249.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
References: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX/Or267e8ucKU
 BkjOc6dVNR24lgoFpdYo1V3sXPoLFp78mYeeMuc0pL13VRYDDLPtJn5+jX+WzNuG3dQ8p+xWWx/
 ZVA33SC0KePjmTewRC04ZXfJFhwx6YEvc/ZPS9tptW91wotYmSNlAMBu3MskpeZHNJ84fCPlaig
 bGy1cwazmS7Vr/AXn8U94BsvpLZFmpa/Cgm6NgxPCEO73CKhneLtQfJ2XSSQDkJOEAYNC/ig4zz
 nhogoUi2rjuSmJurzUGy7/qdBvAYemWrGj7oWjsGwoorSkR/U5qaHZlm8zGTMuz0qSC7ZoPTtQ4
 JoZVwOZmad/VplnfGAlHqKWxFuNnfp/PZXn8sZlKeCG6n28mc9IXngPnAldBZJ04V8inClofeMG
 CrvvIfDoNVjGtqdXdh82RilXkRyRTvnkTV/wJ9CThC78IQ2fBeS9l9yOFGO/6WsQkM3/sAg+WTN
 hkew0hNFOLisE4wszbQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b214497 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=I8Fv_mLV_2_p1mUx1IsA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX7rSgYuuRJosE
 rqz8dLFRtFzOSFjCEaWWP9BA4+STtYstgBi/Rr3PpOymDqrowcF3Q9eaaZ/oF95PgNuhL7Dj0Mz
 QhP6rhqzlz3m7cLL/O12Jxf3W8inRNQ=
X-Proofpoint-ORIG-GUID: S6lyEroMcxbftbhJ_BKS__VL2w3JoCEF
X-Proofpoint-GUID: S6lyEroMcxbftbhJ_BKS__VL2w3JoCEF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054


On Fri, 11 Dec 2026 11:14:08 +0100, Bartosz Golaszewski wrote:
> 


Applied, thanks!

[1/2] gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
      https://git.kernel.org/brgl/c/3dd6e974f19ac5b5503fb990daca848e2d9320af
[2/2] Revert "gpiolib: remove redundant callback check"
      https://git.kernel.org/brgl/c/e57842b1326c864a0d91c6bc8531496e8b70d948

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
