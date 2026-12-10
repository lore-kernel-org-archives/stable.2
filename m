Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870158;
	b=xEyC9qnhM3ysnSFEggCLO2DQ6jBSVE+zOxgxW2nKqScXOlplopVOP4DiLEveSckcullE
	 8IoeSHjx01MUG1r+V3ELCpgkyk3aScx+TiC2HNJkNS85DELLyDHQUG3f8vZnHy/YHFN0J
	 fG9JFyS7+BtPhuywmORkB0F8HFAvyKjyXPC80IFCfcBDfxRicUXmvuN7Le8vapJxHkHJt
	 4kWEGCcd7QLWrQcV28TIOz4VVrOe75TEbi1ciQfpcm5vvFWNFqJDSry0qMjwJnLWmKnTA
	 9EpF/0JOd3rbG4TAqC16cqbZkkheqrTv7gYV5RHNZr+ttVFMxGM8PezSNIAf1XJ0opg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870158;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m2FeQ+RuMyvcWLWRdYfFAxyAh1FfbFiSZHTusRoESFU=;
	b=Wk98rDN+FtCHDcmRwWgbW91P12HiagUuaaeW3TW5LPCf4lwss2UMPY/XuBygchLV9zQk
	 eGXAvcc+B7nsp8RIvV6gl4OuRw1QzYXLrt8LNE6/5bFo0I4bEBbHeGxRpUbhpbUTqbRKT
	 rQgeKP7t0MNxKsRaQ/XfrFI46XU9P4B3rY3GzihPzTfpGmZYf899Il9sIFymbQaFg3jGo
	 fkIoTp2yoONSVX4MTQmRTMhznKcVuWR1n24C838nUEpWl4p5jnE820H4M3qPirDRIVMTA
	 O4kzIIaoU5G94kpoPaMgsQrxFhH3QJMY/Xbn2tTgVarqyVaaQRtnief73vkwM6beIww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpwC41ea;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FF0606A32D;
	Thu, 10 Dec 2026 02:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpwC41ea
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796870158;
	b=2QRHEwIfvEp/AZmDuIkYPqnmwSzCU9jJFSKYQPn21JRH/aKBh/IDrvXVxcDIPBqFoX5y
	 dwIV+stQ+lE4KNtPWKdex8Ze0ZCJCrer1EmPZRB8v1GTh8jEE3lzaw0lpZ4HAVuv57nIC
	 b923USNIgGAg/0bWH/HGvFR2CiQUTDYRgMgBzABh/lS0LbqIdqBobBaMTaTAWI0GJaw5p
	 fAEASojYf1VZoUFVJ89AoLlwd9ngbmPlvsvMK6EzW2yiWWRkRfU6hrX3nf+SFK39CSZUe
	 1470KaD3lriylkaZs/71Mq8i3JHu3GdDRf6ROIZWXcJzrNVhqbgWzZAdo7Vy+ktl5RQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796870158;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m2FeQ+RuMyvcWLWRdYfFAxyAh1FfbFiSZHTusRoESFU=;
	b=aqjIZ4tQx9EuO2zfPmD+Qbt6aNLkvJ3XXFggoDQzng4aE5u4CJ+/fA79Vcivnb4hmfOH
	 181s3N4J6g7V1wiM9COQQ3fiaj9QrtIjamtBkRRY4Jl6tlRPDJPPnlZDaoBmJ0eiHCCCn
	 LK2b4rgJy3DsIA71L5G8NCiyd0Li0mjIMmoRbWMhfzklKhKsnAxcVS6RaUNAa7BiGMG6H
	 gElE10sYxAtGYVFryhKAZgtM6TPV29cKiX2rBQz2VxsLFoyb8M1QlPqASRBMaKIZ4OlzG
	 9NK7QdE6I7yF0UdZL4ED6iAY9fXPY8rwkJ+CyDVf7RdUln75s/Fu7IQ3f0deVg7m8uw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02E2E1F00A06;
	Thu, 10 Dec 2026 02:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870158;
	bh=m2FeQ+RuMyvcWLWRdYfFAxyAh1FfbFiSZHTusRoESFU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UpwC41eaDdrozVxjdqTecsBdI+MFr3/WKi8zshbmWWc05A4p7cnwGHTRud3+A+tDJ
	 pbLlvc1vcLVj3Qq281Tm8YoVoeEp9a0g26nwClD6u9eDg6f8c0S3Uomum/NRA/JM3E
	 9rRx+C1ri789ga5QDMA95eliI/aDJL0FbmJCKfhSUEVM5BMPmnUA4YZAODZz2Kb/3i
	 mmtwi1CE9S6aAN+UihwaawLJ1vmTiDIVa3Y5jqRYynYnLVfMzZGlQAz80xvXhD5ngD
	 XiRUZw9E3ME0EDVfjZHlwUGybZtjP1Y1CtlOch3CFdqW5OFlBh9RpOAJWcXxCQx3UE
	 iGuaIaeBVc1ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 82EFC51D2C;
	Thu, 10 Dec 2026 02:35:57 +0000 (UTC)
