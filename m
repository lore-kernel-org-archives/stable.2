Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587689;
	b=j+z5okx9eA1HhQKklnlMVbD9SVAYUCg9+rz5wo7FC+zXY0OUrJoUhtFUZSZwjUlCdzIs
	 6VVDZGm2TrcJTESg2/fWM+XjurBc8eu0xrDFPHeTuhvDhsEFkjWudffAjXlY2iVKvjDny
	 TTNPqha9YLaCRQHSnXTwUyp4yzYmlUDCSVHoD9SeF1xm6n8/JK+T9tA9KLcwjHtRhWj6t
	 /cgFoUAbJgIaOeiSZzb3gNEWmA6VbCkW1sctVSkkK/1PvR80SBIOoxRZETCIfzrq6pmv2
	 u21HCVhXE+J6MdXxBFwc5gy0TwlC0NaWBD1a2Pm8YZh1OTs3jK9VMU+YvJn3pD8Qs7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
	b=bCTci+puOQjgCSyHy3SCuHAwIbR1AKrITHOmdYD+W8WtTpk3x0fJ4yMT4bbQPKmpWlg2
	 aEzTQ97fOv5m0zpTpuYtgxaJw0/Z8q7Q4eXAL2LjNPa0ky9hozuXKTbygiI9katSoMwB3
	 kExccx0uhekdDqZ4rNLF5pEF1E2pLboL7te6pdBl7tuWCAUCV1sj53p5JvR559HS2Jums
	 5O1DmZVBE1tWYlT2xOn5OZOuePlkx2QUFQSlfDp5FCW+UV2BpqQHyncQ9jNJWjlGERT8y
	 8tV3xh0KjBgkZjB3MtjPBJ0fPlFm4qif0YUZoiozVAnSAfJaUjahd7eGF3HqwAa9fOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XrJdAtEs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icdBg7A5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C553606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C553606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XrJdAtEs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icdBg7A5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QgRu1841010
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=; b=XrJdAtEsJQdyx4FP
	+J8JP3dw8pjeMxxhw3Zv1A07qk6SvXxvoXwn1HFjPF+S37QS+3H0qsHKeL/sAXkd
	rolOfuKMXBxK4oLUOyljM/zEW6Vr3dFruGD6IHixKFwMsyUplHZYWbht1eyL1IFc
	HznwCOqttZ45OTWzZ590CyVMSAEadoMh1WgrDEhQFGjoC2mKICnHXQyjEMfhCbs0
	z6Vg8gghqcKRk9DGHn+27UHK1XF5/EO1vyV92EexUmSVvlmAFVDk30RAyUtNewoa
	wyXowqz+XLdwlmGZujlWs1iQuQadNQ7g9DCJ8Dna5WEIpydgRZP+u2mNfkX738xo
	4YGz9A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a20aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:54:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso408807885a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:54:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587687; cv=none;
        d=google.com; s=arc-20260327;
        b=nIBch1hBbcmdyUFGlhBfAeLphppN//R10Q37+FFaFhxa1Z+Tpy3+wsKHZi/a+bghIE
         2+QX6BLScdFBnrGPergJvz2PpandSj/dB6pl8xafs6vpVHGQWGWpsKggykhlGFtNOoAQ
         fYaWn0bpDpgbw1TC3Skhblusewh2RExiWkhEL65ULe8QOh4lMTY6AytBOAISNPMS2ziQ
         npwtLn0qSB51QBuLijhGkPW1tR9fEt0Hw/LBTWVRn47SZ2+TkuEXqwjpiHXdg7ohInnO
         xVRCxgnQVTccQi3+35Q0ysaIQvJPv4C97GtziKQpEPjijV2lpnAUPlKp2CutqRGtDpxk
         L4Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        fh=mvl5119FOXXS5tX5HVtG5C2sTq4yNh/croySnz2nxoY=;
        b=JIv3JoFdS8glAQD53n8qV0dWIe7A+AHCBXOY1OMxjdNqw2JsChTq2Zf1v/zFOUdm8E
         3KOASYuRHlJpCnVkNcrj5xWymCjdY76NkJuDhdqMKSiCix1NpdBGHICqwsSv/5j5gk4o
         /E6ECVTATUX5Hoc3S634BIvTrESVMNyR9syQYEzl7AKcyMOB4XJM0L2Uw9U4/Iff17Wf
         MdHf3cJ+crKc8WjckmqyRdBOpfAl1meqz+8F/VIp68oyiyr5XLisnQXWgknaG57cEavJ
         UqQMG2lzUfVt18EHvIWkc7Fh8Ayf5EAbNbUrQR0tjqeeZwtHzLug9bD1jBQandtfPxsy
         5yFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587687; x=1798192487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        b=icdBg7A5YLwsLZw+SK4RJNzWhqJWUgCV1mH6HBBFs0XThASXRnIFEQhHQ/xKlXgoMZ
         aEHl/+SsOK1bFxta/SQ5z2rhEEccx4b7fhCgtdss0pq/u2GOj5VGZCKTJRL8nhFss4zX
         6cHULgqxSRmNtkYUflpz6juQnND/3vhH+IqjCy+6E55hH5ChmOEO1Wcz0KAM3jftrv2p
         rMGXDBxxSFyiBAzvotWwaJGpFUVdvQYhFXgxdiZaI6f/eQOfeZHN75gu9FP/Ju6LDCH9
         1C3gwKZHztgjXDJMVIoju21fDq+nJ+ngiWUJuY7jZQHWBE32xrghLI6Ff0uEkJ60BlRE
         pvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587687; x=1798192487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        b=gevQifTsdoTP5CMYxzr7+tn0kgXdyXcBSUJzJ+ueqHFfFO8Fs6CYVpuCxfVchT3JYe
         TgSAZuCJl1x3xfvUYleTKZc5eUoL9DeejZ1v2UeX7oiIki5HNCXuaAkdITwRjEVtysdv
         9viJXANkIZ81o0JfGY8RZnX4J2hCxuExgXEYPHhwDBcEDUoAuPWktNO8O8VSTrhg4ZoR
         Bh2O9Hc9NCZl4zNXlHJpBwhYQ9J1sEZedUFYTi2YIqi+mfHUNv6+PevqYrOeqQEPI7jx
         i9ii4uDCuqvi0Z8woewhC67mTgNPInyNG6dbXdxyXHXXOXseFJ97rmlKYAQ9pwuwaCFO
         JxkQ==
