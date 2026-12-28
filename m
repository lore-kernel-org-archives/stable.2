Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467771;
	b=RqFyaG5pJcyiAy/upxFSG9b3LlEbDRmIAvrq5+S8eeVYC9EP9CbAf/cvQn9a1B8/i3y9
	 0E7dJ8tFJwKLwQezy6re6dm5v67a0ZSTrb0ttoMmEUK7+iGg+GrjFtTvTJPCAGGTaeRob
	 0TovSi06ZrjbRF5HTLxduhcGAA4dSkvlLvE/NixvYW9fAQ7eX7XNArNP5WZyNUEMhHW4W
	 jUfAh6fwKT2LWzR+8WdgfWawuyQ/y0C+BMvRj0iE7LmBMMsM5ZrcGxjoXJclgi+r9uIBQ
	 ySzBX9sy8HtRvFL/abOi/LSEt6DjQ+o8/P39/g53dTgs79i3ISlF+6oXKmhn8+1DQ6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467771;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WbCtdf8JAakGmrsIEIEMhiv97P16QtwBmqIJcD4D+yQ=;
	b=XrT6jYFLZy0nnO8T4PdygTGl52AFVmGgmsoaKz3oNllwbEJ5shuEoAimZdn2Jb/MhQns
	 mPgswdDdecdlvaall+e5Ahb8EP5SLKcrA8HlO3Z1ZdXNMcWWDMitnYg+/xbi+Y0k2bjiL
	 tJuCwa8oRKM7So9tZJXZZEtcui3CHLrItLDsY97uEaqMgCu66HPAYTW8OyLWlHXaNeAPa
	 Y6Xea1LJSCX9CGeVTb3utyYHAolgs5mYwryT1V+RYSWd4ljWWh75ZgD3R1/FIAdAyy3+U
	 jI8zHgPaXGYLXE129pbRElTAERz7m4A3Z0hvDRWnSkqWCRWfoGdfBQIKn084+dW7ANA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9KUSxLr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22834606A31F;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9KUSxLr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798467770;
	b=ZAH/sxHqoB25xKoG4k4f7w+l9xWoTgOt9ui2Uu7BuSFXZ19/6fKAmfYXzq9wibFjfVDU
	 I/swmJ6XNGooSogmO7rcEdmcto9OD9/xSVTYu8o/UQcsmpj81iQcr1nLORUCRJwyakaRe
	 40chGdsQjeGZHJxBrnH58+2C4yzSsvS6iA9E7E5MM5y4/DXLDnQaa+p+BdcPNEs8+tZEd
	 XUKUEjCw8RZTMCAVlI+m7SwstfvcMjr5QQy3tki2D2cpJFzNe2ScNPxX/aXhtsACpFxke
	 xIbgkXuqrlmAfSAD1l88obh5FnkLwBxewTLlf+aByxH08HFTA6cxv5YVx5NYtLF3t6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467770;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WbCtdf8JAakGmrsIEIEMhiv97P16QtwBmqIJcD4D+yQ=;
	b=amdWFq0qYW5i7K364FmmVMFZNUtU28sRZ8UTlI3nCD08PncxZLOHZ6kse3NmW5blk15z
	 Y2ddAF7e3jd50JWVR5qYBZwr95is3qB2EvQ5sa2HFSHhw518i5y2jXkmtRbnmLCOZx6Xv
	 VQ6E2vPFCJWQqxJ5taOdkV8aIncODNvYZIpgrWiPMYmwj5v6/VQKqI0+/MF0vCdnHGfkK
	 EMm7WO4dMRJPbm20pC9A6Oqje3PVyPPm40hQfmB3oPuBupKs3V1jRCVjSPA8xdcaY7DsI
	 rIYGSlZ0AprQ7lW4vm2YFczpAMDcVnzHskLeE1yqKJhFZqvFk3++cvAtnhKVQyqoI9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3AEAD1F000D9;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467770;
	bh=WbCtdf8JAakGmrsIEIEMhiv97P16QtwBmqIJcD4D+yQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=T9KUSxLrmBZmFoJSTuKOqf9kgal2ojcQsrdPUsI7+TPJKScuxggkIIccw0jjfx4Vt
	 tGKj8nF4XHPu3fnKf7xQh8mRYYGaxgaqa6vkXDgMAwt1TpH5Nk7Lz7Vzowc4XZqE6O
	 Dz57mXO/d7+37jxV7b/mYXAzpIFBbQiiD5sbuM6bOg+G8uef+qwfcDR8BP/OLdMUEn
	 WZ/2I8GwfOkEazDUflh8umQFRcHrK5zuO9qFJpXgIBotcIK0sFOcel45lTlWhGh/1s
	 QxDtALlm6ZFJYHdIYPTloyP3pKd+a17T8EQhJiPp99YCgCRoy3ueIHKSZV8+QHVlu/
	 HIbGwdc7+3TfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D4C95837B;
	Mon, 28 Dec 2026 14:22:49 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Subject: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
