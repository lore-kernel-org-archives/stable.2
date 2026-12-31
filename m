Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737098;
	b=lvLe1t6cuheyvTeJGookiaEbPtim28R99RFolwOnsg5wlsG1P5VKobEkoGbkmV8N6VHk
	 ioIQu/wmMyAyzRXdNZYoYkIaCC7NmNHrZ5zr27fnJ7fMkY2bxLaORs2x8EjWn4HeW9XdO
	 JVj17djFr64sTolSW4yYrlBaCD5YC+8xqVs5YsRuvdp8ViNI1yzmjfBvH2HF8ayes16fn
	 HjvLzTE5sIVzF2pYqbLCXAnOwURSKbbbG9tlymzRq719DBjLvaQxT9DRacs/fQWs0RIys
	 mwTBR3LEZ8sApWC2wJZjlS+mjjcduKEMsH/0q9vSriKEfopSMUnFHNCUd6kuuXVBO1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737098;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=3yDcbQozOoiOYIGApZfCq5Rk/veosxg1sK+0KnRLYTs=;
	b=yasGIov/md7aY7PHpdizPr7Un8/w07Op5pTLqN1qTc92W+pFIflYGHPKGQe2txa30gMM
	 uGH9c8Wq2he5IJRKWnpBC/CJ9RU8TjUl1zluXZBLK36XSYxj/GoPhf+3MdWyOopy2t4tg
	 G2NkjdtiZlzxkVDuUFIZwHUfWWa3mwpwVnYnIw0K8ZZuAEqEWwNkIjbFnd4ouxNBDbRfR
	 o8S4r/uGj7b2NTsw4EkynADGFULDzP+V/SdhzcMAxli6T672jPTiGahB9ROKIAxMztOxx
	 avCkgnYlVqNDVFhA/O9dJxfUvkDk9kVpGysvAEOGXhD1/Hzlq5Gz1U2sD6SdPHWDeEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkL+plpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891C2606A683;
	Thu, 31 Dec 2026 17:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkL+plpU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737098;
	b=ywjwnx+VcErXh68t0nuOFIXGyYQ0abXbu6v+gsALHXq2OPyENS1kFpWt/LU53dLgxPE2
	 0V9AhQ/bWh078Qp975FuToq5lvW0sNDa0tJBsmWRUJZUKxqLgkYGSjCsXNOqfXSxFgmmV
	 Xvdhc/e4+J3Qy/sgK+VuKt1cPRxy5nutA1LApdArzAQdT+LRFbSeT2xjeIVu6MjG8zI7j
	 qlxqf34wm/SIxXIj9OI3feN6AH4TnHWBiBlUAiqrPpkXd4Jy0TyaX/DS92STZ75ok967o
	 2GvJVsTyFK6c52XBRfa1Cu8w7X8sIon9MANXHxw1KLpTnBhUaJYBHgjJsviFPoJxsAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737098;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3yDcbQozOoiOYIGApZfCq5Rk/veosxg1sK+0KnRLYTs=;
	b=e7O95YO1454Veo53m7h9rJ8skdAsTPhetopIPKfyjPmfSNW38TiLMMEGBOF+fQCzOTLM
	 Vol+PbOyIzZy9gxoLdk20CVPv3NHBzLbhev2VWqHXS44tD1ENX847Kc2FtHGiDIJedNLW
	 ct0CUje5EeaJxTnRnST/eITTGg07vi54ZcXqz9GSajvL4vC+t0dyyAS9g2NdoWJ1YuOIy
	 tP68TtSYr4TuQCoDrWEx1QbCv1iTkdcmz92ns/ku2c1EVju+VHiHrlmRLn5pieT/tr/i2
	 Re1N56msKBoIkQZDIXqds1Xyzz+EIKXYKLJOnHRU6qwf1R+CCgmsPt1W/JNCfc4G7iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 95D221F000C4;
	Thu, 31 Dec 2026 17:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737098;
	bh=3yDcbQozOoiOYIGApZfCq5Rk/veosxg1sK+0KnRLYTs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JkL+plpUSWzeTzYFLYAOnJ90EUJFxwqSqTzAulNoibb7mriPK3Lp+tT4QJYb4EwxX
	 ml2PZipD1Ewx0uADuU3ARrapZW5bkSbRjL/z9HYdqE8/zTgumfaWFk0kn3l4yjbPGJ
	 xSb3zNBXf4RUhvcA71sO3maJYmkyDAdO2R12ppsRRyltYQWAkOb+balgvlRVuwBIdq
	 HZE4CUmygSqm815cehChs9B8ESrZqvlqH9GkifWD4JjMbWY+Acr6DTeMpE4i4pS7yS
	 LufpocmTB3miTp117oxNVmw2LELdM5mZUX4w7PkE+LJFOkNjoODp0rC1styuHZ6SPN
	 8/s64y9J6ppFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11AF854E04;
	Thu, 31 Dec 2026 17:11:37 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v9 00/16] ntfs: compressed write fixes
