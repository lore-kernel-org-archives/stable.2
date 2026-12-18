Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614325;
	b=18nvZ4HJ2un7r4hGu8c+dEdt8DqMr9JXsaCRpg1UMrdrMjh4y6nzlbXKw/ZYREj9D48Y
	 oECV7Vm0VDZlME+j7OUcIEuH4sJgudmOViDfNg5Tf+QcvzsW48IINM8bb2lmOoEC7UADO
	 ztVNRQ4oeB/NFxHPJ8OcobViIyeyODgHKNAGAerzCnr0RKlkRPflDuelrX0hL7E08O1/R
	 aM0mcqdm78dqM89TXddbhfaKeAQPE2BuHpSEk6W6mOlqHmSncptzcUnq06+Ol9fbJ04fd
	 jRzbIYZDmcKXHJ53Zo4DVMNuZ5L+zR54QCifODE/j4MfWp+zXbmV0sbHL+NDhcmY81Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
	b=MboD6v0Q7ov1pRB95RV1vyVQyEtEmmIPeAks5cYQ5eETPHAB1IyrqcgrSyaGpDqzHaH4
	 1AGV5Df6+vcNlpwifQaksfJb8v6knf2gLftWtnvZ3YupYf0+UZiZh3wMkKenr8R7SbWrx
	 lG/wINTLH8jIAZlDfB/vYJp296PoM/dw3UzT4t4oITXjvBLvl8QOCDkrHIgNuFWEQK8mQ
	 GP4xwXLDeCXtf6/h9vT5H1kaXFbRssGq6MCiHjyPUF1IGEzUHAgQtzLzK3762aSCl5iiM
	 iG653/JduoE4iWqB2wJCyHtdCpSPNn11nTwrV9JiPunoJIbZeBnJNnOTK2oQS2bMQxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qg5hMPTu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690E4606A6B4
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690E4606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qg5hMPTu
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7f44f6e3aso8446407b3.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614324; cv=none;
        d=google.com; s=arc-20260327;
        b=Tq5SVZyNx1ytG6WkXwaSSN9MPWRoORDXifO5SMFaG8E3j53xAVF8ykOUSS6VEMHFAf
         c41fZUf5O1b17MGmMZ9p8gj5q7OwctdceXgZh8uRvjzljrwVh0ZJV7ImXO/wJKmrX4hc
         J84mMsGa6suX3ShHM+n5lxYUQqlV66tExUIuSM1eHGd+lASHb+WkD2zcgLm8WuN2j92T
         w+xAfRm91G6u4v3VNHGLRXSbOYVwyro9rd1S1wUmJBKUd+REN4Cx3dPFky4bpnKzgQQm
         UvFn1wF3F6cNS7wwkBd116JPzIqUiBE/7VAkqmkPI/uVYnBYB0/c3smihsPriZICslXK
         lizQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
        fh=LqdXPR2LQNjWFnOXX5POBJhvBkFR+jw4kX0KAPCrk64=;
        b=gfOjtd3YBJc2HxOesH/XD64wGgfnupYCo3cDNmfZe5JV1gJeEV9nB1t7oGh7qUiwlP
         5HVv4FuW/pjRARqlfKy8gyaz2LSeSP8M49WhYSxPd96MwB/ASOEFbuNYbrSxnG2qN4Mi
         zbVapuWmj2uJTHY0euXEOtRsyHxG56+/YyS2MhdVs61al8f47znr3rr4OFJ4LQg2O1Ui
         p/LE2JbEVi3HH0zt6gHC4zdK+kLGo11lAb1O1u499jq0uf5alN2zRbYnFDdx8SzPY2AI
         UorIb1k99EWtgxbjy4q5zHbGkdWj5pqNELKtMO7Vv/NX1ed/6aa9ffSxtJHjA/ANTyzz
         kOeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614324; x=1798219124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
        b=Qg5hMPTuFM8WU7PwjLPSWRAoYgbpyAX4+Ls0IqivUJMA3ntTQWDFA7u16b4Gfa1z5L
         ScVyGnfX0+h39pFLCL69yvQ3Cg5SQnJyVmXHnBfHZ8cdCzYGutFawlkmerkYwlHLlpCC
         Duy7+izZA//AVDeSWVTGAKoLG6SF8J5kOIjxGExlnWZeyKuFs/u+7zOPQ0yhYQNYjlF3
         SpavBPIe8eAvdQMnYxsMnKVzGiMOc//E5OVZIjqO6zBB9b5WfpA1GDSPUf5kRPnlRMP+
         9xDIEoRxv1V53qbG4EYMi0AGi2a1KIjGU3iyCIfw52fOZTByQ3hl0MAXWadmEC7NAPht
         x0Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614324; x=1798219124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
        b=24ExeXVVFdUqIlzEX1GVd045/sfTeU6isUeYtewbQWjwqZcqqbBAvASbyhRGrc66qC
         mVzT/iXTrpDocqM5mByhLcTXszaTcxD8ENGATu+9rMdPuDurNZK5XFX8hWAdzsvE2xbY
         I6j5WxPVJB59XHDm5H0XPAA+ZpM3outvqC5kBAsMgdf37FktU3yCmhnmbX7z9OvbujhZ
         JsQOKQXj4kLLxIvFO4SlxaPPJJmYabKDunb+jlNMGWSglV/6aO9BnvRJ0m7XQlj+g9Fh
         N+4hCap8Z0w/xM02rXLA4kDm65fe+RvuSHhdrv5g0NZSof0NF5V8ArV1Zj+V7kBR2Ju5
         HKVQ==
