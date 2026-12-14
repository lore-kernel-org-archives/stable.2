Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273918;
	b=nd6HPZTNC6V/zZfgTd1SdkLYdSH1Lg41n7Mm/yyElfOhLOQ092nbhzGFbyINiOR0xwci
	 kd77OXg1foENl4/1PKiytoXYjdRlgDfPZTEe5ppoIBVQ6jPjsXUkIm2X9kfVHQ5vtqao0
	 Um/CliNuzxoCAR7hDEctKe2JNc6/L5V0wNlYS1rcHZeZp+ZitOUTBe7PInFhmyqw0eaxU
	 O1MrB4sVfg3VlZqQ/Q8wmX9NlSlXjmjUFpVVw2tUxfZEJ1Bblol21rPeWDMGMxCgZglQs
	 E1nY+amW4PNcc4KglS3G89S1kx8/UgAm3gbDXG7Tn/eRUspjsywucKrQ57eJMJKL6CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273918;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9EXGZjef8EYXMm9ExG8HEAtcLnIxu+YCc2qSbi1aBx8=;
	b=KD3s5wsAe2Eo+wf8O/2tcdhPhK8gIvnAN1Olbfx7+SPWqGXtG5sC+ynt8O/eeH1lbCBE
	 wORqe5Z5qU4yOSXVDWp8KP9JYF4lXmoVZdkpvKgGZyyGkTzLQBlr4Eb3sEGqnc5CQDT8y
	 Vdri3u2Q9nVzcIeToqqxizqtSOabss8Fx3Qi1uG2nL0c1ppjIsrLm/TrA/W3ePEzVxur1
	 6h9cOeorrAtNPIdOt1KICIMU8+20pHpJ+roAyw6G4AOtbi1a6TnmvieuMZ7CHsPr26uq+
	 bGoxSrQ3Nqf+yZOYkzXuqj87FF5xvQmARE2MY3mGGHwgZVh47EUCrWvyHXrojMQBOVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU0kYcDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E378606A322;
	Mon, 14 Dec 2026 18:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU0kYcDi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797273918;
	b=rWgzckrP8Xe++jau9x0MBxo46RS9NAgWmUIPqD0Rxms+qY9Q5oW1se9UScF3/wOQYi2W
	 q6RExfjoRO1NjbNCSltpATTQWXnVt8oNTDbMyK42xAkxgl7Gs5wUwV2t+235HtuXdPBS/
	 8f3JDNwHXYRyKy7C0X6lxzgaMnHYYT8RAhU4ts4F6eoAuH4qQVh2wBaQbvX7ryz/G1kGU
	 87XeUT0rOqDTb8LIfP5Tma1dk+nOaS+hUzlhn864Sfzt/jPjjUYDHVSvSA56UAj4ML94t
	 xkVf6uVsPewKrRZahMGxJO1ttFARzpmYhwJAGM+GL6/wVnoUJeodAaZgwDVgWyXgT1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797273918;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9EXGZjef8EYXMm9ExG8HEAtcLnIxu+YCc2qSbi1aBx8=;
	b=Wd6neLQw+/SvVVzpIezVoq6rYgq2GGQTVw7Ets76HGVdwXjW06Hz/1UMgqCxUWFlTme9
	 AOhIHX0tSfNADXpMxBmE1pJLKP7Hf3qxvHOlXuaRG4EXHn2tWteS7Qb1wpxfenrG2qvzi
	 FHkQaIwQO/jIOvDcOR+LKN5mxG91RxQ9GfNvR95XtS++Uy9qj6bjWnNF55BZRDXwNNYYw
	 QUlcJ+fXCpZVai4lkyF7qLf0sLWEcBdoRv2+U7FXRi4NDUnt/aYCHrlNGCLqJhW697OLA
	 MQJbj+NlrdL5Xmdl5seeJcL3r474R7kZSX2SY/x/ByOIdHANdoZdGYH/SSN5XJVxrMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 92B721F01564;
	Mon, 14 Dec 2026 18:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273918;
	bh=9EXGZjef8EYXMm9ExG8HEAtcLnIxu+YCc2qSbi1aBx8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oU0kYcDiegLrpFqXlsjmiXlZsr0CvK4ppPbPUPi6EvxeJqib5gcpu2YwyAmc9SO/i
	 oI23bUAG7b12q+fXMcuTdtG1d1IfIrUPDD4Mb7u6ri+bPxBgmr0fCzyiHtuvt7/Hxg
	 Pk6MZSxO/ULjV5YS+Sh88AlXe2buJuoU/4pmZw1jZ2DyeHbwTFOKaAgfvgBiIYpC9W
	 ri/UXJ0QuGivYJRF7N6HuaunTgFHZv5CuHFTTQdxuBu+Ttp765Bx516m2LrFmuEli8
	 DTizGWtNSjM5KkUKyLpdubPljGaa10Tn+RTAltMbJkg75D/qzkze+2qO5j4u2LEwUY
	 8XZbKmr5poFFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22E3253CD9;
	Mon, 14 Dec 2026 18:45:17 +0000 (UTC)
