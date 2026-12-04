Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399371;
	b=KmNjbD4r2Lstfkf/smsEdaAHQGVEOAtVYx4P/++cW1nIY7Bpy9rUTQSCiBaoJsXQWlCr
	 HZ5p/5ID+Jh8aQuetqLwRglLvJ+7mD3yjPjKok0LnFjJH/dBI0YARzYq5D7TyRsitRdpu
	 qZDzHAlXG26CrItiuJEznhzmZJCxrR0lyHCf5Tv73FGovo3LseaVdrrZQINrA4m/jqi+F
	 8tbPUoS6Plwp/TYJhoDRZSnszWBnVH9RwWtwBxJysZ7WlnbCLz849gli+PsUuQJglaPE+
	 NO2MF9oBpKs7C9zzvlI+MoXQOVO75F8UMHRHEWpkfKmnHxnMwKhcQQoUdt8qB8QzavQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
	b=XCI4gJUHzeufq3g72YNf3HuRY2pnuFHWxakU6sc+GpvFEZG6/+dDOPyeVR8hbQL0U7jU
	 78R73ZAcdNtw2HT00ehdpt13W8m7TmuSsC8cJYY86DM1nk2XC6vmK6BiC0E+Az/TTCEpH
	 7q5ihd0ZVSpBt4vm1+9TlDwwxhb7gk2zP1nXvQ+grQIdDHyumWd0WYNSPe+jIFeFMomBV
	 x7VXQc0mWn42MiiyCB/FFLeZZEkxD00XJoTuHI3kvVRwq+9F7gObVG5YDKdAsbKZaaBHj
	 39CbnEvNqwfUkjIHIeQyZdh8wO7OwhC0dxCKHt3g+wSWH4VqhXsej9X4SgXMHMTm9Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4WGSLvy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B56606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4WGSLvy
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0dba37a7fso6849967b3.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399370; cv=none;
        d=google.com; s=arc-20260327;
        b=NaKgLPWOig9G16x23qzTiTjEJnFvdwxl6eAPeZetH+7RpVNv+Vy78F0BprDCrOsgdx
         70msm7EMUaC4SbGg2Rf3OYKV3nF1IF+B3KCAVPxd0bvZ4GmA+KsPKEpixWr3KVHNqLuD
         TnW2sRS0OlGUlbDYCybca1xL40PqX3wiJJ/KT4HCDLuecpt8OQnCwQ03HnBldQeOkNUy
         NcnXYDJ3Syruy/j4k3QIJqj5aq+33NMnCZFjt4Jf/mTBJ7I49BRL/g9X544el+H6mpDc
         cBnEIdyH5cOFupUjbJtXaXydmmQ0CPGxoZV9B5Bq0rDkj96mV2i8+eOIFqBsOlZp/Kdv
         Hi0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
        fh=/r2Og2we9O7+4Zzl7wneUK6Pc8Qk9m/Y+7/JhSiiClc=;
        b=p63YhiiY1Ac7e1gCqY/7GXKE6a+ZujUKSHgfj1J6xBJWqVzIZERepotT7/eDjRSgVr
         WotwjQPXdIQmWemhoIw7xbPZY8gxuVut02n98rZuD0nyXGNAeuLdzWLiQ5V7zJLLQvaC
         91E9vOWUYQVXNIdn1DOTyEWPZ/smFrsNTYtWvLlTbJY4vcWdrcWza3L00Dd1r64znFih
         90BpFD9UkUmOqtXZ89QP8mTVKJAXtxVmmN3zcPo3ibOnkPPcOaTzzQEvbUHznB17N1qm
         M7F9DM440Y5WXY/frOxaTOqxQfF6ta3pZfQqPgJuULtUohsgc3rWAIsfsT8FECnT1kVN
         wyyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399370; x=1797004170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
        b=A4WGSLvyadwazQXCwsBNhpeGAupV9SzDN2DWEmhqmbdKIgXaY8WuW/fmSXf51yJsT5
         jPUZvi+yOuaL+1UiEfaQmtii5a0Ds44keTThadt6AMaaKOqNMUQW28mVA9C0JJ38gbJy
         CgXyXYVWkXvmeetOON7qZMU532x5/g8yYBdwY8TEQITCEnMxC6se74DtGkUnDCVQhuDm
         PmmEJd76usT48VFJglEGWic1PebS/H/GYXFo90DtP+typxqnqwOk9vo6w0NXreRK84KU
         24QbgJ/WqN+imxyvwTk8Dv0GibIz3UoJ0SjxoZi4jkO1shlgJu/mk+Xe4iiIupqe+BAT
         fouw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399370; x=1797004170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIP7+r3cbsF7MxFDz1Cd6ZKMxZ1qLZ3YgwhyLa55ObY=;
        b=0N3o9FnA609pm0LdBEADCe0/TE7oBlWEbisLETQboS95uVULoPIoGvBMYX/3VSVpdY
         Ucgq9BmnOSCrc22aq7RN8lBiK0x8pfN47Ztywp1MzxWAVkwRJh155J5zUuZvSy34AbA1
         eUwTCCVmXh/hL+/4hDZUHUqCa4871w2ZLEVuq3IL9Uqz0T7f+BzHcEG57arWn3FqKmUW
         tdwGsaX2/N4v3hHsIfaPx6CTMt3hCwZPSnxAw2I5zb8DxZELHl0/utoN/DK8o4Ik/rEC
         pfHoYjEvjV8NBF292ZuuObkMJ1uyJ7G+Nq09dg/6T9vwNdzKLHGmmp1gMFOu7KPbrz30
         kWAQ==
