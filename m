Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316369;
	b=vN26ILMzRfh4y5huadJv5gxf+qXzVDHkyLp7AT2popzVW5EXKjXYcwjoBl9Ed/ofaEUN
	 iv55tEPW1JJL1RqGe6BRKeh7u0UPnVf26eGR65OPneJIiCHbGy8O5v/sHCgBLe+jC8Dgl
	 5HadAnueMxlMv7GF9rspQz0F1NrA08VQ+vcrbdaASYex/24nvt9cju6G7iXVlODAHQvFB
	 DhejBwySCPP5b3cpjPkQWv24ZjyjbRF8B5UYywAt+alxg4PCvV1W4ZvxJuehuD1/HywNa
	 0iabfHYzxoyn1S3goJ4RgBM3lvd6h5nqIWwT64TSwEi/S+H8t76SwQR9oOqr9UcJ4UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316369;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/Jdt2H/I797MuXn1HTMpnuUtd8Gy1oDItr5JWti6EQU=;
	b=Q4TnGAMZF/QO1rCK7xqqbVBX2klFXHgc30eRh2pmXmpF4Jn3WDat+bJSIL3qZgkb16tw
	 Lsb1/b4007EAsOrLHdHrPL7soWnJFFsHBkymV5clxBrRodPJii9pHRnOi5TUdd4Brov0O
	 MiePwrw9yOio3tUv/pKr+jf+Lkei+qVQlsIyjkTEAcy0sXXPwdWUVKWsrUgUvYEGtHGzA
	 A/LvXDaVGbuux19HDEJYobjzn0FXxgQw/jV6L42jYslz2DnA38Zw/B4QXTzTw5cBwHIvF
	 8MzfuRAOGd/4VzI3NTypYkmVIFrNT/iCAXPQtyo+Xgx7xl2PASo1F5RsAQTAz7r6chw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W5IoKUZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC0D606A31D;
	Tue, 15 Dec 2026 06:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W5IoKUZM
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A133120295A;
	Tue, 15 Dec 2026 07:32:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316365;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/Jdt2H/I797MuXn1HTMpnuUtd8Gy1oDItr5JWti6EQU=;
	b=W5IoKUZMHzE/PlL4BZpTx/qbf1+iBb9eIZa/kKMTFHM70Ol5NgItXDxv7kYaIWfvu+L01J
	MM8zcns4FQsO507TngzqCcv9NY1aWh3XC/fStDeP3rGzYgOdFErbeWKjtmnNFGrM2hQM/1
	UV23g8HDzFpeaxpk8ejCQYwcluGxVQzLnWJHT2Mf5su+jIZy9LLjNQS7AWlR6gr2EnWA51
	qaQ5g6FeLbBpwvGQD7zuDinbHqI32GA1p2Wbc8Mseu8KHNcvf+9jf3np6REpLar8XJbKIU
	mMO4nbmEUSz7McL/DKJGfER8M5NOwkvTMtdaMQjcGpQ6scbazjUJ/CHm37jVTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316365;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/Jdt2H/I797MuXn1HTMpnuUtd8Gy1oDItr5JWti6EQU=;
	b=e/C4QiBdGO4ilI7hoZu6dixs86zuHKqRlZHTDOAejxiE358gC1NTpkHT5gVjTIZFOGed4J
	qDw1a7a3R8gK1zLhmDrnqheLu4kdrG5bWDdC5dYNH76yeHEyQP7qfSHeUAI5RWy+9lvqg1
	SLmldDRthPNYlizWe3Ak9B/Y//P9o40eSR5vSn2EYELJYXCegAeHBa2jse9LrtCyGHr7pv
	ih5PZmdSS9GF2IBoKio40Ta1VWAZMdHPaLx4Cqt3duocRft1eNraamnWEPwIBBW8IZphuh
	hcBcF1U4gFROwGGNAvmOq90Ryyu0UH/u2xGLoxbwHiS3ovyjx20tFV3BycU/iA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316365; a=rsa-sha256;
	cv=none;
	b=EvcBvMxpgDSM5igJrVIg9Hy4SbrB7toemC/z3HgLmUg/NUcxVAfHnmfC+3M5X/yX0rTKNF
	A7NWwJE+b+NUnG31xsajfaI2kK3KANh13dgKWKZu5wIL8btBKAKBMNaXDddLqeKNBtCc7R
	lHzhXOrNw+1qwEYFMRZdMq5M1jCnvtvrImpJHZHX0R4cWdeKA3DH+RPC36PNeEwYA5+m8+
	jfHLdF94FNPFuta8osDLUCo7NUR8rfD+fcQOu0CkEb9Q8yZH1eT7TgVfgMDwuF0jba3JtE
	RBY6UMpMufpPB02T8AHJZ9ZgxX4t3huSj2+8il7zCQlvgrrN9E+j95mFgTJm5A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v5 0/8] gs_usb: fixes part2
