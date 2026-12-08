Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689613;
	b=GH15vXaOPzTYa6MI9mW/EELIJViaqQtigF92Ha2uZqEeHs/TsVUoB2S6AtSmUD6+RoSh
	 xY1K0/8q0QtB9IkHm2mPhXbxY4zgxRip+oehRHBV9v2PPgY7RTr/4t5wR76jwJvWNTG7w
	 p7c5ZUm8O5z6YCg/lYjpXcHYxUDyiwaIOg3HVCFIHo5Yu2G6+XfeiCDjfsHBhzreekMsH
	 RH5sLFDTUMA5AH/PajxIeVNIIZ/3jsdELBUuXb3A6SXehQhR+iqJzxc+5fZC5McvG9nw1
	 T8FiD2WbITZd/z0ZlfnRoTOHUnyfaljWd0S0B3NnzA9x9eE9UI+PYPhsSl2tGbsLWqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689613;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=liv3F3JqeYhPwcvqvbUzC5M7Aup0PI2fm5fb9jfzNdQ=;
	b=KASnvhJl+3h6seIO7ix0TzQxKMcWqQweOznnp2DuH63oJ1sd4xqrkqFOlN5McngmTged
	 E9Cy1s7Qk4uvzSWgOkn+ZEpDUIIpyTZ02VtQkIoLirdw4EFpiZlnM1Rq0ht/f6GAZ5o+v
	 mZoGM/V28uSK+nENf5cxDn4EovLCu8C3nqWCWgdbXO7oKH+/Mt/9cceMuldP2lKZ8jcLM
	 GNbDKHGliAK7TzC4gB5uLQWI4lobK2k98Je6qkkhK4/pIe2UIP/f/aUuhGaAzg0WRdvA3
	 aa26NgW/u1ZM85KoA5uQFLgNUHSRbPJqp1KCjDpcaZ1zEYkYTrJrx88EYV4smNhcCCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv3ioBRi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8B6606A31D;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv3ioBRi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796689612;
	b=dRNsV6L1XGnG4v0wCVqpglN/w3vUvhH/ZpUZDlrNX+PYtff95XXm9LYham3qV24hpyAt
	 fNXZKd/orz5spWBjMG9R9SKr2deUZ6eZafw+gHuW7mMeThLNnc52d73Hs5txcF9n3lOVH
	 c3e/lX1RgMVZZH83Xfp/EzK4IgzaBJi+eke4+wcbJiiRAZAdhPqADCr21e3pzhlQEA0rN
	 UKIFqhWibdw4OSGm/wcr3D5tTt9g3RCi7Gc825XjqzO/XwHilSJ2fwAVa6U/OsFzNIsrN
	 Evx32lrIT2AuygR2hV+CTjeiZt9bIao7S6umFBZLPTW1wVuU2WzYPy6Yk8YreCMewGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689612;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=liv3F3JqeYhPwcvqvbUzC5M7Aup0PI2fm5fb9jfzNdQ=;
	b=3XMNH+9yuKVm6s7cfsERlqxuIjw4TwYgxDAT0/OZkIp3iUYyNQs/biPp/XskkgTLyNu3
	 YN9eFQQzaHRuI9ypfoQBP9CcJ4Z6sEoUk+WSY/zoCYxUKQ62ydiiYlLLT7rc3u/Ok0FCB
	 sBsjqt1MbyLF8M6A5WWNTDdjRWs4YVXT5tlMUa0Nrj0BVh1VTG5+f3eMx4CABvMpTvFJt
	 NDZTsHJ1jLB4oj5zYHPvZ8xgXSfKlBBxkInqrJ3VTNKtqjgGVBoz1ihZE+4hDKBp8MTlK
	 GrE7mvJfOTR9KbJSYQrhKei3CQc1KoXjxHSb+9IM7xybFEbcRDY27ALfuos9/vgBfCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A9911F0092B;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689612;
	bh=liv3F3JqeYhPwcvqvbUzC5M7Aup0PI2fm5fb9jfzNdQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mv3ioBRiCD+fwmK329PNdiysOLKQkOW9tbGwp4/oUOAGuSBFT0KLQd7kQU236ePR1
	 n48bqZmnoPwDxkqCxro0SyAWZ/Y6Sid1T+pE9iRT2GI2zf95roe4J/ki3UsMNGzj/U
	 nkqLJcbLOJEJCzp8ngWEQ4VdBn7sw73OAPYd9bsQQiaZllJSWW+vGDlcgs3JxoE/LO
	 R1h3KOUdQ0ojgv9ucf8DeSCTV/OdZ74A6fQGBqITEDx2xKv2CZEiYGOuHOCR25Wx0j
	 bGemmy6iu8NFYJFT1nhPyYxAss0hJU9RSWhxq+8m1ngGw0huupMd/+kNSJcmulyXhf
	 G/R+69b6xwQ8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 803CE4E2D8;
	Tue,  8 Dec 2026 00:26:51 +0000 (UTC)
