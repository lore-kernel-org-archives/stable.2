Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944362;
	b=TNQHyIT+SQb+koA0ttJj3H95QTKZeytHhVSUPunJFyi4QqpHDfsokq4XaHbu2OrefOOb
	 R6zX2c8pSuYx65esxsZt+1QQWXm5F9OYC7Yr9No2eE6Pbt5YENvedvRbM5oNYtgNtyhHZ
	 6yl695id3ALMfrus1jT+3MaGSqHtox5FprUq3VUf3nkoq6csg3yQwFNE0PRHy3q+XcOvt
	 SBHz5C4RKuwwh84gYH2hLehQoYDeTe8v62Kt0PpOzuDvSQwuu/lGvBcW9pmPeLfHT4eiw
	 eQdJTtSYITnD0aFUE7VGKB0eKrSMyT7hwKfKAvBwD9tLOnBN+VlB4BBTNkPt4GP6X0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944362;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SQgefv0KfdevIYVpRlzgfKlk5uJ5suu2s5VboFauMyw=;
	b=1GzE3M5eNybXk0aYnCOzJMerjl34ieqAmvMo0jrPt1Oh04UMJrda4jq3XMk1xvB2MBby
	 TnBZHmmKZjBxvNbhEjDa4nlQoPB2GUIt9XrFBXTO8ce270gpDbrF42mFqm1+tK9Glkmqu
	 lP0HzNOcJb92MeCebcpdFgyX9ZAsVfo4tNFOdBeqDkCxnZAahTIOzs48+IKJaGEtKQtXC
	 mpmchrvfymVnzj3sf03IEkZPeqJKBJ+dO51neCTfKJdTvb9N4r8B5oFU5FGYjTq2SNZqo
	 aa1WZyuj18xld4shWDeRwdCwcPJr7xXK99wwhvPh62bQW8w0zDgCZYcnpiMdL1LuGkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KifhGnph;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E26606A31A;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KifhGnph
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944362;
	b=xKMMu3MZfBE/Sjq69l7k+1OADx1XE7lGnnQsgRgtHTtGsDn/HBw0ZO/PZsuu4Kq6fWa5
	 HuK1cTRwrx64mrD4OrPFCLqVQTPJKMAareMXo45ct8yckUj8RcXwQ4j+55l7Q/+nGGaFB
	 KVPnTYmoFNHAEyfX3D/7pRZXD9146w8PRZdytYWYopVvqaJD/kwZKXzZnO8A4jLFF7Is4
	 Wa7tCtS2102inwtCSFgEdaT7s0fHJSP+x0jju2V1BSZvdfEpz6rdSJZnfeB52yU1A0jAO
	 0uEiREdjZLP9TLrB2SX0nLmix0mogZCnDKKUzyJ4qfy2pjyeU50Oi7PnRVrKcBAdL4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944362;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SQgefv0KfdevIYVpRlzgfKlk5uJ5suu2s5VboFauMyw=;
	b=I6qSW/ZPPWs9y9POf9I0TLbZ854Zor5lZmPVgRXyycjntBc3+3ZciHUm7qbFHF0QiU+m
	 vxoboLGph9+BpC0wGlAJEHdFyn4xBdu+r5uw9wXOhzhb3C2FZYqlOYe8jtGhdBjb8+j3x
	 ji3TgVzp0XScuxccFsG+QLaUh0CkuLUhBbeohj1p20SgmF36Tymg7ED+6iVKTSXFylAAL
	 Sh6DDvgV7waVj/BMhfjxq2PHJjHeLkZ16tu+5K87eGWo9o04bwSIncZv122cG+D72P+wm
	 rsrJCljkWr4tmS/c4jxvQx3lGMYngra4k7OcI07dqr6NBFKciyPHTySjYg2L2zMe5Fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F23FE1F000D9;
	Tue, 22 Dec 2026 12:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944362;
	bh=SQgefv0KfdevIYVpRlzgfKlk5uJ5suu2s5VboFauMyw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KifhGnphGXWaxBANnBf1GSkBRe8TVprtGx9yFCDuVkbekOaWT/PYpB2LnQCYcN+rn
	 soZmeBKuNOeJyQCo2vstnWXxkpXcWdXKwpexaXbP6JnmfRUQnbtFb+b3W/GHMrbxWW
	 y4zsLJCOYhdGwFJbh6mDr8uszYEGvvcZd6TanTAS++FgDA0cFbU7DZ5MeiSyN5BPsU
	 90IKgEqSm/+rOp/gvhd6XNN6RcdogBg7oIclaSDpDh8Ez1FZwupGAd4TIvzHi7Hngx
	 UUAVvN1o3dMzsaQA7gprjLcIV61+Ry5GhX2O+w+th6xCQWjR2iKUH+/2CLvPwYdv55
	 xD3ZmljvObrEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83CA6567C2;
	Tue, 22 Dec 2026 12:59:21 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v7 00/14] ntfs: compressed write fixes
