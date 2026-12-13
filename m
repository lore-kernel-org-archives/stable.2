Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168886;
	b=0zSGZyta1cPCiIji6wIYr4S8gtqMo9iSVUQc2htpBFTg2miztIeCyhTk+CBLKpNKxipp
	 YzWoztJTPWgvVW5dNKpLzC/oqW74mGp42MhswILiulLKpCa3AjKPRaW2ye5Bv/EwNd9Lm
	 1mh0sdKdEy0MNJyH/+DQ/yIN4fCbgRS0L8D084TOL/AwUM0aBJFR0LGhUhqa0R+apJ8Hu
	 p+bRZK8dp64gnYYpo/HFbThg9qcyCrCksUy7dQ2uZhrk53tOAzg5S/7OJy8wKNf9obuSs
	 4NNatGGhnGAKEvBWDe4rouI05MDpoexciCq5H/kiESrfNpnvVKKBqmWyt8poCLILzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
	b=m67s7omfbJi7OfumyDN7PdWQd5i0Xzls4yYkBEl+YZPL4f/1DAWIk07VWN55UR1jIYlV
	 0QoYHpxH//277m94pDGU/jtsToNMDjAgPFGy9nafh5+5chAMrn8Cg5aLO3EeVdRjEqU1r
	 DeHkDTwJPnR3KdAkC1xa3MCdCWztkEO9MlpkpMEypj7dtxsGGAu0MKpjMz7791VGEZIDD
	 4ETzJDRhH6HEko04FFCuXLaXyGOYe9L7ZdewgcIKuZskUTJmVewd9zmTG5CgHNXxSpzKV
	 pLvI8FBD6dbwSxXHD3nmlQSBcNJ9AK/J0jNGIskFMranif+DVFZ2pEso1IttcKMjlZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsgyaaZD;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB53606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB53606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsgyaaZD
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1687308a12.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 05:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168885; x=1797773685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=jsgyaaZDX6KPsrgk919fOaWpMtpTJyg13UKhgpj6xHDc51FCCbikYlTyNMp/FLU4ra
         vq/scFlHal1QZBWvrzUYnKTVci26O/x4SyRR7SPMtb/0UrTPFImHK2tHU9b49rP85ARW
         skCJT/RiEFJXY1v2SeQAEU5j2w2lVzjwPT3YOpYJ004+mnQCPk4ltUCFbZB5IY1l4pPc
         JLuTHXPl8POHAthO+vRayafW8eq4aKyT0+ObGVgEcR9BvkVTxDqQx3QZ6+KB0fSQGb2i
         YvjeBVUMQWK5qYSNGqFr2zqMr8UMTw9E0RmwCZbcDTbAvIn//1CIhtU4z0cxBol0mRqK
         sIBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168885; x=1797773685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=NXcZ1RmPxrWjaKLyFx4cKYpj5HZg+0Nj2HXIpRoo8sm0R9BjNqmPOU7kE/kwA0p6aN
         a/JMp8iEN83DSPcw99wt2bdS8v9Bisyixxw3KcDCOf+8mUjhP5CPk+0kbwIlwfQ3LMix
         pBL8Y/TMlKfzSY/Vs0km8MwY4gj4pS6tY6nBUUxxGuNJJvSL4sp2Bm/Zp5TNQdmfoTHE
         Lbt2WEjdA1+BTC6v3G2LyRQInGZvjQjuUSEIkMAxqZC4AenS0hl1/SWbXpYXC+HuXsau
         dvHVg/Dz1Jt4qtpqsWn7qAaHbnOO7H6k56v62xXvNYMP07iOySVdTH7oK54THl9Zv9sP
         H0ZA==
X-Forwarded-Encrypted: i=1; AL+hErGEpLOsq2WAEmfLtYPGYJTtWjK3AieOu4aUAJOrb5TiJutsFvqieezgmrtW7arKrDgzKdBZb6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4UpPKX55qybjAFgx97/rZtneQmniNz7az0qkv7Aha1NcyK3Q1
	QxXsL41AG4/LVlxwtj7oemcxjX87jWWd7GL0wuydZ4DHmkndSdsE27ig
