Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037209;
	b=YnlL1Gf62ugxrda7LCQWxt145WlA9cXzKUpmECNyFAAVFKXT7DlSX2zXIM0iZbEJEht7
	 e85fsW7Iq7mRBr4xvZkrjElzacpD0azGi8WletQLmPcAmVCXUu5kDHJP/FwLt89hC7+5G
	 VUFTgcanBlmqa7K+N+wJCicg5fncDslQZrRO92L8kc0v9q0VcMP5xNajQHAI0T9BHDmqq
	 oZfW7/tjDq9qieqN/hI/3SykGJvZJrO5eZFaNZ6nSZBJCpscywr2LeFdZdFqAA2W4kFfm
	 UrzgfGkbu46gREzzzkB19OURUSUE59hxqxP7rFEoVMebX1mjY8XK9JHJHyJBQlZcS0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037209;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9atd26s0JMKozo3vbSnf/1LAIqjrzOA7xHxU0zgW8Mg=;
	b=5h/4Y+UFABpjGZYG2Fb1PZcgkugpcqSifKsOLCfWbpYRtbStQW/DR2PGGxURFGua/gXJ
	 LG8PKN6jJ+ewLuHnF3daOt/dpCJ2LohnM7YK0UtEtRhxvdwy5Um3mTtK1Gz1wYFMHyadp
	 oEkIG+FugtbGSdSbuupt5pA/TOL9DU/wMA6+waD8NBk2/6pdhmfRMC62VjwhVVB+Di/aW
	 HudQ9HUW0awn/hBp7I7apUJ8v9352QqTrlNNsfqYG7t1A3swZ3IiB0XkyGSjm368Y0zv9
	 CLcz6KJipDfQETZ8szgRss4i1EDgHLotDF85jdLUfJw9N6iNEAsBxeZ266k/wYib5bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c0pDT+T7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE684606A327;
	Mon, 30 Nov 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE684606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c0pDT+T7
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 66902205AFA;
	Mon, 30 Nov 2026 12:13:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9atd26s0JMKozo3vbSnf/1LAIqjrzOA7xHxU0zgW8Mg=;
	b=c0pDT+T72GvR0UFMHFwDD3yKWxBIlLkApjZw8y/hZFqAdqAmfyZWSZZsfmJeRY1sBsF8sT
	3qFEnrRyymGS+HPtrrgyXBPqycSTq/P1No2wsSKVP63k/Zn60096mBBfSwjaIvicYpaVdg
	qgfyXz5cEM0i/V8CawUkt36lk7gZPgvvgqgBChXh/WLWuXNk3SUUlCFrZEq/Q4kSAK10WC
	ghCLXgW/mXzFCVv0LwQvrA5cEgkyqb7FVul42d1M4YsnL1J1EUT70k+vTxBn4jp7s0uFqc
	qTtr066Qwt9S1EDqUO3qCz5bvT8YKdnerT1g9M4eH5bjv+88Oif13BHSNp87YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9atd26s0JMKozo3vbSnf/1LAIqjrzOA7xHxU0zgW8Mg=;
	b=Dez4UxlnAx00wmlPpgOrnbDEXLx2xClxEvkYScVwW8KG+PDdW/zwc47FIsDGBVFCksbnk1
	ywZyiL6RVLkZgPwRWBQ9O0kVAEzIqVV5TxVC5xpaa03up54Suz8zSbrBfsEublTR7p9Wlr
	302NUpVEWDNMk1uUVyAQXq2UFncf8ANDZCWjxg47TJE3q979ZnbKKgKGrwqPFxSVqSQqpv
	3OKvl0tEO9WfpT5wh9vIJsVfvhElFmr4IbsOd6J4gmaaA6+aJHnQRtyjXb9uivU9ctd/mL
	yVEdAFvRizdRQxIV5zGzfugl0iKJGMacPfiuYBksOxA+afyIeAGfvI6AJO4ARA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796037205; a=rsa-sha256;
	cv=none;
	b=as7+dB+TEIs7SsXdTe4fiRzutg3/DJAseEFXyvvsxzvaHAQsO0HBV8xfuuvmUwXSENpm+O
	4/R101GfvkT7WGpEvDRxcTdFnoQ7cxPAwUIyHDt9FELUQZRGDPdMJF6mLcjxrR5mg6nylP
	Up3zN5a2oH0bvcfK2jR0ek5oY7aFPOTzDn+stZaWVUsNgVBV/lPjjUwzOv4W7iZqnPw0SP
	fq2skuf//os/EUI5HAK7mfPEq+bSQuu46y4m14wRaWeMYwXlva55lUpal63e+sHjxw4QMK
	NB2QKA8P0uY8V3VB1RtytsJc3ftqlnvFIsf/mx4wK7I7k9DT18Okd+rr0lCYfg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v2 0/4] can: bittiming: fix defects in the
 userspace bit rate conversion and reject invalid timing constants
