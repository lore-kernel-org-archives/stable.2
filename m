Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796990752;
	b=3nSFk6IO3CN6/xe296zEXrFlFwR0XTirFAPjdaNfwR7fdawC8L8LIf93r3MImNHmknKt
	 mHNe24PNRuvDPC2SShAy6X4RTBghjeLjI+x1mg5uFAaK9MJXREUnKNLrj8yE5YC0JPEtD
	 y9nfo6/+HWepSQwhTdw/BlvN9hrQzlrEOl9Whdszhem3OU5zqTVyUbTnDNz4YAcL+nSPB
	 /2pUweTL/OV3SoIFh+2vjXACao0m2ONwTtSLNaIFydIAkf3Rm5UjXyTGKyJKPouIuxjFI
	 9kQ5acawkD/ks1j7jO/H8pefSKz7qgdmoDDppnyLGMiA13r4IiVlqdIXcHYKyKadVfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
	b=Q3OI9XB5JArExbo1p476cxwesJLKof4bGXWIO92VFVgSu5R7mHuiMf/bnwK0jE9yAUwB
	 7V1LMVzd+/E28K86pId1f6RPp/OCK4jMdpS+GyfVxv1PQOTGa7y6DiG86c1iZ6gCYcMMT
	 AODptTEkxsamJQZ5PUz6yD0XzL432ILYBHp8J4BKOomeBzjnxt+zdUP1h7iATCpdFkUCf
	 bkVQmfBd5EOeYfvW7TQRSNQ7pvpZHC3ObgB4MSyjJJrQWTXkN5JZcLQ+ujG3CYDxG7S9p
	 MsMmiUMQuDuGMRw96bCSw4Ki2lwVdfkyiZnxzM7DMkeHqllU/BjpAjXisxXkx+YHGcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aLVWXl3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82432606A33B
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82432606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aLVWXl3U
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e07f81c279so431035b3a.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:05:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796990751; cv=none;
        d=google.com; s=arc-20260327;
        b=Dmo7XN2eC1qbes8crHayb+Sf/g/9UDbtbBdjrXjRCS682/qWY9RDTAm3gFhjlZLrLi
         e6OZethXkexVstxp8/qmDaysyxKISgDCnfOJThxB+1j4EAwVRAznrgTJRkYKVDq/U/tG
         f6pGM3Zk3FHlKPJqTWW7wZHdlnARXKOX0buysQ7GrBHQLjxdDYhaf88m3L5Nv1vCn50j
         nzQo8QACN3xujvm6fovREovv8Q7HJdG/rbyljbtS3LyosAx9TuzpotBevgtqRngkLnwf
         SJZwXXMBn/eC4f8m3NmbBXOCCH+O8afiM4C/V+ZeFzXbZDn1TbTJAGG+SOQAUkez9Dh8
         DxiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
        fh=tFXMGMl+piaMW71Xsn/gd+yRXVn3A5kTzEquvEAZfFU=;
        b=CIU9GLkbSAuqbz6Ill2LldQYJTT4YNJM5VoSRWCM/eyhfBpnwt742JHpmt23s6DQNs
         URhiZcMMFJwzTZpPtqjJmeVGknK9Z2HAF8s47ZGOPv8Wa/8Yxo19TYL0svbWexEvjwHM
         T4WmBy9uMBEMhWZuk0pfnnJtcvXAU5vaWCHr2vE9n4RaORd6ijLoH/Z+owP6pVv6B0Ll
         OnnjvXvXAlAIZF7aqP4TYx5todeWxyWq+nD6XEpb6dbnCKuPVEbR/uBo/o8bc8XQbXxb
         olFvwGZFr1ozkqoP0viO0w+7HurBgNYyrQj9elmsHhoLRyPCUwnc3pZ1dxqWPy0bPLdc
         jLZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796990751; x=1797595551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
        b=aLVWXl3UIJNpzNhdx+H69EK41AN+66030U5pTNmZdtgV3Xa0lmnFJzsWE+74ka1REZ
         okr+9mVKv1QxVY24DqOK9kMKMN+7SxPHQ+vglJu9qOIWUlLLuI9Kg7gtx4GlvLbq92QC
         8ta8LP0UTMtZucyP2eeVPHnHUB6FHbSmvabEw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990751; x=1797595551;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
        b=C0RudArEckm+zbuzuFi7j+zQqhnL8711l1PiGjcYfG52Jwvf/YRA6ZnrTafj7Q9FgA
         9rULS2rmn6r5NExdlSHfFEIaLSJnrTLl9UiUZcdJUCy7cAsOBGyq79yYaOQPuxUKshO+
         cxDXiDsMXQZ2URPkBWfkNvvCw5Pa2uAsRIMDAOrIvxpoRz716tnecZX40XY90neGmxNw
         CAj407P9cCIeORARfjYWEnSlHa2KSRup7xQmEHKxZnsXm3GGH9nMkBErupp7NmUK95KF
         eHglsDTGcL8nKmP8HL0kv+gPleMG2D6S0f+VlzXc/l7lfsJCfkIzAtXeinDyzTlWpN3J
         2rrg==
