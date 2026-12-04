Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404770;
	b=KCodxHoHsbiC5cjdCsIgtmT7rvvmBh3WrVaQaZ2I/GTZcN6zu3aPoDqSlZOGH6t/UEge
	 EB8mNsp8Hk7LzcaZSN/j2fgrPc55p9UVx8eafXnu5TiHrNWR6IykxzFdLVhWoSwvEuOC8
	 sVgBdAd6apDK1mXCeNIlI6GryUhZgdVZL7roQyF4cBHzMFR/NCwW425bs55vXYst2watW
	 VPKGosTXDybKjoWfrNZVcsLRMWBwElUhKzvD6xGCLR8ecJ0lLBjfnVMBfu/+j1PpzumEO
	 HHFNn0napZEu/J7tBO+yeF6ZS/G39mXEe8GpdjPgwFu7c/5MwCuruz5DMJDKSZi9TYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
	b=oKgykj3AfOf8eCBdtgeR+LYCnafn0idQFoyxeVxtSuFvsBvolHJf4J/rzCxtxAxl8qoS
	 IYzE5GReYLnZZ9HiuSKQhu08euhXPrZTprFtaKaoTdCHJqZONluz32Hg8cJA1Ztds6DOq
	 YTevzAL4VCVOETqwmCsNCIxRGn1/GKvaxzKwzSwlufuGdiChaf97XgKbYG0V6sC/T1fQY
	 3BPzG5LKu2x/f1TMwmqUxthFFlCj1l3wyau3sn+APIBZGBqfIJEm7BFUJwPCsr2sVsATu
	 3OrTaPRK/U5hH6C92JVi448SSerdt0QnMxMaTYkmbslXBjGyMnRlGFeM1tBc7AH/Zgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBllohE9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TG/1w+43";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6ED606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 17:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6ED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBllohE9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TG/1w+43
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQZNc3534170
	for <stable@vger.kernel.org>; Fri, 4 Dec 2026 17:19:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=; b=UB
	llohE9yQFWm40p3MZK+YmXUV4djltYZRXoly3l9NJbMjNL4wv+TVzRf/LkPYY54g
	JPINM0LDelDTz8dlSZZ6HpnaE0wreDjyDBfB/2HDKi5/jQTgfPpV9eY3llFo0meZ
	L6UL79bxvJac1GKD4cyhl1wPgi9qsS4VHu26TCv3l6OiPFMy1r0/gSan7EcFdls5
	3QcqQJO2ufjIgdL3PgVhKwXNyO1d09q0e6OR152/Vex2SvNF8XTCLsJNCiEVENu5
	/AVqufH2fWOVF8TPBH/WtEHSY/xaDrVgODVwlPYrFAeI1Y/NtMIu7LZcRI1u1on0
	/6DundIp8FlK6QmWCHkA==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uj7qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:19:28 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46a5954cdfcso803379fac.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 09:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404768; cv=none;
        d=google.com; s=arc-20260327;
        b=B3n9jNJO1NbS3zVYx+/rA85movbjvVHKHxGbHSILCtKay++mW+eOVCLo6Vq4g8e4qJ
         7MewRCZfmGgs79+dWaOXv6OiY6CJjk8jkZUEWAtwLfZ5lorCSNg3uLjBY1uF4QhjVrbO
         DkVbLcwp8LFYXzUmR2caFB+aJmdYDlBsZ37bSLzlgm0p94gNU1LqWD+u0SP4rbhQPQ2X
         UJ3/y+QjGtSHO4EKbVRKQEYK4xmfAI8PQrbcojPLfx0OBAxID3hyt1TkLG/Zl4YJoNC4
         DbSlk8/uD2tNMK8AXRDheuuLMm6mJE7n6hIC3/SO3qvjS4KrNRhKNfimQ/EOXCjwDZUj
         UBlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
        fh=Czhr0KapBGalPoS6PZu1XQuiUthh9HcFO0xnu9Gn9HQ=;
        b=brvp7VkdpAuGRlIIw2Kr13hyGjJ34MO+dtYHv7krHJkRF1MvXiKLYaHyyiOej4ciqV
         MAyRbyY9n7W+pjceT2LVQWDG0g+sgdMzUB5sK5Peu4tdDLFXvrOwRwSv8Qh9AoB2qlx7
         xAulYk50i0ORrKNpC6bNQZwsG1ZWgEIH5Z0sgpKsqoeZgX/5K+9eXvUHcvF15sC4mhZT
         8/V09XFHSKz6hvkA7X0JWJp7Pk/io1LQITCCuGfVSUrRudJNjG9DThuCwgiFHwt7CbAo
         SJtMQwNPNwc5HRvTx9uqfr7C93dPtMRd6rq/ktcWNY56vm5mRan8Ocdfui1OL1ES2IEb
         zf7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796404768; x=1797009568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
        b=TG/1w+432nU8OgeG9wwkgQuo+iLwNG5q0/KDJQ0NXwEIZZkydClB4lCzuUeIoP6TAW
         Cttv3iHvyQ1Xh50O33jIM7o2K6kDfgOuakYbUEDsP5dfWGB+0GJvcF3DkAnGuPBF/MKw
         4pWtnZd7LC081dgUHKhmBhX9kT7qHXxCoaX0jsaO6oNVg0FAy7jloCfqVkBLH5+jbd4a
         d0xZFeL+c67tbJBVQc+nWkE/1zHIE+dl+qli+0TLw0dCHXSM/OM7TkAn4flf6toXA2n3
         S0FY/g4qtWJ5hyWE3zAiz5k3UDJyhJePLIjycaf+Y+Pk/w5tJq1g/SKVkx2L25h00YFp
         wDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404768; x=1797009568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
        b=jnlA3NRVaBnlDh9DUmGrYwKYdcrl4f7wg1LwMJwdPFT2+fIjxBkjJjZHZnOWwvo3zX
         ZWVHPcGeNZ3EDPjiM6yUgZwoxw+Te4Ee1FgZzQRjF1YjygPGD3k9rfYkfk03T9gbssnj
         B7oQB/m0pfFmmDQiOms42YmZ5Pkg0rgtNjIIb+o86CWvUAht180ZRJBmM3gqs/ABeBf5
         lklCz5Qw3fJxnvR9WvgoRUDITnvVVeEhBvXu1i7oMBYIil6w49T1xWJpdyvxlYqjo6ov
         OayZgznqNzvjfLnQUmuN2ASqxrJ3ScuZ0zU0PTFf6Zbh6GFCqOrHN5U/BbLT5qsfoW0N
         HkMQ==
