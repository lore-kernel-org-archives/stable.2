Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784078;
	b=ru96as3ER+chIpPbykE1eZFTxMQ3KHg9d80o1Q6CwB6ba9J7VrJAIOMLxZhHF/UNCx40
	 TwiYvEGCSPTY2GRKCTUJPmMbHpa0h0N73V5Um8pMemVEhP9qQRdU+7SXAgmNekt06Tanq
	 TNkoLP+DcL9v0Y3aVtBSKMCfaAyvaD2k/oEuDHXbDxQB4DkljfC3+JR1F2ISrcZjubrcn
	 gkjSCERYPbPDfcZmm5E2lUwRUECRCh4dAymzVwPrYwLAsDVYcqkAMwsmcs3/L8rjtWJgq
	 LQuHE/5zg8gAr0N87meVpnEuJSLy+plLJKqZFoN+BLmRSA3Aj/x5um6xoHL55tDHIDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784078;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3pniUouOtnqiV4MtsMphCrjrajpoiaeZLd5+FRBTZL4=;
	b=ZX1ddTQdODXQ9OsVhrw87uFlMYLvXCrgQFXq/FJNHWrE6OTjSSUqggLpoIUBjU1mJBUO
	 XqcrJezAuYZTvN9Sxbjc7CEI93G7jFDQq39XYOct1fWjbJ7stKbYOipWIZebY3fWSc/Wl
	 UujpKalTjF+D3rbeoaXPgHWnhXkgP59KU1zBHC/mgY+epGjUnUFk5W4VHwYxGKsYfwgbH
	 xhZy9uhBX4VclQ3argSsae9ladT8n9Ie4oGrcTQ2yIaYRFnP4z5ByibbS2QCIbzrGzCYs
	 MXWWPOUpEiMaz7xJs4XXXPmy+QxK9syfs6nd6gI+5o2+MOYNlhH85q/KWkYp20L8p/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="u/Zz0I0h";
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56CC606A31A;
	Sun, 20 Dec 2026 16:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=u/Zz0I0h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797784072;
	bh=3pniUouOtnqiV4MtsMphCrjrajpoiaeZLd5+FRBTZL4=;
	h=From:To:Cc:Subject:Date;
	b=u/Zz0I0hWtw4lWqxHf3FwSD2397iajvoFY+xQBxGBbegUE6ekr+Qud3vmBO1AMHvR
	 0IbhLL8EHeKIOQzHFc9PwMErN7C3fIgeSLwYYPrL4ReSEwu70rhJtMrq5VpXqEOV5k
	 Wz7PSzBlKMNrxTDiZCHOBK1MNIr8cfNTewU9E/L4=
