Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798351510;
	b=F89TBhXS/5CpdNVvXsjBxrqQxZnQ3A0XTj0oCp+rdd7O2ZnL8n4lxJ3JbQzOXKXWGsbr
	 K62wq91D0RQeYWLVFz/b2MWWC5eLRoA7p5QKfkfA4t09mnLsagISpfVXLh5rGalDS+FLU
	 G6IxJJZstqihVaHbWAYt38AneTE95IYs42MxG87SdhGyHHp2kuQQeGuvwHf64gRwQxAYM
	 MKi8vHvRZlCr+KNtj00CToimpIFKQbW+oNVj3opvCM/1F+Vj8iA8D0sS7+IiS4jyVdGbW
	 Lu4Dqn7DJGzEmqzMlzmtfwMnesxZajWQjiFNTVZcp79lzah2evNDnwDdGR19Uc8a+Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
	b=dSdaJBjllVL5lmI/rbnvVRuwsrkZKTsPTUOdNnQKxdIhjmyZOSQUQpmHtVq31x1ld1Ig
	 QfuPinGkJfOYq0HqvHdb4CeSeipxl2uAAY6Kd6rRNHY/7/wugO2D38BJ5rOtxW1HOG/Q7
	 rHIIOJ31qk2yYpXKrt5OXjUX4VJqwg9HRREOpfzvqwfSPTV/1tg2hz5QiPyK/ymeVY2m8
	 y/etlDtMJScKBF0eWgDSQb+rhmcmBKt3qN6+Gkb9MbvYA86GliuZ2ejhCMhkMtK8mdmgY
	 PNx+fknMpl8gkNhmnnoV79IDgShxVJhXTn/4futFz2eySu7UyB52vR3wyb8ySB8LBFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIjFGZ+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1D0606A321
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 06:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1D0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIjFGZ+7
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-924824cbf5eso51017526d6.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 22:05:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798351508; cv=none;
        d=google.com; s=arc-20260327;
        b=Tz+43IMJhe+mET2p2JDFUrTPoB61i+53rY90iGhxG+rZa3Gzrk7mo9OPpIiHLl1qUx
         TAbf+g+dvyrgLJmPzYcBm95ZiaLSidihAclZbh7QdhclQcovviVuFV1+T4NUrDKL6d0m
         U59C+TwVXeWe/yfpUikvdiQWczkcS2MbhBQCfoXqdIMr/iH7OoBO1pXIbwDo6iLh/G5X
         HN6PLktVgQv2+f6zGUHZE5PxJuGEf6qcsuUMHvIHxcmGu/ydO/7xI1xVxA1AWiCD17Nc
         F7ceTu1RqcbMS6/ePDzIHkW1Bjxq09oaryNSgZN3TSZrn5+0i9f4/HkFTcAn9esTsUai
         tXjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        fh=4cEdJWa/74OojJuCKjiEkVo/g8n2gMYQG0gqmwpSghs=;
        b=TR0crS9OiMP4zt5mSyhbPxYULZSulRLKCi+8QrBRzseJK5Lqgq8Z/eTKqEt16ZVJ7i
         AUjzQeA2ulN+xFVU4elZgF8N2LRlEE1Z1xrw98dCppl5Akes/siKv+pTzcor6m2Accsi
         ZVGI0/k5WrBMMwrNrCJVnecm9hNoOccmbsmV2GWBU/bh2ngtH0DX+qQim4R1aNHpDkD7
         XDIcbNad5JrBZ8m3ewRLwXmLyC2qjsPHMkTgzWrbTaQn5U0p2TNGgnphUy7NpvsF8uc6
         cd1vpLycal+EKmeK/ogikfpflCrIlHPD1pkPUBG0AueT5NSL9SGBD/JogLuCD+8dzbf+
         /pjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351508; x=1798956308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        b=BIjFGZ+7iK148xYY98SZVneamms8h2ics6isrHhPeSyJPUprjsB5yBkcyJ1gOlj0FR
         ksuPqQU7zBc1r6ONmVYZvCh7/NzMYYc2O8aXiJIrGyO7TU5YoZ7SvQ+Ehw6a2FvETsV/
         Z28sGb+410gPIq7cfMuhyGdKuwzCNJs4dY6I7XcSlk+HEjalC2GOyopY/0FZ+c9AxI6y
         Eq0keRWYveWW98QtVz5zb+0o72IGGMpvSUBH+K5u5rLJTI1fhXZ5jhdkIt9fgt8PfNLe
         G/GGOaUfUIQ5ZuYQ50/x/CD5LNA28Ax9200S0zUuWhaq+zn/rqxsrbeOLnHIESiWOiVm
         Yrtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351508; x=1798956308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        b=P1OvDh760bks1lDuJfZn34JZZwrEZNVECIXIP869bWoD+eU9QCp4q7O1fmZCcvpPpZ
         WhgyWv4+4Pg0C+9ZOVpwUUpNu09Ti6QNwVMhIet+WuHwWespVJov0QN+OYYBRksChfZs
         rA0XtbmrSjngHWA6yZRiLD1w1oEYUlETXzBHOk4e40yAei/SaPiWFm/zqgwk8rFe+OyU
         s0WXlNrsxuPpeVpvuBjfE3h08ClH9DaijlTSFIHgAknhEogYgJL2gjDA8WjY5s62ol+x
         FuSegT47R7/0JHFbq5z3+RUZT/mKxz82bgfjz6LbpQPHG5RKnYJZIOHR5dPC+xA0txeO
         QBVQ==
