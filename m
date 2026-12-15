Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331094;
	b=m0e0dlw6wUgZROKUgl2waGQIif6PrZS/hE+oaOZhFGiF+HLf8VDEY9hUXtDEMXdOEotc
	 MQ0Ehg0eju3xhgthhPQzbwPPP0+VzHkqAkKsLgovaDhB1UsZDCLgVbEk7afgb8G2vOaNO
	 BhEY3oCpCRdDP0w5IUEybgXoHOHseApbxPDyzl/bedd9s1Oti9w/GCB+zWRCMpM16zLB3
	 MYrZShSfgUHnvOapktWr2SK/EJGWr3EnqN5+NI2PAVT9zKs28oSR15i7QUiuNdVX/Dc6p
	 AhCqaBdUIKEBSgFqjeLh7ptwVmoeJD3VjGbgpEtOPTgCUAnD9859V21c9f1/vaBPTRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
	b=lx2+OG9BSnlOt0hhBOtLD5PH+kzPOLfWNXC7+rY9Osuzy4aN1B3OyEhPNOdqLNhDSFsY
	 Zwtw+ey/HH3WbRVoapVIm2BRSrJNLs3w7QjnSw9jC8k6KQXauujWpxPYKFGkEVoj6cqer
	 1kBZ5N8hGWBDaBuSTp6ttngFLVbZE5hJCxrK5DtPrr1B4Hok7rG25JyWhzh9vYuuyBp9Z
	 kYgMHsFg2/uI/GuU4S+v0zGLA658IFYTtX7M7GMRmu/+b5SC80FTz87Tx6DKc+eYFzt5f
	 ACJrNlSbr9JWgqcatan/C6H0gzrs7DeFt63Dc71heGnxIJok/H4WNMqp07TYg4OcrkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=neay8iBD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B52B606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B52B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=neay8iBD
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so285625a91.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331093; cv=none;
        d=google.com; s=arc-20260327;
        b=hAPxLrqCkzHgRg1eHbm+1NkHTQQhERQ8a5Ds8jTwfhsqky3NLORRxY81FaHaPdFZht
         rbBfa0wTJcHbzmz/YpHalt5DaF4onsVoqEJNLKZj982GQxwOzEm0eezci54c/RbiAT6N
         XbsEGgZiHBkf+O/qg40cbuxeiEMMt4GmWzy7sTycYeug/caX7gKz9KV0lfznZKp42nXS
         IhjclK9JKzJgEIt2f//lWPxImNjz8idlIwAr+T0uR2p7R5uAfWqh+CNTKegBIYmYniUy
         UNRyniJaFmyXKGUAzx2t/2F60Eq40dnzCrUvBK4oE85H4HXCyknwjDdwcdu6XWQBVK5/
         7vTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
        fh=SxdZULIKiApD3npKvamkrLMjYkozUqy/p10JTvf1KCY=;
        b=LtjBN1gbE/KRFczIc2vExJ1iqlAAhm0/yfnCZ8Ru3kEn8XppOMOvAVhJ/cydv5+yrv
         mfYXJrhlLyaOoeKH2lu5YcWBDv/9IZyM3OybVztZPGlFiHofeZt9PYysC+H0N8Bvdmpo
         /kLQlfSeXkrDvpvzku74kXjTGZfzvQn1qR6maPK2xLbtL+iYoV5oIfrcros/CxATSm4p
         rQRKd0Bl0ssfFZj9vMEniaVfqEyOmQFlXlqauZCjtzruhUtzfeMZjOLkKwNBvBIW5hGz
         1aRq/t3v47Wng8k++mmuG/ze62FwkGmkClgJBAubYFXSc446HyQHwO9HvGg3Lrfmm/Nd
         30fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797331093; x=1797935893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
        b=neay8iBDlMzR5Zl18+L8A6D986oQQrx3Z4KG4Xivai/xYZNHfbdviYZeSRJ1flO271
         5WDHqWz8zgOg8CTIODYGXpD70tUWSiU6PJsiorOsN+QhRTpitfw4IelN3w/PB8wSdgEH
         Zbn1FPrfDNA1Sc5whYiVQlJTVrtTAs3Aqcq64=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331093; x=1797935893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
        b=MQE6I+u6e3KVzapI5ViH5km9rJmazECZtGGeNcE0qH2N2cY7h79dYcN3ocyJ3gGmS8
         DCFez0H7ziqdn7YhhH97LjIBgiBCkdLsPiJjw9GNuXpHkJ/FyD/vn8L4j/flcAGwKig6
         cVUHoAGC2bymBZybDsXj0OzPDk4OVdP16TLeDBKVEBtGYF6uF7iBclD2peovSeg4awVY
         Qb8gK72rh6Pfh2g59o4PH00KBQdY4dsUOZxvwIHcUX9ydjmb1pEKOeQqpOi0uF8LPMdk
         35cHzeOTmFUZHeYkjXuUXirpiG9yFRYMTPHLCGkREuDeGJt9yVBDhCcLnohH7ujIhNId
         avmw==