From: Tobias Wiesing via B4 Relay <devnull+tobias.hueske.digital@kernel.org>
Subject: [PATCH net 0/2] tcp: TSecr of ACKs sent by a request socket
Date: Mon, 14 Dec 2026 19:45:13 +0100
Message-Id: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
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
X-B4-Tracking: v=1; b=H4sIADk5IGsC/yWMwQrCQAwFf6XkbKAbtaC/Ih5qfNVYWDXZilD67
 656nIGZmQJuCNo3MzleFnbPFdKqIb32+QK2c2WSVrokacMloM6OZ4zc68itDCrrpFvtdlSrh2O
 w9+94oIxCx7+M6XSDlu+LluUDaJNWRHgAAAA=
X-Change-ID: 20261214-tsecr-reqsk-ack-02fc231c5c69
To: Eric Dumazet <edumazet@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org, 
 Tobias Wiesing <tobias@hueske.digital>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797273916; l=1155;
 i=tobias@hueske.digital; s=20261214; h=from:subject:message-id;
 bh=kxCLGfjC7QtPWz3nlbcBswZaAB4caE1Y15AjWLdNL8M=;
 b=BdvEAr++FUd9kt82X+SjvFB/0ccM0VAfUy2OyoNZSzHytmYGg8YTHhlFtEohHiAZeIVPbXLbx
 gShrx83v2h5CVA9bFFCcr16A28jGXtKD3cIbz8FblviL8FBOw1JjgNQ
X-Developer-Key: i=tobias@hueske.digital; a=ed25519;
 pk=lB2Y4ypQoRXtPVaWuTqeApFTGBeNRUtOBOkAd6ysrGE=
X-Endpoint-Received: by B4 Relay for tobias@hueske.digital/20261214 with
 auth_id=1877
X-Original-From: Tobias Wiesing <tobias@hueske.digital>
Reply-To: tobias@hueske.digital

A request socket answers an out-of-window segment, a keepalive probe
for example, with an ACK whose TSval tcp_check_req() does not know, and
drops the peer's echo of it since 3ba075278c11. With TCP_DEFER_ACCEPT,
Apache's default on Linux, the request then waits for the end of the
defer period, 31 s or more, whenever a keepalive probe reaches the idle
connection first.

Patch 1 records that TSval, patch 2 adds a packetdrill test that fails
without it (ipv4, ipv4-mapped-ipv6, ipv6) and passes with it, run in
virtme-ng on 7.4-rc7.

---
Tobias Wiesing (2):
      tcp: record the TSval of ACKs sent by a request socket
      selftests/net: packetdrill: add a TSecr test for ACKs of a request socket

 net/ipv4/tcp_ipv4.c                                |  9 ++++++-
 net/ipv6/tcp_ipv6.c                                |  9 ++++++-
 .../net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt     | 30 ++++++++++++++++++++++
 3 files changed, 46 insertions(+), 2 deletions(-)
---
base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
change-id: 20261214-tsecr-reqsk-ack-02fc231c5c69

Best regards,
--  
Tobias Wiesing <tobias@hueske.digital>


