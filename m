Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270042;
	b=EkLCoCxyDTKo0Ffi7GNSarqPwDnaNAIOF9qrioFUbolp8joO47dcNW2uKOr8ggBovdQ2
	 Rbx/hBWgulg95ZOO1p6BlpbzZvn+Ukyj2yd7x+5Wu/wG6yvlV9OywVvQfHLEvif/o38I6
	 x+4m5kV5FiGzpDYlLXSpbMGFa0631ReZq0LXRaoOZ3U1sOQuTU2g0uw9WhPxPon5u+NQk
	 GhclJYr3hoy0e6rbHLNvubzIaEbuOxinElc6Dk21FFi/hHbGpc7STy2bsfgzFij0G6XYZ
	 WOfx4TNVe0gkWpaGOVvNoWvyLldq4OLf/nqQZdrMN7I+geUxRXfK93I+7MfNN1yzNiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
	b=GXknyu3wciTv944nlg3qbswtpQ+eYlwqdXDRHjeG6s1P9fCVwc2zhcFf0jV+tIeEMm4p
	 TDnO+msjoEm8Wywb/3cnDklFjYiyJzP5TReeJeKqQcEajH6YsM+n2k/wAyRG5Q2f1VUc3
	 BlugFp4HO8cDENfU6NKDMArMBiqnsGLv8z4thlwSNZoFZmRhn/MsuJsJUVWikUFdJ1On4
	 wUzb1UGK2CH6VvqU6G1dYHvxh+LtTSGIrZUSMDVR+wwgwzbJtizXmLSqsg9U0seTff/xG
	 2LZjtCy6PpujzWkpKARau2M0Nkpj2bVgQEfof/i8R7Jl4FxCxH6CtZ+zGlUDHK64GJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENmYF2ob;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A99606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A99606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENmYF2ob
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4932b13c4ccso2208138fac.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:40:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797270041; cv=none;
        d=google.com; s=arc-20260327;
        b=C0fuVBVr40WDAw55GEfGQLezCfozFsoTiAJnzHX6f3J3ntVSrH/MTZn9wi/LbK+2i4
         6BLfqBioMpkM643NDZZTFg7ER/n8YRe240J/gE4dFlufmvwFF+9HAcjuOupobquFSzfO
         HzYclObIKjkXYFMwzN6sgKfYZ04qxOjk1cyrnOme1MMISR+zj+7L69s0do5xfQripeQO
         fTm3qeFAk2bfzi9wR1fitHxHPm0Cvzt2faTBiKwzIWE845KG6ZXlhSrf4vpb+rdx2mAA
         XjzgoEkK6Ta0WW3o7MPwTh4lRUejYBJLRrebeL0u8bAUqa369kWZSgdkAUz9bqQwVdF9
         lJGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        fh=y2jPYZrC6JxXO4t0/Zh8YW0OxVrsfTfmz8tumrmqfRU=;
        b=l3DvYrTGpOXNiI+c1DE+yKCrUNwczgZN8sVyqGe5y6efLsD/sSpzdY8pAnvNj/gjWX
         6fu1E8eb6PpfGv81yFQSFhloG0Qp69Uhb/zFiwuWRnyhm5q0GcfxpZm2737iPs/d14dx
         75tYmI2Ct5IQbqvMLQLaj6NU1eTcnwSUSU+5U0zY5gT0efpUtABaFyuHvdtFgJDdcpRX
         T+qBcMOVMxfFO6KbHPlia0+J+Y5CQICGI5lPUUxxJUslKnqNYI2vcdzy1JmMnNTo9Y2h
         ae91uH9F659AOKItgnKyoNdaGnNgm9Z71NxYVg4XPGOLhxZ0HQ7f4Hg/bxUAhtVqJ25m
         Z26g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270041; x=1797874841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        b=ENmYF2obgXXC8tOY5vF6wGl2iDu23pitJIGB1KlG+8WjvX5WShxbLRAEzt4/3lQ0Ik
         b0+kG4XgvxrZeROdl/o2slMky95XgPcEYwclr860vJvFocAZZTDFZOJlOz+k4Kk8Vjec
         H+3t/MvH9wq1jJvgZ8eKdnAWOfAJeB7QNrHuc8zcXiuBGdIAKZizcx3jdrjY7IKdG5Nf
         i01NwbYCCMENHkBvHRgMpV9LMa+RXkcUZrz7Vv3o5I8NoVQ05b005lyuHD9FMCv87kjq
         SJKHZe+p3hiqrwX8nU/MnA9W3Z5qVcoPbZfZE6wJvyjV0BZswzRv1bOFR0aO9iiqNcpR
         rVRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270041; x=1797874841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        b=bC9il0PO+vfghLTUUqxNyZZssLRsnoXler3RaM9yMVmgmCJR2sjYHhySRCYQIoNoSn
         ZXQ4uT0LVqG1wiqu2HDUsFGlPJGhPMFHhrrWzZrLnjXNluQ4FD3o9OmlgWgYJzVAoQIy
         yL8b7kGSG9lqdpbS3Gpfr+3pyMybDwWaveb6D/Zyk3CvvyxB1wcwQ6eu9bKcL6/0zhIi
         Jg0GJuXXLjnzF+HwzFBMXJ0s263CfGswO/EcobMrrmd6U94Nhbhb1HZB/ot0ZfZPAvkw
         pfmXdeAwmhtS6Dpa4+a0F7O7Tcv8VWeQ9zKF0rylr2PmJLCUten02iHfFSfDr+E471x4
         EVvw==
