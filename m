Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409059;
	b=41kd4xNK9bCdxcuaaLsonCQdZEMgmxJKjiCgAXbWm+4jocX9kMKsOm5VytyajnOFM9bt
	 Ebx5IfhJbcxKeAQ3Dhjqo12iT2+XXyCJMvG3XIjP6rT3gzIXUa4H/6uBM2TAGgZ+LaqmA
	 osmxuNqoRj1RvEarlwrOiq0Exk5S9RCPXDYGma6g0rVdx5HA1wyN5JWk5QMU6O6r2UkUg
	 3q47vfDaWEgMSX5sshZWCGW8xyTdSSFKodkzDOXVlBnsXd/pJTwRzvM+i/MUFETvj3wkV
	 KZiF58HuInQvBdCEwy6KGgPqHEV6JhCX/kQbPBJBZitcCCxpiziVYGjTycemQQWoZ4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gTA4x9IIppgxvxnrndrLLYAXxPVapW1OABjUYYD9180=;
	b=U8pF5c5x91K5IJTkQhamvt7EzvKPLApj9M7Zs6H4L80wB3zIEotCuxdAwg6K7KEK+VTx
	 YS1JtZXCQreaFyO8pZSVXX+v4hfFkPJN+dCukteSLhlGSQT6Y1SByicoKuUM6VBGk1D1R
	 IbJmqWipd6VFNZufmObdyln/2uwf0BOmj+omxSZm2Mv9lr5ABLpx4Z9V1dMyFGGmUmJOk
	 0LYXGyS4t6BdsSU/sOV0Idjea+b6mfNGdsnbibF9nzgTx9PPnRDTNR28yho6Tv4wRFafy
	 e7GFr6glxdyXbeg6MI/BJ5xpVhLmrdpJCerCByihUH43mmiZKkTgOF6yxsRd0UqgD5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnU86QVK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F32606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnU86QVK
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-94c6de10494so77768785a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:17:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409058; cv=none;
        d=google.com; s=arc-20260327;
        b=LWFbRJSyaCoP92ZEwIrb7QRV5SbPmY5nUDcecn0VsiZPDYQB+CTsF+sp8JDXQf+rly
         BG5slCD/rr3y/YUmYx/n/PMZLaL5TZKtaPMSM9AlQwNLgERdU3qfIb8+a6qR2kDyyD4Z
         g+TOmO9zHz0SUWcreImbnNBvbkJo9yiEthK75Digvq6ie9UJHGGDrO6my3d9KbH1jt9X
         ya/BRVUKCpWqUm4Co1mBJOtOBbcHSURy6CSieKK3yP56zeCQGJzzpKM+rr8Vl88vXX9B
         nQ6bv4pInv3JSUuutoh9V3dZFWTElQNQwIjx8oyNsd+2Hu7gYjkQuhWS/FBhuP7ZGOsn
         XslA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTA4x9IIppgxvxnrndrLLYAXxPVapW1OABjUYYD9180=;
        fh=xJgjzjTpzeAJypJ78ECwIlmUe/fhGfHhXcnDmKkClaw=;
        b=XeWGnFjTwNBwMym5rQrLb9lMHnQ8H/lEiTDsLJfbCAbLbACZBhTpoElJtBGSDZlXIX
         yWy58IqXMmtd0B4QSah4yaAimGGdUGixLAbTugKvEHn9YfYoQsLQ1fgItTgMtBJ9SEsg
         IU+Tdq/oyS5dq9VNWgeBwG62pLHL+4lkC2OkMQ8BRhKD+bJK0YzsObvNB8T7tQVDUg1g
         1jzQPCZP8l79XlY3YRMEOfxtIAa7DaP3B6EFfBZzgeKZEVEUi1qm6vew1DVorC3XNp92
         Lw02bCI5BOqFNeUXxp+aFWrgw960+nsj0kPn4FFVNe/yZDkxcsvqY2anVFjjyhCOw9Ri
         NFPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797409058; x=1798013858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTA4x9IIppgxvxnrndrLLYAXxPVapW1OABjUYYD9180=;
        b=PnU86QVKiK4/eE75cFg3l4osu+QYYbhCtV/A8ZssUts0DISrFFu6FPXMj8DMZGsavC
         0cCSahOrdsSgN7iJlhg1OgsouZOH5qvbN6vb1jxCiGrEnj9e+IbU9SSghbzXJc0/seKn
         7t5IDbXD58UhoumG8n5EQiJarcm+z50/flS43TffAa9LOPJ/XG0UlR5r07hpkpmJfnsU
         c5aO9nDFJaIi2M+RCbdHDEtzJJXthW9sHvSNfCs1WiBxj/dWSwtIR871pNEREJ9P3B3a
         PxRQIvkv38mE2KiltrQtHoR963mhLcM8QCwxqXtzBwpHG1a7x3SS3b4wRL3PU4CRfEq9
         FG/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409058; x=1798013858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTA4x9IIppgxvxnrndrLLYAXxPVapW1OABjUYYD9180=;
        b=OiJ905I/0s5uqSX0dzyKF+ORBCb9BMM/s0QgyN0pN7fieAsFGFVlMnkEM6gUQofWY0
         ZlYB2daJy4Q43xp1rPtOlpD3305SV+r3/LL6bztFY/n+6ur/JFCX+rBxOWX8ALL7LxzR
         MQYhgvVdzPTlwDynnKrinQoz4BwGguoTgnPXdxf60K7OGULPN+uLav3aJrlvxP0ksKqo
         oNPueglc0iEvKNx176yO1srbvypHo8AiZxicLnCIf/o15M7/crwwEVhS1YXJfbiGrT3U
         RRw0K40l3j4Ns7HKoLaHFMT7SoOx2LWtzAOLEUpEXeTy6akHy5DideFtRyGf6KC62Bv7
         RdGQ==
