Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796689613;
	b=tN6ysI3lE7fkE+Go/T2Qb/IHMMtNH9Gk5g/ih5GgSXQfY8L/gIv7yqXOd2BjxZmEL9Ge
	 NTBDNHs1MUMJGyAj4GEX02CZjs3e2RaOGZNLyideHGARxwRX/d0TmsGjpW2Hg+O3/eixs
	 Z9ZF+3SBlKp+8ZA5R/3PKFyXmBNOUvDh6kH+B9dykfAI8d1Uv1VzhMsQhmUeP3Zwu8HEq
	 C+APyj0m9D1BmavWApnwjFRGQQjXHeFT9EZE3oVMepdiwtkax3vv2ofO+XLg6YCmcp+DG
	 DFjgR069DGMunb8+KyK3Q/7kOVD8Jlcc1UxRmBX0KIxTxrV948Gx7cqsCmZc4mxtkJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=f7/cWT9cyqLQN4j4lrFDc6w475qtzogrIrrwReyPuXs=;
	b=a1Sf6i6AZPHG0ABzrxW54vQBdTyfv8d344BL2mvSVOiFIT8k+VnluPhaM9nh3ftNArVU
	 DJbhZADmRmBiMAo4xHMx655X4LIxTDCBaa3AZQjdLrZIzBQGp9EngbickOeXPTrRtHDcG
	 qf2wEK77EGmUPG2iOy5/7EOhIbKPCuCuT+lmCwKQmmLyQIdALLdWQhUWrg8Mivp1yIdzY
	 OG+wuhpZi3emQS5jZOEeVTpz2EqNpobE3JjLXNtwsr60bIEjaacwgL4O9yjteRj8Ef1/3
	 rknJooKBbjG2xZTksIsMMHcwxmf5xpzfdVcil/XZF7y0kZpRusMnu8MvIZt51hYlsog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5FX1RaV;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8DA606A32D;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5FX1RaV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796689612;
	b=BmTOdBihtPUrnyHsxJq3TjEEuC504ZMf9vGTqFZ6YtuWb6bYRrrCwzcVmKYQa8mb/dQu
	 vo4qQZ3Ic7knAc4L6/T4qUfN5sOSA9eVTjGccgrhlQxDp5mx9PPIh8HV/+t99i3Sce//e
	 XmYWsxteNEs8TU0b6KlkWISCwy2YkDDrh7IUBoz4sxric+p4VHuSPFd02b1TEBdRX1STU
	 yCY3RkPJpJoKqgmydXTgI0DDOFXKI9aMZzRH4S+pbdCdzPVd7SsS8T4JJj9FYXFFwQsJj
	 SbftptnyoiwqR0nvSashF3QONtb3OzaJ4rywOMcNeTe4MhtrZGNkzQ6UaEFHck9sc4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=f7/cWT9cyqLQN4j4lrFDc6w475qtzogrIrrwReyPuXs=;
	b=yIc60EvB6R0XmCubJpuiP3sgcE3UIT0nGwWwQNbJA0Y65ZCHaBKh96LSlqCEHWJKKYu8
	 yUvKbXo7FcUBzmpvQT4Gt1R3y1z7YKjZjrVtIXFoLtBiSCrMIS+1rLI4xhgQPwqK/fxXm
	 TJ0rpdmDuu1y1NlWWmFx6NlDlwoB8uew6i6F48LqcvU4H3VRjEaJJ4k3+bpV7jwqfhdGb
	 +IcNuupAuAL8bfu1/oIAoi9BtnBPzxDdjLaHuECkKoJ67Tyd1rTwcOAbFocnF33ybysVm
	 7HNfKn9yG7J0D06YeT4krMMJkUKFK7thaNagf/VGOLZvFViOWzopICWEnKMloaRkTHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 471B21F00936;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689612;
	bh=f7/cWT9cyqLQN4j4lrFDc6w475qtzogrIrrwReyPuXs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N5FX1RaVUACsvRTyt7XhlTxoGmIaar2eAz6LMHYiR+msnqBRndIKsgwYGQUTk9IxK
	 UQ0VL2B9jSPcAw0OI29puBOt8pb1z0cRxtnYigicFIqUVEs/lUqIQpRcOiN1/6xbds
	 SnGLUOmLV7HRFfjDflQKGTvutxCQjHUeTVNcAE0bmsnxUKn7irIkMHQL2zVEJn31oj
	 jTbT013ZgVfRdGYr9AVk7WunLuCg8NBi1/ZkaP6meXf5LMz7yNOK6GSEa80dK7CETU
	 N/qdNrS8Ze4lSH4WytQyrpk2bZff3ie07LLkdJU9LMp9uw7CCz+KVN3GoXFJ3yeh3K
	 BHhnj9/nOZ6bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C995B50FC8;
	Tue,  8 Dec 2026 00:26:51 +0000 (UTC)
