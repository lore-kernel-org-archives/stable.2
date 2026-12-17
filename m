Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512123;
	b=JcE8PdWAAZFCIItJqW8E+kBJ28MzwxUCXX3oCQljkLFPMHo7eNPZfRLriFdNFpdRFNa3
	 t+6wAw7DJGCaO5l4xSRgBh3R13FRl9h/Lr7SvEAPizbqTGXO32p3ggxkH6gN0ndEl946E
	 1FrAu2OXOHgVBnxT0b42ioisbyXYEvj+ZU9+gbQYa3mwVRVnxJQGTUg//RII/Lslvpn+P
	 /sJ3h8WcANl/zylsSu+Yz6RlMWmyfRJBjqNkq9gtfWT4oiQwrX0cwWP9vx31vr8PRUpC5
	 dkI4ahT4pMM5WVL21HsWN1pQSj+vRRleTMWCWvv3hokHeyX9fCJ31IoY01tLTB9Q/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wxXAeZ4YK3+/NpbR6/ADJWPCROs8MUvGWSFGH/GE5Yw=;
	b=S2cNB232q/bitvsAa0hUQ0+t8yyErpb+KHWJtU9wRz0PjM6NodLP13VC5TajzBZ7jYsm
	 8RkAaVK96HQ0OsmeWueWnHsmUNpnVb/UIFGvjYre40JVOkFS5+oX6nsgUXIgJ5ynrzjhe
	 6wc7cz1j0TOKvNWNwzJKnQW1O38xoHVvm0kpmN6PIbjboeMXhdGIzrZJv4yhvkr99GGUz
	 WWmSwnmtZA+0OJvslYSq4u76BCre7a2zbVb+kL6jf6tLMEeYumKAd4oi+pITZv4Jn67dQ
	 63Q+o6ltAdjMQWCRyJMe0LO2hml0GCCuL6VMijEVL0mtvEN7pudmjKSuD4Q3ShVxUzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbGHP5G7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFBC606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbGHP5G7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B506B1F00936;
	Thu, 17 Dec 2026 12:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512123;
	bh=wxXAeZ4YK3+/NpbR6/ADJWPCROs8MUvGWSFGH/GE5Yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DbGHP5G7bRvy5UJ9S1TjO/qrqAA+9lHx1tJAWgl8FddLbT2pN6JwWX7dxssU+2f3d
	 1cFCe6SlI2cZAbFQjtFTTAluCw3WnjJz1kidqyOw6C8+Jey26+tJHFD/i0W8X8qsJF
	 hntxv+gOPFijMR62HELXbQM0eD+I2y8w7DKHvOyncoWFeUqXhnS7ZmucRfOFqkTawM
	 sPFGbOZd3ApzsDFB5gAMqLmpg4U9UlnORgyYggZZfnsFMsJ+ZI47B73Hsj9kQFkzDn
	 W5zZFac0BLZ1rmChGUJ0E6dJNhQGEKwvOXL2Ae0hcgNGxdOSkB6Q2HAI8UIb3OC2aI
	 oFBS6TlXYqJtQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] Input: applespi - disable touchpad registration work on removal
Date: Thu, 17 Dec 2026 07:55:21 -0500
Message-ID: <20261217125407.2646907-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121630-survivor-polygraph-3a2c@gregkh>
References: <2026121630-survivor-polygraph-3a2c@gregkh>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 22b19cf2f74af7e7135d2421b85c63b69bca3d3b ]

applespi_probe() allocates its driver state with devm_kzalloc_obj() and
initiates an asynchronous touchpad information query whose completion
schedules applespi->work to allocate and register the managed touchpad
input device in applespi_worker().

applespi_remove() disables the ACPI GPE and drains in-flight SPI writes
and reads, but never disables applespi->work.  If a touchpad info
response scheduled applespi->work just before applespi_drain_reads()
completed, applespi_worker() can run during or after devres teardown,
corrupting the device resource list via devm_input_allocate_device() and
dereferencing freed driver data.

Disable applespi->work synchronously after applespi_drain_reads(), once
no further SPI responses can schedule it.

Fixes: 038b1a05eae6 ("Input: add Apple SPI keyboard and trackpad driver")
Closes: https://sashiko.dev/#/bug/linux-bb2fd773-6c20-468c-a092-6814f008077f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127145209.2884170-3-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Replaced the unavailable disable_work_sync() with cancel_work_sync() in applespi_remove(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/keyboard/applespi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/keyboard/applespi.c b/drivers/input/keyboard/applespi.c
index cf25177b48301..4c29894ce6e0b 100644
--- a/drivers/input/keyboard/applespi.c
+++ b/drivers/input/keyboard/applespi.c
@@ -1855,6 +1855,7 @@ static void applespi_remove(struct spi_device *spi)
 	device_wakeup_disable(&spi->dev);
 
 	applespi_drain_reads(applespi);
+	cancel_work_sync(&applespi->work);
 
 	debugfs_remove_recursive(applespi->debugfs_root);
 }
-- 
2.53.0

