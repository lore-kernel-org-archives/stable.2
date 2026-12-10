Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936322;
	b=sfpLsePuY922LfCEWTG0L2LsiwaE18YuA05ZeJaxW0sT8GK6mawwJN0hTTayfliVQFmj
	 23+7mAWr7IXiW16zrqWk4PrXj5OH1JEr2ipuLhOB32PglFrhHOrq6JfiTy6xjU2+CbDsA
	 gCOkA/emCnXcvAFy3d7YuFC/M0H5syxMrT9jg4AFzxpz3PsEpbvOpv8wItd6az4XcUiO1
	 gNvr3PWXAJJ8XJa3wX5n+zZ+kqZqwAVEo/3/dtTCcfrgHP5qeTZOlGRta0WE+jkzNaI0+
	 p0m2lSSYJBe6Z6AyD+C8YeqToF3Fijo3h4v98glurdMLST10XFvRgneOMoJmCY0WUEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936322;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EC0u9sCMprDe77Fb2IQucTlfqeHRFf/jkixQ94jlSgg=;
	b=qpOQWIotg1bxKGA53D6KfIYFutR//oXPbdpCllRD+uK1X270qjZsdxSZ93nPXu/VQfGN
	 ONVm+olowZ7dsrM+ZdA/pdneY7Jyw656xnTc9+68rNB9rXKhlhwdJCYhxi7vkeXInben8
	 MerBeOrCoRd4UoaSuOwWKJG3NTEP+cUMV+4I6CS5TVlj/MnVidiZNc45tuOz9ZA8PMp3/
	 SiQSROqUS6Yt2vUrcP7v/O+Gkb7B9v/FwA4cT2RaqkzWVuuy3LSWgSzLUZ+wY7r8AsgCa
	 ggV3XAQocyNM9WxdOfcwkmjo/vdPSzp3IKWRjiW9DlPNc0DO6odsHUUs0xW6e9uYSzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCgXYLt8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370AD606A31A;
	Thu, 10 Dec 2026 20:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCgXYLt8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936322;
	b=XoDhAJ3TGM6WtUszYbCw99V7Msc4KA5rRudkp6VyrmBBP15xNP6V+2V8y1TdZcZOvRIu
	 K3mIN3UisefBZ8RjWpQL1jTN+b9gIYgPkmWVUtAFe4jBs66B4leMJm89iMyFI6TLaWnkQ
	 BchkS20gp20peHJJ/lgKVZShkPEsMpgH7wzEjqWl100pD5OtZSwhTBVbeJr3n8UfUZ6J2
	 MuObvN9A6fxk+Mg++mtzPT5cTIQParKTT/Q+MRtAeXav7NsnyNmUg4hANZIZgZvTbV1Hg
	 jGnYgC7NFPFDja4Ja9UWSe/xjfbYl5IJv7SnrjzQWUNdWgKjmb76m5lx/1sqc4QcYOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936322;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EC0u9sCMprDe77Fb2IQucTlfqeHRFf/jkixQ94jlSgg=;
	b=HpheEBvvNZpaeO71HSk4fOExCRqLgt0t+S2GxAi5kOOURG5lMj+t4wyUcTDRsokjh19G
	 ZuRrMmuA8rqHkhqVusIi/njsjb7jPiWd8Qabe/4FZym1q47cGxNOWdYHEboJehWl4Fvcv
	 5fKf9V+z3fl3KWvbPKloAHuAePEEqrfhfakmw5u/qoun0cHdah9R4VT14VSqKiciUg/P6
	 pHwjYHyVDUpGqPvpiHeZjUxraQfBPAFxjGl/lnbpyfeKxlSUSvJfcTQfx3sgKyE+EmqYU
	 pNa4qAisALhJVjJRowqEdg0dZ6cErdsQOkKN29xKyXR9EoTjRB0EHZC7fE6GHcev4BQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C3AC1F0092B;
	Thu, 10 Dec 2026 20:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936322;
	bh=EC0u9sCMprDe77Fb2IQucTlfqeHRFf/jkixQ94jlSgg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JCgXYLt8Dixs8MlY1RNE/xGyRDuKaDqUtX0sSfwYWrV8dtV+UfKzxPicI0WXRgION
	 DUZyaCjwI/9SzKTze/sfq+Xr9qOf6suZjhJSDIrXfweSPJzF1bz8Mr2zTcm/+kftl6
	 BqHYV8apBZqPbBgcKaAL+lpY/4YBgjjUDc3X0e+RlYh0WqGNHYCTF/Uh43j9U2nkiT
	 C+rWEqp+Hm3Gbf2QFtTnYJgpcAfCP4LrujBdqvFQi9Ja7fxjagp/nXfOoVxws6LliY
	 Iu30GoF9/OsBd15OaHJt4zWWHqJ4PPWRsD/s0Dfcqv276Kg10zi/WeJV0JIo/iZEPt
	 K+UDI7oKA+WtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC493522F1;
	Thu, 10 Dec 2026 20:58:40 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH 0/5] ntfs: compressed write fixes
