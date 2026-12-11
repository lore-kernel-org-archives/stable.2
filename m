Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002559;
	b=sR4QsPi7ILfnkm5vCGiFCDDr6zgPC+L2K96XLelewvXAMStQ5QZJaC6ytsSAEG5q4NZm
	 P3/UAxFbJR2vaAbbAyV1Dz643cc8G5kUYrNohRyft+6G3pPh6wL9BVyavtheepAmPU3jx
	 Jq4YoExri4wc7QylgTZdct5kS8nH9XOezaXscWincWHz320BfVgOwSnDNrZvVv+qNZBUw
	 jzKOWvONy2VVBhrdG9QBdFY/UNpVAgEs01gA2Q4Tckfoi2EhNVtCEmFkSp/Cc0DqB3j8T
	 Aj0O+QVw6fGb+fCnxNpk5GsRxHYsB+872YIe2XHRjegS2GNA7xojlVQNTHvIQiYXfxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
	b=FrtBFR8u8YbmiSyr/gWSexvBiA5Ax0YUO/x2iCMGWakSqojdhOKBvYHeSULiBNSWBn53
	 MsAQ39YGTRy96h82rgvqURuu4azfCCLAxR7eYnpl+BAalKpdYQQi+7htvtU8mIBoNip7L
	 AWJidcJSwqPIDhIEMu4fogtvU45blInJ+BhaCd7QScHwE/y5OZn9zbuQ4DwhadaCVMZDG
	 Cq3oxAh+UPJXt0vZC+9P8zk0MNiuRDvsdUyumnKed694S6nKwwTRwWHA1KgcXfM07lbpa
	 gnzoGXxP1/4tqgl0MPQEJWb7x/B6FlogrT2SlpUqyzTMfuiiuV1L8btcme4T6tIqhdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrnf6MNZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krp9YNQj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF3B606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF3B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrnf6MNZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krp9YNQj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwENe1724340
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:22:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=; b=lrnf6MNZ/gzFPFEn
	15YAXLD+jE5DasOZia08r7PSm9+RUP9pVHnkLdFkGeeGIqjfZvmFqq36ENCwJhpW
	+ynmStJfBK34WotGuhrouxRxEolS6eOW9fCPpUKoTOSaExqU6EgfOfOAlP2IJoJR
	poiTQDehEpNO0ln/aiOhvMNpPy/Akz0pOgvMPF6qf/e5umoUhcRoyUx93IXAvmm7
	viV+W4uxZlrbzVz0KDDnfNKzAWpY9nxawgkyUdC2JMnRf8jcn9kJy7y758qM3yUv
	X59Ivfw+rOSHu/ksFyWL5bjkPo51F+cPUUjBpbH6R1LVYECVd8p68LesHWSjVK9+
	+pbl5A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaycw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:22:37 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f02370d352so85852e0c.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:22:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002556; cv=none;
        d=google.com; s=arc-20260327;
        b=T92ppopBhmmAiAS5lrSUK1gfS3UkyIVuBDavEdn0nD4BqrmUUX4zW/7YExKX0oS9Pf
         yyvK2KBw4hqWFh8mJzXHYdP/fdI8UDhiVTPt5QvYcsqCvLW+5hedB0tfjJKuJJCctgDa
         jv4W7FNiKDVfmbuB2nCiEPDoO+pTIQMeVthOan0FJm6vKD363XEIFq41+Pim2lknHMcl
         aMRatozE3p8aH2G2d3GSXLo5QZKJT3RuQSbiyTvip10Ym1tfLjAHxy9DIyW0w/TLp96u
         t89UIM6T0sqgREvislSQTTRl1J8y0psxflGdBV9HAyQmVUf7I7GAzXEA7bW7Zn+6orl8
         KpuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        fh=CvGL5NUjRcSP7T+pRKadv6jZc10ozfIQpy8LxgR8VTk=;
        b=SuCVTtjzcNsSnA3/37FIpcBcCjrYsKnQxPh8GeLAA9Js77WuHLyxgUZlBLtSH8xnRG
         /rSS2Q6G4509vUWQQtzQ8TjgFOw4no0O3neij0y1FKDlNVpuW9lB2fsacpfgPmqSH5eL
         UBtAkDd+vzodYngVGe7vc6GX9fvW1NFn2Ke/41YdrEbUN12h6acOrdTMDO4V8sSAiupV
         DC8tZQij4lJibiMMG56mlDB/H4B/zOWvzCybGf1bFqU+ZnPcTl+NDGux5UbeM26C2Yxj
         E8zIQb/+g5fik66qWdQ+chY0Md5GPH53wMZLEjGLWaBPmdpiDBjvnAL/M+XF2S0uQ+16
         HqXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002556; x=1797607356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        b=krp9YNQjfiveg4tR4GdFa/D/rNHYhXXxW4pOI58qXeYpE6aSzHxhMM1wGR4aWWdoHG
         1ffO8LzIwHBGcroxdyI1O9gb3OzqqlGKCYe0ilB1NB43KoWrZ8g9woPSuGRk4dLc49k9
         vpf5fVpxtMZXBbaWM6KujadhJ/N0WA7B63nfqYk/3Sl3cpCSo168OpCgNMqkOtB96MXg
         /5oTHIp/F4LuBQ9ILMEtd2ngAhmnw/kpHw05Ork3gQGq6FqSqYEToxsaiBhhGU5gXODA
         3foN+53LCC582ld+rqTi3qaduJTJKvZFM43kvy/1M+ACer5d7ZoBw4IEVKWvs+VQaQ4f
         6ymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002556; x=1797607356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        b=wV6PNXjZcopHK+dVmRpVc7gBOHJ1s0K6rYPDllkf9nQEoCztdDLFObiIPSY9m5iqzN
         zFQ2TkQWCXolvIepg3Q3bU176VqoUEQY9XldNCC4uKLYooJC3xUKuN1eViAAxmqTxmEV
         hIjyyK3Y+fxK9f7/LPoYlrzKe5GSyh7vITMkhELLJ/Z42u8sFeAXsl+US0+osb5IK+R0
         NqwwNUtoA5jD1Tx/lumjl+u2WQm34X8eFBBtAOftFIstb0NV+guLPOLz8BigxBA7g12h
         Qu2xJOem60qaxR07hDvOSu6mOX7SsczNafGZ+vqamC5HOfc5m4LT4G0oU9ywrQ+7UY75
         sxNA==
