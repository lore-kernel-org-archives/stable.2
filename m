Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593564;
	b=srHIe+d9MFbCm2RHMLqoTonSFxXyhUG2Aw2yhflNDWy55kvCJF+XhtdAVJWNqOZXHOMV
	 blSPsC5MRBJIckUTO/Vczan0s2v8p2gcDUkAnkIxBsJdt2cWa3szGaVH6bRFoHk4MGhvW
	 MInrARIhVB2kcBRo2xdLN/Z8YwXHdYYvgcZ3CXAPYsqfGGRHga/iW65hV0zer2lTNJyTH
	 AvywVMUy3UNb+V5AYYtAK58PKOyizQk1FnUAVefnlS5OTcye9eXhl04Rg2Y+vZ3bEngOO
	 lMxbmBJR/GIIlxGBkC1j9XyHoGXjKJiK2oA6UwR4BkO9lMLAaurIfGs+UiRVNHMOOPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593564;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i5HbnWsafcwN4NEYuNGWVVs2LsscQEQseve5WttW/fQ=;
	b=Jc2FY7Wpsf1MswOnpy6JEPZOf9WNoYui++b1+E7oCqtP3G/80nAt1+NH1dYBRUvV3X68
	 MfVNFHqUaX+k9VPDW5l/9Ej/yed2P9FI0x5WxeZouBn4ITi4qezIArFTvlZOdjnPaRE94
	 os30R/3YIu5ctQUKvAgJuVGq1wOqHX2eIMWCdfcmPDcNfbv4tcdS2beXDAFUD85nDM8Op
	 Vle3uXO+VVeKarkVkilJmqvha4H0t03tIZa7Nn7Sr5DgZCtv1TDj00ZUBdrmzVL1N6Lmd
	 pkddwssiIGSOqng81Mb76VYm/11THBOHpB+RoR+2IGd8hXwSbw0N7bgQe7uWhckw3fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Bj1iZ/t2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C433606A31F;
	Sun,  6 Dec 2026 21:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C433606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Bj1iZ/t2
Received: from pengutronix.de (p20030102af17cb002bab8040d808c877.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:2bab:8040:d808:c877])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B5DAA201A64;
	Sun, 06 Dec 2026 22:46:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=i5HbnWsafcwN4NEYuNGWVVs2LsscQEQseve5WttW/fQ=;
	b=Bj1iZ/t2Jm0cz4Q0UQkTFA7q+yEPA1X6deDbN2IsjOmR284xMKRnmtxcvBHFR9Mt1UTNWU
	MSnaJ3TZg42QE6M9yQ83xhjbC0XEVspSd4sYTl2ShDdXpQjcUaHR70DaC5Yrr+ZD0uCAAq
	KTV2hrWD2KdNjEhquK97H1OGVOGf/n4ElJowfTfVr3PGmz7+hf/3inw6uraCO3xcjqei9n
	skZ33WHAzt6SIf9V2P3mxw7k6edbablWt2RgwBqmedn5lDRYhpWvDyTQX/EAQm68U14RTB
	gyOSedk1v5wLcK7eBAJqab1I35qS2W0+VDqkH7F1IeWLPb05EsKQG/6XJxZ8Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=i5HbnWsafcwN4NEYuNGWVVs2LsscQEQseve5WttW/fQ=;
	b=ZAxVJ2nFpH7TO/iajC0g/oaUzNAiYpu0e4Vz0IKc9B4x/qfT693rq9sf5avD4m1X8vOuF8
	WWnAoHHVQSX1IblRm/K/TFS6x7zx4Pp+6WJoLXYM1WAw9e/jY5Iq4dcgI+CmqW6YT7J9Po
	IyIvUsB227Ed88FCQVm58VtlhQXFwIsWnTgfmXRy1EIaN6yMIO1jkp26wtmYDCMgVrnNrG
	Y1JELiJPWbPZPrWT8VZTx22zaqd1MJkz2WSHVtswpnQk9hIRi8AVJ1u4lpTqAMxwfU76rT
	6iVr7xemqNEp1sLpV/3EnHdfKwrj3P1tPTmU0zxmQ/hIY32cLkrCdlQd8Tz2uA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796593560; a=rsa-sha256;
	cv=none;
	b=QwbQpYns5zVvkBQ8Za4oCjlMXU/KrNoPUJKCbJUy0sxkZJLDCCFle+1ogGmbxW67AW45fx
	DCxn0zt9iH7CreAP3LjU67qBSbaHGr0yuVZBatWEJbbxeFxCZk4PaIIneK6zpLRi3QAKIy
	731cD/U/qtNR9QODVo7f5rwTtsgMLzghYFx81CxOu8i18JxoAwWR68SrPfHILA+dpGyDAC
	1wt5T4gUhyH/onSQ9suqH88/6rwIIwgbAHn0wpOq+8jPimXAb7zf37h6NiKMzlBWYeP/bM
	HpH+w0DH1fEtIpoA4BU5xZZj6M65WB4drGCrqSAFE65S83KxnVudMxwRQibWXQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v5 0/4] can: bittiming: fix integer overflows in
 the userspace bit rate conversion and reject invalid timing constants
