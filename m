Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231924;
	b=Q/JDXAoFaCZdtyuFoAdKjsIuKbg+cnck//KWPGNEvpIN08E9ScgD3YCCGDdT8v+QxEQP
	 6RzxqumIC1C1jwcYo0WwjoVkSm+OmeIAGG6w959XMFfJHZhV6IFIPbcsM/ajklGZY0IQJ
	 LPU23hfaNaX6Y3vBBXbwTRglLtaa5QOhuTbeTrzXEkk+jLWERZgejFzgOHnTzNRqfIHOL
	 Y3YFT0y0WFf8e1zYdc4ONkRvCUTDAi9SRuXHcLmf86ff603EO8q/z8t7CswhvjCG0pw1O
	 ys7V7T9cLW3HC+YhlCkK5ceN40O32HBCq2aemyoNJl4rWMQQ/nMLESHTkMD2sbNfoAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HL8EyEnO2KV2y9Jgb2MwJoccobhOjQwxD7QA7WjWUlE=;
	b=vGJEJrI3fxsVx4sqxRmum3gtegOPR049Sm7mZDJbc82UemUCup5/sm4IAEtL2t38f9Lo
	 fCgk0v3ztRlB03XYy2cPokw3xoc3v65XpnsFV0B33vWDKjUzto8f+H5sB4hGIiVj4TN4e
	 okkTmRrX1KfSaTiR8wLLz1jvrm6S924uGnAzZwHev2EUgfXA3wIm0YXrh1hHOT2fxR1YS
	 KQQzZce72/DbLzpugwgG0wIJdZvvR6NPi2ZmXH+kuw54YLcBKXA8hJVIDlt4ljX/Izdwx
	 6C9RT2+mUzCd8X15Jsv6dpVJu0wR8UlE/nhtP3oy+QYCJTJ4l+pUfShiAkRdo/mrUsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZESWB8h;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91377606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91377606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZESWB8h
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso2072928a12.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231923; x=1798836723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HL8EyEnO2KV2y9Jgb2MwJoccobhOjQwxD7QA7WjWUlE=;
        b=ZZESWB8hCCzbnuiJhTuztJyf8cCaBK4DEwPU4iR/81OtK+boDsyTZ4OWQRU3bokg02
         2po+X+0B2Y+ddqQ6r4vxLwZOJENdBQquKVxSzRnuDEYCCRO5yXdXaAzFp92KBxL6r3Hh
         KY+vtZQIYRRm66TbqtbEHR2BVM9vZYFv/RtRJ/BDHkEti+pjLLvNvTiyoz+FxJpP6TjH
         LwTr3bwnispIEPoChSyMhxNM1nCP/IzWZcpRe6NDDfrmBFnydYyLfWXW13EdQ6G0qwFz
         HwuyJABZthvsY28kt5tNfUwkUYBiHZZMzvQRnqbemGNsCnksq8zDPq7JUx3DzXtNB9FM
         1AmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231923; x=1798836723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HL8EyEnO2KV2y9Jgb2MwJoccobhOjQwxD7QA7WjWUlE=;
        b=eGknBwU3lmXYUGHuCviCJjQQbj9rsiqLJBikzY1h/1StWcbBeY7sGIZFDrz/PjBeEz
         F1/n5cPGyapt4U+18DQ1hiGbroxnch1Wn43APpW0silmrHQG0Wofj0xPXKT7TNoXvbE2
         MJef5zJJPSy60PNgdW89GtOA4iqfMtMPGVU5RIGuvuRaOy2TA3DpeOWddwTFaHTsfWjU
         oaZH6ZgjtWJQYbcjRLxHyK6fVMlRDZTATft+1le7sejfWD+Y+d85veuuqN1H9bX0XgbA
         9PeWrqmG3cNL2QAUL8TtEzc+ueckWZy54+TvmQC7R3Y6LRq0sPe8XtMV5ksWN+0IrDb1
         EE1Q==
X-Forwarded-Encrypted: i=1; AL+hErEfJv614z+akaUM5AYBLErMpeT3xHh0e3jI0y5tA8b5wSRZiqFyODu9c42eYqVY0SIIXUTBcUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+KADGdDwQA3KPxPDqZlu/zw0u3dZAFeMql+aoX1yqKZYoihSm
	UUYmW/PGsQ/92wK0nCYZMoKoATOPnp39MJVzM9Pm5XJ0Wug/ZaVlFG/uLnWXl/0V+uG9
X-Gm-Gg: AZFdTZeXKdAzta78A65UNSXmEBS4MGldgANRRW4sh13/RdC/ZA/kmJr6kl9Uhlek/C8
	gGXdYIFIfpBY/vgCT38cEXn8F4PXQlb2y55iScK3OsE4YkGjpAwsCeMpvWUZ5umssDmfMZkaDaP
	XDh1pX4/Uifu42aBj9vJOpQ91MVK0wJYqU/eDIHj3PzxKIgFXwAtcjo5jn0bG44GZym1cUOsdZ/
	ull7ZEKD0759xlaugU6XYAxLynqownMNGyoUO4eqBxirVJU5MH8v+Gx4axjD0BWYVL+Do61719s
	7iSFcU0SzpIdKgGy3Yx7Y8b+A69z+00Gui7mdMdNPnItKKCiPq9yETp5stpwXqw7zNx98tIkV8M
	n21JTR9a3fWMxgd3iMdvzlZOrgCSy/c5agkOZdFxXvrouG1YNVbuV7W/RdaH/czKksnzu4o2yhL
	V5JVrnos7s/4rA5ODmvASlee+cWTmiVASvdFeW8lcMv258YsLms9D6TJ1+tNlHZN0Cj1xi5iJzL
	k4nplK4qMwovTgeqHIAlVnU0X4/ar7gQ+EmTFtYBfk8kmenwFVWzeRfBIuGFik4+4oay2fxu6Ui
	VzjntrgZDftFc6Xc90dq4wC5y/l0MqvsLHqH08wU3Mxn3Uk=
