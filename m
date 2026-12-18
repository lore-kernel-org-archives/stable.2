Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587746;
	b=jRLl56nbOjFCd2xF6X5zLctNk/+9Vw6ZRm8EWml3w+jbKIKIPRtxWPbQpjfdJLnelV6x
	 P9gCjeqpsTEyQi2ZeJ22NEv6cxENSJG4XChOiyKPHLdOiUVBIl9FOtvAFujhj3j3Bxy70
	 rLAhvH/M5WXGMfHNd4ofs+eHxjL8LrTRe8EyWkrthcNq3ro5thZTkPJnodhKITG374RLa
	 cb1lOTj78mBJHoatUj/sjVfMg13Ez5KxUjE67DkZ/97djPGueHBVNVBVRtp+NEkLzt9bw
	 4Uc3pki7sUrlsTYodKfJZPBzK6Mw6SzSeyvCVa2UoO4NvfLUPPwXDxvTU7/Jr+9y37w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
	b=dqUb3/eIlJK6+3thM1wwVfvyQ7wfHwPcGUjLZENhYFfq6EtP2GnSvs9ircMIOjUNGAHa
	 yiNAfF2uj6wVJGR+Whe9fVyL4N9LvURMWiYj2o/m8Vg/bK08muPp4KHhPdDg8CDFEL+oG
	 0IbwydbxDD8YfTyO69HDWP0htn+Y5pyfxsm5R0EjDvTGkOpX6jZUhanSBk741LeeDNcm/
	 ZEg3UunA5T7O5cUryBCPrnvvjVtMrLqEH4UL/JapyjTxC4gpnRguMOpt8CzecyMJXS57N
	 zIT3qEEvt4ho+twvZHK6oU5md+fWXKoBTBV/9KTZhVZEwAI90drANjSKDczMXk2VEXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0DVT5Fo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUjeHgRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFBA606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0DVT5Fo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUjeHgRu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6Jm479447
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:55:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=; b=P0DVT5FodkMc9DSv
	Awk2zGv7DcTqPi8WNiexbC9tOwEnROEmq0tc6cq542BMaFFBhXUQ8p5iyWA5a/Cx
	nsXHX3udqhc/R8yR8Tv3gZhefyQMW22j+g3lsDiCeOrU8/fFhPPoS7SDcmDUblF+
	yZaTg/7+bkP/fRcJ8+AOX9XUMNLEo2L8RAIvTCcNkMyl7MTZax/NXgMi3SacOWTL
	LGcPpuDBEPUjIAyyVEp//znb2gUF0FpDTvmfibUHXnQahHVm2nOxbN5wQ/ftwo6x
	H58Y4wxkybRJye5+MMlAAWDnhUiV3szNxLapNpoxbWq7yVp88aAeVlZ1r8zZqcRB
	TCBbig==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2kr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:55:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so562554385a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:55:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587744; cv=none;
        d=google.com; s=arc-20260327;
        b=M2iNu88E1z5XKjJNvGokKVmoWAe2lO+ywLwO/eKaYECDGrt5JQPejFDVDBhL4ZXE91
         vITU3rjN2ypSWHPhuGL6DdUv82/9SaNRMd4vL/pDG6q1yBm7eJtu9ou99aZjIRe5jicm
         cNk43SbY/fE7EixI/3bgCViOPvQNO1D5WA+Dey4FO8OMdUeS8WrUlEGob6txIERcu4WN
         wcrGPfWpZM3iAZRKqtCcaVYZDtXyeO76Vc688AjDyc8WM7RW/qxSaz8vfP4zfPJ6/oOx
         04kbt2ty1MG6x72y6hi8QxRLS75lT/7wJ0tVTbKwbLxQqiDDHyuwzE8u/i9MKTHWmTny
         pxvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        fh=3I53e2Gk+pMeWBkp37GiwUfQFZ0mh+FI7lByxwtpmuE=;
        b=Do8yMhhgvmOvquTUsVlQpwUTYclf7TAwPvqvxd0mrRVCamfUOSQMm618IBMCPv05yM
         gCvjC93ghkjMgU8kTz+EGCwYcKfIxkPL9yisITkBk4ryZvBG49518lRthOQz9uA/690g
         H9zH02G+OLR4nFnmZOwZ+p2bqeeJ0QV0kpZhUYcPlub49Q396HQzwnIt9mmmBLBFaFn9
         yY4aIN888ySQzP5i1tIQPaiHCssUYa3dRSY1xgYu4xK552kz0oY/PrYS8DvmazusbBRH
         jg15uSAM6Vyb0mIvo/VmEftEryIcz82o1+JaDRvabO9hMq3HSilA9+lxv99uV0I13t1d
         B6SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587744; x=1798192544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        b=XUjeHgRul+72yJMrg5kwy0T8sj6KbWeEWb57XQzlcN3hUWNOgOswVLwQgBLSKBlID7
         jWJcqgF4SPKTWz+VsAgqjXfQB1Nyyx+npuuxj6Sa3roXti5M7Zep6oNt7jOUysYAwu8+
         5saVN1JfAZCDFHbR0veLNTyhszrWRsZo/W8jTXTsF94Y/V2cDGvLMFbVeqhxgTQVX4Is
         PnQfGsb1+Av4ppjCEsTYB3bmgkdmEq+ra6MEo8XOi5znEzwM1xwLr2A5ErKkGeo2mBkm
         C+TjF4U5VtyN6uR8n6hsQINq7jOkGh9So5BfdTr6UCpLVx2EDl3kMIM0DLBHMdHyveu6
         5UNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587744; x=1798192544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        b=XhHqU62OYYmBm+Hl/4QAREzSpX3ePsx7Z/4IM4AJY2nsHGAUmsWnqulunzQ+Gtr4Nx
         KkA/h2Ieud1Xog2oco3e0TlpaguxTR93IYII1SIVoob4F7iTZmyM1jn81EHZvoZ+c2We
         JMJMn1aLG1sUNRoiXjiNeQ6dJJa+E2/uk4qyPQ0QlZ9Z6b2glSm1X9m9rs/IZrAXaAnW
         b5ob7Whp4UrIqsI7R4XFqqk4iq3L0de/CZW1lugBwKCy1COcHI1MuxV2aKOn5RfNfFMY
         R1QHzIZalBcCzz79uwex9Xohx9qLRK2r5M3vqVfkt+1x1qSxOd3NMsn5Y6S9SmubcZyk
         qchg==