Date: Mon, 30 Nov 2026 12:13:13 +0100
Message-Id: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NzQ6CMBCEX4Xs2SVt+VE8+R7GQykLrLHFtIWQE
 N7doonHyXzfzAaBPFOAa7aBp4UDTy4FdcrAjNoNhNylDEqoWgolseUY2bIbsOcVzeQW8oeEqtS
 iKKjtZVVA0t+eEvGdvoPRDh2tER6/Jsztk0w8lg+295PFOHrS/zNxEYVoZKnqXDWiEigxhDmZo
 w3d+TZYza/cTBb2/QOIy+YsxQAAAA==
X-Change-ID: 20261021-bittiming-fix-conversion-24a033ebf153
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2332; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=t1e5zbBLPMDXezbnReaROCGwWSvKlZP7MXbse7mSKMo=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmjfL/l84bOXle12vFzNiOqb+Mz2y9Y1Klai00KeHC6
 xVy03okO0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCRDWsYGeZKL9su5nTev1l6
 ff1V15JJSsebjxxyjWWJk37Sry8o8YDhn56vZGjKHGY9/T9/ak75nc+eoMD50PnzdPEHytpn88y
 PcQEA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

This series combines all bit timing relates fixes into one series.
Patch #1 and #2 are by Sureshkumar S, they say:

can_calc_bittiming() converts a userspace supplied bit rate into hardware
timing parameters. Two defects in that conversion are fixed here, both
reachable through IFLA_CAN_BITTIMING on any CAN device that provides a
bittiming_const, and both caused by 32 bit arithmetic on a value that
userspace fully controls.

Patch #1 fixes a divide-by-zero. The 32 bit tsegall * bt->bitrate product
wraps to zero for bitrates carrying enough factors of two, and the
following division faults. A bitrate of 16777216 is already enough, which
is below the 20 Mbit/s CAN XL data bitrate ceiling.

Patch #2 fixes the candidate rating, which applies abs() to an unsigned
subtraction. A wrapped difference is read back as a small error, so a
bitrate far outside what the controller can reach passes the 5% gate and is
silently accepted instead of rejected.

Both were found with a netlink fuzzer against dummy_can and verified under
KASAN in QEMU. Testing covered the unpatched tree, patch #1 alone and the
full series: bitrates from 125 kbit/s to 10 Mbit/s produce byte-identical
bittiming at every step, patch #1 alone removes the oops, and patch #2 turns
the silently accepted out-of-range bitrates into -EINVAL.

In addition to Sureshkumar S's patches fix another abs() on an unsigned
subtraction in patch #3,

YuanZhe Liu's patch #4 rejects unusable bit timing constants.

---
Marc Kleine-Budde (1):
      can: bittiming: can_update_sample_point(): fix sample point error calculation on unsigned operands

Sureshkumar S (2):
      can: bittiming: fix divide-by-zero in can_calc_bittiming()
      can: bittiming: fix bitrate error calculation on unsigned operands

YuanZhe Liu (1):
      can: dev: reject unusable bit-timing constants

 drivers/net/can/dev/calc_bittiming.c | 12 ++++--
 drivers/net/can/dev/dev.c            | 75 ++++++++++++++++++++++++++++++++++--
 2 files changed, 79 insertions(+), 8 deletions(-)
---
base-commit: 81159a672c331993566a12ad8e07532b38355cba
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git master
change-id: 20261021-bittiming-fix-conversion-24a033ebf153

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

