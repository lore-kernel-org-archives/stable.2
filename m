Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736218;
	b=aBb+DIJZ0z2c1pBRyjSRipGh+b/EaErSBnxtAUemiKL5GXvENs+wiuA/cd+ryYYC7TSh
	 cRysabzq0WsJsBcHJcPdlBwfdPQYUyr+Jj9qDP4GnK38HBRHBfI4LQ9JHtp2/MqeznbPd
	 4vPzoS0H/mpbYOx1ScO0sYJdLzt5F8fovXGCBElk1faesgG3/nmVR+mzJG+GfIH/fAojT
	 kJyUak4T/vrZau5dS096nNZYwajFbQ6/0uEIAOw9Ow0F7ajyotnJM7J+vmEln0VjgIljZ
	 qjMpWqvbKoSHUn9pXIjb6xB1juIf5i97B9Wa/oYGTUijejpsxh83h/HRYRFtxps8/ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
	b=l2uWGfdi4BOu2gJc8idY6lfvP2k41ihZvaMpiE8IbR3Blj7EBhRUwUwvOkdE7dq9YYvR
	 GrKkPb63Ce0sHJ/rB3H9HCKv2fFEbqUZCV57yljfvLmxJZ2OM/fgwLJddy/NQDSv/1Ipw
	 MiUNtBQYhDiKw9xwt7kEJyJLPgnEJF62C3o+iLxw2v4hJS9Hj+EKZ1+ElmEMTbBJKgCvT
	 sbrDYtJJGxUYcjLjOcJyHnUxFeXXFiBclvoriv/9MjKM3i69Ya7o9ajEd0JWEcx3KPdka
	 l9WoJfNjOpM1A5GD/kohbuCwESmEtzWeJOJWcpTtW0kCBqO750kYWEeYUWBlMQaQyNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=X+MK6zAy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EEF606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62EEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=X+MK6zAy
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so2282084a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736218; cv=none;
        d=google.com; s=arc-20260327;
        b=hDiwg7/UsvYIOf5cBTo4WB7z3NhuCq6zPeJ4LD3adUbkbWbyjMWca4Y3iM3dEPytOV
         dWCL897VYj4zDnni0sA95q9Gjb9dDglwiNK+kgG99Rt8MakuL8FOJqL7Rh+zEVKfuv/B
         veEqeMeevqSj/SYiW0JY8NAzN6PiH2K21xTi2kN2iJ4doP+MC5gZjBBd1mldq1GW0kjb
         ztyvp+earG0gRaBgMkaQUc9ci26AoLwxs1fGJYR4EOaL1Jak61PbaWozpC6P/0tyc9O5
         glRqqY/kovuAiWXPeoKG9MG7AcP0nxbdBbVglJ7jVGpCxMIy1zPBopsICRCABJFBiV0z
         GrgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        fh=0OXgvdrjfInH9zCBbTel5HPmk4LeLWfgK59OnO1Zkp4=;
        b=ntiDE6yri0Ov0GOhbVcsfs3bPbuwWjtVA+Nr+x+dsVmr29licsB4AEkC9OIim/+OEU
         LovEko48nfXw6VAzWRNEWNOl2Z8u/gMD26z854ZMSThTsTwc/VKfxdLnh6LtMKan0Isd
         IXSINoz+TVnB4H9lvl2E78M6hCgBQXzKaMvMZs02bBaxdZ/OCE9VUPFmlihRP6t/SFBs
         +oRNL3UHHl13CWu7wSyLCBJWrtxI1i8czyhIWmvHS9DJjlEeqZUqIeavR/zjTRQsKrON
         BMSWD9erQN1BXAUaDv4jvdKlCqYdaD5pp1sOadqSMnRZXJxINJ6fIBzJM7+o7ZUBbSrW
         fO7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736218; x=1797341018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        b=X+MK6zAylEfZ8kl7qTVHh4x3MhnXDdpPBB0Y9gQI/qMA+YuF2X9RTG0RQUtk6DcsfT
         M9wHeWPW2QvqlndlVOiqzJmDo7ePxVKxuGs/jvcK1khO9yeIlT4/8G4wj1vKBoyLnyv8
         paCf+5bRSVFTtAR0TM0t5bezSgHfOmR5iX978=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736218; x=1797341018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        b=Nsg5PxXXETISuneXCR+H49Ht17Ab2PWknrr1mMooKYaRRVZPCiixbZJxVtoHi3Pwna
         xl1CTemLWPDDlkY5F3/n0sD7jE5jO0ydNyQLVzVAHWSpPhs+/fwandiMqxQim4B7nx5/
         ReXHkbgAay9jimbaOROmixSVpg28ijS5QyZKJjsF9Z173IAw0qqb7/3B/8QaRDxA/d/P
         UWENPSAshBFjFMAbMVoNMff2cmxvqOicEaYkQZjGAvNs6aI/IGZ8gLXdsMbNciWKO/bH
         evx+sfM7s9tcVcB49edqV+AQOOMf1CSbhKN9xXBkywi0kLiKf13QZ8Q0TxrS7GTp2LXc
         RL8Q==
X-Forwarded-Encrypted: i=1; AL+hErGM/Eaj6r5r9RXujVCMxSxFSXHa+ICxnwtI7jw9O1ozhC6G8oL86es1eX6QuC/l32juG5AO1O4=@vger.kernel.org
X-Gm-Message-State: AB4q+uETNLvUCDTCoCGAL+tSa4Eq7dKlv9kgyTBV1DAr4/HUkuHE8VzV
	g3SLBbsJPvlUe/bgXE6oXJDgPFToutd1CBKNnrSEaDt8tInkc9fc/jkpcAapmqMsS4ZJAZS/ZLo
	WWHkBGrf01ASHAqHRy6HHNNcAniF8NYjra+SnTk2w
