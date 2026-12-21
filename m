Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881698;
	b=VpFSUI5g58HNjnYAeKlWDHhnqo7SHNvZzr3lw+Zsv3GY+t5VBw6Kwko1NJ93ABroRzby
	 ynkXu4YMXkpblc32nAkoeFL/NiH1z/K3P0u0XrGeR1SIH8+UB+UF/f+q+kx85cHLzb3VB
	 h4kKgMABjijkperLRTN5gtMWqoa7kCHLgav+CkNYhmPPrlTl963bLR0RYW8KzMdYYpyJ6
	 HJCg/SxlmHzw65RQ02bu+jZD592kTyi6WONorcASrLEPEYtvjC8/EMPoskQZGWFdsUfP5
	 u1Fl4cQsJaAj4LUnrywdrOre/uUjNtd/GGYSxl1vOXLf1gcxph8g3gLO+AGDtSF1pEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j3l8Vy1w4LCBw2wpZ810w2sEu4yUGw8K92ZigKavyCY=;
	b=CWisj/fuq/4ik1TFNOSaUMIHj0MYBu1uMwQozdpH/tP6DRLZFv8Mpo2hoT0+iOO9E9dB
	 gFPLwqj0B20hkDPVis+IXHm5Ae1JJ47GlbmjSs6RMUwEZ9/1pZCkOysGL+MTE7CaTD8qu
	 25065MBQxWQh8qfYK1H1qCp6DN9OAEpywPuluJOVlq5AEPLiCm24MabF7WUcp1Ov3Vnn7
	 D89XIBy2iTOHkAmQ2vMFW3QNerMdwdwIifgAgGjJqqSXd/q0wSSP5wUfHNVB1fhmM2ihn
	 QAtFAHeL+ZxSbScBluEkLjqxNtXNxe9D/CYyz8RvH11qIWeG2gveZovUSbHqNCYhXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noaOo5BY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3CC606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noaOo5BY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed488691d9so2352889f8f.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881697; x=1798486497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j3l8Vy1w4LCBw2wpZ810w2sEu4yUGw8K92ZigKavyCY=;
        b=noaOo5BYk3RScO5daEK4T3krB+qgIBR8oVfRjGW+F2WKc/hWM3eZvm59vT+SFEof9y
         k2jitJZhqfFRdRrry3ufwhLv9VnVTxy1fHVDTzTUfbAyQfWiYoDooyX1W6L9svtKz3TP
         os+RHB3x8HK96PdGveenvvoOo91cqg376KCzZBXwJPA8NqBm/1vNXNvcCSHrcCZs1KnC
         lTNgtiz/FL64ZTV8iwmeFCRaHGaln9xJhq2TY8+WE03YjadWE4Bit3SAPF3TzcLBPuls
         2JFQPbliEzVXJRCjBjWYT3JTDk3bMHXgYP+uhgZn+KYyKlkj3SBY4kzQbk30RjGvsmBF
         3S6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881697; x=1798486497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j3l8Vy1w4LCBw2wpZ810w2sEu4yUGw8K92ZigKavyCY=;
        b=LJuYJXnIORnNOqfDSd2KMNlwyiJKAP70y3bsV1k3nPHWFS819gNNF10RLPDePEJdRC
         F/+Tjh82yrY544IMBD/jPy2E/j7/TpNoO4xVkftdDc4wF3bnbQIaaBuZR8lKaSiG1spc
         Sai6yqNEorgaDUyoEirDO54P93mfQxgME08LWHyFIOxzvaOvLgYNCXtBs0gcy8mv4TEt
         X++tytkovKu2KOBeCIdzfR5PjQZFkI4z1Q2iJsEtS0gMHZpAUUH43dUkl/X6tAfD4ejh
         zKgaFsaUs5YHIAWRPmemLkcxPcUTbUE7Esa7q9A19tuRjKDLEy2Ujmjc9xQf14LcE8LT
         vkZA==
X-Gm-Message-State: AB4q+uFuMgBGHfI9uxXtogBWtfTO6+6wxvyVemU4NqBxe0u+jGikC0oX
	UuzhXvSlvvoiRyRpQZ7vb+bc+2Tc1C+WvVUjr37vqf9u1BmYtlCwDGVfbjFBGA4lOaw=
