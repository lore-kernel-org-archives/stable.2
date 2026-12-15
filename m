Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341482;
	b=SyQLah8pHXAnWMXok7yMcJh4QZCqxsHI8qbVjfmsjwGpF6oo1xFWxwxsUeNvSP+a7MAP
	 J0LKzUpImnhPMWLAO7BcLyfM6z+iCMvM4MZkbwGMq0hbcH1mWOrwAiopX3vj7RUqO9OYG
	 6R7EPn0gEW/PKQVK5CP/2ApLvhusgJlQsYAbgKM5TgaBs5yA5uRYZdRJ0NcrDQjy51AGj
	 BL0jPAASpd18urSl44Jd8agv+Ek42NDuR5yebEz/dUQpip9fVTC5FZAKzeGeNKy0V85G/
	 Zfzx20DJM5Hbg2zs3+gsQ3MvasL9oRs86O2xYYYBIH16xrh/qBroL4mfcA76b3D8vWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
	b=4y5pjQbCznDek2dS5Eafr+yTqrBHC1jgvugaICQ4aPHCHJKyu6kBt7Z7w4LmU7tHoM6/
	 YU/nDHmtn4MGxyOVBrSjcbXGnSK1UlBZPCNjii26QE1nS91RftXHA9GUDeqoBqTGcgQZq
	 8vLAXgLrUseflpng4zKijMeIrZ64MAa52EPqhUWSH+fi39De49BFlRqUjI3E/si/Q4ZUr
	 7EqT7+YBOwWXACNHwIuKFv9Mhauko5i/MZsHByFPZNinIknlseLHr42zjnOO94mfG6HZ5
	 l7AEmZZC6Uv64EMQ4LwzHQ8hsFkMgBgw4PSB+7j9ZUto5pRN67lt+VBxZiERoBybsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YcvasTho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWceWdvk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB9D606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB9D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YcvasTho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWceWdvk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZVL1263478
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=; b=YcvasThoMSOsDafR
	3TMDsZg21+PdJycFM2zpn9cFxKfghyXyFeCwccDDb1qoRMtqm7eoCFzZPxYtLnHA
	5GFTAKczKU1ZC2D9TBa3Lq0o6ziFFtU+VFdreV37kMzihN3WJdH7szlVoaWQEguy
	u7V9dcPlUAOtuS0n7v3fnTI7vfSw7ANe1xn2hlx5Oq/8QNpFAI1WOPW1c+pMo5FC
	g05PiN7mn1aPwYOsiWFz0VXUUplOvu/YCCANov2z+F9pt091xYXi/H0PXqzqyYpj
	ngPqHdl7ohqygpmS9u+YFGco/GwEP6aHDY3dK9iKzh/qgU0CdsW5FXew7V/GXk2j
	lbp0+g==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf319a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:31:21 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db29d66e9eso112524137.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341480; x=1797946280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
        b=HWceWdvkeZAJlhcCi1p26/lt5k5X4VrAmbWNHDiG7GWOCrcWtrTXP/bxaVg/qoj6Q8
         6QhtWU+FyddFKBKCbsDuszI7qePmsypqkUJ41sZL3f/QataNWCwWjrvZHZFJAPrBMjtd
         BhMav/DTfS09o7m9LL8es4PV+IECWlToMCizPINlXBMVdUXXLPt3Z/fC6Tp1oz3VMkbm
         q5CFp6b3LKJnkaeFWzNX807IWTfiBMCs+L0T0WVQgQ7Tl0IhY4HJSSGoGBlI+3uiOc8T
         R7BJBhyIdAMiAAj1tHzw50eQpSGtToa9m7v8K2uoAXo0z0WcEjyazdjFtJuMszAL6eXF
         gz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341480; x=1797946280;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
        b=OHAyiYj3XG8WRK7BkB/EcAqM2kOKeQbaKZzomXyTPFbGdWoA1f3Y17GIU9vWV1OBws
         RKk8Grwips0Xzi4hvlCEtXbgVBW2NdNKCiHi3mJfyfAKQGOrUklOmvr6qvxZXa7yqrtK
         7VCx9DR+rl8nBaqubWc5D+WSNSiCzretH8O3TYBbYOgbtkK/5JSxL0UhdljDaGj8l7VW
         B1th4EOv3z60yrPNTZkCKF6zbXW/fVvMyEQ7O4kuYIvZqBYsAkIDft535++tvNjxO+i3
         dzMqKKhZixK8/tsJkOKUoIA2ufKGlHigqYcIqzZD0lRFx9vA5tE31TwWv+lrfICe7Vk6
         nieg==
X-Forwarded-Encrypted: i=1; AL+hErGkEcWa8jDr9JJi3qaavFJvvb2pUW+MVvp8+o08wBHun7wYl5y/X0lFnPQfIDxblzNJZEOLcvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9s1bxhoiZFB08p5kTUaMbyBdN5fNGazOUxrO+n0+aNtGwblNX
	49NtJdv3+uVrBX2GnPjdoKy3BdW+3cbKAfP8qmLeAksgNycVp2RTdfX/2TPMJ5CA2SqFvTrTmkX
	mHIx6tzKkfBAMTyCQp1H2wjVis3sOWg2Kg8lywhk7qW0M4gY1TT5VyOCPhpCspioKwZU=