X-Forwarded-Encrypted: i=1; AL+hErF1BEqQ/J7VPremeJ12lAxkICA2Y7PB67aKpZTLen5+2GlGmm+RWXZdswpq4nZopVNtvRrWNNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi8HRDy/HAHy0ogJMiXF7D4GvH0QkKFnhbCSeD4W50NKDdG+o9
	NqN+mHacfynygnh3duK1AXHd2/5KZah7vj1nBImuPuiT1aYLJYK5jTk9lGBlIE4PGVc1BnnIoMK
	bxx72OQbQtLKNFPVMXpzV5oOBY+2Hd5pYiDqiOBkxzSLLoS4g+VwSvT0YXv6mD9TfpTHU47OTOB
	EWGXzNveebRv4/QqaPCI6WWSKj7ooQmwVg0A==
X-Gm-Gg: AZFdTZd1dVFRRUPW5Oy88QAaLMAbkSWxFWXS9bGKRlA2WWeL1F026RP/T3aGw7teG4F
	kb+g2IlmK925P/WGpk8I9OAr6GwIZiGT5b+ZO2DpSqsK7uW2svdjliUJO0wLJzwYslusMIQu/4E
	2K5cFqHhe0/E58sBLt+c29q0htwH+roR1V24PqKnk8YSxyOJe5x13huxv9exFgWvBYiR1K
X-Received: by 2002:a05:6122:8707:b0:5f1:7a1e:4ea0 with SMTP id 71dfb90a1353d-5f17a1e51bdmr339189e0c.20.1797002556385;
        Fri, 11 Dec 2026 07:22:36 -0800 (PST)
X-Received: by 2002:a05:6122:8707:b0:5f1:7a1e:4ea0 with SMTP id
 71dfb90a1353d-5f17a1e51bdmr339168e0c.20.1797002555876; Fri, 11 Dec 2026
 07:22:35 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-fix-genpd-resume-power-on-v1-1-0ef791a73783@qq.com>