X-Forwarded-Encrypted: i=1; AL+hErEhNXEShKu8+AEl0Bks4ZinvXgvLRb421Rqr/anbFGqf3YioQzQNwcVH/Nao5puYITJO9EXpY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ZiTWj8NHDBDjv/xxif+gcFH3G9u5cvWb8sPqA3UTe8Onr2bG
	BBmLp4npcQcTqbKhoG5/tGtMgCo3AXpALnjfeYcGVK2MhhpK7pXp5DnOrLndNdVV1pLjsdJYVvz
	ir7z9UJpmBtFUXFBzDT2ZwR+VQHMMJIPbRGzgNSdk
X-Gm-Gg: AZFdTZfu66VbNG0CoAQMc0PKqyC42Ubr/MgNIMF+FEbPJdjAJvF+R2iIDp2dokJXE5d
	xtQt1PzdzCecO9UXNiRiKUz+tzWBfBXgpc/jUh8op1YBi14ZSJzxy2yhYj82KFM+pxmB1Rm7oHw
	hNkAW0ut0Cz3gX2j9DNn4xcrg2lFxzNyLlSdeQasqjwTE7nUYnZlxWGIgq5/8E96dUOfzA3G8GM
	CGrDsi1IWc8TsyFY/8KwcFbhtJBlOcI/UEwEFtYF52ZdH9WKGMRvjqVJyOyB/+a/I7x027PGTXK
	l40GcI8kt8uYZsAGYL22ktaZ5RL8W9GH7G6aOUm0S/ErbV8Rd/RJllPymXEHh0J87RAnzN5BCEc
	8/KiUC2CZ+BL6EvsWbgArVA0uESNGY/SKGlFH8/RibLbVs9H0BV8HCZTVLtzhR1JoPROl+Jt0g0
	nmNs48N5f6wfb2
X-Received: by 2002:a17:90b:3fc3:b0:3a4:6f38:f2a2 with SMTP id
 98e67ed59e1d1-3b8e9fecc0bmr7121309a91.25.1797331092816; Tue, 15 Dec 2026
 02:38:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215010559.1800104-1-acelan@gmail.com>
In-Reply-To: <20261215010559.1800104-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 15 Dec 2026 11:38:00 +0100
X-Gm-Features: Aa3M54qPX6UdOBJpstoX5lvmtCAuDDIBJ7w4F4dz7X1yYWtkJXdxZHX4sY4eFjw
Message-ID: <CAMMMRMfrS08D52CWEnHATdqawzYJAYjgCtOFuJe8J-9opqoGyg@mail.gmail.com>
Subject: Re: [PATCH v3] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	linux-usb@vger.kernel.org, "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:06=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmail=
.com> wrote:
>
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove()=
,
> which does cancel_work_sync(&dp->work).
>
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
>
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
>   Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
>    cancel_work_sync
>    dp_altmode_remove
>    device_release_driver
>    device_del
>    typec_unregister_altmode
>    ucsi_unregister_altmodes
>    ucsi_unregister_partner
>    ucsi_unregister_port
>    ucsi_init
>    ucsi_init_work
>
> The altmode work itself does not show up in the hung task report
> because the trylock/msleep loop keeps scheduling.
>
> This is hit when ucsi_init() fails after the ports were registered (for
> example on a PPM command timeout) with a DP sink connected. The stuck
> worker also holds the device lock, so a later poweroff hangs in
> device_shutdown().
>
> Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
> before tearing down the partner, so ucsi_con_mutex_lock() sees the
> connector as disconnected, the altmode work bails out and
> cancel_work_sync() can complete.
>
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering i=
n port unregistration")
> Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>

> ---
> v3: Removed the comment from the code, since the commit message is detail=
ed enough.
> v2: Drop the new 'unregistering' flag; clear the cached
>     UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
>     as suggested by Andrei Kuchynski.
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index e117bd7a1e61..ba5aff80276c 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connec=
tor *con)
>
>         if (con->wq) {
>                 mutex_lock(&con->lock);
> +               clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
>                 ucsi_unregister_partner(con);
>                 /*
>                  * queue delayed items immediately so they can execute
> --
> 2.53.0
>