Date: Tue, 15 Dec 2026 07:32:30 +0100
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PTU7DMBAF4KtEXmPwb2i64h4IoXE8SY0UJ7WdK
 KjK3XFNF5VoJJaj8fv85kIiBoeRHKsLCbi46EafB/1UkfYEvkfqbJ6JYKLmXDJqFO3j5xwN7dy
 KkU4QkqCa2U7pRjas5SRnp4BlnaPvpAVPPa6JfPxu4my+sE1X9vY24HnOX6dbwEBE2o7D4NKx8
 phK+mUA5wtxcjGN4bt0XnhJlHqCve7UWzhl1CpeWwkmdxVvE/p+TmH0bn22WNhF3FOHPUpk6oA
 gwFipGtAPKXlHcbVHyUzxg1KAxhpp4SGl/kWp64Ed1xptbU1j/lDbtv0AtB1HXe0BAAA=
X-Change-ID: 20261130-b4-gs_usb-fixes-part2-50df459390c1
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3001; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=9lPgRg1D0NAlE4gozvPPw3BxN1vYUsqi1mt30f/dp4k=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM8okPsj8PIDPf/ZKUKKzSH2O2fvl4u53+G6IKvh4
 sZlf2vbO0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCRlecZGd5O9wtTvKFWLzLn
 wPVj/R57m3y/K7lOVjvoppvAXSx54zQjw8fKysVn5LNv6ZlPntmbq79xww2FjxGH44/tDWDa5nr
 VkRkA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

As part of the integration into the mainline branch, the existing "gs_usb:
fixes" series was split into two parts when moving from version 10 to 11.

This series contains the patches that did not make it into version 11; they
are fixes for issues discovered by sashiko.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v5:
- patch #6: if interface is not ready only increment drop counter for RX'ed
  CAN frames (sashiko)
- Link to v4: https://patch.msgid.link/20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de

Changes in v4:
- reordered patches
- patch #4: directly resubmit URB (sashiko)
- patch #5: directly resubmit URB (sashiko)
- patch #6: add missing return NULL if interface is not ready (sahsiko)
- patch #6: directly resubmit URB (sashiko)
- patch #7: directly resubmit URB (sashiko)
- Link to v3: https://patch.msgid.link/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de

Changes in v3:
- reordered patches
- patch #2: add fixes tag (sashiko)
- patch #3: explain why no fixes tag required (sashiko)
- patch #5: increase stats if interface not read, in case of error check
  overflow first
- patch #6: in case of error check overflow first
- patch #7: rephrase patch description
- patch #8: don't drop CAN Error frames with wrong DLC (sashiko)
- Link to v2: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de

Changes in v2:
- patch #1: new
- patch #7: gs_update_state(): remove unused parameter data_length
  (sashiko)
- patch #7: gs_usb_host_frame_header_valid(): fix typo in error message
  (sashiko)
- Link to v1: https://patch.msgid.link/20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de

Changes in v1:
- Link to previous series: https://patch.msgid.link/20261122-gs_usb-fixes-v10-0-7c165c35d04a@pengutronix.de

---
Marc Kleine-Budde (8):
      can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
      can: gs_usb: gs_usb_host_frame_header_valid(): move gs_host_frame_header::echo_id checks here
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames

 drivers/net/can/usb/gs_usb.c | 233 +++++++++++++++++++++++++++++++------------
 1 file changed, 168 insertions(+), 65 deletions(-)
---
base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

