Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044026;
	b=jzKQgIglQUk61c2EY38qL5WoLWIylElra+AYpXNe3LouyZ6euM/7bkCOeA2EYtgIRzId
	 T7aB66B6JIos9/JZhyJUquJHiBoikaHhRLfLkMiNj6B6KJS4pJXqdT+r8cEi/pMAD6W9O
	 KpKUdeqNHLK4gebahGIarpXuUgkLT1onTIl2AxF9uFKCyNoImVJ9PgppwYmMvDsEc361M
	 vz40y0vlEi3Sjpy/4ei2oPU0MCKBVsmlhtj/JPXQwvj5jbqu//EW81I56ekFJ46w2cAvz
	 Huu348B067GxtPxM9KVhCFRxpj+5sFuigzvAFGC26Z3Csi8Mu3nmcAuujigG7cMGk+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044026;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=krQq8qzZXFpypv7fC9oqAVUziNPAmrfhgG31Y5FRIkg=;
	b=um4B1u4aqxnUG+JvtyhzONDjzKui1Mvw2/4G4jq17J0w+wRTTraRKio7MVELoJz6Kmli
	 M89k6KvQT193CxRJSCGKl1fPobu8rHx6fJkBQvI+L6vP6+BXWTSmnF9ZT6Dee+g97zW8P
	 /VXYZ+oflmKvBQNGVfSjc9MNbTrr2VfqBJ7VrpbPlwzKrrGoilWAiDWzIh86cnERWOhNx
	 kXnYF3W5rNZtn9k9F/SRPumH/SDeHi1oGCYSW96C3cP+MWwxjzm4BiS0arIWr3sQhDYrg
	 M8hPH8j0QRxDw7hnqAGfWw58wtaOSaR29NQI105wq0lBadb1P3Xypd6e7FtTHTu9Khw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="REXU7Z/q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E188606A325;
	Mon, 30 Nov 2026 13:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E188606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=REXU7Z/q
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1533D205BA8;
	Mon, 30 Nov 2026 14:07:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=krQq8qzZXFpypv7fC9oqAVUziNPAmrfhgG31Y5FRIkg=;
	b=REXU7Z/qrUs16zBbEdtc2OqJTfW/YYVy8sbrEssjLQz3Y5DpjsIaJA7Eob+AQnh8rLIvne
	M83VFgjvKMSaWdqE4VB9B09lMhZCDNWhgX4KgBQLO5yEOjZlBY7QW8KlZz9VSo1+d4PWnz
	PU0CquXzGv4AmZ1qG6DsBNb5GsBjQKEdupH62LExwzzffcvVySn30jjnogtjBHHPSw11zp
	J1+E8jP5V+dWIEK4Ph56+Kz7GZtngh4pJT1Ql40Z9DE/1hk4dotSjEksKXmxSNW+AQ60PE
	UH9C/l2aN3LJvb7v+Gt0k5rqbcOsO4tL04ZRKw5u/+NiFB9eJprVslVyu4/c8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=krQq8qzZXFpypv7fC9oqAVUziNPAmrfhgG31Y5FRIkg=;
	b=KU1qltJGV1X1iOGfJ+oNDkuoDb8ycT/VB26/0+RE5OWLDyFWyi5r+Ot6dTufqqvbgHCwJH
	GREtkkaOACAtbr2k8FLHS2h9Svhhf33wJ3+9/JUZJNegjC0A0N4moDRYDUwItkYdxxvB9K
	oXFZ2xBXBZOearzgZLFu9z8K4SLlK6UIggI7Z0uDG/SVIlvVi/2/amy+yKmZF61Z9LD0Xk
	g8WmUIMqr823kyAMKl8/zQz4Z92HUekU+M+gb/zxNbBdGkNmealkDgO4VO9XFNareUDIvW
	jQzcPOwUJA/W1LGVyh+uatHOrevt66pmhCN82nSrb2K7hWflTt1gIeX344u8+w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044021; a=rsa-sha256;
	cv=none;
	b=P9+4DwfK4k6zD6Bhn8paHlUhXqCtaArLoTQYr1n2bTI9kGNVMPe+xatoA9TDLHe+DLbHlB
	HDfHl8LfA/wm8Mb/BE1pVEjnLrqyOFAipzhQfCoi4V0g99hgOcmdPodFuYfDn/8OSQ5C1H
	ExTK+Z5MzTfINxl9qAbtMcRH4xQKuEUyqsJwTY5NLwlx0GB0PVwcXaIe8pRijYkL0bB6pF
	mihtWzfV+kMSAsgtgRnOl+dpZbN1tTTFudGBHeaJOM70MWVt+S+RR/mhTfb24kP4cOqPjF
	wvxUfkP7QO1DgGweJT/HyhhT9LZrO0fWd2/SrDfqP3fpqY2o+FdTGq7k5i/Tqw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v3 0/6] can: bittiming: fix defects in the
 userspace bit rate conversion and reject invalid timing constants