X-Gm-Gg: AZFdTZdBj0dv8BBI8GCiTt29p9D+oShL4gOXixkMYiXjZ/0WPEU72+LV5kJTUZ8P8co
	rgMboCQLq8cXFG8Hz/50TOSxzOyI8QQG9RYXhu/tjlQpi02Na0UPvr6Y0YOECIfbEh7w+Le6Onu
	U4Ls5mfVEebthEi+qMNCXd6V9J+GciAHQ2ajAvFZGz/eurWpaZhKxlKNzrLFV7TjFs2kw/2vP6Q
	+HsTzMYaHINeTnWysigSjhrJoo0s9cxraPDyTf+GVsn6Fo5m8Q6yerSLmyIDnLI21UisbKRnPCq
	KvamO91HU7Bodr0fbwgZriaKoSlGqp3qoyBIwxEYEREUSRMlvFWzyxEcJy3VoLThJVr8KwLTBa4
	BND52OS/i5CO8nqyapxNd4fTpd8xic+0TYeUYctK9zczEqqgELtvnFiC8QZetGhF8VorkDU1pJe
	cjKvHcC2kTi8Dz7VeXgUBLghMepcONb6MWSIbrBtUKmUvUJS6wxkNshhBlxMGk2nnw9RDYSDMFE
	ocr2OQ5LxAxPuvNN34w8uOTm8tI8foKz74o7yuMMCeYKZ0KT0wTq9MU7DefVego3vePkxIGSUp1
	D1+F+c7BD5Dt3mNrwdk0224uBFts3O7pSuMZoiFa8ljbq9+AtYHi4gZlaiqtL0t/k75eGJGkySr
	MuJm05jAZrwo87xmqe1B0uw==
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr3217113a91.23.1797168885486;
        Sun, 13 Dec 2026 05:34:45 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm11990117a91.0.2026.12.13.05.34.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 05:34:43 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Mattijs Korpershoek <mkorpershoek@baylibre.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
Date: Sun, 13 Dec 2026 21:34:33 +0800
Message-ID: <20261213133433.19460-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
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

On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x14c)
differ from MT6397:
  - RG_HOMEKEY_RST_EN is BIT(8)
  - RG_PWRKEY_RST_EN  is BIT(9)
  - RG_PWRKEY_RST_TD  is GENMASK(13, 12)

mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6),
GENMASK(9, 8)). As a result, programming the default timeout (0) into
GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
long-press reset even when mediatek,long-press-mode was enabled.

Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.

Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
Cc: stable@vger.kernel.org
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/input/keyboard/mtk-pmic-keys.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
index 6f14318f3..422a1f429 100644
--- a/drivers/input/keyboard/mtk-pmic-keys.c
+++ b/drivers/input/keyboard/mtk-pmic-keys.c
@@ -29,6 +29,10 @@
 #define MTK_PMIC_MT6331_PWRKEY_RST	BIT(9)
 #define MTK_PMIC_MT6331_HOMEKEY_RST	BIT(8)
 
+#define MTK_PMIC_MT6358_RST_DU_MASK	GENMASK(13, 12)
+#define MTK_PMIC_MT6358_PWRKEY_RST	BIT(9)
+#define MTK_PMIC_MT6358_HOMEKEY_RST	BIT(8)
+
 #define MTK_PMIC_PWRKEY_INDEX	0
 #define MTK_PMIC_HOMEKEY_INDEX	1
 #define MTK_PMIC_MAX_KEY_COUNT	2
@@ -110,13 +114,13 @@ static const struct mtk_pmic_regs mt6358_regs = {
 	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x2, MT6358_PSC_TOP_INT_CON0, 0x5,
-				   MTK_PMIC_PWRKEY_RST),
+				   MTK_PMIC_MT6358_PWRKEY_RST),
 	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x8, MT6358_PSC_TOP_INT_CON0, 0xa,
-				   MTK_PMIC_HOMEKEY_RST),
+				   MTK_PMIC_MT6358_HOMEKEY_RST),
 	.pmic_rst_reg = MT6358_TOP_RST_MISC,
-	.rst_lprst_mask = MTK_PMIC_RST_DU_MASK,
+	.rst_lprst_mask = MTK_PMIC_MT6358_RST_DU_MASK,
 	.key_release_irq = true,
 };
 
-- 
2.56.0


