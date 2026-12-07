Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640882;
	b=oiIqHZBUrUaU2griKo5wGlXacjR/A7P2rkH8Ei6kSNVRlE6iZ2JmgHDR1ntLITlnIiqY
	 Xehg+yRCgFxSrfa+ft8YcMSsHTbjJ/PPilRuDduP6qPsYSnLCGrCTEJv+8y+pyyljfCIZ
	 iqETcKqd6gZYUFo9JICbZiRwFkUlV0UIqg+LKo3WTXij+vzemTuxe5ik5CRbLNwkIFezv
	 Q2SYqmU9+crKZxasY4xEue8ymw7olC0L7KfjcLASEm2XSlAJUw714gZz6pLAsCj4t5vvJ
	 klHUSXGSmidvsJjwY2BbdmYsVw9hoBVPNfYrJtdbL0CJC+QzphG5cr+e0XFUo32ABdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640882;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MXWuJjEIt4xW6FSQI9KySe0ILXJDyJ7KA1qFhaDlOeo=;
	b=VV+CfEx7bnISPPOAUuElqkhk9czRlfyqS/gK1MiLAp98EoVtFjZAWG4mZnucLCV5sFFn
	 g4HzLCSVY/hjL9wgE3JXXGtKJtyaKA1Ulgf2Ikn7EAGJXhx/7X4M9+GIn6EqMLBqgKJ+W
	 FalyWWak1wH3oeKA6BeFe1k7BynRV6zqQH3yWGkoZLfsDxfSAN9gzOejGyQvT8Y+VMA8M
	 G/fMc9SiR7KILnv33R8i2u8eu1N2YePLnQCfuFily9B1wzyYzkp3KRFYR/+WIbA6V/FGC
	 Yqx9BlfMC3INCpMsxh5DDydMXcGEMU3yz6t4iExEJS/+mkvdu3WKEpCH6hB2PibA21A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f2ewQil/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA97606A322;
	Mon,  7 Dec 2026 10:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2ewQil/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796640882;
	b=blxhjDIcXX5IOgRIz/0ZknDVE6W2JAEAu4zX7PwVBRgIGAs1rtzNrhqRaR9w4Umw2ZWO
	 PnH0xZaDclhqrLpvfixBZQKPS6z+DSoRfhSGVNUkXoJZMja/PaEJG4UzAKOXUv4jk3/Yf
	 1v/8zsYG3/MumR7vcQWQBvChCARAinFYBuZ4QZqs6YoWTS+I2cYoC6ze6RVYLp3NqdJ4G
	 4oiaK2a/ARLFGt+7H54mtqy+zF2Yq1bhxVb9+IdfadWTuZu0PHuJRkkVBGTDceXX7/N26
	 eaqFeY5zpXcTkzut6yRgL1dTDJ1WgIS5iHCfuVgb1mWx8DnUuRuW7njUzEfNQf7w9SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796640882;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MXWuJjEIt4xW6FSQI9KySe0ILXJDyJ7KA1qFhaDlOeo=;
	b=Cfk3Pu0MeKFF/90qWAixU+ZWKamsuSvbAO69H8OpnyKTonZVPZWeo1iefkdig9ZeIehz
	 ZngX2ZKyk7nVj7mng8VI2dMdNPrc9XEqnVCkzhTJ9DCfoCSVm72gC2amncWKBmQfr1OKf
	 wLmPTnj2L362IkKr7D96pu+U/lXXLtpKdgsP3y09/5DRKWZZi5KvBtFMmnJjTZNO4YV2M
	 IVZh7EZrt/v8Ci3vLUypScHN0PzUH2lqWuc4mPXFRKgW8uG1YQpKBquowTxsbBjkevNRx
	 BL5gJhbdExsMzOBFIffh0VKMFW8zxzZqPcHniHlA7z+/0a8Hh6dXHSGBaifSi+MfWbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC1FA1F00A07;
	Mon,  7 Dec 2026 10:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640882;
	bh=MXWuJjEIt4xW6FSQI9KySe0ILXJDyJ7KA1qFhaDlOeo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=f2ewQil/DrgQ5Kbu8s0oYZra4yCz4SpgzUidheE/2mRGxghKb8GWcNc4obE7ptuSZ
	 Uw1yiwv/yM2uc9f0XqUHboIkKcn/mbwM0uTv98ViQuYOJhlDoJ7LaLYvqTD/mZSOQV
	 4NrFDHdDPbpy+3T6p2lSu/zDZ2lIACnkQmWlGWoQea+nEqsz+hZpMkejj2WuzfB8b5
	 azsFaJQchj4vUdLLdLHwf76sJWT/nIaU+IY7oQx06JUlKZJLwUJV9N8QqCgI8ue78x
	 FpQocfqkB9ibv5DkWwcHF4PAAwG9MVrCSjKPizNd3skS3mu7OJOreg1wzptU3y9gFa
	 3rWfPWHYHNyag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BFA650C5B;
	Mon,  7 Dec 2026 10:54:41 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org
