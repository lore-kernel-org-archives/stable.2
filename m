Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911073;
	b=4WS1tdmlJeAaFtb0MZH/JhCoo5W1sKE56au2nQM6AX14/gPtWhFgsfG+wdA6rrqmGzxc
	 q/48039s7tLs22ID4yoDSDtcVj2cW0QA70D+zLwt/KxybvAtI9J0vdUP2fb4JxZRX5lB2
	 jhfJYAeBDB3vwyUMpf24AOyGx0vkswQ2F4bexYihL90c5liUa7dpZaEhAijXqriRqTW2I
	 IgOLEcSlZ2++LwD/kGxFFWEvqoiZ44mQZzXrGBLSte9jrE7DKJX8h1frWcxH4b4Qqsp6+
	 /6RXGXfbdioZLdxfDiZZIG4Uv3Fh1tB4QRwei7TojbHd8FAcBAaeZo8ZGVcKxILxX+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
	b=kbQGk9nl0DdyLck/nwttz7epPdX2gz1r+WwuwvrGZB7Jc3uXP+yD3XeAQfrhLJJ1BYNq
	 L4F9AQ5Ci08mgcebuwxwisn6BWdiW0dxqWTlIyX+y7yPumQXPVb+Tv+kEyqhzSObZSBQR
	 NK0XSNprbV3zsF2vXgUQAYAweIgBlJrPcy6kF3Tt0FXVzizCXCVTURWs3XR3KM4VoMefg
	 tkfnQfwp8bdOG+qi9lU6bAA5gAWr2IlKm7IzoQS8pvGhdRqGU4ZRO4S/OfCqDuSvB3aKb
	 nZUZubk9EtHJ+TlJ43Nqnfi24HNPR/ksJzvv1ao1RQHPgjTjCr/admwy6KB2krtLgcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+He80Xn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDZAXrXh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D43D606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D43D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+He80Xn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDZAXrXh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAR9bB2396612
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:57:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=; b=b+He80XnQfzZZ0CL
	tECvh23ECGvU9d3TJnJ/XCa4TEU5EWw2A4C6qHnRcCWwwoxVXfh34w1O8RHnfX0Z
	CJOS/xrRcswENXT7vZ4aIVbiqqrr7r0U9LU6p3LN3XwKEFbMgRG9iuKpMrnzh0Dq
	sC2qhrS5Mi6HK9w0eQWfAR9xNnLsnge3dR9pvwOV5jmudblgoiw2DtNFs5AceJKE
	Tu2TVr2XFSacsHeLd0+HcaWipiD/XqBo8zb5umUWaUlTtYiSxYURPeosNHKLYnB+
	H+oQ9gKdHpKII8CMdffQCqu3QICItbQdNF2GkCX5k48a0CfGaNzmFTYiMfIB/ff8
	bBeYtw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9ye4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:57:52 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921e1950a0dso40629456d6.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:57:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911070; cv=none;
        d=google.com; s=arc-20260327;
        b=OP3LqRMBgpTaxvtQ8jPndModSLSu0xioYhSzgqdRY+UX8aP/xRoysRW5uqSNjdLx3G
         PXXD4socVdtl0cw8LkJWZaqDtlVclYW/No4ZcUFa/liym+NH8e24fgP5SdzQqGtC9pYd
         UlKWhrAJ9b+Jdnt8DuQ3o9GfbnmWHAkgLEclbUTYdyz1zAT2g0Rx0HoSAaE3xVGkjz9J
         V9GUU9pn/NN1CElYs/W4oJZ7NcKG1jHLXLFBMxFbvsOf3+DbQ4KOmUXez9RvaTDFArdO
         rrk0iDayNPPR2MGYYhzAskbKYf3m1O0hvgLDulwgWtLWuFjk3dZAOz0Lz2pt5JzXqT5r
         1WPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        fh=EN7kDriXDGFNN/FaZyPw6bQCD2h4Y4whADbVdtzDN2Q=;
        b=FWY1JDS5TxCc6zKHS9Jdydf4K2lqwsw6u+DTA2pUBxtSQ96Z5S+Yko9JNDNV0UE+KU
         zzYOb6BuXqPOLjK/DyFI2V5yD/l9gIvRNeOS6M2UY7Tr38On18d9gWJ+Gd5fTBSS8vSG
         wQ6JDNWF4FFZksbzmdCpRfb58gZDEMH3Q09w5U0DWZDAtVTvMVsgcy+urdvnSAq5DtoA
         b1+jwKrOcV85/brRhrqLidQRh/NZiu31Q8dnVBjV7d0lq8h8xg1bacvjlN1jCfOiV+kw
         mi83INag+NMzBLXREyQ3K8NcFLrcN+F1iSjDDsx+xxLLmOIXRQLxvFt3OZRAR26Up0x3
         PPsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911070; x=1797515870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        b=eDZAXrXh0gsrzJ+rIezU1v3H/iH/qtqiXNSnAF9PUiok+ObE7xjaR8GyFLzDSK+xun
         EtqGIPe+VHcglpE7iYYsBnZm5iTG9q0F/B09kbM5PDJ1qYWXaxD+L5N30xRM722c0Mgd
         VF4bvr6s9iXGzHuSGiCwwUR0odCIcrrj64tVSnIR5N1+e+im1p0GqUoOBjzkis/Y+VuS
         TW2sGygc3VxChVav3fGWmvncSOBxtDc82CgwuSMt/N5jLwVwr8yEv+loXnkVXGODes2X
         CkVeNwhIEZnEMWTnRiP+t1Kbc/r06zT42avmuW4jxJqwfjTpnCCZple2h93tm0PkVKS8
         GZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911070; x=1797515870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        b=26LvE8Fw/IyuJ5eSaqYOVqKoob9rfHJaFLe2Gm7GxwgD/gST5DgOhdl2SQsVspLpYn
         NQ+CGrwY6mTnq2djfMWa2K+XUrQ4hfG7TMQvQRrJz2QBIjgx5B+/tpunXYtNKfpHqp/p
         5b1wdj7+XPFjQYuTXGR5DrJxAfuBJCWAs27rXzePy/ps/GH1+HZTlRXbvU/5ZAAJx1p0
         5Y6WvHt4zxH71f26kXWVkynCK0NHoOkSFfUvGdPhajqUZ3ugG9OX3tms0v2xKv7rEaN2
         BCPycvxMELX2zrSOOu1lmGTU7TGvXzcmssTtUEYouSTyOo7S6sjkOfsUY/7qqva9jbux
         lU6Q==
