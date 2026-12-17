Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509470;
	b=UQJugDFhjQbWKe7VZlQOZSYJOPZ0X+mhBp459D7Sgl1JHeFGpmcMM9CpyYJKblDPHCDp
	 FBe3Ptm8rDdYKgpQqw7USjqBGKhHjStDokEN1phq8uqa1crXbP6RBI0dDthPzsnFbVwB9
	 HLQ7XiTQFfJvp1LS1ne2YM++/Vj1w/kh5Z4TYHKDpb8ZR3M+5xV83neoJNPrNswSygOz/
	 J4epTx9d5WvHJ9U44gAE1MPeXq0y9411Om1f+NPBZASRk2mPI5lY6jm0RHxEa0eBw9ifI
	 WdqZ+29xZUBkpz6wylyTBATaGvCpBs7/lfQgbF0+nGUhg9ifPa9MqH9BKL8hsC5k5EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509470;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OHUDwb4utmhNjJXpxCsNT33S/VBQLae3o3pRWqWksL0=;
	b=COwDMrZ9K7MezT3AxMmLcvotff9xdJjdPWZssiqQZAL6C47cRJH0PKfbW7jcgPlmsXW0
	 O+jGQdXyomGtsOcdtx2XLPHM1yGfnze6EYdWwEN4+Odt6Ck4Fi6ik+7AeKHzz/YIcbdd3
	 i34tUACSdr1EO1uKsppdWDY8sIMiitID8NHG9raZh3aY6zCNkRrhuyBzPCwVeH2KtKRVU
	 5xUs5LJenCp1ylXVu8/ASP2QBg/BUDFbtB0Su1pojjx7nFzCPgegJdRNuvUROUhwUA5ep
	 sRu7CXKJtkaL4JXwRUYW6/HX8v7YHCK20lb3eky1szsVv3Q8WaOUm/eBumlpFyjzEeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzYA9mQ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB85C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzYA9mQ+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797509470;
	b=mOCaWpMNSZQ5r2yNcTleVjiCeEpx8N/7rg1ooxiyKwpUEPt54NrWAXMypZyReKX41Zt3
	 Tu0+OcmHjA03xtNBtN5Y744zRj2YupyaocirQN9Z5VCo66UNUYrfpdqzQ71hhDSezfo+I
	 GnxNNJYswkFPAiPt3bEFnIbjlkU8i3m4j+ggKes68nA670yyIX69xHtoDaGPPiTz3WJYD
	 ryJcT/YnbuuXy1SZ6+605E+KU58Vqms+xMQuyi2fsotFnN+tyCV2Z40WdGNYNboPdjtd3
	 ZXnOD/ZkT0V9WVlfCtoVx7Tejmdh2bck2ZEaMrvTGEI7XzcqslP8UedmP9bFTpxXl0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797509470;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OHUDwb4utmhNjJXpxCsNT33S/VBQLae3o3pRWqWksL0=;
	b=W45oEUzqdiRRPAL1DVPyfDkTkErj0mcI65TwjXmYMk017bLnqmisO0QnFjWeTYhKMRHT
	 98y4Ofx9Le2dRSzrhsJcoS1vvPkGm/2kyQaRN+QktHQM5zBsxm+4msmkwswTwbNskr1MW
	 /oLxHGJHpvnbvZ60f6UtM9byIxa1aaDT634nifhJ1vQqBqWV/bfoP7yaV+Iy9U2rdPfpO
	 VX+z6CI0RRq62CVDTsxOl2eb2M/HAQ2ylspd3O9PJiPFiq9ohvZe0d0/GH8bCEN8uFZRW
	 xPynCjMv9JplJfj8mCPMBL94Lv47qglvDg9B3bubhtZId4GculQEq5zsearfM0cHEpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C73051F00936;
	Thu, 17 Dec 2026 12:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509470;
	bh=OHUDwb4utmhNjJXpxCsNT33S/VBQLae3o3pRWqWksL0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MzYA9mQ++0k80HroNGAQ9K6Syc5cyp8ZzmMjHeUZ4g4GWPwaiKAesnKarX87FCROm
	 mAUbqsO4v/l1vp0gocl0oInxybbQVUu8eLnY/ivkOo/12yoRrASCYEH7IwDgupMo16
	 5thyc/RxD6Ad8enzBF2E8ZXnGnMLZQlsBdMAL6ZkPwKoAGx+3CXpiKWC38W67hDvHm
	 YU3rX8RXilZrCtAkXuhQJUxyfArZTFNICibdSnt86wV3M2PXllIujgfxgwwQPZxl+f
	 wiZoOf9qycM8rGFZcgif2uDjFIrAdVHxdHbPUSr9MI2KveJgU+EMbFV069F29hZdat
	 iN93yEsUVYmMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5435954C12;
	Thu, 17 Dec 2026 12:11:09 +0000 (UTC)
