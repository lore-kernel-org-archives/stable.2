Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141632;
	b=k7n3OFL18dgYeM+61HFkiVNgtwqZDI8B8MAzIgpROrSmdJSXH+EMAR7dVZ9ckXDqYplr
	 okQeujIbhB2xIyRxETPSa0BYL7qTGgGeKC0d3O26oFGE7cvxNaf0HfcswLYwo3NcVBqSy
	 mb6r4YES5zNMauqxISMptETuU/D2lWjHsfOlbzaf9h6I2iSufVGs9Qk+ClgNbPcQfnC7w
	 O3fSiNIBYecLYFteawdNLqMu0xblPM38waJnmy0MRXh3LmNVeN0e7ZiWqUTJUXmPbah3U
	 VJd4rXgU+duVcj9aNRH6PxvoYS0RHPGVLu9Rk9dkcKo48GKjsix69I1y7KjK5ZwsqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141632;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=Zpuq5/jPvb43aA14glUNMUgyMo7r4Fo+myqZkzaCicw=;
	b=Da0O2hdHP8TH/btYkigywnLzV0bxPtRSyFtOWkhVnKFfa0X9y7Ymoh75s1Dxh72xYCnr
	 ITttQPggFrJp9FI7kK10fU9madPq/9vwWOKLuF9FwOJ56HNUJrSkToGwPurD+85GcMZf4
	 CmWOURTHSLKVND70q+MGk7M/RTPy5Fe0UILgkKI61yPvL+eZSpIQR3P2FdwrZikUNIhB/
	 IDqaxwAAzOUbBKwSIQr3bOG5CPy08DhN6TiIumwLmfy8k5ydyCzm4hYCa3L/CkbbEN7/S
	 Czfwjun687hnXKyPZrpXwRZ1mPnkuafBbjzadLzvUOwjBzAJrQIu9nO/rTUDsXhPIdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=s4i4n0n0;
	arc=none smtp.remote-ip=212.227.126.131
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2267C606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2267C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=s4i4n0n0
DKIM2-Signature:  i=1; m=1; t=1796141629;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:HmIY0AcpgNSj+3C7BG9PnsGKDUyJ
   LAut4jMK+J4dFiTY5H+ETYugwn6mqx7h/x5R4G0Q1drzllSqMfuqi53JgESt7T8ZzNzYfgTykWv
   E7DtC9O8SUuHfWHhTTizG/9n5SPLsdCXaG7VLOnxv8Di+BM/lP+B68zGOBVx6L+wNd91BO+bBtw
   5Cwe3N1iLvKZPwGIwh7OqkYmetQIJb0GNw6LmjWztWd5z9JP+tqluZMHWBGzB8y3kM5iRm5k5xl
   /McqS71SUAF9b3ahVYs1McWW1jT+lXp188wyFsXFT9fjUXNeUauqnIrWQzPNaKR9qSIIOVdrwG3
   ZgUlsm6vt7eSTQ==;
