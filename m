Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870158;
	b=1jWUyKwIC2Dy2TV5Jm/VzYzDZr8ea0fN2HInoW/My6tTtZLNJ+xp2hstFycvJdKsL/ma
	 mk0OqLZSPChuyx+fFF8XcVnOYJdPaoaylqO4YdMkTxu3O3Cm41t3O4PNlmrpUunjCLIXb
	 WKRmOocj5PqlJmVfQJRvrCR01gAOpi4Hg25vRBEB55iXvb5tJltEABwnCQLxIQ6vcUIjk
	 s78Tb6OsXqMsVZ8NZvk1aR9jtENiLPitzrccq8WRq882cElHx8Ai6aE0Zu9og/M7p1dAz
	 Ghd4xr8ByW0VvaNTuVZaSFA5cmGCy1xj48MALetXxD1UmT2QCp+5Ty8mkhgLKDmA4uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870158;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dxJQEVC7wvcuhJIEh1MQn5V1+U6jhSF5BhkNOxI04mI=;
	b=XB8VQ7PD4WtGo/Pa3ETsHYg2u25OvYQe+G9xGhAVS11Sh4bsqfiVQvx5EwtQGCmCJGxV
	 cjS4yjBXrqhRYucLL7lmvDsGnCIy/hDR37oCl27iVNMuAVuuFePHX6tOwZpo9OL/d3kE0
	 R+NBMp9KBmdTptDTqp4yJZITw4LhI6GXjaWlZGSPgNoy17YgSiV7IL+Rbdb8Qjj9VgLhl
	 ijhNqn1JQ236TxkLJX0XCyEBb9Pi1+/uD1SNJ23UlLLcXryjJZtTxmkiOihcA5nGubYCG
	 G0QFFhXYgQ+dEmaNnY48iT7PHCwU/Ydsycw5UKLWHE3VnK/ll/6A1s3vddtzJUVkSqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg2u1K3z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6318E606A31A;
	Thu, 10 Dec 2026 02:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg2u1K3z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796870158;
	b=Jqn15eWAPnTYxJNZOhLxw6kTDt8PfHmar5RSubjG0PWi5JX7avmFSHrmd4Q837SiotbB
	 x+kspbn0PTyySOm6VbXjCJaBYsXyejk7X6KK6Xf7YcbidVVy4V/kOxb33dhPNuY4SJVOs
	 JDLGhVSzGzWk0mj3zCvl7gU3x1LXdSXszDLtpPxJPRJCLv/LFGMP53b6vJIS1UN/fJed6
	 1RK1YLxrXs5kFYzEduqX4e039LXbUvTjvH67a2h3uSUSEMjwuF4d3xGuOYic44hu9S8L1
	 yRBAzkLRxoES9i57PKn6RaaOL7vyxsDkrpyOYS92SwZwZXxeZF22O6OkHnLNKw0VyFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796870158;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dxJQEVC7wvcuhJIEh1MQn5V1+U6jhSF5BhkNOxI04mI=;
	b=NAgOCcKVwBnAFFjzXvxKnTggYWcNAoJx8KKC7Dg7YOnnj5EKT3byboTXet+g5CumGj6K
	 49fNltRwelmr42/6V2O5/7wROqPZ8ZHSfhBTn9lPAOgeSTs0eu9ycLSu1Dfa3NP+GAB4B
	 xd79TEfRFxxtM7rEkW8VPRowVCHmfmjoDtnQLK2GLfU/D0vzX4VCHpkfJzfp7mi7+WFyi
	 XoP/1UU7UzpdNKep9Wzwg9i1g4jiXbcfaWc43iKkAxFpIRFsrNl+t2tAnyVI5uUVSBvtZ
	 ulsYQcvXsPNuxF18jKXnySGVm7cY5DvFC3R6YhUNDJYSMPOCg1gAZVPF+NqjaXP9Jlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A5721F00A04;
	Thu, 10 Dec 2026 02:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870158;
	bh=dxJQEVC7wvcuhJIEh1MQn5V1+U6jhSF5BhkNOxI04mI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Bg2u1K3za2f1rMtWsKBkMaqzAZ9K3JM78gYaSa6yShf0UMq86fXYMRYbeiBqzI8H2
	 AsNGB31S/ptb4bt++kV55Q+StmNfsadWduSVMze4JCkDZh+VqEa8NDXRslsUy5MBZa
	 d5n2aFIOT6EL6jppNljnq4/d7nQsW9B4KcILbhcihczioxGjj5Q7FE7YsgRNyNW/9C
	 unjZ2244Bnmfcyq5j453LNjM+O4ey1VZ0ENRBIFLg5q1diY5YmRVI6cmV0C77eSwJh
	 MJ6lKzq5AvoEUW2L4kzLKeNLDyCYN4vI4eRqsw0Jkau8/ck61QVbPmrsBFpFzdovGm
	 QwjsDavGGlzxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 098B751D28;
	Thu, 10 Dec 2026 02:35:57 +0000 (UTC)
