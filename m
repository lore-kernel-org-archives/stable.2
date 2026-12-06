Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554338;
	b=2WToOHqnCXaT+/6ScK19XPPZDEk987ducdSpleA3/SdGfMRjzs+P1BlWqaXbG55Lu0zb
	 3gSo7zqIbt1JgtjCBNyRyMALmZBuM/H1T4qvkeij8DC2ee8J7ORLFSX8oRiSRM6hGltHX
	 9RhZEz8R9xDJfcJvdbwEdVmo2umYyH94sykzuETNGnLS8rI857dn1t2VTtjOboSANLO90
	 /pNKlx+zG7tvpE3mNdF6v0BrVI6mBBD9z8WHN4ResG8yXurbyTeMeGkkqSyG7XfefpXAH
	 4LuWn9yMC94KQQCIZI9epCnUrMzbbIsUCaz9clBKfEMit7XsrF7W+cbepK6/FZoq5xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554338;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zDQLj4XCBc5K/BaIT0eJfMng8GAzuRQvx/X8KZPpUws=;
	b=qfUNpORzK2/6D28IySrg23EWTfVDBBPA3g4iiT2lK+HIFU46cX1EFbrtG1sS2Cp1kl9P
	 QqnrUp8uEI0PnZ0uKdQbERKQzFFKNusXq/ouwT40dsvJLa6o/IEWnwOqnxypHRl8+Ffsh
	 mX68GrhijFM4oAam0YzVcXLN26oAB+WrQH+yQY4/qWX1hrG52sPcbOG9hT2fmbsFChWBF
	 eZ9j0TV/4pYxaKmIBjmnQf4ZIOeY7OyNrPtsiPc/0IVzVtppBGedxGDLS9HbYBXONAuEj
	 GqSw1QrNHd8R/dmos4xPMwky/yeM04KpsD+DdbalnBG5bn9iiZnHScTaef3gFT4C0BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDVHfgmP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488CC606A33E;
	Sun,  6 Dec 2026 10:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDVHfgmP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796554337;
	b=cpHxaM51cUyLvDBNVXGbhZO347kgVAd5yj0RzIGgHdHIJRGj+pOPRU4lH2605KPpwd1U
	 BVZdz11PbjTWsJpVdDT6ttfS0+KxOAZWY+ZIxd65JggW+ZOM9n6WGvuW3Mb01ZP9Hd8c5
	 51MnhzC6/qbAKMvYT5OIxnc1++YGZ7xkZ1JYpm5sw24L4NPPzYe6zrTkJ2uDMilyiWGLT
	 HQ8xqoNuwWaaWUeAWqDOEgUCb7B3zwpkI4V4TeW/FUbK/InREYQ/QMvW4EQI5yb+HP4Fu
	 9AH1Afp1o0AEY4YSOncRJP5OxBAP8XsONKlcpNQWCjtuzvoE92gGMAVCjzL/4vcMUHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796554337;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zDQLj4XCBc5K/BaIT0eJfMng8GAzuRQvx/X8KZPpUws=;
	b=tHttycJOF/gfiiLINEphufx+3LRwUST+aiSoZlxlQPEZ/Zh/HxvOUGW277tsWpFJ2+ca
	 NKRZ8Ymx7VJwV92h+4+NiscovPvTTjppio9QEvE7WzIADL6mTNb0qCZQmQaYiJ7gcfeR9
	 Zarn/59aHifDU7RiuXupTCaHVEPd9x0AmGK4e0lVIvO/3eM7jRgA/YL1gLT6CB6ZBdcs7
	 UUbU8WuSDn8Im/yWujJot/qGHTOMR1PlMyp+yTbqC0oDTSGeRnAljeayVgWSB4WsPfLqs
	 KC1S44vgG2GSopj+K3TD8z1RRi7k+kwoS0vglRTp1ON6+UZQGllMmg+t4xLccc6ZM3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2800D1F00A11;
	Sun,  6 Dec 2026 10:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554337;
	bh=zDQLj4XCBc5K/BaIT0eJfMng8GAzuRQvx/X8KZPpUws=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=VDVHfgmPndt7zEQUaSE8CsKiO8OSctJNJtXBQ3f3yszITOXsAyheKfLmLehtV2StX
	 027Wrb26k2ygJmhs/eCMXk2oJOMPsNuzxpVRcoCDs8aNgyS69FpzumL1UPWxjvvvL0
	 vJ+5v4a1E3etr8AaZFbWqcrCjLUbuFB1WKHcfWZZ9S8qNAw90LDjSyu27AV9J0g5wS
	 y9F+nmmjThQVHLh8H3/zbsMzRHhPRGWHVPevJs1JbtxhZMxDGNVaDWjo+kFZu1bA/a
	 Rns4FXa7m8G48HbcicLwoW0tNSKGlA2jw3uryktmySrG7swHdg6yYa1d6YbiiuqZO+
	 2JZeL0g1RwddA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B05AD50711;
	Sun,  6 Dec 2026 10:52:16 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH net v3 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
Date: Sun, 06 Dec 2026 10:52:15 -0000
Message-ID: <20261206105215.479-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796554335; l=1719;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=YsdCZ3hhpSOhy5+ceXTqg60G+VSTyaQt8GrT3ZivwUg=;
 b=vuOsITPUaKi9puCREVaBlyYDD0ArwoUzT3oo20dQCws0sIocxE99CcQ/GrMLemngmgzXEXR8y
 32nA2AY79s2DZvAdQX+YbPkXyQVbVTpi7LfItSgvqw4WyQMs/MfWv9O
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This 3-patch series fixes teardown ordering use-after-free and
work/timer re-arming bugs across NFC LLCP, nfcsim, and the NFC Digital
core:

1. Patch 1 reorders local_cleanup() in net/nfc/llcp_core.c using
   disable_work_sync() and timer_shutdown_sync() in producer-to-consumer
   order and purges tx_queue after tx_work is disabled.
2. Patch 2 stops link_in and permanently disables send_work/recv_work in
   nfcsim_device_free() before nfc_digital_unregister_device() drains
   ddev->cmd_queue, keeps dev->up = false after unregister so in-flight
   commands are not silently dropped without cmd_cb(), and wakes
   nfcsim_link_recv_skb() on link->shutdown to prevent teardown stalls.
3. Patch 3 reorders nfc_digital_unregister_device() to stop works and
   drain cmd_queue (freeing orphaned cmd->req/cmd->resp skbs) before
   nfc_remove_device() tears down LLCP.

Changes in v3:
- Address all Sashiko AI review comments: keep dev->up = false after
  nfc_digital_unregister_device() and wake nfcsim_link_recv_skb() on
  link->shutdown (Patch 2 Medium x2), free orphaned cmd->req and
  cmd->resp skbs in the digital drain loop (Patch 3 Medium), fix Fixes
  tags and commit descriptions (Low), and normalize From:/Signed-off-by:
  author metadata (Low).

Bin Luo (3):
  nfc: llcp: fix work and timer teardown order in local_cleanup()
  nfc: nfcsim: stop link and works before unregistering digital device
  nfc: digital: stop works and drain commands before nfc_remove_device()

 drivers/nfc/nfcsim.c   | 23 ++++++++++++-----------
 net/nfc/digital_core.c | 15 +++++++++++----
 net/nfc/llcp_core.c    | 12 ++++++------
 3 files changed, 29 insertions(+), 21 deletions(-)

-- 
2.43.0