X-Forwarded-Encrypted: i=1; AL+hErFJB2/fOHwLW9aeghCJbYDa3gW1Y2Xgms0V95TBh8Bd/svlj/+NlfbiRfIMz1eDpHCZUDh15P0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBFBs+zXFoEaupxaaD7vE9gs16L2qI9tqXWcxiWX5rBLnE4mtL
	iUSOLcKfV7bcEYwYkBG+cAoE8U3EPUYUysr9FrfDcQ4Rfb/+aY05EnFSRgQD4QhJFWnfeHjaWjz
	/j3DQs+jqVQV/xUpnvDC4G4C1SF/AZ/UD3eZdvv0=
X-Gm-Gg: AZFdTZfcvMM4BTV9iNg7n/mfLuBzuxt7wpJHEOY8umA77oSaRN+zvPshNeBmxLqdIQQ
	fJlbM3ViOotgIACU70tgsmwP+3mu30g3Zs/fchfyD+ANzUKJ+ChI/mfknwIuwK3kZ4a8tkhDbOJ
	mkmIzjHS+tfoGUyAFZvgpLLUDKmQYkx9fvtSwWExJ7OBMqH4Xvk5720PzToNi/OIRn/9a+6eh2X
	MrG5ypaeuHGGmX1RctiQ23sKIyvRISHfwxi9K/3dWw2M/LviIcfyX9tQe7eTEJoKIyBPGJN2xUE
	eP/9UE2Y1mDUuEU7EE8A/tS3fbNYewvI60on2jmnNi5to+fAbtVW3e5vNGJ1BVk/KTFemq6RzUc
	l4N4bOILNAnYZsMBmqo69THlli3mWrHro+n6QqS/KTlAbRP1OJvfZ+yymM5YpwbCUP6aneI3oAF
	A4kC7aB8beZOyIbaRab+0PFqmBvb3wR7/4golA//a7SnRrGEMTn9G+HUhgEco=
X-Received: by 2002:a05:690c:79b:b0:8b4:cd96:e2f0 with SMTP id
 00721157ae682-8b659db232emr10389897b3.6.1796399369668; Fri, 04 Dec 2026
 07:49:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130173508.78016-1-loreferro01@gmail.com>
