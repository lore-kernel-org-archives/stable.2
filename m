Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796050987;
	b=eLx4SiXHLGEyofcUXJ4CZPv9YsB3u01cn0b8sTXR2yoIZONQpsb3PbO984mpNbe+xPdb
	 n1AcW4SPOseb9EicK3yyj/VjIJFJoHZ3ZZw9bRSTm2rCU59vvoMk57XE8PRE5x+zQ/YMG
	 Gpdkx9sB5oEYvT7f6wFt0509N8tVxa5rdnXoVVgaM6LBheS2KHG+ZXZ3R9ilPdsRS3pFZ
	 uY/ykDG3gOMopw4uhUv1tQKae6WGg8ITQTEIcOi5QrNIMGPNHtuFlmQH7HtQpH4bzWF9w
	 0Z4AEgLhGH4CRvwavnnxVEkg5SgmNA3esQZwzY2VhmwME2J1YHrdiZAUg7+rzjViJRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
	b=GCYpMMu9GmHvaN0OV8iz0PiKRPmmIsnCQnUtPCJL1P3ERqr/7hlSOQGHIgoqtxw8A2n5
	 HHfnpbKg8nOMNiVRdW3ib8BOH/2dDuTfPYvnsJja7dNETDFGh0i/RBgZ8qMw8nxbWrQNc
	 bKYizCx/5239iooMTyTq+fiBi7Ltr1tfzx8M1WNWOmISZJaGwDaNf58Gd63zTf/aHdaJU
	 QCvfW/P/ek7M3BUXCz+Y/vv7iPusFwBmvNCy5MSmdys77j4NSHfbPey4Y/sHM3nBd8Arm
	 ccMdqqAJZgL9SYN2tPQYQQ6HpLUqVw00wm7uV2hseQrxcu0/vag5A9doEpiVBONWx9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsKY2dUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E72606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E72606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsKY2dUT
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4a77761ff8aso5546235fac.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050985; cv=none;
        d=google.com; s=arc-20260327;
        b=OET+1nRfsDNP5zZ03N9eaq+BmhRceaOmF/wunWiV8dMIfB/bxAibgiQ0dJ4gExjLE3
         xWLw693vvPkKr2rWWkQCmtKAHV8CarQMGWArVV6A2KNSv9D57FgqSKSquVDaQdNUlzbt
         nDnx1TWMni9jj8UvWgE475GzneClgFjptTCav7JwBL3qeI8lQF53jEJU8Mx6ny1JcMma
         ZxSytqZjqPu1HFGlEAvAUSDA2uevMJvP8q7okHPs1WRhEaN5XbiEmN+GMR8Wl9X7acup
         4WkJs2aBRXnNbuapJ91MebditSCsT7JTQK4XZ2ERd/Lab09PBfU94TnaVlUoHzE9W/W8
         8pZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        fh=dMt1QSVn8FY4abBnb7DfocUe08HxWIZP/gkqanElHbc=;
        b=rrFPtbNGuJcMpfYFEfy95WwdV7AqYv7hn+mN4weoKIF/0BMAo+FcIQYo9fBZdXX1Au
         krFeUbGTLkXg7XtygYg5+lg2HyXv2sBZjk6HBcBaP1Q+V9AvMak9eUDoXRRBarefjU6R
         HlLJwnMUiXAtsMDp1CcsQprc+N+qfa4/+ZqkFY6lQ40e6LNnulKrrBbG7muHB9MSWvnT
         FJmmV+jl3ZPfm2iuDSnGgqJBMFQZDYCpBALHYBEAJAEo7s4Pzf70Vl1howew5xxa68zS
         MzDyteb5LGRi/i6B62+kC6Cne1ImTATIY0taSwj5Q1SOh5kNFSkwID/CGp1jtbEg975h
         aOvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050985; x=1796655785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        b=dsKY2dUTMqmCXawqSoFj8+GfJGeIEjeVo8NkusXkldJM5i+uvs8/VPGYItuK4Hoj+I
         V+EowJwUPUCe04NXo6WUEVxkzo+NipB1M6sfGCxW2bUQiT6euPdh9cUYKXj62jEMSuSb
         OVDPdQl4RZTmjJrR7cT1iPIvvxAEzUgpgLTesxCcXWZIiUDnXduEDjVazyA8uwUwnYRm
         AAfKP634LPVSip5UFHV/+n7m9l4hSFyMEpLtb5x5meWKOCAqNUR+t9szYDt0yhUyQ3wp
         EXwKPPMfVD4vKDwHA8/VQ6oqILpv63Ri19Fd6T7ab0QvcgG1k1k5hKRUawmItJuDb/0Z
         1b2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050985; x=1796655785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        b=lwNlZq5V5aKMz8okueRWb/kdUh+Wi7l69aOBvvU1uFGuTbE5mom9dTEUsC4RHZDV1u
         d0+mhJc9l0hgXC35xie0q0KAmF5yvgOGaVnvEYVxtBmHOP/dH6CkjzI0X5EJ2xtusGAA
         DD8Svy4wFmitd8OXvAzWLLrSwI/JN/fSZa3GAmlTZ1i4TnwFxz0VfrAT8+mSIZs9//c2
         gcI9hbFWYk0GzHWuNtEjXDsFffNZOdDl9byuBhepy/jXVtc9Eqadw4xNJbJnlHgwHB9h
         EXSWi7qF+QyEQwdcr+1C1bNJexXFUCAiR0aBHFd2UEn3vOrxR2s92W0HmT+O0QhKB8ff
         xdWQ==
