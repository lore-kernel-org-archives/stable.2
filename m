Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061297;
	b=i4cU8GInIeLeFZ7dXwtQLkBu05MgqDUxtXNmG0e0N3ZjWHP1EMDo+zvWpCojzH9drz3M
	 jM80++TmdbVhO0xrL83/zh/QS+xQOhCDq1TjhImXpS2u/cqITOjAOWHVyuTqeZ1sKyM72
	 MPo9pGGezALCb9nUrIzmODEb+65EqXWqnb1S9lgPTnnsb/HNT403gDwagmOx+ltKhG1Dj
	 2iALNERdDT4ytMHIsydV48pYr2ulYhbtIPOTsxeN7xkS+2DnIA5Rex8iq3XcT94y9xChN
	 Ve0QXH5VwzldPj8FVbao3Mfghmm33TgcClziWEY6GP3VlYqbV0BGDErR2oQOwQFyULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061297;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=DB9pPxjnIxbwUpv8yYCvu2MgqSOVIJGScc+0M330GNQ=;
	b=wQOtgClZ8WW27T+d+6aQ3HncWNcFxyPuxQhuKe2MvMmWdzUlgZ8DVA7dzn0YL/90yhFu
	 iLTy3NC1kYM+lL1pS8wSfqKT422PaEDl3vMqvJ39FoZ2Q5CeLPrGcuV7Wx14yTTQJ0BzP
	 GV34alfN2UbHFAzgIi24uoJKxnlA3lZYf0/S5sVEOBxACuNp84Rehw/ZEs19631mfQbQX
	 zPnSngGcot6HSxrvfTD8WE6qjUNrtUuz5nK2TXfUXDZIM7uy0mjtIfrlKf2vD4TKWG8xe
	 3+TMYS88vpsy7ZoWjKAyUWa1uTm5eLwRrf0X4Jla0JjH0cfXHuvPZU3e9V+YMNRK1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=T9c7T+2Q;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA97606A31A;
	Sat, 12 Dec 2026 07:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=T9c7T+2Q
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac4a9f8;
	Sat, 12 Dec 2026 15:41:33 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: dmitry.osipenko@collabora.com,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	kernel@collabora.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: synopsys: hdmirx: register CEC before the video device
Date: Sat, 12 Dec 2026 15:41:31 +0800
Message-ID: <20261212074132.3139145-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2693334b903a1kunm0fc99a7910be5a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT00dVkhOTxpDQk5DSRlISVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=T9c7T+2QZk/SPB0BQkS1khiBH5Qb//KTQH8L95IIRxrmYVO0V6pwzLwIdkURTxbsGW1gKeNkrzuyjI/kFLqWyvbW1Ec8zjhnoqLi/3kp2wu/3jds95DP3J4Yp7fgpXo4iCTYv5HJDTMJ/Otgf4xakV0hczcVEkruSUEUP8PhVEA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=DB9pPxjnIxbwUpv8yYCvu2MgqSOVIJGScc+0M330GNQ=;
	h=date:mime-version:subject:message-id:from;

hdmirx_probe() publishes the video device with video_register_device()
and only then calls hdmirx_register_cec(), which is the sole writer of
hdmirx_dev->cec. In the window between the two, the device node is
already openable and VIDIOC_S_EDID reaches hdmirx_set_edid(), which
dereferences hdmirx_dev->cec->adap without a NULL check in both the
blocks == 0 branch (cec_phys_addr_invalidate()) and the blocks > 0
branch via hdmirx_write_edid_data() (cec_s_phys_addr_from_edid()).
hdmirx_dev is zero-initialized devm memory and ->cec stays NULL until
hdmirx_register_cec() assigns it, so the ioctl dereferences NULL and
oopses.

  BUG: KASAN: null-ptr-deref in hdmirx_set_edid+0x14f/0x280 [synopsys_hdmirx]
  Read of size 8 at addr 0000000000000020 by task s_edid/95
  Call Trace:
   hdmirx_set_edid+0x14f/0x280 [synopsys_hdmirx]
   __video_do_ioctl+0x317/0x650
   video_usercopy+0x3a2/0xa00
   v4l2_ioctl+0xd6/0xf0

Move hdmirx_register_cec() before hdmirx_register_stream_vdev() so the
CEC adapter exists before the device node becomes visible, and rename
the error label so the CEC adapter is unregistered on the failure path.

Fixes: 7b59b132ad43 ("media: platform: synopsys: Add support for HDMI input driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on Linux 7.4-rc6 in an x86_64 QEMU stub environment (DT plus fake
clock/reset/gpio/irq plumbing) that reaches the probe registration path;
the race window was widened by delaying the return of
__video_register_device() with a kretprobe for 3 s. The unwidened
race is untested. Unpatched, a VIDIOC_S_EDID ioctl inside the window
null-derefs in hdmirx_set_edid() 4/4 (one of the four logs ends
early after the oops); with this patch the same ioctl returns 0 1/1.
On torvalds/master b83b037f934ea2bc the patch was only applied and
checkpatch-checked, not run. A reproducer is available privately on
request.
 .../media/platform/synopsys/hdmirx/snps_hdmirx.c   | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c b/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c
index 713aa95be817..08b2c9534d9f 100644
--- a/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c
+++ b/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c
@@ -3040,16 +3040,16 @@ static int hdmirx_probe(struct platform_device *pdev)
 
 	stream = &hdmirx_dev->stream;
 	stream->hdmirx_dev = hdmirx_dev;
+	ret = hdmirx_register_cec(hdmirx_dev, pdev);
+	if (ret)
+		goto err_unreg_v4l2_dev;
+
 	ret = hdmirx_register_stream_vdev(stream);
 	if (ret < 0) {
 		dev_err_probe(dev, ret, "video device registration failed\n");
-		goto err_unreg_v4l2_dev;
+		goto err_unreg_cec;
 	}
 
-	ret = hdmirx_register_cec(hdmirx_dev, pdev);
-	if (ret)
-		goto err_unreg_video_dev;
-
 	hdmirx_load_default_edid(hdmirx_dev);
 
 	hdmirx_enable_irq(dev);
@@ -3067,8 +3067,8 @@ static int hdmirx_probe(struct platform_device *pdev)
 
 	return 0;
 
-err_unreg_video_dev:
-	vb2_video_unregister_device(&hdmirx_dev->stream.vdev);
+err_unreg_cec:
+	snps_hdmirx_cec_unregister(hdmirx_dev->cec);
 err_unreg_v4l2_dev:
 	v4l2_device_unregister(&hdmirx_dev->v4l2_dev);
 err_hdl:
-- 
2.43.0

