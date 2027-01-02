Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870397;
	b=X4K8R9Kh2MXI+gx4P1DW9BNWNsHPhc43u11/QBkCHRJORyxh8obpQUes0MyElNcMYMW5
	 fiqm0KwwCgfvf961HnWep4PQltI+xLluoLV6aN6iFHJx4apmbtvZodBp9qQ3Rd44QJ/6p
	 wC0xRkCs5PGkRkQlRn3qHO1GTNu//Om+RcTkCuZPDCuBkBg/rWE84cyEXhbAeBAuwBreB
	 Wh6aolXPXbPwORXA40QXZJs2TQ5Beb+sfW+W3JGuh+5gzc2pyjxg0DYrBv5lPsqwKRETp
	 KlRb2WnWGaOYOD9OENQ+TGC21bkawM21ID5XktqX+Tc59f7HJv+sptuc655BIum69iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d1d3Si2dubPZmVY9FPX3daYCcEm25g82NOznYLozaQ8=;
	b=eXHwfOXg8SFBjkSgr7v/+Rjo8mGZBt+2QjBdvc83Gr4Kjvd6fJabmiPeer1Mi1J1gwXR
	 obmP0Sw/RiVFFg/w+VbtWufKn9CSi3OqrdGranvyoa2H/1gQziwCoglp/6bcGLRf5tGfS
	 L4DBia1g2rx5nwhzGIkjwaybQLBG9X4TyuLfe4mYCVlBKb3h5/SHI0+H/JoHaIDZKwYUu
	 aeojoPXVPcLe6lgsORPGvJIom6txIBESYWjULQYuDtlptpEn4zXn0G76VN++RVvVqxKk5
	 CRwNA9JkRQitokcSc4g6V+LkxE6uq+ZBGSLcsmW/U96Ucm5nXIjLaKlXkbucNjS43Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5njtZcd;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA51F606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA51F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5njtZcd
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce4874418f6so177409a12.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870396; x=1799475196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1d3Si2dubPZmVY9FPX3daYCcEm25g82NOznYLozaQ8=;
        b=t5njtZcdjqtpsX8tfswFYcuFjkMGPvv2qRcq0x70np7BV8JIhOqi4vGpPDVD3iT9bu
         vwQenut0HsJXkgZ0ni9efpYjGWIZM+7zNGqwwIRtT0uViTpoirQ08UpToQHxG0lxCVjH
         zSmQSEka84QF0yKIVd4cfsGsNKD9rWmmbBUf1gSFbWnOCFUOFmFl/i3LfQrJotGzfk89
         opGM15f8XaERUTxlBlH/f4fdRnLT4/57XQABRvIcASHhemNRrdY8skLgOyOXL+5dm48P
         TRyTsJwW4O4GrI+PPm1MYUAI2RvUFwxkVIsiFO1rU+soqJBFLEP/B015xbVNWsrQHDQq
         OwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870396; x=1799475196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1d3Si2dubPZmVY9FPX3daYCcEm25g82NOznYLozaQ8=;
        b=YrMNfEOlrA4t8sUu+3WG2RNJIomzoGMyjrJmOc/3ynStSyfHK1Aw4ZH4OrBl2LWaDK
         pFdV+dxyTBG4sBIjeD9KC0tmXSVE6oMuZkMYh/EpfPd5JDh518CytfRB9G1RD8A0TpaV
         Lkb1iAwwxu+GTXybKPjdXx93Cckk/rady7+OwIfLIpn0BOEsttflE/HnicFD37YWm2jP
         z9QyKYMbbO7yaxT0FgELLAr5EyV8p6ZeD213jhoz4i3AXV7G50BuPL7PiZr4v7kBEui0
         jaLTcy+DARDon9OmZL6z3sDPdY/G+mcmuyGXYX9orwMLvSEIj7id4+VBVeJ44L4eE/IC
         VVNg==
X-Forwarded-Encrypted: i=1; AL+hErF39vP3rp0T3xCuj48iaTKbq4vX9BVYS1vmrlQqbOm16wPdZyvEuVft1NjyE+iT9jVVB5T3sNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH68Oei028xFiKIDo62DiWbWk7HVWSCgd6whrEyzUhXd2qrMIjV
	CS8VK3Ol2n/0PYIlpnMphkyb3MrEa3x7QIdcBAk4OWi6uDePY2cm++U/
