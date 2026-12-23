Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059396;
	b=kiNOIWRnSUMgqCLH3NPGn8SZwVNT1+Nr1Wcf5bh+GRKJlafPbqgBPiBg+KMnYempKFUi
	 kRzGYLgi5DxSHh0Qge+JQ5/ppyiNLvAxxeSRajTWYNNKuEqqoKJrkARH2wlE5d6HOyV7n
	 DCXKmGeYpgIkXgkA7+AqHN3/Z5j9OV1bUCWkxOrIjMonIN2vb26VuaIEHYudH3LnzBRzp
	 QhMxUZTRlH9TzdN3a9RbXWXSAn2Y0twj/IvbACN6Wo/eWdnyVzFlJZFjhtJsfOTQag5IL
	 v8RWGAYop27mtS2w9nL57pzPJzLf9NV4hGRe5l0yW7Gb3zfOoo0nuau3BU5Ps4WqaNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059396;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DL90EjzG0xlRhM63F04wmBfLXfeausdgJt+TUqbyHd8=;
	b=108T5iBbx9xPkLbUh+b9vN8Lyj94LfUbW9/ISrgEnV+eNhraom59GTYiVRVa6N/z1C41
	 HRCNT1EHod1kcGAwApPxzphBeukDbNOb/2BY7V+oV1alNUKPDthDTPDLzkimG9nk/9K6+
	 z2DXLYAX6WpPYeVR5c8gNqL3d/371yZVroClPnaxLTkZGtCOBX2RDIr0l2slnjKSyRcOj
	 fbUiEaDuxv4CHVCfleG9mxsdyYhRGlGleCVzRfS85M4i72IThCjjK5aOntNIdH5cc4ICY
	 wBkcs1TIHfIR41EC491zjdSYyr9SwZ351XJBRZoZnKB073TZffRsr5zGwn3XnRJqjkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+Ve0LSR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBD3606A31A;
	Wed, 23 Dec 2026 20:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+Ve0LSR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798059396;
	b=PdxGRSpsKho8dRh7TUBqiZhYIa5isxjQGe/466cXLcTpYbmDaf2/eRS7mdijUOmqDWaG
	 7QnjfdU/U0zyaoHL/QTgaaB5mS08H8gbxsDzXlFU5Vzqqx6h1jhxW7QBbtKc6rOq+Sh1w
	 QAKletLbEdrF3VccCiRFcs30aRzre2ZNXkooR7rHD+YSOnE8NoGTVaHm/C5XNzWn3dPhV
	 Ije45nZulfok43hgluCmXydU/75KzlMsBv3z1i6oceNDKUjaNPLAesRA3P8XbO9pCQJ8J
	 o5P3SaL6x01l4Y2epT+gTI5adfDxOzaTcbkpocVD0LPK6MyTCCHIMV20djhJbXikn1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798059396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DL90EjzG0xlRhM63F04wmBfLXfeausdgJt+TUqbyHd8=;
	b=xEJiGH427IItsH/uy3P5ww70fQ+m+GB2srWuvhEOxl3Oe2quyM2HAZHFToB896wzCtw4
	 vMhcKptpvk3H/ZEixylLO6A6ZQmntd9KEYNwlJUJ9sqcNCqFRFacET7PYARnB+EaVN7/q
	 GzK2kJSWnYy9NIPWS+UhO/+Hw4YBw9A55QMKLS6p2yesErpp2Q5Rb3hEeK45j0oHGLEFo
	 +3sn5t8OdnhBhqvLfEGu++hDWJXpDmfXkCB+jMyomdSAKJJ1wnbJWqAA1GCPiumjlS7pk
	 ny/dVN6Es5uCxDlJN/fCH1z3C0PzSTdnE0/TX51VWYnTjkiViGWCOWhb6scsJW3iQBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 656331F000DA;
	Wed, 23 Dec 2026 20:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798059395;
	bh=DL90EjzG0xlRhM63F04wmBfLXfeausdgJt+TUqbyHd8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=n+Ve0LSRRC8N4tAJ4u7sRJLE3V4uaPPgmRUIFWYrt7hg874k0Stp0qyYuMBE6qhJ2
	 SdH+3Su1Hx6Vy9UdogRwjga/ZPkz++ULOLbvOeF51MMuLzX2t1PSyYeabBXsMUAKJi
	 NlhegKp9J3yPrt9R2q0R7J4gztams6fpme5SKle/3Uovm364m7mByv2otCCdGKC2rw
	 /pIwbYs8NAWxHHyGDIbJAvfh9xczExYxR/KFCRkK/Mk+kt6PaDSQlt2dYEYTVPyevW
	 8/aOVpuTCbneAsn33Td5z83Sg0iqxRou9OHe3jaJ0Jui3c/OrCqwpNmND1LFZ9qOsx
	 jn15Pn1FEwmvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E847D5715D;
	Wed, 23 Dec 2026 20:56:34 +0000 (UTC)
