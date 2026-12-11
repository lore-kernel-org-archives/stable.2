Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981222;
	b=hW+5ABijMjLOq9Wb1JtSpEqiKQjWfN43dRiOsnMejUjDx9rKnMV49ucbujOGYZRzisc5
	 UirOnZViwL05WPM1Oct+2OV7Gyubsa32w/4LnMx/R6iOaAoyX1N/thPp6qgO1wv6Hikvp
	 r9TFQQGnbmE46nwFIdlQMp3mKTAk6p0RE+iivTFqnkzEPNxkFfPIqZSTFs0+wrSA7kKfv
	 VGmJUsptdks6v4jTO8WkDRvdharGszSNFlOs41goJcIPqQqPmprBJHiRtLHYUggHMjtxu
	 CnCXjSoJeXxMBlsxCwlD0dc9wUs1FFIAmEX3KWxFmvU4EZ1Y1UwM37n+3bjFb3zJ7NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
	b=gZ2dQc/GDRQxxR2lqF4Y10tptzz80PX4jbM0/pc8loToKs2GVg4IUOPfmiFm19cN0hGl
	 3653XS8jIyF7MZ401oDq1HcyqNFa1gcxxDy7jAsxsQ1QpJQxKHREOzuxXhap+DRJEA8c7
	 5BDxrKd1/+WjmqpI0AXe6W7QT3uRwX6YkQsUffIyfaAs4yNkvYbbHivf71/pyQyqsuYD3
	 NU8J8u+CDRMsURlJJlgglTZkQo9I9Lk+rQGRvebeBivy5N3jM2fLFLoHXsb28tBKZlOG4
	 ZSFUA3QfqV6NEjw2fzU1ArBB1S+fpMMg9xLrHOkv8oVzJfp3uVl/8EFJxmV1BcMsVMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y9yXRZSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5762C606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5762C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y9yXRZSN
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso443558a91.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:27:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981221; cv=none;
        d=google.com; s=arc-20260327;
        b=W9XiPwjLyDB8sNpb/w7H+jXYN6/dVMHWwq3SErvVBUtbMd4SFk5U+9rF7ohqu12PRD
         R7QYCzaDxXCxy6sFm2epeivrwSs3QFxgr2g1l9ffEk+LyEqaRTLA0LoV5ehhxGtsandj
         w9QywpNkpkB8W3H8kbY6m454Fwa3Sc7JEdD4tWAXS1nwYjeOr5cZSz1lweXBWDOfUNAW
         vt/ftRUWYSVPwiJzcn1cp9EtE6scfbm/0UBWnLRvUtjRK5E0W6uAhuAgMWmxDPn6Ajvh
         5zNBZpSCm3DkPemphYJrRmyMIz3ztwIxgnw2/y5bkElV1pGnWW86UgPc8wk1c4HePGmj
         6BeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
        fh=u6UDJ4dp0CWcJcbMNiVSJyzLPLbY7Un7L6RiBVRvvJw=;
        b=G85TC3MI0tjLusnmhxyWeobEza29k+AWyuZtC8XG9CWnIYlSStDCJkQzCKOS7izTUu
         p/AagaXJ9GjNG/vNN1xxRC8zh+SUCfolaQA4IQfavzgGxY0Pdm9vGwnaL0uamcO85Hqz
         Ic8Vzd/wfdkT49Adcklm0SC6gyIvKxGHc7DciJA5+T5hmqv+uDyxFRRZIxtjJ22kNrCS
         Yq3o92BA3mv18J/+4D1sEwi4Fe9qCYlIb13GAHBx8eLxnPEbkGetappWzRYh9doe1m8e
         bN5qHXH3QPsTom+qMkuag6g8+XbXA+6qLp5LT8xitbPAJpddUrkdYgeGbAlQfxcrHZKK
         f5BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796981221; x=1797586021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
        b=Y9yXRZSNqcvarfY2FVKnWIGsw26MBVTxKyKN2Hl3qS9UZ9YhdpUZz6Nhm20dcoQki3
         iS+7iJDy+4sMwyyySkpwaWfU0XVFqyakCpBCvJqSmqeXAYkWpfjwFGJLWvTW8ld25i2o
         Taz1Ww/vtaJW3Le+bUg8Sk17F3xRnNB9w8prw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981221; x=1797586021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
        b=LtEUXDi5tErhDsziSfREDnt9+82FJFYa7iFk3g19P2MuCv/Wgq7QKV2ZR8y2xOxSlk
         fQdsLDn5WjsliMu3UeokbRYtyBe8UHwOPpDg7EQnw9xBuVnUdSaK2HHSrwO2K01dr5HH
         MyU5Ou4Y5i+7D61kUoGhhoVMyfHmEgo2DobSdy/45OG80Mdgf+ndwuzRt4mn/Fh5robw
         jknoiP1FKMOdvF+BVHATA6gp1PZjeI4p5YP6+vh32dQ2zqprEh06haQF9U+IE8zYKoFP
         JASoPQGXiefK0IUJKu2C5vcawTnV7F6NGUx47zuMSyV8oEE12RoDk7gJ1j5DIIKV+Sst
         0YGw==