In-Reply-To: <20261203-fix-genpd-resume-power-on-v1-1-0ef791a73783@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:22:23 +0100
X-Gm-Features: Aa3M54ocDX5uMiuK3SKZyYCE52bJg1trRh3GfbGcMRQsmo6TSwvyybhV8neqqMQ
Message-ID: <CAPx+jO-WFZtz1q670ub6X-RkSVyrdcn64qgtLcFhbLOnPSeMWw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: Propagate power-on errors during system resume
To: 1579567540@qq.com
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rjw@rjwysocki.net>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXxtjCoEvO7aN2
 Qva6W29hOvxDNNn/ZXnEKahKUlxFqAozVZ7eCgIVDbyxTRkUWEYc+Fqfa2oEyEQdojwR+ycsIpQ
 PiysTInL/NCHicTn67VrTSbghZfyZtU=
X-Proofpoint-GUID: lY59CCjni4Ghsg1_VHjgddbL53z9e6xJ
X-Proofpoint-ORIG-GUID: lY59CCjni4Ghsg1_VHjgddbL53z9e6xJ
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c153d cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8
 a=TGO0fDnR1mFVfxpfzlIA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4l7j/GfpnFgb
 kTcamI/w8UjqBJQtjdfCIRibsqCSBp76XfgwPXACOiTocPzgE2iDl+lIrie81dmYwFhN0+vJBPp
 Lh2b3uG+9c+DLOkbhJ6lSXu05ww1zH/cOCiFvVgrnEI/m396qUsFzh7tjS+IL7CJ/nAzk8VP7Nw
 O0680fK3Rt1OVIlvCDTwab3JZkh1yyfk49uMMzoJfQIg7i00BWoKDoUMtkzIVnMbyZtFSAa2WhB
 X94ntcUtQX7tCMmicj/fMvVCVBq1Yj6isM2PERqgznljrj1b3R9Pcnqnnnif97X9jfiREJmGqjZ
 7MElTEWkuzOCtQHunXoQrrU99dwpY1/8veJpeWhwEsO4z1ihQwctzlhCYV+WESpihu2dpBxwkKu
 DwvyVYyV8q9e7ZZzFcVfyM9Sdb4/rt/Umug0TWy1ns4Z79K7jqoNllcWds7r2bOf2Fr4S0FXByP
 Ek0HUay+PLj/uA4HdRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 11:09=E2=80=AFAM Cunhao Lu via B4 Relay