X-Forwarded-Encrypted: i=1; AL+hErEPYi5MT73lIg/qD3eaFlXiFb3K5bFT/7w+LC5yYsuk/x9KK3i6/N7iKn45UQyh+8PQRfMyZuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGTB4iieGRWN7kQJl71oOAK2tl301LBnrpzWEBs2R43ipjbFH2
	95S+STlD/40It3A5jPoMMkeXGvJs2QqjcQMaaVczO6p/gAbS6jd0cUBqld/RnJLjfwRPOcJTp2I
	JlAo94roUfA381KhLmYBUpRBecg8T6TAE1sZ3heQiV00MssWiZcbqkbdxrHKCOfADvbPTIqevaH
	3vqRQKeK4BMKMyAnx64U7HMbjfZxBRW9xqGw==
X-Gm-Gg: AZFdTZcJBZVun6oTKVQrRPNNqsIQEvS21J3756UaxZHmVLd7WMDjCbqOBcFbN1l1g0X
	H/QHK6HptLHnvCMcldwXwSxb91JUkLAAWRn7cTKpYFtBu58V28rheRVW7gxGo6QUUs357rD4G8W
	6U40E/9ybrpdPtUTZ/sE/xV2mPl8Ww/MB3DSVikvHQS26dnZnO1z8NEFk5W2LASMsMG9zB2VBSJ
	Hxxp3qFTnmEfsKRlqM65Jm7TkQfMtabsPH/rSDIT/Ji5TcgF/ucL0jMVp953bmnSDwfAANq4rLF
	xJcr7hmcYcki0i6V1++VdJYmtl1S
X-Received: by 2002:a05:6214:508f:b0:921:3766:8301 with SMTP id 6a1803df08f44-923c36bb09emr92952456d6.30.1796911070228;
        Thu, 10 Dec 2026 05:57:50 -0800 (PST)
X-Received: by 2002:a05:6214:508f:b0:921:3766:8301 with SMTP id
 6a1803df08f44-923c36bb09emr92952086d6.30.1796911069581; Thu, 10 Dec 2026
 05:57:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210125438.1009023-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210125438.1009023-1-yuanfuxie@stu.pku.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:57:39 +0100
