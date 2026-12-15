Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355114;
	b=l5xRHvsU+AI4EOTDUisXd6ziasQrfPhI17VKrO9cgHic6Nmuoiw1lbKXfYM2tMoD8TUO
	 JmUgPihdAj1z46jk0Y0B4GMXrWpaGkU9Wm7a3jO/KwCqKb6T6WnNrzc7Vi7Gg5ZKxb5C4
	 EBPEtLorwvRj57tTEqZYLUHnvrH/u1RSqSBTYz0DGgTwB6dDvw0+L539n2VEdNiqClWcY
	 AKFeK4/14ZfM9fzHbE4bdm7Z8mRHmclw0vz2vUO3s9kR6Qm3Rse6RmYRhbLbMMLP0+VWc
	 zB+rmxnBXTL9zAAAf7kCJyQ0IzK4jbAuAdlEorVhtd5yvab+9MuSruWaHxv2+fmRtwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355114;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AC4CgFi185sZwFsek0qWamrTORksKcMK79gdocji7EQ=;
	b=GGIQOUaVMI485BsDpK4o2IsqwG99YRU4AXp1BKL0SdVbQNOU0mMOfTM3Fmqd3+SH3X4s
	 8Jyjfzl+8Ibi2aZRS6y9N4xpVj2vh6BJFgMDbzm/helcWKJIDoxvbXx0saufhcFBVagBg
	 k+VWXKKeron2PS21mtR7RHt0/En6vwZXzSGMlz31+7zmB4MoKPMTEapuCJO+Gio8Viklh
	 XwJzI3g5MjvEt8Wqx/MH7YmkXjLmfoNsm//7oaHY0wzcN65mCc0HaKZW8OHmgqdC6gX9r
	 +lYkBTxlLnNW6FtCkx3gbJ7CpMuJ51j6VsLcb02lvKBI/DANps9Xayhn+vMDYNcFx2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oGAZWEwc;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2798606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2798606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oGAZWEwc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797355110;
	bh=AC4CgFi185sZwFsek0qWamrTORksKcMK79gdocji7EQ=;
	h=From:To:Cc:Subject:Date;
	b=oGAZWEwcdNEPqig5iYwdDpOJSHBgdRQSmOg0pGB/j38m2uXT5H9gTUSBihy3z6hpZ
	 kuPfaA2khOQClxEr9gSmXfwLZw+1xElAKDx30E+FMlqYDBpMpWCjm4V58uvQJ9ZJLO
	 rtterOwCXo9ltGXzeDq4zTugeKuA1o6g/GXM5GQc=
