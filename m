Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243767;
	b=VPvM049W74dlVQ4MmVQMWPLL7sRJVnJfl2SCVecp2cGSfahBE/Axv6nwEuswEwYgnl3B
	 iZRMpWa+EU5xw/szOuMKTNr43iVP2PUceCZgo+FfRRPTYU1nEltMlGB+CmipL5siae0ZM
	 KR8c1THR/NJL+HN1AlPL6vJEVYKA420STC6vNUMTuqUWZgbLXiw9SNe48QZQHbnGNbdOm
	 64IFjpb1QHrMoC29kZ2TxfTmiUpkXIKBHbd0i+PDhhXTTasqSZX1xYRzK32W4L95Oy/t5
	 lkeVSkgva3hE6/hKf/YI2f3TAZBAs3If7HD9Ogi0omOAcc878gx3ZuKJpX5up8ipsmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243767;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate:X-purgate-type:X-purgate-ID;
	bh=AQGYdx5oY4LTicyNWiZqUwTFZQfNlXmo77DjVVS+oaI=;
	b=tUALs0Bz0stoeKbLfdfo9PQ1IBmw/tGClENBddJHMem6UjwB7hbJHCoC2R8aFvQ+pSe0
	 bq4xPEWzbC3TNKGyDUbxpPD1aDksKsRWngrWcDyAMmGZDL6bG2p6dV8gTBiG9Q/f521Ly
	 awV8fZeSww8C8Q8FvxHBEmsN1RuFMAplU+7Oq5w5UK6YE1VVDwG6E4kRDNo7hxAlfNYHG
	 SOAt05Zo0kAAIBjMWA+HkcAlV+25nG9lGg4PgUO7+jejNtsAOQWbX6NDs6e11rZOrx9z6
	 fRk7oLb0Z27SXT/UBQpt8AK3OY8qNrmuQ/9xEcbUA6jcD0V6op0E96M0jYi9+S5FPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=MiuSbShw;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91DA606A31D;
	Mon, 14 Dec 2026 10:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=MiuSbShw
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=68227c712f=ms@dev.tdt.de>)
	id 1xd3Ce-0000000G4wA-0dr4;
	Mon, 14 Dec 2026 11:22:44 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xd3Cc-0000000G4vT-46kh;
	Mon, 14 Dec 2026 11:22:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797243762;
	bh=AQGYdx5oY4LTicyNWiZqUwTFZQfNlXmo77DjVVS+oaI=;
	h=From:Date:Subject:To:Cc:From;
	b=MiuSbShwf/nn4LgzzusWF2gfOAUeyHe/PYBpUXqGX2x/6GnZumLiKXfhuXdRDaVFW
	 hFDpBq7HEOGdMKteiXUH6xab5Jj4rj6RpreFxBJhul0cM+fqrCLSniRn1ozdqw/H/Z
	 MZFGup4U83JmhmZAgf2bOXug/b9VJ4E72HPPQQy2cI/M2yj1ry2wuberVFy6CXWahT
	 dufYAoXxg9nvimGA8ek7R36fv+92y2chRZuWjJMoYtUK+2+eUjkmGqu+Cqvssu3Q9s
	 HDEyxAVVw8gixcqMYg59EVQ6rVpoNQ6AWkgb6C66v1lOeZ3Gz32D7kv8FE7qwqvAkn
	 3yGzXrvRS2B+w==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 4F521240041;
	Mon, 14 Dec 2026 11:22:42 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 477C1240040;
	Mon, 14 Dec 2026 11:22:42 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 0BE622B081;
	Mon, 14 Dec 2026 11:22:42 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Mon, 14 Dec 2026 11:22:36 +0100 (CET)
Subject: [PATCH net] net/x25: keep the call when a signal interrupts a
 blocking connect()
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
Message-ID: <20261214-x25-connect-signal-v1-1-60899c6e9117@dev.tdt.de>
X-B4-Tracking: v=1; b=H4sIAGvDH2sC/x3MMQqAMAxA0atIZgM21g5eRRykjRqQVNoignh3i
 +Mb/n8gcxLOMDYPJL4kS9QK0zbg90U3RgnVQB05Q8biTQP6qMq+YJZNlwNDcLx66q11AWp4Jl7
 l/qcTKBeY3/cDxIlXemkAAAA=
