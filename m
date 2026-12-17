Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507446;
	b=0ZtT7KHK7UKJ/WW7dRfAPXoqEqnOnl2LvGnjp6l0UkMYbQUm2bcZB2PDubrjhxpm5igi
	 SuySWECxPS57qHq6ZNcWzHu1lckVmtMnvnciRbNF7hRs56mfnuem8l4xBsCVAENwQNQ1D
	 0mEFNigk9EaBqxSbbbGfbpzmSr7s1w6nXHwp+kcPvZ/t6V1F+4IxTh2IRPY5WA2h7hUBJ
	 I0rjastPqMBHSChCqMBzu5iuTpcAKbRMTEeFivxROOl7fRSbzPmb0a0eSq4h6QIu8g92t
	 OSHvuXYPsKsZysP7VPOfy1+C93kuE0PNDFxDFpFmhNUjYUyZKODkOWtW1g65SwPKjog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
	b=kxkfMAxQWOnzTKOGTjCKu4ySVZ1c6sauAHy4GrksoCBYn1GvrmV1/I0NWFUuNSMxH5AZ
	 IEYcLqG/mCWKGBX34iUp9xT8lA9vcqjFCyG2GV82jyEe/jLjeM0pH9aV9Q/8k0q37e21N
	 3H9ahYA87xkj5yZLh11nYiZSZh24EpzuGrOev012hIlss29C9TAsOFniERx60rOkIaDeL
	 2CN7nycUsvWHP6WE5NeNVQEthdMLziNTy5S+f8TNsVLoUxR4uZw5JEZ2YM2FhhRN+ZxxO
	 FbRr+G9sVJUcOSch5F2VAJldr691EY6hUgClrUIEOpgsPfPb2idQU6qtc8EdF/i3J+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A04606A33C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A04606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQfnh4090646
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=; b=ARnu1cjD2NGMpHMb
	Bq51UykTTTR+OFeNU/BAYTcaQ96Iuy0VGGA5pLCq6/CnHA6FNnVOb9z5RTngSXdC
	I87yVKNZ3Xhy4TkWZfhKp6wvWTzoWrpTLmZUtG9ZBhncmSVGsLxT4oZgP9IcPObP
	vU9nS0Rj5pXfgt39p2BwVzY6JaqJimc9k9Umm5sqn1Jv82WeJ1C+m9Rc+Zi6wBBp
	ocYtx4d7tPt46+aVro5nzjPTjyJHKkG6fYzwoKIXZqV1d3+kyb+f/9C8BASQqT9A
	k0FCHYnw1hQk7qo1Q4ZIWE/0WRgwTYi1pX6/eVQVglpNV2Nv3+Smlf+X0ZCBjGJ9
	ZCYxIg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8dwg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so416697a12.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507443; cv=none;
        d=google.com; s=arc-20260327;
        b=BF6OVld0QIUCuSR29ciIpPP7dgeQ9/39tUwb3nsF9co2ExwoEvc3iWepMuHXzeS6O1
         E1GgGU9tHfLEXN1K6tEO4MHkebA9wmYJpkai70kwHoWWznGBsuTtbKJ8Ok87PHt21u2N
         IArvrEwsqu28z/nV0RkmOgp7M+w9vPYQO9vHYgQc+1FKsw/F+AQJreAEiqpx0hh4Xl4e
         RF2KN+qQYW1UkxoNXEPs2gBx0zGU5eevayO5Kqm2/7vMkb5zMQ04Kcjn8bI5Fhn/FbC8
         uhfZc2kzKktu4bJ6l4H/x8hBuJeJ0PCPTyE2PjnZBlPFPcXaevELMZ1JuwKQ0yDjkgnV
         96rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        fh=+Q903pqrCEUc+dIJaxFOVZFc06nztnj61YfLrOSo1bg=;
        b=GIKFaimile/K8G5oOWR21MpIMDll6ln+k2tb+Y72jWWjDmOtade+n6KZ1VyURwwnU9
         ulXiVAKKGO+UKBMBms/BCvlVujzsKrgrX75M1MQ2Jo3zoi6feBIsx7ZA6fMha0v+ALd4
         kX+jAkqFgi7jM+0mX0qRFI7rQH2BJYbCSiT82pQjCHAE3E/9n6VgzERLBqnsRlilJNoc
         VKlHra7kW0kw3uNfOrlLFal3wgzrvvLvP8/7iP5Dnhza0gNJwDRCoEeKqUrNcMkfw1Ns
         p8xGzVKSH60y2e02J4I537nplS6HH4mFK0MH/2enxKJG9Yk2BwGnVA36VKHV39pZiYzO
         bq0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507443; x=1798112243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=QWU9ZtDirr4EzbD/tZDXc6KylujSJ+YRi/fLU1qbHVGEVNlFaTbtT/zs0oa8D3NQ6B
         ERXijo2S5ZZvgwMQwpB6u8gkfdDRG4Ge8cFqtBKRc8z0rMV/e6N4y4SE4/4f1b8oDU3w
         QrJLM8s9YmJSw0+Ov4KceNNPdBsLCN0ETE+SlumwcowjwTqgKQCpT3QCCPrVBaxV8x2s
         EK7mGtSTOECulAMtomiooN91A3yJfKF/w00tCc+GpeCvK7wScypzOZHYvc34UVI78ITg
         Lrr7aL+8b07gGVATE3veDNyyeXh2Y1rzXx6HIiaBkPTQQ/oDa0a6BNtYUcmLh7LJsjMH
         Vhkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507443; x=1798112243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=Kmctr6pxRSFqG1rjKvc1k+n2WIPtBJDcecXilOExKl6nebmpqoyAjS1aMGh+g0ZdCa
         MKEcLzQxzYXLZxrcgEnDlycsgWcoVt25hkCjKJRJY7GjpTPxS955DQES9bcRg0lpNlLJ
         PC69M+WMy7+e1v/p1NHvMoEBB2Z/m12et8s/6ePg/UJRWPDU44uQQfQljQJH+UD888h5
         BtHDX7n3E/ng/VyvUlk3jRsTY2fvzsTsnI8xEfwA80h59n2MuZ+ZpObmm/W/eG8M6ib7
         vl8idJJIIExVLTPw66UyqLc5cbN6vDrgdEtD8a31x0k8R6nUuVRFO9ykoP0v+Jqtt3Eh
         I+Fg==
