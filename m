Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957452;
	b=0GoOtfzXViBpYnHGBq/5fQMipwZADkbjnrGtSVcdpP0BmXxQnKL8staxABOku+rBbMTq
	 6mIyoQOzNCe01YVLEB/kklTlL18M9EcUAGUAQIYX/dkk3SJKhzbK/2NeEfe31ita5GHkz
	 15o4yA8+oG5du/ghZYCdgn2fHbRAiV83KM5E2nZLzvSOsvkoHrfyEsaTyIBfviVERDj+P
	 nPIcPlEyfjX9FXXO+sq2HPTs0sHQaDBk+EfNTGw2HEhH1dF/Xu5hog3tR5Yb9f6PSXZhJ
	 u/hYxL8FEzU/OB39eh5o+/sUr4t9SMznW7oLRINTywTc8W8J9ZasDw5OaBGKvwiLBuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957452;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OCDVfvO0sE/T0zcERytW02KfqiX+5k2mH/9bke0bL+g=;
	b=rbwdD5DcUt/V09BtFv+Y/1IGEks5H6M5ooTqZ1DAZqeVZJvHmcVUDNZzKOKo97MFEa4t
	 oNa05/yPOW2CAsAcr9o/5iyoCbeeCNIex/RMP5fWWj9PExVd4pMmEr0PbJjgeytuDvxfK
	 /85g2jDuiqU9KGP+2VpuPfGNlpK8i2OnMbqczEjukvX1Hflw4UdYaO0MHjGB/+M1lHulD
	 7BEI8bB7psXGUMYi32GZVu0ritqiOsweKmHUC7zrXOqZzdV3QGSyL5mJtJ22v45ft0GHW
	 xgBiPphpwvOEXIPqXMR6O2jbnpq9vqIPxkKsriyFiHqKGc95PIeJRDiraagH3Y5xkRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfoTrBoD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46104606A333;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfoTrBoD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957451;
	b=utozvoOHpsrHnlFhruBabu6sVQAqTzAXU7E+JmOls/KCIrrbhxwKaOAhk12vAgenlSd0
	 tzqbeBbUQnOUZVC0bKo5+sfySWGoQtJ/rw6gSLiy9F7CrWkqvPIvnftpFuCu67I7MxoOR
	 DGA/HTKpgS2lyxDpjKRqyPP1dI1cPFpM4qHJ2XhtxA3tKe1QAjZQbiId+WeTGr2KNG5rq
	 B1STPUiMDpAvXM9NDbC+Hf6v4QecSuK8SoxVmKqN9Z5lXAhy4KHWorIkgt2RzeMeRJTXz
	 wEK5XMSFLcfNq3QrplS/B8VDOb5VEGcE/l7/CUKPtEmH1ff03p0chRQ/0/KuGmYXqXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957451;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OCDVfvO0sE/T0zcERytW02KfqiX+5k2mH/9bke0bL+g=;
	b=pgn1aq6YIFe6gVhxxekp86q1QGx6unyMp7YJCY8jumhhAX1GRgDp61eFzKa0taCppvmU
	 gwFyST7+ceE3VS2SDw5ZwH4P6Vz8Lw1+ieGdgFI4KGCi7eBoLVbhhl0TFyVJk79yyl9+S
	 BsNX+ihOs3rTKywmkxsUsGJ3F05FEjwQKJQLdGUGQSa4IaT0J9TcMIzD/13IBPNpLdwKC
	 LQCO1dr+wqdBHoC01SxmwR5B50n7o7SSGN7vVpL+rTH+rOzRZb8a74g9Fk1M3Ds/DdrUn
	 Li6qainG7uqEF/JV57Md94NBCZkdpcfw/vGiwWJmwZByQyRyQPbH3Ninv4nFBWN8vgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C80C1F000D9;
	Tue, 22 Dec 2026 16:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957451;
	bh=OCDVfvO0sE/T0zcERytW02KfqiX+5k2mH/9bke0bL+g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cfoTrBoDFV8/pAm+54+AryTDwI9rm5J5D62K99BcqsBCuvZnhifGSEhsnMLdjH8OY
	 oB5plfXloXgONvrP2wBw3NvMPeEHYOIMtIjoY0ALWIDerOGlgplYiXbhHYvPK5nN+f
	 37dNkUl8ZC4m3YboZNSV8OJKGIi3nRo3NqQ76EkvOzBHa+eWMRia+y6hnuW2xIRKje
	 Hu/9HpjZ0kv5BJ53gkgMZ874JljlbJC5qj4DCvQc9T37OxpamsbHrgjYxCFGl8qX1S
	 6iWPN0wUrY20lpeNb1ongUUd3rDJwQvP192zeKOkhrhmpC73guqP2EEvkUH7hEjKi/
	 8GWWWliVe3krw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE836568F1;
	Tue, 22 Dec 2026 16:37:30 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v8 00/16] ntfs: compressed write fixes
