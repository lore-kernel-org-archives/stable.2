Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297159;
	b=Zhav6zsgBjHi0G1rIFJ2Qy1Wi5OBnqAxQ+M2ANeGBlPeH46I4fJiQi2Q+y1IZ0C/hwv/
	 cpgMOYrG2JkZPQFIJgNW8Mf4s/jSS6JGXgnNPtWwT4Y15R3As8dHLL7qLeHQqJcSiLtSw
	 d60a8lrsKLhK8toCmuFBDmNKGB9fgFFXoAU02kul4BsO75SBgbzrpE26lpFrhxlf5kjbf
	 QLMEBKmeGcT9kDrO6KE3TSVfee2ZDpnJunjJuulImIZzuu7gGdNwekuN8t7RblUVloYaC
	 vRqHSiVYUUsXtym+Y6bdeVDNqwaGWRcQzhZpqPh+jogUBVfdmIzOoyPL/a6pV87zAJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297159;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HcWlH8ojzKXGLPPtUtDs5fqVEphhPyR0qFn/LU7bX1Y=;
	b=yjOLMx2whSmi4JlnMYzWKxywhRKL8MBebHCTvc7fAGXMmvmJIMt2d9Zh/nunQ3FAOP75
	 UFc5vD2RiNhpefon+ABO5YWmfZyFxKiF1AjVhkqtNrVMkLXbOX6agwj1IHqn5V2dUVu4y
	 cWUzqbVR1jZwMzhBy6fytoJbt4KRJPES3la9bkhsIJ6ZLcU1gu8pwBcdONUwfBm0uflcr
	 KLOky42R+ZP0Ed85YXp6SdzW78+xMapJXLFtqx6mxgY77z6DmCt28tWXxym45APSzShOW
	 es7otMFBJK5e7ITUWyqcpHn3L5i6meej5ebgzrEXKqfnCbzLd0u1fNj2yrUl8peLt8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHgPNnqV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F136606A31D;
	Tue, 15 Dec 2026 01:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHgPNnqV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297158;
	b=X4JVzkMHQovxYYDBHPh/15r33F6LwFqFgey2fDjA4aIt3tJMHiLdnWxkCceRvSvcbi8A
	 lnbFvw2zdrNrOy3Q8rlr5bFejF3Jsggwf76S1hyv2Yp84d6NzHhJNLz0OjCuN+m4S2dhD
	 UhK3YcP6H3A/cLhE0bZy4pJuKzAfqIN5/JpP+Lb5+Iucfw0+I5rP9vn4DqJiePhZts3aG
	 UQIK+4K9Skv9L7siBYLbXtQMJmVI5xGMtFcmnc/Cob2FsuGM0Abpvn7QPKAEBzH5Uo4E7
	 6rccJv304kARPsPdR/DwQ/2AEfE2IFpztCG9rNPUhyIJ4coVlMH7FP5b7jYzM36rTrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297158;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HcWlH8ojzKXGLPPtUtDs5fqVEphhPyR0qFn/LU7bX1Y=;
	b=PXM3yCWh+HFylGfx7HMOctIWFEfAZco0JTifGOpKn6znw3D+9cL7Pg5X/cenMu9XhkJx
	 Hzrgakicy21Ms9Gy0eMneA2aqdfGBjnzeheY8gIkKbQiwyg+mRMCeHcE7nO8mPz76kfUB
	 T4vs5OSuEeo/SIeSRg0NWvCC1AH14NujWlty5z9IgZnM6TB6z9MugLIxUoJMK5Yo/XIIG
	 wPTW5Gtyv1eu1CUUDxZX+/8rwur5LJUYAOhWj8e+I8nTSM+TT7G/PgjU1+dmRCs/Mrf4E
	 SyTY6SqIv4R8UYDLvM/JBjjt0Re2zaQE7+1CbG2DdrdJKE8PENDfCp1bN9RJvkITHwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 49E7B1F00936;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297158;
	bh=HcWlH8ojzKXGLPPtUtDs5fqVEphhPyR0qFn/LU7bX1Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KHgPNnqVDvB7W6Ckabl5c+wgoRtQF8/WL7H6AbpvNwCZjyN4yX4m8cPkJjd4dVyWw
	 IJg2OY/am+zZUgCkPM3jDo1zhHgM+ObZYnbdZ7eMgk5xzZDah9S59MpuQ355FPE0IX
	 HPWtRvoF5ShwumqJod2RCPkZF03EkzeBo5FZ0LHGuR4jLHy16MMlwDXhHSyUWd+oBb
	 HZWyRNjYDQK8pF97lS+f8qQKDCE+RucTvQPiEVCx1GJhCUBHe4cFsWYzYZdwDaFWSO
	 zRqsaRvjtSR0SQQ/92pQaauXS0Al+LBAnZQlm76lAJXnua5RW0dz/WnS4AnPg0XRfi
	 nZ43RfqDTo0/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEEB653E66;
	Tue, 15 Dec 2026 01:12:37 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v4 0/8] ntfs: compressed write fixes