X-Forwarded-Encrypted: i=1; AL+hErHeDiD2j1OeynoUHOrnfPvt2DYKFKT/yiszmSF5aW2EPFA5Jo+vZpn3DUtSRhmQOUNji9Dd6hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElBLACQZqit0zTZDeaDHWmo0+qQpmFCD4vyl6YE/dWUQUs4P1x
	qor0UwT22HkJH49TzUIzBKvjIYNyasd1QImQHW6tS4whpHFtSUEvUSIpiILhodz1fF+hCc9YVBh
	9FpukPgsGmjPLiCTbzBQ/SnwwbYG9gZ6uA5etkexkATvfd6xfRtwKDNkwOHvbR43q924CWPCr+x
	A+9EPHxhdFIqysqhmWa4+ZeXpgSzvGMAGukQ==
X-Gm-Gg: AZFdTZcrV9Wcg63dKjV6MvsoyFSDknrTiZkNGWhvnK0uqEL8AzYmLJqHyObhg/+VbdI
	2xezZ7ZCCeGDwnC6+duS7JGRSzOCOXw7o7aYhfBO+xoEvB+rg9OiBbxy+DY+FoQjbNUcXGGd7UU
	qgWxScvZNP+P5s6Xmh5Qwo/PhtSOuU8KbngSFjKlnx529VjYdtgLdtuPeaIBXIIUTOziKq7JN9O
	T6S/CFAez15hnJeEUcUCA==
X-Received: by 2002:a05:6870:41d4:b0:4a7:6c8a:f47f with SMTP id 586e51a60fabf-4e3d70ef48emr2425207fac.37.1796404768058;
        Fri, 04 Dec 2026 09:19:28 -0800 (PST)
