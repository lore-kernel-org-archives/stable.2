Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798525568;
	b=frmVGLZi8QGj3yQBtTpKDEH3TJt/g5F3XqZronxqWtYEAWKWWAdd0yuZofsfCWzyoQLP
	 jh7sau4wtpGjN07Ln2KRGSEso0Ln1C4giLpeB9iNdpv6eUBol0cmEr6p1VasGEIhACWK3
	 G4OO5czk8g190QVjjsW/fmoUd43tU+tkNt3zLWDXGZoTDrDcyrkXjrI5dRDICGUI1JMZ7
	 q9xj5a1vhtxP/L9FfFPmFh35iV1vQs5h67dpBFuynKOrjtRC9AZfJT77BKzxCgI3T8AKT
	 dVH62gmU95YOFfgV6n57yG20fO01BVHq0RctnmvRcbdlt7NCCab2lolOzpNmDflsMlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525568;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yoqinItCQ7Eu1ri3repCEGNboSYRNPm7rj572kUmcPY=;
	b=ieVD3ctm30wl6Q7a/XCpZdJ3ZHxAJiNg7F4zBVQ6G2Y+0yKucXLOVbwfH9497drviMNj
	 vQA6DRvPqzB4kjs+H2x0q9UvffyxY05rUcxNwXxyzT48u5/EeF9jeK0Bvjni5fq3aWyOf
	 kDx+imUrxEYl74kwWiSPYX7EVmnzNOoX+RF/ZkhXfHcpjlHSgqiEalQfwp6kcCJHgwmcK
	 o1qyyTuSo+YfcQHWzHwaRVl1O6mJ/hHK9s6iFAsRaXR/U88a5J5EZbaadpj2OYRqQsSlW
	 O1FxdHfSlLDeYJM/GfVdMFN1IHBSC6cEszl3rAqIIoh+8Xi+J0XwdLEC6RPAZjJ6Wgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nd1gG2Xo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369F0606A683;
	Tue, 29 Dec 2026 06:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nd1gG2Xo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798525568;
	b=ri7jiwnlLlxtQVI+g4TwPOCnH4HTHM5eqVO5c+1+PsfMv5A0aZmVzDYpKlY6KDcUPdCI
	 2R5n5diZNyXmMrZ6Hw/jUblbGEN9bnJ/o4JO3aDSW8+s5G3K0dLcB05RCeHUM/gS07Olk
	 Wwx0agviHsYixSEeT0vGB3NJXKyDzKQQUOlgYa9ifuuwPs3N691rFH15RfymtvueOtPdw
	 ZQ7KLfSi30MqeMIZWuopLVb0BEOfjkWKodW5rhsaar+ke6D9Xcrzc17K/VaRhPRwoqgmV
	 59ubYNzQzNBrYTnE3StcqxMzATlBgrsMHq0yvD0d+8mTPlQf9PkhXKFDzCPoj3hcgow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798525568;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yoqinItCQ7Eu1ri3repCEGNboSYRNPm7rj572kUmcPY=;
	b=H0cmJpXYhrbop6GBgU659ZrlX9Cqh13WIFbBR9GLPCiuk6hZKQY7MH6xFkuowD/Jq3V0
	 HgKyyvv9JsopjGJmMCteFgxWgaDNxWxOkHVa1y1plQYFY9KC3VocP2uB/e+H0mx91ZCTB
	 hVV33589J8F5QdK372CwMQi4bff1Je0iaFbEmq1GHdJelWY/2CiJmuZJGFZKUIUjxuJ1S
	 Kj32McvgzKQ84R8sexXrQRr9v7jZQUCC1ST6fI4Lz1G8leyf+6fNnndxd+Pxj9nn+Dua9
	 y5fFCOBSNWjtioAA2TV167zVzq/0tJB9txVcSWDNtRGqhif/5+I8bjB9CCfv2B/3QFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 617701F000DB;
	Tue, 29 Dec 2026 06:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798525567;
	bh=yoqinItCQ7Eu1ri3repCEGNboSYRNPm7rj572kUmcPY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nd1gG2XoHSV1PBbm7uW1ADzP2HYFZqcbgw4RZbdbkQgbFeVvUNk0ZUvOI4ieywvXE
	 XMkVA7E0dSM0npkI7eULizQREh7LwFm44q9i+NbuSa44JAb0ccKmigOiodV3NTkk1A
	 gpKxZEn/1d7dfd6HCRMjB2k6ztXC7AlJUqV2KHx8xJxkZeU6h1igZNORCO6SvB2sPq
	 IZ6H8BKIxpRVAzxk01ABHtf6vZfmd97yl6Dkrs5Rm9tYv3/XXGAWgXvQ2fN1ugeRqb
	 +/OgKpT1Tspj5c9QeJBosBP3lZRnnFZ7LTVZ4vvLqwK1pYOa/I5oa8ifFKI/TT5zdO
	 U3hedXNqrgmKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9CB758570;
	Tue, 29 Dec 2026 06:26:06 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Date: Mon, 28 Dec 2026 23:25:52 -0700
Subject: [PATCH 1/2] io_uring/net: don't retry MSG_WAITALL receives with
 MSG_PEEK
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
Message-Id: <20261228-iouring-waitall-v1-1-102f3c6ab40c@dz.ax>
References: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
In-Reply-To: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, David Zhuang <i@dz.ax>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798525566; l=2213;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=zfBYyvOjjhR5ga0TPhjEXaTmj+uTmJk9MRl9e+KnpBA=;
 b=1fKpg3shy9h2KcoqE02p1A6MZmhqE/7A75whrdbWLoo+eyWM2Rn0oWZ7IKhb+0MPZ563BHq/n
 xlVJzS1dbMCCbo59WR62+7qsJnDX9VWRoJXraGuVGQpwvUcoroxwBh9
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax
Content-Transfer-Encoding: 7bit

From: David Zhuang <i@dz.ax>

If a MSG_WAITALL receive on a stream socket comes up short, io_recv() and
io_recvmsg() retry it to get the rest. With MSG_PEEK the data is still
queued, so the retry copies the same bytes again, right after the first
copy. The request then completes with data that was never sent.

With "AAAA" queued, "BBBB" sent 50 ms later and an 8 byte buffer:

  recv(2), TCP          8  AAAABBBB
  recv(2), AF_UNIX      4  AAAA
  IORING_OP_RECV        8  AAAAAAAA  (both)

If MSG_TRUNC is set as well, TCP copies nothing and doesn't advance the
iterator, so the retries keep adding up. An 8 byte receive returned 520.

Don't retry if MSG_PEEK is set. The request now returns what was queued,
and fails its links like any other short MSG_WAITALL receive. recv(2)
does the same on AF_UNIX, but on TCP it waits for the full length.

The exception is a socket with SO_PEEK_OFF set. There each peek continues
where the last one ended, so the retry works and is kept.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
---
 io_uring/net.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 5753d2727..f3a72b635 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -163,11 +163,16 @@ static bool io_net_retry(struct socket *sock, int flags)
  * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
  * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
  * the retry, so leave it as it was.
+ *
+ * A peek leaves the data queued. Unless SO_PEEK_OFF is set and moves the next
+ * peek forward, a retry would return the same data again.
  */
 static bool io_net_recv_retry(struct socket *sock, int flags)
 {
 	if (!(flags & MSG_WAITALL))
 		return false;
+	if ((flags & MSG_PEEK) && READ_ONCE(sock->sk->sk_peek_off) < 0)
+		return false;
 	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
 }
 

-- 
2.47.3