Received: from DESKTOP-Q6DHU79 ([61.242.135.17])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 49AA2631; Wed, 16 Dec 2026 01:18:26 +0800
X-QQ-mid: xmsmtpt1797355106t2p6h7qx9
Message-ID: <tencent_53AD3209A9C2204BEFDABE0A9B21785BDA07@qq.com>
X-QQ-XMAILINFO: NHWsITUsYMGeg1VMz7XRWrCjX3u3j/NqvFLBy7drxGCrV/8tK8y0z2NTmh5fBK
	 Z2Jd90zKGSTb4/8+3sXEmHu0zr6L43o9oOwXk5HvpKaW82rGNtUo5hDMxiCil1uzmd7490dpdgyk
	 unfrxoOxlk6LxbbBaDrah0OR+nOJsh2mTl9bTKow8+AR19Q5DNLCKf9puWKYEY0utgIWn6l42HBV
	 FTjjoiSE8HHM/lbf5nKixDulPiqtf6xgH3YwGHnbqhdrjOHbu6aboA13qCLEHcYBFiU78nUkteeh
	 SYjYcaRNq2z1wut7g6UZ55awgCpxt4J6CXeqQJhvnRyNmpIWPvL6P+JVWzmIYkFeAYlVWKZzZJch
	 pq2/TIXL2VmgriUSuvenSkmMD/P6oawlT393QjubTTdmK35FKYx7GZ9izVbCHmVqN+N7u8oZfrM6
	 6nKLJVFUAe7ZI3Wi7nJZ1dnZ2x64OYAqOcBidxc+/1yxvvBqki7g8mxTj/hxXjoH0DAXfr5OCip3
	 p6YPhFlKd4rFSfPLDi5HzYEmDAeE87gxzmL8o0o3weaePi7IsIg/t4I7pVb8TCeZ6Gh5iNCj5jaE
	 aGyB1E9msStv1tG0Cwac5JUYh1MeqKOK5xrAXjxfIbB3lb9SyuBk8xNPCPd54yhtUhC+g523S8rP
	 UXDVb1UjlfD3FW00N4KiudXrykC7Ed74905c9ryfv/o7g5xJjuBjW1galC2aFtst+566UWvXfmiU
	 pi0KmAeatKy8mcBcgiaRqciJ4E1P8c6jrMUP0dvJxyKKFojZsl7r6TtVomZJtUoDg7Lqba3kZSPl
	 ZS3cYwKdOcYZB0OSlDFfgZatUaJpE3UvaK7h97UlOZUhUnqbtavXVWeqtdJSFY49AT/M2kBvtEla
	 QNwXw2ida2bPp5y/cclXRmZnLCT6Gilu6S1y8H0AQYop4dr8hB7s6sHQ6ciRAt1+rJQivIRB2LtQ
	 9byWNCC8UK7tYicp8+ZNZLklJRvVre97V2Xg1+kzIF5I7YOVhzkkwlEcednj0N+v7ZfXR+06jZgz
	 Kx2XBDABT7pgFni6TDKAhFRWvZuu1mhDU1gqiD2ncPRWEXIIa8d8RL5FUUIwkp8c3kRkNXbw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Xiaobo Jin <jinxiaobo25@foxmail.com>
To: jinxiaobo25@foxmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH net] net: hns3: fix copper link down on skipped MAC config
Date: Wed, 16 Dec 2026 01:18:26 +0800
X-OQ-MSGID: <20261215171826.134-1-jinxiaobo25@foxmail.com>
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
"!mac.autoneg" to "!mac.req_autoneg", so that the user requested autoneg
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

Tested on a 4-PF HNS3 NIC (19e5:a224) with a YT8521 copper PHY: f0 and
f2 both link up at 1000Mb/s and tx_timeout stops increasing.

An AI coding assistant (Claude Code 1.2.2, glm-5.2) helped analyze the
root cause and draft this changelog; the fix was reviewed and tested by
the submitter.

Fixes: c711f6d1cee9 ("net: hns3: fix permanent link down deadlock after reset")
Cc: stable@vger.kernel.org # 7.2+
Closes: https://atomgit.com/openeuler/kernel/issues/9784
Signed-off-by: Xiaobo Jin <jinxiaobo25@foxmail.com>
---
 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
index e6af939c1c19..a33401c565f3 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
@@ -9488,7 +9488,12 @@ static int hclge_set_autoneg_speed_dup(struct hclge_dev *hdev)
 			return ret;
 	}
 
-	if (!hdev->hw.mac.req_autoneg) {
+	/* Copper ports have their autoneg handled by the external PHY, so
+	 * support_autoneg is 0 and the MAC speed/duplex must always be
+	 * configured explicitly, regardless of req_autoneg. Otherwise the
+	 * firmware reports the port link down and tx_timeout storms follow.
+	 */
+	if (!hdev->hw.mac.support_autoneg || !hdev->hw.mac.req_autoneg) {
 		ret = hclge_cfg_mac_speed_dup_hw(hdev, hdev->hw.mac.req_speed,
 						 hdev->hw.mac.req_duplex,
 						 hdev->hw.mac.req_lane_num);
-- 
2.52.0.windows.1