X-Forwarded-Encrypted: i=1; AL+hErEtIREO05RnhEzsmItwGXtZZUFfhQ14DLiogtQV3VWlVLmQqdGQKxNRNSdTYQmOuukqZCBevF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGixQhd1xy9vkm5gvXY+/+5bFlBNRyGFbnz4y73GLRIOt6lQvoQ
	OvLfqO0oTD3dMQnUu5ib2F509zsVGeHnbQmy/sUoZRj75+OWOxLjsd+ASNGSobq6IuSVhP7jtvC
	S1b6icJDOUpvLKK9KhnW1CRR75IxAkG6X5C8ssDQe
X-Gm-Gg: AZFdTZdYZKH3ZSAHx49kF1nherxgFhSInYybblT7avDh6Rh1EeR2RBR2rKgu8h71lM5
	rkThdMYmKoQbZ3CyjP9BuUHxTTWdXHBtjvOFvaA/VXFFBBc8pH1UNOvGrnJ0gE3SLkOkY/s0bHk
	dYIb+Sr6Ath1HfuY/YIoq+bYnPB3vHeTXxdJVANpK/nqzv3Xu9XZl5fky1miY70NkmRo5ULWfpc
	p9SAMUY86rSNmiU2tH2gZxI458WtJD6DWb71FSeZfZfGraIbs3Ylc5PdSYYlxrwnLiJOOmgZV8I
	2qbTO/KxozEvWkCJoLYxujRZoAfkX5asoxd1kW5ONffWB2DynmSEvbw/7rmQ6BpvTxgQem24ki+
	16Py0fUbOucP/CCHrNou/XGdZVLI8kYJOAielLIbBxNiOUdlgfpHWl3mUV5+HtAF8Ya6awaKkom
	5hUaEHLgfVKLu/
X-Received: by 2002:a17:90b:2d4d:b0:3b1:3598:f881 with SMTP id
 98e67ed59e1d1-3b8ba862442mr2187057a91.53.1796990750850; Fri, 11 Dec 2026
 04:05:50 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211104318.898570-1-acelan@gmail.com>
In-Reply-To: <20261211104318.898570-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 13:05:39 +0100
X-Gm-Features: Aa3M54rLMsRQqqbzY69-PnT20df49EK927bxjv6UZlIUVTyBrwTI5w62gvPro3M
Message-ID: <CAMMMRMfC=eU570b2zofWPNNaE4oFKpyzhH-oX6r2SdBz2mFOPQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	linux-usb@vger.kernel.org, "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmai=
l.com> wrote:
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
> ---
> v2: Drop the new 'unregistering' flag; clear the cached
>     UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
>     as suggested by Andrei Kuchynski.
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index cf5d3d2fd17a..ae53c4b0345d 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2030,6 +2030,13 @@ static void ucsi_unregister_port(struct ucsi_conne=
ctor *con)
>
>         if (con->wq) {
>                 mutex_lock(&con->lock);
> +               /*
> +                * Clear the cached connected state so that the
> +                * ucsi_con_mutex_lock() callers (e.g. the DP altmode wor=
k)
> +                * give up instead of spinning while the partner teardown
> +                * below waits for them in cancel_work_sync().
> +                */
> +               clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);

I=E2=80=99m not sure we need this block comment here since the commit messa=
ge and
code are already quite clear. Everything else is fine.

Thanks,
Andrei
