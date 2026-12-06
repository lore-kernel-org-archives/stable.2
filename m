Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554335;
	b=n2BjePnS+OMTL7doMqCq2z5ARg9a/0EAUJBIPVl6joYcQxiKgEmB+vpnljyPL2bPSsYZ
	 lGE9Mm9p3/UEjh+ZNjRPZ1DeWgPL9OL8nRMxNV1W06KWxuTdSKLfwhJ6px+iDcyvfUEZO
	 WnMR4EwoEwGQRn/h5/Tj3muRR+7YtMSbVH6ntLpmz30hSU8IAdMF680rsjTJIzBwuLhKx
	 3add6kxkap1objJ8BnQ31jK397/3FTt3mXuDwNjtqXZWufE5KRU/t0ZGSjbdT+Byqyux1
	 PWFjq5C+yQLnJVlp3hHoVKV38gI8gtdD3RcSnN/cEXGV1tc5WzVtI7e0CESllzUV7XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554335;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ovayCl5TGtoogx6hl7AZZ7Xy4bhEyCd0WkUHYykv9F0=;
	b=qBsJSkFs2Bx5WJjrzlxJ9Oiw/zcl8JQyWQdC+blkQsZvn2X0eG7tDWDXVWBjY4OOv3xv
	 chG/Vc3QgJEPxIY66qxSv+DMrczth9RDDi9f93AonnpP7ZN5NgkWMybRMl1mDGXCj6XdC
	 1TxtFNgNN7Ag3UV0D+L49XlUbsqoU+4Lfq+qcrgiGkYlTg5/xV3etZQGq6gchwoo7mrn5
	 VWdyA2na9JbIZWzRsgDy7rWmJ/otdt73JQ+CTvnVpX6b+IDXVxJ7xeueX89jhLF9TLyrg
	 kwAipBe7wXTcPsGN/Tm5qcVB41Cywtj01H+9TUKVxmrVQM2qSMbWocY9Y2TIitZlZ5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH431A0U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F535606A33C;
	Sun,  6 Dec 2026 10:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH431A0U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796554334;
	b=lmOtJVv6MwF0mrAKpJk2O6VZ7NL//86fZDaZndNkhnSeXgCVHJQUgC9MeXEJBBxZUslu
	 ZvA++6o04AUqZhPcmken0wliRz6vC8cuySvf9c81TmbAZt4UXLbcbsuEmyOLhoTLdhyHa
	 mbHWLeu9wlHhSll8MBhb3KwCuGUh0gRxBcU87NK1x3W56VO8JoJpfjuZbj3hCIVJ5mDaU
	 LIo3tx5s/t0frXNslaOqSQETjAjQCFX7GXCi+sPIQ0vTSW7Z631kb/yB3YSHCoEvgY6wH
	 MoPEuQ95/VQOAAI5g5WQu5XIYfFb7KQxdI2S7I2oKR2Kz+SE/5XpXU29q6/K55dW4Lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796554334;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ovayCl5TGtoogx6hl7AZZ7Xy4bhEyCd0WkUHYykv9F0=;
	b=2Ea8s1m8n0oGSKqNTHUbS89gz0fxRwS9yi0bkeuETIKSCmjQ9r+B1RePK6kp7qtp62Ri
	 9betnQUAm+ZsVUybubzwR0HUjPjewrLAZIn1r/nbgNtd+LkguGeDX5JxYHFis741kbiAA
	 pkfB/SfIl7yHnO+mgeve8HhZHlzT8TISSJlbWCV35Oh0/vzV0/B9IPdqDP9iQMGcP80xu
	 ZQLhI2Zssx/plw+shbxv0/xe56CFf36yUtLrz8QGil8QAS+Lz7k9sMt3UvX50wWKgndvZ
	 NFcs3uG/QdwkObMYgiX7uUVAskTf+7ggmxJNJyGEiEK90YaSH1NarcFGar5ZbfBoiDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 519451F0093B;
	Sun,  6 Dec 2026 10:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554334;
	bh=ovayCl5TGtoogx6hl7AZZ7Xy4bhEyCd0WkUHYykv9F0=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=BH431A0Urbltq3a55Gwah1qO/NVTuuwRd89Zh8M2yDVr4LHP02u2H06aXt/eKuKcx
	 xw3INFyN1tL0bvFK2iljZAvvcdwIZIsY3Lsu3gUkSZy4W8amxdcaYvTRLXO67qwZiS
	 8sQWCGK4RfJPktHs8QoxyfeS/uc9fjK5hnLD+6SlPJiuBnHRA9knPh4pWKSbQokxCe
	 Qb+tdoaCSL1IsYZm1e123/iKCSYhgTJ6WppxMqmViF6dk8RQjivLLg++hQ4XJ9iXrk
	 8TarRCj54DBegxvV/ZQkzHnRSF+lDniuelDgqgR09ZaIcu3ndToqew0hWKHcMi9Mph
	 /pMl4V2Ftv3Xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A97E850713;
	Sun,  6 Dec 2026 10:52:13 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v3 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
Date: Sun, 06 Dec 2026 10:52:11 -0000
Message-ID: <20261206105211.379-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796554331; l=1479;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=hjWlfkU+U6LerXq1sm/iWlv/x7SMvY4LsqvldqwxZRk=;
 b=e5k1gdA+xsc+qEd7HmW7ej6Q0HE+EcKAar6i8xtJ64TbcKjukX/cCR6aNJZTVwkBeD3cIOBOW
 z7TjQ8yytdzDE30NTAz7VrupN0Um3stAeShuubu7yda2RF2DSC/qKF2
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



