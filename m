Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760490;
	b=DUv26ZQgTzXxUv3dkHXKJhRpAbT2Ua9A6/bJGnO21tlOTr73Dyoa8Sz/z+rui7xH+yMG
	 TRW3/BjgWk9QBEGhINbamNirpmH8rDZtrPxEMVEcYh3NDpx9mCNemf8eXfHpAztA3ewCo
	 jIw2ZhJv3qg21c8RexJEAR0xYfPTjo/NGTXA2h3tsr+VnuKFxrj+//SkB6EpJ7P3CaCVI
	 riLSLP3kG51wuDe8oTZ6GaRQdpdem0QKV2RwGw5ZQDPVsfFO5Ux3yZfKshdwIOCyxEqmF
	 p8D8DKZvTBpxt3ti3oR8hQW8LHWC4N5LO0HE1qPAu0ruIGd34cTA//RurFsNG2z9/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=bxnqD+FyUdfKPYhna1QuP1INkkdeah6X6dHWQG04xSQ=;
	b=VDai9/dUiwIL6aYI5upvWNTMAKNqwGYcBRGmbDYip8h/KuU8XHx4pOZhhdZb//9vx2mb
	 cPJgZm/NtHMHn1Pu3WUKkdfJ1CqBd9V3K/UmjWHmV4jjsoyBhXPE/Y/TdG6a7tGIj1VHU
	 wkC4Xg/nQ+wOGPKj5T3rUWedidBenzYtmULy3gcQwTHgXKCIHX7XM7XXDqYJSYyxB9FSb
	 SiJha/kKSJju9MIRy7pt3XcZ5KUzogxPEZVfWavmi3axm4HeQtc2t7JltNi2OSEZlYZWT
	 1844LYuGCYKqgi5RXHoyBqAaZmQxwFMvfrHNvXvBGMwHBAecqzxTysIlatRvp8YUWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oRmtm+my;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E9F606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E9F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oRmtm+my
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso66107a12.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760490; x=1797365290; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bxnqD+FyUdfKPYhna1QuP1INkkdeah6X6dHWQG04xSQ=;
        b=oRmtm+mynMZgZtvsRxibh6tVsArLuicfu3mI0sHfZL+vZax1ThcPAapUux7Mn+cXd0
         GW3v5sWBIjBkXayUlvzAZwcDFEBVh5pVL3DguUNMJi+tvbkbnBzct9xFaWKuupqdKI3q
         dlTwft2Wf8fHCoYRkkLkcIwLQI334PbLKxvLYF522jKIOsgK2cPrh3TNQhEVpQfPnTck
         lSD9vRpgNij0XktdNfRwzwLwVqdL9SDlY89ay5CBA6TSp08wTzJx5xfgWLOYW3Db3dA+
         Db7LrNGorFdGfQpf5V0I7RLoMHqeQckhebgYnOA5/N8FUkXmQN2Y1dkCQO8E6LkD5z0r
         nuxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760490; x=1797365290;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bxnqD+FyUdfKPYhna1QuP1INkkdeah6X6dHWQG04xSQ=;
        b=edaN+dKIdJoK/rpeG0D9h9U9Cs4ibISW/oD4B3zvWR3NC4LZ1LMxNfRYkxp3/vXdxh
         8Iih1whffzUbuO0LB00Al7PS3fB1JzHm7aNeqVO33OqfDdKsA9H6DL9EaPzhIaUdVIWq
         DzKUAl96q0MvqHQ5vkLVp7IfcPQd1q7aCpdA4rvZ9r3CPF5mBgZVcbcfDsqZUCjT9YJN
         dPmfvTWxzCiwRXMSh+LYB+A684ykoqIP1AsHcWa40AtP4VnSE1D1NDSiS4dirEC9U26S
         KsBQIC8ORORG1I8BIT8T3sXbAYveycVP54htzNCI3y7kHIj9d40ZH+UASdDbtC/5FSzq
         Tasg==
X-Gm-Message-State: APuU4Z/dECPLN27hnMMJ/PhT6JkPngoWgcmjvjTvlZCH9rD/1CUxMdrA
	7wRnCPqPI7k3q00y9QFn8b6Nt1PtObqD1Uv5NPyNDdhXNO/d/MAvVxetovvBVIVcdOY3IjJBO7L
	iu+XosSXp/cCnV0tQTXQYF+Uj0QzX2rfpZQlnNu/tWiZJ2aUThdOwbnFWUe9dxXUMyQX9VKWoUP
	CThuEWJBR/WctR3UL5cN7TlbkqM0UISlzTrmZUKdlTOujKL9gKiZa+
X-Received: from pgbx27-n2.prod.google.com ([2002:a05:6a02:63db:20b0:ce1:737a:f99])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:6f07:b0:3f2:acf8:6ffe with SMTP id adf61e73a8af0-41c5bed633amr290394637.35.1796760489614;
 Tue, 08 Dec 2026 12:08:09 -0800 (PST)
Date: Tue,  8 Dec 2026 12:08:04 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200808.1472894-1-treapking@google.com>
Subject: [PATCH 6.1.y 0/3] gve: backport fixes to 6.1.y
From: Pin-yen Lin <treapking@google.com>
To: stable@vger.kernel.org
Cc: kuba@kernel.org, hramamurthy@google.com, joshwash@google.com, 
	Pin-yen Lin <treapking@google.com>
Content-Type: text/plain; charset="UTF-8"

This series backports three gve fixes from mainline that did not apply
cleanly to 6.1.y, in mainline order:

  7de69da15088 ("gve: Fix race between stats query and queue reconfig")
  6752dfc316b9 ("gve: Fix backward stats when interface goes down or
  configuration is adjusted")
  b1a53c452457 ("gve: Fix link flap after ethtool ops")

It answers these FAILED notices:

  https://lore.kernel.org/stable/2026112503-lyrics-blaming-7f12@gregkh/
  https://lore.kernel.org/stable/2026112554-tinsmith-tweet-c3eb@gregkh/

Patch 2 was not attempted for this tree, but the counters reported by
ndo_get_stats64 go back to zero on link down here as well; it depends on
patch 1.

Each patch carries a [ Pin-yen: ... ] note describing how it differs
from the upstream commit.

Tested on a GCE c3-standard-8 VM (gve DQO RDA) with KASAN and lockdep,
stable 6.1.194 vs. 6.1.194 + this series: the KASAN use-after-free in
gve_get_stats() under concurrent /proc/net/dev reads and link down/up is
gone; counters no longer go backwards across link down/up and -L; no
carrier drop after ethtool queue reconfiguration (0/70 vs 50/70); dmesg
clean.

Debarghya Kundu (1):
  gve: Fix backward stats when interface goes down or configuration is
    adjusted

Pin-yen Lin (2):
  gve: Fix race between stats query and queue reconfig
  gve: Fix link flap after ethtool ops

 drivers/net/ethernet/google/gve/gve.h      |   6 +
 drivers/net/ethernet/google/gve/gve_main.c | 139 ++++++++++++++++-----
 2 files changed, 117 insertions(+), 28 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

