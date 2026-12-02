Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219870;
	b=BYLm8ynCR88cLGhwlQVUyxLT+hhTqkTvY0qUYC1FGpDfmtMbURKDbLlhPLugmITAkWgx
	 oVu7oOKUrctgGY+2YHDFcmG/p4NSkME3EyjZ77cxHuJFfNRpIGJI0dE7arYvfbTmLzIWt
	 qhkX5BHOtugEPVQmNarolbgQuNuF0Y3uz4Dzm+w/Xxk5zHH2HIXXGYVjcfmJkvgqRb945
	 9ZiE/wEQUl4lnN34M/w++2KMYsdaOgRewHLPTz5yu6KlvZPs/zEnshbb/m0llHE5sWYb0
	 uighm053CAnkduSxFza33zhZxLm8naZx2++67f7FG0LTvzjYhK5a4ozK+XMvF1G2Qeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219870;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=INfh/mJOHUF8w9XZLFQBkKDmB9Wm0TBrwr9ggz79QZE=;
	b=MwXF+ue0NzDSiScA1soPt0wyVrdfoix33S7guvRwf3NCeqIEpns0WiU52O9EypGxf01s
	 COdQTcQnrBc0Z3x8RYTlc5mXmZVlrV/K12oKKDCW1R15sptembnFPJf9E32g9nyGpkE/Y
	 ux6lYzNNMPP2zkUKtG3p25VRa4gHbKFOc54NZ/MbDSl+oCaOqpnMf2OrsDfzvoQwrubPG
	 0okd29z+0WbnkZPPC58eXZgaV8yPcaZXyWGBUy9EggFhPL/vDQWZJUkBn6QFbbsq7K6Jl
	 hjKtH3vPbh3AHdtL5unBdserqWIZT1HnDBqYnPrRsaNyFaN3e/Ye33KcaIcirg5MsGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HzfWgGfD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D48606A31A;
	Wed,  2 Dec 2026 13:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HzfWgGfD
Received: from pengutronix.de (p20030102af17cb00796611a948ef4207.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:7966:11a9:48ef:4207])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A1F6A202853;
	Wed, 02 Dec 2026 14:57:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=INfh/mJOHUF8w9XZLFQBkKDmB9Wm0TBrwr9ggz79QZE=;
	b=HzfWgGfDgfZhtY5ObRrGmPHgWt/VpOqif3nuCYqc9qaM5SyCF/J6h6TTjmJrDf8WHkmzPH
	ta5v8epw/sjUz7jJVXxe8jnhMVU/t6Q9aI3vThHAFDtlYHcdSi0bLBZwt20Za4PC+fnE+C
	TczRNYx+1uaKhexwo9SFil9vKj52/dGTDy+JIo9JfEi79mw5ecIRcTWGGIUe0ZaOBx/whK
	n396U+nFrKTocKJ21671vCDkQF5ZH4ISi5Rm4UqDEkZw5V6KgN8BU4DLcjMxfeRGie19Pk
	N6MdPngCOCFJSkgVCRj0GtIiDCdAeUOf/DETbAbqY2ax8p1Z3LYgo9VBvHBonA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=INfh/mJOHUF8w9XZLFQBkKDmB9Wm0TBrwr9ggz79QZE=;
	b=Z6DaVp+pB06MCiwvTpCEhjVdHkDHuKLk3WGIPgaRP+BwbnkwiTkNLeC4HVA1W82EZV/zuc
	yFIS+/AV49VxC/lFg1DfrTMD5Q0/+cEqkuPV5sH1asrRw/JpIYrD+LkARC9b9H3MtA3EXO
	bJxsTqT7jkRhzVY4LvChcSdI5ia9DiojfvleWJZ1yThlQnW5Wz7g+dklbmlnJu2uTgwtrZ
	ySQ0hwVKnew8IgoRmwmkFfUSHp93moUj9sg3XEw1nVAN3GUfm7HE2gEgJIWqkFUpBUDWSA
	W2x+Khw/5McjJPqeRL2wWmc1rXsHmfw3xNeQJuaiNtI96zSoVIaXlUDvgxFqKA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796219862; a=rsa-sha256;
	cv=none;
	b=I+GWBdsfto1ayVLHvIYTAFU6SBrtp4GFfH9hC3TTvAvVctLSBZioZpjNPEFRIRVV/f7UxJ
	okj+u7+zrI1aV7/6JnvpUj1WJJQKb8XjcCelxHk0UxmIFZBC15PoHbbKr9vwJDHLyi/c0V
	b8Yae5XtPlPka7w1FotHg2j7QuGTwfC65eNDF2twSvo4q2GwjtAorf9fWYWZNLds9TUeQC
	1SLgiyp785XV4e+eF/iOoIHfDvvVJ4S3DV74bjWpQYcT4d1DjUUlYO+FM6DkGGQsIE56Gt
	g9CJB+eK/ArGaTBsnfjz83KRZWXFyhT5xNMiSIu3JjUS/a+Is7tKPDgmn6NHJQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v4 0/6] can: bittiming: fix integer overflows in
 the userspace bit rate conversion and reject invalid timing constants
