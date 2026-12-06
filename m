Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593564;
	b=AO1JrlZpdy8/fIlHRkyFgyAjUUDSKeNVRpyIc0dIgtYFTYXQ4Z1DNdYQHmxnj1c0dtWm
	 0bR1fEAPz+e+I+X4PIod7elOfh5MJFAyT86BA4utHeNvMFm0WrqLLdKhDo8hGnvDoGUlN
	 80TfkfdhE9uLfHVSOqHZhzRTHcBidbhWsxn89Fes6vXwh84HqawSd6xpHma04fTiMg7NI
	 izukC1v2a5ORhpv/8bBl0XtbBR4b+hVgGp0No7Sn+8BjxDoEiZlgyMs/JwHuDXtPQwT3L
	 qGz66RFZ/pNJL11o3vBeujfBjR/B4P2FJ57OMgGEW6rmCVcS8YBKFtfm9xne2MaWNZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593564;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IwldBdSUVdwZjwiguIT94BJ1mJ6GKEeVWwpiAc/1bEY=;
	b=hOqZhO53rwFV2kURQkKjzU+njPl03ajD0Ivl+og19cBXa04OHDQr8XLnvRerNd6PJ166
	 tiwBMn8i4BHP/NzijKZS9nkwpnYfZHe0wh7CWCRS4Pdb9DqgYszL6swFsxOixG+uQMW5M
	 se9flpx44JhTaP+vR/IujBfTrP3l8RXypw9xq4jQirIbtip87I9vI2Phv4pgKioRJyHaU
	 Jem67PsRHquIx54gh2zKZymwvbC5CDEh1ds7t86mLLPHIW9lyHo8WLe7DnMnKUYr8H+Jt
	 WjxBfCTW9vasv8owGgJolG4xyd49IIWN9uOYvYP8TlrIVqaU4hJbUvsW0XV0zzdDA7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZhPyoMzN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C509606A321;
	Sun,  6 Dec 2026 21:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C509606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZhPyoMzN
Received: from pengutronix.de (p20030102af17cb002bab8040d808c877.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:2bab:8040:d808:c877])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4075A201898;
	Sun, 06 Dec 2026 22:46:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IwldBdSUVdwZjwiguIT94BJ1mJ6GKEeVWwpiAc/1bEY=;
	b=ZhPyoMzNfKYIEJNob5Y4l3PrByxx+5x3L3/sG1TosJQ87ClNDsZj1YXEuD6xOFkaJUaU29
	sG6bVEKncJrPGSihiEJUTixrki1LTAGyeROlYOyVyN/wv0YceKNb2AZ4izP6Chr9zXlhIm
	9FYRMurvWvmaBf/If9vro37gCtC75B5ADJ9R2+V+L3MyRz23wX3hEC7JnHLU7opt39+EF/
	X5WEeMowMJ7b5rwl+Quf1d7JU4Nt4K+0wMFPTL6tkGCzCy0O5tqQ18Y838BpFOrL3jLvcQ
	FAsRrU6VNj5r3guj0NV7pRArgQTzAW10FLArI/EktqauPWMl/jJH5tCuvHZXAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IwldBdSUVdwZjwiguIT94BJ1mJ6GKEeVWwpiAc/1bEY=;
	b=goS2mFcy1QU5UmR3jp/VcIdraU+H5+O3C8K8cmEGyvyZ52DsaJ5+gjG1DATWuW4m1SZYEo
	ubnbIsdlxB5Fu9QRH0iXWt8KlV1w7RaWNjxl7Nqp2XKoNvB4ul2rrUbnk5XZfVysttKe23
	ESo1iz4viZn8ID4smFlQ0G4X2ydUqWDv6CBr7gB3MdNmVkuHdD/ul3x4UdvugTzlE2+Oey
	JEd4KKoV5ycbqJrz/IWhxYev2WhsuYS1CpeBduhmDJdQO1XjMhlguxwLEgruLPqs54P3Qw
	yxUkcWPkQL6JLiISVmR72d356wk2abA3jIr83pKjSVMCcPHsCMCp4k9SY/cYyg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796593561; a=rsa-sha256;
	cv=none;
	b=Zpg3EsLToI5nlkvaAItNfdCDDyoWAh+q2pMfAuHRq8IewcV7PJf/ZH2fPK6tPCo7SHy59B
	eGr+FenrmrLUy/R5qNSZZh7NgZ6H1RvtToEdRXBUYLnC6yjudO9hYNh9fpZvtzIOTqDqNJ
	ZuUYu2S07YNupRvMDx+ltMQ6czu5nG08cM6L1NZ47nl1xxF2USoBcWq5S7wCPvfFqWPkOC
	rGmEaXbOF82NkyLDu+8NbvBg3D468b+t4hsqWwC0MjtTi0FUt8vhJlg691jyt9/NPt0TbN
	SgegRGtjqNSWaF8AgcLYD238ThkhzD9REkmDpA0Q00tK0FHKdwXNqYnRi7FkPQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Sun, 06 Dec 2026 22:45:45 +0100
