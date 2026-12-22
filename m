Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922622;
	b=Hoc3Rphrc5YhNufLUYgJ70k6RJWVIvU2nwfzANn6z0diKyvjb/EV9WvKlvmu7IdxlFSg
	 dYX10NDMsFlB29A0bigqzc8jQC2eWU3yojXYD7h8QRQFFo4O46ZoJjayibuhcZfigWUAk
	 HbJEXUH7co3eyIBW5JIEg5QpWb7sLwzrt6k5raOqMw+984gvoMLPYDQD0qZQzhKZ3BHC8
	 aA1snZyhhUl2ml3MlDGuc4BwfprA28oWKly8CcSIG/xgsRJAmbszrpYTyiDAL+YcxH34X
	 vnDE0tykKKQzboTKwUSe0kEF4iwVj6mQYCcQrGDgmPazU84rPrmvYFikNVySYINSHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922622;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WrNDQ/0RbxlPArEcMovnGWUX0jZo/K50P7aTxMgILlI=;
	b=zUJt82fqpp4kwLuYLJUBaS5N8QRZhrr7njB1+G0bgU/+nSCPMw9f1yrmxXRcxWvckGf4
	 FtojokKrl0PO2XDb0uAf673VBVutAzw3jZ0BJ7u7/vg91O8PmxicyG64GLrwlvGnUUggd
	 OPCvxCNk/nCJpgBHp/udWdm40BvHF5SP2eQS5ggK0FYVF1L8b4zoTu0JXrTzJBUuLr23e
	 ZOKybciBE+IG2JMR2sK7CU2Ah4HBtqnPjWygW0MXlCCHVCAtt0fp/jNawI5KRuS8k5Nse
	 kkTmVWgLfK6iMVB3fcRbpbFaLh6QS1RF9xzWeHZvrmCSTANdtkZP0leMEurZd9JHKHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="rryt3di/";
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1109E606A31A;
	Tue, 22 Dec 2026 06:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1109E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rryt3di/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797922612; bh=WrNDQ/0RbxlPArEcMovnGWUX0jZo/K50P7aTxMgILlI=;
	h=From:To:Cc:Subject:Date;
	b=rryt3di/SF3igQdlQ7zJLTrMNMC2WMxx43lfvtY9oX4jxMxsDPoKqtURZcp6wYZTT
	 17iV4U25NN4acCaNdOpnl/h+D0u5F8oOy08ycS6uTXVdW4xzgzNYns7+r7ql9j6Kwj
	 cgvBLn3GL5nwwFxK7CY3q3BLfx6f4m0aVmHA1pdg=
Received: from tom-RLEFG-XX.. ([219.143.23.94])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id E31B06B2; Tue, 22 Dec 2026 14:56:49 +0800
X-QQ-mid: xmsmtpt1797922609te3d4hhag
Message-ID: <tencent_AC1AB2DD6441651A3BCC3FE70422381A4608@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJL/PxbpW93z1qd+UadhSQ6dxJ7gqJKv0g0YOUt+c203IEcA9QE5
	 MnxaT65o+y4KUYvwm/vDUvxhupEfyo9LpSCdpYMtebK7wqjye9v5MWxmzN5XoSVccJUVFle50XTC
	 Xtt7IR9tT48GG7Az3K1bi/E5TXVDSEolQ4mfICL2ReV1BQKCsrItrdMlQp4D842UT8R5njbLYYzt
	 K0fR2ugN9ekEjZBfWifLIBtAVU5bwrFgUT1oB17twalWFGL+zbl0HBKu2sng01Fk3qPxICddLW0Z
	 5RRdHGANDmhkj/FrXWHfMvFUvoJE9Dxv1JrdMz4sJK1umiucXTj9/vwOixP5/m3zXISopnL1Wjc4
	 2lQyqg6XIB5+LQlsFpdqMaFUsTB6gMFRtCXRXJStWUyqZmz2YT1RjxJe/6W5PI/h22513cpzx5NY
	 Mm8knfkdfPqoPPtMVW0vM+8IO/BxsmzkwRg80ZM45akIYcPfe3W/OIM7zpcvuM/1y+xoo2UxAdHb
	 b9wRgezCQXa432M+mxFUNtpfC2eVyQjfrAD9T14wQ4GbP2E55z+nY4QBCAB7htGv/Y+ULmH/ej9N
	 JSblBiWvHz0eZBKkGIpeL/TnOxziF9W9zYDKZpkbZHXc8Pa1OgH0ioQlHOyyLeeT6SF8PZHxkvZC
	 gieeiEJZKxjdEm4gsFq7JgUWvyuKFfK5asvgLBxY3MZOK/iWP+stRu4OSY1GfHxxN+O0jhdSBqp0
	 y5KnR2BCUrYRZyy/iuIrt/zEYr9cMhs6XDQdUZwGhWtHCq4H7EyUC4xHAJNpTS+n4ECQ5ZcYP4xe
	 z1Hh9iX5T2v3PVbgpG2oN5ozea6prETVWyYZ/0QbidLZOPgDq/Z2EY2c2EI2hAPGLeBMIXn7uLAX
	 BmaRJW650kkJ7MN8ThnNX13XHxBIzYUZCIgUpdThQRV437DJHRYjuuOsByfneDSDm4hiGj0mnEoz
	 qeWjISHB8CHmAxhkCV4PnuzO/3DGWAZk6anBN0WGS1SK4uW551BhCZuXDKskpb38rfS4t5JBF6eE
	 m4OWBnSkBbSzaKHgB00HlgHEgQ8Ad94KHD7ZIvD0LOgtYxzeL9QPz+onl2M2JDISPind1hlofzWo
	 y7JE3to2f/kQQCB69p649LtDWT6gFavORHFtFi2josuSMern4jLcuFUlkXprVwC66REFAji6QlXh
	 h5+rJzK0eGaEUJeIrsqrXChygW
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Dave Tian <3474749622@qq.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Tian <3474749622@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: us144mkii: Verify interface 0 driver on probe
Date: Tue, 22 Dec 2026 14:56:36 +0800
X-OQ-MSGID: <20261222065636.217132-1-3474749622@qq.com>
X-Mailer: git-send-email 2.34.1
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