X-Forwarded-Encrypted: i=1; AL+hErEyllKlrUXzEmYSrs/Wt0uwQjM4Ybnu9dPSEVJXj1QVojpya+iY1L6st4kw+u0PrDez5sVRxdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrDmMtJG3DXJsymByGnTBvLgzrgku5ZS3EZV3fP6tIHCY+PB6b
	mXVetvP2VjUIfKo2yHgkr9O0F7YJZdkGM7Lazm3I1+0cugl4Z17VngJOt6D2FjeqbRrLV0wBowb
	BAElk8Z7fPtDip6n/D1EOzgOXW+K79YYlgyXOZc8g
X-Gm-Gg: AZFdTZeMVHsZGzV2oCOsl1fW6ilIFjiAfZuCUi/mdZ/8w+HEpc5X00GKbH6u8NYlBiA
	6xbCqvQXHNYQyTN6dsPubHlt/s2l12exoceqPWamxiKtE8ypAuZtuauXy9ZwwHvoK81X//qmyKK
	GoJNQo4MvW9RGqO9AIHxDmURYTpSW8oz/zrgHoLxTJk2CSyuU8l/jkbXznnyuQeK8o7MWL+5i9D
	xd7meaa+05QpQ7XSHMOcVQ+vDGubuAPYTyNjqxpIOVSb5SaRs00vWCuD4o/2EGRnBQ9D4+EqZ6f
	3sMHSY/DuEpWsgE3PJzt7SxXiGj86fpiJZjsVeJRSkc62YAPLOiw2oxUI3R53bSvOaM9OlABdME
	ksh6EFxyPxErckE/dLdYS7rSqb+OBU+/sWJJtkpdNCg5uqgT/F4MPkXm4Kkc+q93K1QSnnNr6Yt
	3LARYkBo/nf0wkuQ==
X-Received: by 2002:a17:90b:4c09:b0:3b3:ffa8:6bc5 with SMTP id
 98e67ed59e1d1-3b8ba8b1916mr1878441a91.60.1796981220662; Fri, 11 Dec 2026
 01:27:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210051740.598462-1-acelan@gmail.com>
In-Reply-To: <20261210051740.598462-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 10:26:49 +0100
X-Gm-Features: Aa3M54ogjIdbqEuCK4ClCcNNOksL0iLWi0SsJ45vVphxC27rhY7zvjv6mbA6t3Y
Message-ID: <CAMMMRMe1tKFeT0fir_cqvzGarHp=3FV-tS8k8owP988fBkFM8g@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Pooja Katiyar <pooja.katiyar@intel.com>, 
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, Jameson Thies <jthies@google.com>, 
	Shunbo Shi <shishunbo@cmss.chinamobile.com>, linux-usb@vger.kernel.org, 
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:17=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmail=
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
> Mark the connector as being unregistered before tearing down the
> partner and make ucsi_con_mutex_lock() treat that like a disconnect,
> so the altmode work bails out and cancel_work_sync() can complete.
>
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering i=
n port unregistration")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 7 +++++--
>  drivers/usb/typec/ucsi/ucsi.h | 1 +
>  2 files changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index cf5d3d2fd17a..ccea4e8bfe47 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2030,6 +2030,7 @@ static void ucsi_unregister_port(struct ucsi_connec=
tor *con)
>
>         if (con->wq) {
>                 mutex_lock(&con->lock);
> +               WRITE_ONCE(con->unregistering, true);
>                 ucsi_unregister_partner(con);
>                 /*
>                  * queue delayed items immediately so they can execute
> @@ -2348,7 +2349,8 @@ EXPORT_SYMBOL_GPL(ucsi_set_drvdata);
>   * ucsi_con_mutex_lock - Acquire the connector mutex
>   * @con: The connector interface to lock
>   *
> - * Returns true on success, false if the connector is disconnected
> + * Returns true on success, false if the connector is disconnected or
> + * being unregistered
>   */
>  bool ucsi_con_mutex_lock(struct ucsi_connector *con)
>  {
> @@ -2357,7 +2359,8 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con=
)
>
>         while (connected && !mutex_locked) {
>                 mutex_locked =3D mutex_trylock(&con->lock) !=3D 0;
> -               connected =3D UCSI_CONSTAT(con, CONNECTED);
> +               connected =3D UCSI_CONSTAT(con, CONNECTED) &&
> +                           !READ_ONCE(con->unregistering);

Hi Chia-Lin,

Thank you for the fix.
We already have "is connected" flag =E2=80=94 UCSI_CONSTAT_CONNECTED.
No new "is connector" variable is needed.
Could you try clearing this flag within ucsi_unregister_port() function?

Thanks,
Andrei
