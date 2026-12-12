Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797068002;
	b=AKOQprypG3IyYv6QSpYwWpDTvbnESGxAgO48Cidtu/fb2w4tlOgK+DEMP3HUvZAEthWL
	 UR5EvUgp8i7bMJBRi+cwoT35tp/tpjYolCmvNLacCIdEPvFxm6vssALOXtIUYZX1IqYQD
	 fBBkUlmNSz0h8gq12gIlreYHTsG+ObKUyryNkgseRZe0wVzNQzTah4sU0NH2lAjD1KWXj
	 Uxljb7j/QGCcU8jYq/sewI+x8h/emf8K+eDC7TqtZoPJc6rvaR4D942jCF99iEwgucgkt
	 9Djl5H/8Gi4xlNY1tz6daNFXEsxaQqNTw6qW1MTurzrGz73BgYrsnCiUTSEb+xufvZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068002;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aFUyXRKMwB6njTcJl/topcUedhposJ1mU39FALBTzw8=;
	b=Z/nvR1x0E7pfJl7sw6/kCdV6AiRcqQKGTMhF8NzucYotCZFpVYkMELNjyF4ewcoxvwYN
	 0zWc+ldX21ck9Gx6uaonJvyE7iD2DjwoxVqSD29kc3z8Bz1ei2ff16s5aDg08Q5AERbY6
	 ajyZIjpPU4xDlKIijjkHbZgXCmb6l76u2gORbzlU0NCWSsgS2lP6lWfVs6CETqUaIt2bG
	 xdTa1uAIbVkpxTWMes4O61PXn/7TcvorsoPT0e5qVnOPBFiNZbP4gYsAwIDzRLZtFE9rb
	 gl8Bjj7nzvRWBrECtYstQSpW8Ey0Ox5gVzIgRkdnIJfNQdUrcnVH+pgJjdOAxJTkGqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu7ddR8D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E198606A6B3;
	Sat, 12 Dec 2026 09:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu7ddR8D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797068001;
	b=uJ3gm8kUEj5TFCCKznXx7wedmLdnmhwZ/Nk7YSkPi9lGn9ukQ0ilf4Hjbx6BX79aDk29
	 coSAshsyIThRxCK00q2sRCvIuZwb0cRwSQPFrACBKRz/uMf/Cq+n7tUaTrSOfi2gTc00k
	 MG0rgIvMdakn7fvqX3KGW5fUMUbgwBmnQF+pHtjGj0G5GEDLbEK7yFzzusIz0R7VzJ204
	 UN+O8eo7gWbdDmKzfyghI9B9BNY6sCUt/KolCiZcPPMHQ50t8qY2Ry+aB6JtcPV2BV///
	 7JP4+ZjfEWBPkbUtdRkiWOoQDTQtgLPDogp1/EObPzWmBxeFfNX3Ey0OGzdXu0HDh7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797068001;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aFUyXRKMwB6njTcJl/topcUedhposJ1mU39FALBTzw8=;
	b=lIb0EWLytdMZJ1zoQbZDeXWcSa9juZrNj4uKncEQpBfsrYBX00dJVEStPz6odcEtnyoM
	 Uk4kmiMz/TazMXK362gd7TVqprVqBKOSSvOQhiLnsFxPk/EKHF+jc7XsE6pZ0HMRKEK1v
	 rPQYa7zbwKeWZ5cddsSYhjTF5cA3HU0QkTkurCiTeenYmi3vl80iRdQBDovcXbcUKnQCL
	 egEgTX98UG1AXIO+p0m1CJrYSR4J7xciVUJBwm4Cy4YwqalUVkJ2549HH4kHfZGnA/voK
	 myBKwNZEtnjEv7fPb9TaH6hv0y1Xq9iFHp0z4sdG3DIXTZWUV4LRdWqGHFy5zWassXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B84F1F0156B;
	Sat, 12 Dec 2026 09:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068001;
	bh=aFUyXRKMwB6njTcJl/topcUedhposJ1mU39FALBTzw8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bu7ddR8DimUDnITgIxNT5NJ/8Svz6lrtuZZPlVwkj9vbwYZcRA51ylY+DdJmadNW8
	 j7VExGaJ7GSAqRuc4I1dp9fdR0xRoTMPz89hgE4z+9qAaD66/kIqX8DdkB23GkL2Vf
	 8GiDL16e/gtL9EY0C16s4VPIjgYMQzflqYrf7ulilSaB5f+OMznb/f2NDrsGwvWKh4
	 XfzIuk6506W7RgbXcCVsihed1OHOUfA2L0GnrZwhAuIvCh4vyxbNUDtf3VPAVaRAfa
	 98VnJG9ztnRY7F/2E3U33KurylzQC1YmOFZUUMxZRn5Frj/wTgNll4Vvo/76SXM++A
	 L9AAgQVCzE+Fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B95F052D93;
	Sat, 12 Dec 2026 09:33:20 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH 0/2] i2c: aspeed: fix transfer timeout stack UAF and remove
 ordering
