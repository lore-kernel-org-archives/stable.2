Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798613308;
	b=ZwlJ13E4rdyTGfzwZUI9YZr4bZyAw5brtHad2R6TkPixcKwoFWOKF+Y6SybIjy1iNtS9
	 Aa2syWAc+kWcnA5OkHxKZf6p4Vgm/af2n//HjcMW/eAK8DYSB5hGHbMEIXrLtS0+lZ17R
	 1zxr8IqWr4I+TbhiE3ZVXE6hnR4cnLwR2cj71Lu4PsBR+ZeRSjBWqRfDNEbwxzNdqeb8n
	 sdFxVD27024jJO6dDOsiet7X/5TSsJKAQsl0/XG1+yIGru8tTyrpMbXwje63WRgRhv+C9
	 e/GrBbo0GheJhOlzWmBlqL8o4XS45xKK4Qioki42ixUu6igE9hp5Xak/L+5ediIG40A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613308;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2Vax8iUtFUAkU0XqFrsyq596RV/YfJcl9kpxbrho0v0=;
	b=Hvm39cl4C1deR+YQcoyBg4W9L+IR0jFikjZzHBMHqehvXqYwt9D0B79yC7Q5u9KHnlHQ
	 NeFuVuV67R+9QDmAgVGZYvwvWpUwyJfX4EZxeGlCKHLjJTqvFThlxe6D0PM4B4OVxdVIZ
	 Pqu2XsrPxSjms0l4gOZeE2BUNI7/+pFd7W2iMh9EM4Hj99BoQ6Dv8HEu5w1UzqjHWUJbT
	 UTyyTyg9fKtUYv6CqWkEyW1d51yv1pP3RcWwxxvFRMmvnxi7X7POgjqUrqRM0aR33b75Z
	 RnIHe24rcF/wmj0Dkd1YlLbvDhUQal4NQk9MQ7Q5VC9ZNKg4SoyrtuaZkdS+sW4dapg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQuzzF0v;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0B2606A31F;
	Wed, 30 Dec 2026 06:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQuzzF0v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798613307;
	b=Ojy7DJpjeSFpqB+3WQTCB5EXwcbjoZZiHd7M2Z+nGp7j4KTn0B2fFd0bJGEwU6aK2/Gz
	 8ZdQ3c+I0A21SxWEiGXOTJyUVg2ks9ADrXH1pxTqw9MxsvUOVYBBqzILSib0tTCBH+RSA
	 Kx+Rm1R8EukN4qWCvoXMVY5+McH4VDjGhzBJiSF8glYedPfBVWKSGePN/DqaV5EI8roKo
	 qPcXt+wpmyfZ4ie4FzRRpHDrwsVQ+ljjL9LX6A6hhTMcUJpccfn3P1HSVoIxzHdWenx4H
	 Yn/TZKtE/bgq4SssI3uXgkvNA8wL/ikXqXGjWLk2TArm4Mea6KZivmeYzXq+Tua0KEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798613307;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2Vax8iUtFUAkU0XqFrsyq596RV/YfJcl9kpxbrho0v0=;
	b=zLmZ/vxfP9pFz8BoLUSnoEVU//ftt+bbxaoM7+jZt0IeFN8HwmDboixM3WmaXUVW82oZ
	 HJjfd+Dw2iDIdchJN4LoXW7LEt/ZmsTCBCOXp2/MS5U8NCZHv4BfsL0bsI1L/hJAhlOQ1
	 3g+tgq75/+CVPJEQFPH4K6h5j2qx4Ji56BnQaVdcd7VNlsoQRjbh1OeSGz8c8B+6ZQqlL
	 BMw3KX6qTf5ytSYMC8Eusz/YroHgB1HWRJSpVe31lfu6tR+K1foNd3PlQpSSoX8PcrTpy
	 ZI76BukdFgfyGX4iM+wR8LsiwC2O/bGhK1xktLPjnpEFggJnT6L5pi5NggR4Qn0Mqjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D4FC1F000D9;
	Wed, 30 Dec 2026 06:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613307;
	bh=2Vax8iUtFUAkU0XqFrsyq596RV/YfJcl9kpxbrho0v0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QQuzzF0vOJ2/63Pa06jm4iSOCTGHHqFxVR5FlyIh08eiDlVx/RArIfAKfHyaFwINq
	 jIka2neeSaY45hVhKluSNqe6XwEyXGlXYDgzJdoKU7wIoNACating/oQGW3OgVYdd2
	 z1hb9XSjCI7LBvHEDadOREtVZJdwMKO3b1f7TyaMqP6GfxGAdnWpa9KDPilyfLoTRu
	 un139wA9NUoCvZYWK3yEd1eCWjqSDUbo1eLJHk0KERA9W/Y72AL+QFC/bF1yNU1Nn/
	 9dY8eQPOfZCppAG/U7n2bSl11BsIu8JJ+lXBrS02JgydjqAUehHc5HcGgElZsz6N+c
	 N/8+qIYvglmug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9EC6B58A0C;
	Wed, 30 Dec 2026 06:48:26 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Subject: [PATCH v2 0/2] io_uring/net: fix MSG_WAITALL receives with
 MSG_PEEK or MSG_TRUNC
