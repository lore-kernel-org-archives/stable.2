Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036526;
	b=lr01Anx5Xrda3sqwb2oI0quxIpTRPvrTcI5iME4I4A196G2aXhMMMFV4QsLhoxGmXQaT
	 vrPyTYHqE3rdJEpmgIg9ZRZO4vlBp/Dv/i69ECpKsjljdlf6oyCAFpUx1hypwGB1v+pbJ
	 RHT7CjAGjaDVPP6xTwpvtlJzf0oy+lswQe5RT3vrLLtt7NWnVzypHau0rDRPHK+O/8q/p
	 Yr32tXURa6enKGJ/Djr7t8vq+HAxay8CL9D0RSM0bNa0MfFcYknLNtxmf5soo6+dXcKYJ
	 ysJ3Ige5y1fB6Virgn53N6k6H36cf2AzPc3R9FlTerHfknDguOTdAJmo67uZj5eFeLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r/xfcVkSSJj62DJBvp2DPK39ySLiOUlOnaoHm4WDtkE=;
	b=fyHtVcOgJMqeol+7BKBHeHawyk1yXbbr7BQyd+ixf71JoshSMmwDerJ2q1u+thpZwlp5
	 fqKmyS32DUuK7MDqtRtpqfsTQ71fcuxtncZbJ19EtdaV1FABzs7+vMC8dM9mw7O7xPvpU
	 n4xQuOPw7xFs9r2rF2U5oDabOwAz4AM4BUiRkl9Ff34T4olIvE5ql16TsLbpepBPMMhE/
	 C+wD5cSJs7w+vq+/C+JUAyTooC8r64lw8sG3Bx1Qt/fgg9Z5CNtaXTjqIS2R8tVZWNQCD
	 zs3o8qkIpPcX3/yC6t2eF6Rs0EJaZiootgphsjF30z8nSZ7BlB4mvXEyG0wOuWoT9hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bictCcvs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E8D606A31A;
	Wed, 23 Dec 2026 14:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bictCcvs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2EBB1F000D9;
	Wed, 23 Dec 2026 14:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036525;
	bh=r/xfcVkSSJj62DJBvp2DPK39ySLiOUlOnaoHm4WDtkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bictCcvs6PynEoGdUsqbjKMxqgHZUGLS87OFqzqPFkV7CGlHs6yCYzCNcP9w0k5Ct
	 mDrH7LnFZqulAWyp5z6CoPQaooOmfPtub//uV73P17ahRKMe1S6TJb7T1BaykJ7qLp
	 +dPiulfx7bUp4OTWla0ItPFbeZsV0Ov1kcnp06+gdWuYcRG148Pr70abc/CpzLZRK5
	 T3LI0v6DIp80tqsb7WpkXvnBv9WYxzn9mU+n6X9opZe6PbaYGlCE2TJvWDVdENvFeb
	 895ZhUkW5frcJYNXDs3jc4IDez4q9cCD37hH7H9XZGV/Fm64HfMUnmoxvXIcvZ2AZO
	 SL9yieCz8r7aw==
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
Subject: [PATCH v4 01/10] can: rockchip_canfd: Initialise timestamp delayed work once in probe
Date: Wed, 23 Dec 2026 14:33:46 +0000
Message-ID: <20261223143500.2034586-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223143500.2034586-1-lee@kernel.org>
References: <20261223143500.2034586-1-lee@kernel.org>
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
subsequent bus-off recovery can read the timestamp register while the
core and APB bus reset are asserted and then run INIT_DELAYED_WORK() in
rkcanfd_timestamp_init() on the active delayed work, corrupting the
timer wheel.

Initialise priv->timestamp once during probe via a new
rkcanfd_timestamp_setup() helper, and stop any pending timestamp work
synchronously at the start of rkcanfd_chip_start() before
rkcanfd_chip_set_reset_mode() asserts reset.

Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
Closes: https://sashiko.dev/#/bug/linux-57c7805f-a469-4fa0-8995-b51e7fafde50
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Move rkcanfd_timestamp_stop_sync() from rkcanfd_timestamp_init() to
   the start of rkcanfd_chip_start() before rkcanfd_chip_set_reset_mode()
   so re-armed timestamp work is drained before asserting core/APB reset
 - Rebase onto latest linux-next

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/rockchip/rockchip_canfd-core.c      | 3 +++
 drivers/net/can/rockchip/rockchip_canfd-timestamp.c | 6 +++++-
 drivers/net/can/rockchip/rockchip_canfd.h           | 1 +
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 37c1c22c40c9..cfe635d36e22 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -264,6 +264,7 @@ static void rkcanfd_chip_start(struct rkcanfd_priv *priv)
 {
 	u32 reg;
 
+	rkcanfd_timestamp_stop_sync(priv);
 	rkcanfd_chip_set_reset_mode(priv);
 
 	/* Receiving Filter: accept all */
@@ -929,6 +930,8 @@ static int rkcanfd_probe(struct platform_device *pdev)
 			priv->can.ctrlmode_supported |= CAN_CTRLMODE_FD;
 	}
 
+	rkcanfd_timestamp_setup(priv);
+
 	err = can_rx_offload_add_manual(ndev, &priv->offload,
 					RKCANFD_NAPI_WEIGHT);
 	if (err)
diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
index 72774cd2f94b..2be030f857ff 100644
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
@@ -73,7 +78,6 @@ void rkcanfd_timestamp_init(struct rkcanfd_priv *priv)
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
2.98.0.rc2.307.g244b56dba8-goog