X-Gm-Features: Aa3M54oliN4bt8tWklqSlvb5fh3_DgltY2zQKaKntFjK181wiRMKBVYsn6sKcCA
Message-ID: <CAFEp6-38B9TTvERBNk-Z=Hv6GD+Dut+L8MDXz6+KJtBfYLYEKw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: set vdev drvdata before registering it
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX75aasDz8XIMx
 kVVTOpFnPN/TR77ShbkQPbsK6QabbQ+77UtEE7i/O1xr1bLQwCgFmfIRW2pHl/nkJTVSKYLYnZX
 RK/b/ZBF1dxCXm+JRuLb7tdWJy6BqmtvU9iOp0zKC9M74f8GaXKF2YHf2psseY7NhoU7QZXeNUZ
 qcCZgkcFr5RaeQ0bBrvQIMP/bxez4YhNDq8nTBc7tf+1bMKs2QenqS7kcoMXivdlBLb4ZGAYySQ
 8qNhO2+XjkkPKI9BsDsi1JeUvRe6YK/u8XnZm0C+hy2ZImRd6zkUJ2KxAyk0Ok8HARie9y0kgcc
 pqrvdAhMQlESc7QcKF1d/xeGKSMX8G5RUA1uiSh2SSP0YpsO/IztRLeEvvIc7qBkdY7SRBkeOv4
 +AFhfRn6tXqiH6mSAwuoxq04jyWLqNjewMpjwuO0s/5tspxz23i9wxYkwBmmSjQy321yuZgTy7X
 1xCSbZa+QGIY9msxsJQ==
X-Proofpoint-ORIG-GUID: hB4EKm2_xlTAOfvJ3lGDBI0vanMYSBOG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX5Y8ctZJ8ObOV
 t+Sw3HqKcPyGUPSLgdWxpuApHWfTF1CtBILoKfy4s9Hf1+A1JjjO8OCrGgfLEPDHoj5r58CYtZ9
 ADKUcrvQ1XQRo0O9uWokaEd5z6g0FAg=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1aafe0 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=IevqP2JQML44671D0EUA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: hB4EKm2_xlTAOfvJ3lGDBI0vanMYSBOG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> msm_video_register() publishes the video device node with
> video_register_device() and only afterwards assigns the driver data
> with video_set_drvdata().  As soon as video_register_device() sets
> V4L2_FL_REGISTERED, the character device is openable and
> __video_do_ioctl() lets ioctls through to the driver callbacks, but
> video_drvdata() still returns NULL until video_set_drvdata() runs.
> An ioctl(VIDIOC_ENUM_FMT) arriving in that window reaches
> video_enum_fmt(), which dereferences video_drvdata(file) unconditionally
> and reads video->type on a NULL pointer, crashing the kernel with a
> NULL pointer dereference:
>
>   BUG: KASAN: null-ptr-deref in video_enum_fmt+0x5f/0x280 [qcom_camss]
>   Read of size 4 at addr 00000000000009f0 by task v4lpoke/88
>   Call Trace:
>    video_enum_fmt+0x5f/0x280 [qcom_camss]
>    v4l_enum_fmt+0x115/0x22d0
>    __video_do_ioctl+0x317/0x650
>    video_usercopy+0x3a2/0xa00
>    v4l2_ioctl+0xd6/0xf0
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> Move video_set_drvdata() before video_register_device().  The vdev
> pointer and the video struct are already fully set up at that point,
> and video_set_drvdata() only writes dev.driver_data of the zeroed,
> not-yet-registered device, which device_initialize() does not clear.
> This matches the ordering used by other V4L2 drivers, e.g. vivid.

The commit message is overly verbose for such a simple issue, could
you please simplify. This is just a logical ordering problem, the
video ops can be invoked as soon as the video device is registered, so
drvdata must be initialized before that point.

>
> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video devi=
ce nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/qcom/camss/camss-video.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> Tested on a v7.3 KASAN + LOCKDEP x86_64 test kernel (driver built via
> COMPILE_TEST, probe driven to the registration point by a stub platform
> device): with the unpatched driver, an ioctl(VIDIOC_ENUM_FMT) issued
> inside the registration window crashes the kernel 3/3 runs; with this
> patch, the same ioctl in the same window returns 0 and nothing crashes.
> The window was widened to 3 s by a kretprobe on
> __video_register_device(); it is a few instructions long in an
> unmodified kernel.  On master b83b037f934ea2bc only git am (clean) and
> checkpatch --strict (clean) were run; the touched file is byte-identical
> (blob 0852eb6f1315) on current master e844957d87c06463 and on v7.3.8.
> A reproducer package is available privately.
>
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 0852eb6f1315..22c03be7849c 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -739,6 +739,7 @@ int msm_video_register(struct camss_video *video, str=
uct v4l2_device *v4l2_dev,
>         vdev->queue =3D &video->vb2_q;
>         vdev->lock =3D &video->lock;
>         strscpy(vdev->name, name, sizeof(vdev->name));
> +       video_set_drvdata(vdev, video);
>
>         ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
>         if (ret < 0) {
> @@ -747,7 +748,6 @@ int msm_video_register(struct camss_video *video, str=
uct v4l2_device *v4l2_dev,
>                 goto error_video_register;
>         }
>
> -       video_set_drvdata(vdev, video);
>         atomic_inc(&video->camss->ref_count);
>
>         return 0;
> --
> 2.43.0
