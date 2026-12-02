Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209399;
	b=KdF1E68zJhHCTiW6xoHB5IA+1xVMhDSb39UT0eBE6bTE+KdSJSu5FxfWiqeOAubCM/6f
	 6gkJl33q+g1vwTkzn4AycGXxY/bQFO9vVMjN5HsMhyJExNYNwibmDa3fIE0UFsSoqBFz7
	 cOLCLRy1WxcBbPjD7XbYjy3cnBWtLihfaXRufpLVm6yBwIMvqQBb3KPHNEB755ohrxHz5
	 XV5m1kM8qfEB+/KXO9ORtJHGKO2LQFgbVM82LLd4VIAYCmrYqHJzA9PTMPMQyEAL8EsPF
	 2wf1mWseuIgs7W9Fv0+oQMjQBw10YmjVi02YyJZbHrE6V9k0jflb209i7t4yOVqynHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LwKOHEkiKeGRIQHpSd8T3f8dx4P+yVhldxbNTMbKKLk=;
	b=f+HzA3zV9mng3kOzonGZShYWyMbqAE+2VUwv6TboUfUBMYcBioYPConCMEXH8XLTUw+H
	 5ngzvRmL4jHZqqmzY7Pcug1hDW5vbT9wNKryFkl9fnar66OvuvcH5hD9zG0kfTf770gGW
	 SrTWrS+WPiVETzIwgSV18UCIBuLJPk2VHTtB4lnw2TTu11MyPqSSXsrurgMI4FI/xUL4C
	 UrkXv9UdZykPRJclYkkuRzP8CBQ4MzQg+dkDinmDam0Ok1Cvikdq8DhNvkpiq7psaOpSu
	 enEU982u83kFAYxLBQ0UCT7GyOJ1WQYz2gINaDP/Ip+aJsNuGVRaZOEOXe82ZmWlUCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JKTeuCup;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86650606A33B;
	Wed,  2 Dec 2026 11:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86650606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JKTeuCup
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Lw
	KOHEkiKeGRIQHpSd8T3f8dx4P+yVhldxbNTMbKKLk=; b=JKTeuCup3oQUJrxWZn
	ZNg5PkRgiOKUKK4V9xo2ijktuk7G22gmXgg8i1M5FP7SO2XgOr+6LMWQVmpzNYFj
	wQeKkt3R/kJN6AQFDC9XMX+85pw31S6gYQIGMqFx3kZsoCXshn31DMG1J2Jo17dQ
	aM0yOtCION2XHv/o2ofMMH9Eo=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wCH_qHa+g9rbdpLLg--.41411S2;
	Wed, 02 Dec 2026 19:02:51 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] firewire: core: defer old_rom assignment until kmemdup() succeeds
Date: Wed,  2 Dec 2026 19:02:50 +0800
Message-ID: <20261202110250.1641372-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wCH_qHa+g9rbdpLLg--.41411S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrW3JF4xuF4kuFy5Zw1DJrb_yoW8WF13pr
	WUtFyxZa4UKayrGa1Duayrury5ZwnFyayS9rZ7J3ZIk3W3C34FkryFgry2qwn0qr93tF45
	JrZxKr1vgryqyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jp5l8UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RuT42sP+tsYqAAA3z

In read_config_rom(), old_rom is declared with __free(kfree) and assigned
device->config_rom before calling kmemdup(). If kmemdup() fails and returns
-ENOMEM during fw_device_refresh(), the cleanup handler frees old_rom while
device->config_rom still points to the freed buffer. Subsequent config ROM
reads (via sysfs or refresh retry) then hit a use-after-free, and
fw_device_release() double-frees device->config_rom.

Defer the assignment of old_rom until after kmemdup() succeeds, inside the
fw_device_rwsem write lock where device->config_rom is replaced.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: b330f98ff238 ("firewire: core: use cleanup function to release cached configuration ROM")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/firewire/core-device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
index a68100d3d..130c15b07 100644
--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -797,12 +797,12 @@ static int read_config_rom(struct fw_device *device, int generation)
 
 	device->max_speed = speed;
 
-	old_rom = device->config_rom;
 	new_rom = kmemdup(rom, length * 4, GFP_KERNEL);
 	if (new_rom == NULL)
 		return -ENOMEM;
 
 	scoped_guard(rwsem_write, &fw_device_rwsem) {
+		old_rom = device->config_rom;
 		device->config_rom = new_rom;
 		device->config_rom_length = length;
 	}

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