From: Bernd Schubert via B4 Relay <devnull+bernd.bsbernd.com@kernel.org>
Date: Tue, 08 Dec 2026 01:26:32 +0100
Subject: [PATCH 1/9] fuse: ignore max_background updates on an aborted
 connection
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
Message-Id: <20261208-fuse-fixes-for-7-5-v1-1-eb4f38af7c76@bsbernd.com>
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
To: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <mszeredi@redhat.com>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
 Bernd Schubert <bernd@bsbernd.com>, Lee Seong Hyeon <ihopenre@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2303; i=bernd@bsbernd.com;
 h=from:subject:message-id;
 bh=oumduAGgE4njGDFbGqzgtYDHhau0Sz8Ic75xjegpBCA=;
 b=kA0DAAgWMvNp7peNQvwByyZiAGsXTsegdbyvjSfqF7z5W+qCs5DWiLuzNtShjhO2hJLoSVdf2
 oh1BAAWCAAdFiEEihi8PZT+Dh0m9a/XMvNp7peNQvwFAmsXTscACgkQMvNp7peNQvxPPQD/bPlE
 GmTJXWbV5F30uPMLKmk7+FstmlowOf8WO+shIh4A/03ZvZ4S2ECplNyFal/nb47toP3aaQbeu55
 0ZczknjoK
X-Developer-Key: i=bernd@bsbernd.com; a=openpgp;
 fpr=8A18BC3D94FE0E1D26F5AFD732F369EE978D42FC
X-Endpoint-Received: by B4 Relay for bernd@bsbernd.com/default with
 auth_id=772
X-Original-From: Bernd Schubert <bernd@bsbernd.com>
Reply-To: bernd@bsbernd.com

From: Lee Seong Hyeon <ihopenre@gmail.com>

fuse_chan_abort() raises fch->max_background to UINT_MAX under bg_lock so
that every queued background request gets flushed and ended. With
fuse-over-io-uring the per-queue background lists are flushed later, from
fuse_uring_abort_end_requests(), after bg_lock has been dropped.

A write to the fusectl max_background file in between lowers the limit
again. fuse_uring_flush_bg() then stops early, and the requests that stay
on queue->fuse_req_bg_queue are never ended:

  WARNING: fs/fuse/dev_uring.c:208 at fuse_uring_abort_end_requests+0x32d/0x450
   fuse_chan_abort+0x9d7/0xdc0
   fuse_conn_abort_write+0x11e/0x180
   vfs_write+0x1d3/0xd10

They keep fch->num_waiting above zero, so unmount blocks forever in
fuse_chan_wait_aborted() with s_umount held, and sync() blocks behind it:

  task:init state:D
   fuse_chan_wait_aborted+0x1f6/0x3a0
   fuse_conn_destroy+0xbc/0x250
   fuse_kill_sb_anon+0x1e8/0x320
   deactivate_locked_super+0x9f/0x120
   cleanup_mnt+0x9a/0x130

  task:init state:D
   super_lock+0x1d4/0x270
   __iterate_supers+0x2c9/0x370
   ksys_sync+0x82/0xf0

The abort clears fch->connected under bg_lock before it lifts the limit.
Check it in fuse_chan_max_background_set() and leave the limit alone once
the connection is gone.

Fixes: 857b0263f30e ("fuse: Allow to queue bg requests through io-uring")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
Reviewed-by: Bernd Schubert <bernd@bsbernd.com>
---
 fs/fuse/dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729cba..f12945782e4f 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -411,6 +411,15 @@ unsigned int fuse_chan_max_background(struct fuse_chan *fch)
 void fuse_chan_max_background_set(struct fuse_chan *fch, unsigned int val)
 {
 	spin_lock(&fch->bg_lock);
+	/*
+	 * fuse_chan_abort() lifted the limit so that all background requests
+	 * get flushed and ended.  Do not put it back: the io-uring queues are
+	 * flushed outside of the lock that covered that update.
+	 */
+	if (!fch->connected) {
+		spin_unlock(&fch->bg_lock);
+		return;
+	}
 	fch->max_background = val;
 	fch->blocked = fch->num_background >= fch->max_background;
 	if (!fch->blocked)

-- 
2.55.0


