Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626385;
	b=WKO0wQtFxeMXNji4257APHV2mz9maml5mtwJtFtJyteSJ2EmqDFZd78/ClMzQJWC52xx
	 zyJ6P1Ppo3SNrbTYdllVSapLomQzU5M8JHDTUn9C9pXy2A77llYqGWc/MO/ct6pCUw249
	 9yjUpvTpRawOXCCVW2M6kvvsudMYfN2aSRmQaBmhGDY68JMUOpbHatAFAimxtoG1luIeT
	 Q05NwI/PlIo5AXLEm+TPTXZwKRUCivir8LcsW7nnBH5oeP5fbIOyIYgu2pMc51HsgLGRJ
	 TXo+LAymId0vLD70k7SxV6GZHiBnHm77ga0ZGV9B0DiEHJJx2WPchzvug7mCJjgOX8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626385;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dpVEp+FmswlJxlW8m0pAfRuZbSAYoiLhHZKsH7EcvQ4=;
	b=CF7Xc+nh2yHAVlI1QDhUt3e4+JQ0VCrlYKMmIVOns6+jzKIUl/+fCyU24TKqeYQS+Hpy
	 OF9mvcWKM5fjicYNMgWyyt2j77O1Y9HR22TDBsyJG85wM4fKEybD0EsxRL8ibAnw4TO8s
	 FTA6KuiCmAZK/7iwJzClDdBRLNi0SoSmYGSjSk4IPKcuMevrZ8P6iiiZTPWpg6jWvvRW+
	 QFJhPGG3e9B8YkKSN6KN/2NxTKvU2e2TurRRJqB36BD8Vsg4JGTuzY1s9RkRZYluO1HAL
	 zQPAb6y6WLMyd+1Fz3xd9y9T16g85cdAZlwqnaqxJ5VGUHkgyaRZcH38KzuMohRL7Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imIfwbOx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E44606A339;
	Mon,  7 Dec 2026 06:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imIfwbOx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626385;
	b=GASOgvfB9Dg0Olsb1eflpAAFZ8qApS62vVxXEdoVMoVJtfPXf7TkU4yS3Sj7cyI+3Kdx
	 b4HaguMArrg7S/v9futoCZVytz8Dxg3MaLdKoxIrK7A08tFHCDaH008hPlCh/WA2VigkK
	 S1gMGN+p+ilz3egapyj2n74Ukxt/VF6WE+QNXNyzlqnOX52NhE/zvicfXf/YuLu2zVWvf
	 xC0OwISlCVH2Tw9X15CXUWPRXuNu9D0UxWQLuy67cpgxPC5IaLweheRmHK/XzjWA+TZnR
	 5fcTBQTSEN6wZozng/4Zyjn4pTALcQyL+z2+P9OPVcMfks+AzmJ8JrYNgjz9aLM0AEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626385;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dpVEp+FmswlJxlW8m0pAfRuZbSAYoiLhHZKsH7EcvQ4=;
	b=h99sk0LWbJOmVm5qmFQMB4O4acuVdxlT70xurvJfKhyt7Y6Dvoj17jCAQdzNFLLo/nyD
	 aKjkavHX/Jov/YBTaawGCVl2tSH4DhPi6GuAojA/lAKQGvtyr0cUmqczqVAFTVdXrrER9
	 L6EJgMUwMWRE2NE6IdnQeEWA0Rm5A+dc5q5fzxmOrl7aek6Pkxwm64m86YNUcyrFGanvB
	 Wz7uzFE+fzcPObN6CGkWXq8bDYbeg7NPV0eTbcMP3xueHMd7wjGQzTRjramaQNjwz4Dv0
	 MD0M9AAxvigURSLhYZau+0i9x1VlplHB59VQ/d+ndxpfQUAh/kyr3YHMyTVT28QUn5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A5BC1F00A1B;
	Mon,  7 Dec 2026 06:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626385;
	bh=dpVEp+FmswlJxlW8m0pAfRuZbSAYoiLhHZKsH7EcvQ4=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=imIfwbOxjSIYHTaBhILObCtrAROFCHBrKQgR+ieWxGefSB1ocJEdI1pu0KE7Db4YZ
	 YL7B6865ST8QkGudFUyTKmXksfFAvS6LdVKeEyEh2K6npIJT5ABslBe8JqwepYZWU9
	 zGrivddic9HGjX1OYouBu14kkyBW7Z1Kts/1JyoUjxbvsx/ypPxB51GHn8xBu9SvA4
	 JwyGOWCwj54MeWtog91/JQxtCivLvYZ0TucgF/jUmjcvI+yXRLB7MPNW3V7ZD9GvmH
	 VdlTtDRbtaBjpWRGvd/5aQSXUq4DXxl83qBm2HeAsrVfhrOikTw2YPdDb5N0E6bnTv
	 we9VGctq7zDMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9EE6B50B1C;
	Mon,  7 Dec 2026 06:53:04 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH net v4 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
Date: Mon, 07 Dec 2026 14:53:02 +0800
Message-ID: <20261207065302.474-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626382; l=2233;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=cqgN63GJZVWiCp6Y8XFtRXEXykQBudkQucdml1qXEn8=;
 b=bmYbNOFTIsSgh/4BMKTaPbev6bg7qFiYfN/KUwT60FVhMrhd7M6mBPp7u1ie4imVITsn9MyIy
 9XXTIOFK98RCBLIaaSPO9XWb1jqqahtCEhySbgVSJ9j81xOPVggq3xs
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

Changes in v4:
- Resend with 8bit transfer encoding; v3 was mangled by quoted-printable
  encoding ('==' turned into '=') causing NIPA apply failure. No code
  changes from v3.
- Discovery & testing note: found by static audit of teardown ordering;
  Patch 2 reproduced KASAN slab-use-after-free in
  digital_send_cmd_complete() live on unmodified v7.4-rc4 in QEMU KVM
  (nfcsim), and all 3 patches passed 200 active LLCP unload cycles plus
  nci_dev 8/8 with KASAN, LOCKDEP, and DEBUG_OBJECTS enabled.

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



