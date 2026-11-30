Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028333;
	b=0psB5Fa5WpPsQ4HTpX/od8Ze/D1kG0rEC8dBtBzHQwMgHCU1BAKrzsA2Cait5Bk3xmlW
	 SQCjT18fyFB8hrXyIod1MBJTyQGTpndAvOMyFwIz4zfa7Nc6S0JN+Z3EEmAuLPMSQwo+l
	 wPkY0pZ4lZl8DMdwlNMdb4QcuI4elBMLa1Q1KJpjfFcPcHO6faJ5E5Yf8Hbf3awvD52hF
	 B7F7pNzST+NDhTKvcI/YON3qIJQ1GeO8UoAEOYtWTq8JaSvAwr1IX4Xc7yNPgOHda/dWq
	 PLXmY4l/07miuRVQIMsus+apzuT3MsJYXiPdbEuOpAVK7dBQfLjkNy8zcVokNW0B0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028333;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate-type:X-purgate:X-purgate-ID;
	bh=nq5VBctiNT6XvqnIG+jWt3jTCr3X5UVGNViM1IGM618=;
	b=TU7WZi6NJaoFd+o0gyEuWilDfmDUzGWqwPuqT+DdjOxwBqBg0dHX/iTzu9PNf2dTOP/s
	 JH5mt2TrUHmtbHfMQxIVZ+uP35ji0yJy+yZt1SRj4v1oyMZlGO+rGbSrTjDg6Hs4mhboC
	 vBMu0gS0qavND5uOVk98x2AnmCBnnYQmXHSC4EzG+jZJDDvwwxOz+nT7/EcTZFOYrobLA
	 qWTjLaseTzghNRkjzlJaY9GWt2km+065zX46bUxj3r9rwoKaevQU9p3XY/rQ1OjUfuQvz
	 0oXXqyYt+0ZKdS4OASm2/TgDwyEA85qL6V64dy4I3SRoiHSVmYyS6s9U5dTTX65wVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=temperror header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=F3RRekis;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5408606A33A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5408606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=F3RRekis
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=68083b2ac5=ms@dev.tdt.de>)
	id 1xXx0m-00FIMA-VB
	for stable@vger.kernel.org; Mon, 30 Nov 2026 09:45:25 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xXx0m-007ut3-Fj
	for stable@vger.kernel.org; Mon, 30 Nov 2026 09:45:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796028324;
	bh=nq5VBctiNT6XvqnIG+jWt3jTCr3X5UVGNViM1IGM618=;
	h=From:Date:Subject:To:Cc:From;
	b=F3RRekisztAp0WwNMemQ+2EZS36HZcmGlp4T0d875NbsatQezietiSfSF5Bg6SFHm
	 5zsJLaHUgd9nPnjrFdw4AIhYjdd0NtBUXXGTj0NAus5yOlJs5ijkIEOosCwiWYFxsf
	 EFbLQkqoGqu7L6IvLycHsrz4BcBn3nnY8wunTwIcplp5x4I8HiF0zAVMmqqYceW0uS
	 MCpc3cl2zV5Iat33NHQ7zIR4VSou7WewWYcrPoqs46s2ra5kaQIlPnvFuzX4MBXpYI
	 KjhCrKpovBqu9P/wgaBeb9lkWjCjmJINoyALeRNZGYXu7eNP5NhtWPOH2uqjQ/taNq
	 vUHDJGiK3Gc+Q==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id EBBEB240041
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:45:23 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id D0C53240036;
	Mon, 30 Nov 2026 09:45:23 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 74A782A88C;
	Mon, 30 Nov 2026 09:45:23 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Mon, 30 Nov 2026 09:45:07 +0100 (CET)
Subject: [PATCH net v2] net/x25: release the route on a nonblocking connect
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
Message-ID: <20261130-x25-route-leak-v2-1-dec62d76bfbc@dev.tdt.de>
X-B4-Tracking: v=1; b=H4sIAJM3DWsC/x3M0QpAMBSH8VfRuXbKxqa8ilyI/zjRaENK3t1y+
 bv4vocigiBSkz0UcEmUzSfoPKNh7v0EljGZdKGtUmXBtzYctvMAr+gXVnU1qNo6MxpQivYAJ/c
 /bMnjoO59PzlUFSBlAAAA
X-Change-ID: 20261130-x25-route-leak-174c176f5d5e
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Wentao Liang <vulab@iscas.ac.cn>,
	stable@vger.kernel.org, Martin Schiller <ms@dev.tdt.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796028323; l=2344;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=eEA8OzpwSsJt6TWuUExUh3PqRlOnRWUV9SGgYMlOMug=;
 b=8j+aDjajogC3DJe25Tq6FHJfW0uqpPlxclFXicceI8shSwYU+rKzxQy7snoKiYJGDEr8fj05P
 FQjW4MNlkINBvJNbJdKoFDT9Wlbdg8bLSzWQFNm8+xcKY5uE4UFPqIk
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate-type: clean
X-purgate: clean
X-purgate-ID: 151534::1796028324-ECF6CE18-55400248/0/0

From: Wentao Liang <vulab@iscas.ac.cn>

x25_connect() takes a reference on the route with x25_get_route() and
drops it at out_put_route.  The nonblocking path after
x25_write_internal() jumps straight to out instead, so the reference
is leaked on every nonblocking connect.

That path cannot use out_put_neigh because the neighbour is still
needed by the pending call, but the route is no longer referenced
once the neighbour has been looked up.

Jump to out_put_route so only the route reference is dropped.

The leak is easy to trigger without kernel changes: after a single
nonblocking connect() and deleting the route with SIOCDELRT, kmemleak
reports the route, which was allocated in x25_route_ioctl():

  unreferenced object 0xffff8880008cf940 (size 64):
    comm "x25test", pid 26, jiffies 4294892916
    backtrace (crc 40ba0c57):
      __kmalloc_cache_noprof+0x3c/0x69
      x25_route_ioctl+0xe8/0x1bf
      sock_ioctl+0x2d4/0x35d
      __x64_sys_ioctl+0x56a/0x77c

With this patch, kmemleak reports nothing in the same test.

Fixes: e21dba7a4df4 ("net/x25: fix nonblocking connect")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
[ms: describe how the leak shows up, drop the Assisted-by tag]
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
v2 (Martin Schiller):
- add how to trigger the leak and the kmemleak report
- drop the Assisted-by line; v1 named DeepSeek-V4.1-Flash and OpenAI
  Codex there
- v2 was prepared with the help of an AI assistant (Claude, Anthropic)
- Link to v1: https://lore.kernel.org/all/20261104022812.1484250-1-vulab@iscas.ac.cn/
---
 net/x25/af_x25.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index 802688d5ad5687850764d0b779c72f039097b3d5..ddb32d582e4f8d6900a74c3fd92dc67420944723 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -813,7 +813,7 @@ static int x25_connect(struct socket *sock, struct sockaddr_unsized *uaddr,
 	/* Now the loop */
 	rc = -EINPROGRESS;
 	if (sk->sk_state != TCP_ESTABLISHED && (flags & O_NONBLOCK))
-		goto out;
+		goto out_put_route;
 
 	rc = x25_wait_for_connection_establishment(sk);
 	if (rc)

---
base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
change-id: 20261130-x25-route-leak-174c176f5d5e

Best regards,
-- 
Martin Schiller <ms@dev.tdt.de>

