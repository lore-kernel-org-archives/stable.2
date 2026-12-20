Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797779778;
	b=U3DiiJzRucTYgUJlx6HPbrUdbprmQVOZj04Lg8NP9vUeXanZYUuOXYtUBuLtc65kbaHl
	 6wHzG+lM9Zm+WjzL1ylK0tYTJTV7VA3xWFo70iweXaDwBSs4LlrheuFM9QYB/yDkR1WQM
	 DoOGeT7nWHdtto3RcP4xFi2QEdemaUvjOCHkbZMIUYJxtoVkYnzMjMRGRW3xsI/om+ReY
	 89M35AqOko/wGXv/zquv8xt4vndvybESv6o/0MtCTx2NmaA/I6x2gPRLGtxffni35WoZz
	 9HcRUZLzSq6Bp2c8USvgakXbCyc2PodwaWjXkgcqwpHqu1BL6G553uYA18Hqbe0N6xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779778;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WeKfqgCBIqSTRUbKBeZ0SlqV1u+VxlPwcpXGnP12YnA=;
	b=VO9SU9dNUXlUjigl9ZlS+57Q7+0MTNC6xHXr+3aQOC+hneAgCL/m/lLFLh7zNrVY0p5B
	 0U1UDnd9zjU0qSk2stHAlg4OWGI0TGuq+Y6+T32Jgl9PqPP7mQV049FVmzDaTvrc5TVNe
	 Mmeev8BBLB2icRzS4P/zU9jelr20XSJmfhz4D4b7X01osTOYaKkxcK/CGZgcHqV9VAJ2T
	 1a60CSk/PMDQIR949ltxS0X2zZaOhXe9Y4+bQEMF9YNlKQwVFnI9mekdFqCPbsvyg2EQf
	 Dr3fT9scXI7gxvCNE97ifhcO6GM/A05TN4a25tPePyAMhTajdrW7ZWKEqEVeo5W+DXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5UHccGf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8638B606A31A;
	Sun, 20 Dec 2026 15:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5UHccGf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797779778;
	b=ZiN/vnkj/3VsO21PbQAid7JufNT8Vqy1twBH10wAxBItfa1U3J9D9EFDcZGG02HoJBr+
	 KxzLW2dZ1YY/+mxrSdTc5TD5ruR/reS13aCei4tpF/4Nsu+OUlfRpSYjl8+sJAmKffHcr
	 ucjENuzmNfxBKhVTtTrRXS+3fcTbw13ev4TCJZ2X/9owE4k+RGGejdm3sc15kV71n4omd
	 rvrss7LHjQ86XY3e8P9O/YRSHFzY0NxFpQflCaja/HHaD4k3naeM2gzUPdvgQbE54CPhJ
	 7h1G9r64kEP/NgKZu7sBb/C8cZkYCesqUZJ86hiKadj1rTVPAva8LeOgB2lOnvuy26w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797779778;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WeKfqgCBIqSTRUbKBeZ0SlqV1u+VxlPwcpXGnP12YnA=;
	b=OHPtRmTfFBpf4WI2EheKRkzhkEXduhUaOQSM0OF70zyAYfF+PApiXio8iXhx1xJWKFHd
	 GQQwcmSR8pobu6+7Moh7qrykDbXh5Lcgtz2/OD4Ai15ug7+MH3YM3t4uWMHQPmJ/zduMS
	 31+kxIJJy7A83mFadvQZZKi89I1C/YOdaDUUA40PjzpNihmiR+0s5sSqkmph2dBCAI4Bj
	 /ZnyBM5lCbcvUK9MmCJM0aVgp51ABQJFP1qklI5S9w4KvHZnTmLIMUCT32POgRbI26mDs
	 XL2hcBTZI56E8lJ4vSTGg4Qx3NU8cAdkAYcPaJmHeNlSLh9p4YP2dOsZt+uSKPTasDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D59581F000D9;
	Sun, 20 Dec 2026 15:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779778;
	bh=WeKfqgCBIqSTRUbKBeZ0SlqV1u+VxlPwcpXGnP12YnA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=e5UHccGfQyoNkZdrB40/Qy8GMsX5vTEUrdMrQvGD7sVbh1fmEj/d0S//Bdz9yBWlf
	 JHPJpczl37WDm9zlRnCbQLfSql3lL01rBW9OD4L6GLTswHIRlk+42uMcblDSVdtvr8
	 By/alQ++GtakBdHJq4huUBysgDIJFRC2PJdCAcaP5ePfNFzNBwd6nEe8rZTRdDYfok
	 1tMvuFvS7hi4CsfFk6oX8F3K76Nkz6a6Y/xgs5gNn/jnN9M7YyQq/Z2II9HSq1W/1m
	 lXg8CZjf8mQZx8AMWxkcOcttfWmuB8kgN6Ig0Dp9VVC7fooYhYdf3cnJImsF5hztoq
	 MkhM95wtNg9Rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35E7555D32;
	Sun, 20 Dec 2026 15:16:17 +0000 (UTC)
