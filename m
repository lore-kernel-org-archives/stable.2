Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740173;
	b=lKY/rudNBGm4JpkpLkC40rVobVmFDRqn/Pou36qI9xa4CYzL9TwrNgezJ9xzyH796HsU
	 b6dl1uTa6B0YzK2m5Au5jC01XtMUNHkagUKWRIBc4ebtNZWILfz4aexNWKY7GJFWQQiNH
	 nJGBH0ywowV/Ey0X2XZ5w+i5r6kodVsUkv3ANQuaO9gW9go4FdVWKK9HmqYEbU/gDsUuP
	 dyoe+87oYhDvBISykiRntRygnS9o8uc1fgp6YXVK8BGqTpP+VAf7JT06wFMEqZiKB5Gcm
	 t0XcIYW5inY0jWn0bFzc/IvmIVRucVuBwfb/SDCYcTAUa0YnsYCUX6t5hrGTT7UtAJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xUBZpl8Sldiorym4iXxQBS7eEsW6S1Kb47AKulzI9f0=;
	b=qdAhXuIlyDpibOwuH80YBCdi89yWPJwJYrJqawJ1b5ZVJQsqaUxBZDfqDQKRSo8zrM/I
	 W/YjJYRGaF2Qra4SvAK13jkP4J39ywikiyY5A5k1HN9SD7HEkBchidkewQUWdxWKYcF0z
	 e2/jxH6FR/FHO5dOjAplzDCuoluvhoT54SEPPLe67WWPeX2wB4rQt1g6kIX+1IYzJpUhK
	 orZWGiFfdxZjQT9Un9p2DWKXtIDKPnJy1sSgg/gvJc+EosYt1CRqn5qDQ5DJNvRcmOedv
	 NNyajpdVpnIzuz4K4je1bEBn9Cwt5Ozu2lrAjeqnuLxzUlkdKYDnlegBYOKRbBcAF4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GXNX6hVN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HrY7HJoP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9A3606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9A3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GXNX6hVN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HrY7HJoP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DApmv3649315
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 14:29:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=xUBZpl8Sldiorym4iXxQBS7eEsW6S1Kb47AKulzI9f0=; b=GX
	NX6hVN18C6ig4YM7tAUbBeLKde7GSwvL7vL3T1l6UDWL7kBePpc5Y3vkeoQhXqYa
	iEgU/mWlkgl6l5sgCSvXThciVxM3EPOkwxyz0rCmt+jPC4UZrPNsTPim1OGE7qKE
	9cmM6QxAa1CopZPEOHBA8YlHUJvl30DIbcXf6HCpt3Aeoro3vtZuQDDQlVrXjH10
	Bsx7mvzk4oznVXNj3p/gdibqSl8UghLfI4v/vKtraQfNqM+H/SEkdg+j/QKizoz6
	dCA5GPp5ZXkjLsl1462Kv6APzNouatw9qOxNtL2gVxDZw52PnxX7H0k6FvBdlgVm
	QB9sM6JwfwrQaCbF5xBg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j0c4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 14:29:31 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46509ab0149so3794328fac.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 06:29:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796740171; cv=none;
        d=google.com; s=arc-20260327;
        b=DjB1e8YChQHjmaktzKuIUWjDr9+s+nYIk9rx+5YjondSd6j+mZpPacJ9/VfX+zXm/I
         kgKB7gL7/DlQVsl3ZJreZpWoZSAUdva8sVHnC6wI9Vwn9t6w5S7mrx7GoIXGnY6Q3k3I
         g0rgGXAVSgzbvy+eSao5D6N/CYGtgvJAHfY4FnQfw8FcoAfA1qoTCZzbkmOfTmeFxlTy
         bHVrGHkM5Z0XQB/SAx4cSbzV7L3UCz8svLzFurp3vZ+Ai+neRxHPPf4V/L7RWuqoqCsT
         osLm/Bn8mmpT4zTUQXtJfF3HcpMAotRfPYI5Ub6Y4V7qPQmIQxnUkGEbG0icGHN2/jmY
         OgSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=xUBZpl8Sldiorym4iXxQBS7eEsW6S1Kb47AKulzI9f0=;
        fh=liP4zci7p07o/YQth5kcsQv8SkWH0mKehl1LT/Y8Ft8=;
        b=CMMQmTdJSDx0n9k4EwJgJY7vjvmo0npypXQH7bK6hf9mfNgAW8Gv/8iSaIO93/TAhJ
         QAQEwxtd2lpx47VuYo10zzycQKoFaSAbLxEA4u6bKu+pQ9EhnvjXiCy/ctzX8w+smkbF
         vDqWwbyneAD3U60VhWbBgLSCRu5b/POrcXSoggd23inHbzc4E1sPl+4B0/gPYu+2xKgZ
         BiiC3wWMOHwhmoq0kXvhsdji7SHjU6TQK+paI5TIWnuz+jA/VohRRDaQ7BaLvowIAQQZ
         zpFWI2ef6EIaNikpriqCUuTScekIy6ARu67xpiT0vA0mJ4qqhrAEHl9Cy0KWN8gBHBwp
         Q2iA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796740171; x=1797344971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xUBZpl8Sldiorym4iXxQBS7eEsW6S1Kb47AKulzI9f0=;
        b=HrY7HJoP69+/kx/7qk6PdSlBFzocJIi3m8zG6KkRfa71nl9g7rVDG+diUPxnulH16g
         p6gJDtrzZTVBMeGJPbHrWDoazgUdEJe5YgC8dufrPfP9W2Ymhp9p9sTRsREJNXCb5+b7
         ChbJWPR++GPdT4GRVUK+nV+bIIEiy7Oy7bcoZMEcA/MIhItT8kVIpCo8L9Ug3+3utsDs
         BV5FMz8weYZwDxvkDSWqgZxkCmUOFDDUCaRAXPFFuQjJq1LMS9peAXitv6jVZMsAIqIt
         TapQGgvR8oYqIv1vlYd/RBB4ER0VB7Qr5glI3a0CQFOkO5zRVjxlCwD99yGFR41F/zvz
         HS3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740171; x=1797344971;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xUBZpl8Sldiorym4iXxQBS7eEsW6S1Kb47AKulzI9f0=;
        b=RQ5XJBQiNeUj5G3rxyIvFCDVredwyn+HRdwjJOunyxphcnhE6PFCgR/bK13zIzmDq0
         mTiS2rC5puixtQ22Evyu1l57DzPmJbNRb9dwZehbgse6YJfz3siFFXpqxzWWer+Lghas
         WgGHTx99tNdVd5Xf2iPHAM1epSJlv7RHHVleccxrCz/2+PMBnyBcpA5Svc6dXotEVcei
         v1ZgW4wcrB9gijTJi1JE1XlfW2yAIK4eS47/jTB7MwSF1Ij2ZAWcONFqHupYde7rdT+Z
         1DUNgptw8XzrXH/XZs+7i1XW7u3DjCFa3g1kGl2Y6ybw6kBLXPPdpCZPaq1UhXGgl8Ej
         MrKg==
