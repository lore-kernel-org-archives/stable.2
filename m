Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700656;
	b=TyDA6qeMam3aT0x3FsAX530nOUVk179zp89WG0a17TvNIfs+i/lCmlB5X1UPNN9vbTCU
	 D/gLyD6SWE8+CJAvu0vD7MEnbQvy8E+Ueqm5YjAhXIHzR1tp1gyT/E3FOKVk8H18D3zfd
	 hscxDSnbuSUzCEougw2M15g9O5Zt5EzPovc4xrWbCOA5VyTNsbmPK1xW341tnOCUPKZLb
	 b0E59QmVC3xBudkNN+m+xHqP5NuUz31D5lx7jrHIZC0T+F3Nj1Tsw7S0pXPC8MPphCeb+
	 SJ1vjYHXa5CxRuhtTSriCaO2ApwyjTFgfhXeVu0ebVazFU6A7huxNpD1XkpgMNsaUMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
	b=eTWVDuSGi+C0ckhedVovmCy/gargwWDttF/JFvjA0EtIEMWtCz37hM1H8qrXGsRbL7+F
	 AN1K7kJ496jPNoM8lP0lS3pfMCYkf0/0oFSg1tanHPyDYFgnRHys0D+TAUG1tTviuFUNU
	 hHNZZyiwdpe5Cp0G126/RSj6N8yL//tF9AvcWHZwMAsQYc8XtJrJZVAKJ3hfqG+G49NjH
	 mggn6xgOSrn80jJBQLIP3/pT7OC7m1/L9LM/7Oqk1zvwEgnp0iP9Lo0ErzKEmBp6YAp8z
	 quw5DJ88/sr79pCaBsqdZqdEuynRnnJpwsypmi5lBM4IoBS0AX+f0THhpzeefAkaMpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f7wK14Gq;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D2B606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f7wK14Gq
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so4556588c88.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700654; x=1798305454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
        b=f7wK14GqLb40gj4+kbFNQgbUcpZhkD9LtcklyDEchfU6MhpYqeIfyUNUqZYO/bivvc
         ACW8J2atWIqm/8JT3Q7Z4+W64AAce8mfuoA84DIeBmBbibtJq9Hc20An41lfirg3yAF3
         TGhpPS3drG4sOoFSc4lpzZt/JZQJ9Obzma0pVCjn2fufg/KcHPI0VxB7Ut9PYJuIH2je
         jRWYeOoofYKVybUXzBLE8Dwtd2cJES4j0GFm2Zhl2gfx3bKj66G/FYbhlKxa6XcIRHTR
         HXXhCjlwDdKQQEW0P6sUlFsf8oUr7qSpGJwdVQuD85h7XZO20rZ/85z38qbdIWYtpLkg
         a5Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700654; x=1798305454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
        b=PMa+I3KeDGLfIH0CVxzQ30o/sOfCh0CgY278lnr1zwqii8vRK6YvOGUEnt9qt3S5XU
         scajqNafeeGxOLusTF1cgvgxab0qaqTsnbumlBnBpXXsKfKlkR/W50VxOtXRDokRwIUH
         n+XGVweDsZOC4cYIOs+R6yrhyJrj96lKXFQ1TX8NRxFA2EraA2WEWsyiam7Cz117CuQP
         ZWcTUgyo7J3Z3HpOX3HwKnT06kCIcUVoXlYvbYJm1gMeDFb65xmJyrvC2fyePoeAAPVz
         PFAgGHwgE+aY8DHhXs4IzZQ/297UMDRUGVJUdhmUMg8q0Ji1kwKzy++WXi2gqydWnm+q
         BQDQ==
X-Forwarded-Encrypted: i=1; AL+hErFtPo4/BRRCsyRYZXzp70t9N0xpOPGaFhRLr/pTTZeJawz1H0KiWG08if3wIUyWivRS2AT8mwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/0FthotCos0mNe15cErxsnD7G0G9WswAfE0LhLPr0fkV/5dOr
	PAG6UJafd7XFXjNEn2bLUHJXDjNb42K9pzJrj1ySx4im2zcxb9+OLJ9Rfxl+ag==
X-Gm-Gg: AZFdTZe1O5pkv3JFy3+w/qrZmUIOtXNzw29L/CpEiyCMees4aqgxDCmiDxxHDEKruTx
	UIVuRiFxMmay8MJHUZb4rtF/sKtSKIfCn3vgAGdTXmH5AMr1C82cLNSocQb/YaELTLOdN9rQVFS
	hlfNc8Z5HPVgTbF6HCK4VZCVY+cOmU4YWUNPv0TIa0nfFZi/XpBggykE6mtBr/0VWH0QGBWt6Tm
	tvAfCE+J9JI2nfFXZLxrl2GjOLBezoy76P9rQRbAYjtgFXH9cAlSsGY08OXrTlMod4dz/42+Xph
	SdOmePhIaN3a5SwN3hQVWCudLiIsXIVixumNwyeF5KueHYw5u4O5jCNEeTxRuEXW17WCAi+JsvJ
	d2Sn664XrRdbnEhPMwdRnpGsT9MelKAwqddGf+wTy52SqYMAD6VNIWgMIoYCbeq3fnAsl+2c6+R
	WbrsGyTuhN7XJTu5lft/OIEWrIz9Ao35adD6Zoa/pvMIm3wq1Y8Vdjrdyssh6EBK1qDfvy/Q1ph
	4T13WH+M46+qeiLUo/XRpy+qn9BTLoZ7vyfXO3aAz+4ny4TWil7O8XnneKAniFpyOmERIzK/O7R
	2s7Rkp69GHohYecCQQAgWcoSEYb97NRl55qygEJHkbmAdMhgUiSaead3ZJqpcg==