X-Forwarded-Encrypted: i=1; AL+hErHbGhK82DHEZaQP2dK1Gk76SVjJ3GQlx2jI93g8VRodzrG9uyYWNSNB2W30FTNyOPOulkwwYhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uERbyWdyrRlewgz67TR2kQRc3Y09P+7try8ProvCWe+eBTe6iE8
	gA9YEo6e7CHeAoXnhbVkRu4N2/r4/axM9Ns0fbqp0y1AaLJutMVgG6DZqvYJtuDDNjiiiHXlp+F
	/+NXqcKeadg/RFmFzYW8ijWVJbHVcbuk=
X-Gm-Gg: AZFdTZcqPs1npcO7jwQgrg8NQ2q2VvtNhvuiPjORZPS09Fbsw6hJNxeIHD69Yhd//FL
	OqYJacuKbQm++rjPaSaEq+1L0WZiz/W5HsR1neCyt81jpyvHxuzhCMgLOXTuiqXmGSRsdqFpsh4
	Qje8F+/ajVhEwUEJ5pUXvGMoo2pxwMfAgy22HVDYaagQyswc5Si4S53jMq2X/CzuyOA9PpviSP9
	YMVN3gThtW963E/MO01wP/4LRc99zHiuD0H6lXYCGNuXE5DDGkQ/wZ43COABlHT4n6Xy4Fm1xuN
	FtvZPFE5Af0Zdt8jrFZaNmwdcs+RAyjQj7qCAbjY77oJx9vHEtWpRiHBLkVNyWkTjxF6upOfkcC
	5W4RtVZriBqIVnQePocyIAa8lRgXx+A/c3HCVCIoakPJj1JJVimsrx3SSO3cSKkcmksNPf+CWH+
	E2/Af+6t+JnlxnNAy1MeL+mAC1tHQkngzoKfoedBsOg8ImkPjYw2nUUNaic2bDdNEq3tBS
X-Received: by 2002:a05:690e:118b:b0:67c:3484:f8e6 with SMTP id
 956f58d0204a3-680bd5c153bmr2608701d50.38.1797614323897; Fri, 18 Dec 2026
 09:18:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
From: Joel Winarske <joel.winarske@gmail.com>
Date: Fri, 18 Dec 2026 09:18:32 -0800
X-Gm-Features: Aa3M54oCmb-hLomRgbotAmVWnxZLyZt24zEYla0-d9iEwOVw9MO56Y2-tXYR2RI
Message-ID: <CABKMkPKrTXy6TkHyEBe_Wz9WGS0CqJA8jgjqhX=d-dXrdVSccA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>, Haneen Mohammed <hamohammed.sa@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Oarora,