Date: Tue, 22 Dec 2026 13:59:17 +0100
Message-Id: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43RS27DIBAG4KtErEvL+9FV71F1AXjcUCk4Aheli
 nz3grOxrFrqcobh0z+aOyqQIxT0erqjDDWWOKVW6KcTCmeXPgHHodWIEaYoZRR7gdM8FhymyzV
 DKXiMN8xAjVRrLgjTqH1tL629su8fj7p8+y8Ic7f6hHcFsM8uhXNvdfJldRPc5j5wjmWe8s8ar
 NIOPTIwSv7OUCkmGIQOylviLB/ernmap/R8AdQzVLZFDhaprCHSOKsMEdI5vUf4fxDeEO+J41I
 5p4DtEbFF5AEi+jrUGWMHoqmke0RukKO7VNnXoXoYrZZa0LBH1BZhB4hqCOeWgDSCm8FskWVZf
 gHG1YJpRAIAAA==
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3784;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=SNlcrV+pKhADMKYArjBTEGTbSumNwibmzHPLCk5Vctc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytErXdze/Oc565/rtlTtfzgOWTVl9nbOI5bXirrUt7R
 oR30O+yjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExEi5Phr8R3yV0MoYp3t7Vx
 PNu49vDPBX4KWgu5ZZXuyFy1Evbt1mRkmPHzlyvnGc83v/auSFaZnO5R5BZ5P0zz0ZppewUzzEO
 iuAE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Writing to a compressed file on a volume whose free space is fragmented
overwrites other files, directory index blocks and MFT records.
ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
still writes the whole compression block there. Patch 2 fixes that, and
the other patches fix bugs found while testing it.

The reproducers are in https://github.com/xerrni/linux-ntfs
(tests/*compressed_*.sh and tests/ntfs_punch_hole_errors.sh). Three
of them need patches of others: ntfs_compressed_reread needs
patch 1 of Baolin Liu's large folio series [3],
ntfs_compressed_short_runlist needs [2], and ntfs_compressed_frag_write
mounts ntfs3, which has a double unlock [1]. The series applies
to ntfs-next 2b1076d0909.

Patch 10 of v6 is gone. Richard Varone sent a fix for the same bug
before me [2]. His patch should go in first: without it, a compressed
write to a damaged file can still leave a run of negative length.

This series conflicts with the delalloc series
in ntfs_non_resident_attr_punch_hole(). That one also replaces
ntfs_available_clusters_count(), which patch 3 calls. I will rebase
whichever lands second.

[1] https://lore.kernel.org/all/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com/
[2] https://lore.kernel.org/all/20261222114623.154272-1-rich.varone271@gmail.com/
[3] https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/

---
Changes in v7:
- Drop patch 10 in favour of Richard Varone's [2].
- Patch 1 (was 4) and patch 3 (was 11): move the reservation fixes next
  to patch 2 (was 1), which made one of them worse.
- Patch 2: flush the vmap of the data before the bios take its pages.
- Patch 3: release the reservation under the lock.
- Patches 9 and 10 (were 7 and 8): return EIO for a damaged runlist.
- Patch 9: change a copy of the runlist, which needs no new variant
  of ntfs_rl_punch_hole().
- New patch 11: a write of a whole compression block whose source goes
  away during the copy no longer stores uninitialized pages.
- New patch 12: a write that fails midway returns what it wrote.
- New patch 13: zero the range before a write past the initialized size.
- New patch 14: no 4 GiB of allocated size for a small file.
- Link to v6: https://patch.msgid.link/20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me

---
Ernest Borowski (14):
      ntfs: do not consume delalloc reservations for compressed writes
      ntfs: allocate and write a compression block run by run
      ntfs: reserve the clusters of a compression block before allocating
      ntfs: allow index root resizes in compressed directories
      ntfs: read pages past the initialized size of a compressed file as zeroes
      ntfs: fix compressed writes past 2 GiB
      ntfs: hold mrec_lock while a compressed write updates the mapping pairs
      ntfs: do not compress a file that has clusters allocated
      ntfs: keep the old compression block until the new one is in place
      ntfs: restore the runlist when a hole punch cannot be written
      ntfs: do not write uninitialized pages after a short copy
      ntfs: return a short count when a compressed write fails midway
      ntfs: zero what a compressed write leaves before it
      ntfs: do not give a small compressed file 4 GiB of allocated size

 fs/ntfs/attrib.c   | 150 ++++++++++++++++-------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 344 ++++++++++++++++++++++++++++++++++++++++-------------
 fs/ntfs/ea.c       |   9 ++
 fs/ntfs/file.c     |  17 ++-
 5 files changed, 395 insertions(+), 127 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