From: Jaroslav Hejtmanek via B4 Relay <devnull+hejtmanek.jaroslav.gmail.com@kernel.org>
Subject: [PATCH 0/2] wifi: mt76: mt7925: fix big-endian CLC parsing crash
Date: Thu, 10 Dec 2026 02:35:56 +0000
Message-Id: <20261210-mt7925-clc-big-endian-v1-0-a902b472a7e3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJO4QfvYpxwbQDjNFqWiQkh
 LtTYfkt3lshSVRJcCtWiDJr0k/IsJcC3NiFQVB9NpCh2pI1+J6aK1XoXg5ZB5TgtQtoW1N5Lpm
 pEcjtN0qvy/G9P06nHz/FTf8ZbNsOy+79nHkAAAA=
X-Change-ID: 20261210-mt7925-clc-big-endian-1805db3bb27e
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 stable@vger.kernel.org, Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796870156; l=1568;
 i=hejtmanek.jaroslav@gmail.com; s=20261210; h=from:subject:message-id;
 bh=q8ghYHDt0n77qal7rfOJ/1uu+gz/6s1dtl/7flDRvM8=;
 b=YcE5LbxQubDK7PsmA3t2m3z++qSNjBfweKwFVvCYcfyyMnfkGvmHCtNpR10RUekkBX94bSzkd
 8mDwrTVGhT/BfMhl50U/JF1KoX7UjocaFQkJoLevuQ+24gkA/D2cSwg
X-Developer-Key: i=hejtmanek.jaroslav@gmail.com; a=ed25519;
 pk=p5rgPvgeYNAAuw2frvX16o5zGFzK0FTdr5b0dpzabxs=
X-Endpoint-Received: by B4 Relay for hejtmanek.jaroslav@gmail.com/20261210
 with auth_id=1819
X-Original-From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Reply-To: hejtmanek.jaroslav@gmail.com

This series fixes two big-endian bugs in MT7925 CLC firmware table
parsing that cause a kernel oops on big-endian hosts when loading
mt7925e (see openwrt/mt76 issue #1056):

1. struct mt7925_clc_segment::offset and ::len were native u32 instead
   of __le32, so __mt7925_mcu_set_clc() read byte-swapped values and
   passed a huge length and wild offset to skb_put_data().
2. struct mt7925_clc_rule_v2::flag was native u32 and checked against
   BIT(0) in an unbounded while (1) loop in mt7925_regd_be_ctrl().

Split into two patches so patch 1 can be backported independently to
older stable kernels (like 6.12.y) that do not have mt7925_clc_rule_v2.

Tested on a Turris 1.0 (32-bit big-endian PowerPC P2020) with an
MT7925B22M (14c3:7925) PCIe card: modprobe mt7925e with disable_clc=N
and iw reg set GB both work cleanly and register 2.4/5/6 GHz bands.

Signed-off-by: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
---
Jaroslav Hejtmanek (2):
      wifi: mt76: mt7925: fix endianness of CLC segment offset and length
      wifi: mt76: mt7925: fix endianness and bounds check in CLC BE control rules

 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c    | 9 ++++++---
 drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h | 6 +++---
 drivers/net/wireless/mediatek/mt76/mt7925/regd.c   | 7 ++++---
 3 files changed, 13 insertions(+), 9 deletions(-)
---
base-commit: 07b9638ec2cb817327f1ef13e1cb1e5e56de743d
change-id: 20261210-mt7925-clc-big-endian-1805db3bb27e

Best regards,
--  
Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>