X-Forwarded-Encrypted: i=1; AL+hErGmjJVxSnjPA2LBCJVkMqzzslbMPCIZ85b+syx6YNrM7j73tCpPPMz8clrebpex77Jypxvv8ZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxfLOv0Z2EoPrQanSEYIh5EaqRrZuiVmO/pOWZGARNr8Vhlb5e
	QGhExkfd237g02cDItSoJA3mjnfneRjuHVH3oluSKVlqtKes+dkwTbz0LJGe1m4PU96CBCABQpd
	FsX2MfE9AyiXOcExWoS1tiYLIcYO0OqvJpxgYbB9D3pZH
X-Gm-Gg: AZFdTZeQeOEKmgf82VIh/qjXwB5LGxUAwDash7JyzzG7TR3t/0o9vDClDDX0xrlbA9A
	Wjz9e5IhiZlnkOYv1QuEzmvbYlmovqhs3qlc4Xkxk/6Yq7hH2ROE7mX036ghXXtpqqVl6TCWmry
	2qtESC5O/drUv3o9kyNnqUNVZJ2sYdCnBZb6c/HeOjiNJAnlg+fTBVqv8zFWYi/DuRC8zvd/xOG
	0d+8YPhYcl8of8pnhno1yYuIY38qvOgy9AAGyatOcA0JIVM5PXsj8hZ57sMdVWwOQNGVH8vXMs0
	Ln8QViSag760yDxdbqYH98Gdc7qmqrMQPMTaSWCVVbxRXbacZOJPC67HInh20foXGobKzCmlbJU
	8DNjA3/9AvcLJqL+T07pJhlBMdIOt860iZ3QzL+zsR0jKNC89iloNg3vK2X8=
X-Received: by 2002:a05:620a:4543:b0:949:caf1:48d2 with SMTP id
 af79cd13be357-94d48e6a3femr356553885a.45.1797409057902; Wed, 16 Dec 2026
 00:17:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208051021.17816-1-yigejiang86@gmail.com> <61150b23-cf93-4575-a7ad-2d7467eddfa8@igalia.com>