From: Bernd Schubert via B4 Relay <devnull+bernd.bsbernd.com@kernel.org>
Subject: [PATCH 0/9] fuse: {io-uring} Fixes for 7.5
Date: Tue, 08 Dec 2026 01:26:31 +0100
Message-Id: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB2IwTajV5EuNJ2040IlY4og3
 t1olx+8/+2gHIUV2mKHyD9RmaeMqizAf/vpwyjvbLDGPitrCENSxiAbK4Y5osMHusYS+XqgQB5
 yuES+B7nrXn9rGkb26/UEx3ECrmAWBXYAAAA=
X-Change-ID: 20261208-fuse-fixes-for-7-5-79288c4b8f8c
To: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <mszeredi@redhat.com>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
 Bernd Schubert <bernd@bsbernd.com>, Lee Seong Hyeon <ihopenre@gmail.com>, 
 stable@vger.kernel.org, Justin Oberdorf <joberdorf@ddn.com>, 
 minki Jung <minki@luxferre.cc>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1774; i=bernd@bsbernd.com;
 h=from:subject:message-id;
 bh=Oe/D+QePRWQQIDtQiBgKTICDvWm8l8UyxWf9ATMcIy4=;
 b=owGbwMvMwCFm9Dnz3fRepz+Mp9WSGLLF/fZbdj1bsv11i7bAoqfbltZPn87x9Sm/WvTP+Uxps
 4OEp4Uc6ChlYRDjYJAVU2TpkthjO+Ufn6za1/XXYeawMoEMYeDiFICJXFjByLD3VUTXWWmF95mV
 c2Z5z+BuZBLvj7085cLNdwZHdzyOK0xgZGj57dK3Yu4mf/a9PUHLWBP3nBGS+BOz//1sFh7L5zH
 6LIwA
X-Developer-Key: i=bernd@bsbernd.com; a=openpgp;
 fpr=8A18BC3D94FE0E1D26F5AFD732F369EE978D42FC
X-Endpoint-Received: by B4 Relay for bernd@bsbernd.com/default with
 auth_id=772
X-Original-From: Bernd Schubert <bernd@bsbernd.com>
Reply-To: bernd@bsbernd.com

This is a collection of fixes from others and also from myself about
fuse-io-uring issues and also adds self-tests.

Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
---
Bernd Schubert (5):
      fuse-uring: run commands issued without uring_lock from task work
      selftests/fuse: test an abort while a request send is queued
      selftests/fuse: test a zero-copy commit from another ring
      fuse: {io-uring} End zero-copy requests on buffer release
      fuse-uring: reject a commit that arrives before the fetch cmd completed

Justin Oberdorf (1):
      fuse: io-uring: end the request of a pending send on abort

Lee Seong Hyeon (2):
      fuse: ignore max_background updates on an aborted connection
      fuse-uring: detach a cmd from its entry before completing it

minki Jung (1):
      fuse: reject cross-ring commits for zero-copy queues

 fs/fuse/dev.c                                      |   9 +
 fs/fuse/dev_uring.c                                | 179 ++++++++-
 fs/fuse/dev_uring_i.h                              |  17 +-
 fs/fuse/fuse_dev_i.h                               |   6 +
 .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   3 +
 .../selftests/filesystems/fuse/fuse_uring_common.c | 438 +++++++++++++++++++++
 .../selftests/filesystems/fuse/fuse_uring_common.h |  57 +++
 .../selftests/filesystems/fuse/fuse_uring_test.c   | 142 +++++++
 9 files changed, 834 insertions(+), 18 deletions(-)
---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261208-fuse-fixes-for-7-5-79288c4b8f8c

Best regards,
--  
Bernd Schubert <bernd@bsbernd.com>