X-Forwarded-Encrypted: i=1; AL+hErEll5ul23CBmQZ8qUAhDjPCBXSbpX6FZTq4A9ZsxkLW07mI94MrTVt4fqGOWQF0Ls7Mrl5boLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiH1m4XR48JKQ9JtjtQ/uDEgtomQ0ENqH0e8dmYwrQChzZOMJu
	2smahF5fouYpexDmRAC3Y/3IGE1gwm5Q/dYdNarKMSNuYsmdbMraaZFOYUCKh06GkEa7Tl9k5+R
	WaiPHd56NehMgUMlRz/P9Enny3td5Uq8=
X-Gm-Gg: AZFdTZfjP0z6/nGla1OkeRxy/39Z9ueKe4tr35rIirQ4kT5rAE0FGRnzu3osW1AgVjx
	lBMJ4xjl9Afph6LVoOMGVZNZ9T2W1mzx7xp3IC/i+GINrdoSiJ1iDs45KkJSpKzOPQNOVE2StbC
	U2gh+UD6qUEnRtF0o4e41rauluygEgUCNha9Ij7gmzKVUTGguDeRpunR7G0ORfK45mYwFbAwN+2
	XY+E5dBB5Wbk7hK3RKbnMTVJALTQH8zSs99U2ZEYWmd3Wkx94Udbr2YEwm9cMAohyfAAq5Si67o
	TnkaRoUYgnJucxBI/xEB2lfmviJpkzoeJVOGjUaU0cIqlXqMQMaY8f21BDom2NvvBNT/oToZJF6
	3x8q5bip3AmAeqXRytoA32zhvFyLVW5VkLYrrGTuN2wD9NMO/lC5lzNY=
X-Received: by 2002:a05:6214:490:b0:924:7c29:df3 with SMTP id
 6a1803df08f44-9249cf37cc1mr298112796d6.2.1798351508568; Sat, 26 Dec 2026
 22:05:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
 <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
In-Reply-To: <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
From: 512KB <0x200kb@gmail.com>
Date: Sun, 27 Dec 2026 14:04:56 +0800
X-Gm-Features: Aa3M54oflMYZYJ7J59hHoB3M9Hk6d_rbGtL0nKrbqsyeedMHJKPi2b7atE8uK4A
Message-ID: <CANBr_bpzDTEMVtjX7OUuqOvV8vv=NTVmyO5KQpx4PcWWvt0YMA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, freedreno@lists.freedesktop.org, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
	Sean Paul <sean@poorly.run>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Thanks for the review and the note on tuning the Fixes-tag lookup!
I already sent v2 with Fixes: c8afe684c95c ("drm/msm: basic KMS driver
for snapdragon") here:

https://patch.msgid.link/20261227-lumia-12-mdp4-irq-postinstall-v2-1-b946ca=
a52b64@gmail.com

Best regards,
Bin

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B4=
12=E6=9C=8827=E6=97=A5=E5=91=A8=E6=97=A5 11:19=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 27, 2026 at 02:11:41AM +0800, Bin Kong wrote:
> > mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> > interrupt register writes with mdp4_enable() and mdp4_disable(), and
> > mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> > PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> > enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> > REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> > during msm_irq_install().
> >
> > Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> > mdp4_irq_postinstall().
> >
> > Tested on Nokia Lumia 1020 (MSM8960 MDP4).
> >
> > Fixes: aa80a4a5190e ("drm/msm: kexec fixes")
>
> Please correct the Fixes trailer as suggested by Sashiko. You might want
> to tune your AI to look for the actual patch introducing the change.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bin Kong <0x200kb@gmail.com>
> > ---
> > Base: linux-next (next-20261221)
> >
> > Tool disclosure: an AI coding assistant assisted with auditing MDP4
> > clocked register accesses during IRQ installation and drafting this
> > patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
> > running Linux 6.12 and rebased onto linux-next (next-20261221).
> > ---
> >  drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm=
/msm/disp/mdp4/mdp4_irq.c
> > index ddcdd5e87..35dcc31d2 100644
> > --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > @@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
> >       error_handler->irqmask =3D MDP4_IRQ_PRIMARY_INTF_UDERRUN |
> >                       MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
> >
> > +     mdp4_enable(mdp4_kms);
> >       mdp_irq_register(mdp_kms, error_handler);
> > +     mdp4_disable(mdp4_kms);
> >
> >       return 0;
> >  }
> >
> > ---
> > base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> > change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
> >
> > Best regards,
> > --
> > Bin Kong <0x200kb@gmail.com>
> >
>
> --
> With best wishes
> Dmitry