Date: Tue, 29 Dec 2026 23:48:23 -0700
Message-Id: <20261229-iouring-waitall-v2-0-5f6509f55e4f@dz.ax>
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
X-B4-Tracking: v=1; b=H4sIADipNGsC/3WNQQ7CIBQFr9L8tRigStCV9zBdUErbbxpqgGK14
 e5CXbucZN68DbxxaDxcqw2ciehxthn4oQI9KjsYgl1m4JQLxrkkOC8O7UBeCoOaJiKp1oJepDr
 XEvLq6UyP6168Nz/2S/swOpRMMUb0YXbv/TKy4v2vR0YoYZT3tRaqPVF96z5HtUKTUvoCUBUd1
 7wAAAA=
X-Change-ID: 20261228-iouring-waitall-80cc6098a538
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org, 
 David Zhuang <i@dz.ax>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613306; l=4511;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=is1fRWeXHA/KyAVxJG2pjUmDEWNBG5BFKaFCEKi1JmI=;
 b=pbf9mo9Vpdh8lM1eE2tbg0AVB0tytwh3IpxxFrlhA2zW2c9FK2lJJLTncUVtaWGVXnvb2WP+U
 eaaFW0bVmlEDU8/hlr5KbX5nJHQ8NBGjtjX95EfvFMlKU3b62E5ePk3
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax

If a MSG_WAITALL receive on a stream socket comes up short, io_uring
retries it to get the rest. This goes wrong with two other flags:

 - MSG_PEEK: the retry peeks at the same data again and appends it. The
   request returns bytes that were never sent. (patch 1)
 - MSG_TRUNC on TCP, MPTCP and SMC: the retry asks for the full length
   again. It discards too much data and may never complete. (patch 2)

Example with an 8 byte IORING_OP_RECV on TCP. "AAAA" is queued, "BBBB" (for
MSG_PEEK) or "BBBBCC" (for MSG_TRUNC) follows 50 ms later:

               recv(2)            before                 after
  MSG_PEEK     8 AAAABBBB         8 AAAAAAAA             4 AAAA
  MSG_TRUNC    8, leaves 2 bytes  hangs, leaves 0 bytes  8, leaves 2 bytes

With patch 1 a peek can return less than recv(2) does on TCP, where
recv(2) waits for the full length. Polling can't wait for that, because
the socket is already readable. A short peek is what recv(2) returns on
AF_UNIX.

A short peek that would have been retried now fails an IOSQE_IO_LINK chain.
IORING_OP_RECVMSG with control space already skips the retry, and can
complete short with its link intact. That doesn't change.

In v2 this also applies if SO_PEEK_OFF is set, which changes cases that
returned the full length before. An inline receive could use up all its
poll retries in a loop before it blocked in io-wq. With IOSQE_ASYNC it
could collect the full length without that loop. Both can now return short
and cancel linked requests, with the offset after the bytes peeked.

I don't know of an application that uses either combination of flags.

Changes in v2:
 - Patch 1: don't retry peeks if SO_PEEK_OFF is set either. v1 kept the
   retry for them. That kept the busy loop of inline receives, and it still
   returned repeated data where the offset is set but not used: MSG_OOB on
   TCP, kTLS and sockets on a BPF sockmap ingress path.
   Dropping that exception also addresses the three Sashiko findings on v1:
   the receive paths that ignore sk_peek_off, the poll retry loop on AF_UNIX
   and the lockless read of sk_peek_off.
 - Patch 1: keep the retry for AF_ALG, which ignores MSG_PEEK. v1 broke
   this: a cipher whose input arrived in two parts returned only the first.
 - Patch 2: mention SMC in the changelog, no code change.
 - Tested kTLS, sockmap, SMC, AF_ALG and MSG_OOB as well.
v1: https://lore.kernel.org/io-uring/20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax/

Tested on x86-64 in a KVM guest, with KASAN and PROVE_LOCKING enabled, on
the base commit, with v1 and with v2:

 - The reproducers for both problems, and tests for each of the cases above,
   fail on the base or with v1 in 3 out of 3 runs, and pass with v2 in 3 out
   of 3.
 - A local test compares recvmsg(2) with IORING_OP_RECV and
   IORING_OP_RECVMSG on TCP, MPTCP, AF_UNIX, AF_VSOCK and SMC: inline,
   IOSQE_ASYNC, poll first, provided and registered buffers. MSG_WAITALL
   without the two flags still collects data across sends.
 - The recv and send tests of liburing that I ran, recv-msgall* among them,
   give the same results with and without the series.
 - No KASAN or other kernel warnings from the series. SMC can trigger a
   lockdep report in smc_listen_work(). That also happens on the base,
   without io_uring.

Not tested: other architectures and older kernels.

Not fixed here, both also happen without this series:
 - A bundle receive with MSG_PEEK returns the same data twice, with or
   without MSG_WAITALL. That is the retry in io_recv_finish(), not the one
   changed here.
 - MSG_OOB | MSG_WAITALL without MSG_PEEK on TCP, with a length above 1:
   recv(2) returns the urgent byte, but the io_uring request keeps waiting.

I can turn the reproducers into liburing tests if that is useful.

Use of tools: AI coding assistants (Claude Code among them) were used to
find the problems, including those in v1, to write the reproducers, both
patches, the changelogs and this cover letter, and to build and test the
kernels as described above.

---
David Zhuang (2):
      io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
      io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC

 io_uring/net.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261228-iouring-waitall-80cc6098a538

Best regards,
--  
David Zhuang <i@dz.ax>


