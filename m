Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024257;
	b=OIuUWia0L8wxNT+c97e7H+CQo9xTDtQ8qPSgov8vN8DCRbWtl7pPRfK0vAB4FKyLpC2K
	 P8RRCsKd6v3WLp1MuN5P8iYGr8AVsDlLXMCKxL4izFSNHFcpgoCtS1NoMz8ZOdYwRkfaI
	 uK9mVKNlLcnp1pX0b0H23/gkFqMB9rmGFlCg4FN+3I/1a4v/otCdtGAHuXuDbFFbQFkNs
	 PlNQgN2wfpePQT+M4YIPM7kclR+Shnx8+nUCORh8PJmQT9Dl9wd/4JoAGmb+h8fOksxSB
	 53CN7J/Def2LrL5WL4BkIrVxJfOhsFlBAkBPk4egyC6C6ymz3RLrX1PgQDQxT7Z0iiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024257;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6lBZVtDnEQvRTDHHv8bBFbFh83zcYoYHg2OP3X/w3MM=;
	b=LuUJFbnJatshcBOSxZ7SXOBTRegUHzL0irAO4YCveUHTibLBFfvT8AXAo9jro25nV6VB
	 3GI2ed45n9lWrOQv4udbiUuI/pLWGErCuPPkiZqNp2YBZt7uV9tJjwJCnnOc4j5mQZiqk
	 5OCGyUcSHdERMXjFt1ApsTWCk/9SyOoqCyivqqr3SV9tgfpeQLZzWDQY4qtxXhRTDVJtV
	 cr+NXOjf3jaqhbvknaBY3Cxvb21oAgK2seAMhZlpruYooROLqiSfOfpgL/0/rVc5c9oRz
	 eSEYZveDgCg64dn9di4QfU6E+kdf8WItdF1ZJDaT6zRMx3gw4NnXfMiS12UXNWhp6Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SkTnqiLe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0083606A32C;
	Mon, 30 Nov 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0083606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SkTnqiLe
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1B445201010;
	Mon, 30 Nov 2026 08:37:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6lBZVtDnEQvRTDHHv8bBFbFh83zcYoYHg2OP3X/w3MM=;
	b=SkTnqiLeMHXOlG684SsP4MTYjwiphj3J8lYHyBYJcS9shmWYyaOraV57SQs2652OHFTvYM
	dhUkfswikMaF2C2dlNnNWYDbDIwuGtsmNDJhNXPnN/i5eEi/WpfzHZpiZwXlcj0aNz66kQ
	8hp5JAK0XIcpQWJYZTTr6DlwzSvxVQi41XZeZkMkyxaa4keCAv0cGtwfSjnlG6zOPm8cr7
	DBmCYnx7+DLR8/L/cnhhVXVIPN+Lc773Gti74TZEWwZsuq7/EKT/BKHuVHOBSZCqZNTTe3
	ChOS1dYgC62QENlhwy2YrkpY7QP0n3nOxSVbqaDrLvGVC92aORH+nC95M9Sl4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6lBZVtDnEQvRTDHHv8bBFbFh83zcYoYHg2OP3X/w3MM=;
	b=J+0CUp6IBYa7C2uB/aG2sjcetBvqf/WupVKbUAPX9UZ8GtAfPwaDo8vXDk4gJbV+rUTOEG
	wrM34Cn74mu4Ns1036UQ38mslIO7S3LGpSc17jUoU00Y0EEk2U2t3C4CsgVLn0ydbiU+N5
	krnjA6fy9ReFLDq0Uqj+nnW2L5NqSFEUKuqRXb4uSS/9XHOYOUSsb3PQ/ef1fBylcHGvDu
	C952aTI69MUTdiEbB7+xEWeXHJgpgdTJ+GEwieeNOJsBOKGbyH7tR4ygBdYxuOceN1ZlTu
	71ZNLSaEzljd2jys2Wj5y3jVfValjGB3uOK8EsgchuiDOzA/33HQPz+Y9kX0pA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024253; a=rsa-sha256;
	cv=none;
	b=gBxFEaZs2dYSBSOGa9+aO45M/XBIxzovfDzvGk/KkmBYtPhRi7i1jaeMQDivMUYYSwfbbn
	rD13/PXE3IIEh9UhjbAufSJVyI04WsB61BLtVGxeuS9JKSYA4QlbY7p9iM6R0hzAcrR0us
	ktwLc9Ftu52LDhhZp20se7uPKRoraF1DUWquhuei/qrVdX5u3N6I6uoIOCBKPzqBwLa2/6
	0EwRJ6SlYJr6xb3HQ/srqmEGqsr/DpwfxAfzoqvx33fRJXZfGfbPxXC21ehkzgkhdVFfGF
	zt8KsgE/k9AzOn+bdso+6+9d9ujol3hiOaQ6zEtUZvgmFxN9EwSv253VwdSMYg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v11 0/9] gs_usb: fixes - part 1
