Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329297;
	b=SwNXxdbjYX5+TRg1BBXYNFuH5583oyLBzu8U9MDbDIDSgwJ41XNyuFwoaTi3h9F90/lg
	 yAcYLXrIpgVDcdlUEFw+l02037rLkIkpuHiJ76Kj/KGi00dnQYUeuaMimw76NqAvGq7Yf
	 Jb+N+8I2oGDt51nkjWXaKFeq36JcV5v6u/Aj7wJ6CtSR9SqH/wogWBp/PchB8rQMY4DxR
	 60OmpYm5D/7qJ/1V5HAoxCuNym6g7D/r7kxrhzb0lPuGg6jWkoFmlHxZu5Gw+KexsGlVg
	 h8YkgySK3e0J9sGQjNVxuVnMqc5bvCqhUYaL/8wkwM2ByLhiUxCl2z4zkoz2K92IiJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
	b=t/2RaOWkkNm6oUfyUYSp4PJPigiFvs0AnTHwPg32k62UaUPSmSNoZ+1e0ts38yjQViRz
	 cWUz1wlPEz8rfTJOZPN1X7UbuqWFesPTEdwSLC6nNTjbRK1m8to+jDO0oGzTOheJWvqQT
	 g6SHcJdR5UUBo05F+dYSZT8QE063Bd5vFdZpPZaezOWtqpGBZLHNOCgoTQn2rasgX7n+r
	 ZjEcYAsLZNJiQiuFlvIAwvGYE85LxyquNBVGbfz8eNAm5yucCpz1ocG6Ni3YnualXXWLv
	 8QGt41pKVm2PcGmnprXtWAKSww3xawnwvAR5h3Zx5Ua3s+wOWouRl9PSo8rLEymNdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IN9fbS1Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YY4mDot+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809A3606A33B
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809A3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IN9fbS1Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YY4mDot+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8sGkC4126544
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=; b=IN9fbS1Z9AO356av
	kRVOZzT/m5XUad6R8vePQAiVkvmdd6H7N7RDwjoWpJk0Gx4pluW1YXB4/MntBpYI
	Di+t6h8NedS9m3C/saK/NtoFOrdSj0Yl9in7obyBtstSBIx/6Wl69D+HNGYKKsSG
	H1lKJz8DnR0xh46bHO12FvwVB2LkcyXOIHvD3TGbm5pPQ5h4bjMnt+AEJiJiQUAz
	tyyXYRhAb2FWak+BcriR0sl2MeKpdAGqZUGk6pqTln+/W99Ex7LJwH6XP3LF4cA9
	xpECqsKmsyHwXXhUy2ILPme+ioex8JERuP/Unc4bj/b+rmwOTk0BUeJv+fIRSYUa
	KxU16A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf24hc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:08:16 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so10746441cf.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329296; x=1797934096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=YY4mDot+BzyAehGckEdJSOi0AXfAtFRdfb2bLDKY73mqpyVJ5rUq5tYLHpf9t/3K2g
         Bb7ykHdL3wAEVktte7jTcU+iK3w5w9QYD8x85r9omOJ+BWbMvDwxi9edB3lvtzhTz6KI
         eB98EnJtgP4lCBTQyPUt5+EZMtofHKF6jwvIlpU0LwlON5uRDAx19ApI5S9toI/ePTqe
         +UePiStmyY+nwuqPvFow5J8cNTEVMh8NJHTMVCBLah21EZ2mptqKfde6MTEFQgYvrmyO
         Ccs+9gDDMNUAMMO4I+Cf7ddJOAA4R/kt/fbQh/MU8WBOt2rnFDW70ru9C+zjwk2WTucT
         37dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329296; x=1797934096;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=cgGK5HA2NWnM1eXGzWQrQ70moerjKjCbIQ5xGpoUIL1OKuHARtHDVlnCbhCTEuKEZR
         +CnYZZFm++nN8S7SQVnOP0efr9Y9vSnsGTSNtIELIKjGOkzeJq0pMIqGy971v7UHMn9V
         OY/2H6hG0mRh52tXwwjI44VR58LONi4i9s58uUeOQ1SRDT7E/pM1ibmvEHuyxeTz/tyC
         dOwHqN1c3jSXfzm8wYkzg2JbeQhbkxBsjIDGDsS90NsIIJdZxSnufrsxKAaCqMH1FlLE
         Vo1GrN0oNb9RctSHV0hpVZ4/V1KvfjwaoNOXFIzNogjEsAljxbSSJbm4rYy2oQpn6rIZ
         oAKA==