X-Received: by 2002:a05:6870:41d4:b0:4a7:6c8a:f47f with SMTP id
 586e51a60fabf-4e3d70ef48emr2425186fac.37.1796404767609; Fri, 04 Dec 2026
 09:19:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129011759.1025516-1-vlwwwwww@gmail.com> <20261129090012.183245-1-vlwwwwww@gmail.com>
In-Reply-To: <20261129090012.183245-1-vlwwwwww@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:19:15 -0800
X-Gm-Features: Aa3M54p29f6k-TPXxeN1eRPkgmooSc6tXgdDK0HnFVufOhbxFKbmV0FeD4DgMf0
Message-ID: <CACSVV02yAxsUe--kSfdbBU=P-X27AzVk4XdHYPGiiCpE9HfjxA@mail.gmail.com>
Subject: Re: [PATCH v3] drm/msm/gem: defer shared GPU VM teardown until last
 VMA user
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: UJdlEZ780KH-Dj3w_H9Ogd5iJ4rSIIM3
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12f620 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=tJUeW0cSnZiTI3YlG8cA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2OCBTYWx0ZWRfX5zVn3UPq3tp9
 qdfGtw5OfH8vkZkWTeqeTfuMnWVzJtE9qLI9bLeJe0wG6NBW7DFg7o77BIVlhlZbe83b5ibFhCi
 b2pEIhY3vIaVBhezGpgiKOajB9zhBNko0yxzj6Bg3Gtu02ABvycBzQDLUEcPy+ku5TO0fcmfqu6
 T23W6VDJiiFd22co+EeYgT5dh7Nb1sjgJ5Ty2c+dQVQCNCO3L/ve/VKe2eD0VAEBXEqb78xnnZq
 vVN7jwBp8Q47KbLYY2cIGaGKFwdycuwlEEdMd4gTaXF4atS4qDRc6Y4MyPX0oKdkMjJxN5rHsCk
 rPBmEzy7FgeNlg0Mlpcnsbjv4Jn+vuOsex2fA5EjFDoUXb5i9FE7hkORCyFQc7cuP0pb2qXnPyd
 fT9drFONtXNx615yRqIMu4Z1dmxhQ0F0H0Ve5rCMAVwJRyiDnNJFhvgxUJAm9SWIFAiF7H0sqqE
 amtG4akyQ+z4Xq2RgIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2OCBTYWx0ZWRfXxY5v6kmoylTx
 siMVEzkyGpaoxjjv/wnnhE/U4MSMsN5OCyhvvher4988WCTr/ETbydWvtWZuH3XqY6KuJDRqL2D
 q0PiL/E/sJ4Y7Am0tHysWxI1gwwZcLs=
X-Proofpoint-GUID: UJdlEZ780KH-Dj3w_H9Ogd5iJ4rSIIM3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040068

On Sun, Nov 29, 2026 at 1:00=E2=80=AFAM Vladimir Bely <vlwwwwww@gmail.com> =
wrote:
>
> On GPUs without per-process pagetables (a2xx-a5xx), every context shares
> priv->gpu->vm.  When a buffer is shared between two processes (for exampl=
e,
> an app and a compositor via dma-buf), closing the handle in one process
> calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
> down the single shared GPU VMA while the other process is still rendering
> with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
> faults and display corruption.
>
> Skip the per-handle teardown in msm_gem_close() when ctx->vm is the share=
d
> priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() on=
ce
> vma_ref drops to zero =E2=80=94 matching how the shared priv->kms->vm is =
already
> handled.  Check has_vma() before waiting on fences or locking priv->gpu->=
vm
> so GPUs with per-process pagetables pay no extra cost.
>
> After waiting unlocked for fences, re-check both vma_ref and fence
> signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces(=
)
> so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
> with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.
>
> Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
> Changes in v3:
> - Use msm_gem_lock()/msm_gem_unlock() directly in has_vma() instead of
>   guard(gem_lock) so the patch builds on v7.4/drm-misc-next/stable trees
>   as well as msm-next (reported by kernel test robot and Sashiko AI).

guard(gem_lock) should be in linux-next now.. but if you want
something easier to backport, maybe make this a two-patch series with
the 2nd patch converting to guard()