X-Forwarded-Encrypted: i=1; AL+hErHL0yx1Vt3cHg81rTx0RI2k26n3O3qCzMhS+4KVRiLuOmnfhBXbDajogHM2WMSQ4vS2cFAdcGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pc529h99w75LQd8qPLlPC5E8tk0ONRi9PK7YGvwJGGGnqq0hZ
	u0Hm+ylAPT/iZBTI2hv8KgarXPzrG+kcgvcBqr7l25mzJlNNJ+NhMC4x5oLtQTN49ZdbWrxARkI
	CJygYRcIYYTenZQFQ1mfWaygjLGgMYREtZ5uR0gq460DQ2//AdFatHoBKSuyQ9V3F3Qzf0HyDqZ
	JI563F/nCpPpQTnq7fy7lq6d4qbzBttJEf3g==
X-Gm-Gg: AZFdTZchCXRi84PZXSOgl/wPeisJ4JQnWP0GpfWUAyeObCtJ6P4iNDL5K8qomAHAwkF
	yzacQT/t4jXBbTFx0y7PiWR2Ltn/wmIEt+fH4s10bhMrz34rV8tiuYc0npoNVNFXz4L/7HMdacC
	XEOwUiFV1+D9uvbux/Qcr/3hi8Yj/tOHW/5TLtk6tCI1iW3djhOtEiNox0udzrbStWs0G0sDbHu
	erSwTyrGfT7kqYBrMRFOQ==