Date: Sun, 06 Dec 2026 22:45:43 +0100
Message-Id: <20261206-bittiming-fix-conversion-v5-0-ad91d197836f@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PzW6EMAyEX2WVc4OchJ+lp32Pag8hOOCqJKskI
 FYr3r2BSu2hP+rF0sieb8YPFjEQRvZ8erCAC0XyLovq6cTMqN2AnPqsmQRZC5CCd5QSTeQGbmn
 lxrsFw27istSgFHZWVIpl+y1gvjjQL8xoxx2uiV0/NnHuXtGknbzf2uAnnsaA+jMMzqCgFaWsC
 9lCBVzwGOfsHKfYN5dh0vRWGD/t9pFi8uF+PLHII/DoKxT83neRHLiq8axBNlUr1eWGbphT8I7
 Wosej6qL+S1OZhrWwrexNU/fwI638ouXxB63MNKux0VpbJVrxjbZt2zvM5xU+vAEAAA==
X-Change-ID: 20261021-bittiming-fix-conversion-24a033ebf153
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>, 
 Sureshkumar S <ssureshmsd7@gmail.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2578; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=L/pHWt9f8aFxRfDFpzujszDW+cloQTmGmp0DRZXsn3s=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWvT7xe0DbXqUI9mjv/GknVjEW8bQrVQXeWH79+kzGy
 K8N6pf+dZSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiXy0Y/unfTzb2vX2tke2h
 I8Phb7d5G9coSwQ1ra2YfGL9qzUmJ94yMrTYZondSXsilpcfl7ar8fcfs9czV8+5XrH8yw7bmxo
 7n7ICAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

This series combines all bit timing relates fixes into one series.

Patch #1 (by YuanZhe Liu) reject unusable bit timing constants while
registering CAN interfaces with register_candev().

Patch #2 by Sureshkumar S fixes a potential divide-by-zero in
can_calc_bittiming(). If the 32 bit `tsegall * bt->bitrate` product wraps
to zero for bit rates carrying enough factors of two, the following
division faults. A bit rate of 16777216 is already enough, which is below
the 20 Mbit/s CAN XL data bit rate ceiling.

Patch #3 by me fixes fixes a similar 32 bit multiplication overflow in
can_calc_bittiming() for `brp * tsegall`.

Patch #4 by me rejects too high values for prop-seg/phase-seg1 in
can_fixup_bittiming().

---
Changes in v5:
- reordered patches again (sashiko)
- patch #1: ensure that pwms_max + pwml_max doesn't overflow
- old patch #3: remove
- old patch #4: remove
- Link to v4: https://patch.msgid.link/20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de

Changes in v4:
- reordered patches
- patch #1: reworked patch description
- patch #2: new
- patch #3: reworked patch description
- patch #4: reworked patch description
- patch #5: reworked patch description + add Fixes tag + stable on Cc
- patch #6: reworked patch description + also check brp_max
- Link to v3: https://patch.msgid.link/20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de

Changes in v3:
- patch #1: reject divisor exceeding 32 bit instead of using 64 bit math
- patch #4: rename constant
- patch #5: new
- patch #6: new
- Link to v2: https://patch.msgid.link/20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de

---
Marc Kleine-Budde (2):
      can: bittiming: can_calc_bittiming(): catch brp * tsegall overflow
      can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/phase-seg1

Sureshkumar S (1):
      can: bittiming: can_calc_bittiming(): fix potential divide-by-zero

YuanZhe Liu (1):
      can: bittiming: register_candev(): reject unusable bit-timing constants

 drivers/net/can/dev/bittiming.c      |  8 +++-
 drivers/net/can/dev/calc_bittiming.c | 13 ++++-
 drivers/net/can/dev/dev.c            | 93 ++++++++++++++++++++++++++++++++++--
 3 files changed, 107 insertions(+), 7 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261021-bittiming-fix-conversion-24a033ebf153

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