Date: Thu, 31 Dec 2026 18:11:32 +0100
Message-Id: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43RzW6EIBQF4FeZsC4tl39m1fdougC8VpuMTsSaa
 Sa+e8HZWFsTlxcuX84Jd5JwaDGR8+lOBpza1PZdHtzTicTGdx9I2yrPhDOuATjQIGk31onG/nI
 dMCVatzfKUddgjJCMG5Kf5pt8vLBv7485fYVPjGOxykbwCWkYfBebclTIl8Xt8DaWhaZNYz98L
 8EmKNAjAwf2f4YJKKMoTdTBMe9E9Xod+rHvni9ISoaJr5GdIhPPiLLeacuk8t5sEXEEERkJgXm
 htPca+RaRa0TtILLUAW+tq5gBBVtErZC9f5lUqQOmqp1RRkLcInqN8B1EZ0QIx1BZKWxlt4g5g
 piM1EqwXMYpiH9+xx5BbKlTWbBaOSbgV5J5nn8Ak0iacc4CAAA=
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4689;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Pd/jAdqxAp+bxgfQn8GOWsvlbFKL9IlmC4kKPF1Fn0k=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznqM1DnJxx1/urLPbm1gZHWUTt2yS/jeuM0H+mwU7z
 s9t3aHbUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlE5jP8T01Jk6roZJrgWm2R
 6Xy1cWVds70Gz8n6Y8+SjPb1VNzSYvgrv9D1Cpea1g3ue0zFKjefPOi5cGuClPf6E2vv+7DfTVd
 jAQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Writing to a compressed file on a volume whose free space is fragmented
overwrites other files, directory index blocks and MFT records.
ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
still writes the whole compression block there. Patch 3 fixes that, and
the other patches fix bugs found while testing it.

The reproducers are in https://github.com/xerrni/linux-ntfs
(tests/*compressed_*.sh and tests/ntfs_punch_hole_errors.sh). One
of them, ntfs_compressed_reread, needs patch 1 of Baolin Liu's large
folio series [2]. That patch applies on top of this series as it is.
Please take it together with this series, which lets some writes succeed
that fail today and that depend on correct reads. The series applies
to ntfs-next ac9b790b8ed.

Patch 10 of v6 is gone. Richard Varone's fix for the same bug
is in ntfs-next now [1].

This series conflicts with the delalloc series
in ntfs_non_resident_attr_punch_hole(). That one also replaces
ntfs_available_clusters_count(), which patch 4 calls, and uses
ntfs_rl_punch_hole(), which patch 9 renames. I will rebase whichever
lands second. It also conflicts with [2] in compress.c and file.c.

[1] https://lore.kernel.org/all/20261222114623.154272-1-rich.varone271@gmail.com/
[2] https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/

---
Changes in v9:
- Patch 1 (was 8): move it to the front. Patch 6 fixes the read error
  that stops most writes to such a file, so it must come later.
  The message now says what goes wrong.
- Patch 9: no error message when memory runs out. Patch 13: Cc stable.
- Patch 14: do not write the block again that the previous write ended
  in, and look up mapped clusters under the shared lock. In v8, writes
  with gaps between them took 1.7 times as long as without the series.
  Also zero cached pages past the end of the file, so that old data
  in the last block cannot become file data.
- Patch 16: use the check for resident-only attributes that is there
  already, and cover all of them (was: $INDEX_ROOT only).
- Link to v8: https://patch.msgid.link/20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me

Changes in v8:
- Patch 9: do not copy the runlist. Hyunchul had asked for that in v1,
  and v7 undid it, sorry. Also check that the range is in the runlist.
- New patch 11: refuse a store through a mapping that is older than
  the compressed flag.
- Patch 12 (was 11): write the data of a small file to disk when
  it leaves the MFT record, so that a failed write cannot lose it.
- Patch 14 (was 13): leave a gap without clusters alone.
- Patch 15 (was 14): correct the Fixes tag.
- New patch 16: $INDEX_ROOT stays resident on a crafted volume.
- Link to v7: https://patch.msgid.link/20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me

To: Namjae Jeon <linkinjeon@kernel.org>
To: Hyunchul Lee <hyc.lee@gmail.com>
To: Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev

---
Ernest Borowski (16):
      ntfs: do not compress a file that has clusters allocated
      ntfs: do not consume delalloc reservations for compressed writes
      ntfs: allocate and write a compression block run by run
      ntfs: reserve the clusters of a compression block before allocating
      ntfs: allow index root resizes in compressed directories
      ntfs: read pages past the initialized size of a compressed file as zeroes
      ntfs: fix compressed writes past 2 GiB
      ntfs: hold mrec_lock while a compressed write updates the mapping pairs
      ntfs: keep the old compression block until the new one is in place
      ntfs: restore the runlist when a hole punch cannot be written
      ntfs: refuse a store through a mapping of a compressed file
      ntfs: do not write uninitialized pages after a short copy
      ntfs: return a short count when a compressed write fails midway
      ntfs: zero what a compressed write leaves before it
      ntfs: do not give a small compressed file 4 GiB of allocated size
      ntfs: keep attributes resident that must be, whatever $AttrDef says

 fs/ntfs/attrib.c   | 159 +++++++++++++++------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 398 ++++++++++++++++++++++++++++++++++++++++-------------
 fs/ntfs/ea.c       |   9 ++
 fs/ntfs/file.c     |  27 +++-
 fs/ntfs/inode.c    |   1 +
 fs/ntfs/inode.h    |   3 +
 fs/ntfs/runlist.c  |   4 +-
 fs/ntfs/runlist.h  |   2 +-
 9 files changed, 460 insertions(+), 145 deletions(-)
---
base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


