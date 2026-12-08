Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746351;
	b=ZAAZaeN7hm6Pziaf/jE7rcpaXpFGeIc3V0VeTjWDc6X+yL+hNsf9JhN2ZXkMqzLgc6yU
	 R4LvPGOwDTTW1PHH1672Bmr8n0QXhiWYFMbxanDMqsEXTglrqeSRAJ4osqnMWzmXwepO0
	 k/irB7CHHeydcpkpPwklTFR8PEfOE87doY+BGVGLeHD7CG1cvlYpIcD1qARQ3qXb3wKaW
	 1QeYbLW6K7tBwP2RKOCViGRZQXFjPTJXkwpoJAQqMcyc/BL4n9aENYMuRULL8euLTKIWm
	 nKqZRcn7S+DcQQ/LBpADiDJQcvYloouokV2kyk7vU5Y900YWNEEc6nD/m2tFWALdadQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
	b=unomPv4WJ1oVpv6NTE59D52Nbenqmp2w8FHwImY6PV8PQsHoo6SPjS9Tv32PiPLIG/7w
	 I3tjzEPxID8Xpl4W7RQ1ho3gnQo6c3OGJNj/M9GkfgNQRuipQtPcBnuGaUmM9pwNF1Khd
	 434IpJtmq8p/51TDBIiRsqc6h60j0v1BHlNibbSrmF+fTNsRfsX1EqLgzr37p9qRmnEWv
	 bbnbHDNyOU9xrC9G+zbx4nUYn+6wm/l0LvJhO6fo+La86Gfwxx2CkdxQW/n03XiJF1HPl
	 P5FjUjO4I3Es3bCuVaIXL/H5T17gS+xymZ4h9b9NSw3GeQrIJGY+dTbrcyg6Z2ErMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL3NMYDC;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9665606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9665606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL3NMYDC
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso2087951a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746350; x=1797351150; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
        b=hL3NMYDCqTg+OVTGsSFmt6OOQRAJjlFfy8y/bgje6rcnCRt2cAndEdQfWhWFx5uBcO
         y38OWt5fMYUMPc//r3pQL3JdoDt//rDuX/ACAdlEH6rVLULJ6LVwvJOmT5gTklkP/4YE
         shy9MhQn3jlPrsGSevVNA+hNfUdEMrTMPZkbmLXWMPqxgEO6svkunHNGV2JYijeJSpLy
         ASfQn001YdqIKJqT4JeVn35AqOTcOdfxFV6MzBHBlI7qbZkSIFGXJJGiyfxvmuIjqDdM
         JIffS8lAsWKwLOJ1At3Iq7EGtEGfHKwki/79sfOMSqUwVQ5GoVCeWfzh1BBy3u/7tvMz
         HPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746350; x=1797351150;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
        b=tK0x0xM3x0USfDGvQV6e4WuarTH1B1vfjKv3F5nZ1w5L3PIgcAhYcgy6ZjF19NComE
         Smgw5/K1MrqHYl/77jU86P6FGBpDC5pnOuFcVVXo6of07MLsA8aisTrVbLH5fULPdDZA
         0dH7s7Tyjs6Mn3YT41D8j87k4zeTiaRzACSPu0Sra2ZWXlxnurmq6nrOWxBfpMpFvB++
         mWFGT5WhDIZ824rFn55sQ9tkonmSKHR+/rXxPnpJdNbY1ybod0Si7V92CmOqKg51M5Hh
         tZDVJcNM0hTBwaU/AOExlWv/HXFVbVcNAVhTfGvdRtOceoB7dVwC5RtEpy5b+/C60Y+y
         HVyQ==
X-Forwarded-Encrypted: i=1; AL+hErEYvlZBBEBMy6x8NPmN61WiX93LEOduYcWVyQurgQKPL0CpkIvyXgCt8ePhR4i/v5e85dGvaEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfQi/tuT6/fVJ/umNVX2kBYb/iD09CW77P3+uvkLahKws3ElDZ
	MbzgXGXJNkdV8yZNBsj5dH2uKRcVyX2dnBeZtGdKf8ayCB7pDbMR4JqT