X-Forwarded-Encrypted: i=1; AL+hErH3FEzyrY45qQ2i8VPsPcgqEr4lRx9aU3s0Pn3o08CCA3+CpPKy09Iddfwpe627bx2YR7z17JU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPvrIWvWo1xLeA9dxck7KvhB7sqRU9vfNAzzxdGqLY06de8+uf
	EBDlFW+ctQBChr5T0AaYsdHPUrb7pdwAouR/DjAh3eyYuPrMwNw1fnt9OS182+ctyR1W34DOoR/
	X8ENrITrFNuAd0AWweJIsxpigFb9usuVUOQ/ylYGAhZJyUtFC+nujzfu8b4ezmDeCvQGnVsRnye
	z6hRhKLuJtVcJe9fe/6uWItmqBRX8n4abW1w==
X-Gm-Gg: AZFdTZfneV3y7o9cgv1Tm2CogQUrTchC7l4kmbQNHCCZiXX8o7is0MNcpsBdaYY4Kot
	458wCGYCHUx736zWJwz8xMGxzy1uSJKs3DLUPDhSS9zhgn9kSBsZVr4IRhmWAbpIS2DXhUIf20B
	EtEWTKgunS/79mGnl/oBd8ZKr7BX99gUutEvpu1YITk5lAWUxZiv6qCXoY7/UaO+un9fiO
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id adf61e73a8af0-429e8d9b208mr1883272637.20.1797507443394;
        Thu, 17 Dec 2026 03:37:23 -0800 (PST)
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id
 adf61e73a8af0-429e8d9b208mr1883247637.20.1797507442910; Thu, 17 Dec 2026
 03:37:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:10 +0100
