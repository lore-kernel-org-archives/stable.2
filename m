Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996962;
	b=JUbFEx0a1bwe/VH9A5D8kiHX46gvIy62b7i10aqlUlOigqfxDP6YedELgMCOAo2jtlSt
	 2GK4bz77/WaL9A2ZNhtaGGWeCvwKdPY9S/cBWYBNmh+mQk9ZTadZvLWA4FUtjoOiu2JpG
	 aWWpBaNksbJSYGl7rrBUlM/pki99uKjVUE8tnf8r1e5PFsWsx3/8+E64QDCKm6qaaA3H9
	 /dM/Xklb9NYwW2EAZOGnlUJWsun01JQHBVQu+insPildwPYwv817Ewn/1sGiueSzTD6vS
	 9yQDLqibe12J+SdV0z3N2dwMMuvqY/JtMRyRrBlk4zue3dXdRVTM5x8DF3+Io5KP6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996962;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZHSN49P1Rdae+DBOUIz49n+naWNDVW5u0CokN7c4FSk=;
	b=WQcu+pxKAG82KXrfxK5+AXD7yh0FkPPX3Y1NHesaouMda9uCQJ79j2nrVx1Q08XSzDKN
	 QxPRULXutdOOl0UWHe3ntAgl8VfgNoe9zvNYL9K5xwy0YnLq9YYKQcjRzvpQ8PHwZ0GZn
	 WmrqbdVO4Xld9vhgyb5P3wH7SlX1ds7lvz7SsTMJN8yOPrxdPOgaUb/YwHNpF9seByZEO
	 WnsxLNZ5Ik6tv0Bj7TbBYXBVsTks8TRGlRbWiF7JwFfM+hL1RWZb2TBhpffuoefYlP085
	 ltEEocELvEWOJOTaXANpHKqguf4HLsO8BoK75lf1qNPe69cREJav2aDTJDxn+CTcISQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8YMdux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12B6606A325;
	Fri, 11 Dec 2026 13:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8YMdux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55B41F00A11;
	Fri, 11 Dec 2026 13:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996962;
	bh=ZHSN49P1Rdae+DBOUIz49n+naWNDVW5u0CokN7c4FSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sq8YMduxII2/eC0QPkd8lOT7oQgDhWkwwTahPPxC06HFfzyjlyGiJl4Lkb6hiBOrH
	 JIQ5Aiubh4+VJH3pMp3eRSRvyjpKkBNhIsycXoshAhydHlo62OBJNvNHYh/pgnPqiB
	 YiulRs7Sw2OcASjy2XPGkWzpk/KINjF1/gUuBR5K44wLExQPHXukpAeYPKPxSO86TP
	 wN6HOCk7vSx0SXiYy4R6qNHw1GPqSdmOyvXjeM2qsAMWADAiawE4iwAbwVGZYFhcix
	 Yf/NhSl+5mC8rnrQqXSn5xal+nxFRhS5/+fTGW7un6cMqD2dlqZXaw8EBkABzlDbx3
	 LZfBdwMfxVwnQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Cunhao Lu <1579567540@qq.com>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] can: rockchip_canfd: Initialise timestamp delayed work once in probe
Date: Fri, 11 Dec 2026 13:47:44 +0000
Message-ID: <20261211134857.3855305-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211134857.3855305-1-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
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

On bus-off in hardirq context, rkcanfd_chip_stop() calls the
asynchronous cancel_delayed_work() on priv->timestamp.  If
rkcanfd_timestamp_work() is concurrently executing and re-arms itself,
subsequent bus-off recovery calls rkcanfd_timestamp_init() which runs
INIT_DELAYED_WORK() on the active delayed work, corrupting the timer
wheel.

Initialise priv->timestamp once during probe via a new
rkcanfd_timestamp_setup() helper, and stop any pending work
synchronously at the start of rkcanfd_timestamp_init().

Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
Closes: https://sashiko.dev/#/bug/linux-57c7805f-a469-4fa0-8995-b51e7fafde50
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/net/can/rockchip/rockchip_canfd-core.c      | 2 ++
 drivers/net/can/rockchip/rockchip_canfd-timestamp.c | 8 +++++++-
 drivers/net/can/rockchip/rockchip_canfd.h           | 1 +
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 37c1c22c40c9..3d9ef1bc0aa5 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -929,6 +929,8 @@ static int rkcanfd_probe(struct platform_device *pdev)
 			priv->can.ctrlmode_supported |= CAN_CTRLMODE_FD;
 	}
 
+	rkcanfd_timestamp_setup(priv);
+
 	err = can_rx_offload_add_manual(ndev, &priv->offload,
 					RKCANFD_NAPI_WEIGHT);
 	if (err)
diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
index 72774cd2f94b..85562fa8f097 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
@@ -37,6 +37,11 @@ static void rkcanfd_timestamp_work(struct work_struct *work)
 	schedule_delayed_work(&priv->timestamp, priv->work_delay_jiffies);
 }
 
+void rkcanfd_timestamp_setup(struct rkcanfd_priv *priv)
+{
+	INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
+}
+
 void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 {
 	const struct can_bittiming *dbt = &priv->can.fd.data_bittiming;
@@ -46,6 +51,8 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 	u64 work_delay_ns;
 	u64 max_cycles;
 
+	rkcanfd_timestamp_stop_sync(priv);
+
 	/* At the standard clock rate of 300Mhz on the rk3658, the 32
 	 * bit timer overflows every 14s. This means that we have to
 	 * poll it quite often to avoid missing a wrap around.
@@ -73,7 +80,6 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
 	max_cycles = min(max_cycles, cc->mask);
 	work_delay_ns = clocksource_cyc2ns(max_cycles, cc->mult, cc->shift);
 	priv->work_delay_jiffies = div_u64(work_delay_ns, 3u * NSEC_PER_SEC / HZ);
-	INIT_DELAYED_WORK(&priv->timestamp, rkcanfd_timestamp_work);
 
 	netdev_dbg(priv->ndev, "clock=%lu.%02luMHz bitrate=%lu.%02luMBit/s div=%u rate=%lu.%02luMHz mult=%u shift=%u delay=%lus\n",
 		   priv->can.clock.freq / MEGA,
diff --git a/drivers/net/can/rockchip/rockchip_canfd.h b/drivers/net/can/rockchip/rockchip_canfd.h
index 95bea9bfd8a2..dabd0ca9e692 100644
--- a/drivers/net/can/rockchip/rockchip_canfd.h
+++ b/drivers/net/can/rockchip/rockchip_canfd.h
@@ -551,6 +551,7 @@ int rkcanfd_handle_rx_int(struct rkcanfd_priv *priv);
 
 void rkcanfd_skb_set_timestamp(const struct rkcanfd_priv *priv,
 			       struct sk_buff *skb, const u32 timestamp);
+void rkcanfd_timestamp_setup(struct rkcanfd_priv *priv);
 void rkcanfd_timestamp_init(struct rkcanfd_priv *priv);
 void rkcanfd_timestamp_start(struct rkcanfd_priv *priv);
 void rkcanfd_timestamp_stop(struct rkcanfd_priv *priv);
-- 
2.56.1.987.g2ec0ab4260-goog

