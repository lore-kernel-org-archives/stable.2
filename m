Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047682;
	b=v7oFtu91PWUypMpjT6WSUTB85uwgIkYmGlwpFQUqQZjOYM4Iy2qfHvdJSMlxcdATVcfV
	 O78i6WOxDdgAwINpvxsc2EakXe95zgjZZ4ekg64xhAgVxIYuyUI9MJnZaXMEciA8mI1LT
	 T/iiOEFpgzhWr1Nk5zxVXErIqTEMV2cc047IycBSWxR9kO3o0ZYHn9YJNTgMJSYJoulCc
	 IioNAT04g68dcdMYZv574bBys70RNTQAs/pe/m/bbZVT2Cnpk1zjeDVSRP8tNtNQGNJEt
	 en9zQoqh+jLzzzXsVrC9X1AupWjTkVajL2VTqghSYF8fj2tplWjbhm1tqL6M+ov0C1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047682;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LQxAO6dSbk5jbPVGhCMOFHXXW3BZa0ws87aNXXcQGRY=;
	b=v63w/seEmXGRK5BtzoIN4KQdn56vDVf3/bX/u/HiSOXLcgp4RRx27O0DlvOlv0rWxy53
	 WJzemhsFiQjnn3Vz9oyXILb9Ux3crCOXYvFrDRs0tUt7WHpxt92bQWrjij8tHZhbJNPS9
	 XwEfRU91f9irwW4JnOXvQ5kX4BZduMpQ9fsrq5T/JF7l/DrQmbfqsLiNv8kBs5/J3q8+S
	 DD3Ij2Tii04HNvVRQosuCWAUwE5KHJhgvOyXxWgzb+A1n3/25hL2+nUjWKGQzJrutQlIt
	 qr4kYNLCW3PYMRp1rc+PYvW4MckSYiGsH9jmav6QwqL/591VWcUoAszaKYOVg3Vz+wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJA7fopR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCFE606A325;
	Mon, 30 Nov 2026 14:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJA7fopR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796047682;
	b=Ek66jh+8UjXakc9fVC0Fm5h4jLwuJUQTEAEWWeRmLwmRzxOnBUWCu7lGcJ1IJa2fgdxZ
	 pBwOxlBuHutWr/0YtOTpuENNqSXAhjksAGB9QuLqjc5xplyJ2o9i2Tezl8UNeWGhMBZKh
	 STJZeY1Mztp6vMxPExnHthjY0m/kZe4dONWZdUg0u8Z4HktRYGhBwXUoK80P6DATeU15b
	 Rkus9Ka13YMYg1zGJdYLjBZrghWXCP/2Gk9kQ04PnTGoMNgaSc9ANDARLV3BMqdGvKs/q
	 I33tspkDXLazG+5hRpATRkwgz+yikv/gXwxeygRiphqctHJ2PSLkNcpkrD9OpT3PbYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796047682;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LQxAO6dSbk5jbPVGhCMOFHXXW3BZa0ws87aNXXcQGRY=;
	b=mMXKSQkWQse2zhO1c0NfqugDTgAXO/8UdjnGlPf4NxzUCCTeLwLJ/acRKuFaCf2ZhtDC
	 RQQZhW2XAB4WT7Avp7tYfRxe43iVL1T/AFI0I5A+G++ql+nhEeScJa5zgfgSr1G4Wb5R8
	 h4FNjF1l3Q3ITcyu38S0l+1R98mAFMYRqbz9Sllgvavv0UU4OV5QsiPIi+ytpyodf1MBO
	 nHtM0ELwMg1V9x4sxJTftozEo7pCC0YXgu5S8jt+HnfUlc1gRtJ7Q9BRXIgC0OxxSSkX2
	 RDHlSbIDSLfIU1tOXRAC9KG+IKnjdZbC7z3QNxiMBe8TVIAi/xaq3doUrzEgD887G4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B97331F000C1;
	Mon, 30 Nov 2026 14:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047682;
	bh=LQxAO6dSbk5jbPVGhCMOFHXXW3BZa0ws87aNXXcQGRY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lJA7fopRIU81wXJDInyBGodblSyHGMqodEE4/E1nrhEKUj7HAYQ2s0TmWdnoQG/aJ
	 CeGMnnaFss7NABGz8+bwOI0x4yb+1jCt8OG1O4YQIOV2M7qQPy4cm222EVLSMqEyS4
	 IiNHEtUUb8DO43awPnVKerRZaIXC59IL8h1xXgASrPOudPZaOJvfusczt+pJfBPXC1
	 1ZKO8rJu08aqNqV8vbIolUs8d7c1GDkYOmf/I24q8E4KClG1KF+WWCFm+HqWnpTbB7
	 mfil8R9EX+Zdb+pr8i6OQwq5d8JpQ1cBFj7eaeJ0WucZP5iIOSvesGLYBqsPEHyg0n
	 T5aYSTLtXNVsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AB694E8BC;
	Mon, 30 Nov 2026 14:07:58 +0000 (UTC)
