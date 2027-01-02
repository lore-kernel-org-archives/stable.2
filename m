Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891053;
	b=SFj2gkUQbyvJOjCR3FdVVoG01Ea7kqSxMewfDJUhYKcX3yS+msfEDzl8q5jTKSjSJJBy
	 wfCfoOyYInKY52XT11WqGlD0wvUh5kccCYYtQnXH2B+CFsruIonyNe0OlWSda/qtBRX7r
	 z4LbXEEv47PSfpgAZjyelDnRNnT9h7sxb2yrXLZJI16bjs4AkoMp7EpcWjIbgHEhs9XIA
	 pCUrFbyC1JE9TLxzlso/H7GRF0hYlWfJrgk/JD0pB/XXD0P7Pacd+7ImU+7vTYBWrNVT7
	 XgkKs8ICeHD89pxwwrqAAblYkWj5HJa+R+kfRmWfpjM1q4pen7c/0KF6mTDNWr466yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qeHRloIkPhUnoZ+EiAoTGg8FrZ2tuq3OgCLBTgwuyO0=;
	b=KQtotual7vomrPHZyfYSh05obQET4kjzLLF9FsUtECohyX11nlepL/XERaePF/XCcWhb
	 mkWsFtBSYKM4rUbFvo3RaStbTHIPAxkoNk96Rx/qC0bf86RBQ5LtBfs6R06psMUCz3TCR
	 JziD4duh34ZxOVFUv+rD5jifFpBKc+8XbP1vEp4znzH5IE0Q+jQsCBkVHgMWOm99RwM2P
	 LtBNDlHHynt7AD2YCxsmi5voPQvtNUviEsyUi9N0aaK/ifPqpmnEYDP58PELwrALEz0NQ
	 S1Zesd/thO156JDt9L/bNPVblQR/xwGvNjrMzH1Tbb5t/zSkT19/w0+Meb63BdY8RmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcL2hZe;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD354606A692
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD354606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcL2hZe
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce48c455f41so2912633a12.2
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 03:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891052; x=1799495852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qeHRloIkPhUnoZ+EiAoTGg8FrZ2tuq3OgCLBTgwuyO0=;
        b=EQcL2hZe1YrhGc1oXVmH8jVJetsdNr85wY+fOfWW4AgBAMBT2OoXWtsBtwood9E0XH
         +aR+z5prlE4XmBThNMWSIQQsnA8zGaGI+vFxtH9270kLI0QSoTRaMMuljGppiHYj2olc
         9S+TFKrgc3gBZaVcYuDcW0ajW1pbzHGjSCWvc7qg0lLps3/RisILfaH4k5GtuFlS9OxP
         J2xMi5QOMY5J4GNGkS0vdUzuwHOegyGBo/IhRnz9m7cHu2Ng+KpNNAm97ID0pCYVFpgQ
         OwyXPbVR+X279qjdscNjsWI7l49hU9ZJPLgGsY6zJztQYRMQZBHkgoAViEAydXI43ZcR
         G59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891052; x=1799495852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeHRloIkPhUnoZ+EiAoTGg8FrZ2tuq3OgCLBTgwuyO0=;
        b=HQiYKXP3HXMmFqdJs4GXNgMIpUR0dJLOA0b53jLReodyQHIQVtO6Q/gCzAtOUybgg2
         o8rT41UUp7I4jAyYwfVzdsDf94C/rqEyijhop+DVWdYPAVHvX2w9ZPNd4OnSY0n6yWRA
         gU431RCeiZb4SlpReQkYn8AdZ91w8bT7HHNLgtQal0BrNyYSEeiGZqJpOvM/GUlfZRjf
         lTTAI1rTKfAPYU50FsaiwvALZ5AECbUk+yDe8xKB2DHkGNap5ew0dnbaD1yKxrCc+qsm
         CADyCFz/e4bSuOYVNvFI/KWhCXznsIGwOxoe0zdyd3REYd3wDlORxA3YpljhBd6GMJ6l
         Dc4A==
X-Forwarded-Encrypted: i=1; AL+hErEwSen4C5lMFb7xO9JoWUet57cso3yzMLIUIJANGxj1pjRcPE28MkYjp/3miybwp3AlDUZ0bCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaY00lslrI+t8bWINVxh4vcDQUQF94iHaoBSDm/cxQmwWdP+OJ
	r2d5KwLvActPJ0VARfTCwHNFaEh/vAiDYBoNeDDP9/DcI7BtEcFVeXKP