In-Reply-To: <20261130173508.78016-1-loreferro01@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:49:17 -0500
X-Gm-Features: Aa3M54p6INOwfq0F396TOImtQiDjeKdiLXZwtOPQPTGjc7bqpHGi7ODLBGrZeEc
Message-ID: <CABBYNZLEMCPkJT_6d7NVac9XT_4NuXpjHizfueJQQgMxXYBh4Q@mail.gmail.com>
Subject: Re: [PATCH v2] Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
To: Lorenzo Ferrari <loreferro01@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo,

On Mon, Nov 30, 2026 at 12:36=E2=80=AFPM Lorenzo Ferrari <loreferro01@gmail=
.com> wrote:
>
> An RFCOMM tty device is reparented under the hci_conn device of its peer
> by rfcomm_reparent_device(), which calls device_move() with hdev->lock
> held. When the ACL link goes away, hci_conn_del_sysfs(), also under
> hdev->lock, moves the rfcomm tty children of the connection to no
> parent. Two other paths touch the tty's parent without that lock:
>
>  - rfcomm_dev_shutdown() moves the tty to no parent itself;
>  - rfcomm_dev_destruct() unregisters the tty device. device_del() reads
>    dev->parent once on entry and later calls
>    klist_del(&dev->p->knode_parent) for that parent.
>
> If hci_conn_del_sysfs() moves the tty while device_del() is between
> those two points, the node has already been removed from the parent's
> klist and its klist pointer cleared, and device_del() unlinks it again:
>
>   RFCOMMRELEASEDEV                   HCI Disconnection Complete
>   device_del(tty)
>     parent =3D dev->parent (hci0:1)
>                                      hci_conn_del_sysfs()
>                                        device_move(tty, NULL)
>                                          klist_remove(knode_parent)
>     klist_del(&dev->p->knode_parent)
>       klist_put(): knode_klist() is NULL
>
>   KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
>   RIP: 0010:klist_put+0x47/0x160
>   Call Trace:
>    device_del+0x1ee/0xc90
>    device_destroy+0x8a/0xd0
>    tty_unregister_device+0x79/0x1c0
>    rfcomm_dev_destruct+0x11a/0x280
>    rfcomm_dev_ioctl+0x1b7/0x1a70
>
> Commit 9b851b09b392 ("Bluetooth: hci_sysfs: Fix NULL pointer dereference
> in device_del()") removed the same race for BNEP network devices by
> limiting hci_conn_del_sysfs() to rfcomm ttys again; for the ttys it is
> still there.
>
> Detach the tty from its parent under hdev->lock, found with the same
> route lookup as rfcomm_reparent_device(), in rfcomm_dev_shutdown() and
> before tty_unregister_device() in rfcomm_dev_destruct(). Every move of
> the tty and its unregistration are then serialized with
> hci_conn_del_sysfs(): either it has already moved the tty, or the tty is
> no longer a child of the connection when it looks for it, and
> device_del() always runs with no parent.
>
> Reproduced on bluetooth.git (77bc0f253ff9) with a vhci controller: an
> L2CAP connect brings up an ACL link, RFCOMMCREATEDEV creates a tty that
> is reparented under hci0:1, and RFCOMMRELEASEDEV races an HCI
> Disconnection Complete event. The window is narrow, so it was widened
> with a 200 ms msleep() in device_del() for rfcomm devices; with it the
> first round crashes as above. With this patch, with and without the
> delay, 100 rounds of each ordering, 100 rounds that also open and close
> the tty (rfcomm_dev_shutdown()) and the syzbot BNEP reproducer ran with
> no KASAN or lockdep report.
> The race was analyzed with the help of an AI
> assistant (Claude); the reproducer and the tests above were run locally.
>
> Fixes: acea6852f32b ("[BLUETOOTH]: Move children of connection device to =
NULL before connection down.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
> ---
> Changes v1 -> v2:
>  - Take and release hdev->lock in the same branch of
>    rfcomm_dev_unparent(). v1 took and released it conditionally, which
>    the clang context analysis build rejects (reported by bluez.test.bot).
>    No functional change.
>
> v1: https://lore.kernel.org/linux-bluetooth/20261130103529.65147-1-lorefe=
rro01@gmail.com/
>
> This overlaps with "[PATCH v1 16/16] Bluetooth: RFCOMM: Serialize tty
> device reparenting", which was not applied with the rest of the series.
> An RFCOMM-local mutex serializes shutdown with reparent, but the tty is
> also moved by hci_conn_del_sysfs() under hdev->lock and unregistered by
> rfcomm_dev_destruct() with no lock held. Taking hdev->lock, which
> reparent and hci_conn_del_sysfs() already hold, covers all of these
> paths, so this could replace 16/16. I can share the reproducer if useful.
>
>  net/bluetooth/rfcomm/tty.c | 41 ++++++++++++++++++++++++++++++++++----
>  1 file changed, 37 insertions(+), 4 deletions(-)
>
> diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
> index 745cf1e4bb..407ef72364 100644
> --- a/net/bluetooth/rfcomm/tty.c
> +++ b/net/bluetooth/rfcomm/tty.c
> @@ -74,6 +74,39 @@ static void rfcomm_dev_modem_status(struct rfcomm_dlc =
*dlc, u8 v24_sig);
>
>  /* ---- Device functions ---- */
>
> +/* Detach the tty device from the hci_conn device it was reparented unde=
r.
> + *
> + * hci_conn_del_sysfs() moves the rfcomm tty children of a connection th=
at
> + * goes away to no parent, under hdev->lock, and rfcomm_reparent_device(=
)
> + * moves the tty under a connection with the same lock held. Any other m=
ove,
> + * and the unregistration of the tty device, must be serialized with tho=
se:
> + * device_del() reads dev->parent once and later unlinks the device from=
 that
> + * parent's klist, so a concurrent device_move() makes it unlink a node =
that
> + * is no longer on any list.
> + */
> +static void rfcomm_dev_unparent(struct rfcomm_dev *dev)
> +{
> +       struct device *tty_dev =3D READ_ONCE(dev->tty_dev);
> +       struct hci_dev *hdev;
> +
> +       if (!tty_dev)
> +               return;
> +
> +       hdev =3D hci_get_route(&dev->dst, &dev->src, BDADDR_BREDR);
> +       if (hdev) {
> +               hci_dev_lock(hdev);
> +               if (tty_dev->parent)
> +                       device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
> +               hci_dev_unlock(hdev);
> +               hci_dev_put(hdev);
> +       } else if (tty_dev->parent) {
> +               /* The adapter the tty was reparented through is down, so=
 its
> +                * connections are gone and nothing else moves the tty.
> +                */
> +               device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
> +       }
> +}
> +
>  static void rfcomm_dev_destruct(struct tty_port *port)
>  {
>         struct rfcomm_dev *dev =3D container_of(port, struct rfcomm_dev, =
port);
> @@ -89,8 +122,10 @@ static void rfcomm_dev_destruct(struct tty_port *port=
)
>
>         rfcomm_dlc_put(dlc);
>
> -       if (dev->tty_dev)
> +       if (dev->tty_dev) {
> +               rfcomm_dev_unparent(dev);
>                 tty_unregister_device(rfcomm_tty_driver, dev->id);
> +       }
>
>         mutex_lock(&rfcomm_dev_lock);
>         list_del(&dev->list);
> @@ -127,10 +162,8 @@ static bool rfcomm_dev_carrier_raised(struct tty_por=
t *port)
>  static void rfcomm_dev_shutdown(struct tty_port *port)
>  {
>         struct rfcomm_dev *dev =3D container_of(port, struct rfcomm_dev, =
port);
> -       struct device *tty_dev =3D READ_ONCE(dev->tty_dev);
>
> -       if (tty_dev && tty_dev->parent)
> -               device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
> +       rfcomm_dev_unparent(dev);
>
>         /* close the dlc */
>         rfcomm_dlc_close(dev->dlc, 0);
> --
> 2.56.1

Sashiko flagged a couple more problems:

https://sashiko.dev/#/patchset/20261130173508.78016-1-loreferro01%40gmail.c=
om

--=20
Luiz Augusto von Dentz