From: Willie Wiholm via B4 Relay <devnull+willie.wiholm.tritechsolutions.se@kernel.org>
Subject: [PATCH net v2 0/2] net: phy: dp83867: fix Wake-on-LAN without a
 PHY IRQ
Date: Sun, 20 Dec 2026 16:16:15 +0100
Message-Id: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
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
X-B4-Tracking: v=1; b=H4sIAD/xJ2sC/2WOwQrDIBBEfyXsuRY1bYI95T9KDhLXuhBica1tC
 f57JdceZ+bxmB0YEyHDrdshYSGmuLWgTx0swW4PFORaBi31oJQexTuuYsMslPToetOb68VCo58
 JPX0O0x0aAHMrA3GO6XvYizqmP1FRQopxMFZb741yfsqJMi6B4/rK7Q6fGWGutf4ALoOBWK0AA
 AA=
X-Change-ID: 20261127-wol-net-10fed393954a
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Thomas Haemmerle <thomas.haemmerle@wolfvision.net>
Cc: netdev@vger.kernel.org, 
 Willie Wiholm <willie.wiholm@tritechsolutions.se>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797779776; l=2915;
 i=willie.wiholm@tritechsolutions.se; s=20261220;
 h=from:subject:message-id;
 bh=NmYD+jZaBBRgSTm/HajaImqUlNkXrpN3j21q8D5WxB4=;
 b=JcS6DI5BngOoaRgMIbmM/o9Vh4E6L8nwJZQ6Uv3n570aZAzHK2U/rE661HomTdUo++g05Ad5S
 kQZDKrp0OXZACuaO+6+T/c/idvYch6vqodUJzpHdx01YFiwU7DEHdq8
X-Developer-Key: i=willie.wiholm@tritechsolutions.se; a=ed25519;
 pk=OoqT88/xZubgWQDfn2dJ4QEfhHib/3AqEa5wiQs8a9c=
X-Endpoint-Received: by B4 Relay for
 willie.wiholm@tritechsolutions.se/20261220 with auth_id=1939
X-Original-From: Willie Wiholm <willie.wiholm@tritechsolutions.se>
Reply-To: willie.wiholm@tritechsolutions.se

Wake-on-LAN from S3 is broken on an Intel Elkhart Lake board (congatec
conga-SA7, dwmac-intel with a DP83867 over RGMII). The system does not
wake up from the first suspend after boot or after a link down/up, nor
from a suspend after a magic packet was received while running.

WoL only works after a previous S3 resume, because the firmware sets
INT_OE on resume and the driver does not reset the PHY again until the
next link up. This makes the bug look intermittent.

Patch 1 sets CFG3.INT_OE when WoL is enabled. Without a PHY IRQ the
driver enables the WoL interrupt in MICR but never makes INT/PWDN_N an
output, so the event cannot leave the PHY. The firmware sets INT_OE,
but the soft reset on attach clears it.

Patch 2 reads ISR before suspend. Nothing reads it when the PHY is
polled, so a magic packet received while the system is running leaves
the WoL interrupt latched, and the next suspend does not wake up.

In the RFC thread Andrew suggested exposing the PHY interrupt input of
the MAC as an interrupt controller. That would solve it for this board,
but every MAC driver used with a polled PHY would need the same, and it
only helps when the PHY INT pin is wired to the MAC. With a polled PHY
the driver would still enable a WoL interrupt that cannot leave the
PHY.

Tested on the board with net (a970e67a3d50), polled PHY, 1 Gbps, one
unicast magic packet sent after suspend:

- Without the patches, the first suspend after a cold boot did not wake
  up on the packet, and neither did a suspend after a magic packet had
  been received while running.
- With the patches, the first suspend after a cold boot, the one after
  that, two suspends after link down/up and two after a magic packet
  received while running all woke up within 2 s of the packet.
  Disabling WoL clears INT_OE again.

I used an AI coding assistant (Claude) for parts of the analysi, the
test automation and for drafting parts of the cover letter. 
I have reviewed the changes and tested them on the hardware.

Signed-off-by: Willie Wiholm <willie.wiholm@tritechsolutions.se>
---
Changes in v2:
- Post as PATCH instead of RFC.
- Rebase on net, no code changes.
- Retest on current net, with and without the patches.
- Drop the questions from the cover letter and describe why the polled
  case should be fixed separately from a MAC interrupt controller.
- Link to v1: https://patch.msgid.link/20261127-wol-net-v1-0-769a2aff91df@tritechsolutions.se

---
Willie Wiholm (2):
      net: phy: dp83867: set INT_OE when enabling Wake-on-LAN
      net: phy: dp83867: clear latched WoL interrupt before suspend

 drivers/net/phy/dp83867.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
---
base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
change-id: 20261127-wol-net-10fed393954a

Best regards,
--  
Willie Wiholm <willie.wiholm@tritechsolutions.se>