X-Forwarded-Encrypted: i=1; AL+hErGjpW7Agu5ta1dWGEMwvCinVgn6oKo1oRrvUMV0a3yUX9aCw1NDirop1d4CvHgOHw1DnASm4wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MgylQWoU+lUzbyWCqJVS58SHXXeV/g3WnFMdTt8YQRCl2VxI9
	qC5JCrG5EcOE/ImNiYiNePXbV5dwkvZ1Ao9zZgLsJlB1VJqt9QfPGTV5ewcbcpAi3MWGJnOpCug
	fVDABHi7EpYs6CgkQ5/TXkh+/ZpTKuMM=
X-Gm-Gg: AZFdTZdbK2HNUy5G4CEhb7k6hv5cBSUWYhMZlJ8kodwj/5pR4adEKq38GBqalVx/jLw
	oUwzO+Q+h6pwb3T88MN1wH4IfjttgNpO2UYWmB0VaGLhQ33L/0eYaIYFV+fWuuPHJDXU6ri3WIm
	vG9grtfE4e79H+eVVwFmlqgnD1ExavxbtTE76Zwp8jCQlWDqnV2EhDG6a3yB7D71jnajOkRg8Z8
	FjAFtg05zhgCRsT5JnLxbyOgzNBZiGXd46dbZpBfXwulweDMKBnErzVE4y3cwrZfVWV5IdIJa+r
	fyJfjwjv0xRXWA1DgYbkOwi+EE3HdPwD8IxeJaS5E23W7087JF+8e+3WhxsTXyu4aX74iO3F4WD
	OZPme77IayhnTTllrWrF2nWd5p4M49DLjeaueOstoGOTA1OEX/oBayt21l6u+rass8FHyjufwKO
	fXJ8IvLfc7uqmVp19ZhD8CRBcOg0Yz4mk=
X-Received: by 2002:a05:6870:b0d6:b0:4ad:8667:442f with SMTP id
 586e51a60fabf-4bc8289cfebmr30060725fac.25.1796050973892; Mon, 30 Nov 2026
 07:02:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1785338381.git.sean@mess.org> <1178dae8744431b7adf8cc92dfb42270cd56b700.1785338381.git.sean@mess.org>