From: Malcolm Macdonald via B4 Relay <devnull+malcmacd.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 23:11:05 +1100
Subject: [PATCH] ubi: fastmap: Don't erase outdated anchors on a read-only
 attach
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
Message-Id: <20261217-ubi-ro-anchor-v1-1-071ec384b589@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMPQqEMBBA4avI1A6YYPy7iljE7KhjkchElwXx7
 ka3/Ir3TogkTBG67AShL0cOPkHlGbjF+pmQP8mgC10prWo8RkYJaL1bgqAzpqDGTsa0JaRmE5r
 49/764e94jCu5/ZnAdd0zxFDocQAAAA==
X-Change-ID: 20261217-ubi-ro-anchor-c550e8af5594
To: Richard Weinberger <richard@nod.at>, 
 Zhihao Cheng <chengzhihao1@huawei.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, linux-mtd@lists.infradead.org, 
 stable@vger.kernel.org, Malcolm Macdonald <malcmacd@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797509468; l=5294;
 i=malcmacd@gmail.com; s=b4-relay; h=from:subject:message-id;
 bh=zduYFNvzmjjknKZeFjcuFZeXOCrRIpAIQQtFi8Z7xfs=;
 b=i7mljvLdfgsnu1xLkpJjDCUe++Sk9f4jeBgVZnvYNMVPR39jXy9+Vwlwspf+WT0u40/4F7UhX
 ZK7v9aZ8wFXB9v0/r3a38yGUMemIi1PHHkg9pwtpVYFlPYwXEt8SulS
X-Developer-Key: i=malcmacd@gmail.com; a=ed25519;
 pk=lNfzs8hyfkJEtisQEVZrLloLvayK2UW73syodewlHPE=
X-Endpoint-Received: by B4 Relay for malcmacd@gmail.com/b4-relay with
 auth_id=1785
X-Original-From: Malcolm Macdonald <malcmacd@gmail.com>
Reply-To: malcmacd@gmail.com
Content-Transfer-Encoding: 7bit

From: Malcolm Macdonald <malcmacd@gmail.com>