X-Forwarded-Encrypted: i=1; AL+hErGSBCTNB7/nuTmrkrkNIZ68dt5tLtzbPMhRWHa+9SVaD1KwRrYrF8gprzjcV2UtIYh2Vrh4KRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uETrseIXi6nir+9HEQlzAxbqyeviTXowK6HClm8C++zaBdlxxTh
	HC+u5ysJB6KEjhdXistCYgBmNIOaYMKpbFTuewfB4s+DgdEKBu5rczePInOMYRjpsSn4Wm+wK4L
	bBc0rUr7GNTsUGnZHMe3zgcarRns9Df/PUOhERa0/dLdQkccoksXBOw1UqKSQNtk0nBEDVGEpzl
	EtlMxQcE+0l4JH+ivNdzfStaaVavhFX2oRS+YO05s4pzpyzhFZIA==
X-Gm-Gg: AZFdTZcOE9cKZDby1gjcBFGHoS/vsmPIVWlk19Fv5h5Vcoun3N/a5vrsh6BmGV6UmDw
	dLreSNNAxCJCVf/JXaGPs8tsEv9OCdbyXKB9PrDDQUZzEqXpDx1CbG8jg9Qv2p70WQnNPeuVfqw
	kFVCKQKNypZddOpijLCiq/HtN4PR+lLv30FpI+Mc9W4uQSyo3IZLH6/0y9+oV8ybXgz5nEa6Kd6
	B7YBGf/wc6mtuv35+MpDenLtIWRlCVG1UEh9lYXM1hZXAV0LT5xB4XjYDnbWIVft5efAvEX6zmD
	irs4ufSAw3YM9zYtEaFeTNZZPu/3Do6VMChQre4=
X-Received: by 2002:a05:620a:8c85:b0:949:f895:1845 with SMTP id af79cd13be357-94f1374d8b2mr587572485a.74.1797587687593;
        Fri, 18 Dec 2026 01:54:47 -0800 (PST)
X-Received: by 2002:a05:620a:8c85:b0:949:f895:1845 with SMTP id
 af79cd13be357-94f1374d8b2mr587570485a.74.1797587687167; Fri, 18 Dec 2026
 01:54:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:54:35 +0100