<devnull+1579567540.qq.com@kernel.org> wrote:
>
> From: Cunhao Lu <1579567540@qq.com>
>
> genpd_sync_power_on() ignores power-on errors and marks the domain on.
> Genpd can then attempt to power on a child after its parent fails and
> run device start and noirq resume callbacks with the domain off.
>
> Mark each domain on only after power-on succeeds and return the first
> error before either callback runs. On failure, drop the parent
> subdomain references acquired by the attempt and try to power off the
> parents already processed, in reverse order.
>
> Balance suspended_count even on failure so the next suspend waits for
> all devices to stop before powering off a shared domain. The void
> dev_pm_genpd_resume() path logs the domain name and errno.
>
> Fixes: 802d8b49a770 ("PM / Domains: Introduce simplified power on routine=
 for system resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

No, I am not sure this is really worth it.

Skipping to call a driver's ->resume_noirq() callback() when the PM
domain didn't get powered on correctly at system resume, sounds like
it is prone to cause other problems.

Kind regards
Uffe

> ---
> I found this issue while testing RK3572 power domain support.
>
> genpd_sync_power_on() discards power-on errors and marks domains as
> on. Device start and noirq resume can then run with the domain off.
>
> This patch returns the power-on error to the PM core before either
> callback runs for the affected device, unwinds parent references and
> balances the suspend count. dev_pm_genpd_resume() logs the error.
>
> Validation:
>
> - Tested in QEMU with injected power-on errors. Before the fix, device
>   start and noirq resume ran after the errors. With the fix, the PM
>   core received the original errors and genpd skipped both callbacks
>   for the affected device. In a two-device test with a power-on failure,
>   the shared domain's suspend count returned to zero after resume. On
>   the next suspend, the domain powered off only after both devices
>   stopped.
>
> - Tested on OK3572-C by injecting NPU parent and child power-on
>   failures and a shift-ready timeout. Genpd returned the original
>   errors and skipped the NPU consumer's noirq resume callback.
> ---
>  drivers/pmdomain/core.c | 56 ++++++++++++++++++++++++++++++++++++++++---=
------
>  1 file changed, 46 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 4e0a76f1f08f..00211ed76d4a 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -1586,17 +1586,19 @@ static void genpd_sync_power_off(struct generic_p=
m_domain *genpd, bool use_lock,
>   * @use_lock: use the lock.
>   * @depth: nesting count for lockdep.
>   *
> - * This function is only called in "noirq" and "syscore" stages of syste=
m power
> - * transitions. The "noirq" callbacks may be executed asynchronously, th=
us in
> - * these cases the lock must be held.
> + * Noirq callers must hold the domain lock as callbacks may run asynchro=
nously.
> + * Also used in syscore, cpuidle and CPU hotplug paths.
> + *
> + * Return: 0 on success or the power-on error.
>   */
> -static void genpd_sync_power_on(struct generic_pm_domain *genpd, bool us=
e_lock,
> -                               unsigned int depth)
> +static int genpd_sync_power_on(struct generic_pm_domain *genpd,
> +                              bool use_lock, unsigned int depth)
>  {
>         struct gpd_link *link;
> +       int ret;
>
>         if (genpd_status_on_unlocked(genpd))
> -               return;
> +               return 0;
>
>         list_for_each_entry(link, &genpd->child_links, child_node) {
>                 genpd_sd_counter_inc(link->parent);
> @@ -1604,14 +1606,40 @@ static void genpd_sync_power_on(struct generic_pm=
_domain *genpd, bool use_lock,
>                 if (use_lock)
>                         genpd_lock_nested(link->parent, depth + 1);
>
> -               genpd_sync_power_on(link->parent, use_lock, depth + 1);
> +               ret =3D genpd_sync_power_on(link->parent, use_lock, depth=
 + 1);
>
>                 if (use_lock)
>                         genpd_unlock(link->parent);
> +
> +               if (ret) {
> +                       genpd_sd_counter_dec(link->parent);
> +                       goto err;
> +               }
>         }
>
> -       _genpd_power_on(genpd, false);
> +       ret =3D _genpd_power_on(genpd, false);
> +       if (ret)
> +               goto err;
> +
>         genpd->status =3D GENPD_STATE_ON;
> +
> +       return 0;
> +
> + err:
> +       list_for_each_entry_continue_reverse(link,
> +                                            &genpd->child_links,
> +                                            child_node) {
> +               genpd_sd_counter_dec(link->parent);
> +
> +               if (use_lock)
> +                       genpd_lock_nested(link->parent, depth + 1);
> +
> +               genpd_sync_power_off(link->parent, use_lock, depth + 1);
> +               if (use_lock)
> +                       genpd_unlock(link->parent);
> +       }
> +
> +       return ret;
>  }
>
>  /**
> @@ -1737,10 +1765,13 @@ static int genpd_finish_resume(struct device *dev=
,
>                 return resume_noirq(dev);
>
>         genpd_lock(genpd);
> -       genpd_sync_power_on(genpd, true, 0);
> +       ret =3D genpd_sync_power_on(genpd, true, 0);
>         genpd->suspended_count--;
>         genpd_unlock(genpd);
>
> +       if (ret)
> +               return ret;
> +
>         if (genpd->dev_ops.stop && genpd->dev_ops.start &&
>             !pm_runtime_status_suspended(dev)) {
>                 ret =3D genpd_start_dev(genpd, dev);
> @@ -1861,6 +1892,7 @@ static void genpd_switch_state(struct device *dev, =
bool suspend)
>  {
>         struct generic_pm_domain *genpd;
>         bool use_lock;
> +       int ret;
>
>         genpd =3D dev_to_genpd_safe(dev);
>         if (!genpd)
> @@ -1875,7 +1907,11 @@ static void genpd_switch_state(struct device *dev,=
 bool suspend)
>                 genpd->suspended_count++;
>                 genpd_sync_power_off(genpd, use_lock, 0);
>         } else {
> -               genpd_sync_power_on(genpd, use_lock, 0);
> +               ret =3D genpd_sync_power_on(genpd, use_lock, 0);
> +               if (ret)
> +                       pr_err("Failed to resume PM domain %s: %d\n",
> +                              genpd->name, ret);
> +
>                 genpd->suspended_count--;
>         }
>
>
> ---
> base-commit: f38b782ce0702cd07438e982ee42e1f9427d8946
> change-id: 20261203-fix-genpd-resume-power-on-c78e4b4044df
>
> Best regards,
> --
> Cunhao Lu <1579567540@qq.com>
>
>