X-Change-ID: 20261214-x25-connect-signal-dd6efc23446d
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	stable@vger.kernel.org, Martin Schiller <ms@dev.tdt.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797243762; l=3907;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=p9wtlx2hFV7GBzRePZ70bay1wLB1ArLPp+1kOdCUAa8=;
 b=jHIUk7kwX6uDznICCDZbXMcBWOLwmAlUkhdsKlc1V5IhnSfjqQZTL4fEyy1fOcMvjro/U9xeq
 a1ARfHp7ZHwB1RsqmK3vVfOLesHZpD3E74y6XmT/LdnzXX/WtvEaO8t
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate: clean
X-purgate-type: clean
X-purgate-ID: 151534::1797243763-C4D22226-850847AA/0/0

x25_connect() sends the CALL REQUEST and then waits in
x25_wait_for_connection_establishment(), which returns -ERESTARTSYS as
soon as a signal is pending. x25_connect() treats that like a failed
call: it drops the neighbour, sets x25->neighbour to NULL and resets
x25->state to X25_STATE_0. sock->state and sk->sk_state stay as they
are, and so does the call on the peer's side:

- If the signal comes before CALL ACCEPTED, x25_find_socket() no
  longer finds the socket for the answer, as it matches the neighbour.
  The socket stays in TCP_SYN_SENT, and every further connect()
  returns -EALREADY.
- x25_wait_for_connection_establishment() checks for a signal before
  it checks for TCP_ESTABLISHED, so the same happens if CALL ACCEPTED
  has already been processed. Then the next connect() returns 0, but
  x25_sendmsg() fails with -ENETUNREACH. A thread that waits for
  memory in x25_sendmsg() or x25_output() at that moment finds
  x25->neighbour NULL once it has the socket again, and the fragments
  it has queued stay on the write queue until the socket is closed.

In both cases the call is never cleared towards the peer.

The neighbour reference has been dropped on a signal since the
beginning. Commit 95d6ebd53c79 ("net/x25: fix use-after-free in
x25_device_event()") then cleared the pointer, and commit
ee74d0bd4325 ("net/x25: reset state in x25_connect()") reset the
state as well, which turned the stale pointer into a lost call.
Commit e21dba7a4df4 ("net/x25: fix nonblocking connect") already
stopped resetting the call after a nonblocking connect(), and
x25_connect() handles a call in progress when it is called again: it
returns 0 once the call is established, -EALREADY while it is pending
and -ECONNREFUSED if it has failed.

Do the same when a signal interrupts a blocking connect(): leave the
call in progress and return -ERESTARTSYS. x25_disconnect() then
releases the neighbour when the call ends, as it does after a
nonblocking connect(). If the signal handler lets connect() restart,
the restarted call takes the same paths as a second connect(), as
before.

The netdev AI review of the x25_kill_by_neigh() fix pointed out the
second case; the first one was found by code inspection from there.
Both were reproduced in QEMU without modifying the kernel, with two
lapbether devices on a veth pair and a listener that only answers on
SIOCX25SENDCALLACCPT. The caller is interrupted by a signal before the
answer, or while CALL ACCEPTED waits in the backlog of the socket,
which a second thread owns in SIOCX25GFACILITIES, stalled on a
userfaultfd page. Without this patch, connect() then returns -EALREADY
or 0, and send() fails with -ENETUNREACH. With it, connect() returns 0
in both cases and the data reaches the callee, with no lockdep report.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261207-x25-kill-by-neigh-v4-1-88eea241a0cb@dev.tdt.de/
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
This fix and its test were prepared with the help of an AI assistant
(Claude, Anthropic).
---
 net/x25/af_x25.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index ddb32d582e4f8d6900a74c3fd92dc67420944723..ac629fa34f2d3cd2d7e3fc07b5169b36bb2a8240 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -816,6 +816,9 @@ static int x25_connect(struct socket *sock, struct sockaddr_unsized *uaddr,
 		goto out_put_route;
 
 	rc = x25_wait_for_connection_establishment(sk);
+	/* Like a nonblocking connect, a signal leaves the call in progress */
+	if (rc == -ERESTARTSYS)
+		goto out_put_route;
 	if (rc)
 		goto out_put_neigh;
 

---
base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
change-id: 20261214-x25-connect-signal-dd6efc23446d

Best regards,
-- 
Martin Schiller <ms@dev.tdt.de>