X-Gm-Features: Aa3M54ow1wE72I5Zt0p4lrsi20a7DphG7LXFq4Hk92LlVHGrh15GBTr3MQnxJ0g
Message-ID: <CAPx+jO-q58M6GcfwHgCmu1pE+TZpBtBUm8p_7cM7-BkrM99snQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23c974 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=dZbOZ2KzAAAA:8 a=VwQbUJbxAAAA:8
 a=YXFUVzDM3ZxDuwo9ByUA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: HDZoYJNSt5elBgNjPEJKfqEg7CbXMnjs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX+78fE6SsWlTv
 RVIdc1aKltvXZ5I3qI4YdUSYyr/mILU0JZhv7SelqDRz+lEjtioBopS+WW3NS5iiUlRcz7d/zLQ
 RBCz0SI05adJl0fk3NuwJIpRjYOu0Ks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXypUXwdib+XZ6
 Hnhbk3LOiffC5kjk9hHI72EZ3R7T7uUvuc5/CYICUxMzjHZpcLBsunUzgJ13CXevMVEINOi/q+Z
 asLiwCAsqpKT9ILOaJyjQcR5OKs4provQyMBFNjFWqWQ9Mgj3bHO11hYfQZL2g2Degj6BC23TA/
 BTUfjrGyXILrZ4geatJoOo2J1MjEmlZNjRW/y9Jhg1HCcbmOkPCEmz8cJtKFSSaHRPoNShtrM9F
 z+nAJ2vzY2bCRJOvHcf1XuqZtUEYzTkx3VUFBO0iyfAUD73T+yIkyQ8BxArUHkLwdjAZeMOPBgC
 rBnn1HPrUWVEo9tzVcerNOUyuOryXhjK05dxgKj4lQCpseryGIqfVH6PwWhrs9uzsO/NKViqqTO
 yayoTN8rsB5RrWJa57zEcJhMTFheCoK9LNuEcZ+BhHfNDwjjVXflfhYQoIRG+aOb1+daP/CFDng
 12Isio04mUpT6eMfB4g==
X-Proofpoint-GUID: HDZoYJNSt5elBgNjPEJKfqEg7CbXMnjs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Mon, Dec 14, 2026 at 11:15=E2=80=AFAM Jingyi Sun <1045704958@qq.com> wro=
te:
>
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
>
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff =3D 100 MHz,
> uV_high - uV_low =3D 100,000 uV, and max_volt_scale =3D 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
>
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
>
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reducti=
on)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/cpr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
> index 4e86ffc85a5b..a8aa3d889979 100644
> --- a/drivers/pmdomain/qcom/cpr.c
> +++ b/drivers/pmdomain/qcom/cpr.c
> @@ -1005,14 +1005,14 @@ static int cpr_interpolate(const struct corner *c=
orner, int step_volt,
>         if (f_high <=3D f_low || uV_high <=3D uV_low || f_high <=3D corne=
r->freq)
>                 return corner->uV;
>
> -       temp =3D f_diff * (uV_high - uV_low);
> +       temp =3D (u64)f_diff * (uV_high - uV_low);
>         temp =3D div64_ul(temp, f_high - f_low);
>
>         /*
>          * max_volt_scale has units of uV/MHz while freq values
>          * have units of Hz.  Divide by 1000000 to convert to.
>          */
> -       temp_limit =3D f_diff * fdata->max_volt_scale;
> +       temp_limit =3D (u64)f_diff * fdata->max_volt_scale;
>         do_div(temp_limit, 1000000);
>
>         uV =3D uV_high - min(temp, temp_limit);
> --
> 2.43.0
>
