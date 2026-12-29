Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798525568;
	b=c2F/OCMbDD5flmWXwAi6YEadf6R5XYJJK2+BKKMUgMzJP0sZKI0ia/vdyj62mBhxfvaQ
	 w/bILHH8U8AefXWxDVj70qh3xUQAalPXSlWGIqQNUIi/KboqSXi56K35+2iF0KDbSVVIR
	 67yHP8iSQ5Tc7WC+gSa50TIkG1sT4QcKoPkTEJdzeUIDjp2x5AIWLJ7oRnQTBeOz43a3p
	 ArV/oNUfDnSMw/agK5tkb3tJEMLecPSaBIRhOHWiPRxmXRgcjCw1PryWVqXIl7dCMmT6j
	 Bkvju5/3xTX99RxQ7xQKFHWJSLh9/+Zfp9LwOdsPG0LvO5ieIc5c802pUE5Qj2u4XgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525568;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fFkVCZVmCYkeZ86RaYNLn0J8KCgfgXLldErgGQF/XFQ=;
	b=dKd0MpCYdVBuWkK/NWQSNrwomdNRk+VJxUa4KWjDoZOCni9jl3CtIfM49duKY3yLG8WV
	 RfLJkN7uhvYATUFfJGwhhADJmeM1oJ0qPmHQJ8EOX3Qee1oo5pqG0tXQMLMbH8sRE3pM2
	 0m66FVe1Mj/DuUTErUKRhns1ATSphbO3B7Q8j8KVaivQ6+0DZStGcDks0cSn51QRLAh3Z
	 24XsRu3woyOTmphWzgbmYsUQXVUcj4ij8iDSRutUFZC/O0p0bQYZKbTTtG6NZmh7WoLI1
	 IlR9eyWgk3FpPL/C2q8cVMN5eFm/PgTx1UTscbAsFAjel+/CWj0oG2tAnJHVEnCsMlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4Mmb618;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F217D606A31F;
	Tue, 29 Dec 2026 06:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4Mmb618
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798525567;
	b=QNcz7hFMSJOpdTXuy46DK2Q3M9GzXm62uMWhwNNoSnGIkU495mz5DMy7Qnlmrb4PbRN7
	 DQpl7+RzUn/egopK+c7ckowEv4yqICmj9IufTcLEG4HrARjtlYwAnjrRxDie90DhSrfOl
	 dkKputShPvHwDfGc3RurIVhYQAiQYn9b8zjmzZUG5dqKXUXSf3z8KL9vQ4a7BGUotMmjz
	 rWtCk7GNq/AqXkUMvEk+Evd2NWLTusBtp57XkdglBWSLCbHkzYU5nrF+Yc+tvrkHD1H/a
	 sqz+QC9LJO8NABQFVOGxb9c9z2NFZI753zPNA3KRzlEu1IDxIRPdXdjTdRDf5yvhqiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798525567;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fFkVCZVmCYkeZ86RaYNLn0J8KCgfgXLldErgGQF/XFQ=;
	b=rPq6QpxBgUhyjs5A+UsgKlCEFzzb6ZB5ZuMfx15dp+4WuCx/XPiAljjkNMUjeHtE7zsf
	 UxTV+FmFmqhsF/FKW5dJvK245yVW1N6mCH0BQhRv6vgWrn//VpA2MVIvalRd9bXzYySKn
	 lFk1et0dKgtN5eobRryJKPI2VYRw3BWdjZAZOLwU9durjjfjRpHfgekLt5dFQDSTS2WD+
	 7e8LSs7P/FT3R9GfK842eAMzMSSXSxcPGTkT2STfsul2ePytQNJpc/cANVpRYznSSPUSI
	 T2R3omtzwazFSsDThTa/rw+8jtPzAud+EsMQX3K8u+jiWI0YHuYxMWvsb2DUK6G05iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 161481F000DA;
	Tue, 29 Dec 2026 06:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798525567;
	bh=fFkVCZVmCYkeZ86RaYNLn0J8KCgfgXLldErgGQF/XFQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q4Mmb618avepM54MTMNn/YzjmaSYwohk3FLZwkI8mbdd4i0paKCwT24r8YBLJEGje
	 sHS5V1SaPuarJ8Gus7gWP4wpYoPUxCbWdBJ1J+gLQR1yqbTlXnXpBIWR2NsHNxHO3x
	 xKI+ChVMMMt5e73+epGAyrDTe/6fDyxbci1s+C94w8Um8+mculJ9x1wj42dvVXos0g
	 6XstsAwf5zItoUh59Iul3oUTE/Vhq1v5sVBj2sN77PVebgrq6npkQAFxGkykOtCfY3
	 cHy7dSpQOJSGZMjOx780yz9yVbgPo82cQvqwsDHCexGeGluQ3FWw5F+4iDL/iw1R/2
	 QUHf5ezFMrwSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E35B5857D;
	Tue, 29 Dec 2026 06:26:06 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Subject: [PATCH 0/2] io_uring/net: fix MSG_WAITALL receives with MSG_PEEK
 or MSG_TRUNC
