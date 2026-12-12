Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061100;
	b=GHwBBekDGeUrnArTmeFyzmH0os622bd4cQ0KkSZHOE9a7SzENtzSjcMQ2eqQuaf1MIF/
	 2uMgXmNaNaz6GVlY2bJv/8oD003njjkPhHIVi41Xug9Gq1Dq+GMMo4L63Ft0PCA7Sqn6Q
	 zIkA5J+OlM5IZdvnFn+BecLMscJa3oftnBl3GD8Tl5aJVJu5La9vj4DNGrB6lYkUEDS7o
	 PEKhntwuedG+5Rw1z1WxbC0UQ1VOzVTyxoxzp8ClBag2yGZrcLTuRGuxujmlALL/tlubt
	 C/9W8SwXIOA93Ld0tnKMcLvMQkp56XrGA7iB7dF1hr8iPipClbMFYSYPRiKTXzhd+nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061100;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=QQd1wWeGEnUrDWrI79GqUjKbgVigygh9aEFocofVQ/Y=;
	b=fWy/CU6r+N+K+bUCbIwtEIRhEQHE8f3wThFU65+r29R/fogtg7iEIaCOBCeQsjMBBHeQ
	 +YjoEhhhOT4GDW7zpK9faqAx2ZeHPrQlUGNkIXX58KYPkyUnFfH8XkUlp7arM6uTqGaWB
	 ctED8B+JwlMFwlhLSbcHLRNJRzJtKB+kItqj78edPnjB22wYO8rC6ayWBZUn2mczmMeGq
	 r0/yi7+o2dN47Tluw5yggw7k5Vysy9TZWdILCB/fssSqmn0+dd7Ok/VKAUMjh79YDPNe6
	 +2QsBiSmtUCjMV9fUQFIpWLT0jNpHjJ3n1v4rS4FEaIBr3jpG/cshRO7KmPfcVjDmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=S5G6PVBa;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28B8606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=S5G6PVBa
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac43e67;
	Sat, 12 Dec 2026 15:38:15 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>,
	stable@vger.kernel.org
Subject: [PATCH] drm/meson: dw-hdmi: fix NULL deref in HPD thread handler during bind
Date: Sat, 12 Dec 2026 15:38:12 +0800
Message-ID: <20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa269302f0403a1kunm2b809d0610bbdc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSUJOVh4aT0IaTRgeQhhCH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=S5G6PVBaNYKMoCSTOdFqI0WCtPBCLLpwrdm9OPxAj5CKKBhjXL2C8aISXN10Va5HXUjXqSBeaOIyuBD9peayaqtcnvefCIC+7M3vBsMetGCs+GOYjwBi66fdxrMGEdVO4ZLRzxxxdTAA60QY5NspyBl8lkPGSAB07Rv/D56J+z0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=QQd1wWeGEnUrDWrI79GqUjKbgVigygh9aEFocofVQ/Y=;
	h=date:mime-version:subject:message-id:from;

dw_hdmi_top_thread_irq() consumes meson_dw_hdmi->hdmi and
meson_dw_hdmi->bridge without checking them, but the handler is
runnable long before either is assigned: devm_request_threaded_irq()
in meson_dw_hdmi_bind() publishes it, while ->hdmi is only set by
dw_hdmi_probe() and ->bridge by of_drm_find_and_get_bridge() at the
end of bind(). bridge->dev is set later still, by drm_bridge_attach()
when the encoder attaches, so it is NULL even after ->bridge itself
is valid.

An HPD event latched inside that window wakes the thread and it
dereferences NULL. HPD interrupts are unmasked inside dw_hdmi_probe(),
and the line is requested IRQF_SHARED, so any other device on the line
can also raise it. dw_hdmi_setup_rx_sense() then takes a mutex at
NULL + offsetof(struct dw_hdmi, mutex), and drm_helper_hpd_irq_event()
reads dev->mode_config.poll_enabled at NULL + 0x870; both are oopses.

Seen on Linux 7.4-rc6 (KASAN + LOCKDEP) under QEMU, driver unmodified,
after an interrupt raised inside the window:

  BUG: KASAN: user-memory-access in __mutex_lock+0x104/0x1510
  Read of size 8 at addr 00000000000012a0 by task irq/4-dw_hdmi_t/84

  Call Trace:
   <TASK>
   __mutex_lock+0x104/0x1510
   dw_hdmi_setup_rx_sense+0x37/0x130 [meson_b149]
   dw_hdmi_top_thread_irq+0xba/0xf0 [meson_b149]
   irq_thread_fn+0x45/0xb0
   irq_thread+0x28f/0x4b0
   kthread+0x1dc/0x220
   ret_from_fork+0x3ca/0x530
   </TASK>

Return early from dw_hdmi_top_thread_irq() until ->hdmi, ->bridge and
->bridge->dev are all in place. HPD edges arriving before bind
completes are dropped, the same way the Synopsys driver keeps its own
HPD handler out until hdmi->bridge.dev is set. A separately posted
guard on ->bridge alone does not cover the bridge->dev == NULL crash.

Fixes: c32048d9e93a ("drm/bridge/synopsys: dw-hdmi: fix dw_hdmi_setup_rx_sense")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (KASAN + LOCKDEP) with the driver built out of tree
from unmodified sources. In a QEMU stub environment the window is held open
by a kretprobe that busy-waits 3000 ms right after the
devm_request_threaded_irq() call in the bind path returns, and a stub
module registers a fake platform device for the driver (fake registers on
reserved RAM with the HPD bits pre-armed, fake clocks, reset controller
and device tree node); writing to /dev/ttyS0 raises the shared IRQ line
inside the window. With the unmodified driver and the widened window this
crashes 3/3 runs (KASAN user-memory-access in __mutex_lock() followed by
a page-fault oops). Two further runs crashed at the second consumption
point, drm_helper_hpd_irq_event(), when ->bridge->dev is still NULL; one
of them without widening, i.e. the natural window was tried and hit.
With only this change applied, the same procedure completes bind() with
no report. The patched module build is warning-free with W=1 on the v7.3
baseline tree the patch targets. Applied on torvalds/master
b83b037f934ea2bc (applies cleanly, checkpatch --strict clean); not
runtime-tested there. A reproducer is available privately on request.

 drivers/gpu/drm/meson/meson_dw_hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
index eb33c70f29c3..bd82cba611cf 100644
--- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
+++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
@@ -524,6 +524,10 @@ static irqreturn_t dw_hdmi_top_thread_irq(int irq, void *dev_id)
 		if (stat & HDMITX_TOP_INTR_HPD_RISE)
 			hpd_connected = true;
 
+		if (!dw_hdmi->hdmi || !dw_hdmi->bridge ||
+		    !dw_hdmi->bridge->dev)
+			return IRQ_HANDLED;
+
 		dw_hdmi_setup_rx_sense(dw_hdmi->hdmi, hpd_connected,
 				       hpd_connected);
 
-- 
2.43.0

