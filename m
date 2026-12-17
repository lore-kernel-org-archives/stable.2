Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495733;
	b=oRQ74lAWIxpEvFhPyPF/krQ+6aaUiz8c4rwd9i2WRp/xyKO4Im+W5GB8Qp+VVu1KqK8W
	 qXnweOG0ag77He1tkz9ypB9GYjjVCKwJCPmvPm/tthAv3lTWALHXoDsrtS7hoDoA1ianD
	 2drHchqaO6CEQRg/JKz/Jal6taF5wmwAwR44pURhewTbxILATKzELp2F33UOcIyX+FNH5
	 HeI/6u9/aCylNeX7iYzmtsOz+iRjWamqdKaaq+jK//3yJRf5NEVd76Px2xwis1je1BH5p
	 BMoSndAKVAgrVXAWjljSnKWKT7lQiIDWjjIXiMFZQzQWsaTfk2xjpHl0iIao0LgBqpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495733;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate-type:X-purgate:X-purgate-ID;
	bh=uy749FzpjeoB/yWihfmlk1LkK93FUOsYxMUpXr0pS1g=;
	b=bwa0OYFCfCsgwgAEX3Lm5LBtoIY80lGrq4UMk88/rjPBxlLKJeRiPGOLZaZF5YHYDNRd
	 8MILgGXzwhShFj4wYuHl0DSjQeFPfwbVIxhn8lSEomzmNYIdq1sCM28AH9o0QSlb+PWWu
	 +x3p5vn3Z2oDzxqAPq7Z0NCJhP1bHdXLahepEw/qOmL8Lg3M0Fr1nHPQxGMntjnXfWw18
	 MxWFOdfqkWsOC5esEx80LVdcdcSU+ZhgGJ0HDsS2riNzqnXFv1jIwhEpByUWpZkO+2c2E
	 YaOtypQ+EFOQjphJQvK2ICTTyb0zfzbgMYUnRH9aofCKhIf1QRw0ADhzZ9bF1nACBWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=UxcfHCYp;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD401606A31D;
	Thu, 17 Dec 2026 08:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD401606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=UxcfHCYp
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=782564dcb6=ms@dev.tdt.de>)
	id 1xe6kb-0000000F420-3KL0;
	Thu, 17 Dec 2026 09:22:09 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xe6ka-0000000Ejvq-3Vfw;
	Thu, 17 Dec 2026 09:22:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797495728;
	bh=uy749FzpjeoB/yWihfmlk1LkK93FUOsYxMUpXr0pS1g=;
	h=From:Date:Subject:To:Cc:From;
	b=UxcfHCYpmCbIhcvMj0TNSzS4QA7M1y1yr2H7wg4sjuP6+AqL/FLCpy+st2fP8RGCA
	 3qewg84kYELB0OdeNhXvjXCGr8DpBZKi2A4iLhQcAUFUUW4kP6BFkdkrxdt8agjvrf
	 SHhKqGM7PB1UKYMG3fzGwNEBzXhmp6z04Xgc2z6fMn3gISrbibA0qjPg/3aprpkXZx
	 DrxUlO7tLt/o2B1KseHYHPHSp5FFGZ/ROauo3M7tzCvpWLBivk2SqyvrDFH82Dt2bj
	 SKX7/zS8jcqHJb8QSTTfF6V32664lQfd2pt9xehrEddRiA/TjcvJTFJ4gDbnWbGNQf
	 F7k4BaEv5kvfA==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 27720240041;
	Thu, 17 Dec 2026 09:22:08 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 1BB4C240040;
	Thu, 17 Dec 2026 09:22:08 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id B2A5C29482;
	Thu, 17 Dec 2026 09:22:06 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Thu, 17 Dec 2026 09:22:02 +0100 (CET)
Subject: [PATCH net v2] net/x25: keep the call when a signal interrupts a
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
Message-ID: <20261217-x25-connect-signal-v2-1-5af259e9302b@dev.tdt.de>
X-B4-Tracking: v=1; b=H4sIAKmbI2sC/32NQQqDMBBFryKz7oiT2rS66j2KC8mMOlBiSUKwi
 Hdv8ABdvv/57+8QJahE6KsdgmSNuvoC5lKBW0Y/CyoXBtMYS4Za3MwN3eq9uIRRZz++kdnK5My
 1bS1DGX6CTLqd0hd4STCUcNGY1vA9jzKd1T9nJiS0zaPrnJWO6P5kyXXiVLPAcBzHD51REKa6A
 AAA