From: Jaroslav Hejtmanek via B4 Relay <devnull+hejtmanek.jaroslav.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 02:35:58 +0000
Subject: [PATCH 2/2] wifi: mt76: mt7925: fix endianness and bounds check in
 CLC BE control rules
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
Message-Id: <20261210-mt7925-clc-big-endian-v1-2-a902b472a7e3@gmail.com>
References: <20261210-mt7925-clc-big-endian-v1-0-a902b472a7e3@gmail.com>
In-Reply-To: <20261210-mt7925-clc-big-endian-v1-0-a902b472a7e3@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 stable@vger.kernel.org, Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796870156; l=2651;
 i=hejtmanek.jaroslav@gmail.com; s=20261210; h=from:subject:message-id;
 bh=hczK0PRq/gfF42Q/w4/mnYfXI0GkJYbman1xWupoSik=;
 b=wqD1PcbE+Syij+Z/21m8lKXn6cH9xJYBYKqY+DD3XYb2w6rxxB07tQ7ecjGe4xakpHn6nXjJQ
 M1AC+/xJCiQBrVioy0h3dD5b/0QwAtUJ5w9LzcESAzSLvbl9rbfeQgJ
X-Developer-Key: i=hejtmanek.jaroslav@gmail.com; a=ed25519;
 pk=p5rgPvgeYNAAuw2frvX16o5zGFzK0FTdr5b0dpzabxs=
X-Endpoint-Received: by B4 Relay for hejtmanek.jaroslav@gmail.com/20261210
 with auth_id=1819
X-Original-From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Reply-To: hejtmanek.jaroslav@gmail.com
Content-Transfer-Encoding: 7bit

From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>

struct mt7925_clc_rule_v2 stores its terminator flag in little-endian byte
order inside the firmware CLC blob, but declared flag as a native u32 and
tested it directly with BIT(0) in an unbounded while (1) loop inside
mt7925_regd_be_ctrl().

On big-endian hosts, a little-endian flag value of 1 (01 00 00 00) is read
as 0x01000000, so BIT(0) is never set and the loop walks past the end of
the allocated CLC buffer until an accidental alpha2 match or memory fault.

Annotate struct mt7925_clc_rule_v2::flag as __le32, convert it with
le32_to_cpu(), and bound the iteration against le32_to_cpu(clc->len) as
already done in mt7925_regd_query_regdb().

Fixes: f0317215b367 ("wifi: mt76: mt7925: add EHT control support based on the CLC data")
Cc: stable@vger.kernel.org
Signed-off-by: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7925/regd.c   | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 030f8e4..9811da8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -179,7 +179,7 @@ enum {
 };
 
 struct mt7925_clc_rule_v2 {
-	u32 flag;
+	__le32 flag;
 	u8 alpha2[2];
 	u8 rsv[10];
 } __packed;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/regd.c b/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
index 57f1736..4c18f43 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
@@ -34,7 +34,7 @@ void mt7925_regd_be_ctrl(struct mt792x_dev *dev, u8 *alpha2)
 	struct mt7925_clc *clc;
 	bool old = dev->has_eht, new = true;
 	u32 mtcl_conf = mt792x_acpi_get_mtcl_conf(&dev->phy, alpha2);
-	u8 *pos;
+	u8 *pos, *last_pos;
 
 	if (mtcl_conf != MT792X_ACPI_MTCL_INVALID &&
 	    (((mtcl_conf >> 4) & 0x3) == 0)) {
@@ -47,8 +47,9 @@ void mt7925_regd_be_ctrl(struct mt792x_dev *dev, u8 *alpha2)
 
 	clc = (struct mt7925_clc *)phy->clc[MT792x_CLC_BE_CTRL];
 	pos = clc->data;
+	last_pos = pos + le32_to_cpu(clc->len) - sizeof(*clc);
 
-	while (1) {
+	while (pos + sizeof(*rule) <= last_pos) {
 		rule = (struct mt7925_clc_rule_v2 *)pos;
 
 		if (rule->alpha2[0] == alpha2[0] &&
@@ -58,7 +59,7 @@ void mt7925_regd_be_ctrl(struct mt792x_dev *dev, u8 *alpha2)
 		}
 
 		/* Check the last one */
-		if (rule->flag & BIT(0))
+		if (le32_to_cpu(rule->flag) & BIT(0))
 			break;
 
 		pos += sizeof(*rule);

-- 
2.56.1