X-Received: by 2002:a05:6871:8907:b0:4a2:443e:d9bb with SMTP id 586e51a60fabf-4e3d74db430mr10849543fac.46.1796740170705;
        Tue, 08 Dec 2026 06:29:30 -0800 (PST)
X-Received: by 2002:a05:6871:8907:b0:4a2:443e:d9bb with SMTP id
 586e51a60fabf-4e3d74db430mr10849511fac.46.1796740170065; Tue, 08 Dec 2026
 06:29:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118020716.1698-1-arpe1618@gmail.com> <20261118020716.1698-3-arpe1618@gmail.com>
In-Reply-To: <20261118020716.1698-3-arpe1618@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 06:29:18 -0800
X-Gm-Features: Aa3M54oCuP9CqC5xkb40zErGOHPKTIS2w-iK_iWQkpj8ABNnUOJ6r8ItpvS6pBM
Message-ID: <CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com>
Subject: Re: [PATCH v4 2/5] drm/msm: Mark the VM unusable on out-of-order
 VM_BIND unmaps
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Anna Maniscalco <anna.maniscalco2000@gmail.com>,
        Julius Bairaktaris <julius@bairaktaris.de>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: DT-fnPXOzw2FvkDimXczH-2CJmEbOyja
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX4OYxT/KWBz9B
 r9qM3R4NE9v41XV4TuRFGPuzpqhCMOabSpaC/k4TJfScLP3pm0YWrwyCkscThWPnFQfa3thz6yD
 xBUr2WjTLXCcgJamE9qPbq9bALD/YLJLoy5LLmCjv+OMa0LB+M1lP/WbxgW41xZtOa95Z4TwuzK
 7ISupm4tWybT0MVqcKKXj3oQsvU5xp5NR0lrqNGvClRSlj7GTnXO0vJU50EeP6y2xCCk9BXwafn
 Ph7nJImhL+meRyfMGrY3/8b5gpniLEH9QsJrr0Zt76r9qlaZLtyV3U9pHAMd6RhyXBRKaFa3YCX
 lNJ92JjbCFGU2Os+bhb5tJjLi1NUBQxS35wBQEOmdO28eaervzqcdsXzafYZpiOmaibajKhj98L
 coIUOonhmWwMyO+ZxuTuwOkvLawSm8zVjbi+NGWgQoT6NA5tbCphQDeNmcPcWS3z7CcCBwtgWth
 8dSnbyT4tANdLnabx6Q==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18144b cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=KehW0oRegq9TX2as_HQA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-GUID: DT-fnPXOzw2FvkDimXczH-2CJmEbOyja
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfXznWcLDk+78BE
 /aG7QlwIitBUhtIIAg02OUMac2uQ/hp1HsW9bNRs44CTRFthiWnA6hVThTvagg2TRZhykOmXiH6
 oDCVBtaG2BFVMuAWfSqXfZJF5zPy7ms=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080050