Date: Tue, 15 Dec 2026 02:12:34 +0100
Message-Id: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Pz24CIRAG8FcxnIvl34LbU9/D9DDgbJcmggEkN
 mbfXVgvxtikx28YfvnmSjImj5l8bK4kYfXZx9CCetsQN0P4RuoPLRPBhOZccGoVDWXK1MXjKWH
 OdPIXKlBP3BipmDCkfW0vbbyy+697zmf7g650q29YyEhtguDmPurk++oGvJS+MPtcYvpdi1Xeo
 XsHwdnrDpVTRlEZp+3IYJSHz1OKJYbtEUnvUMUj8schVTRk2MGod0wNAOYZkf9BZEOsZSAHDaB
 RPCLLstwAhX5+2XUBAAA=
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3994;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=vNaKpu6WjTrnzSXMcjUWvstAUBaI6Dw9y5cFWMhObGg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKczRu3bqxTCGX3epqtpq65fDwhhyizFzvbnZPpZAJ
 +a9eWYdpSwMYlwMsmKKLB3/b4T4hHz7tCxOqw9mDisTyBAGLk4BmEjfPYb/Za+7OXNDQnoX5Pgm
 587UZT3ud8fq3qU3UicvbZqhvNLAgOF/wX3tU+LOkl4cz3k1XVMtAh4m7Dye/kr41pwv8nHbl61
 jAwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Writing to a compressed file on a volume whose free space is fragmented
overwrites other files, directory index blocks and MFT records.
ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
still writes the whole compression block there. Patch 1 fixes that, and
the other patches fix bugs found while testing it:

  1  allocate and write a compression block run by run
  2  allow creating files in a compressed directory
  3  read pages past the initialized size as zeroes, so an extending
     write does not fail with -EIO
  4  do not take other files' delalloc reservations, which makes their
     writeback fail with -ENOSPC
  5  keep the start of a compression block in a loff_t, so a partial
     write past 2 GiB does not lose the rest of the block (new in v4)
  6  hold mrec_lock while a compressed write updates the mapping pairs,
     so that a concurrent getxattr() does not use the freed attribute
     list (new in v4)
  7  keep the old compression block until the new one is in place
  8  restore the runlist when a hole punch cannot write the mapping
     pairs, so that the range does not read as zeroes

Each patch has a reproducer in https://github.com/xerrni/linux-ntfs
(tests/ntfs_compressed_*.sh and tests/ntfs_punch_hole_errors.sh), run
with KASAN, lockdep, UBSAN and fail-nth at every allocation site,
on 512 B and 4 KiB clusters (up to 64 KiB for hole punches). All fail
on ntfs-next and pass with this series, except one dmesg check. Reading
the files back in ntfs3 hits a double unlock in ntfs3's ntfs_readdir(),
fixed by [1] in vfs.fixes. The files read back intact in ntfs, ntfs-3g
and ntfs3, and ntfsck -n is clean.

This series and the delalloc series (v10 follows this mail) merge
without conflicts, but the result does not build. Patch 8 removes
ntfs_rl_punch_hole(), which patch 8 of the delalloc series calls. I will
rebase whichever lands second.

[1] https://lore.kernel.org/all/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com/

---
Changes in v4:
- Rebased onto ntfs-next b327e561ac1e.
- Patch 1: each bio is submitted before the next one is allocated.
  v3 held one bio back for bio_chain() while it allocated the next,
  which block/bio.c forbids for bios from the same pool. The runs
  are still written in parallel, with a single wait for all of them.
- Patches 2, 3 and 4: no changes. Added Baolin Liu's tags, Reviewed-by
  on all three and Tested-by on 2 and 3.
- New patch 5: fix writes past 2 GiB. New reproducer:
  tests/ntfs_compressed_past_2g.sh.
- New patch 6: hold mrec_lock while a compressed write updates
  the mapping pairs. New reproducer:
  tests/ntfs_compressed_xattr_race.sh.
- Patch 7 (was 5): ntfs_attr_replace_clusters() runs under that
  mrec_lock and checks it with lockdep.
- Patch 8 (was 6): no changes.
- Link to v3: https://patch.msgid.link/20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me

---
Ernest Borowski (8):
      ntfs: allocate and write a compression block run by run
      ntfs: allow index root resizes in compressed directories
      ntfs: read pages past the initialized size of a compressed file as zeroes
      ntfs: do not consume delalloc reservations for compressed writes
      ntfs: fix compressed writes past 2 GiB
      ntfs: hold mrec_lock while a compressed write updates the mapping pairs
      ntfs: keep the old compression block until the new one is in place
      ntfs: restore the runlist when a hole punch cannot be written

 fs/ntfs/attrib.c   | 149 +++++++++++++++++++++++---------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 247 +++++++++++++++++++++++++++++++++++++----------------
 fs/ntfs/runlist.c  |  22 +++--
 fs/ntfs/runlist.h  |   6 +-
 5 files changed, 305 insertions(+), 121 deletions(-)
---
base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