Since commit f78e5623f45b ("ubi: fastmap: Erase outdated anchor PEBs
during attach"), ubi_wl_init() synchronously erases every fastmap
anchor PEB that the attach doesn't use, so that a later power cut
can't leave an old anchor for the next fastmap attach to find. On a
read-only attach (a write-protected MTD device, or any other reason
for ubi->ro_mode) that erase fails with -EROFS, ubi_wl_init() fails,
and so does the whole attach:

  ubi0 error: ubi_io_sync_erase: read-only mode
  ubi0 error: ubi_attach_mtd_dev: failed to attach mtd1, error -30

An attach with fastmap off meets such anchors on any device that has
a fastmap, because its full scan counts even the current fastmap's
anchor as outdated. Fastmap off is the default for the ubi.mtd=
parameter (enable_fm unset) and what ubiattach --disable-fastmap asks
for, so a device with a fastmap can't be attached read-only that way
at all. With fastmap on it happens when a power cut during a fastmap
update left the previous anchor next to the new one. A read-only
attach is what a boot loader or rescue system uses precisely because
it must not write, so the device becomes unreadable where it is needed
most.

A read-only attach doesn't need the erase. It writes nothing, so it
can't run the fastmap update that f78e5623f45b protects against, and
it leaves the flash as it found it: the next read-write attach sees
the same anchors and handles them as it would have anyway. Schedule
their erasure like any other outdated fastmap PEB instead; the
background thread doesn't run work in read-only mode, and
shutdown_work() drops the work at detach.

Reproducer with stock drivers (fastmap-enabled UBI as a module):

  truncate -s 64M /tmp/ubi.img; losetup /dev/loop0 /tmp/ubi.img
  modprobe cmdlinepart 'mtdparts=rodisk:-(ubi-ro)ro'
  modprobe block2mtd block2mtd=/dev/loop0,128KiB,rwdisk  # mtd0
  ubiformat -y /dev/mtd0
  modprobe ubi fm_autoconvert=1
  ubiattach -p /dev/mtd0
  ubidetach -p /dev/mtd0               # writes a fastmap
  rmmod ubi block2mtd
  modprobe block2mtd block2mtd=/dev/loop0,128KiB,rodisk  # mtd1 is ro
  modprobe ubi mtd=ubi-ro              # -EROFS without this change

Tested on x86_64 in KVM, with UBI built from this tree with
CONFIG_MTD_UBI_FASTMAP:
 - the commands above, and the same steps with data in a static
   volume: without this change the read-only attaches with fastmap off
   (ubi.mtd= and ubiattach -f) fail with -EROFS; with it they attach
   by full scan, the data reads back, the image is unchanged, and the
   next read-write attach still attaches by fastmap. A read-only
   ubiattach with fastmap allowed attaches by fastmap either way;
 - a simulated NAND (16 KiB pages, 512 PEBs) that counts program and
   erase operations: after 40 power cuts spread over the 33 program
   and erase operations of a detach's fastmap update, each followed by
   a write-protected attach with fastmap allowed, 3/40 of those attach
   without this change and 40/40 with it. None of them writes, and the
   read-write attach after each cut succeeds.
Also on an iPad mini 1 (s5l8942x, raw NAND) with a 6.12 kernel that
has the same change: its backup boot loader attaches the NAND
write-protected, and now boots with the main kernel's fastmap on the
flash.

This change was developed with an AI coding assistant (Anthropic's
Claude, run through Hermes Agent): it traced the bug, wrote the fix and
this changelog, and ran the tests described above.

Fixes: f78e5623f45b ("ubi: fastmap: Erase outdated anchor PEBs during attach")
Cc: stable@vger.kernel.org
Signed-off-by: Malcolm Macdonald <malcmacd@gmail.com>
---
Not done: the mainline code ran only in KVM on x86_64 (UBI built from
this tree as a module, with CONFIG_MTD_UBI_FASTMAP), on block2mtd and
on a simulated NAND; the run on real NAND (an iPad mini 1) used a 6.12
kernel with the same hunk. ubi.mtd= was tested as a module parameter,
not on the kernel command line with UBI built in. nandsim was not used:
it has no way to make the device read-only, hence block2mtd with an
mtdparts "ro" partition. A script that runs the reproducer with data
checks in a static volume is available on request.
---
 drivers/mtd/ubi/wl.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/ubi/wl.c b/drivers/mtd/ubi/wl.c
index 5a0db928a..694dcbdee 100644
--- a/drivers/mtd/ubi/wl.c
+++ b/drivers/mtd/ubi/wl.c
@@ -1892,8 +1892,13 @@ int ubi_wl_init(struct ubi_device *ubi, struct ubi_attach_info *ai)
 			 * must make sure that the fastmap attach code doesn't
 			 * find any outdated fastmap anchors, hence we erase the
 			 * outdated fastmap anchor PEBs synchronously here.
+			 *
+			 * A read-only attach can't erase anything and doesn't
+			 * need to: it writes nothing, so the next read-write
+			 * attach finds the flash unchanged and handles these
+			 * anchors itself.
 			 */
-			if (aeb->vol_id == UBI_FM_SB_VOLUME_ID)
+			if (aeb->vol_id == UBI_FM_SB_VOLUME_ID && !ubi->ro_mode)
 				sync = true;
 
 			err = erase_aeb(ubi, aeb, sync);

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261217-ubi-ro-anchor-c550e8af5594

Best regards,
--  
Malcolm Macdonald <malcmacd@gmail.com>