On Tue, Nov 17, 2026 at 6:07=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> msm_ioctl_vm_bind() updates the VMAs of the VM right away, and queues
> the matching pgtable updates on the job, but the VM_BIND jobs of
> different queues are not ordered against each other. A job can thus
> unmap a VMA before the job of another queue that maps it has run. The
> unmap then finds nothing mapped, and drops the reference that its op
> holds on the object. When the map runs after it, the pages it maps are
> neither tracked by a VMA nor kept alive by a reference once that job is
> done.
>
> Userspace is expected to order VM_BIND jobs that touch the same range,
> but the kernel must not end up with freed pages mapped when it does
> not. Treat an unmap that finds part of its range not mapped like a
> failed map: skip the remaining maps of the job and mark the VM
> unusable, after which SUBMIT and VM_BIND fail with -EPIPE. VM_BIND
> pgtables only use single-page granules, so such an unmap error only
> means that part of the range was not mapped.
>
> That alone does not catch an unmap that runs while the range still
> holds the pages of an older mapping, whose own unmap is still queued on
> a third queue. So also have the VMAs that a job maps, and the unmap ops
> that undo them, refer to a small refcounted object that tells whether
> the job has applied its updates, and handle an unmap that comes before
> the map it undoes the same way. In msm_vma_job_run(), read
> vm->unusable, and set it on such an error, under mmu_lock, which also
> protects the done state, so that the result does not depend on the
> jobs of a VM being run one at a time.
>
> A job that fails in msm_ioctl_vm_bind() after it queued pgtable updates
> is freed without applying them, so the VM no longer matches its
> pgtables, and a later unmap of one of its VMAs would be taken for an
> out-of-order one. Mark the VM unusable in that case too.
>
> The patch and its changelog were drafted with an AI coding assistant.
> The issue has not been reproduced, and the change has only been
> compile-tested.
>
> Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-214650@kernel.org
> Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Link: https://lore.kernel.org/r/CACSVV00ZppfBKwsHJ+NBYBB7a2f3g1O=3D6J4Gt1=
m_A74fudZQoQ@mail.gmail.com
> Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
> ---
> VMAs that the shrinker unmapped are no longer marked mapped, so no unmap
> is queued for them, and a VMA whose map has been applied is fully
> mapped, as VM_BIND pgtables only use single-page granules. So the new
> errors should not trigger for userspace that orders its VM_BIND jobs.
>
> Not addressed here: a queued unmap only holds a reference on its
> object, which does not keep the shrinker from purging or evicting the
> pages before the unmap is applied. Julius Bairaktaris' "drm/msm: Keep
> objects of queued VM_BIND unmaps busy" addresses that:
> https://lore.kernel.org/r/20261111080619.244138-1-julius@bairaktaris.de
>
>  drivers/gpu/drm/msm/msm_gem.h     |   7 ++
>  drivers/gpu/drm/msm/msm_gem_vma.c | 126 ++++++++++++++++++++++++++++--
>  2 files changed, 127 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.=
h
> index d8ec696d89d7..3174460def2e 100644
> --- a/drivers/gpu/drm/msm/msm_gem.h
> +++ b/drivers/gpu/drm/msm/msm_gem.h
> @@ -164,6 +164,7 @@ void msm_gem_vm_close(struct drm_gpuvm *gpuvm);
>  void msm_gem_vm_unusable(struct drm_gpuvm *gpuvm);
>
>  struct msm_fence_context;
> +struct msm_vm_bind_done;
>
>  #define MSM_VMA_DUMP (DRM_GPUVA_USERBITS << 0)
>
> @@ -185,6 +186,12 @@ struct msm_gem_vma {
>
>         /** @mapped: Is this VMA mapped? */
>         bool mapped;
> +
> +       /**
> +        * @map_done: For a VMA created by a VM_BIND job, tells whether t=
hat
> +        * job has applied its pgtable updates.
> +        */
> +       struct msm_vm_bind_done *map_done;
>  };
>  #define to_msm_vma(x) container_of(x, struct msm_gem_vma, base)
>
> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index 2f0698df1a9a..228c16a3d9e4 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c
> @@ -63,6 +63,12 @@ struct msm_vm_unmap_op {
>          * a submitqueue (ie. process cleanup)
>          */
>         int queue_id;
> +
> +       /**
> +        * @map_done: For an unmap queued by a VM_BIND job, tells whether=
 the
> +        * map that it undoes has been applied.
> +        */
> +       struct msm_vm_bind_done *map_done;
>  };
>
>  /**
> @@ -97,6 +103,20 @@ struct msm_vm_op {
>         struct drm_gem_object *obj;
>  };
>
> +/**
> + * struct msm_vm_bind_done - Whether a VM_BIND job has applied its updat=
es
> + *
> + * The VMAs that a VM_BIND job maps, and the unmap ops that undo them la=
ter,
> + * hold a reference to it, so that such an unmap can tell whether the ma=
p it
> + * undoes has been applied to the pgtables yet.
> + */
> +struct msm_vm_bind_done {
> +       /** @ref: reference count */
> +       struct kref ref;
> +       /** @done: the job has applied its updates, protected by vm->mmu_=
lock */
> +       bool done;
> +};