Date: Thu, 10 Dec 2026 21:58:38 +0100
Message-Id: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMTQrCMBBGr1Jm7WAnlga8irhI4sRGMJVMKoXSu
 zupy/f9vA2ES2KBa7dB4W+SNGcFOnUQJpefjOmhDKY3I5Eh9APmGgXD/P4UFsGYVjQ8RrL2MvT
 Ggl610fjQ3u5/lsW/ONTmagvvhNEXl8PUoqY8H97Ma4V9/wF5x0rwmQAAAA==
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2287;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=T2okxp8MvA+rq+KPMAjOuhVplIYE7Nh2JKvjo0WF53U=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxpoXp1w4Y9j38WKrXfTNfaMO/Nvh8O1zyLVV9vjajYk
 HJ+m6hlRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbi58LwV6Bb+NGeIwnMx1Jm
 PPbccDAi/X350eP/xeV+rL14h1+yPojhf84Jz4tXU27W3zjZVdD8ldHOakZRqZBCyYaDH9S2ntZ
 fxQgA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Writing to a compressed file on a volume whose free space is fragmented
overwrote other files, directory index blocks and MFT records:
ntfs_write_cb() asked for one contiguous run, got a shorter one, and
still wrote the whole compression block there (patch 1). Testing
it found two more bugs: files could not be created in a compressed
directory (patch 2), and an extending write read the pages past
the initialized size out of the compressed data and failed with -EIO
(patch 3).

Patches 4 and 5 fix the accounting and the error path
of ntfs_write_cb(). Compressed writes allocated as if they consumed
a delayed allocation reservation, which dropped other files'
reservations and let their writeback fail with -ENOSPC. A failure after
the old compression block was punched lost the block.

The reproducers are in https://github.com/xerrni/linux-ntfs:
tests/ntfs_compressed_frag_write.sh, tests/ntfs_compressed_dir.sh,
tests/ntfs_compressed_stages.sh and
tests/ntfs_compressed_write_errors.sh.

They fail on ntfs-next. With this series all four pass on a kernel with
KASAN, lockdep and UBSAN, with 512-byte and 4 KiB clusters. They cover
the fragmented-volume write (kernel driver alone, and appending
to a file ntfs-3g created), operations in a compressed directory,
a buffered write that holds the free space next to a compressed write,
and allocation failures injected with fail-nth at every fault site
of a compressed overwrite. The files read back intact in ntfs, ntfs-3g
and ntfs3, and ntfsck -n reports no errors.

---
Ernest Borowski (5):
      ntfs: allocate and write a compression block run by run
      ntfs: allow index root resizes in compressed directories
      ntfs: read pages past the initialized size of a compressed file as zeroes
      ntfs: do not consume delalloc reservations for compressed writes
      ntfs: keep the old compression block until the new one is in place

 fs/ntfs/attrib.c   |  10 ++-
 fs/ntfs/compress.c | 256 ++++++++++++++++++++++++++++++++++++++++++-----------
 2 files changed, 210 insertions(+), 56 deletions(-)
---
base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