Message-Instance:  m=1;
 h=sha256:
   1Hdcuv2HUt9jt7/FFM0C88LkoX+R3BQBLLsKIligCAY=:
   G6RdjbGvSwmBuHS82KZ2+ZxtFVzcZ7T6vBQJm7Deyc4=,
  sha512:
   UjoB5B3YaQZpUg9lhhoF44hUJUM3VkpgoPvhGHcQU46G2HQVNNH8LL+732MHtD79J+J6L4CkdZKtCalxUF/irw==:
   U30EEIuzso03WzWQiLsewMlvCdWWNHc6k3uGoLmzXFo7/AFDwxKYfMsT9v0hneCHzLSDOzg9GDPExTBQUl9fIA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1796141612; x=1796746412; i=linux-dev@morknet.de;
	bh=Zpuq5/jPvb43aA14glUNMUgyMo7r4Fo+myqZkzaCicw=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=s4i4n0n0pl2DKV6S2XAcZB6LQ2jP7dqJBh1jD2eKHgAe9hC7kcJVOZ0d/jtq+qbA
	 VMD0YRo//RV34HwfxZVW6KkRNqZsBq9r/Q2y4fTUsU7l0vI1HuRQG42hvAU2v4qXh
	 oRDP3OzvmfMo+3i69X5YHXhRA0x30GG9NucZE06s/WRvZUQ7xxMkAQoYsTvQRRp6r
	 z0py6IxSEVZUPR5fgRDlJbj4T5mUcVN59oT6xRDN7Tln3G1T+/zXZus9hHL95vsZg
	 ReOhycCrZ3DYgfuNLD4sXKNRM737fBtIQmrv8p0KeNeTvDHK9f4li98e3zRXF5tnz
	 AnemVLJPaVrYvi8xQg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1Myb09-1yQOBN2TIT-00rDjG; Tue, 01
 Dec 2026 17:13:32 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B1GDV9T3572556
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 1 Dec 2026 17:13:31 +0100
Received: from sagittarius.morknet.de (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTP id 6B1GDVfA1165360;
	Tue, 1 Dec 2026 17:13:31 +0100
From: "Steffen A. Mork" <linux-dev@morknet.de>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        "Steffen A. Mork" <linux-dev@morknet.de>
Subject: [PATCH] input: amikbd: fix scancode to key code conversion
Date: Tue,  1 Dec 2026 17:12:32 +0100
Message-ID: <20261201161232.1165283-1-linux-dev@morknet.de>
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
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.4 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:7o3+VHcKW/E7+HJBw4SUnWJjdgD+FI6QaZr6SuKNt1ddJIgpXTa
 8QT5Zy02dXkJBC3aN6Hb2j7ACzXs6I83PfA2TDeozOswTE2N8E1XTsAHDVqdwaAnlswiXIv
 sq0VMMvM2N57HMvtkPdC4kjw8Ridfo0D0Ekj1kpNkyXWZpQ3AW/B4Uj5lZ+obqx/21onqEk
 B5dHCeJ+eZeKsbB+OcBHA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:j+BjQmsr550=;/lO70+HvYnMhFNduArdlW6otyjf
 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

Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
input_report_key(). As a result incorrect key codes were transmitted to
libinput and the input event framework, while a remapping was
simultaneously being performed for the VT console via
amikbd_init_console_keymaps().

This patch corrects the transmission of these scancodes by ensuring that
the proper Linux key codes are passed to input_report_key() instead.
Consequently, the remapping for the console is no longer necessary.

The Atari keyboard driver atakbd.c served as a reference for implementing
this fix.

Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
Tested-by: Steffen A. Mork <linux-dev@morknet.de> # FS-UAE virtual Amiga 3=
000
Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>
=2D--
 drivers/input/keyboard/amikbd.c | 42 ++++++++++-----------------------
 1 file changed, 12 insertions(+), 30 deletions(-)

diff --git a/drivers/input/keyboard/amikbd.c b/drivers/input/keyboard/amik=
bd.c
index ecfae0b0b6aa..8cfb49e5362d 100644
=2D-- a/drivers/input/keyboard/amikbd.c
+++ b/drivers/input/keyboard/amikbd.c
@@ -27,7 +27,7 @@ MODULE_DESCRIPTION("Amiga keyboard driver");
 MODULE_LICENSE("GPL");
=20
 #ifdef CONFIG_VT
-static unsigned char amikbd_keycode[0x78] __initdata =3D {
+static unsigned short amikbd_keycode[0x78] =3D {
 	[0]	 =3D KEY_GRAVE,
 	[1]	 =3D KEY_1,
 	[2]	 =3D KEY_2,
@@ -126,28 +126,6 @@ static unsigned char amikbd_keycode[0x78] __initdata =
=3D {
 	[103]	 =3D KEY_RIGHTMETA
 };
=20
-static void __init amikbd_init_console_keymaps(void)
-{
-	/* We can spare 512 bytes on stack for temp_map in init path. */
-	unsigned short temp_map[NR_KEYS];
-	int i, j;
-
-	for (i =3D 0; i < MAX_NR_KEYMAPS; i++) {
-		if (!key_maps[i])
-			continue;
-		memset(temp_map, 0, sizeof(temp_map));
-		for (j =3D 0; j < 0x78; j++) {
-			if (!amikbd_keycode[j])
-				continue;
-			temp_map[j] =3D key_maps[i][amikbd_keycode[j]];
-		}
-		for (j =3D 0; j < NR_KEYS; j++) {
-			if (!temp_map[j])
-				temp_map[j] =3D 0xf200;
-		}
-		memcpy(key_maps[i], temp_map, sizeof(temp_map));
-	}
-}
 #else /* !CONFIG_VT */
 static inline void amikbd_init_console_keymaps(void) {}
 #endif /* !CONFIG_VT */
@@ -177,11 +155,13 @@ static irqreturn_t amikbd_interrupt(int irq, void *d=
ata)
 	scancode >>=3D 1;
=20
 	if (scancode < 0x78) {		/* scancodes < 0x78 are keys */
+		const unsigned short keycode =3D amikbd_keycode[scancode];
+
 		if (scancode =3D=3D 98) {	/* CapsLock is a toggle switch key on Amiga *=
/
-			input_report_key(dev, scancode, 1);
-			input_report_key(dev, scancode, 0);
+			input_report_key(dev, keycode, 1);
+			input_report_key(dev, keycode, 0);
 		} else {
-			input_report_key(dev, scancode, down);
+			input_report_key(dev, keycode, down);
 		}
=20
 		input_sync(dev);
@@ -210,11 +190,13 @@ static int __init amikbd_probe(struct platform_devic=
e *pdev)
 	dev->id.version =3D 0x0100;
=20
 	dev->evbit[0] =3D BIT_MASK(EV_KEY) | BIT_MASK(EV_REP);
+	dev->keycode =3D amikbd_keycode;
+	dev->keycodesize =3D sizeof(amikbd_keycode[0]);
+	dev->keycodemax =3D ARRAY_SIZE(amikbd_keycode);
=20
-	for (i =3D 0; i < 0x78; i++)
-		set_bit(i, dev->keybit);
-
-	amikbd_init_console_keymaps();
+	for (i =3D 0; i < dev->keycodemax; i++)
+		if (amikbd_keycode[i])
+			set_bit(amikbd_keycode[i], dev->keybit);
=20
 	ciaa.cra &=3D ~0x41;	 /* serial data in, turn off TA */
 	err =3D devm_request_irq(&pdev->dev, IRQ_AMIGA_CIAA_SP, amikbd_interrupt=
,
=2D-=20
2.43.0