X-Forwarded-Encrypted: i=1; AL+hErHmJHpj2/DMIMqL+oKUtBtfG5f336fA5v12E/iWmDI6ISa2rA1ANwTxIPBg19MhT2ley+B4zII=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDC+9GKb+y+oBCmOZy6wK8VHfoWoRr02RhnDZVe7yvL9yP+zuo
	0a88E40NMyuQCdGeyLJdcNENcrmL8GBWmp51RZVWdvUCkagUcs0XoSA4EXhZOCF+R3a4OA5v/B4
	HQAxU4karw2GYBSPddB7cbu0PxeDBtD0=
X-Gm-Gg: AZFdTZceWCGj3uZV93+R2bHScDzHn7DHPA4YkdootUpvL1GkjI0kZKo9zLxJc/9wxkS
	Sdvrt7LJHwzQk+M/LqnEKsTAe1sgSCoVCtrMbDMkz0YtvMAjPCVr5ki2arU/hPk8wcD7ihwtRyw
	xUthnwSNfId9+q3TlH9grqiQDUystl2AGixWO9qaOAYRoX8m1xKCwGtWKIJKKQF/NljELMgkQEi
	LC9KxbplM56ry+4zc7m1ip2rwimT7ZSRDFOE5Vqm8JWfgAFO19w5Kc5219qsVfJUgvet/8CBpBZ
	FBvr2oJSKjd7Qr3w9tzkhhTSBLDn6vsrpM3LdEeq940c/Q0WI0fBuh1n2MAKFZ/DXT9WpGg8sg+
	XwKko//XO4KzMBT7GnykQtwrrxnSAwyfAFFJtoARrfYVoiufBhYE6K4o9vN2BbMv/GnPUwTrvnO
	YO+v1lijaRr8KccuYRXuy/A4foR8wmvtpUnEwuTs2X+QFotszza/axivQOH1b5sSCW+hl1pmStP
	GA=
X-Received: by 2002:a05:6870:506c:b0:4a7:2473:8688 with SMTP id
 586e51a60fabf-4feee081d2amr6046848fac.5.1797270040815; Mon, 14 Dec 2026
 09:40:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214165241.150150-1-megia.oscar@gmail.com> <20261214165241.150150-2-megia.oscar@gmail.com>
In-Reply-To: <20261214165241.150150-2-megia.oscar@gmail.com>
From: Luke50 <k.kahurani@gmail.com>
Date: Mon, 14 Dec 2026 20:40:23 +0300
X-Gm-Features: Aa3M54pge1w6tO4It9pYucEudIPlVCJVQROSfcEGficxKDrDjYy6ZAR1I0Q2Q8A
Message-ID: <CAAZOf252=2c6raLveVyn_aZ9g0gYzOrA_NNS2BiR68irxZ0tJw@mail.gmail.com>
Subject: Re: [PATCH 1/1] drm/qxl: ping the host from a delayed work while
 release fences are pending
To: =?UTF-8?B?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org, 
	linux-kernel-mentees@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Alright guys, I hope you're witnessing this with your own TWO eyes.

Gemini (from Google) is actively trying to fraudulently identify as Claude.