X-Gm-Gg: AZFdTZf3hfKw1weQbxOxBj/8zLL7Rd3Wpd1B10VCOeonmV9fGohJVY4Z6UySRFz6Uhi
	L3oXDWWQsZV3u5wfBSqfdAZvHs69MusueDPwIMfmYUOGZxiLrBXLVEJDlBueBNGorTQIre764ew
	Pid3DowpbBhbrhFtlxNQhDhRRRr431yPQiwwNQ4CPZw2srYDoE1kS1gz3Lc+ua5CQwWPIg1wMxJ
	2cbgp27bWpCgdOixs84gfT364rGDOyoQCXzWm5av7FwgItVZZou1GErqcGIbdyYyDpZDvrc27AW
	afbPhoPhK6eOkfRNkh+mCVf2Mqm+tRhZpSuYhDT58IyqqrLK1zguUnecaP6848bhcY+6QPm0uwx
	1d6fN4jrvu5MuKa1q0GbmZKEZDH3uz3cPfePTmAdWD9IM4YU0iFlrtwcSnx395aD4FgF6fVZEUm
	GFEwhoCkKanps2N4TkBlq6SJRP/NQNANqusnWELoajOG0klescStxqw4pHWjCgVVnuwmKSaqUFv
	DMqc8bbkrq1GxSea7aubvJpUGEQEZzvDPf9m/yuts8gIQcbmbrlc01XOhZz40v5pWdm8rkhUaFs
	nHhSnGsHoIDR+RlKTk6UtEOPsKyjSRAAY3wMMgy+Rkdn6v9CnmhLPILkiPUfYPZThEtzCltcuhe
	AUiR5wxSET+YGQhkXNA+p263wckRWvJj7thJoK9ZMeT3RkW3A
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr28573022a91.3.1798891051575;
        Sat, 02 Jan 2027 03:57:31 -0800 (PST)
Received: from iris.localdomain (sangam.nsit.ac.in. [14.139.226.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm43118275a91.0.2027.01.02.03.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:57:31 -0800 (PST)
From: Vansh Kasera <kaseravanshnsut@gmail.com>
To: sean@mess.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: rc: ir-xmp-decoder: fix divider left in nanoseconds
Date: Sat,  2 Jan 2027 11:56:58 +0000
Message-ID: <20270102115658.588-1-kaseravanshnsut@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>

The XMP decoder rejects every frame, so no key is ever reported. Infrared
durations were changed from nanoseconds to microseconds, but the 2000 that
is subtracted from the divider was not converted. This makes the divider
negative, and the decoder drops any frame with a divider below 50.

Subtract 2 instead, which is the same 2 us as before. Tested with
rc-loopback on the Raspberry Pi 6.18.71 kernel: 0 of 30 XMP signals were
decoded before this change and 30 of 30 after it. It has not been tested
with a real XMP remote.

Fixes: 528222d853f9 ("media: rc: harmonize infrared durations to microseconds")
Cc: stable@vger.kernel.org
Signed-off-by: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>
---
v2: wrap the commit message at 75 characters, no code change
v1: https://lore.kernel.org/linux-media/20270102110851.1436-1-kaseravanshnsut@gmail.com/

 drivers/media/rc/ir-xmp-decoder.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/rc/ir-xmp-decoder.c b/drivers/media/rc/ir-xmp-decoder.c
index dc36b68..69ab688 100644
--- a/drivers/media/rc/ir-xmp-decoder.c
+++ b/drivers/media/rc/ir-xmp-decoder.c
@@ -87,10 +87,10 @@ static int ir_xmp_decode(struct rc_dev *dev, struct ir_raw_event ev)
 			n = data->durations;
 			/*
 			 * the 4th nibble should be 15 so base the divider on this
-			 * to transform durations into nibbles. Subtract 2000 from
+			 * to transform durations into nibbles. Subtract 2 from
 			 * the divider to compensate for fluctuations in the signal
 			 */
-			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2000;
+			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2;
 			if (divider < 50) {
 				dev_dbg(&dev->dev, "divider to small %d.\n",
 					divider);
-- 
2.53.0

