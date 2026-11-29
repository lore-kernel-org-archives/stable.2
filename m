Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949627;
	b=H0P5FhAaMol6URsYovIjWeumHHZNzfft3HPRmk4pUljudYMtu5MdE1+pW1pc2oHj2U7o
	 ftad4qpe5hA24nZTDvAfQbU1xbv05x7NlU62nn+fFpR2Kmv7Yc7sWwIqLxftboIHK8G8R
	 0FUpcS8yUbLZF50Wx+3Tvn5rad9og4PpTG9ZULKkztPW/lyE6MC6h0H0UFCYzzxKhVITW
	 VYLwa3naOehp6VP+vrPQrBJTyNe6RgsA4o2OJy1/THsDNO7NU9Ad4QiwEpU1K4geQGSaR
	 2NySAIoNhrBOkd0XhsRMkSh0MbID8TJU+2eq5o+6DzBP0ZvEhthL+LXKDw5rMtaXLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=W6r6D3iW9+Gp0OL/yfplZz4vf6F7Yp4gBEIYefg1EXk=;
	b=TXKPfyBS1UyqCkEobTSofootBgLEc6Jb75e6IJi94g/AxK6JTDxzz22LmClqVljxblZm
	 aW7DEdRaqTEdfsWPbZ+sfOgHZ1ZvzITYbIko91IqpmDrzaNuvzQcSYKRm45IEg0Jt6Mpn
	 P7s07MpXNDOdLYEPpWU3h+Y3QNsJpV9lu0+XmANaDnZWIVZmtm0TPf/1zfqUwgHsOnoSI
	 OPHq2OaYLuEi2WoBLACpswbkWfopjzBdQPJyEAAOg5vXiDWx4Gww8L6KhIgWRg43o7IUm
	 b+6DBlOw6K73r2O0dGXB/hNjJbKG+p+NaNqZlJE/Sn8Jqt/xUydVKbhN5BvqeWz0ZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKtQkmZQ;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC6A606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 10:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC6A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKtQkmZQ
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb628232d2so5209757a12.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 02:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949626; x=1796554426; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6r6D3iW9+Gp0OL/yfplZz4vf6F7Yp4gBEIYefg1EXk=;
        b=hKtQkmZQRcbZrbFxNJztWDCI8D80gQR/Jvil4+PDePkIEdzZK6JTvNpQe668h3aJhz
         CeaaIkfls0INLck69MpjL5hodD26hj/uEUk0e2fdEGLQjhaQqxBxrGW5IHn4q9ArYG1k
         R4ggsOBmsEOHLR1198yfTxy14ujpkwgCvx7JD2+DtiX/bn+2nla1U5fEbUshFgo5YiAK
         EkOCJImeTXzjhZHkXfupur7Pw1hunwVRosT8qdvOZ5HxjM+HnrMY8fPYV+W4kHqSQvYr
         EobwgBeg++FHh35yNRj6bWkphBQBDhwIxTWqUyaIH+SB9p+MFfPFzESWNZWym4pK8ueG
         CDtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949626; x=1796554426;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6r6D3iW9+Gp0OL/yfplZz4vf6F7Yp4gBEIYefg1EXk=;
        b=S5pBGUkFMtgE9mzVylDO9ShCYLsOLHA+R2aobKr/6kL6sIBIcWg75SR3m4/j22HwLv
         /xPZSVx83IhODE/ZG6tgDgvijtefoPimLVXqDrUxcmTrD0jnif00q7zgpSsCyURDZlvd
         hBrSDUF0/Noo8zPLgtQFo3saNA2j/s4smTf2QiWfWLfpTzo9qJmlKXML4L9Ej7771Rrn
         0rlgSxulujpGSAcXqejn+uWA878lx//AzXegaJtn8SdZ6l8Jn5/qQF2lGFG22o3Otqf5
         ohj+969vp9uxv+TGsDfpBn8OcyzE6xRmJhwf6CH6eHIAvruLxy1bxQgBVl57XoZ4KSdr
         9Vrw==
X-Forwarded-Encrypted: i=1; AL+hErG5OtTc4VJgquQ82lUikHBKNzIHZHQ+MFtrGptiGpwzc+8yUkI0zup3FRXH8U7JtiFamvHZYRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H4+ZSrzPBf5jjoO0qt9bNG26tWSoXos3twN/i/6VvQuAdy3/+
	+hPuOGgdH0fNOJ2Z4QChTiAJiVDdlYtKZEk27mBFau1WoGVvXHA/b9Bt