X-Gm-Gg: AZFdTZep1dUSurq4EeN/m555DeCW4tMU8Ei2n3/8G60+WyMI6YhwWbCHrLPuhngvrtO
	IZu1D/wa2Z9TnK/7O02zRcbr1yYRJLY4Tyw6iSOmIjD/DQ7XVYS8MYHcKK7Uiz9Z6NfRKej2u3u
	cG4tZ3PmMqexuP0VEgZ+2uz6sYOAoM2YKKWYQ30TOJsg5FlJLmrorVxWKbKePbNubL0/Ap/r5d+
	8YdOvUN1kM62UoS90S2SfbCTb/9p7+vxMPRnXdg06/Nly8v2OEXGpjBOXabyN9hktr1u58RqTFn
	oCIB2xyOglUfsh5tMkaqpkz8zjFyiK6iiwTsGWxWjWQocZ2oNqBQw3MGSPp1dVcWPEUb6lXVmJd
	fjOlvH+QcprMaQzZWy+Sw5As5w+NyZFpEtzX9rlNPnigaagxDO4hXYb93vwGhQCJ9nbr5WczsZ5
	nXRnz2Po9vtlTR4CpORjJESYpfsCgxTgH9WVMWu4V4CIKiOXG2ygm3ebaLudSOHj+lvCUmxiF6
X-Received: by 2002:a05:6102:a1d6:10b0:7db:c2bf:368d with SMTP id ada2fe7eead31-7dbc2bf3c61mr259164137.6.1797341480154;
        Tue, 15 Dec 2026 05:31:20 -0800 (PST)
X-Received: by 2002:a05:6102:a1d6:10b0:7db:c2bf:368d with SMTP id ada2fe7eead31-7dbc2bf3c61mr259128137.6.1797341479636;
        Tue, 15 Dec 2026 05:31:19 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm80829625e9.8.2026.12.15.05.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:31:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Guo Zihao <guozh23@xiaopeng.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Andreas Larsson <andreas@gaisler.com>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpio: grgpio: compare the irqmap size with the number of entries used
Date: Tue, 15 Dec 2026 14:31:16 +0100
Message-ID: <179734147408.45380.16209080109841402552.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215121136.1731486-1-guozh23@xiaopeng.com>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com> <20261215121136.1731486-1-guozh23@xiaopeng.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214129 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=flARMFLHyp-X8DGL:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FHB-i-210PcLyM8bCx8A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: rDtqm6efX9FZaK5qt_heHXY2SjSR8Enr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5kzVODbzrtsN
 RnUb4rxTlfi+zgEdj10Y7OcMq/Uvcuhewn+IsfDKh/0X7j4xZU9hRdl9s4jhSD4DACmzMt3j/NI
 LuQaOTf8mKR6+BBD7k0hRHVoJ6fX6b70E56ZYK61+C070KqYxzcUhMOyXy3tUGi5Obbm8qPNDQ3
 wwloiAa1+X7WST+4S8Xo20L8csge1AFMqjbUUqL+kXIP55JCYfilIIwlyCjz6lBeMrzJkwqmP/b
 h1prX5iMIvl24OdUgUSjXRkwU4PGuJ/O57x4A8CPQwyC8ryxrbCZbev/c1Vyx9ivgeAYUuf2IZQ
 lsJgWS2VxXkLW/JyOLL4FTj8uUuPAlMmizuAMYujaFWnmAPK64YUOsOKJpqahOXv/7kogBnPs8Z
 EYcy/kLO9Naw0ZMt/2FK7fV8OCYCt5d6copknRRt+42kEKcKXkm3burfoUxIOkYt5TKBO3/kPJ/
 Gsmj/CiNNpoEszdxzWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX27IqhgWL7Kl/
 en5Jm4kWwbUGh2WsaQF9OZ85VREkoSYux6LlXCAbgDz/nY+Ap0bpMoqGgnuhbwKloopjBTAWIJD
 nd39ibyMqo9u+nk1ypCgoCva4S5+I2E=
X-Proofpoint-ORIG-GUID: rDtqm6efX9FZaK5qt_heHXY2SjSR8Enr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053


On Tue, 15 Dec 2026 20:11:35 +0800, Guo Zihao wrote:
> grgpio_probe() reads the irqmap property and checks its length against the
> lines of the chip:
> 
> 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
> 	if (irqmap) {
> 		if (size < gc->ngpio) {
> 
> [...]

Applied, thanks!

[1/2] gpio: grgpio: compare the irqmap size with the number of entries used
      https://git.kernel.org/brgl/c/1538059fcfef8b81de9595a6171172b83b818ffa
[2/2] gpio: grgpio: reject irqmap values outside the uirqs array
      https://git.kernel.org/brgl/c/d001dd2545e790e3c193cd96899c611b7ac3ed53

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
