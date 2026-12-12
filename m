Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067994;
	b=KfyOyHNThcm93q+G05p9hcPBQSsS0hnuaIqHLLo0JSkIDaUEV5f5Q4SCFyAwla91CHff
	 wSqYAZgLi4LMjCbtiZORZ2Pbjl8+xyM+Wr+IAJ005p6ujLqTU3pdJJGWRzle+aO7HEOcm
	 p2sjMEtuE5R+ITaVpB5PywOwHy8SaVqb8PoWsrT9qXp0Do/BWaW4ToGks5fX06l2Iwy5L
	 3CIgaouxnBJ+Do5TIJ4ZaHjUsPCk9WkUGYhDaMJaqR3Slr76EiNhMs71gf0HSv2FFuIgz
	 wJK4KAt0LlhPZUTQEFPpdHDXE1QbYGBYeLf8q4K4pAlYaLU4VSsQbVVf40hdfOG9ivA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067994;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DImZ6FmsNl8RVejiyQBSMnzX6Pog+6bkgidLAlcIhA0=;
	b=gqH35zwtvtpsTXqNIm+IukuWfIRJscUKP00OirbhkC9fX4n3rfyAII4HUe9Wm3nUtVny
	 J9C/rOYH4Tgcq+flQ4cbc8w157ORR5qceQzGbz4b6KkD2MExTB+gv8vzgcZm49DBpHEUj
	 5lK15sVU2bvvtGqJA1RKenSdTrgzB94X18Y4SjN0pBU20LOQcIthGo/XXgRPNyvpSvm30
	 eQTSRV5gJGLjQS+rIL0T1etMmsDL6yEqhbryAQ664OHLKMU9Zxsq0Ieib9q4qdHUzMmt6
	 O04A+tYbxe1mJ7tC2EcIFyeiAkS9L8yCMMdLFA6IEoMMJhD7smAvJOJXQdhhhl6eD5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlSFGces;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466D4606A31D;
	Sat, 12 Dec 2026 09:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlSFGces
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067993;
	b=oCk5CC4oiX0QIgZGIrFUe4dPRpv03R4hWKTAvF1fgIeI8h5xY8hMm1y+HPpRVTqK5OvZ
	 iTbR5o+W5djmWuertIW+K6GbD70ESMeYVq2RJcC87s1sXzrZixf1mxJdXsOPGAOoqwJ5O
	 VujksRwvEKM+dExB+MHYGE7DaKJrkHJT2aojq6zhRLYqSgFBXzlDgo07PQoTwWWMguETg
	 yTMFY93IxpQlR6NNQMCNDp1e1vhkWgV15ZxcvnGbQLjLzjF2b4p/U/KXpAoUUuh69ER+t
	 aCY0HpaOLYlEYKEzDFrmMu+iRZTDRA6Nf4ivDUSxXjVEpa0fuWbtF2isn4pRwIz0oOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067993;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DImZ6FmsNl8RVejiyQBSMnzX6Pog+6bkgidLAlcIhA0=;
	b=nvtax/LcPWa4s3P26Oc5npApmjIsMPryU948LzoKOiI226CACx05R4MTeWELV19jLTT2
	 N9m/E6ExK4h5T0c5lMAkT+9RBBCD+uGdrhvwAO0Nsl4Sq4zC+XeBeDb0Ntfj7We9dgWt/
	 85+up4UY5yKAzF3N+FMyLpQDRshUP+o01Dk3LmgYbiibTMuFarM9ZkwxmbkbnlFoCDEwg
	 TMlA2XXPcP4UEDDUHOb976QZVA9LQMGCXGbAmhlw7CUuL1shWid8fHjgnCycR9S+N48gA
	 tfaegEh0DBt2heiWDUrcsSqgSBoxpPAhJsC/ezMbZB17ca5VYxrTq+hgGW8XAaubHpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51AFF1F00936;
	Sat, 12 Dec 2026 09:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067993;
	bh=DImZ6FmsNl8RVejiyQBSMnzX6Pog+6bkgidLAlcIhA0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jlSFGcesmKW5TwjIIkE/OoXQa5tjVbc8NwJv2JJVA05bFTYLbf88C4PiQWq9AqXm7
	 0R4j5SCPF7mI96T2TExUjnz+HCEDVGJ+ZhCLAZbf3we3G894W8aDQoGBRCDGpu/Qw0
	 Gm5AIzCw/2toFpBPTOb1ygLEJXdfJXueClaQxjHhwShASbLG0mxqxkp+zOB/BR6Fn4
	 rubEj3ND/oENlDoqAQvi7OGhF5IC0fI1LfZky0ccwv0Mlv+8vPwM3hdo5e6E1qBAG0
	 jWKYxR3hQp18XRj+7J5uR412J0M6OGvFOpxQsi9ncR/yEYAUb2/BRCy9DrMFol7Pg4
	 7kgm0oZyarUUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF6D752D93;
	Sat, 12 Dec 2026 09:33:12 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net 0/3] net: mctp: i2c: fix active-flow rt_mutex unlock
 and teardown hazards
