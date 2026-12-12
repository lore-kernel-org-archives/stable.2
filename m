Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086663;
	b=Xx6Jv+T4snnX4lcQ4nJYDvEGIDkC0gkVd860WLaAmpN7ka5wxrUc9KaB0MMSlFSRKECp
	 1ZOH3LIr0CMcZi00sHQ+xxKzzLhIk1WepGiTHD4fswfYKv34aHXHoP1Wv5Rnp/tIWPhM0
	 a0hbMFcBTBRRrPsXCNqxx03hnYHIYJvyPzKArSx+mxK/DLqWNhsFGEkhXo/N/xTxyFQjp
	 yIEuoRe4b8DpucrbywJkJ0JMKIrTEECCn0VraqXdodyTtdYu5bgfZrmfkp+wbyL7t0j99
	 XNLRePE3yjfhW0GI+SxCIPGywKL4k6pWrd8rH94MSwSBricRads23mNrtv87qOT51CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086663;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=G4kAmOVWtrr1Oo8MCkDBlx1ZeN+tDbyHeMldKVxULPA=;
	b=esO7iLmqoJrdYaQwx+uleg8vdCpNmKTztWONGWkw6pV1qBv6RiTqPGiW27beArtayk4b
	 WTJNgs3MFAvH/4IRWYdFNiO1tXQX9+6bH1QljIz4TE7cFhpn8TD42WhfbR6Rt+wRYGmGW
	 VnMlw0VXOOMrBwF6NspAW1OCCYhypRDMuWtK7eiX999lIRKYgVsAGUVvo99Jzj+w4uS8O
	 pRlwlOgYOsO6peCuRVvLEhFqDAk9IW+deJGdBx43GHTIk/vfghatoDuaw8ZLmV0UQiA5F
	 dHqMdv4rMmE1WRLplsDqme7s9nmNMuql3kF/LSX5hGW2gjrGuJIlE3DS6p5fYCrvfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=De1TdIpW;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C2C606A31A;
	Sat, 12 Dec 2026 14:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=De1TdIpW
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b0483a4;
	Sat, 12 Dec 2026 22:44:15 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Ruben Wauters <ruben.wauters@linux.dev>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/gud: initialize backlight pointer before it can be used
Date: Sat, 12 Dec 2026 22:44:12 +0800
Message-ID: <20261212144413.3789915-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ab633c403a1kunme45c904e120288
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHkwdVkhISx1KSBlKSRgZH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=De1TdIpWYglZzsb1ygQoqj8yS1l8cWV8t5ghdwDu5oA7bvv6EuZE85RYNm7BlK9NwJxty2vW7jUGsqkzYFPSm0s7iYj5uWY20qNhvfLqr5SYpgE2MW2yNenSk7PVx+n4tMwr4Wadpy4oceDLN6T00tyl7/jZrYqmOzbbODTlj6M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=G4kAmOVWtrr1Oo8MCkDBlx1ZeN+tDbyHeMldKVxULPA=;
	h=date:mime-version:subject:message-id:from;

gud_connector_backlight_register() registers the backlight device with
backlight_device_register(). That call creates the
/sys/class/backlight/cardN-<connector>-backlight device and sets
bd->ops before it returns, so the brightness attribute is writable
before gconn->backlight is assigned.

A write in that window reaches gud_connector_backlight_update_status(),
which queues gud_connector_backlight_update_status_work(). The worker
reads gconn->backlight->props.brightness while gconn->backlight is
still NULL and dereferences address 0.

Store the backlight pointer from the update_status() callback argument
before queueing the work. It is the same pointer that is assigned after
registration, so the callback and the work always agree.

 BUG: KASAN: null-ptr-deref in gud_connector_backlight_update_status_work+0x173/0x250 [gud]
Read of size 4 at addr 0000000000000000 by task kworker/1:2/31
Workqueue: events_long gud_connector_backlight_update_status_work
Call Trace:
 gud_connector_backlight_update_status_work+0x173/0x250 [gud]
 process_one_work+0x59e/0xd00
 worker_thread+0x2d0/0x6c0
 kthread+0x1a8/0x1f0
 ret_from_fork+0x3f/0x70

Fixes: 40e1a70b4aedf2859a1829991b48ef0ebe650bf2 ("drm: Add GUD USB Display driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/gud/gud_connector.c | 2 ++
 1 file changed, 2 insertions(+)

Tested on Linux 7.3 (c03c1a14507d, KASAN + LOCKDEP debug kernel) with
the unmodified gud module: writing the backlight brightness attribute
while backlight_device_register() was returning produced the KASAN
report above 3/3 times; with this patch applied the same trigger
produced no report 1/1. Builds with W=1 and the default options add no
new warnings. On master this patch was only applied and checked with
checkpatch --strict.

diff --git a/drivers/gpu/drm/gud/gud_connector.c b/drivers/gpu/drm/gud/gud_connector.c
index 9d689c6ee324..63b0912c0302 100644
--- a/drivers/gpu/drm/gud/gud_connector.c
+++ b/drivers/gpu/drm/gud/gud_connector.c
@@ -110,6 +110,8 @@ static int gud_connector_backlight_update_status(struct backlight_device *bd)
 	struct drm_connector *connector = bl_get_data(bd);
 	struct gud_connector *gconn = to_gud_connector(connector);
 
+	gconn->backlight = bd;
+
 	/* The USB timeout is 5 seconds so use system_long_wq for worst case scenario */
 	queue_work(system_long_wq, &gconn->backlight_work);
 
-- 
2.43.0