From: =?utf-8?q?Yannick_Vo=C3=9Fen_via_B4_Relay?= <devnull+Y.Vossen.beckhoff.com@kernel.org>
Date: Mon, 30 Nov 2026 15:07:48 +0100
Subject: [PATCH] i2c: piix4: Reset AMD FCH SMBus controller when HOST_BUSY
 is stuck
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-piix4-fch-reset-v1-1-b19497ed5514@beckhoff.com>
X-B4-Tracking: v=1; b=H4sIADODDWsC/yXMMQqDQBBG4avI1BnY3ahIrhJS6PgbJ4XKjgZBv
 Lurll/x3kaGqDB6ZRtF/NV0HBL8IyPp6+EL1jaZggul90/Hk+qacyc9RxhmLhvJXYXCS6gpVVN
 Ep+t1fH9u29L8IPO5oX0/ALqPSRRzAAAA
X-Change-ID: 20261130-piix4-fch-reset-6bc408e51c2a
To: Jean Delvare <jdelvare@suse.com>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
 Mario Limonciello <superm1@kernel.org>, stable@vger.kernel.org, 
 =?utf-8?q?Yannick_Vo=C3=9Fen?= <Y.Vossen@beckhoff.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796047677; l=5038;
 i=Y.Vossen@beckhoff.com; s=20261130; h=from:subject:message-id;
 bh=cgskQWKouhMx+4mGTx3HqW6AVgIKP52r3Ycb86JeewQ=;
 b=smbT4+hY9p4J6iK5TeE40w0MI6AGP2Lo7hBF5BqWezR6LHKZBdF13XjHsg2DZgWoeNjfF24+N
 f4O6Yn/QoK5AXBBwgatvhc74yLMwlUA1K1t/mf9u7WDJFtP/vc+ONZF
X-Developer-Key: i=Y.Vossen@beckhoff.com; a=ed25519;
 pk=qE5YaSoYGWOdoC4hSfo47yB8LFdvfHi58cFb99t/i6s=
X-Endpoint-Received: by B4 Relay for Y.Vossen@beckhoff.com/20261130 with
 auth_id=1693
X-Original-From: =?utf-8?q?Yannick_Vo=C3=9Fen?= <Y.Vossen@beckhoff.com>
Reply-To: Y.Vossen@beckhoff.com
Content-Transfer-Encoding: 8bit

From: Yannick Voßen <Y.Vossen@beckhoff.com>

On AMD KERNCZ FCH SMBus controllers, HOST_BUSY can remain set after a
transaction collided with another bus master. Clearing the status
register does not recover the controller, so all following
transactions fail with -EBUSY until the next reboot.

The FCH host control register provides a controller reset in bit 7.
Use it when a transaction failed and HOST_BUSY is still set, while the
SMBus semaphore is held and the port is still selected. Restrict this
to the KERNCZ main SMBus controller, since bit 7 is reserved on PIIX4
and has a different meaning on the ASF controller. The reset is only
issued in this error case and holds the semaphore for at most 10 ms.

Tested on a Beckhoff CX20x3 (AMD Ryzen Embedded V1202B, FCH SMBus
[1022:790b] rev 0x61) with a second SMBus master on the same bus that
sends a transaction every few milliseconds. Without this patch, the
first collision (presumably arbitration loss) leaves HOST_BUSY set and
the bus unusable until reboot. With this patch the controller is
reset and subsequent transactions succeed.

Cc: stable@vger.kernel.org
Signed-off-by: Yannick Voßen <Y.Vossen@beckhoff.com>
---
On boards with an additional SMBus master on the same bus, the AMD FCH
host controller can end up with HOST_BUSY stuck after a collision. The
hang is sporadic: it may not show up for hours, or it may happen within
minutes. Once it does, the bus stays unusable until reboot, so Cc
stable for boards that already ship with such a setup.