X-Forwarded-Encrypted: i=1; AL+hErFViisBIS/8MYVANSkbxT32cADhCZJO2k9F7VHDZAlZwQD0CXywlJ1H6q5y02MVB79TSkN6NKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqPtZBRCLp0skF3wunENxt4ZCsmhQNrnYnhikiUTY3ZvHJUHIY
	1DU/q0E0el+Q4MHuC69B7VB/6vJaiQ9xqvBXonZgiYV1EX8boT7ZHoaHSEEKY04EvJNeEWsss0F
	Ikpw41AGuQl04heSWxFw77D/kVDbxlOE1k/fxeb15n8HxMsp1GVHaopcqmE+aALL3NPbBLZx/9l
	LUO7XwfvK9Dzwd9f7HWgRZKB9xzEzoQMZBng==
X-Gm-Gg: AZFdTZfRUFCltX3udQmEN7laucygdTYJrQSHzEqjAwlH0z5wJO4SIUgQACwow4Yzbwv
	Z0SeCpPB2fseYkAg2xhv3Hf/7zYjQzWyyesTj2u3FnrG5ts6cE4TtBKR8Wn6/whjyr3Y8gUjHZN
	FEC0dFYwWHt/6yUsiK6zAsfDcom/R+3WoC4ejBkfeMMxudpgNS6zsd3xhTX/64A9ha0Ov1T+qsO
	IudMi2quIMXmEPlEuASC6NeZIBS1sNkahjr8XgPRWzu3GfOxy33WpERXyw4s61D63Jtq4A7QKjV
	xtjsKVpNYIyorF/rFie+QBR/fXAVGrHS6+Bckmk=
X-Received: by 2002:a05:620a:944c:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94f131751demr629716685a.51.1797587743786;
        Fri, 18 Dec 2026 01:55:43 -0800 (PST)
X-Received: by 2002:a05:620a:944c:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94f131751demr629713985a.51.1797587743273; Fri, 18 Dec 2026
 01:55:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:55:32 +0100
X-Gm-Features: Aa3M54r9QoSBbexo0ho8VO-APQTqhuh5FkQTeaF9u8tMBUHfe4LyiwF_iK_bUjQ
Message-ID: <CAFEp6-3vC6bnG+DXzfB9yswwqt153n55z+1ctA0sF4gzFukJfw@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4SgWakXyryHl
 GPYS2PcKndX+P7Gc7rn8IeEI8KDm4XcUQPk8qDIh+p3aNzyn6ZUG0CPC/IfxmXxw/cddPGIccPO
 161qeADSgpinIukkvaq0r1NokKrpsqZA/RJtCVbcxq9AAaBTcnwlBmgP5go2w4Ek/f7NukoXZ4Q
 A9Zaz8Vp50LynmkDDyuFTHCbONJFQegpBaZ+pluI6S58o7tlwivmgh9UXFbglX9vlbQ9p2ki+dZ
 TWhZkh9oxUwn/K7ECxdrzqfDI9aFfEkCwd118eKiCNU6GqdeWM/utkIAoS5kI0qq3T2+TU/lNfu
 KKZONrP5hQIsCSxzgIWpAWvKNmYHKmEkTF1AtzYU+grub1nexsc4nNRiPUOLO1H5fsyqfCYJR3A
 7+B16WLs60xkUGa3H1wUAGJNfjeA4tpXcqjG1xoOy6MgCJf/Bn4o9b36dkBea/OSbo7BRGTTuf7
 kxbyiYh9wAm7wnLG+lQ==
X-Proofpoint-ORIG-GUID: tl0NdBumk8tAoMRQupqp1UzL3ktq4H4a
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250320 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=f6HmbmUWzevSxzM-J-wA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/5CB2k8xJtDA
 WXo2liyi21sUuDlJ/XKRfkUBfi6QE4Ke1whLqoLJh5IXBOXIjosbNp8PYEKIvldUribxETNPd76
 zIkb2Q3AlZT80BjXlgfYzav7GnQZXJM=
X-Proofpoint-GUID: tl0NdBumk8tAoMRQupqp1UzL3ktq4H4a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On Fri, Dec 18, 2026 at 10:15=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
> wm_output_map[wm] into "line" before taking vfe->output_lock, while
> vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
> stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
> index vfe->line[-1].
>
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>
> Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version =
Titan 170")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/=
media/platform/qcom/camss/camss-vfe-17x.c
> index 9606236046629c2210740d829bbf5f55cbc09f1a..11a1a18dfba1c156ba0dc80f0=
02729cfaf6339ab 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -467,7 +467,7 @@ static void vfe_isr_reg_update(struct vfe_device *vfe=
, enum vfe_line_id line_id)
>   */
>  static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  {
> -       struct vfe_line *line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       struct vfe_line *line;
>         struct camss_buffer *ready_buf;
>         struct vfe_output *output;
>         unsigned long flags;
> @@ -481,7 +481,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u=
8 wm)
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