In-Reply-To: <1178dae8744431b7adf8cc92dfb42270cd56b700.1785338381.git.sean@mess.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:02:17 +0800
X-Gm-Features: Aa3M54ootCAeSJnU0NulYHssNP60mMH64qynfWU-oum9kjNiOT0lK71LsNSVq2U
Message-ID: <CABOQOSWde4BJ4std=4ULmOwOPoDnGLrCHE=-_6=67c8J7pj4nw@mail.gmail.com>
Subject: Re: [PATCH v5 13/15] media: rc: Fix race condition during rc_register_device()
To: Sean Young <sean@mess.org>
Cc: linux-media@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

I had realised I did not include a good explanation for my other patch
at https://lore.kernel.org/linux-media/20261130145937.933260-1-hjf3108@gmail.com/,
so here it is:

On Tue, 24 Nov 2026 at 19:46, Sean Young <sean@mess.org> wrote:
>
> Device drivers can call ir_raw_event_store() or ir_raw_event_handle()
> right after rc_allocate_device(). This means that while
> rc_register_device() is being called, those functions can be called
> from e.g. interrupt handlers.
>
> Currently dev->raw is being allocated and populated by
> ir_raw_event_prepare() which is called from rc_register_device(). This
> is not done in a safe way, e.g. dev->raw is being set before the
> raw members are populated.
>
> Call ir_raw_event_prepare() from rc_allocate_device() instead.
>
> Fixes: a3572c34da8d ("V4L/DVB: ir-core: Add logic to decode IR protocols at the IR core")
> Signed-off-by: Sean Young <sean@mess.org>
> Cc: stable@vger.kernel.org
> ---
>  drivers/media/rc/rc-ir-raw.c | 20 +-------------------
>  drivers/media/rc/rc-main.c   | 19 +++++++++++--------
>  2 files changed, 12 insertions(+), 27 deletions(-)
>
> diff --git a/drivers/media/rc/rc-ir-raw.c b/drivers/media/rc/rc-ir-raw.c
> index ba24c2f22d39..46c50f423798 100644
> --- a/drivers/media/rc/rc-ir-raw.c
> +++ b/drivers/media/rc/rc-ir-raw.c
> @@ -71,9 +71,6 @@ static int ir_raw_event_thread(void *data)
>   */
>  int ir_raw_event_store(struct rc_dev *dev, struct ir_raw_event *ev)
>  {
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         dev_dbg(&dev->dev, "sample: (%05dus %s)\n",
>                 ev->duration, TO_STR(ev->pulse));
>
> @@ -102,9 +99,6 @@ int ir_raw_event_store_edge(struct rc_dev *dev, bool pulse)
>         ktime_t                 now;
>         struct ir_raw_event     ev = {};
>
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         now = ktime_get();
>         ev.duration = ktime_to_us(ktime_sub(now, dev->raw->last_event));
>         ev.pulse = !pulse;
> @@ -129,9 +123,6 @@ int ir_raw_event_store_with_timeout(struct rc_dev *dev, struct ir_raw_event *ev)
>         ktime_t         now;
>         int             rc = 0;
>
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         now = ktime_get();
>
>         spin_lock(&dev->raw->edge_spinlock);
> @@ -166,9 +157,6 @@ EXPORT_SYMBOL_GPL(ir_raw_event_store_with_timeout);
>   */
>  int ir_raw_event_store_with_filter(struct rc_dev *dev, struct ir_raw_event *ev)
>  {
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         /* Ignore spaces in idle mode */
>         if (dev->idle && !ev->pulse)
>                 return 0;
> @@ -200,9 +188,6 @@ EXPORT_SYMBOL_GPL(ir_raw_event_store_with_filter);
>   */
>  void ir_raw_event_set_idle(struct rc_dev *dev, bool idle)
>  {
> -       if (!dev->raw)
> -               return;
> -
>         dev_dbg(&dev->dev, "%s idle mode\n", idle ? "enter" : "leave");
>
>         if (idle) {
> @@ -226,7 +211,7 @@ EXPORT_SYMBOL_GPL(ir_raw_event_set_idle);
>   */
>  void ir_raw_event_handle(struct rc_dev *dev)
>  {
> -       if (!dev->raw || !dev->raw->thread)
> +       if (!dev->raw->thread)
>                 return;
>
>         wake_up_process(dev->raw->thread);
> @@ -612,9 +597,6 @@ EXPORT_SYMBOL(ir_raw_encode_carrier);
>   */
>  int ir_raw_event_prepare(struct rc_dev *dev)
>  {
> -       if (!dev)
> -               return -EINVAL;
> -
>         dev->raw = kzalloc_obj(*dev->raw);
>         if (!dev->raw)
>                 return -ENOMEM;
> diff --git a/drivers/media/rc/rc-main.c b/drivers/media/rc/rc-main.c
> index dda3479ea3ad..d93e98189c1a 100644
> --- a/drivers/media/rc/rc-main.c
> +++ b/drivers/media/rc/rc-main.c
> @@ -1701,14 +1701,24 @@ static const struct device_type rc_dev_type = {
>  struct rc_dev *rc_allocate_device(enum rc_driver_type type)
>  {
>         struct rc_dev *dev;
> +       int ret;
>
>         dev = kzalloc_obj(*dev);
>         if (!dev)
>                 return NULL;
>
> +       if (type == RC_DRIVER_IR_RAW) {
> +               ret = ir_raw_event_prepare(dev);
> +               if (ret < 0) {
> +                       kfree(dev);
> +                       return NULL;
> +               }
> +       }
> +
This breaks dvb-usb rc handling, mainly around how
dev->change_protocol is written.
For example, in rtl2832u_get_rc_config, it does not set
change_protocol, so d->rc.change_protocol is NULL

Before:
- rc_allocate_device(): does not change dev->change_protocol
- dvb-usb setup: sets it to d->rc.change_protocol (which is NULL)
- rc_register_device(): calls ir_raw_event_prepare() which sets it

After:
- rc_allocate_device(): calls ir_raw_event_prepare() which sets it
- dvb-usb setup: sets it to d->rc.change_protocol (which is NULL)
- rc_register_device(): does not change dev->change_protocol
the result is that dev->change_protocol is NULL and no IR protocols work.


>         if (type != RC_DRIVER_IR_RAW_TX) {
>                 dev->input_dev = input_allocate_device();
>                 if (!dev->input_dev) {
> +                       ir_raw_event_free(dev);
>                         kfree(dev);
>                         return NULL;
>                 }
> @@ -1724,6 +1734,7 @@ struct rc_dev *rc_allocate_device(enum rc_driver_type type)
>                 spin_lock_init(&dev->rc_map.lock);
>                 spin_lock_init(&dev->keylock);
>         }
> +
>         mutex_init(&dev->lock);
>
>         dev->dev.type = &rc_dev_type;
> @@ -1917,12 +1928,6 @@ int rc_register_device(struct rc_dev *dev)
>                 dev->sysfs_groups[attr++] = &rc_dev_wakeup_filter_attr_grp;
>         dev->sysfs_groups[attr++] = NULL;
>
> -       if (dev->driver_type == RC_DRIVER_IR_RAW) {
> -               rc = ir_raw_event_prepare(dev);
> -               if (rc < 0)
> -                       goto out_minor;
> -       }
> -
>         if (dev->driver_type != RC_DRIVER_IR_RAW_TX) {
>                 rc = rc_prepare_rx_device(dev);
>                 if (rc)
> @@ -1979,8 +1984,6 @@ int rc_register_device(struct rc_dev *dev)
>  out_rx_free:
>         ir_free_table(&dev->rc_map);
>  out_raw:
> -       ir_raw_event_free(dev);
> -out_minor:
>         ida_free(&rc_ida, minor);
>         return rc;
>  }
> --
> 2.55.0
>
>