From: Craig Keller via B4 Relay <devnull+crgklr.pm.me@kernel.org>
Date: Wed, 23 Dec 2026 15:56:22 -0500
Subject: [PATCH mt76] wifi: mt76: mt7925: use the link's CQM RSSI threshold
 on an MLD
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
Message-Id: <20261223-mt7925-cqm-rssi-v1-1-40c022315317@pm.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MSQqAMAwAvyI5G6gR16+Ih1qj5uDWiAjFv1s8D
 sxMAGUvrNAmATzforJvEbI0AbfYbWaUMTKQoTIjynG9qoYKdOeKXlXQmdoWbNjRUEOsDs+TPP+
 xgyiX0L/vB2fwILRnAAAA
X-Change-ID: 20261223-mt7925-cqm-rssi-c08a5e0ec2b8
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Jack Kao <jack.kao@mediatek.com>, 
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>, linux-wireless@vger.kernel.org, 
 stable@vger.kernel.org, Craig Keller <crgklr@pm.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798059394; l=5716;
 i=crgklr@pm.me; s=20261223; h=from:subject:message-id;
 bh=n7PpqhzKa/A+++eyys+yvxM/jNNMwxKindtY8u9z6EA=;
 b=MK8La8AuRsvqf/kSsmG6jnym9vB79ua5IlKljj+f+8SNqOC/EI5OvimrjNC99b+L+T2e+nGq5
 hpCUQlam1NcCBqV48TMnUIDiiQVoZT6S0z64QAYMXpuU3ciimE4gSny
X-Developer-Key: i=crgklr@pm.me; a=ed25519;
 pk=BxFNU3+5fxzSp12d2FNDAaMmLya2PRRnu3hVkUXC7qk=
X-Endpoint-Received: by B4 Relay for crgklr@pm.me/20261223 with
 auth_id=1983
X-Original-From: Craig Keller <crgklr@pm.me>
Reply-To: crgklr@pm.me
Content-Transfer-Encoding: 7bit

From: Craig Keller <crgklr@pm.me>

mac80211 stores the CQM RSSI threshold and hysteresis in the bss_conf of
each link. mt7925 reads them from vif->bss_conf, which stays 0 for an MLD
connection. The firmware is then told to watch for 0 dBm, and each event
is compared with 0 dBm, so it is reported as "below the threshold"
whatever the signal is.

wpa_supplicant's bgscan takes that for a weak signal and keeps to its
short scan interval. With the bgscan settings NetworkManager uses, a
station with a good signal scans for 7 s, waits 30 s and scans again for
as long as it is connected, and traffic stalls during each scan.

Pass the link's bss_conf to mt7925_mcu_set_rssimonitor(), and compare an
event with the threshold of an active link; mac80211 sets the same one in
each. Leave the monitor off while no threshold is set.

Tested on an MT7925 PCIe card with a single-link MLD connection to a 6 GHz
AP at -51 dBm, pinging the gateway every 100 ms for 74 s, twice with each
driver:

                         before          after
  scans                  2, 2            0, 0
  average (ms)           10.5, 10.3      5.2, 5.4
  99th percentile (ms)   107, 101        8.7, 8.8
  replies over 50 ms     42, 40          0, 0

Fixes: 2a035ae2062f ("wifi: mt76: mt7925: cqm rssi low/high event notify")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Craig Keller <crgklr@pm.me>
---
Tested on v7.3.10 with only this patch applied. Connections with more than
one active link and non-MLD connections were not tested.
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c   |  2 +-
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c    | 29 +++++++++++++++++-----
 drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h |  3 ++-
 3 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 8d591f26..12ad213a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -2236,7 +2236,7 @@ static void mt7925_link_info_changed(struct ieee80211_hw *hw,
 	}
 
 	if (changed & BSS_CHANGED_CQM)
