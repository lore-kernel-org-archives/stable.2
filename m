Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171875;
	b=maFjh97fR5qpBIaQUezsa+wKIyxkCm2LJrIcoi3036K0XrUCFf9EQ75f6iEoplww4pDz
	 il922jT15g2jTIUbpIcaYWgpcidV4eaSRzgEQUce45g9WMoe/lN9pd8LX3AqPLjb4SW+K
	 /f7EzFimU4fOjTpdJ0WRFdm5gq8oTyEl7Dsk8T+1OL+WTSktntq7UN+HlM2qX3nQShUk3
	 b+5o7gKuZK71jLUlcUgXh/oVJCIjm93l9cJuIRc/FmQ8Da9wYSp8pG1QqyRgxbZD1ORqM
	 Ss2KFvpte5huIh+Xyn64pbzonF+x/oJaU8yObuExroIvItgntNx9wW/sjyG7EvkcgQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171875;
	h=Received:DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=A1eesDm616U4uWGtPzRSzpCBbsrIxKwgSGwDd7r7npQ=;
	b=Rcq/a08hRVDh6vWvAURuyR2wbvDXCyOCrGz8I5WRX/GMXIQZfMMOz4ais4wQRjmHCa+Q
	 ggjuMR+8wGdQrL582koSbZ8T/CearT/vYmdlGRa1lM/HH2os3yAbaFa87C2Ysru6TdNLx
	 MzoDfBXKfB9MAerB1l8hWykg9afZTyET2m9z2OjsFMLzR6EMp3scEcDKTo2B27Sp3aOlH
	 6dKXFbRdbgmcZxB/RipHK6xxhW/rxloX5+tOvxBn2ZT/GKTuRhGqplt80CnEpJnoPUnZm
	 yXZTdUSAJIzVLhJWYl0Vc792pN4oE9ex9W0HLP2AiYXrFL1RM2j8qg9mweStCsNTXQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRqHhw01;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6867606A31A;
	Fri, 25 Dec 2026 04:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRqHhw01
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798171875;
	b=OoGU6Hu05dxqy9I5h85/tgsPWKtqaJlGXl4MMDxvB0Y8L8+me+1c+dsi2YcBDGA2WEqE
	 IbEXIVAa35J8fnmqn+jry4dR9H9TdZMjdPmD0SkHaA3Mv5wkpeloKp6q2wtEioL+i70V3
	 Lg1rSXcu3Arhdy5IKEnbkbd9ePw7bULE5gIAfuDzE7LbGyopj4dhxiSLCSQdJ3FPBxae/
	 vQ8XShghlwqC6cwTfpmH9W0lHCUPOW+q9AuG93BU5GiUHZNmWJpF7FClH4GnBl5IhKPjg
	 G7+wtNbYppsaT+jjdd1HqAKrAAhEnUQMtYpIWazi7juSxHFDyiThuGZIZZfREb9Krrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798171875;
	h=DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=A1eesDm616U4uWGtPzRSzpCBbsrIxKwgSGwDd7r7npQ=;
	b=v7J/CseaUT8A3GnGthe9kjtKkrhxMDLbWNByc16CxP5Q9V/XWJWE4Z2z02IkcX1Xddia
	 INhtoKcn7EoQT+1nFnLEvIreBWCwkxE5Q8CHUdxJ8pG1zagKD9ClgBqocx10YKYBoaUuv
	 K6vi1Z8qY5RHYJdywzXFaOPXVmLR24AS1z/VHPSe1/P5jZcbaUNBtp2Eo8nKjoPIGzHl6
	 +P5xkk/zXF/o2g2ztei7BUoqsnvjK9AhAB/5uWjByJU4WYROl4aWEmDU4t4w1nbJSrAam
	 7fLnUJwJAvvHZBjIBikqi+r5oWW/XrvzxiCwyq6MV/q1UtdrTA8NJ3BGacMOIDwameQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E27D61F000D9;
	Fri, 25 Dec 2026 04:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798171875;
	bh=A1eesDm616U4uWGtPzRSzpCBbsrIxKwgSGwDd7r7npQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LRqHhw01NBIKAyViBD449I+qyMbK/SG8eH8SPPyn6H6pmYBT3wHxGR9DwQpe26EU5
	 vHC27X125HMypAJpnfJKraLQDBikW+XVizXkR07g0ZpxsNcEckUWYmJUGsg0gtxPq0
	 r38WrWKn5dBYuYXs2aE4USbT4WG/DOlO74ZPZ0FVlunUJ8eu1BHGwSshXtMINxJGgd
	 u6e3XrPUz6zdIt1kV/ouJbAA8tYnLsAaYkBrwlYHgZBsn5d2/GeISQKEyv3hfmbRM/
	 pQvhjxMjVwWfp8/LLeI8/uwTPHN9wt1argqT/wNJc4ZK7cbSbSkwMi8F1+1REJhgaM
	 KoZer1727PlAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40826577DC;
	Fri, 25 Dec 2026 04:11:14 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Subject: [PATCH] media: vidtv: fix teardown order and feed_lock lifecycle
 in vidtv_bridge_remove()