Date: Sat, 12 Dec 2026 10:33:17 +0100
Message-Id: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMMQqDQBBG4avI1FlwBhX0KiGF7v7qWBjZSUQQ7
 +6q5Ve8t5MhKoyabKeIVU2/cwK/MvJjOw9wGpJJcqlYWJyKd60tQHABZc19UUlZMKVgieh1u2f
 vz2P7dxP87zrQcZxrYdZSbgAAAA==
X-Change-ID: 20261212-i2c-aspeed-de591f462541
To: Ryan Chen <ryan_chen@aspeedtech.com>, 
 Benjamin Herrenschmidt <benh@kernel.crashing.org>, 
 Joel Stanley <joel@jms.id.au>, Andi Shyti <andi.shyti@kernel.org>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, 
 Tommy Huang <tommy_huang@aspeedtech.com>, linux-i2c@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797068000; l=1894;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=5ObxqpwmWhgvmXzftcfsjpaLtQdHpU9i7GFWr3c9G/I=;
 b=wQtUFdDYc7HxFPo256mEdjlnPdfquLgPwBB7oHNN0K1nD/lDzN5I2vFHfE3PHtLQry2cCpmVh
 t2WPfjxep59CYAKHcA/m1FH4bS6EBnsA0MUVLbt7WkP2FSqTsH7dsMR
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com

This series fixes two bugs in drivers/i2c/busses/i2c-aspeed.c
(targeting i2c/i2c-fixes):

1. Clear bus->msgs, bus->msgs_index, bus->msgs_count, bus->master_state,
   and armed master command bits under bus->lock when
   wait_for_completion_timeout() expires so a racing IRQ on another CPU
   cannot dereference stack-allocated i2c_msg buffers after
   aspeed_i2c_master_xfer() returns -ETIMEDOUT, and allow
   ASPEED_I2C_MASTER_STOP to complete when bus->msgs is NULL.
2. Unregister the I2C adapter before disabling hardware, ack latched
   interrupts, synchronize/free the IRQ before asserting reset, check
   probe reset/IRQ errors, and quiesce controller registers on probe
   failure paths sharing bus->rst.

Tooling disclosure (Documentation/process/generated-content.rst):
GitHub Copilot (Claude Opus 5.5) was prompted to audit Aspeed I2C
timeout and controller unbind paths, draft fixes, and perform iterative
cold code reviews; all changes were reviewed and validated by the
author.

Validation:
- Compile-tested (GCC W=1 per-commit bisect and Clang W=1) on
  i2c/i2c-fixes.
- Regression-tested across NACK transfers, disable_irq()-induced
  timeouts, and repeated sysfs unbind/bind cycles on 1e78a080.i2c under
  2-SMP qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no
  physical AST2400/AST2500/AST2600 silicon attached).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Felix Marti (2):
      i2c: aspeed: clear bus->msgs under lock on transfer timeout
      i2c: aspeed: unregister adapter and free IRQ before asserting reset

 drivers/i2c/busses/i2c-aspeed.c | 120 ++++++++++++++++++++++++++++++----------
 1 file changed, 92 insertions(+), 28 deletions(-)
---
base-commit: 05095bfe7562ed171e2b1154139dd70f3f63117f
change-id: 20261212-i2c-aspeed-de591f462541

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