Received: from DESKTOP-Q6DHU79 ([183.95.251.123])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 6F097840; Mon, 21 Dec 2026 00:27:48 +0800
X-QQ-mid: xmsmtpt1797784068t7axrgmim
Message-ID: <tencent_99CEBCD3FBC66DF8E1376853CB84A59E8309@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeTNXzKHntFRB79VnhjQTtQIm9lqiIufy9SXJ+TO8Uf4jmqvV2Tb
	 vZask6mH4nO9hOujbYK6s2Zt9faXelmQWEHDqVKGqZ/eORNnj81nbfpspY3f+yIb6+/qGyVABlZy
	 uWlJLQ8KFLnNph7VHvAITfjRMC8A1IzuDpePebk814NjgTuvonwhUClitIcB53WAmtfAkUIglcV5
	 txJCBkkYY4p2Z5XifHnpPAqzN4cUWHo4Ay8oIhjPp3Ve9DuDpxREcH14KWL4pkKCgbAOVq9UCf2S
	 zCninBY9k23Sgrw6TkKuETgkupqDEgp1F6B3sJ4kSloZsN8I47d2CzjYKVowVEPj42r17j/BPx/o
	 +jnCUxPBbx5KBRqi/DFRVuM//8kI7pn/5MXGxC5ACfXFcQxLeXmvFJYAY7lwN7uleoUIsj+E6DTy
	 tKMp2dgfYm8EqrbMZAa6Wpd9dA2sokrO6XI+tDwCuv1ERtRTeHpOmrfHsABmE5EsTZJHzy5rdTUg
	 3sX3dBgqfK0kEmZoxnl4yYgTwadTLMOdONgsDK85X5dbNV9h1Bu+Etlfz/2rY5CLaM5oN/41KtKI
	 ds6DY8xAIerS+Ja1TkycEkwB6/1Nr/6/Aa/sJciO9pgaHocCprUw4sZko8upnrf8Zs2toCFZ+jnd
	 dhMMNXs6D2nmMLP3X76Nt9Tn13VB2lZkFwoF7Z9Gk4bwSUL05PKp94+gwAV6LEIhmv96zhkWtLVI
	 q2qrjLyetnCOFB3DVF6zAXpCQraQU9O1E3TycqdeHvEiCOs1cspt8y3/MKjpyckz7475LjqG5pR2
	 SYWYZdcKkbzR3DhKmQIhDKyZol2oZxicJ0b4iL5Q8dekRpvBSqvMECFoZJ6XgbJ003JsQAbz5abz
	 adoRJd98yquz/sQnYzjnqCqhLKNQGg0DsC6y9Df2ygdIstw7skKAD+xWZXlOEjkDCPLzbYXH06tW
	 ANcCGsBm015+ALhdfr5D9l5JYs8j/BE/rQBFD4Foq31oEYf+c+Io+0HYYaq3GWok1/4AU0mnw+zq
	 zn8g4n9nsZ/3gsYXCnJQMTaFpeubCC11Y3j4RK8S2R5hpdXA3VugrhhsqoeSFWUeUrf8W+VwfXjS
	 cfs2Gw
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Xiaobo Jin <jinxiaobo25@foxmail.com>
To: Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shuaisong Yang <yanghuaisong@h-partners.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	stable@vger.kernel.org,
	Xiaobo Jin <jinxiaobo25@foxmail.com>
Subject: [PATCH net v2] net: hns3: fix copper link down on skipped MAC config
Date: Mon, 21 Dec 2026 00:27:49 +0800
X-OQ-MSGID: <20261220162749.1235-1-jinxiaobo25@foxmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