In-Reply-To: <61150b23-cf93-4575-a7ad-2d7467eddfa8@igalia.com>
From: Xuanzhe Yu <xuanzheyu6@gmail.com>
Date: Wed, 16 Dec 2026 16:17:26 +0800
X-Gm-Features: Aa3M54o4A7SyGF76ltGh9LxT2BbdJECa3JqwDIl-tMWj27NDk3nZDvxUpIwZy5U
Message-ID: <CAKW5h4U3ZK49CdiRJNYiDHCHeL0QwzEZLwsgBUp_0jx95z+uyw@mail.gmail.com>
Subject: Re: [PATCH] drm/v3d: Release out-syncs when extension parsing fails
To: =?UTF-8?B?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Melissa Wen <mwen@igalia.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

A MULTI_SYNC extension can allocate an output syncobj array and take a
reference to each syncobj in it. If parsing a later extension fails, the
CL, TFU and CSD submission ioctls return without freeing the array or
dropping the references.

Release the output dependencies when v3d_get_extensions() fails. Clear
the array pointer and count so the CPU submission ioctl can still run
its existing cleanup path without releasing the same resources twice.

Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
---

Notes:
    Changes in v2
    - Move out-sync cleanup into v3d_get_extensions(), as suggested by
      Ma=C3=ADra Canal. Clear the pointer and count for the CPU error path.
    - Move the discovery and testing details below the commit message.
    - v1: https://lore.kernel.org/r/20261208051021.17816-1-yigejiang86@gmai=
l.com

    The LLM-assisted refchecker static analyzer flagged the TFU path.
    Source inspection found the same cleanup issue in CL and CSD. OpenAI
    Codex used the v1 patch and review feedback to check the ownership
    paths and draft the v2 patch and commit message.

    The v1 report confirmed the TFU leak under arm64 QEMU with kmemleak on
    v7.4-rc6 and reported no leak with v1 applied. For v2, v3d_submit.o
    built with Clang 21.1.8, x86_64 allmodconfig and W=3D1 on v7.4-rc6.
    Sparse reported no diagnostics for v3d_submit.c. The QEMU test was
    not repeated for v2. No V3D hardware was tested.

 drivers/gpu/drm/v3d/v3d_submit.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_sub=
