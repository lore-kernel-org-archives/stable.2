Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626379;
	b=WrKn9qWj10rWhoQ3JLsnYhdBMqmrayGcTPw6nISeJ+EqRPGVZSEJMA7XWO7ZnyU+SKCh
	 El6QjOEcXyd97pKz7y8da+tbGrlCRlHN1+dgYtNncUHQsvxEKiXFl1/7dza6zfGDLvcgN
	 9zvOhb3lDPWBIwz/DMoqB9IizL+YGV6VxozL7xmX18TxdlOHZ4jKhmKSwkI/Q5y+7EMKq
	 GbKR1Wci5ljpVyTZRUfbGdEj/fx58rJxVV7Qd3KqVEWqTlXh6VeHYpSEBqDErp0xcR9tQ
	 HncxWBSZP/Y+pes/RkClqLW9uGCS3cB450t34O10Vft5+zFDu7w+kK1jk1eYMqw8AzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626379;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nDnWYA/+uZMVcVXkM0Dt0sBg7KMVbmEvfdDG2DZdiKQ=;
	b=rv3pqnv2tfj4WoAKh9q8OY72VFvjzAE3/yj99JXR9YXTe+D3p36DhV3//QbRi6mbDTWs
	 wTwfPg/oK6uzkewvgHJL5akdxY7FeB2oRO1d7n7NNPBnTSRtqP+774RIJaegGR9wgK5ID
	 rnoEp98rsjZGuhchRScanUE2LQs7Zto9AUK6GhbhKZp4q2aqw709hi9TbGEfRYTUU7MTE
	 iPgfODjPTbCsuDWySbLqQDdd/dZFRQoWglB++qaTsyzl6HK8lgmeyaV3zSgFzmsyzYVjt
	 /XJ40cP9xg+Ja5OoXsXKeWcyMJo8TPRWAPRtvMaEvhCqYw7IEzfFV4+Tl417XjsOdOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeYwSb9R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14E6606A31D;
	Mon,  7 Dec 2026 06:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeYwSb9R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626379;
	b=HMK8wYQm9jAoltqUuqsq+Y+ctHSueqbqHLU7grOfRlyxsqg76XgtENf9Yo1Aql/e/vcJ
	 kT9bDgvDZ0kaol230Rb7lPXktWiAGpExxZYtTCm1aqT1yurL2fj09KHMZo4ju0yCPyRiB
	 5i+zg7JlX48TjfmQbDPVTkXXUxyS3kLHYknJ2dkz/hL+7/X+4BBEtfTZJhrOYlcJ8hlqa
	 v0rUo4rN8BTyOEKaE9WT1vJ/xqyYHcO9l7oiWGfGAEWS3trblz+VjpBbP0zHJeBMNUeNs
	 qU5FB9kT76RBXJraNofyghw6+IH/gJHotNu5wFKSIwdbFayxnWXDWsARZUYAn65LIVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626379;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nDnWYA/+uZMVcVXkM0Dt0sBg7KMVbmEvfdDG2DZdiKQ=;
	b=kKyzdMw22O6mIoC5Du3idf5Bqs5Mz+naOjJOSR3XC67vXtnOIIB1SC7BR8heDuVhzJu+
	 jrKHR/1ayUtQ6or5yjW1ElvmDf5Hj9L3UC6VwMAENY66TBke67dBHop6HncJjzqnmi5xB
	 SZGuD+SFO9FAlrcA6sSRBxSK3fM1TNy3zFRDEYbgbuniSt4qNbjZ/mQDzytzgDuCQTC+M
	 qdaGBaoGuR4vaQcMgzwxGgr8bhytEzfhKEIlIXXGoKNU84aWPNnTAH0wNe8tPdtTFYZCW
	 FWieVAOW/EDCl5tcD1eDKQTAPjyeH4o9U0I2qJOh8TeuQ4Ca4osEKm/ZUNyKSaozA/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E64F61F00936;
	Mon,  7 Dec 2026 06:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626379;
	bh=nDnWYA/+uZMVcVXkM0Dt0sBg7KMVbmEvfdDG2DZdiKQ=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=BeYwSb9R7oUqKKplcDGwzOxEvf45y64uxQEkABu99ikK+4I1X3mDOYshIgt+OM8qY
	 y9MYED83aO0hc8DWP03aHAWseQmYbq/gvyHNOmL3YpXv7/6dUTfKHMyy5f/YVmSYm8
	 adeyEJIESli+82f5nmFZC72er4quwFWlKiMQCUgJhHfRc3Q3ohutLjePaZQnFs2KzP
	 kVB5XlS4Z2elcal+iaIWs2ZxmoJ6eajbGBzMsdzh8B42DC3qQfxVFiOAu5L/HpF6rO
	 P7Zum3OmXtXPEVfY4p4zD5xXcaPliTBnJ5dQp5OUibxt13CzqZPwEup/hCfuDzSwku
	 OapesE9vckstQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F3F250B29;
	Mon,  7 Dec 2026 06:52:58 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v4 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
Date: Mon, 07 Dec 2026 14:52:56 +0800
Message-ID: <20261207065256.457-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626376; l=1946;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=DxKlSKCKZz3k9cKWGszBE/6SZprC1Mkokeu3j5oPHxc=;
 b=WCXjXjQUIg3UoupH9ie/sLUgehOEi8eXR8slaRUMpFJIHG82PQJTnpU41eWLVJBomH15GqYEV
 ShHnZv6vLIUCf9ywLxGJv9DbC2KsI1tFZb/so49xs6qUZ7g15IBXSmY
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This 2-patch series fixes socket teardown races and a 30-second
ndev->rx_wq self-deadlock in net/nfc/rawsock.c:

1. Patch 1 serializes SEND_SHUTDOWN updates/checks, write-queue purging,
   and tx_work scheduling under sk->sk_write_queue.lock, and ensures
   sk->sk_err is written before purging so woken writers observe the NFC
   error rather than -EPIPE.
2. Patch 2 removes synchronous nfc_deactivate_target() from
   rawsock_destruct() (which deadlocks when called from ndev->rx_wq) and
   tracks tx_in_flight under sk_write_queue.lock so close() deactivates
   synchronously when idle or defers deactivation to a dedicated unbound
   rawsock_wq work item once the in-flight data exchange completes,
   preventing any race with driver completion handlers (e.g. pn533
   resp_q).

Changes in v4:
- Resend with 8bit transfer encoding; v3 was mangled by quoted-printable
  encoding ('==' turned into '=') causing NIPA apply failure. No code
  changes from v3.
- Discovery & testing note: found by static audit of teardown locking;
  Patch 2 reproduced the 30s ndev->rx_wq deadlock live on unmodified
  v7.4-rc4 in QEMU KVM (/dev/virtual_nci), and Patch 1/2 were verified
  with 600 deactivation cycles, 35 boundary checks, and nci_dev 8/8.

Changes in v3:
- Address all Sashiko AI review comments: defer deactivation until after
  in-flight driver completion finishes (Critical), set sk->sk_err via
  WRITE_ONCE() prior to write-queue purge (Medium), fix race 2 commit
  description and Fixes tag to 23b7869c0fd0 (Low), and normalize
  From:/Signed-off-by: author metadata (Low).

Bin Luo (2):
  nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
  nfc: rawsock: avoid synchronous target deactivation in
    rawsock_destruct()

 net/nfc/nfc.h     |   3 ++
 net/nfc/rawsock.c | 115 ++++++++++++++++++++++++++++++++++++----------
 2 files changed, 95 insertions(+), 23 deletions(-)

-- 
2.43.0



