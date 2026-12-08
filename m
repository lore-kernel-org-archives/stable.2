Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732698;
	b=rvVDd0zEKSB3w6pxUbk3KGsBCmMiFewK0Mv0q4HOgbKB4Eo/xYaZzfU0cBUa/f56Slwh
	 8CqAF8ngUyW0oDiFSuiNn8BkG7e9V6O3kaHwu/uNJ7uzoyyOyFi31VlQzOqXRoJl4zU7y
	 MOXhUdahE67zBZfTVKHhUI95einYdK5BWMSQsx7/bibc0EB6mq/dxdSed2KuC/FFHMNKS
	 lz4hXbh9olh43YVh2m7sY9Y4n9PNW+gwX46dZSyx7edJcqJlDYWWgnDswGs3SRa36UcwL
	 9prsZMYDm5uKMpbnkdzxcHa39qLHlXnoUY0/GdaSmEosS8aa6pxAavZ1eS8zyvenmBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732698;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=232H+rOKsp3GDbN+U9GcQjFRhtHD/zOmMaEDPyx9dtw=;
	b=IlnBtoqTMOtTgtpQAi0FOTylbRe8niGRD1ZFgjqZYNED5KyKF78aR4DhcBCAsbpvkON7
	 ngaHf7tvnaED2B8H9YNvP0DgzkTH/1a3qBmyy/lvGbdMtsIpM5h0RKvKV1HdWBlzn+BWF
	 sbpwXNW9AxRjvtxZzMrrMYCQYTgNKfo/ODeu20t+O0ifj4Mlkc1JiL1j072YOBzQ4b02r
	 XP2DNkQ8Km5gfXsSwEauOQmUiYOkDJi02ogJV+vfSru2q51K/63UXkTemcDWV4reLAcAT
	 9jqhRy4J0xSEAOGuMprj3j4O68UB6naTYYhwaw0OwD8F1XvU4K4zVMsQPsfIqdSg8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=K7N5107d;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5716606A33C;
	Tue,  8 Dec 2026 12:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5716606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=K7N5107d
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029f2163;
	Tue, 8 Dec 2026 20:24:54 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] drm/bridge: dw-hdmi: set hdmi->i2c before i2c_add_adapter()
Message-Id: <83CA7BC8-2D34-4958-A67C-04254BF6D85D@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:24:44 +0800
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Robert Foss <rfoss@kernel.org>,
 dri-devel@lists.freedesktop.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559d2f7203a1kunm75e8e7f71648ba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTk4YVhkdSBpLHUJOHkhPS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=K7N5107dANeTMtfPoF9DqzhN4lHc19mocaFtxkgXfV17zcOA1N7htRiAMVHTUKGF4l1j/3VKTuosKrGEYsPbqAWJ+CvwA98Jp4icn/u7EA8Uh8tUWMGNSFr01Jk0P9foSUbTlgdJL/HpIHu5/sktA5+rYf8BRiJom+PTDY08nmo=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=232H+rOKsp3GDbN+U9GcQjFRhtHD/zOmMaEDPyx9dtw=;
	h=date:mime-version:subject:message-id:from;

dw_hdmi_i2c_adapter() publishes the I2C adapter before it stores the
driver's pointer to it: i2c_add_adapter(adap) is at
drivers/gpu/drm/bridge/synopsys/dw-hdmi.c:529 and the only assignment of
hdmi->i2c is at :536, after i2c_add_adapter() has returned (master
292ac9b693fa).  i2c_add_adapter() -> i2c_register_adapter() adds the
adapter device with device_add() (drivers/i2c/i2c-core-base.c:1617),
which also attaches the /dev/i2c-N character device through the i2c-dev
bus notifier (drivers/i2c/i2c-dev.c:732), so transfers against the
adapter can start before drivers/gpu/drm/bridge/synopsys/dw-hdmi.c:536
runs.  The adapter's master_xfer is dw_hdmi_i2c_xfer() (:426); it takes
i2c =3D hdmi->i2c (:430), still NULL, and locks i2c->lock at :454.

Trace from a v7.3 KASAN test kernel with an unmodified dw_hdmi module.
The transfer came from a second CPU while the probe thread was held for
1.5 s right after i2c_register_adapter() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 00000000000007b0 by task b43_trig/77
 CPU: 1 UID: 0 PID: 77 Comm: b43_trig Tainted: G           O        =
7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  dw_hdmi_i2c_xfer+0x171/0x800 [dw_hdmi]
  __i2c_transfer+0x268/0xcd0
  i2c_transfer+0xcf/0x160
  b43_trig_fn+0xf4/0x150 [b43_trig]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000007b0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x7b0 is the debug-magic field of the driver's I2C mutex: with hdmi->i2c
=3D=3D NULL the lock sits at 0x758 (R12 in the log, offsetof(struct
dw_hdmi_i2c, lock)) and __mutex_lock() faults reading the magic at
0x7b0.  On a kernel without KASAN the same dereference is a plain NULL
pointer Oops and the transfer task is killed.

Store hdmi->i2c before the adapter is registered and clear it again in
the failure branch, so that master_xfer either sees a working
dw_hdmi_i2c or none at all.  The shared hardirq path needs no change:
dw_hdmi_hardirq() already checks hdmi->i2c before it calls
dw_hdmi_i2c_irq() (drivers/gpu/drm/bridge/synopsys/dw-hdmi.c:3070).

Fixes: 3efc2fa3b777 ("drm: bridge/dw_hdmi: add dw hdmi i2c bus adapter =
support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
dw_hdmi module built from an unmodified v7.3 source: a transfer against
the new adapter from a second CPU while the probe thread was held for
1.5 s right after i2c_register_adapter() by a kretprobe test module
produced the report above in 3/3 runs.  With this patch applied the same
test issued about 190 transfers against the adapter inside the hold with
no KASAN report or Oops, and the probe completed and the adapter
registered normally once the hold ended; the negative-control module was
built from an earlier copy of this patch whose only difference is one
explanatory comment.  checkpatch --strict is clean. The
dw_hdmi_i2c_adapter() order is the same on master 292ac9b693fa, where
the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c =
b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index 34c5f583e910..1cef8376ae15 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -526,15 +526,16 @@ static struct i2c_adapter =
*dw_hdmi_i2c_adapter(struct
 	strscpy(adap->name, "DesignWare HDMI", sizeof(adap->name));
 	i2c_set_adapdata(adap, hdmi);
=20
+	hdmi->i2c =3D i2c;
+
 	ret =3D i2c_add_adapter(adap);
 	if (ret) {
 		dev_warn(hdmi->dev, "cannot add %s I2C adapter\n", =
adap->name);
+		hdmi->i2c =3D NULL;
 		devm_kfree(hdmi->dev, i2c);
 		return ERR_PTR(ret);
 	}
=20
-	hdmi->i2c =3D i2c;
-
 	dev_info(hdmi->dev, "registered %s I2C bus driver\n", =
adap->name);
=20
 	return adap;