X-Gm-Gg: AZFdTZc3XsU8ZtHC5y0b745zO/YWfZUhYxzmAvXJnEyAErZnlfW43D0HUbbppsTaN9f
	/K+VNfCTtmK2e1t2DqTSCwBlLkXJDD0ANNv/TZ03nrz9NOZMiQzfwVi7daS/0mCHJ4I2ZBLmeof
	JBqGTXNyOrUHqFHb7mnJxSp1PgJbUPYJekkQ5R61KqxPCZmpjaubhew7mjuxgEHyRay6wqkq4dT
	IJ0TxwlJdW+jyG/X5xKAYWNDCehu4QiyVSRfcZKDSE/fOlicU5J15LbojAWdx3DgrYxqfZ51gLt
	f8K56PqpNaN8v+WSZyXthXhy/Z4Evvs6s2UcB2wloLwLRHuVe2Dscsygfczl1BH4qQ5XAyKuF0I
	VsLU4G9aaC+L+ycmmcWmfqd7lxpTUWCXhrjwfV7cjLYKkv4igDciK9ixAVrTGQsi1Af3IPWTqVz
	OcT5LRz8TSGSZfrjj5q602hjYcvNdFW2HmEBoiAZNMjjD/HpC3wF9EREkb4+03gKF7RBCr6zIyf
	/A3VNXi4ZxnIuayF5xS6od2vWDsVK3Zz7fjIOVwb1BR0szqWySvSiUf3CTASvenoRhVv5XJ2/gk
	yUdr9XUtyXB66kvkhCY3S21kAH7viOo=
X-Received: by 2002:a17:90b:4a47:b0:3a8:9d0d:ca50 with SMTP id 98e67ed59e1d1-3b41c8fe84amr32056407a91.10.1795949625692;
        Sun, 29 Nov 2026 02:53:45 -0800 (PST)
Received: from [169.254.42.106] ([2602:f919:106::b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm47827409a91.2.2026.11.29.02.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:53:45 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Carlos Maiolino <cem@kernel.org>,
 Darrick J. Wong <djwong@kernel.org>, Kees Cook <kees@kernel.org>,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com, stable@vger.kernel.org
Subject: [PATCH v2] xfs: fix slab-use-after-free in xrep_newbt_free()
Date: Sun, 29 Nov 2026 18:53:38 +0800
Message-ID: <179594961807.35052.14164978078383342786@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

syzbot reported a slab-use-after-free read in
xfs_defer_item_unpause() while online repair was rebuilding a bmap
btree:

  BUG: KASAN: slab-use-after-free in xfs_defer_item_unpause+0x116/0x250
  Read of size 4 at addr ffff8880132c127c by task syz.0.0/5327

Each new btree reservation stores an autoreap pointer to a deferred
pending item.  If deferred work fails while staging the new btree,
xfs_defer_finish_noroll() shuts down the filesystem and
xfs_defer_cancel_list() frees the pending items.  During repair
unwind, xrep_newbt_free() could then pass a stale autoreap pointer to
xfs_alloc_commit_autoreap().

Skip committing autoreaps after shutdown.  Any deferred items still
attached to the transaction are canceled during transaction teardown.

Testing:
- Ran xfstests -g auto on the patched x86_64 kernel in QEMU: 1286 tests
  were included in the run; 26 failed, and some tests were skipped.
- No KASAN/use-after-free report, NULL-pointer dereference, general
  protection fault, or kernel panic was observed in the patched run.

Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage =
a btree")
Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3De7f24354da9f7915bc54
Cc: stable@vger.kernel.org
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
v2:
- Shorten the shutdown-path comment.

 fs/xfs/scrub/newbt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
index 584076b2a6eed..69b135d711aef 100644
--- a/fs/xfs/scrub/newbt.c
+++ b/fs/xfs/scrub/newbt.c
@@ -514,12 +514,12 @@ xrep_newbt_free(
=20
 junkit:
 	/*
-	 * If we still have reservations attached to @newbt, cleanup must have
-	 * failed and the filesystem is about to go down.  Clean up the incore
-	 * reservations and try to commit to freeing the space we used.
+	 * Shutdown can free deferred items referenced by the autoreaps;
+	 * transaction teardown cancels any remaining items.
 	 */
 	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
-		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
+		if (!xfs_is_shutdown(sc->mp))
+			xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
 		list_del(&resv->list);
 		xfs_perag_put(resv->pag);
 		kfree(resv);
--=20
2.43.0