Thanks for the quick fix.  I tested v2 in a QEMU VM on Fedora's
7.3.9-200.fc44, building vkms out of tree with and without the patch.

- Debug kernel (lockdep), two-CRTC configfs device, 600 flips per
round: without the patch, the recursive locking report on
vkms_out->lock on the first round.  With it, no lockdep report in 8
rounds, with CRC capture running on both CRTCs.
- Non-debug kernel: the unmodified reproducer did not hang this time,
with or without the patch, so I widened the window.  I added mdelay(1)
after the spin_unlock_irq() in atomic_flush() in both modules, and a
random sleep before each flip in the reproducer.  Without the patch, 6
of 6 VMs locked up in the first round.  With it, 6 of 6 finished all
1600 flips.

Tested-by: Joel Winarske joel.winarske@gmail.com

Thanks,
Joel

On Fri, Dec 18, 2026 at 5:26=E2=80=AFAM Oarora Etimis <oaroraetimis@gmail.c=
om> wrote:
>
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
>
> Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders v=
ia configfs")
> Cc: stable@vger.kernel.org # v6.19+
> Reported-by: Joel Winarske <joel.winarske@gmail.com>
> Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLr=
Mk9E5V8jMf5Q@mail.gmail.com/
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
> ---
> Joel's configfs two-CRTC reproducer triggers lockdep on
> vkms_output->lock, or a CPU stall in the vblank hrtimer without lockdep.
>
> Stable backport note: v6.19 uses struct drm_atomic_state * in
> atomic_flush(), so context adaptation is needed there.
> ---
> Changes in v2:
> - Also hold vkms_output->lock across event handling in atomic_flush(),
>   keeping event_lock under it.
> - Link to v1: https://patch.msgid.link/20261218-vkms-lock-scope-v1-1-f013=
90694a12@gmail.com
> ---
>  drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms=
_crtc.c
> index ab8ef23d93c4..42c278760f4b 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -159,23 +159,13 @@ static int vkms_crtc_atomic_check(struct drm_crtc *=
crtc,
>         return 0;
>  }
>
> -static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
> +static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
>                                    struct drm_atomic_commit *state)
> -       __acquires(&vkms_output->lock)
>  {
>         struct vkms_output *vkms_output =3D drm_crtc_to_vkms_output(crtc)=
;
>
> -       /* This lock is held across the atomic commit to block vblank tim=
er
> -        * from scheduling vkms_composer_worker until the composer is upd=
ated
> -        */
> +       /* Keep event handling and composer_state update atomic for vblan=
k. */
>         spin_lock_irq(&vkms_output->lock);
> -}
> -
> -static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
> -                                  struct drm_atomic_commit *state)
> -       __releases(&vkms_output->lock)
> -{
> -       struct vkms_output *vkms_output =3D drm_crtc_to_vkms_output(crtc)=
;
>
>         if (crtc->state->event) {
>                 spin_lock(&crtc->dev->event_lock);
> @@ -191,13 +181,11 @@ static void vkms_crtc_atomic_flush(struct drm_crtc =
*crtc,
>         }
>
>         vkms_output->composer_state =3D to_vkms_crtc_state(crtc->state);
> -
>         spin_unlock_irq(&vkms_output->lock);
>  }
>
>  static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs =3D {
>         .atomic_check   =3D vkms_crtc_atomic_check,
> -       .atomic_begin   =3D vkms_crtc_atomic_begin,
>         .atomic_flush   =3D vkms_crtc_atomic_flush,
>         .atomic_enable  =3D drm_crtc_vblank_atomic_enable,
>         .atomic_disable =3D drm_crtc_vblank_atomic_disable,
>
> ---
> base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
> change-id: 20261218-vkms-lock-scope-77f74f231121
>
> Best regards,
> --
> Oarora Etimis <oaroraetimis@gmail.com>
>