X-Gm-Gg: AZFdTZcHEPlU96e8PSfM342NGP41FWkwXhmI95BCr9VlM4L4/yV638IcT+bF2F/wD0c
	c3eh47o5lU4sIxMvPb4JDzoryUZ4CDdIOJCq1lSFaZg45Z6Br9CKPuOkF5ooa523tQ2jwwGaBvN
	c4aalylj8qi74rXv1Ncqv59zszKqWLO8tNn2k7nUikhWndIsJAj9ZWoAU9R1J1f2tc4USC2mKlR
	EbwbI6gwGHrzLglVt1AlMXiTb4Mez0UFEgQWZe3vzx9XRW1OZk9vKsd+c+w6vOJum+UbAbwgDKC
	/Q/0FERdKA+KtWNeIdBghYSP9ZyLRAbi+eTbZJDnQcYHW3xUy6ZWQhztimADqrX1YjlYqJACNTQ
	ReGyT1FLBZ65Flj/1PgPbWlOEjT8TOGot67V+8VUMCCCD4qFQXUgAcsmlgv/EcOad6AJU48DlIl
	U/0ovM2iUYytSz0AP6UHRoPMFlttlR6dMKTsyIoL8bCGtXt4I3C3YOMcsspGaO6q0qHH9NWCgf2
	X2Jm/3sSsB8rHGno1zA4aEVDT5gxtLUXNG/s98pPxY8GPrNo0pPEMbt3NvfmMXLmunAXZhigK0d
	bD68DNkUQFhoY2kFnYm0i9QD3A1qrZVYk7sggBvxCvyWdPTc4SMfa3n1eBAYQfRLb3H9CV1h0rY
	aDDm6Yyk9A7L7Pl/7QAmV9h3+TfKB
X-Received: by 2002:a05:6a00:c1d3:10b0:8e9:3457:4b33 with SMTP id d2e1a72fcca58-8f274c09ba1mr33446091b3a.1.1798870395887;
        Fri, 01 Jan 2027 22:13:15 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:15 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 7/9] ubifs: recovery: don't un-map a journal LEB
Date: Sat,  2 Jan 2027 14:12:02 +0800
Message-ID: <20270102061205.4041-8-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If the power is cut when only a part of the first node group in a
journal LEB is on the flash, the recovery finds no node that it can
keep, and un-maps the LEB. But the log still refers to this LEB, so the
next replay reads it again. If the power is cut a second time, shortly
after UBI has started to erase the LEB, UBI may map it again, but with
garbage in it. The recovery accepts garbage only in the last write. So
the mount fails, and so does every later one:

  UBIFS error (ubi0:0 pid 1): ubifs_recover_leb: corruption -3
  UBIFS error (ubi0:0 pid 1): ubifs_check_node: bad node at LEB 14:0
  UBIFS error (ubi0:0 pid 1): ubifs_recover_leb: LEB 14 scanning failed

Don't un-map the LEB, but atomically replace its contents with padding.
The journal goes on behind it. This costs one page in a recovery which
finds nothing in the last LEB of a journal head.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/recovery.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/fs/ubifs/recovery.c b/fs/ubifs/recovery.c
index 5c9dbf0a08..dc4aad3c05 100644
--- a/fs/ubifs/recovery.c
+++ b/fs/ubifs/recovery.c
@@ -482,6 +482,25 @@ static int no_more_nodes(const struct ubifs_info *c, void *buf, int len,
 	return 0;
 }
 
+/**
+ * drop_leb_contents - replace everything in an LEB with padding.
+ * @c: UBIFS file-system description object
+ * @lnum: LEB number
+ * @buf: buffer to use
+ *
+ * This function is used if recovery does not keep any node of an LEB. The LEB
+ * is not un-mapped, because the next replay will read it again. If the power
+ * was cut while UBI erases it, UBI could map it again, but with corrupted data,
+ * and then the replay would fail.
+ *
+ * This function returns %0 on success and a negative error code on failure.
+ */
+static int drop_leb_contents(struct ubifs_info *c, int lnum, void *buf)
+{
+	ubifs_pad(c, buf, c->min_io_size);
+	return ubifs_leb_change(c, lnum, buf, c->min_io_size);
+}
+
 /**
  * fix_unclean_leb - fix an unclean LEB.
  * @c: UBIFS file-system description object
@@ -502,6 +521,10 @@ static int fix_unclean_leb(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
 		endpt = snod->offs + snod->len;
 	}
 
+	/* See 'drop_leb_contents()' */
+	if (endpt == 0)
+		sleb->endpt = c->min_io_size;
+
 	if (c->ro_mount && !c->remounting_rw) {
 		/* Add to recovery list */
 		struct ubifs_unclean_leb *ucleb;
@@ -521,7 +544,7 @@ static int fix_unclean_leb(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
 		dbg_rcvry("fixing LEB %d start %d endpt %d",
 			  lnum, start, sleb->endpt);
 		if (endpt == 0) {
-			err = ubifs_leb_unmap(c, lnum);
+			err = drop_leb_contents(c, lnum, sleb->buf);
 			if (err)
 				return err;
 		} else {
@@ -988,8 +1011,8 @@ static int clean_an_unclean_leb(struct ubifs_info *c,
 	dbg_rcvry("LEB %d len %d", lnum, len);
 
 	if (len == 0) {
-		/* Nothing to read, just unmap it */
-		return ubifs_leb_unmap(c, lnum);
+		/* Nothing to read */
+		return drop_leb_contents(c, lnum, sbuf);
 	}
 
 	err = ubifs_leb_read(c, lnum, buf, offs, len, 0);
-- 
2.53.0