Date: Mon, 28 Dec 2026 15:22:48 +0100
Message-Id: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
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
X-B4-Tracking: v=1; b=H4sIALhwMmsC/z2O3W7CMAyFX6XK9Yxat0lMNU17j4mL/DiQiaYsa
 RES4t2XwjT56vj4fD53UThHLmJs7iLzNZY4pyq6t0a4k0lHhuirFtii6hAJyuQh3yDEGxconDy
 0EqXxXnltnKi5S+anW2Nfh5cuq/1mt2yg7cKawmCzSe60rS4xmezBzmtyDFe9G/4wmX/W2mh5s
 cTEpZhno7F5H/qeyEkHymEPA1IFdENt02HwCvfVUp/HycTzzs3Tx//bKqa4jA1pq/ZaShd834Y
 WKdQhRKNDx4ao7VXQnkgcHo9fQJ2BOyYBAAA=
X-Change-ID: 20261228-smd-rx-fixes-send-0525add6d7ac
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Stephan Gerhold <stephan@gerhold.net>, 
 Olivier Pinard <olivierpinard92@gmail.com>, 
 linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798467768; l=2234;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=XsDfgxxsWlBmbodMIIHzoz1AW1Mkh3gzpvj7zkIuvS0=;
 b=OK0RAp0PaJ+/9ylOM/XtqzpsHlx4bPvl62776uKJMXOE6wJvb3Uup3jDI3TQVSqxXOB9E35ra
 RCgeFD/XHFjCT16G6E8VfBhLZDmPJaz/IIxV4bnMpHROVBS7RJh6JFU
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com

On the Fairphone 2, GPS over /dev/wwan0qmi0 stops working after a while.
The port stays dead until it is closed and opened again.

There are two causes:

- The modem fills the fifo and waits for us to say that we have read it.
  We set that flag in the wrong place, so the modem waits forever.
  Patch 2 fixes this.
- The modem sends messages of up to 1197 bytes, but the fifo is only 1024
  bytes. The driver waits for the whole message, which never fits.
  Patch 4 reads it in pieces.

I found two more bugs on the way:

- Closing the port while data arrives can crash the kernel. Patch 1 fixes
  this.
- A wrong message size of 2 GiB or more is not rejected. Patch 3 fixes
  this.

This series needs Olivier Pinard's patch first:

https://lore.kernel.org/r/43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com

Tested on a Fairphone 2 with next-20261221: small and large messages,
4 minutes of GPS, closing the port and crashing the modem while data
arrives, and running out of memory. The port worked again after each
test, and SLUB debug and KFENCE reported nothing. I had to force the bugs
of patches 1 and 3, they are too rare to wait for.

Not fixed here: if a message has a wrong size, the driver still reads the
data after it as part of that message. If the modem closes the port in
the middle of a message, old data can still be read.

Assisted by Claude to find the bugs and write the fixes.

Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Alexandre Rapaille (4):
      rpmsg: qcom_smd: Close the channel under recv_lock
      rpmsg: qcom_smd: Set fTAIL in our half of the channel info
      rpmsg: qcom_smd: Make the packet size unsigned
      rpmsg: qcom_smd: Receive packets larger than the fifo

 drivers/rpmsg/qcom_smd.c | 108 ++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 87 insertions(+), 21 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261228-smd-rx-fixes-send-0525add6d7ac
prerequisite-message-id: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
prerequisite-patch-id: 945514a0dfc33ac0ab5c7e4822a9ce7f5339b397

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