> - Fix the commit subject in the Fixes: trailer.
>
> Changes in v2:
> - Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
>   under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->v=
m
>   to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
>   Sashiko AI review).
> - Re-check dma_resv_test_signaled() under the lock and loop if a new fenc=
e
>   was added during an ABA vma_get/submit/vma_put cycle.
>
>  drivers/gpu/drm/msm/msm_gem.c | 63 ++++++++++++++++++++++++++++++++++-
>  1 file changed, 62 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.=
c
> index 6ee0e7d14..d224082cd 100644
> --- a/drivers/gpu/drm/msm/msm_gem.c
> +++ b/drivers/gpu/drm/msm/msm_gem.c
> @@ -53,8 +53,26 @@ static int msm_gem_open(struct drm_gem_object *obj, st=
ruct drm_file *file)
>  static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm=
 *vm,
>                             bool close, const char *reason);
>
> +static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
> +{
> +       struct drm_gpuvm_bo *vm_bo;
> +       bool found =3D false;
> +
> +       msm_gem_lock(obj);
> +       drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
> +               if (vm_bo->vm =3D=3D vm) {
> +                       found =3D true;
> +                       break;
> +               }
> +       }

At the cost of an extra get/put, this could just use drm_gpuvm_bo_find()

BR,
-R

> +       msm_gem_unlock(obj);
> +
> +       return found;
> +}
> +
>  static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *f=
ile)
>  {
> +       struct msm_drm_private *priv =3D obj->dev->dev_private;
>         struct msm_context *ctx =3D file->driver_priv;
>         struct drm_exec exec;
>
> @@ -69,6 +87,15 @@ static void msm_gem_close(struct drm_gem_object *obj, =
struct drm_file *file)
>         if (!ctx->vm)
>                 return;
>
> +       /*
> +        * Without per-process pagetables, all contexts share priv->gpu->=
vm,
> +        * so tearing down the VMA on handle close would break other user=
s of
> +        * an imported/shared buffer.  Leave it to msm_gem_vma_put() once=
 the
> +        * last user is gone.
> +        */
> +       if (priv->gpu && ctx->vm =3D=3D priv->gpu->vm)
> +               return;
> +
>         /*
>          * VM_BIND does not depend on implicit teardown of VMAs on handle
>          * close, but instead on implicit teardown of the VM when the dev=
ice
> @@ -105,6 +132,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
>         if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
>                 return;
>
> +       /*
> +        * Without per-process pagetables, every context maps the object =
in
> +        * the shared global GPU VM, see msm_gem_close().  Drop that mapp=
ing,
> +        * and the reference it holds on the object, once the last user i=
s
> +        * gone.  Check has_vma() first so GPUs with per-process pagetabl=
es
> +        * don't wait on fences or lock the global GPU VM.
> +        */
> +       if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
> +               struct drm_exec exec;
> +
> +               for (;;) {
> +                       dma_resv_wait_timeout(obj->resv,
> +                                             DMA_RESV_USAGE_BOOKKEEP, fa=
lse,
> +                                             MAX_SCHEDULE_TIMEOUT);
> +                       if (atomic_read(&to_msm_bo(obj)->vma_ref))
> +                               return;
> +
> +                       msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm=
);
> +                       if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
> +                               drm_exec_fini(&exec);
> +                               return;
> +                       }
> +                       if (dma_resv_test_signaled(obj->resv,
> +                                                  DMA_RESV_USAGE_BOOKKEE=
P)) {
> +                               put_iova_spaces(obj, priv->gpu->vm, true,
> +                                               "vma_put");
> +                               drm_exec_fini(&exec);
> +                               break;
> +                       }
> +                       drm_exec_fini(&exec);
> +               }
> +       }
> +
>         if (!priv->kms)
>                 return;
>
> @@ -112,7 +172,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
>         struct drm_exec exec;
>
>         msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
> -       put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
> +       if (!atomic_read(&to_msm_bo(obj)->vma_ref))
> +               put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
>         drm_exec_fini(&exec);     /* drop locks */
>  #endif
>  }
>
> base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
> --
> 2.43.0
>