X-Change-ID: 20261214-x25-connect-signal-dd6efc23446d
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	stable@vger.kernel.org, Martin Schiller <ms@dev.tdt.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797495726; l=5646;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=RSXtIZPRcm3RRIpVs5Gx/3D4asPqB5Rxp+GpF7iO8c4=;
 b=pr4Tio3od3lzwwcYB2GHTqJqUEqWgcPJStMhbWJbFuDIHoC/BPT6uWQ3NY43I0gzjRKhAnpg3
 cfaBCZ+EmMJCqEshUtKX/iix9BDFqXY15YKnzxZXkxRgqP6cIDxCXc4
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate-type: clean
X-purgate: clean
X-purgate-ID: 151534::1797495729-71CFD01D-29841DF4/0/0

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
  x25_sendmsg() fails with -ENETUNREACH.

In both cases the call is never cleared towards the peer.

Worse, another thread may be in x25_sendmsg() or x25_output() at that
moment, allocating with the socket lock dropped. A sendto() to the
destination address can be in x25_sendmsg() even before CALL ACCEPTED,
as it skips the check for TCP_ESTABLISHED before the allocation. The
signal path sets neither sk_err nor SEND_SHUTDOWN, so a sender that
waits for memory goes on once it gets it. With the socket locked again,
it dereferences the NULL x25->neighbour: x25_sendmsg() when it builds
the packet header, x25_output() for every fragment but the last.
Commit 0d1ae3bc2881 ("net/x25: re-check x25->neighbour after
re-acquiring the socket lock") in net-next adds the missing checks;
with it, send() fails with -ENOTCONN instead.

The neighbour reference has been dropped on a signal since the
beginning. Commit 95d6ebd53c79 ("net/x25: fix use-after-free in
x25_device_event()") then cleared the pointer, and commit ee74d0bd4325
("net/x25: reset state in x25_connect()") reset the state as well, which
turned the stale pointer into a lost call. Commit e21dba7a4df4
("net/x25: fix nonblocking connect") already stopped resetting the call
after a nonblocking connect(), and x25_connect() handles a call in
progress when it is called again: it returns 0 once the call is
established, -EALREADY while it is pending and -ECONNREFUSED if it has
failed.

Do the same when a signal interrupts a blocking connect(): leave the
call in progress and return -ERESTARTSYS. x25_disconnect() then releases
the neighbour when the call ends, as it does after a nonblocking
connect(). If the signal handler lets connect() restart, the restarted
call takes the same paths as a second connect(), as before.

The netdev AI review of the x25_kill_by_neigh() fix pointed out the
second case [1]; the first one was found by code inspection from there.
The netdev AI review of an earlier version of this patch pointed out the
NULL pointer dereference [2]. Both cases and the dereference after CALL
ACCEPTED were reproduced in QEMU on net, without modifying the kernel,
with two lapbether devices on a veth pair and a listener that only
answers on SIOCX25SENDCALLACCPT. The caller is interrupted by a signal
before the answer, or while CALL ACCEPTED waits in the backlog of the
socket, which a second thread owns in SIOCX25GFACILITIES, stalled on a
userfaultfd page. Without this patch, connect() then returns -EALREADY
or 0, and send() fails with -ENETUNREACH. For the dereference, the
caller has the smallest send buffer, and a sender queues for the socket
lock before the interrupted connect() does. That sender waits for memory
in x25_output() for its first fragment while connect() takes its signal
path; in a second test, another sender waits in x25_sendmsg() behind it.
KASAN then reports a NULL pointer dereference in x25_output() or in
x25_sendmsg(), respectively. The sendto() case before CALL ACCEPTED was
not reproduced. With this patch, the call stays up and carries data in
all cases, connect() returns 0 when it is called again, and neither
KASAN nor lockdep report anything.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261207-x25-kill-by-neigh-v4-1-88eea241a0cb@dev.tdt.de/ [1]
Link: https://lore.kernel.org/all/179745989273.3136.3617389040108873411@kernel.org/ [2]
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
This fix and its test were prepared with the help of an AI assistant
(Claude, Anthropic).
---
Changes in v2:
- Commit message only, the code is unchanged. v1 described a sender
  that waits for memory as it behaves with commit 0d1ae3bc2881, which
  is only in net-next. On net, it dereferences the NULL
  x25->neighbour; that is reproduced now, and the tests in the commit
  message ran on net (netdev AI review of v1).
- Link to v1: https://lore.kernel.org/r/20261214-x25-connect-signal-v1-1-60899c6e9117@dev.tdt.de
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