On Mon, Dec 14, 2026 at 7:55=E2=80=AFPM =C3=93scar Meg=C3=ADa L=C3=B3pez <m=
egia.oscar@gmail.com> wrote:
>
> QXL is a paravirtual display device: the guest queues drawing commands an=
d
> waits on "release" records (dma_fences) that the host ticks when the work
> is done.  The host drains the rings only while a display client is
> attached; on an unattended VM it stops processing commands, the releases
> are never completed and every wait on them eventually times out:
>
>   [TTM] Buffer eviction failed
>
> Heavy console/X output fills video memory and keeps the guest waiting on
> those releases, freezing the display; at shutdown the same wait has no
> timeout and hangs systemd in D state.
>
> Since commit 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait") the only
> kick the host gets is a single QXL_IO_NOTIFY_OOM issued when a waiter
> first enters qxl_fence_wait(), and it is never re-issued because no
> release ever completes to wake the wait queue.
>
> Do what other dma_fence implementations do: have a fallback timer that is
> started as soon as the fence is created and, when it expires, pings the
> host periodically.  A per-device delayed work is armed when a release
> fence is created; every time it expires with releases still outstanding i=
t
> notifies the host (QXL_IO_NOTIFY_OOM) and queues garbage collection --
> with flush=3Dfalse, exactly like the interrupt handler, so it cannot
> deadlock against the console owner and the worker pool (CVE-2024-36944)
> -- and rearms itself.  Once all releases complete, the work stops on its
> own.
>
> The work runs on a small dedicated ordered workqueue: system_wq is
> deprecated for driver use in recent kernels ("work func ... enqueued on
> deprecated workqueue"), and the ping must keep firing on schedule even
> when the system workqueues are saturated -- a stuck console must not
> starve the very mechanism that unstucks it.  If the allocation fails we
> fall back to system_dfl_wq.
>
> Also move the one-shot qxl_io_notify_oom() out of the wait_event
> condition: the condition is evaluated under the release_event waitqueue
> spinlock, and doing an outb there means a stalled host wedges that lock
> and with it every qxl_fence_wait() waiter.  The periodic ping lives in
> the delayed work; qxl_fence_wait() semantics are otherwise unchanged
> (including MAX_SCHEDULE_TIMEOUT waits).
>
> Fixes: 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait")
> Cc: stable@vger.kernel.org
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>
> ---
>  drivers/gpu/drm/qxl/qxl_drv.c     |  2 +
>  drivers/gpu/drm/qxl/qxl_drv.h     |  4 ++
>  drivers/gpu/drm/qxl/qxl_kms.c     |  6 +++
>  drivers/gpu/drm/qxl/qxl_release.c | 61 +++++++++++++++++++++++++++++--
>  4 files changed, 70 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.c b/drivers/gpu/drm/qxl/qxl_drv.=
c
> index 97df9d3d6957..f1df6ae41ea8 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.c
> +++ b/drivers/gpu/drm/qxl/qxl_drv.c
> @@ -181,6 +181,8 @@ static int qxl_drm_freeze(struct drm_device *dev)
>         struct qxl_device *qdev =3D to_qxl(dev);
>         int ret;
>
> +       cancel_delayed_work_sync(&qdev->fence_ping_work);
> +
>         ret =3D drm_mode_config_helper_suspend(dev);
>         if (ret)
>                 return ret;
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.h b/drivers/gpu/drm/qxl/qxl_drv.=
h
> index cc02b5f10ad9..6ab46018f136 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.h
> +++ b/drivers/gpu/drm/qxl/qxl_drv.h
> @@ -248,6 +248,9 @@ struct qxl_device {
>
>         struct work_struct gc_work;
>
> +       struct delayed_work fence_ping_work;
> +       struct workqueue_struct *fence_ping_wq;
> +
>         struct drm_property *hotplug_mode_update_property;
>         int monitors_config_width;
>         int monitors_config_height;
> @@ -405,6 +408,7 @@ struct qxl_release *qxl_release_from_id_locked(struct=
 qxl_device *qdev,
>
>  bool qxl_queue_garbage_collect(struct qxl_device *qdev, bool flush);
>  int qxl_garbage_collect(struct qxl_device *qdev);
> +void qxl_release_ping_init(struct qxl_device *qdev);
>
>  /* debugfs */
>
> diff --git a/drivers/gpu/drm/qxl/qxl_kms.c b/drivers/gpu/drm/qxl/qxl_kms.=
c
> index 461b7ab9ad5c..a6431c4b56c9 100644
> --- a/drivers/gpu/drm/qxl/qxl_kms.c
> +++ b/drivers/gpu/drm/qxl/qxl_kms.c
> @@ -260,6 +260,8 @@ int qxl_device_init(struct qxl_device *qdev,
>
>         INIT_WORK(&qdev->gc_work, qxl_gc_work);
>
> +       qxl_release_ping_init(qdev);
> +
>         return 0;
>
>  release_ring_free:
> @@ -289,6 +291,10 @@ void qxl_device_fini(struct qxl_device *qdev)
>         if (!qdev->gc_work.func)
>                 return;
>
> +       cancel_delayed_work_sync(&qdev->fence_ping_work);
> +       if (qdev->fence_ping_wq)
> +               destroy_workqueue(qdev->fence_ping_wq);
> +
>         for (cur_idx =3D 0; cur_idx < 3; cur_idx++) {
>                 if (!qdev->current_release_bo[cur_idx])
>                         continue;
> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 06979d0e8a9f..a21f696bf87b 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c
> @@ -21,6 +21,7 @@
>   */
>
>  #include <linux/delay.h>
> +#include <linux/jiffies.h>
>
>  #include <drm/drm_print.h>
>
> @@ -56,6 +57,51 @@ static const char *qxl_get_timeline_name(struct dma_fe=
nce *fence)
>         return "release";
>  }
>
> +/*
> + * The host (QEMU/SPICE) drains the QXL rings only while a display clien=
t
> + * is attached to the VM.  On an unattended VM it stops processing
> + * commands, so releases are never completed and every fence wait
> + * eventually times out with "[TTM] Buffer eviction failed".  Ping the
> + * host periodically while release fences are pending so it keeps draini=
ng
> + * the rings and completing them.
> + */
> +static void qxl_release_ping_queue(struct qxl_device *qdev)
> +{
> +       struct workqueue_struct *wq =3D qdev->fence_ping_wq ?: system_dfl=
_wq;
> +
> +       mod_delayed_work(wq, &qdev->fence_ping_work,
> +                                       msecs_to_jiffies(100));
> +}
> +
> +static void qxl_fence_ping_work(struct work_struct *work)
> +{
> +       struct qxl_device *qdev =3D container_of(to_delayed_work(work),
> +                          struct qxl_device, fence_ping_work);
> +
> +       if (!atomic_read(&qdev->release_count))
> +               return;
> +
> +       /*
> +        * Kick the host so it processes the rings and completes releases=
,
> +        * and queue garbage collection to free them and signal the fence=
s.
> +        *
> +        * The GC work is queued with flush=3Dfalse on purpose: flushing =
here
> +        * could deadlock against the console owner and the worker pool
> +        * (see CVE-2024-36944).  This matches what the interrupt handler
> +        * already does.
> +        */
> +       qxl_io_notify_oom(qdev);
> +       qxl_queue_garbage_collect(qdev, false);
> +
> +       qxl_release_ping_queue(qdev);
> +}
> +
> +void qxl_release_ping_init(struct qxl_device *qdev)
> +{
> +       qdev->fence_ping_wq =3D alloc_ordered_workqueue("qxl-fence-ping",=
 0);
> +       INIT_DELAYED_WORK(&qdev->fence_ping_work, qxl_fence_ping_work);
> +}
> +
>  static long qxl_fence_wait(struct dma_fence *fence, bool intr,
>                            signed long timeout)
>  {
> @@ -65,10 +111,17 @@ static long qxl_fence_wait(struct dma_fence *fence, =
bool intr,
>         qdev =3D container_of(fence->extern_lock, struct qxl_device,
>                             release_lock);
>
> +       /*
> +        * Notify the host before waiting, outside any lock: the conditio=
n
> +        * is evaluated under the release_event waitqueue lock with
> +        * interrupts disabled, and an outb to a wedged host must not hap=
pen
> +        * there.
> +        */
> +       qxl_io_notify_oom(qdev);
> +
>         if (!wait_event_timeout(qdev->release_event,
> -                               (dma_fence_is_signaled(fence) ||
> -                                (qxl_io_notify_oom(qdev), 0)),
> -                               timeout))
> +                                                       dma_fence_is_sign=
aled(fence),
> +                                                       timeout))
>                 return 0;
>
>         cur =3D jiffies;
> @@ -433,6 +486,8 @@ void qxl_release_fence_buffer_objects(struct qxl_rele=
ase *release)
>                        release->id | 0xf0000000, release->base.seqno);
>         trace_dma_fence_emit(&release->base);
>
> +       qxl_release_ping_queue(qdev);
> +
>         list_for_each_entry(entry, &release->bos, list) {
>                 bo =3D entry->bo;
>
> --
> 2.56.1
>
>