X-Gm-Features: Aa3M54q_ggqamFAJq4VzrHf-86n6h7aLM_zeUagj9xRKWAXrB1Nbhf0OkJEkpbk
Message-ID: <CAFEp6-2kDO=05vCEhm=BBcQtba_njzwXHMC8-g66sfX=DeBmxQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2502e8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Qvl6eIKdKd7qciIbI_UA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3zx8VPRr7+ed
 N5PP03TIqPWn4J/2HwrZvNuPPlOl4WLOXBgRofD7O3wLiBBxChvKIQkyWNcMlE37VbDebDYdgv+
 mSrIiHSzP3O1rlRCNt/GiSrpaT7jIOjQvuOPaIZosJO168/bFNiuwq2rHPyndMpA8l3E92aOfV9
 Zh9KtfBrhpYnbSvXLL3IavaqBEkQTsO+sK7mS8dk6OpM09i5egz4iPn2JTkJg2XNvtwuAU/cc7f
 1vC8+X8ESUnd8+QdznQuGJc8m1tzwGPVMOFe5dPxmhuAgKqOgcn7ySfRmwYSsiN4bqlqcb6MSbd
 gi2RD3XHfzR9VfRLjHnaCgsCfG6Tc3mA+aSebPf54z/FVKxVNklx37VGMZSbzyMZkUr+9AHvnvG
 cYsNNPPMlGGio/09/J2A34BPAFc66F7+dqnHcuAzgRKYFa2t5avIrtNVr7doWMfjEYmqanBUgdq
 4eNy1CTFO9EOAT8iEBg==
X-Proofpoint-ORIG-GUID: RJMW1vQ0SI6kNweBF6J86Wem3yvX1xn8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8vZri23kzHFw
 PhiBquNUwZK87VpOqaWrSGwxH0XFN0ClqELcS2L9QBoCkgvJgY63ndRJTjDmFXmjlGb4vbACK01
 wdtJrefb/inctRXqDN0PJWY8sTfzWGo=
X-Proofpoint-GUID: RJMW1vQ0SI6kNweBF6J86Wem3yvX1xn8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On Fri, Dec 18, 2026 at 10:15=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> Hit the following crash during stream-off:
>
> Call trace:
>  vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>  camss_buf_done+0x48/0x60 [qcom_camss]
>  csid_isr+0x230/0x4e8 [qcom_camss]
>  __handle_irq_event_percpu+0x68/0x2a0
>  handle_irq_event+0x4c/0xc0
>  handle_fasteoi_irq+0xfc/0x1a8
>  handle_irq_desc+0x3c/0x68
>  generic_handle_domain_irq+0x24/0x40
>  gic_handle_irq+0x54/0x140
>  call_on_irq_stack+0x30/0x48
>  do_interrupt_handler+0x88/0x98
>  el1_interrupt+0x38/0x60
>  el1h_64_irq_handler+0x18/0x30
>  el1h_64_irq+0x70/0x78
>  cpuidle_enter_state+0x294/0x518 (P)
>  cpuidle_enter+0x3c/0x60
>  do_idle+0x158/0x2c0
>  cpu_startup_entry+0x3c/0x50
>  rest_init+0xf0/0x100
>  start_kernel+0x7c4/0x7d0
>  __primary_switched+0x88/0x98
>
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
>
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe =
core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

The same issue existed before the move in 10693fed125d, but that would
require a different patch for stable.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/medi=
a/platform/qcom/camss/camss-vfe.c
> index 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0=
b569aea615b3e9c 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
>   */
>  void vfe_buf_done(struct vfe_device *vfe, int wm)
>  {
> -       struct vfe_line *line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       struct vfe_line *line;
>         const struct vfe_hw_ops *ops =3D vfe->res->hw_ops;
>         struct camss_buffer *ready_buf;
>         struct vfe_output *output;
> @@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>                                     "Received wm done for unmapped index\=
n");
>                 goto out_unlock;
>         }
> -       output =3D &vfe->line[vfe->wm_output_map[wm]].output;
> +       line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       output =3D &line->output;
>
>         ready_buf =3D output->buf[0];
>         if (!ready_buf) {
>
> --
> 2.34.1
>