X-Received: by 2002:a05:6a20:7f95:b0:3fa:b8d1:8a67 with SMTP id adf61e73a8af0-430dd032af6mr9320370637.7.1798231922642;
        Fri, 25 Dec 2026 12:52:02 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm654822a12.13.2026.12.25.12.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:52:02 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 22:51:59 +0200
Message-ID: <1798231919.3157-2-zeroxjacks@gmail.com>
In-Reply-To: <1798228673.3800-2-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com> <1798223150.9685-1-zeroxjacks@gmail.com> <1798228673.3800-2-zeroxjacks@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usbg_drop_tpg() frees the usbg_tpg, but configfs drops a tpg without going
through fabric_enable_tpg(), so a gadget that is still bound keeps the
object in fu->tpg and dereferences it in usbg_bot_setup(),
bot_submit_command(), usbg_submit_command() and usbg_submit_cmd() after it
is gone.

Detach first, when the tpg is still connected.

Dropping a tpg that is enabled therefore unbinds the whole composite
gadget, every function in it and not only f_tcm, exactly as writing 0 to
the tpg's enable attribute does today; composite has no per-function
detach.  A tpg that is not enabled is untouched.

The flag is read with READ_ONCE() because usbg_enable_tpg() writes it
outside dep_lock.  A concurrent store cannot be in flight, since
configfs_rmdir() holds frag->frag_sem for write while the enable store
takes it for read, so the read is not racy.

The check is load bearing on the legacy g_target path.  There the
unregister callback is usb_composite_unregister() (tcm_usb_gadget.c:135),
not f_tcm's own, so it reaches usb_gadget_unregister_driver() and
driver_unregister() with no "already unbound" test: unregister_gadget()
returns -ENODEV once udc_name is clear (configfs.c:256), but
driver_unregister() only rejects a driver that never registered, by testing
drv->p (drivers/base/driver.c:197), and drv->p still points at the freed
driver_private after the first unregister (bus_remove_driver(),
drivers/base/bus.c:889, driver_release() at :134).  Detaching
unconditionally would unregister that driver a second time and use the
freed structure.

The detach takes opts->dep_lock and then gi->lock inside
tcm_unregister_callback(), while the bind path holds gi->lock across
usb_gadget_register_driver() and takes dep_lock in tcm_bind().  That order
is already there for the enable=0 path; this patch adds rmdir as one more
caller of the same sequence, under configfs locks that
config_usb_cfg_unlink() already takes above gi->lock, so it introduces no
new order.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>

---
v4:
 - Detach only when the gadget is still connected, with READ_ONCE() on the
   flag.  An unconditional detach double-unregisters the legacy g_target
   driver, whose callback is usb_composite_unregister() and has no
   already-unbound guard: driver_unregister() then walks a freed
   driver_private.
 - Say why the read is safe: configfs_rmdir() excludes enable stores on the
   same fragment.

v3:
 - Say plainly that dropping an enabled tpg unbinds the whole composite
   gadget, all functions and not only f_tcm, exactly as enable=0 does, and
   that a tpg which was never enabled is untouched.
 - Note the dep_lock/gi->lock order and why rmdir does not add to it.

v2:
 - Move the forward declaration of usbg_detach() up to the drop path that
   needs it and delete the now-redundant one, rather than adding a second.

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af2841..692992c 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1748,6 +1748,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 }
 
 static int tcm_usbg_drop_nexus(struct usbg_tpg *);
+static void usbg_detach(struct usbg_tpg *);
 
 static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 {
@@ -1756,6 +1757,24 @@ static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 	unsigned i;
 	struct f_tcm_opts *opts;
 
+	/*
+	 * A tpg can be dropped while the gadget is still bound: rmdir never
+	 * goes through fabric_enable_tpg(), so nothing else detaches first and
+	 * the command paths keep dereferencing fu->tpg after this function
+	 * frees it.  Detaching unbinds the whole composite gadget, not just
+	 * this function.
+	 *
+	 * The flag is read with READ_ONCE() because usbg_enable_tpg() writes it
+	 * outside dep_lock; a store cannot be in flight here, since
+	 * configfs_rmdir() holds frag->frag_sem for write while the enable
+	 * store takes it for read.  The check matters on the legacy g_target
+	 * path, whose unregister callback is usb_composite_unregister(): unlike
+	 * unregister_gadget() it has no already-unbound guard, and a second
+	 * driver_unregister() uses a freed driver_private.
+	 */
+	if (READ_ONCE(tpg->gadget_connect))
+		usbg_detach(tpg);
+
 	tcm_usbg_drop_nexus(tpg);
 	core_tpg_deregister(se_tpg);
 	destroy_workqueue(tpg->workqueue);
@@ -1826,7 +1845,6 @@ static struct configfs_attribute *usbg_wwn_attrs[] = {
 };
 
 static int usbg_attach(struct usbg_tpg *);
-static void usbg_detach(struct usbg_tpg *);
 
 static int usbg_enable_tpg(struct se_portal_group *se_tpg, bool enable)
 {