Date: Sat, 12 Dec 2026 10:33:09 +0100
Message-Id: <20261212-net-mctp-i2c-v1-0-2519d7c1b93d@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWM0QqDMBAEf0X2uQfmhBD8ldKHJjntFZpKkoog/
 ntT+zjLzuwoklUKxm5HllWLvlMDc+kQHvc0C2lsDO7ZGjZMSSq9Ql1IOdBgvYvR2ck4j6YsWSb
 dztwV7Ynbfywf/5RQfyEcxxehiZG8dQAAAA==
X-Change-ID: 20261212-net-mctp-i2c-36b8dd86f18b
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, Simon Horman <horms@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067992; l=2064;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=BE8q6nNcD7NGCPiq4X2mwhGqnRtUK69Q7LctEHdnCnw=;
 b=NPafZmLWOBCpP1MCOnWkZypNyIP9Awzh7H3wMgY2eKyihCTgzwU5+0rWFKtJ2Yu+9Z0nrR8On
 W32a6uycYQ6AgxexbTE+GVCsXmdAwCzhkEBQWUsqNC94myjOE7ADOwE
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com

This series fixes three teardown bugs in drivers/net/mctp/mctp-i2c.c:

1. Release any flow-held I2C adapter/mux lock from mctp_i2c_tx_thread()
   before exiting rather than from mctp_i2c_midev_free(), preserving
   rt_mutex owner semantics (i2c_lock_bus() / i2c_mux_lock_bus()).
2. Gate enqueueing the embedded midev->unlock_marker skb on
   !midev->tx_stopped under tx_queue.lock (with spin_lock_irqsave() for
   consistency) and unlink unlock_marker before purging queued SKBs on
   teardown.
3. Make mctp_i2c_midev_free() idempotent so mctp_i2c_add_netdev() error
   unwind does not double-unlink midev->list or double-put device
   references when register_netdevice() already invoked ndo_uninit.

Tooling disclosure (Documentation/process/generated-content.rst):
GitHub Copilot (Claude Opus 5.5) was prompted to audit MCTP-over-I2C flow
locking and netdev teardown paths, draft fixes and a loadable QEMU test
module, and perform iterative cold code reviews; all changes were
reviewed and validated by the author.

Validation:
- Compile-tested (GCC W=1 per-commit bisect and Clang W=1) and tested
  against net/mctp KUnit tests (CONFIG_MCTP_TEST=y) on net/main.
- Pre-fix lockdep and refcount_t failures for patches 1-2 reproduced (1
  run) and post-fix verified across 5 rounds on an integration kernel
  under 2-SMP qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y;
  no physical MCTP-over-I2C endpoint hardware attached).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Felix Marti (3):
      net: mctp: i2c: release held bus lock from tx_thread on teardown
      net: mctp: i2c: prevent freeing embedded unlock_marker skb
      net: mctp: i2c: make mctp_i2c_midev_free() idempotent on register error

 drivers/net/mctp/mctp-i2c.c | 72 +++++++++++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 19 deletions(-)
---
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261212-net-mctp-i2c-36b8dd86f18b

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