Date: Mon, 30 Nov 2026 08:37:11 +0100
Message-Id: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33T3W6DIBQH8FdpuB7bOXyJvdp7LMsiH7YsKXaip
 kvTdx/aJTOO9BLw/IDjnytJvg8+kf3uSno/hRS6mAeITztij008eBpcniAMmEJgkh7Sx5gMbcP
 FJ8oktFxrzhEqkkvOvV8WcsUbsU2k0V8G8n5fSaP59HaYtfnbY0hD138vW0+4VJQ3mZACbSvhj
 XHCNVy9nn08jEPfxXB5dn7xJ/ZIYFmQXDohoa7aihUFvhbURuBZ4I3SLbaKaeRFQTwSxHyG2nO
 juAKQZUH+CQh6I8gsOMmcE7UAJ8p9UCsB+UZQWQALvPZoWleJolCtBbERqvkWOt9BoEELuijoR
 4Ke/6ZCKYGZ3AdTFOqVwHAj1HMfTJ53QutayKKAsCbYNlK5D7SyqKTNsQDR/DNu99D2/mvMr2L
 4zbRpkqe2O53CsN9FPywBfzk1IeaK2w8IRnnVTwMAAA==
X-Change-ID: 20261025-gs_usb-fixes-250f38833107
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org, 
 Shuangpeng Bai <shuangpeng.kernel@gmail.com>, 
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=4908; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=UhQltfwmJwGVXRjwDl09W59hZI0VisGryJ5026/MscQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd8g6ztvSkNf+JVQ8wuz+1MP2n6w4tgRX+xTZ/A5p
 lPHfhVLRykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACbifZDhnyXTCq62bV0vrm4p
 K5fR/ZfLe1tQXn2+wrdLZ49f0OedFc/wP2cJ17pH/nH3rxX/eiTusZVD2+Ht5q7cYyK2r1pdjgi
 r8AMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

this series contains fixes for issues found by sashiko. Also picked up the
patches by Ciprian Marian Costea and Shuangpeng Bai and integrated them
into the series.

regards,
Marc

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v11:
- patch #1: use %u to print channel number in error message
- patch #2: new
- patch #5: use seqlock_t and snapshot of ts/cc instead of spinlock and
  dropping lock
- patch #8: update patch description (sashiko)

- Link to v10: https://patch.msgid.link/20261122-gs_usb-fixes-v10-0-7c165c35d04a@pengutronix.de

Changes in v10:
- patch #5/#6: fix single opening curly braces problem (sashiko)
- patch #8: remove net_ratelimit() (sashiko)
- patch #12: new - mask invalid parts of CAN-ID in TX-path
- patch #13/#14: apply host_frame checks only to RX'ed CAN frames, not echo
  frames (sashiko)
- Link to v9: https://patch.msgid.link/20261121-gs_usb-fixes-v9-0-db121d488945@pengutronix.de