X-Received: by 2002:a05:701b:4650:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c1506b7f0bmr2215897c88.21.1797700654218;
        Sat, 19 Dec 2026 09:17:34 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm7471928c88.12.2026.12.19.09.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:17:33 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sat, 19 Dec 2026 17:17:11 +0000
Message-ID: <20261219171711.234455-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

usb_driver_claim_interface() can be called on an interface that has not
been registered yet. cdc_ncm does this for the data interface from the
probe of the control interface. In that case it only sets dev->driver
and leaves the bind to the later device_add() of that interface.

device_add() ends in device_initial_probe(), which does nothing at all
when drivers_autoprobe of the bus is 0. device_bind_driver() is then
never called for the claimed interface, which is left half bound: it has
dev->driver set, but it is not on the klist of the driver, and it has
none of the sysfs links of a bound device.

When the device is disconnected, cdc_ncm_unbind() releases the data
interface with usb_driver_release_interface(), which calls
device_release_driver(). That calls klist_remove() for a knode_driver
that was never added, and klist_put() dereferences the NULL n_klist.

Writing drivers_autoprobe needs root, and the window is only the time
between the probe of the control interface and the device_add() of the
data interface, but syzbot found it with a reproducer.

A device that already has a driver was not matched by autoprobing, its
driver was chosen explicitly. Run __device_attach() for it whatever
drivers_autoprobe says. With dev->driver set, __device_attach() only
calls device_bind_driver() and does not probe any other driver, so
devices without a driver still honour drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Reproduced and tested in QEMU (arm64, KASAN, lockdep), next-20261211
    base, dummy_hcd + raw-gadget. The device is a raw-gadget emulation of the
    CDC MBIM device from the syzbot reproducer (same descriptors, bound by
    cdc_mbim, which uses cdc_ncm_bind_common()/cdc_ncm_unbind()). The emulator
    holds its reply to GET_NTB_PARAMETERS for 4 s, i.e. while the host is inside
    cdc_ncm_bind_common() with the data interface claimed but not registered, and
    the test writes 0 to /sys/bus/usb/drivers_autoprobe in that window. The syzbot
    reproducer wins the same race with 4 looping processes; this only makes the
    window deterministic, no kernel code is modified. After the bind, the device
    is disconnected.
    
    1. The bug exists (unpatched kernel):
       - 3 runs out of 3: "KASAN: null-ptr-deref in range [0x58-0x5f]" in
         klist_put(), same call chain as syzbot:
           klist_put <- klist_remove <- device_release_driver_internal <-
           device_release_driver <- usb_driver_release_interface <-
           cdc_ncm_unbind <- cdc_mbim_unbind <- usbnet_disconnect <-
           usb_unbind_interface <- ... <- hub_event
       - state after the bind, before the disconnect:
           1-1:1.0 driver -> cdc_mbim
           1-1:1.1 driver link: NONE   (dev->driver is set, see the oops)
           /sys/bus/usb/drivers/cdc_mbim lists only 1-1:1.0
       - control run, same test but drivers_autoprobe left at 1: no oops, 1-1:1.1
         linked to cdc_mbim, the driver lists 1-1:1.0 and 1-1:1.1.
    
    2. Root cause (confirmed by the state above and the code):
       usb_driver_claim_interface() sets dev->driver of the not yet registered
       data interface and defers the bind to device_add(); device_add() ->
       bus_probe_device() -> device_initial_probe() skips __device_attach() when
       drivers_autoprobe is 0, so device_bind_driver() (klist_add_tail() and the
       sysfs links) never runs, and the unbind later removes a node that was never
       added. The conditional skip was added by b8c5cec23d5c in bus_attach_device().
    
    3. The bug is fixed (patched kernel):
       - 3 runs out of 3: no oops, no KASAN/lockdep/WARNING; 1-1:1.1 is linked to
         cdc_mbim and listed by the driver, even though drivers_autoprobe is 0 when
         its device_add() runs; the disconnect unbinds cleanly.
       - control run (autoprobe left at 1): unchanged and clean.
       - with drivers_autoprobe set to 0 before the device is connected nothing is
         bound and nothing crashes, as before. In that case the generic USB driver
         does not even select a configuration, so this does not exercise the
         interface path, it only shows the plain autoprobe=0 behaviour is the same.
    
    Not covered: other buses (only usb_driver_claim_interface() is known to set
    dev->driver before device_add()), real USB hardware (everything ran on the
    emulated dummy_hcd controller with a software-emulated device).

 drivers/base/dd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..561e34effd626 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1187,7 +1187,7 @@ void device_initial_probe(struct device *dev)
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
+	if (sp->drivers_autoprobe || dev->driver) {
 		ret = __device_attach(dev, true);
 		if (ret == 2)
 			__device_attach(dev, false);
-- 
2.43.0