Cc: jthies@google.com, akuchynski@chromium.org, groeck@chromium.org, 
 chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 1/3] platform/chrome: cros_typec_altmode: drop lock before
 typec_altmode_vdm()
Date: Mon, 07 Dec 2026 18:54:40 +0800
Message-ID: <20261207105439.380-2-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-1-luob87709@gmail.com>
References: <20261207105439.380-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796640879; l=2832;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=+w4h5hmEWDxaBHjEykGHrLpBAUHvp+tVFip1+MJutQA=;
 b=10tfVU4IWFLxrYnihK8V+g+Vs3CVn201PiVms4PVbVRtmG4AVyVdT28bgOGMfWHRDMFuo/+sP
 HI4c5H179T+CG1C2RczkoH5bzagPwgWOr9JRaaZVNI5y02ZipkwN7sp
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
which invokes the partner altmode driver's .vdm() callback (e.g.
dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
&adata->lock.

This creates an ABBA lock inversion between &adata->lock and &dp->lock,
caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:

  WARNING: possible circular locking dependency detected
  kworker/3:2/60 is trying to acquire lock:
  ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm+0x2cb/0x650
  but task is already holding lock:
  ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e0
  -> #1 (&dp->lock):
         dp_altmode_vdm+0x64/0x5b0
         cros_typec_altmode_work+0xd4/0x270
  -> #0 (&adata->lock):
         cros_typec_altmode_vdm+0x2cb/0x650
         dp_altmode_configure_vdm+0x144/0x1f0
         dp_altmode_work+0x60e/0x7e0

Snapshot header, vdo_size, and the single VDO word (when vdo_data is
non-NULL) under &data->lock, clear the fields, and unlock &data->lock
before calling typec_altmode_vdm().

Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support")
Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/platform/chrome/cros_typec_altmode.c | 22 ++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platform/chrome/cros_typec_altmode.c
index 0d06fb2..a93f80f 100644
--- a/drivers/platform/chrome/cros_typec_altmode.c
+++ b/drivers/platform/chrome/cros_typec_altmode.c
@@ -41,18 +41,28 @@ static void cros_typec_altmode_work(struct work_struct *work)
 {
 	struct cros_typec_altmode_data *data =
 		container_of(work, struct cros_typec_altmode_data, work);
+	u32 header;
+	u32 vdo_data = 0;
+	u8 vdo_size;
+	bool has_vdo;
 
 	mutex_lock(&data->lock);
-
-	if (typec_altmode_vdm(data->alt, data->header, data->vdo_data,
-			      data->vdo_size))
-		dev_err(&data->alt->dev, "VDM 0x%x failed\n", data->header);
-
+	header = data->header;
+	vdo_size = data->vdo_size;
+	has_vdo = !!data->vdo_data;
+	if (has_vdo)
+		vdo_data = *data->vdo_data;
 	data->header = 0;
 	data->vdo_data = NULL;
 	data->vdo_size = 0;
-
 	mutex_unlock(&data->lock);
+
+	if (!header)
+		return;
+
+	if (typec_altmode_vdm(data->alt, header, has_vdo ? &vdo_data : NULL,
+			      vdo_size))
+		dev_err(&data->alt->dev, "VDM 0x%x failed\n", header);
 }
 
 static int cros_typec_altmode_enter(struct typec_altmode *alt, u32 *vdo)
-- 
2.43.0