-		mt7925_mcu_set_rssimonitor(dev, vif);
+		mt7925_mcu_set_rssimonitor(dev, info);
 
 	mt792x_mutex_release(dev);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 0644cc4b..7dd7594d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -524,6 +524,7 @@ mt7925_mcu_rssi_monitor_iter(void *priv, u8 *mac,
 			     struct ieee80211_vif *vif)
 {
 	struct mt7925_uni_rssi_monitor_event *event = priv;
+	struct ieee80211_bss_conf *link_conf = &vif->bss_conf;
 	enum nl80211_cqm_rssi_threshold_event nl_event;
 	s32 rssi = le32_to_cpu(event->rssi);
 
@@ -533,7 +534,22 @@ mt7925_mcu_rssi_monitor_iter(void *priv, u8 *mac,
 	if (!(vif->driver_flags & IEEE80211_VIF_SUPPORTS_CQM_RSSI))
 		return;
 
-	if (rssi > vif->bss_conf.cqm_rssi_thold)
+	/* mac80211 keeps an MLD's threshold in its links, the same in each,
+	 * and leaves vif->bss_conf at 0
+	 */
+	if (ieee80211_vif_is_mld(vif)) {
+		u16 active_links = READ_ONCE(vif->active_links);
+
+		if (!active_links)
+			return;
+
+		link_conf = rcu_dereference(vif->link_conf[__ffs(active_links)]);
+	}
+
+	if (!link_conf || !link_conf->cqm_rssi_thold)
+		return;
+
+	if (rssi > link_conf->cqm_rssi_thold)
 		nl_event = NL80211_CQM_RSSI_THRESHOLD_EVENT_HIGH;
 	else
 		nl_event = NL80211_CQM_RSSI_THRESHOLD_EVENT_LOW;
@@ -4180,9 +4196,10 @@ int mt7925_mcu_set_rxfilter(struct mt792x_dev *dev, u32 fif,
 				 &req, sizeof(req), true);
 }
 
-int mt7925_mcu_set_rssimonitor(struct mt792x_dev *dev, struct ieee80211_vif *vif)
+int mt7925_mcu_set_rssimonitor(struct mt792x_dev *dev,
+			       struct ieee80211_bss_conf *link_conf)
 {
-	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(&vif->bss_conf);
+	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
 	struct {
 		struct {
 			u8 bss_idx;
@@ -4200,9 +4217,9 @@ int mt7925_mcu_set_rssimonitor(struct mt792x_dev *dev, struct ieee80211_vif *vif
 		},
 		.tag = cpu_to_le16(UNI_CMD_RSSI_MONITOR_SET),
 		.len = cpu_to_le16(sizeof(req) - 4),
-		.enable = vif->cfg.assoc,
-		.cqm_rssi_high = (s8)(vif->bss_conf.cqm_rssi_thold + vif->bss_conf.cqm_rssi_hyst),
-		.cqm_rssi_low = (s8)(vif->bss_conf.cqm_rssi_thold - vif->bss_conf.cqm_rssi_hyst),
+		.enable = link_conf->vif->cfg.assoc && link_conf->cqm_rssi_thold,
+		.cqm_rssi_high = (s8)(link_conf->cqm_rssi_thold + link_conf->cqm_rssi_hyst),
+		.cqm_rssi_low = (s8)(link_conf->cqm_rssi_thold - link_conf->cqm_rssi_hyst),
 	};
 
 	return mt76_mcu_send_msg(&dev->mt76, MCU_UNI_CMD(RSSI_MONITOR), &req,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 636efe03..bc89f0ba 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -421,5 +421,6 @@ int mt7925_testmode_cmd(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 int mt7925_testmode_dump(struct ieee80211_hw *hw, struct sk_buff *msg,
 			 struct netlink_callback *cb, void *data, int len);
 
-int mt7925_mcu_set_rssimonitor(struct mt792x_dev *dev, struct ieee80211_vif *vif);
+int mt7925_mcu_set_rssimonitor(struct mt792x_dev *dev,
+			       struct ieee80211_bss_conf *link_conf);
 #endif

---
base-commit: 7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32
change-id: 20261223-mt7925-cqm-rssi-c08a5e0ec2b8

Best regards,
-- 
Craig Keller <crgklr@pm.me>