mit.c
index fc85ad4..f8fb48a 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1025,7 +1025,8 @@ v3d_get_extensions(struct drm_file *file_priv,

  if (copy_from_user(&ext, user_ext, sizeof(ext))) {
  drm_dbg(&v3d->drm, "Failed to copy submit extension\n");
- return -EFAULT;
+ ret =3D -EFAULT;
+ goto fail;
  }

  switch (ext.id) {
@@ -1052,16 +1053,24 @@ v3d_get_extensions(struct drm_file *file_priv,
  break;
  default:
  drm_dbg(&v3d->drm, "Unknown V3D extension ID: %d\n", ext.id);
- return -EINVAL;
+ ret =3D -EINVAL;
+ goto fail;
  }

  if (ret)
- return ret;
+ goto fail;

  user_ext =3D u64_to_user_ptr(ext.next);
  }

  return 0;
+
+fail:
+ v3d_submit_put_post_deps(NULL, se);
+ se->out_syncs =3D NULL;
+ se->out_sync_count =3D 0;
+
+ return ret;
 }

 /**

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--=20
2.54.0

On Wed, Dec 9, 2026 at 7:43=E2=80=AFPM Ma=C3=ADra Canal <mcanal@igalia.com>=
 wrote:
>
> Hi Yige,
>
> On 08/12/26 02:10, Yige Jiang wrote:
> > v3d_get_extensions() walks the extension chain of a submit ioctl. A
> > DRM_V3D_EXT_ID_MULTI_SYNC extension makes v3d_get_multisync_post_deps()
> > allocate se->out_syncs and take a reference on every out-sync syncobj.
> > If a later extension in the same chain is rejected, for instance becaus=
e
> > its id is unknown, v3d_get_extensions() returns an error while se still
> > holds that array and those references.
> >
> > v3d_submit_cpu_ioctl() releases them on that path through its error
> > labels, but v3d_submit_cl_ioctl(), v3d_submit_tfu_ioctl() and
> > v3d_submit_csd_ioctl() return the error directly. The array and the
> > syncobj references are leaked on every such call, so a render node
> > client can make the kernel leak memory without bound and keep the
> > referenced syncobjs alive forever.
> >
> > Jump to the existing fail_submit label instead, so that
> > v3d_submit_put_post_deps() releases them. It only touches se->out_syncs
> > once se->out_sync_count has been set, which happens after the array is
> > fully populated, so this is also safe when the multisync extension
> > itself is the one that failed.
> >
> > This was found by an LLM-assisted static analysis tool under
> > development, which reported it on the TFU path; the CL and CSD paths
> > were found by inspection. A reproducer confirmed the leak under QEMU
> > with no kernel change, and that this patch fixes it. Not tested on V3D
> > hardware.
>
> Unneeded paragraph. This information goes to the "Notes" section.
>
> >
> > Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> > ---
> >
> > Notes:
> >      How this was made: the bug was found by an LLM-assisted static ana=
lysis
> >      tool under development; the patch and changelog were drafted with =
an AI
> >      coding assistant, and I have reviewed and tested them.
> >
> >      A reproducer is available and will be sent to the maintainers
> >      privately, per Documentation/process/security-bugs.rst; it is not
> >      posted here.
> >
> >      Testing (arm64, QEMU virt, device tree V3D 4.2 node backed by gues=
t
> >      RAM, kmemleak enabled; 4096 failing SUBMIT_TFU calls made by an
> >      unprivileged process):
> >        v7.4-rc6 (292ac9b693fa), without this patch: unreclaimable slab
> >          +33428 kB; kmemleak: 4086 unreferenced objects allocated from
> >          v3d_get_extensions() <- v3d_submit_tfu_ioctl()
> >        v7.4-rc6 with this patch: +0 kB, no kmemleak reports
> >        v7.3.7 without this patch: +33408 kB, 4085 kmemleak reports
> >        Control run (same multisync extension, then an invalid BO handle=
 so
> >        the ioctl fails later and goes through fail_submit): +164..172 k=
B,
> >        no kmemleak reports, with and without the patch.
> >      Not tested on V3D hardware.
> >
> >   drivers/gpu/drm/v3d/v3d_submit.c | 6 +++---
> >   1 file changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d=
_submit.c
> > index fc85ad4defb7..d46ea20f06a0 100644
> > --- a/drivers/gpu/drm/v3d/v3d_submit.c
> > +++ b/drivers/gpu/drm/v3d/v3d_submit.c
> > @@ -1105,7 +1105,7 @@ v3d_submit_cl_ioctl(struct drm_device *dev, void =
*data,
> >               ret =3D v3d_get_extensions(file_priv, args->extensions, &=
se, NULL);
> >               if (ret) {
> >                       drm_dbg(dev, "Failed to get extensions.\n");
> > -                     return ret;
> > +                     goto fail_submit;
>
> I would prefer if you call v3d_submit_put_post_deps() inside
> v3d_get_extensions(). I believe it would make the code more readable.
>
> Best regards,
> - Ma=C3=ADra
>
> >               }
> >       }
> >
> > @@ -1228,7 +1228,7 @@ v3d_submit_tfu_ioctl(struct drm_device *dev, void=
 *data,
> >               ret =3D v3d_get_extensions(file_priv, args->extensions, &=
se, NULL);
> >               if (ret) {
> >                       drm_dbg(dev, "Failed to get extensions.\n");
> > -                     return ret;
> > +                     goto fail_submit;
> >               }
> >       }
> >
> > @@ -1332,7 +1332,7 @@ v3d_submit_csd_ioctl(struct drm_device *dev, void=
 *data,
> >               ret =3D v3d_get_extensions(file_priv, args->extensions, &=
se, NULL);
> >               if (ret) {
> >                       drm_dbg(dev, "Failed to get extensions.\n");
> > -                     return ret;
> > +                     goto fail_submit;
> >               }
> >       }
> >
> >
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>