Date: Wed, 02 Dec 2026 14:57:26 +0100
Message-Id: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PzW6EMAyEX2WVc40ch59lT/seVQ8hGEhVklUSE
 NWKd2+gUi9VpR5Hnvlm/BSRg+UobpenCLzaaL3Lony5CDNpNzLYPmtBSLVEktDZlOxs3QiD3cB
 4t3I4QkClRqW4G2SlRI4/AmfHiX4VRjtwvCXx9n2JS/fOJh3kwzsEP0OaAuufMryiwlaWVBfUY
 oUgIcYlJ6c59s19nLX9KIyfj/hkY/Lh83xipbPw3CsV/r13JUBQNV81UlO1pO4PduOSgnd2K3o
 +p67qvzSVaVzLoaXeNHWPv2j7vn8BG1Cd/24BAAA=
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
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3344; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=x3upIH5qK0eIdda67IBGO27nkMFi8OIRna16fm4ZiEo=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWUD5bLHLi8QNRlyVbeGaf0Jux3vrzObMjQnuVEuw62
 f7H3d27u6OUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQATcd3AyLD7cvqW5w1PLkV9
 +tjKmP+hJutLbUTVztQTVbqsu9e9LuRiZLi0dLvzvWU8ZYaidhMOvnRU/fBW7BTnHSXBtqjWuBi
 p5xwA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

This series combines all bit timing relates fixes into one series.

Patch #1 by Sureshkumar S fixes a potential divide-by-zero in
can_calc_bittiming(). If the 32 bit `tsegall * bt->bitrate` product wraps
to zero for bit rates carrying enough factors of two, the following
division faults. A bit rate of 16777216 is already enough, which is below
the 20 Mbit/s CAN XL data bit rate ceiling.

Patch #2 by me fixes fixes a similar 32 bit multiplication overflow in
can_calc_bittiming() for `brp * tsegall`.

Patch #3 by Sureshkumar S hardens the candidate rating in
can_calc_bittiming(), which applies abs() to an unsigned subtraction. A
wrapped difference is read back as a small error, so a bit rate far outside
what the controller can reach passes the 5% gate and is silently accepted
instead of rejected.

Patch #4 by me applies the same hardening to an abs on an unsigned int
subtraction in can_update_sample_point().

Patch #5 (by me) rejects too high values for prop-seg/phase-seg1 in
can_fixup_bittiming().

Patch #6 (by YuanZhe Liu) reject unusable bit timing constants while
registering CAN interfaces with register_candev().

Sureshkumar S says:

Both problems were found with a netlink fuzzer against dummy_can and
verified under KASAN in QEMU. Testing covered the unpatched tree, patch #1
alone and the full series: bit rates from 125 kbit/s to 10 Mbit/s produce
byte-identical bittiming at every step, patch #1 alone removes the oops,
and patch #3 turns the silently accepted out-of-range bit rates into
-EINVAL.

---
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
Marc Kleine-Budde (3):
      can: bittiming: can_calc_bittiming(): catch brp * tsegall overflow
      can: bittiming: can_update_sample_point(): harden sample point error calculation on unsigned operands
      can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/phase-seg1

Sureshkumar S (2):
      can: bittiming: can_calc_bittiming(): fix potential divide-by-zero
      can: bittiming: can_calc_bittiming(): harden bitrate error calculation on unsigned operands

YuanZhe Liu (1):
      can: bittiming: register_candev(): reject unusable bit-timing constants

 drivers/net/can/dev/bittiming.c      |  8 +++-
 drivers/net/can/dev/calc_bittiming.c | 17 ++++++--
 drivers/net/can/dev/dev.c            | 85 ++++++++++++++++++++++++++++++++++--
 3 files changed, 101 insertions(+), 9 deletions(-)
---
base-commit: cb9006be6e667801260d6135696979c17a8e915d
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261021-bittiming-fix-conversion-24a033ebf153

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