There is no Fixes: tag, as the driver never had a recovery path for
this condition.

It would be great if someone at AMD could confirm that bit 7 is a
full controller reset on KERNCZ FCH and whether it affects any other
SMBus/ASF state.
---
 drivers/i2c/busses/i2c-piix4.c | 47 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/i2c/busses/i2c-piix4.c b/drivers/i2c/busses/i2c-piix4.c
index 7b6a4e201be4..f32f5ba8df22 100644
--- a/drivers/i2c/busses/i2c-piix4.c
+++ b/drivers/i2c/busses/i2c-piix4.c
@@ -34,6 +34,7 @@
 #include <linux/dmi.h>
 #include <linux/acpi.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/platform_data/x86/amd-fch.h>
 
 #include "i2c-piix4.h"
@@ -153,6 +154,7 @@ struct i2c_piix4_adapdata {
 	/* SB800 */
 	bool sb800_main;
 	bool notify_imc;
+	bool fch_reset;
 	u8 port;		/* Port number, shifted */
 	struct sb800_mmio_cfg mmio_cfg;
 };
@@ -769,6 +771,43 @@ int piix4_sb800_port_sel(u8 port, struct sb800_mmio_cfg *mmio_cfg)
 }
 EXPORT_SYMBOL_NS_GPL(piix4_sb800_port_sel, "PIIX4_SMBUS");
 
+/*
+ * HOST_BUSY can get stuck on AMD FCH SMBus controllers, e.g. after a
+ * collision with another bus master. Clearing the status register does
+ * not recover from this, only a controller reset does.
+ */
+static void piix4_fch_reset(struct i2c_adapter *adap,
+			    unsigned short piix4_smba)
+{
+	int ret;
+	u8 sts;
+
+	dev_warn_ratelimited(&adap->dev,
+			     "SMBus host stuck busy, resetting controller\n");
+
+	/*
+	 * Bit 7 resets the controller. This is only valid on the AMD FCH main
+	 * SMBus controller: the bit is reserved on PIIX4 and means DataEn on
+	 * the AMD ASF controller.
+	 */
+	outb_p(0x80, SMBHSTCNT);
+
+	/*
+	 * The reset does not generate bus traffic and is expected to complete
+	 * within microseconds, no value is documented. 10 ms is a generous
+	 * upper bound that keeps the time the SMBus semaphore is held short.
+	 */
+	ret = read_poll_timeout(inb_p, sts, !(sts & 0x01),
+				100, 10 * USEC_PER_MSEC, false, SMBHSTSTS);
+	outb_p(0, SMBHSTCNT);
+	outb_p(inb_p(SMBHSTSTS), SMBHSTSTS);
+
+	if (ret)
+		dev_err_ratelimited(&adap->dev,
+				    "SMBus controller reset failed (%02x)\n",
+				    inb_p(SMBHSTSTS));
+}
+
 /*
  * Handles access to multiple SMBus ports on the SB800.
  * The port is selected by bits 2:1 of the smb_en register (0x2c).
@@ -850,6 +889,11 @@ static s32 piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
 	retval = piix4_access(adap, addr, flags, read_write,
 			      command, size, data);
 
+	/* Recover while we still own the semaphore and the port is selected */
+	if (retval && adapdata->fch_reset &&
+	    (inb_p(SMBHSTSTS) & 0x01))
+		piix4_fch_reset(adap, piix4_smba);
+
 	piix4_sb800_port_sel(prev_port, &adapdata->mmio_cfg);
 
 	/* Release the semaphore */
@@ -942,6 +986,9 @@ static int piix4_add_adapter(struct pci_dev *dev, unsigned short smba,
 	adapdata->sb800_main = sb800_main;
 	adapdata->port = port << piix4_port_shift_sb800;
 	adapdata->notify_imc = notify_imc;
+	adapdata->fch_reset = sb800_main &&
+			      dev->vendor == PCI_VENDOR_ID_AMD &&
+			      dev->device == PCI_DEVICE_ID_AMD_KERNCZ_SMBUS;
 
 	/* set up the sysfs linkage to our parent device */
 	adap->dev.parent = &dev->dev;

---
base-commit: 04e9bf1648f846976b543e91c1838a712433772a
change-id: 20261130-piix4-fch-reset-6bc408e51c2a

Best regards,
--  
Yannick Voßen <Y.Vossen@beckhoff.com>