In tascam_probe(), when probing interface 1, the driver looks up
interface 0 via usb_ifnum_to_if() and fetches its private data with
usb_get_intfdata(intf_zero) without verifying that interface 0 is
actually bound to tascam_alsa_driver.

If interface 0 was bound to another driver (for example, snd-usb-audio
with a struct snd_usb_audio * as intfdata), tascam_probe() treats that
pointer as struct tascam_card * and writes tascam->iface1 = intf,
corrupting chip->card (at the same offset in struct snd_usb_audio) with
a struct usb_interface pointer. On disconnect, usb_audio_disconnect()
passes this corrupted pointer to snd_card_disconnect(), triggering a
spinlock bad magic error and a KASAN slab-out-of-bounds read:

  BUG: spinlock bad magic on CPU#2, kworker/2:1/28689
  BUG: KASAN: slab-out-of-bounds in spin_bug+0x17d/0x1d0
  Read of size 4 at addr ffff8880167e1920 by task kworker/2:1/28689
  Call Trace:
   spin_bug+0x17d/0x1d0
   do_raw_spin_lock+0x1f7/0x270
   snd_card_disconnect.part.0+0x24/0x540
   usb_audio_disconnect+0x1e3/0x2a0
   usb_unbind_interface+0x197/0x860

Fix this by verifying that intf_zero->dev.driver matches
&tascam_alsa_driver.driver and that its intfdata is non-NULL before
storing it on interface 1.

Fixes: dee1bcf28a3d ("ALSA: usb-audio: Add initial driver for TASCAM US-144MKII")
Cc: stable@vger.kernel.org
Signed-off-by: Dave Tian <3474749622@qq.com>
---
 sound/usb/usx2y/us144mkii.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

This issue was found via Intel PT coverage-guided Syzkaller fuzzing.
The fix and this changelog were drafted with an AI coding assistant; I
reviewed the analysis and code change before sending. Compile-tested
only (sound/usb/usx2y/us144mkii.o).

diff --git a/sound/usb/usx2y/us144mkii.c b/sound/usb/usx2y/us144mkii.c
index 58ef23146..36f94bdc3 100644
--- a/sound/usb/usx2y/us144mkii.c
+++ b/sound/usb/usx2y/us144mkii.c
@@ -29,6 +29,8 @@ static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;
 static bool enable[SNDRV_CARDS] = { 1, [1 ...(SNDRV_CARDS - 1)] = 0 };
 static int dev_idx;
 
+static struct usb_driver tascam_alsa_driver;
+
 static int tascam_probe(struct usb_interface *intf,
 			const struct usb_device_id *usb_id);
 static void tascam_disconnect(struct usb_interface *intf);
@@ -422,13 +424,14 @@ static int tascam_probe(struct usb_interface *intf,
 	if (intf->cur_altsetting->desc.bInterfaceNumber == 1) {
 		struct usb_interface *intf_zero = usb_ifnum_to_if(dev, 0);
 
-		if (!intf_zero)
+		if (!intf_zero ||
+		    intf_zero->dev.driver != &tascam_alsa_driver.driver)
 			return -ENODEV;
 		tascam = usb_get_intfdata(intf_zero);
-		if (tascam) {
-			usb_set_intfdata(intf, tascam);
-			tascam->iface1 = intf;
-		}
+		if (!tascam)
+			return -ENODEV;
+		usb_set_intfdata(intf, tascam);
+		tascam->iface1 = intf;
 		return 0; /* Let the core handle this interface */
 	}
 
-- 
2.34.1