Date: Mon, 28 Dec 2026 23:25:51 -0700
Message-Id: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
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
X-B4-Tracking: v=1; b=H4sIAG9SM2sC/yXMTQqAIBBA4avErBPMKKyrRAuzySbEQvuD6O5ZL
 b/FexcE9IQB6uQCjzsFml1EliagR+UMMuqjQXBRZkJIRvPmyRl2KFqVtUxyrUteSVXkEmK1eBz
 o/I5N+zts3YR6fTdw3w+uSWSccwAAAA==
X-Change-ID: 20261228-iouring-waitall-80cc6098a538
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, David Zhuang <i@dz.ax>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798525566; l=2920;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=1Yvc2AoNIO0E2s7wfEclUTxN8j9eeyBb3zlQ1Xft0dI=;
 b=0gFIb4QBs3zoEbZRzkood3cjRDStuP5zKui/muJ82YPs7y9AwoLE+kbDdxkjk9Em462S9BeqQ
 MGgog1kIwxvAqtfFjR79Pc36kNEvWONYweJ8IM5TfHzZlEQo6nCwgG5
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax

If a MSG_WAITALL receive on a stream socket comes up short, io_uring
retries it to get the rest. This goes wrong with two other flags:

 - MSG_PEEK: the retry peeks at the same data again and appends it. The
   request returns bytes that were never sent. (patch 1)
 - MSG_TRUNC on TCP and MPTCP: the retry asks for the full length again.
   It discards too much data and may never complete. (patch 2)

Example with an 8 byte IORING_OP_RECV on TCP. "AAAA" is queued, "BBBB" (for
MSG_PEEK) or "BBBBCC" (for MSG_TRUNC) follows 50 ms later:

               recv(2)            before                 after
  MSG_PEEK     8 AAAABBBB         8 AAAAAAAA             4 AAAA
  MSG_TRUNC    8, leaves 2 bytes  hangs, leaves 0 bytes  8, leaves 2 bytes

With patch 1 a peek can return less than recv(2) does on TCP, where
recv(2) waits for the full length. Polling can't wait for that, because
the socket is already readable. A short peek is what recv(2) returns on
AF_UNIX, and links fail as for any short MSG_WAITALL receive. If you would
rather have it wait, for example by going to io-wq, I can look into that.

I don't know of an application that uses either combination of flags.

Tested on x86-64 in a KVM guest, on the base commit with and without the
series, with KASAN and PROVE_LOCKING enabled:

 - The two reproducers fail on the base in 3 out of 3 runs and pass with
   the series in 3 out of 3.
 - A local test compares recvmsg(2) with IORING_OP_RECV and
   IORING_OP_RECVMSG on TCP, MPTCP, AF_UNIX and AF_VSOCK: inline,
   IOSQE_ASYNC, poll first, provided and registered buffers. MSG_WAITALL
   without the two flags still collects data across sends, and so do peeks
   with SO_PEEK_OFF set.
 - The recv and send tests of liburing that I ran, recv-msgall* among them,
   give the same results with and without the series.
 - No KASAN, lockdep or other kernel warnings.

Not tested: other architectures, kTLS, SMC and older kernels.

Not fixed here: a bundle receive with MSG_PEEK also returns the same data
twice, with or without MSG_WAITALL. That is the retry in io_recv_finish(),
not the one changed here. I can send a separate patch.

I can turn the reproducers into liburing tests if that is useful.

Use of tools: AI coding assistants (Claude Code among them) were used to
find the problems, to write the reproducers, both patches, the changelogs
and this cover letter, and to build and test the kernels as described above.

Signed-off-by: David Zhuang <i@dz.ax>
---
David Zhuang (2):
      io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
      io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC

 io_uring/net.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261228-iouring-waitall-80cc6098a538

Best regards,
--  
David Zhuang <i@dz.ax>


