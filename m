Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796792554;
	b=yiMAPULD1TxUxOV7XsgP0+9FeCIr8/LNGKPaiDilvbKZj4Of3OjqHQ5mi3PaKHs9jLwV
	 9eyS9mZuS/qX4N67Ctv+sFhRitdvXFTxRH4XVuOcoCUEN9kMgZkB8jiZEtBQSmvHlw6NJ
	 fa2kCap1t20uxY36qCsVsmXXjesy9ihTYzdC6Y7kokdXQ2/mqo55OzEDq6047qaIcItMj
	 BMlOQtiDvdg2fwqKUtjtEOIzXcXBVgcsJJJfAIGmJ0+F2KaaqPg/98z0hqA/oRRhBjwRV
	 kTkiv+XtbWwnnKTEY1oFbP2xSgUFrZwKktklLB6MFzzxJJZ8s6iSGsnXzTZu3c5xNxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792554;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eEJp0ItN7UOwmAU06p4ZzH85Z0ccJJfaQLnmJrC7iVo=;
	b=OHPPf1vGrDPWTxKn0XNaF/zw6zGjgci1v50nlD95SqYjWa7tpfByBDvdGJb+Z43jBMOL
	 MXtEOXkPpqan8wMQF4LkakVtAKURqOXkQAdI/tW9COeOgo+lN7dDpdSIo7zUWlJ16vnUn
	 sk1WUHBqZjcFM+1UwkhfyJBfPW4Ma+8R5cA5bBWCHkegbvFdMdykFUuLKyMS4ukRXbcTj
	 GGmO67h3zD6ia9BCe9zcfesyeYZsSW9PMT+8DWxJwYj39Bf4NkdvMuKsa89tZ13Jn6TNt
	 Bcj4X6qHciIc5IQ+Tytyn8HIiQJ6V0KKVmZSyzL6rwA47gSO1fa7wpTMdfEL1Dkg7XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7sf9XQb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BBD606A31D;
	Wed,  9 Dec 2026 05:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7sf9XQb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796792553;
	b=adyiNhlCjSWg0dVHLuRuiZoZMoqwPnmrME3aQMIPpcrf3S836DoCMmLZtkLkx1YlpTje
	 CWD6sWcxju/R+F7tyHb9kub6kBc98syaCI/nPycpsxK5MN6HlFlbQHgYlKTiRs2GqJks3
	 tYg/RE746+VruWauyVkWJkgiLhfUruNB1Q8pAAX5/baIKgMLyfuSZn2Te+LZ7ShFUjYGe
	 hwyOJVCtU8M/OeaGa6RFLfC6vAF2hR9uuwCTZpKo/xoEP8RTY9GXU89D2fbUv6UJj1tcH
	 RUnI6IVaelvS2oJ1nZc5muAIh6FseF+T4jRmUBk7Z9fh48h1LRW1qi3CesP00zkR8oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796792553;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eEJp0ItN7UOwmAU06p4ZzH85Z0ccJJfaQLnmJrC7iVo=;
	b=MtgLiaSF5yDzu9iKqAfA6Y3cCgPPyBqRDf70TRSEWuRDzwjOLLXrlZ6T3VZWz0SkQO13
	 HJQv2gdXPFiB0gxg/Jxw2SEiDGiVaQZQk6gViRtDqEUozjzdPvyT3uV5WXjA946fSqdx3
	 M0j+6IGOoGXcI6UeaMPkbfr5m+N5hy5g5bWz9h0z0FVmVCUd+UhUymz9z9vaAZwQzLI0V
	 I7QGyzqSRLr0UOIQe27RqU+AQ3Rl7USRQh2iV8UqZVhD5C+746+OLa2tEPdt1wTIvIHNh
	 LaUWfPX0Ma4Eu2zB4S3jjbcYNiajbDnrMApIohu2F1hZOW8N9QG6P/xfVbDAzio5pEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 441D51F0092B;
	Wed,  9 Dec 2026 05:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792553;
	bh=eEJp0ItN7UOwmAU06p4ZzH85Z0ccJJfaQLnmJrC7iVo=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=X7sf9XQbS9/MjjK+umx895O80V2R6HuBhDE7mEmdcB2pAf9oCBv9/Md39gng0q6wu
	 Rs+JfexPc5PQkc0ZHn2itOkUYR21iyvpgIIgqBk7BC0iOqKc+eWXliHEAQeM7FnSGv
	 WfoIRIVqNuA/aqRcVqosrovuTQLNSyENordZV+iGOv+lBObjSZErWq40ynejQPRd7d
	 m1fKITSmc8WXhB0jmLAL4cY8UV4v9/X0fEHMu0ozOvxCiTEpySHrTDaBu6O8x1onb2
	 VXYvGt3rw/vcd346ltYQIJeOc9EjmdX64FtwV1skjt21lrNTLpVaojyhFZy9RsGRQ7
	 i309kMuPe70sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9925E5170A;
	Wed,  9 Dec 2026 05:02:32 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Benson Leung <bleung@chromium.org>, 
 Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, 
 Jameson Thies <jthies@google.com>, 
 Andrei Kuchynski <akuchynski@chromium.org>, 
 Tzung-Bi Shih <tzungbi@kernel.org>