Date: Mon, 30 Nov 2026 14:06:47 +0100
Message-Id: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPwW6DMBBEfyXyuYvWdiChp/xHlYMxC2xV25FtE
 FHEv8dQqbceRztvZvYlEkWmJD5PLxFp4cTBF6E/TsJOxo8E3BctFKpGopLQcc7s2I8w8Ao2+IX
 iDoE6G9SaukHWWhT8Eak4jugvYY0HT2sW999LmrtvsnlP3r1DDA7yFMn8leEVNbbyrJpKtVgjS
 EhpLuTkUn+5jc7wT2WD2/GJUw7xeTyxqKPw2Cs1/r93UYCgG7oaVJe6Vfr2ID/OOQbPa9WTuG/
 b9ga+c8Z9IAEAAA==
X-Change-ID: 20261021-bittiming-fix-conversion-24a033ebf153
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>, stable@vger.kernel.org, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, Bin Yu <byu@xidian.edu.cn>, 
 Cheng Wen <wencheng@xidian.edu.cn>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2903; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=N/xTUgRKYKyYDahrKYuSIpMMyOIYtbZEvcGKq9894Ao=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmLXntwfXtul5X8tqXM3IPu93UylzgvlH1uOenaxptN
 2v+WOv97ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEDu1nZPjlmBvWfayxnTHw
 38o/EjeUc/Y/OdArvvXoAWM11cN1YcYM/3QS6yUCV2UWm90xOaFxLuroyX0+km82Te5Qs5frbTn
 SzAwA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

This series combines all bit timing relates fixes into one series.
Patch #1 and #2 are by Sureshkumar S, they say:

can_calc_bittiming() converts a userspace supplied bit rate into hardware
timing parameters. Two defects in that conversion are fixed here, both
reachable through IFLA_CAN_BITTIMING on any CAN device that provides a
bittiming_const, and both caused by 32 bit arithmetic on a value that
userspace fully controls.

Patch #1 fixes a potential divide-by-zero. If the 32 bit tsegall *
bt->bitrate product wraps to zero for bit rates carrying enough factors of
two, the following division faults. A bit rate of 16777216 is already
enough, which is below the 20 Mbit/s CAN XL data bit rate ceiling.

Patch #2 fixes the candidate rating, which applies abs() to an unsigned
subtraction. A wrapped difference is read back as a small error, so a bit
rate far outside what the controller can reach passes the 5% gate and is
silently accepted instead of rejected.

Both were found with a netlink fuzzer against dummy_can and verified under
KASAN in QEMU. Testing covered the unpatched tree, patch #1 alone and the
full series: bit rates from 125 kbit/s to 10 Mbit/s produce byte-identical
bittiming at every step, patch #1 alone removes the oops, and patch #2
turns the silently accepted out-of-range bit rates into -EINVAL.

In addition to Sureshkumar S's patches fix another abs() on an unsigned
subtraction in patch #3,

YuanZhe Liu's patch #4 rejects unusable bit timing constants.

---
Changes in v3:
- patch #1: reject divisor exceeding 32 bit instead of using 64 bit math
- patch #4: rename constant
- patch #5: new
- patch #6: new
- Link to v2: https://patch.msgid.link/20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de

---
Marc Kleine-Budde (3):
      can: bittiming: can_update_sample_point(): fix sample point error calculation on unsigned operands
      can: bittiming: can_bittiming_const_valid(): reject unusable BRP bit timing constant
      can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/phase-seg1

Sureshkumar S (2):
      can: bittiming: can_calc_bittiming(): fix potential divide-by-zero
      can: bittiming: can_calc_bittiming(): fix bitrate error calculation on unsigned operands

YuanZhe Liu (1):
      can: bittiming: register_candev(): reject unusable bit-timing constants

 drivers/net/can/dev/bittiming.c      |  8 +++-
 drivers/net/can/dev/calc_bittiming.c | 12 ++++--
 drivers/net/can/dev/dev.c            | 82 ++++++++++++++++++++++++++++++++++--
 3 files changed, 94 insertions(+), 8 deletions(-)
---
base-commit: 81159a672c331993566a12ad8e07532b38355cba
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git master
change-id: 20261021-bittiming-fix-conversion-24a033ebf153

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