Subject: [PATCH can-next v5 2/4] can: bittiming: can_calc_bittiming(): fix
 potential divide-by-zero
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
Message-Id: <20261206-bittiming-fix-conversion-v5-2-ad91d197836f@pengutronix.de>
References: <20261206-bittiming-fix-conversion-v5-0-ad91d197836f@pengutronix.de>
In-Reply-To: <20261206-bittiming-fix-conversion-v5-0-ad91d197836f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3156; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=HHUFb08TzSNcvJ80eSttrIsWv66cHIC+1FryJeuwGXc=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWvT7F2Unu8in933z9WdNYJf7NuL1p/9LVroVGN3dt7
 7bgyhWc1FHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJTA5k+J/qFmX4+nqE2uu7
 RdHHfmx/wvbiusL3zRerr0WIfFWxf6/CyHCx5uWaa3eXzWX0PaZTlRMv+uffycaP33ybj564P/t
 T1yNuAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Sureshkumar S <ssureshmsd7@gmail.com>

can_calc_bittiming() scans the possible time segment combinations and
computes the prescaler for each of them as:

	brp = priv->clock.freq / (tsegall * bt->bitrate)

bt->bitrate is supplied by userspace via IFLA_CAN_BITTIMING and
`tsegall * bt->bitrate` is a 32 bit multiplication, so the product wraps
to zero as soon as bt->bitrate carries enough factors of two for the
tsegall values walked by the loop. The division then faults:

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:can_calc_bittiming+0x32e/0xcc0
  Call Trace:
   can_changelink+0x8ba/0x2060
   __rtnl_newlink+0x1013/0x18a0
   rtnl_newlink+0x6b/0xa0
   rtnetlink_rcv_msg+0x6f9/0xb70
   netlink_rcv_skb+0x11f/0x350
   netlink_unicast+0x5f5/0x860
   netlink_sendmsg+0x70a/0xba0

This does not require an absurd bit rate. With the segment limits of a
typical controller tsegall reaches 256, so a bit rate of 16777216 is
already enough to wrap the product, and that value is below the 20 Mbit/s
CAN XL data bit rate ceiling. Any CAN driver providing a bittiming_const is
affected; reproduced on dummy_can. Triggering it needs CAP_NET_ADMIN in the
netns owning the device.

priv->bitrate_max cannot guard against this: can_changelink() only consults
it after can_get_bittiming() has already returned.

Since the dividend priv->clock.freq is 32 bits wide, a divisor that exceeds
32 bits would result in a quotient of 0, which is not a valid value for
brp.

Check whether `tsegall * bt->bitrate` exceeds the value of an unsigned int,
and abort the calculation for this value if this is the case.

Fixes: 39549eef3587 ("can: CAN Network device driver and Netlink interface")
Signed-off-by: Sureshkumar S <ssureshmsd7@gmail.com>
Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/bug/linux-880c95de-8fd9-4e53-8531-985d9b140f44
Co-developed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index 42498e9d3f38..8889d55fea65 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/units.h>
+#include <linux/overflow.h>
 #include <linux/can/dev.h>
 
 #define CAN_CALC_MAX_ERROR 500 /* max error 5% */
@@ -117,10 +118,15 @@ int can_calc_bittiming(const struct net_device *dev, struct can_bittiming *bt,
 	/* tseg even = round down, odd = round up */
 	for (tseg = (btc->tseg1_max + btc->tseg2_max) * 2 + 1;
 	     tseg >= (btc->tseg1_min + btc->tseg2_min) * 2; tseg--) {
+		unsigned int div;
+
 		tsegall = CAN_SYNC_SEG + tseg / 2;
 
+		if (check_mul_overflow(tsegall, bt->bitrate, &div))
+			continue;
+
 		/* Compute all possible tseg choices (tseg=tseg1+tseg2) */
-		brp = priv->clock.freq / (tsegall * bt->bitrate) + tseg % 2;
+		brp = priv->clock.freq / div + tseg % 2;
 
 		/* choose brp step which is possible in system */
 		brp = (brp / btc->brp_inc) * btc->brp_inc;

-- 
2.53.0