Cc: chrome-platform@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before
 typec_altmode_vdm()
Date: Wed, 09 Dec 2026 13:02:31 +0800
Message-ID: <20261209050231.387-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796792551; l=3421;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=Jxh3s5UrcZCuMms2bXREydkCJWIX0P18lfr0n0EDeGA=;
 b=1bNyKZk1O7HsJOWaGo3GaYC3CEaCGLYzFQzeU5XgLgGuGviramCo8cfu4pPURXsuAjlKFeDhy
 IxfrG+HjXWHAsFaV1vhSwlHtby65bALje7p0Ky3FfZRRRyt7PB95UPl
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

Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
vdo_data is non-NULL and vdo_size > 1) into a local stack array under
&data->lock, clear the fields, and unlock &data->lock before calling
typec_altmode_vdm().

Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Drop patches 2/3 and 3/3 as partner altmode work teardown is already
  addressed by an existing in-review patch.
- Copy VDO payload into a local u32 vdo_data[VDO_MAX_OBJECTS] array
  (clamped to ARRAY_SIZE(vdo_data)) instead of a single u32, as suggested
  by Andrei Kuchynski.
- Drop the unrelated Fixes tag for commit 3b00be26b16a and keep only
  the Fixes tag for commit dbb3fc0ffa95.

 drivers/platform/chrome/cros_typec_altmode.c | 27 +++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platform/chrome/cros_typec_altmode.c
index 0d06fb2a7d0b..f94340b643f8 100644
--- a/drivers/platform/chrome/cros_typec_altmode.c
+++ b/drivers/platform/chrome/cros_typec_altmode.c
@@ -41,18 +41,33 @@ static void cros_typec_altmode_work(struct work_struct *work)
 {
 	struct cros_typec_altmode_data *data =
 		container_of(work, struct cros_typec_altmode_data, work);
+	u32 header;
+	u32 vdo_data[VDO_MAX_OBJECTS] = { 0 };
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
+	has_vdo = data->vdo_data && vdo_size > 1;
+	if (has_vdo) {
+		size_t nr_vdos = min_t(size_t, vdo_size - 1,
+				       ARRAY_SIZE(vdo_data));
+
+		memcpy(vdo_data, data->vdo_data, nr_vdos * sizeof(u32));
+		vdo_size = nr_vdos + 1;
+	}
 	data->header = 0;
 	data->vdo_data = NULL;
 	data->vdo_size = 0;
-
 	mutex_unlock(&data->lock);
+
+	if (!header)
+		return;
+
+	if (typec_altmode_vdm(data->alt, header, has_vdo ? vdo_data : NULL,
+			      vdo_size))
+		dev_err(&data->alt->dev, "VDM 0x%x failed\n", header);
 }
 
 static int cros_typec_altmode_enter(struct typec_altmode *alt, u32 *vdo)
-- 
2.43.0