Date: Tue, 22 Dec 2026 17:37:26 +0100
Message-Id: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43RzU7DMAwH8FeZciYQ5zuceA/EIUldWqSlU1Oqo
 anvTtJdSkWlHe04P/kv30jGscdMXk83MuLc535IpbBPJxI7nz6R9k2pCWdcA3CgQdI0tZnG4Xw
 ZMWfa9lfKUbdgjJCMG1K+lpfSXtn3j3udv8MXxqladSL4jDSMPsWutir5sroJr1Md6Po8DePPu
 tgMFbrvwIH9v8MMlFGUJurgmHeiebuMwzSk5zOSusPMt8hBkJkXRFnvtGVSeW/2iHgEEQUJgXm
 htPca+R6RW0QdILLGAW+ta5gBBXtEbZCju8yqxgHTtM4oIyHuEb1F+AGiCyKEY6isFLaxe8Q8g
 piCtEqwEsYpiH+usyzLL1NyufaJAgAA
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3763;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=tCM+HPyJt5HLEoYDbAQxeMnIy02QMBJQnUQVNsLRuk8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5e6zK5J5Msp2lnXyrTVMCFt8UdvnVIPQrHenLq9df
 cjkyhmxjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEyESYHhn/nq1/rs2/hUmhS+
 Cdz+zTlx/09jc8HkhG+vRZcuqJ9n8JKRYeOcEwabxIvuNoste6XRyh+/WLpw9nm/lQuVWA48qln
 szQoA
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
ntfs_available_clusters_count(), which patch 3 calls, and uses
ntfs_rl_punch_hole(), which patch 9 renames. I will rebase whichever
lands second.

[1] https://lore.kernel.org/all/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com/
[2] https://lore.kernel.org/all/20261222114623.154272-1-rich.varone271@gmail.com/
[3] https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/

---
Changes in v8:
- Patch 9: do not copy the runlist. Hyunchul had asked for that in v1,
  and v7 undid it, sorry. Also check that the range is in the runlist.
- New patch 11: refuse a store through a mapping that is older than
  the compressed flag.
- Patch 12 (was 11): write the data of a small file to disk when it
  leaves the MFT record, so that a failed write cannot lose it.
- Patch 14 (was 13): leave a gap without clusters alone.
- Patch 15 (was 14): correct the Fixes tag.
- New patch 16: $INDEX_ROOT stays resident on a crafted volume.
- Link to v7: https://patch.msgid.link/20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me

---
Ernest Borowski (16):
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
      ntfs: refuse a store through a mapping of a compressed file
      ntfs: do not write uninitialized pages after a short copy
      ntfs: return a short count when a compressed write fails midway
      ntfs: zero what a compressed write leaves before it
      ntfs: do not give a small compressed file 4 GiB of allocated size
      ntfs: keep $INDEX_ROOT resident whatever $AttrDef says

 fs/ntfs/attrib.c   | 157 ++++++++++++++++------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 374 +++++++++++++++++++++++++++++++++++++++++------------
 fs/ntfs/ea.c       |   9 ++
 fs/ntfs/file.c     |  27 +++-
 fs/ntfs/runlist.c  |   4 +-
 fs/ntfs/runlist.h  |   2 +-
 7 files changed, 440 insertions(+), 135 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