X-Forwarded-Encrypted: i=1; AL+hErH7+QvXhrqAhGNvn4JlU3uMAHSgXQjfxV2UxR7uu9aJkEsIIslMnVEvYqo0jKNkRBNtyUZ2gLk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sOPYifiRHKoP+XfNvUqgtbu5pM4tRxWCbQhEeGGuC37fhxhYG
	7QSFC1oH3s8BjeMRwV1lTHFinShmXWTW3IneAiH1ufXJ9Y/YU3YekhR3khqbaX1ytj+WThBLac+
	v80isRsX/fpuPLhlIRUt1LMBbYAE+fRkNleDZDiG8Juys9BGpqEh3Cv0CNVA=
X-Gm-Gg: AZFdTZeBihbOmC8UpFC7p8ZcDLBVVqoEeA/Y/Fa38aOMS9mo6CRCTdYTb/9X3lVCSTM
	067+2vjDgN79zfsSydWeMwNy3ZfmA2uw0PIqoRFt4qE0AZniKpEuQr88Mo3SyB9WskIMzddWIwD
	iq23hzJjXSo1ZeQVqOn493s77yg7X0j2aOC7OaeFC3nAZnOlCQ4AdI0M1R/BCNV2g65fCwV+6Ji
	9MOUsMITKlqVH36Ji35ZlpAyH+pjbf3TXRpluNUf8R2ssrWHI8QFX7+9nJjzsJLwK4l465Onx04
	5rUXV+mZF9q2a7Sa618OB1cVQMkY4uwsOEsYMW5+Ioe0CuD5mi6kGbdG/cjjM5uW0LrDQdhMwno
	0cHGhxSzpzEH1D273odhouykjAm2alDwQjMOszbIQhcOvMOAxlnx12/2Vs09yHkUOgDyDEEsuzF
	tHBESNkbH1VO+NIZ3pmoYDrXoS8/TRMybmGI8vh20MWOZmduzZ7W/ngtT66Ep9Ulj24IAzeqJQ
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873321cf.14.1797329295553;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873121cf.14.1797329295151;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm37370035e9.4.2026.12.15.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:08:14 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Ziheng Wei <zihengw03@163.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Tue, 15 Dec 2026 11:08:12 +0100
Message-ID: <179732929028.28594.16176126729107519432.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214132554.227855-1-zihengw03@163.com>
References: <20261214132554.227855-1-zihengw03@163.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b211190 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=n_zvBqYVOmfeBzSgKksA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: QbmzKjQtusnHPRTO4zbZSM4tYTQILpmF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6TwYgE23m0xO
 mGHqnrM9GBIpvgPPu2MMP+Xbe5gqk0Wyv5q0Y9F1m7+qwKWSFaD5S9qx9XjKzN0cg29lbj/116N
 I/Y0+Mqz8HS6vu+rYXetXNhcTLSj8QeA3SYNNBs+wjs1srWFyZTWDhBWiLrlKHId12n3vg/SUwL
 HfAlLEM8kPDgSU5KHIPvkuPFkx2B7jpIfKu6UynhQMsNWyRMtrdTHu7wLCEZN8n5wKAwOGjx2+k
 6qfPRDWe22l6JkVE8hvXtH/740VyMYIgXPR95mEHoW4HKHHQ/wrDfrcS9Q581ACU2YQ2duVovDi
 0aU9ro9D3S0FIFKx358JoGvgCKzQzlOBl0bFyvdYNUqySso5R1tQ6/rKDY+1DXJ5akinpxKVp6f
 ErwfATlopdhrQeTA8O4F5RRDVfAoTEe9CPxfGe+bxhLT2gSKv9OyO87VnZdXWRy7xeaEya3fVZ1
 XSXtfbbMu+/KlcDbbxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX85gSK/3KtDv+
 jl96SIhZe8oyQJ2iKhpgFCT0jFlcTkQW5tcedJqLmHU4xRGzeTq4en/dXLhamzELiV+KoCnMceA
 NQzbLBvfxM9ikp7mcGgpyxGq8iAnTc4=
X-Proofpoint-ORIG-GUID: QbmzKjQtusnHPRTO4zbZSM4tYTQILpmF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040


On Mon, 14 Dec 2026 21:25:54 +0800, Ziheng Wei wrote:
> nmk_gpio_dbg_show_one() duplicates the GPIO line label using
> gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
> never frees it on any return path. Repeatedly reading the debugfs GPIO
> file leaks memory on every requested line.
> 
> Use __free(kfree) on label so the duplicated string is released on both
> the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
> already included and the kfree cleanup handler safely handles
> IS_ERR_OR_NULL().
> 
> [...]

Applied, thanks!

[1/1] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
      https://git.kernel.org/brgl/c/567d998a3ecad398fdc3c2d9bdc9d2afdbd01379

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
