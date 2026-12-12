Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067950;
	b=tTfHJuV0PoAX1ZhRG9YFL3RWojuh0Q9BmZukU4RpPu7ePqFjmYIqMIXTZO+zowt1mXbd
	 JjLSFiCPrKDhwG0JBb8RXIFLWKJz0E2jBsBGfekBR7ilfLPmrx6Oy+CjYekavDNrAAxSn
	 iVvaFqIu1YxuTw5eitbfaOyutgomRsvxu8lya3/iOP/yIGsNtr6XBQ+REo4U1pUGpFWdE
	 LkC4gJNSQ684XIKUU2sSFb29M0GKBYZYxiaekeuyFhAS9ScNBY/4PofRV1UZ+EKl1sEZu
	 tVZD6aHUwE49rKXBAh+54a5q+mBD2sJaaG8jFSjcvYAHdFhcTTIJUqhTnDHz1sG/8bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067950;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/fEkNyb74ljphY9MISgDV8WwJfBblTO3k6uAv1MJFWE=;
	b=2aeElJ1JxTmwZWf0aRBV6KYlqkiodq7SZAsvmWx898X+mSNEIE2654Bq3dD+0eXxmBn2
	 l2YXH83FYZC6jaIc+s9s86xkCBac7K1F1ct2cXuYfQUSJrh6opr29NQdrDaNPJLXNmaXE
	 LPfNJjvuJv1dVLRWCBPq19XVtxBrefBTfeBIoj3N5ZGQxRhVzF4TiZ4RZMQo+fh4dlycN
	 adQ1r07xtmNbKF3Ntow8sJ5HKG7EUy/pZF7vmMDWE5c4nTHgSPETPGPxqcvXxZJLl8Yat
	 wzv7Ai9RVjqVLiN4LOW3I2rvXkemiKeuG8SWdDrVKirZyHkqDtdV4a/HCvApMI7fmEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjsMwnKD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F07606A31D;
	Sat, 12 Dec 2026 09:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjsMwnKD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067949;
	b=eXR7n2geBOuWBarLVLu3Vn7spwKgzWmnPCiBHwbYrB7zYENVMgXzuTI61Y8W4tv6ZdEz
	 GFVXdb3BEsq2SFmwG5Z4u6sDON0kuleFkVaKs8bheFH5uAQwd6wr7UC+EVmvQsx8eBu+t
	 g4aLjWSJTIgp+YMPZBsCGM4NDoUt2y3Euf8bxkTpyIA0wXqDIZqKiS5+oiSYut1dazahU
	 echuGWQkr74IklKyPRmFfqus1Y/JTiWYFGEiMdY4TNxqt5Xn7t1EfYErbyVsGeL+EBGBg
	 caa6ZQ9oVpGcmMKXl8A/GizxzpvxnMj/ZBv1oJFNF168KcAtN6xzJoH5ixBnQjIAewQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067949;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/fEkNyb74ljphY9MISgDV8WwJfBblTO3k6uAv1MJFWE=;
	b=gtN3vcts6xyH7mq/8wZ7mQXYS807NQdkqZZiORNuJmbS8ttmaIVS99xe3nphw34JMHdM
	 YG1GzOrzqWeji4WmwAxx6YvFxqkThKMzEA8+VRmz9b0gU3hxNNWX/i5+cDCk6pg1DLHJS
	 KWahPF2Zr6asSlsYA3pzBQMX8wFNxRhSGXtOs6INf45pJcQ+mTGaBAFeqtsR/xaVNJ3y7
	 tNQMhAW+kTfAmru0nXZeLNULbegHBIHj8A4HEorLDuGXPf2lQ/dQGHhD9UBf85KWz6qJX
	 CRyJGU3xM+4aTd7mTOZm5QRzMEAt+fHaTaphTenelGicZSzPATbGYLCetVzffmRnirQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 486161F00936;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067949;
	bh=/fEkNyb74ljphY9MISgDV8WwJfBblTO3k6uAv1MJFWE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FjsMwnKD9WqNAOzKa6UtU/2iQbpeWBLXHYcQK5vJbxmhNQ7fecwsd8zvwKmV6c2ia
	 2FkrxOp069Efm92Ji/8KfozYMnppqBRta82fvFIgEomFiUkeGhJCCdA8wODNqaxscC
	 lPnEOwGwzOnPyC73Ax2NTbW5EKL0y4Wpvhl+w3t1OuVMCjPA/E5oi0KxWuMhREmi3w
	 dNqBj4TRDzM0lAEu3cRIODlnATRd6ww/2sfLirxjL6jGFViDNa8RPcso6p767DsR9x
	 KEZi7eExUhr3ssf8o+YBNBQJiuZUHIDlkVFrDdCuxsScmTAaeo3Thylz7wbpS5uhwF
	 GcXRiNB2hApSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4B1852D73;
	Sat, 12 Dec 2026 09:32:28 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net 0/4] net: mctp: fix bound-socket lookup race and netdev
 register rollback