X-Gm-Gg: AZFdTZfaG091N72xhm6GcQp2ThmSwylLmWC7V9vFLyZy75RQvvvaT6AkOKOVcJXV+A0
	gI1diaMiNGGln3euHLCJ8OPMsPVLrkCSMmbJwawCCQekDPdIdlxUVFIqVfiniyy9urRnimuYpDp
	VF1Uw4MCrxgpgIeWA5uurK0LxOGx3LfdAKeOrMPm6DU8WnIx9unS2Stpg+RtaJMISYSWcTtAQAp
	zEscZX66qqacn8D3wUgutTmvi1/nd9VVrPcGi06tHWmvgfaplU2B5DUIRa4v+G6DK7LagwZGWed
	/9Vbdy6WbGbVWX3ZKCZeYxG6c7XwkpkD0ZDlEVy+1cO4ewM10/zOgNtmq00SoZIz1ujv8a837AL
	zb7TzyAkdLOnl5d2cwLh3VOp4sRNIQULpOMXv0cyeQBSPXNf4EXTR+BtGQfrQPpN25V3lpHu3JT
	yeecljyTbRUY2YosVaJvJejUfZ1rgYQGjkpw9k8/QZm1VJomlRAApQmmNqpii/7ylZdcCCOxFEy
	fMtxryb//Zm3r/JOWV8d4KQjN3tsWqo35W66jYa57qoF+JUMeSoBGKk1plL+/afgEzdmXAx/4T5
	gvAdb9NTdiFY9Rv8FV9lPD3FTj0bLmRiv8EJanBnFixcKYNfae7LXnsq4lOu0KM+3JCr
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b5e0628800mr13746446a91.47.1796746350242;
        Tue, 08 Dec 2026 08:12:30 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm4999461a91.14.2026.12.08.08.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:12:29 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, hch@infradead.org,
 cem@kernel.org, djwong@kernel.org, hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
 stable@vger.kernel.org
Subject: [PATCH v4] xfs: fix slab-use-after-free in xrep_newbt_free()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 09 Dec 2026 00:12:22 +0800
Message-ID: <179674634279.5596.6057552254007214678@gmail.com>

Hi,

syzbot reported a slab-use-after-free read in
xfs_defer_item_unpause() while online repair was rebuilding a bmap
btree:

  BUG: KASAN: slab-use-after-free in xfs_defer_item_unpause+0x116/0x250
  Read of size 4 at addr ffff8880132c127c by task syz.0.0/5327

Each new btree reservation stores an autoreap pointer to a deferred
pending item. If deferred work fails while staging the new btree,
`xrep_newbt_free()` can reach its `junkit` cleanup path after the
pending items have been canceled and freed. Calling
`xfs_alloc_commit_autoreap()` there can then unpause a stale pointer.

The cleanup path is followed by transaction teardown, which cancels any
remaining deferred items. Remove the superfluous
`xfs_alloc_commit_autoreap()` call from the `junkit` path.
Keep the original `xfs_alloc_commit_autoreap()` implementation
unchanged for its other callers.

Testing:
- The focused reproducer triggers the reported KASAN use-after-free on
  the baseline kernel. With this patch, it completed without a KASAN,
  slab-use-after-free, BUG, or Oops report; `xfs_repair -n` exited 0.
  The trace recorded one defer-finish error and one transaction-roll
  error.
- Ran `xfstests -g auto` on the patched x86_64 kernel in QEMU. The run
  traversed 1286 test IDs, with 10 failures and 282 tests not run. Every
  failure was also present in the recorded baseline or list-empty runs;
  no new failing test appeared. This was not a clean full-suite pass.
- Reran the ten failed tests with the required device-mapper support
  enabled. `xfs/310` passed; the remaining nine failures were shared
  with the baseline and were due to guest networking, the known
  `generic/794` EOF-gap mismatch, xfsprogs manpage-output mismatches,
  or the reproducible-image mismatch in `xfs/841`.

Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
Cc: stable@vger.kernel.org
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
v4:
- Follow Christoph Hellwig's suggestion and remove the superfluous
  autoreap commit from the `junkit` cleanup path.
- Keep `xfs_alloc_commit_autoreap()` unchanged.

 fs/xfs/scrub/newbt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
index 584076b2a6eed..d7de07296edfa 100644
--- a/fs/xfs/scrub/newbt.c
+++ b/fs/xfs/scrub/newbt.c
@@ -514,12 +514,11 @@ xrep_newbt_free(
 junkit:
 	/*
 	 * If we still have reservations attached to @newbt, cleanup must have
-	 * failed and the filesystem is about to go down.  Clean up the incore
-	 * reservations and try to commit to freeing the space we used.
+	 * failed and the filesystem is about to go down.  Clean up the incore
+	 * reservations; transaction teardown cancels any remaining items.
 	 */
 	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
-		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
 		list_del(&resv->list);
 		xfs_perag_put(resv->pag);
 		kfree(resv);
-- 
2.43.0

