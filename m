Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476815;
	b=mB3z81fnGo7/82Ueweo+0CxzgGfI+1e2kh9YNvqCgbbxhha/w42glagFjhPmthxghnp8
	 qDiLL/uWhxn0cHMZfuxs6ULqmWZPcT0phiLWHhKAXJzo5Ntdb29Yv4AADEsSflZwfZhMO
	 k+xXL6ZvabA2JawFGKz1XQdRAdAVNkSEV3sldBp1XP2Zt0UDgG+qizaC09md7NMvRJ2gH
	 uQMc5oGM6Y0kF4cIURfErnyBbv1N7xuzOnQvLvHnjkOf9E+xGtUhPu8KJkehSZzeH02YD
	 VeUwEnWFYpFRlGPZ4iCfoGImNy3/EGgZFPN32LzfJhmJHJLfKAy+K9LhZJwUGt/BfTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N+LhN4uCPwZrOqmg/OYEvbtoHtHUXY/bLG50h1cbBCA=;
	b=iKCtP0BXPSnsowo58LfijaexQJZJbM7033ARDOae5+SMsQU2sObrUkDqTS/1KH2OHTo6
	 GE0UBv9nxvC/+YGzWptF6cTlodIq1+PToM2eo/mHalKJE0YxK3CMNE4MsctnzHhX8VYaF
	 VXhKsnsHwY7UIrUdvQmqL3tGOBg/8+dYzbqUccvCyreI2cHiRyUNdkSvYjwk/7Qu/6zMl
	 pX5lfokwGORei1UbqPTmyd0tbAMpHrKquIhWymzv5gkvTYmTXnWbW3DoQGAf425Zgn1a0
	 xzbqNEOIbPf3TEWcPl8dvbKtKLOhBnH56rmc4wj4mSZs5T7rivky5/JhVFUGEaHHo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krYLJLxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7BD606A31F;
	Mon, 28 Dec 2026 16:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krYLJLxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBB751F000D9;
	Mon, 28 Dec 2026 16:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476814;
	bh=N+LhN4uCPwZrOqmg/OYEvbtoHtHUXY/bLG50h1cbBCA=;
	h=From:To:Cc:Subject:Date;
	b=krYLJLxn5g75VYESXKFKO88psJtq/ccbfmqDUT2ODYo1vz0ywEE/PClWH4J6vaWqI
	 TePc0Psqultx2UwfMTRP4FgNV+MhBFrebmqgY8Og21qjneKIO+cDixAUyseZRbNYQD
	 N/Jw3FVyQnt75fTXNXrrNRGjsHA30C7Ztu3NrjRnqbDf+fpclINdGz31TfqgtD7QZf
	 tkMeOONdM+2ncZ+UVg5phHt7LlmJNhLeP+YylJqLZmYs2/x/j1yJ8o+/9yK3jxd2wA
	 XUrLNwcYYNZOaF8vAMI+we1gd2TQcSh3eZBUUMu20hMUGhEH291r+0hj7PeWOeCYFe
	 5nd5V/DzdgKEQ==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Kent Gibson <warthog618@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] gpiolib: set desc->gdev before the device is added to gpio_devices
Date: Mon, 28 Dec 2026 11:53:32 -0500
Message-ID: <20261228165332.448997-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Reading /sys/kernel/debug/gpio while a GPIO chip is being registered can
crash with a NULL pointer dereference:

  KASAN: null-ptr-deref in range [0x0000000000000558-0x000000000000055f]
  RIP: 0010:__srcu_check_read_flavor+0x61/0x2e0
  Call Trace:
   gpiolib_seq_show+0x56e/0x890
   seq_read_iter+0x45d/0xb10
   seq_read+0x1ff/0x2e0
   full_proxy_read+0x103/0x1a0
   vfs_read+0x18c/0x900

gpiochip_add_data_with_key() adds the new device to gpio_devices first
and sets desc->gdev later, in the loop that initializes the line
directions. The list is walked under SRCU only, so a reader can find the
device in between and gpiolib_dbg_show() dereferences the NULL
desc->gdev. The reader dies inside the SRCU read section, so the next
gpiochip_remove() hangs. A write to /sys/class/gpio/export can crash too.

Set desc->gdev right after the descriptors are allocated.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: e348544f7994 ("gpio: protect the list of GPIO devices with SRCU")
Fixes: fa17f749ee5b ("gpiolib: unify two loops initializing GPIO descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index cf21816121917..a32f39f2decff 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1271,6 +1271,13 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 		goto err_put_device;
 	}
 
+	/*
+	 * Walkers of the gpio_devices list dereference desc->gdev, so it must
+	 * be set before the device is added to the list.
+	 */
+	for (desc_index = 0; desc_index < gc->ngpio; desc_index++)
+		gdev->descs[desc_index].gdev = gdev;
+
 	gdev->label = kstrdup_const(gc->label ?: "unknown", GFP_KERNEL);
 	if (!gdev->label) {
 		ret = -ENOMEM;
@@ -1344,8 +1351,6 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	for (desc_index = 0; desc_index < gc->ngpio; desc_index++) {
 		struct gpio_desc *desc = &gdev->descs[desc_index];
 
-		desc->gdev = gdev;
-
 		/*
 		 * We would typically want to use gpiochip_get_direction() here
 		 * but we must not check the return value and bail-out as pin

base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.53.0