X-Gm-Gg: AZFdTZex3SHEaqtSmEWYTxTlnvT2wk75PDB8MHoQnVaFAhSUPjPAn6v0MQccIV2/Yun
	WulLpYlhtiHjFhLLSJ0defRpcfdfbywXM9r89XtpItDEJ6mycLoP5H28uPWGf50+VC2V14q2Tsz
	dd5+/f6dvl0PCNDWYUEzuttNZqEfGeZch6rR+r0bZdMiP1XEw3KsP/JKkvzPB7dOf5rqUv+G3Ew
	5dV6Nq1DIjvClJATU7L5WQrIleuB3TZwVUtYSNXQN8g5Ws0vRYcDSgNWkB3Yk5sIacjPGDMIeAR
	zwIm0c97ZBw+1LBFzpB3fwqPl0ccwutmwEHbNquAdd6gY88rIjZE6zlRn0enqjsYV//HGUFwztf
	m6flkmtjcJnj8sggR+ADHG9IA1RA36Lla6oEqTlVUrvyeJ47KKO4GCUKlQQozyCf0HFc=
X-Received: by 2002:a17:90b:240e:b0:3b7:e613:3408 with SMTP id
 98e67ed59e1d1-3b7e6133e0bmr4976795a91.4.1796736217793; Tue, 08 Dec 2026
 05:23:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-3-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-3-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:23:25 +0100
X-Gm-Features: Aa3M54qfJs6ZqDaRyN22h3NohLBm6e65zm4S9QckIVVUq49dNTyGQX8_BhQ4y7o
Message-ID: <CAMMMRMcruyJ2WG7J3CxkoJHb4_aaAtoPR9-r3Or3O4ZVwh-f6A@mail.gmail.com>
Subject: Re: [PATCH 2/3] platform/chrome: cros_typec_altmode: disable work on
 altmode release
To: luob87709@gmail.com
Cc: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org, 
	jthies@google.com, groeck@chromium.org, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:54=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> cros_typec_register_displayport() and cros_typec_register_thunderbolt()
> allocate driver data with devm_kzalloc_obj() on &alt->dev and initialize
> adata->work with cros_typec_altmode_work(). That work item is scheduled
> from five functions (six schedule_work() call sites):
> cros_typec_altmode_enter(), cros_typec_altmode_exit(),
> cros_typec_displayport_vdm(), cros_typec_thunderbolt_vdm(), and
> cros_typec_displayport_status_update().
>
> However, adata->work is never cancelled or disabled before altmode
> teardown. When typec_unregister_altmode() unregisters the device,
> devres_release_all() (during device_del()/device_release()) frees the
> devm-managed adata and device_release() then frees alt while
> cros_typec_altmode_work() may still be queued or running, causing a
> use-after-free of both adata and alt.
>
> Reproduced on unpatched v7.4-rc4 in QEMU KVM via a KUnit lifecycle test
> that schedules adata->work via VDM/status update and immediately calls
> typec_unregister_altmode():
>
>   ODEBUG: free active (active state 0) object: 000000009f944d51
>           object type: work_struct hint: cros_typec_altmode_work+0x0/0x27=
0
>   Call Trace:
>    debug_check_no_obj_freed+0x4b7/0x600
>    kfree+0x2e0/0x530
>    release_nodes+0xbe/0x120
>    devres_release_all+0x105/0x170
>    device_del+0x574/0xcf0
>    device_unregister+0x12/0x30
>
> And with no_debug_objects:
>
>   BUG: KASAN: slab-use-after-free in dev_vprintk_emit+0x336/0x350
>   Read of size 8 at addr ffff888008498008 by task kworker/0:1/12
>   Workqueue: events cros_typec_altmode_work
>   Call Trace:
>    dev_vprintk_emit+0x336/0x350
>    _dev_err+0xda/0x110
>    cros_typec_altmode_work+0x1b3/0x270
>   Allocated by task 62:
>    typec_register_altmode+0x124/0xbf0
>    cros_typec_register_displayport+0x43/0x360
>   Freed by task 62:
>    kfree+0x308/0x530
>    device_release+0xcd/0x240
>
> Register a devm action right after INIT_WORK() to call
> disable_work_sync(&adata->work). Because devres actions execute in LIFO
> order during device_del()/device_release() in process context, the work
> item is synchronized and permanently disabled while both adata and alt
> are still valid. If devm_add_action_or_reset() fails before
> mutex_init(), disable_work_sync() is safe because adata->work has not
> been scheduled and disable_work_sync() does not touch adata->lock.
>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/platform/chrome/cros_typec_altmode.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index a93f80f..4cbfc44 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -37,6 +37,13 @@ struct cros_typec_dp_data {
>         bool pending_status_update;
>  };
>
> +static void cros_typec_altmode_work_disable(void *data)
> +{
> +       struct cros_typec_altmode_data *adata =3D data;
> +
> +       disable_work_sync(&adata->work);

The partner altmode always unregisters first. It also disables this work
queue. See cros_typec_unregister_altmode() function
https://lore.kernel.org/all/20261018023438.3902617-1-mhun512@gmail.com/
or cros_typec_altmode_disable_work() in the 3rd patch of this series.

Therefore, calling disable_work_sync() at this point will never result
in the work queue being disabled.

Thanks,
Andrei