Date: Fri, 25 Dec 2026 12:11:13 +0800
To: "Daniel W. S. Almeida" <dwlsalmeida@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org
Message-Id: <20261225041113.392-1-luob87709@gmail.com>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798171873; l=3302;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=HpkGuNMH11MYoERbxfeTAL/vjNSpOTXm3y5vPjhjg0s=;
 b=QySr393SGlngWgpC58ttTiZVucKvYwWnTA8k0oJAPuQg0SEJFIqLSyj4LjaKZTzKG+ipIHgQz
 +Zut4Bg0OBACZx64Jb/2K/v6rETbS2SoWEWRItKEyI3PDiqqk1lM9py
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

vidtv_bridge_remove() destroys dvb->feed_lock, calls
vidtv_stop_streaming() without holding it, and tears down the frontend,
tuner, and demodulator before dvb_dmxdev_release() stops userspace
demux access.

While a demux file descriptor is still open during unbind, closing it
invokes vidtv_stop_feed() and locks the already destroyed feed_lock
(triggering DEBUG_LOCKS_WARN_ON(lock->magic != lock)).  Starting a feed
on the open demux descriptor after the demodulator has been released
restarts the mux worker against the freed dvb->fe[0] and causes a
slab-use-after-free in vidtv_bridge_on_new_pkts_avail().

Release dmx_dev first, stop any remaining stream under dvb->feed_lock,
then tear down the demux, frontends, media device, DVB adapter, and I2C
adapter before destroying dvb->feed_lock.  Also initialize feed_lock
before vidtv_bridge_dvb_init() exposes the demux device in
vidtv_bridge_probe() and destroy it on the error path.

Fixes: f90cf6079bf6 ("media: vidtv: add a bridge driver")
Fixes: 2af02ccd048b ("media: vidtv: fix uaf in vidtv_bridge_on_new_pkts_avail")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 .../media/test-drivers/vidtv/vidtv_bridge.c   | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/media/test-drivers/vidtv/vidtv_bridge.c b/drivers/media/test-drivers/vidtv/vidtv_bridge.c
index 4c98dfb..138995f 100644
--- a/drivers/media/test-drivers/vidtv/vidtv_bridge.c
+++ b/drivers/media/test-drivers/vidtv/vidtv_bridge.c
@@ -577,12 +577,12 @@ static int vidtv_bridge_probe(struct platform_device *pdev)
 	media_device_init(&dvb->mdev);
 #endif
 
+	mutex_init(&dvb->feed_lock);
+
 	ret = vidtv_bridge_dvb_init(dvb);
 	if (ret < 0)
 		goto err_dvb;
 
-	mutex_init(&dvb->feed_lock);
-
 	platform_set_drvdata(pdev, dvb);
 
 #ifdef CONFIG_MEDIA_CONTROLLER_DVB
@@ -602,6 +602,7 @@ err_media_device_register:
 	media_device_cleanup(&dvb->mdev);
 #endif /* CONFIG_MEDIA_CONTROLLER_DVB */
 err_dvb:
+	mutex_destroy(&dvb->feed_lock);
 	kfree(dvb);
 	return ret;
 }
@@ -613,14 +614,14 @@ static void vidtv_bridge_remove(struct platform_device *pdev)
 
 	dvb = platform_get_drvdata(pdev);
 
-#ifdef CONFIG_MEDIA_CONTROLLER_DVB
-	media_device_unregister(&dvb->mdev);
-	media_device_cleanup(&dvb->mdev);
-#endif /* CONFIG_MEDIA_CONTROLLER_DVB */
+	dvb_dmxdev_release(&dvb->dmx_dev);
 
-	mutex_destroy(&dvb->feed_lock);
+	mutex_lock(&dvb->feed_lock);
+	if (dvb->streaming)
+		vidtv_stop_streaming(dvb);
+	mutex_unlock(&dvb->feed_lock);
 
-	vidtv_stop_streaming(dvb);
+	dvb_dmx_release(&dvb->demux);
 
 	for (i = 0; i < NUM_FE; ++i) {
 		dvb_unregister_frontend(dvb->fe[i]);
@@ -629,9 +630,14 @@ static void vidtv_bridge_remove(struct platform_device *pdev)
 		dvb_module_release(dvb->i2c_client_demod[i]);
 	}
 
-	dvb_dmxdev_release(&dvb->dmx_dev);
-	dvb_dmx_release(&dvb->demux);
+#ifdef CONFIG_MEDIA_CONTROLLER_DVB
+	media_device_unregister(&dvb->mdev);
+	media_device_cleanup(&dvb->mdev);
+#endif /* CONFIG_MEDIA_CONTROLLER_DVB */
+
 	dvb_unregister_adapter(&dvb->adapter);
+	i2c_del_adapter(&dvb->i2c_adapter);
+	mutex_destroy(&dvb->feed_lock);
 	dev_info(&pdev->dev, "Successfully removed vidtv\n");
 }
 
-- 
2.43.0