X-Gm-Gg: AZFdTZe+1RmEtOqT3OdpxUmiyy5YhB+/0My/DyokzTuXLV5dHJMPZStMKGEXf0ywwxd
	/Aq8TFsMKprpHjcox3sBzDVVjQNlRJzOnPVZ5okA6wem5ycqr566B8RdglzAjzvhP2GoYXvi4lE
	qQ9aldUhDKkBIvnwk5z+AJZVRvVSXsY0Y23HDiLvgJO+vJe5cxEmjXWZnPR3jG9YUH2i+FUxPuS
	EacrnBTuwPWcJts9Jfc/6F10hhglfAv+VMHME41r57+PLWe4dY/JMb1g5wt6jjOajZyZK/d5X4m
	f4xhcz0JKVSixC8tv/xLVTpa4YvxoLBNRJcrWHIRq7z9eZqjrlxWBT2S1TGTErdo3Gk9Ya2Kx7i
	c1VwdGPfoWyFs5OV4q9JpteggdlEgCzGqawlCptR3eDPVUSNu4VdRGH3vv0riyE7nek1pZuP5nB
	+4p1/Y7qY1odwVqyEvBlCnfUIdUAEoDxQWMqpmNO1qxPpU2ozIqRTSFgvTWnNHYZP86eBfsqwvo
	l5dh27qAOaJz0fggfLmoeAMWVZkOmkzA1IBeq8h6HexD9Fk/x5YcfgGQfDN/YqavCw/1tvhNGZK
	QJonCH5Q7JNc0T+Himzr
X-Received: by 2002:a05:6000:25c2:b0:4ec:afe8:b04 with SMTP id ffacd0b85a97d-4eee443b050mr12828587f8f.45.1797881696509;
        Mon, 21 Dec 2026 11:34:56 -0800 (PST)
Received: from MSI.. ([2a02:6ea0:c31f:6215::11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm19391482f8f.17.2026.12.21.11.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:34:56 -0800 (PST)
From: Marcos Arias <matiux@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y] wifi: mt76: mt7921: add MBSSID support
Date: Mon, 21 Dec 2026 20:34:00 +0100
Message-ID: <20261221193400.10913-1-matiux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Ming Yen Hsieh <mingyen.hsieh@mediatek.com>

commit 7ae99dd459ba1ea83a9b3d8de254f374182e602c upstream.

Enable MBSSID support for MT7921 by setting the
appropriate capability to the firmware.

Signed-off-by: Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
Link: https://patch.msgid.link/20250812111642.3620845-1-mingyen.hsieh@mediatek.com
Signed-off-by: Felix Fietkau <nbd@nbd.name>
[Marcos: Adapt to 6.12.y and restrict MBSSID capability flags to
is_mt7921(), since the MT7925 MBSSID support is absent in 6.12.y.

On an MT7922 associated with a non-transmitted 6 GHz BSSID, the
unpatched driver reports repeated beacon loss and the connection
can drop during scans.

I used the newer firmware because the earlier backport revision
still showed disconnects during scans with the November 2024
firmware.

Built and tested this revision on an MT7922 with Debian 6.12.122
and firmware built on 2026-12-02. During a five-minute test on
6 GHz with MBSSID enabled, all 300 pings to the access point
succeeded. The association did not change and the beacon loss
counter stayed at zero. MT7925 was not tested.

Debian bug: https://bugs.debian.org/1158397]
Signed-off-by: Marcos Arias <matiux@gmail.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.c  | 25 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt792x_core.c  |  5 ++++
 2 files changed, 30 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
index 800d107..6076219 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
@@ -1669,6 +1669,31 @@ int mt76_connac_mcu_uni_add_bss(struct mt76_phy *phy,
 			return err;
 	}
 
+	if (enable && vif->bss_conf.bssid_indicator) {
+		struct {
+			struct {
+				u8 bss_idx;
+				u8 pad[3];
+			} __packed hdr;
+			struct bss_info_uni_mbssid mbssid;
+		} mbssid_req = {
+			.hdr = {
+				.bss_idx = mvif->idx,
+			},
+			.mbssid = {
+				.tag = cpu_to_le16(UNI_BSS_INFO_11V_MBSSID),
+				.len = cpu_to_le16(sizeof(struct bss_info_uni_mbssid)),
+				.max_indicator = vif->bss_conf.bssid_indicator,
+				.mbss_idx =  vif->bss_conf.bssid_index,
+			},
+		};
+
+		err = mt76_mcu_send_msg(mdev, MCU_UNI_CMD(BSS_INFO_UPDATE),
+					&mbssid_req, sizeof(mbssid_req), true);
+		if (err < 0)
+			return err;
+	}
+
 	return mt76_connac_mcu_uni_set_chctx(phy, mvif, ctx);
 }
 EXPORT_SYMBOL_GPL(mt76_connac_mcu_uni_add_bss);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_core.c b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
index 86b4580..0da617b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
@@ -650,6 +650,11 @@ int mt792x_init_wiphy(struct ieee80211_hw *hw)
 	ieee80211_hw_set(hw, SUPPORTS_VHT_EXT_NSS_BW);
 	ieee80211_hw_set(hw, CONNECTION_MONITOR);
 
+	if (is_mt7921(&dev->mt76)) {
+		ieee80211_hw_set(hw, SUPPORTS_MULTI_BSSID);
+		ieee80211_hw_set(hw, SUPPORTS_ONLY_HE_MULTI_BSSID);
+	}
+
 	if (dev->pm.enable)
 		ieee80211_hw_set(hw, CONNECTION_MONITOR);
 
-- 
2.47.3