Changes in v9:
- reordered patches, so that patches to stable come first
- patch #4: new (sashiko)
- patch #5: update commit message (sashiko)
- patch #5: init struct gs_usb::cc under lock (sashiko)
- patch #5: if gs_usb_timestamp_start() fails with -ENODEV, detach devices
  (sashiko)
- patch #6: gs_usb_get_timestamp() fix annotation
  (sahiko)
- old patch #7: removed
- patch #8...#13: new
- Link to v8: https://patch.msgid.link/20261114-gs_usb-fixes-v8-0-f615502b005b@pengutronix.de

Changes in v8:
- patch #6: move function context annotation to patch #7
- patch #7: new: add context analysis support
- Link to v7: https://patch.msgid.link/20261114-gs_usb-fixes-v7-0-58b6341b1c08@pengutronix.de

Changes in v7:
- patch #1: update patch description (sashiko)
- patch #2: moved to linux-can
- patch #5: update function's locking annotation
- patch #5: drop active_timestamp_channels, use active_channels again
- patch #5: remove testing against IFF_UP (sashiko)
- patch #5: annotate that driver relied on RTNL for synchronization
  (sashiko)
- patch #6: new: move use of new {enable,disable}_delayed_work() API here
- Link to v6: https://patch.msgid.link/20261113-gs_usb-fixes-v6-0-0c039e1bfd74@pengutronix.de

Changes in v6:
- patch #5: add missing initialization hw_ts_supported in
  gs_usb_probe() (sashiko)
- patch #5: work around race window in gs_usb_timestamp_start() (sashiko)
- patch #5: start time stamping worker if the device supports HW time
  stamping, if least one interface is brought up
- Link to v5: https://patch.msgid.link/20261108-gs_usb-fixes-v5-0-d52dd4940d46@pengutronix.de

Changes in v5:
- patch #1: add new patch
- patch #3: gs_usb_disconnect(): first unregister_candev() all CAN
  interfaces, then call gs_destroy_candev()
- patch #4: update Fixes tag (sashiko)
- patch #4: use stats pointer directly (sashiko)
- patch #5: add new patch
- Link to v4: https://patch.msgid.link/20261026-gs_usb-fixes-v4-0-59e3b6360053@pengutronix.de

Changes in v4:
- patch #2: fix cleanup if register_candev() fails (sashiko)
- Link to v3: https://patch.msgid.link/20261026-gs_usb-fixes-v3-0-3a68f1f62813@pengutronix.de

Changes in v3:
- patch #2: fix cleanup if register_candev() fails (sashiko)
- Link to v2: https://patch.msgid.link/20261025-gs_usb-fixes-v2-0-535d45097f72@pengutronix.de

Changes in v2:
- patch #2: add missing cleanup if register_candev() fails (sashiko)
- patch #3: do not increase rx_errors during OOM (sashiko)
- Link to v1: https://patch.msgid.link/20261025-gs_usb-fixes-v1-0-f74ebbd4da36@pengutronix.de

---
Ciprian Marian Costea (1):
      can: gs_usb: gs_make_candev(): check can_rx_offload_add_manual() return value

Marc Kleine-Budde (7):
      can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
      can: gs_usb: gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
      can: gs_usb: gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation fails
      can: gs_usb: gs_usb_receive_bulk_callback(): add missing call to can_rx_offload_irq_finish
      can: gs_usb: add support for context analysis
      can: gs_usb: gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print re-submit info messages
      can: gs_usb: gs_usb_receive_bulk_callback(): emit error message on invalid channel instead of disconnecting interfaces

Shuangpeng Bai (1):
      can: gs_usb: fix hardware timestamp state for mixed channels

 drivers/net/can/usb/Makefile |   2 +
 drivers/net/can/usb/gs_usb.c | 217 ++++++++++++++++++++++++++++---------------
 2 files changed, 144 insertions(+), 75 deletions(-)
---
base-commit: 81159a672c331993566a12ad8e07532b38355cba
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261025-gs_usb-fixes-250f38833107

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