We could probably just attach fences to the vma instead.

But I think a sufficient and simpler thing would be (1) handle errors
on unmap, also marking the VM unusable, then (2) extend the
only-do-unmaps-when-unsuable to all remaining jobs that are run later
on the same VM, not just the current job.  Ie. so if the VM becomes
unusable between the point where a job is enqueued and when it runs,
all the later MAP jobs would skip.  This part of msm_vma_job_run() is
conveniently serialized on mmu_lock already.

Basically all the kernel needs to protect against are having pages
mapped that shouldn't be.  So having things not mapped should be a
safe error path.  If an UNMAP managed to run ahead of a MAP, this
would prevent the earlier enqueued but later executed MAP job from
leaving pages mapped when they should not be.

Btw, I've pulled the first and last patch from the series into msm-next

BR,
-R

> +
>  /**
>   * struct msm_vm_bind_job - Tracking for a VM_BIND ioctl
>   *
> @@ -119,6 +139,8 @@ struct msm_vm_bind_job {
>         struct msm_mmu_prealloc prealloc;
>         /** @vm_ops: a list of struct msm_vm_op */
>         struct list_head vm_ops;
> +       /** @bind_done: whether the job has applied its updates to the pg=
tables */
> +       struct msm_vm_bind_done *bind_done;
>         /** @bos_pinned: are the GEM objects being bound pinned? */
>         bool bos_pinned;
>         /** @nr_ops: the number of userspace requested ops */
> @@ -156,6 +178,27 @@ static inline struct msm_vm_bind_job *to_msm_vm_bind=
_job(struct drm_sched_job *j
>         return container_of(job, struct msm_vm_bind_job, base);
>  }
>
> +static struct msm_vm_bind_done *
> +vm_bind_done_get(struct msm_vm_bind_done *done)
> +{
> +       if (done)
> +               kref_get(&done->ref);
> +       return done;
> +}
> +
> +static void
> +vm_bind_done_release(struct kref *ref)
> +{
> +       kfree(container_of(ref, struct msm_vm_bind_done, ref));
> +}
> +
> +static void
> +vm_bind_done_put(struct msm_vm_bind_done *done)
> +{
> +       if (done)
> +               kref_put(&done->ref, vm_bind_done_release);
> +}
> +
>  static void
>  msm_gem_vm_free(struct drm_gpuvm *gpuvm)
>  {
> @@ -243,7 +286,7 @@ vm_log(struct msm_gem_vm *vm, const char *op, uint64_=
t iova, uint64_t range, int
>         vm->log_idx =3D (vm->log_idx + 1) & ((1 << vm->log_shift) - 1);
>  }
>
> -static void
> +static int
>  vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
>  {
>         const char *reason =3D op->reason;
> @@ -253,7 +296,7 @@ vm_unmap_op(struct msm_gem_vm *vm, const struct msm_v=
m_unmap_op *op)
>
>         vm_log(vm, reason, op->iova, op->range, op->queue_id);
>
> -       vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
> +       return vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
>  }
>
>  static int
> @@ -361,6 +404,7 @@ void msm_gem_vma_close(struct drm_gpuva *vma)
>         drm_gpuva_remove(vma);
>         drm_gpuva_unlink(vma);
>
> +       vm_bind_done_put(msm_vma->map_done);
>         kfree(vma);
>  }
>
> @@ -484,6 +528,9 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _o=
p)
>         if (op->obj)
>                 drm_gem_object_get(op->obj);
>
> +       if (op->op =3D=3D MSM_VM_OP_UNMAP)
> +               vm_bind_done_get(op->unmap.map_done);
> +
>         return 0;
>  }
>
> @@ -541,6 +588,7 @@ msm_gem_vm_sm_step_map(struct drm_gpuva_op *op, void =
*_arg)
>
>         vma->flags =3D ((struct op_arg *)arg)->flags;
>         to_msm_vma(vma)->mapped =3D true;
> +       to_msm_vma(vma)->map_done =3D vm_bind_done_get(job->bind_done);
>
>         return 0;
>  }
> @@ -554,6 +602,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, voi=
d *arg)
>         struct drm_gpuva *prev_vma =3D NULL, *next_vma =3D NULL;
>         struct drm_gpuvm_bo *vm_bo =3D orig_vma->vm_bo;
>         bool mapped =3D to_msm_vma(orig_vma)->mapped;
> +       struct msm_vm_bind_done *map_done;
>         unsigned flags;
>         int ret;
>
> @@ -571,6 +620,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, voi=
d *arg)
>                                 .iova =3D unmap_start,
>                                 .range =3D unmap_range,
>                                 .queue_id =3D job->queue->id,
> +                               .map_done =3D to_msm_vma(orig_vma)->map_d=
one,
>                         },
>                         .obj =3D orig_vma->gem.obj,
>                 });
> @@ -601,25 +651,34 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, v=
oid *arg)
>          */
>         flags =3D orig_vma->flags;
>
> +       /* The pages of prev_vma and next_vma were mapped with orig_vma: =
*/
> +       map_done =3D vm_bind_done_get(to_msm_vma(orig_vma)->map_done);
> +
>         msm_gem_vma_close(orig_vma);
>
>         if (op->remap.prev) {
>                 prev_vma =3D vma_from_op(arg, op->remap.prev);
> -               if (WARN_ON(IS_ERR(prev_vma)))
> +               if (WARN_ON(IS_ERR(prev_vma))) {
> +                       vm_bind_done_put(map_done);
>                         return PTR_ERR(prev_vma);
> +               }
>
>                 vm_dbg("prev_vma: %p:%p: %016llx %016llx", vm, prev_vma, =
prev_vma->va.addr, prev_vma->va.range);
>                 to_msm_vma(prev_vma)->mapped =3D mapped;
> +               to_msm_vma(prev_vma)->map_done =3D vm_bind_done_get(map_d=
one);
>                 prev_vma->flags =3D flags;
>         }
>
>         if (op->remap.next) {
>                 next_vma =3D vma_from_op(arg, op->remap.next);
> -               if (WARN_ON(IS_ERR(next_vma)))
> +               if (WARN_ON(IS_ERR(next_vma))) {
> +                       vm_bind_done_put(map_done);
>                         return PTR_ERR(next_vma);
> +               }
>
>                 vm_dbg("next_vma: %p:%p: %016llx %016llx", vm, next_vma, =
next_vma->va.addr, next_vma->va.range);
>                 to_msm_vma(next_vma)->mapped =3D mapped;
> +               to_msm_vma(next_vma)->map_done =3D vm_bind_done_get(map_d=
one);
>                 next_vma->flags =3D flags;
>         }
>
> @@ -628,6 +687,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, voi=
d *arg)
>
>         /* Drop the previous ref: */
>         drm_gpuvm_bo_put(vm_bo);
> +       vm_bind_done_put(map_done);
>
>         return 0;
>  }
> @@ -678,6 +738,7 @@ msm_gem_vm_sm_step_unmap(struct drm_gpuva_op *op, voi=
d *_arg)
>                         .iova =3D vma->va.addr,
>                         .range =3D vma->va.range,
>                         .queue_id =3D job->queue->id,
> +                       .map_done =3D msm_vma->map_done,
>                 },
>                 .obj =3D vma->gem.obj,
>         });
> @@ -701,6 +762,16 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops =3D =
{
>         .sm_step_unmap =3D msm_gem_vm_sm_step_unmap,
>  };
>
> +/*
> + * Whether the map that an unmap op of @job undoes has been applied.  Th=
e ops
> + * of @job itself are applied in order, so its own maps come first.
> + */
> +static bool
> +vm_bind_map_done(struct msm_vm_bind_job *job, struct msm_vm_bind_done *m=
ap_done)
> +{
> +       return !map_done || map_done =3D=3D job->bind_done || map_done->d=
one;
> +}
> +
>  static struct dma_fence *
>  msm_vma_job_run(struct drm_sched_job *_job)
>  {
> @@ -708,13 +779,16 @@ msm_vma_job_run(struct drm_sched_job *_job)
>         struct drm_device *dev =3D job->vm->drm;
>         struct msm_gem_vm *vm =3D to_msm_vm(job->vm);
>         struct drm_gem_object *obj;
> -       int ret =3D vm->unusable ? -EINVAL : 0;
> +       int ret;
>
>         vm_dbg("");
>
>         mutex_lock(&vm->mmu_lock);
>         vm->mmu->prealloc =3D &job->prealloc;
>
> +       /* vm->unusable is checked and set under mmu_lock, see below: */
> +       ret =3D vm->unusable ? -EINVAL : 0;
> +
>         while (!list_empty(&job->vm_ops)) {
>                 struct msm_vm_op *op =3D
>                         list_first_entry(&job->vm_ops, struct msm_vm_op, =
node);
> @@ -730,7 +804,17 @@ msm_vma_job_run(struct drm_sched_job *_job)
>                                 ret =3D vm_map_op(vm, &op->map);
>                         break;
>                 case MSM_VM_OP_UNMAP:
> -                       vm_unmap_op(vm, &op->unmap);
> +                       /*
> +                        * An unmap that finds part of its range not mapp=
ed, or
> +                        * that comes before the map it undoes, means tha=
t the
> +                        * jobs that touch this range were not ordered.  =
If the
> +                        * map was applied after the unmap, nothing would=
 track
> +                        * its pages, so handle this like a failed map.
> +                        */
> +                       if (vm_unmap_op(vm, &op->unmap) ||
> +                           !vm_bind_map_done(job, op->unmap.map_done))
> +                               ret =3D ret ?: -EINVAL;
> +                       vm_bind_done_put(op->unmap.map_done);
>                         break;
>                 }
>                 drm_gem_object_put(op->obj);
> @@ -738,6 +822,15 @@ msm_vma_job_run(struct drm_sched_job *_job)
>                 kfree(op);
>         }
>
> +       /*
> +        * Mark the VM unusable before dropping mmu_lock, so that the map=
s of
> +        * a job that applies its updates after an out of order unmap are
> +        * skipped.
> +        */
> +       if (ret)
> +               vm->unusable =3D true;
> +       job->bind_done->done =3D true;
> +
>         vm->mmu->prealloc =3D NULL;
>         mutex_unlock(&vm->mmu_lock);
>
> @@ -783,10 +876,14 @@ msm_vma_job_free(struct drm_sched_job *_job)
>         while (!list_empty(&job->vm_ops)) {
>                 struct msm_vm_op *op =3D
>                         list_first_entry(&job->vm_ops, struct msm_vm_op, =
node);
> +               if (op->op =3D=3D MSM_VM_OP_UNMAP)
> +                       vm_bind_done_put(op->unmap.map_done);
>                 list_del(&op->node);
>                 kfree(op);
>         }
>
> +       vm_bind_done_put(job->bind_done);
> +
>         wake_up(&vm->prealloc_throttle.wait);
>
>         kfree(job);
> @@ -968,9 +1065,17 @@ vm_bind_job_create(struct drm_device *dev, struct d=
rm_file *file, struct drm_gpu
>         if (!job)
>                 return ERR_PTR(-ENOMEM);
>
> +       job->bind_done =3D kzalloc_obj(*job->bind_done);
> +       if (!job->bind_done) {
> +               kfree(job);
> +               return ERR_PTR(-ENOMEM);
> +       }
> +       kref_init(&job->bind_done->ref);
> +
>         ret =3D drm_sched_job_init(&job->base, queue->entity, 1, queue,
>                                  file->client_id);
>         if (ret) {
> +               kfree(job->bind_done);
>                 kfree(job);
>                 return ERR_PTR(ret);
>         }
> @@ -1604,6 +1709,15 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *da=
ta, struct drm_file *file)
>         if (ret)
>                 vm_bind_job_unpin_objects(job);
>
> +       /*
> +        * A job that fails after it queued pgtable updates is freed with=
out
> +        * applying them, so the VM no longer matches its pgtables, and a
> +        * later unmap of one of its VMAs would be taken for an out of or=
der
> +        * one.
> +        */
> +       if (ret && !list_empty(&job->vm_ops))
> +               msm_gem_vm_unusable(job->vm);
> +
>         drm_exec_fini(&exec);
>  out_unlock:
>         mutex_unlock(&queue->lock);
> --
> 2.43.0
>