Commit c711f6d1cee9 ("net: hns3: fix permanent link down deadlock after
reset") changed the explicit MAC speed/duplex configuration condition from
"!mac.autoneg" to "!mac.req_autoneg", so that the user-requested autoneg
state is used instead of the hardware state read back from the firmware.

For copper ports, however, the new condition is never true:

 - hclge_configure() initializes req_autoneg to AUTONEG_ENABLE, and
   hclge_init_ae_dev() only re-syncs it from the firmware for non-copper
   media, since autoneg on copper is handled by the external PHY;
 - support_autoneg is only reported by hclge_get_sfp_info(), which
   hclge_update_port_info() never reaches for copper media, so it stays 0.

As a result hclge_cfg_mac_speed_dup_hw() is never called, the IMP
firmware reports the MAC rate as unconfigured and keeps the port link
down.

The link-up path cannot recover either. hclge_mac_adjust_link() calls
hclge_cfg_mac_speed_dup(), which returns early when the requested speed
equals the cached mac->speed. Since the cache is pre-populated with
cfg.default_speed, a PHY that negotiates exactly that speed results in
the command being silently dropped, and tx_timeout storms follow.

Fix this by additionally requiring support_autoneg, so that ports whose
MAC does not do autoneg always get their MAC speed/duplex configured
explicitly. Fiber behavior is unchanged, as support_autoneg is set for
those ports.

While at it, harden the newly reachable path: normalize the duplex with
hclge_check_speed_dup(), keep mac->speed/mac->duplex in sync after
programming the hardware, skip the configuration when req_speed is not a
valid speed instead of failing the reset, and leave IMP-managed PHYs
alone so that PHY autoneg and MAC configuration stay consistent.

Tested on a 4-PF HNS3 NIC (19e5:a224) with a YT8521 copper PHY: f0 and
f2 both link up at 1000Mb/s and tx_timeout stops increasing.

The v2 changes only add guards on the error paths and leave this path
unchanged; the test platform is no longer available, so they were not
re-tested on hardware.

An AI coding assistant (Claude Code 1.2.2, glm-5.2) helped analyze the
root cause and draft this changelog; the fix was reviewed and tested by
the submitter.

Fixes: c711f6d1cee9 ("net: hns3: fix permanent link down deadlock after reset")
Cc: stable@vger.kernel.org # 7.2+
Closes: https://atomgit.com/openeuler/kernel/issues/9784
Signed-off-by: Xiaobo Jin <jinxiaobo25@foxmail.com>
---
Changes in v2:
 - Normalize req_duplex with hclge_check_speed_dup() before programming
   the MAC, so that an unsupported 1000M half-duplex cannot reach the
   firmware (Sashiko).
 - Keep mac->speed/mac->duplex in sync after hclge_cfg_mac_speed_dup_hw()
   so that a later hclge_cfg_mac_speed_dup() does not skip the command
   because of a stale cache (Sashiko).
 - Skip the configuration when req_speed is not a valid speed instead of
   failing the reset (Sashiko).
 - Exclude IMP-managed PHYs from the forced MAC configuration, preserving
   the c711f6d1cee9 behavior for that topology (Sashiko).
Link: https://lore.kernel.org/netdev/tencent_BF18E02D69DDCAFEA56A8228BC99FA366D09@qq.com/
---
 .../hisilicon/hns3/hns3pf/hclge_main.c        | 38 ++++++++++++++++---
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
index e6af939c1c19..0f30cd9e8d7f 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
@@ -9480,20 +9480,46 @@ static int hclge_set_wol(struct hnae3_handle *handle,
 
 static int hclge_set_autoneg_speed_dup(struct hclge_dev *hdev)
 {
+	struct hclge_mac *mac = &hdev->hw.mac;
+	u32 speed_fw;
+	u8 duplex;
 	int ret;
 
-	if (hdev->hw.mac.support_autoneg) {
-		ret = hclge_set_autoneg_en(hdev, hdev->hw.mac.req_autoneg);
+	if (mac->support_autoneg) {
+		ret = hclge_set_autoneg_en(hdev, mac->req_autoneg);
 		if (ret)
 			return ret;
 	}
 
-	if (!hdev->hw.mac.req_autoneg) {
-		ret = hclge_cfg_mac_speed_dup_hw(hdev, hdev->hw.mac.req_speed,
-						 hdev->hw.mac.req_duplex,
-						 hdev->hw.mac.req_lane_num);
+	/* A kernel-managed PHY does the autoneg on copper, so
+	 * support_autoneg stays 0 while req_autoneg remains
+	 * AUTONEG_ENABLE. The MAC speed/duplex must then be programmed
+	 * explicitly, otherwise the firmware reports the port link down
+	 * and tx_timeout storms follow. Ports with an IMP-managed PHY are
+	 * left to the firmware.
+	 */
+	if (!mac->req_autoneg ||
+	    (!mac->support_autoneg && !hnae3_dev_phy_imp_supported(hdev))) {
+		if (hclge_convert_to_fw_speed(mac->req_speed, &speed_fw)) {
+			dev_warn(&hdev->pdev->dev,
+				 "invalid MAC speed %u, skipping config\n",
+				 mac->req_speed);
+			return 0;
+		}
+
+		duplex = hclge_check_speed_dup(mac->req_duplex,
+					       mac->req_speed);
+		ret = hclge_cfg_mac_speed_dup_hw(hdev, mac->req_speed,
+						 duplex, mac->req_lane_num);
 		if (ret)
 			return ret;
+
+		/* Keep the cache in sync, otherwise a later
+		 * hclge_cfg_mac_speed_dup() may skip the command and leave
+		 * the MAC at the wrong rate.
+		 */
+		mac->speed = mac->req_speed;
+		mac->duplex = duplex;
 	}
 
 	return 0;
-- 
2.52.0.windows.1