Date: Sat, 12 Dec 2026 10:32:25 +0100
Message-Id: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWM0QqCQBBFf0XucwPOgGv1K9GDrpON0Cq7awTiv
 7vV47ncczYkjaYJ12pD1Lclm0MBPlXwzy6MSjYUhtTiWFgoaKaXzwv5OSrJxZ25bTrH/YDiLFE
 f9vn1bihX3P9jWvtJff6WsO8Ht9InKXYAAAA=
X-Change-ID: 20261212-net-mctp-core-2968175a61bd
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067948; l=2447;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=0Kln+cOFmKtOSiVRSrQVIQj+vE7OBbgZVFziWJ9vhug=;
 b=z2GGYZNJqJE9CBAOvEbeQ/CuZ/tZPFIRYiWNTweop8wInhtk/K+ccLxBMOAvZazVkT+wjWV4V
 VU07ai5YcyZAZ+c7Sa2j66XPQxheknUnsFr6bFgMk9/i3mrTfmg3q1/
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com

This series fixes two lifetime bugs in the core AF_MCTP stack and adds
KUnit regression tests for both:

1. mctp_lookup_bind_details() returns a SOCK_RCU_FREE socket under
   rcu_read_lock() without checking or pinning sk_refcnt, allowing
   single-packet delivery onto a dying socket or triggering refcount_t
   addition-on-zero and underflow warnings in mctp_key_alloc() /
   mctp_key_unref(). Pin the matched socket with refcount_inc_not_zero()
   and release it in mctp_dst_input().
2. Add KUnit coverage (mctp_test_bind_lookup_dying_sk) exercising
   single-packet and multi-fragment delivery against zero-refcount bound
   sockets with and without wildcard fallbacks.
3. mctp_register_netdevice() leaks struct mctp_dev (and its netdev
   reference) when register_netdevice() fails before NETDEV_REGISTER
   notifiers run (such as -EEXIST in dev_get_valid_name()). Unwind via
   mctp_unregister(dev).
4. Add KUnit coverage (mctp_test_register_netdev_duplicate_name)
   verifying dev->mctp_ptr and netdev_refcnt_read(dev) on -EEXIST.

Tooling disclosure (Documentation/process/generated-content.rst):
GitHub Copilot (Claude Opus 5.5) was prompted to audit OpenBMC MCTP
socket and netdev teardown paths for concurrency/lifetime bugs, draft
fixes and KUnit regression tests, and perform iterative cold code
reviews; all changes were reviewed and validated by the author.

Validation on net/main:
- Compile-tested (GCC W=1 per-commit bisect and Clang W=1).
- KUnit mctp* suite: all tests passing under ARCH=um (CONFIG_KASAN=y)
  and ARCH=arm (CONFIG_PROVE_LOCKING=y), with revert-falsifiability
  verified for patches 1 and 3 under ARCH=um (CONFIG_KASAN=y).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Felix Marti (4):
      net: mctp: pin bound socket with refcount_inc_not_zero() in lookup
      net: mctp: test: add KUnit test for dying bound socket lookup
      net: mctp: clean up mctp_dev when register_netdevice() fails
      net: mctp: test: add KUnit test for failed mctp_register_netdev() rollback

 net/mctp/device.c          |   7 +-
 net/mctp/route.c           |  12 +++-
 net/mctp/test/route-test.c | 157 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 174 insertions(+), 2 deletions(-)
---
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261212-net-mctp-core-2968175a61bd

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


