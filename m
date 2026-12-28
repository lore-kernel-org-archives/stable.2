Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472818;
	b=oO2ACzcykraldjgYFwVwQEQ/4xm3aIlNnmvJZuk8ZAJ7E7XSDpuGqIe/LZc/7phFENSZ
	 yOXIB6f4/zERX2cOf2g0ZGPXjzaPrKlo/h8OjspFb28SGa5sxDu4TuasHnZ8v/VRanU3W
	 ilDreay/gJkePSBMju9Ab/FgYWuuCyKNz2aywc5qZbbQtLips5g3YFbGSES376zi2QGo6
	 0V56p1Wq1bmYPJE0Kt507P9bGxn2khh0dNkFl2YNU5ao+0xc/ZYxhxf0jiOnsP8lQvUI/
	 mS6jPU8ctmIQZlzmd2NKJRPocdxfvEIrl/ty7uT78QF4d0ao05j274OzNOnuPLYwgMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472818;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DuFT5RPPcTJ19aJx0bwHd60iMC4XsZkg/2wjKImUzyY=;
	b=1YhNvvJIcKcIUWEapLzbJ39y5Tw2+5ZNKLURlvDj4AGApt5pi1P8CUB+g2z74QgtjPYG
	 BEilI0glLeS0x4IjYSCpiPvEnkL9JwdDF0gF8nk89urSWiBvprpOBE+Apjm9ELI7EiDu7
	 bgLAl1kgYVF45UpsjrvPAdZN+AEr2N/0zgqwFc4yo9era0t8NKioyD4oa9LatSdxZeFbR
	 05JOcSuZsia/+7wrTmyRMtnr+wngqFvMWaXNl0sBu0kTs+TxnHJOA3GaVZRyiHW4YVmLk
	 kbIP8VtepT8l52oO8h1RCLognsGRoYgQKqiFBv5y2AL06MzJzf5F5VHo1tcYflzdPlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVgJ5pYz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F37606A68B;
	Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVgJ5pYz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472818;
	b=v8qaBisDYvHfUBWnWM4NgyZH3ja+KV7B33hLUMfqSYJVjpn+arEay951kUpzD2f8mOBh
	 AX/X4bYM/CMvn7e4MnZLFye5TEOrfyYRr8OD+udH5dvIjdr0m5EuES3FUjlCD5laTu368
	 S718S3EqUI3ZNIeaUPvhuQlMnbiGnhizd2HVFB/fM4JzZ9dR0tTrfgmiN+DlwkcEaNgcz
	 K5hQuMfx+DSRcxFonQgyxywP9+GabOk42OizvvuUZTxAhidX8xCLpbbOI8B510rlR96mY
	 FcZ/JMt+BHBCBcbn9KPbx/HtjQRs59y2+ZbKjzCoM59h3109sc5Kv8N2835gJGg4b7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472818;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DuFT5RPPcTJ19aJx0bwHd60iMC4XsZkg/2wjKImUzyY=;
	b=yyP70gypVjJchj4ZCYgKhlrWzA6N1VohLafimMZbtGVu2IyZMJO4L7W3bBUsVTBIZ6O4
	 qeRo4RY6rNGmKmgytELSjD684GQBPwsd1W5nDyIK31Lyqu8rLJQoLIXy5UY0Yko5Q/Jp8
	 ytDSyBWN6MsRumUxTgImE9em3neJSR86Tof4ch3SOhJ+Uxjq//ZWVVXn+/S2V7E1lm/2N
	 8FKIGRJYgmtPF66DAEWSPlUbrwjRaeCGKBuOXJIhibjBJGaUEK+Mq/KGLNOMLOfesZdhE
	 52vjfHoAlRneWHNWGVCLZS+rxwxRBg1QfW/Jg0Ye11Ls515xIWq5095o0aSTctT3lfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD3CF1F000DB;
	Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472818;
	bh=DuFT5RPPcTJ19aJx0bwHd60iMC4XsZkg/2wjKImUzyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bVgJ5pYzWwgq2h05gzXdjs5Ve8wea7J7TwTO+u5PQNgIvTWwZxi6m6RZomjaFYkzf
	 dD43utC94ywoGdL+FEY32N4Yf70q7eVAFRrcsAIOIyPEew6X9LcOHSx5aepnA5y3Ok
	 KQEG0ALqU8QNCHHLr15iY7sSAae8oPsP68Tyyy/M6NcIWn4XhkRHDfkwMdCNw7Zdo2
	 YlryuvChSnaZ5/vd5+vKizHLXPWRn1ynioHy951YcN1O22MylHIY/O/9KCHH5RA23g
	 aW+hm2F4cgjF2jDRXcC1ed/9jvUQfgRpLB+jQoocmNxQuo1u/6F6/8UebeBbnclA+n
	 Jw8jvnZIlutSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D01D583B1;
	Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:46:57 -0600
Subject: [PATCH net 2/4] net: ipa: Clean up the right channels when
 gsi_channel_init() fails
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-ipa-four-fixes-v1-2-644f89377e7d@gmail.com>
References: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
In-Reply-To: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472816; l=1774;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=lLhGpXNMf8Wnq3YNjYV3cARFYq/rSgXuSB+ytDnW8bc=;
 b=gNRCz+sHFiXB7Q78wndSYp7Pu6JsDqUUyVAseGg6BCpOLdBH0cQveLFYLLeJUin54wQf2zsKk
 xUJdsjKQXl6CxZjjyXLRVOblekRjcGB25GDrJ1easZBccpfLjr3NzpL
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

When the initialization of a channel fails, gsi_channel_init() walks
back over the entries of the endpoint data array to clean up those
before it. It indexes the array to look at an entry, but takes the
channel ID from data->channel_id, which is that of the first entry, the
AP command endpoint. So the command channel is cleaned up once for each
earlier entry, which frees its memory more than once, and the other
channels are never cleaned up.

Use the channel ID of the entry. Entries of the modem must then be
skipped for every version, not only when the AP allocates the channels
for the modem: the modem numbers its channels separately, so its channel
ID can be that of an AP channel, and nothing was set up for it here.

Found by reading the code.

Fixes: 650d1603825d ("soc: qcom: ipa: the generic software interface")
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/ipa/gsi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
index 624649484..59388047a 100644
--- a/drivers/net/ipa/gsi.c
+++ b/drivers/net/ipa/gsi.c
@@ -2332,11 +2332,13 @@ static int gsi_channel_init(struct gsi *gsi, u32 count,
 	while (i--) {
 		if (ipa_gsi_endpoint_data_empty(&data[i]))
 			continue;
-		if (modem_alloc && data[i].ee_id == GSI_EE_MODEM) {
-			gsi->modem_channel_bitmap &= ~BIT(data[i].channel_id);
+		if (data[i].ee_id == GSI_EE_MODEM) {
+			if (modem_alloc)
+				gsi->modem_channel_bitmap &=
+						~BIT(data[i].channel_id);
 			continue;
 		}
-		gsi_channel_exit_one(&gsi->channel[data->channel_id]);
+		gsi_channel_exit_one(&gsi->channel[data[i].channel_id]);
 	}
 
 	return ret;

-- 
2.43.0


