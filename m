Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870375;
	b=IADaXOyWVgAIUSStmsSHSiRh4CoD+vwF59lACzL981rRjmZq2zoPzJf61gIirGK8Gfjd
	 qB1zcjOfpE4wmb11Ncz+4Uzs5QOZyisGvUHIGGqjuvemJ4bSQr86kZ/KJb8MMkT9TzMuQ
	 EJ0IClU+QHUymORroWu2yOJPpIlBCtS0NgyWLe4DSKTzBy6rdeF2SxYQUoybNFpVGY1fu
	 VHMofOHK00LIqhmKrNzAmF+cmo9ECGSwkiSYsV0H0OMCIQsvwTS0OOf7NhUfZt3lyi703
	 L8WLbLTNmxmwiUQRK1MnLqQIk5uYD5xkthG1Iqos96DNOsg/7VlasNpWzPI9+rwAUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGaHKCrm0+tc5ooQUca0UafDoB0ok9UDedevzRcS/1U=;
	b=MzBN2/SQqGF2B+puWHrQhXkAYbW2ZFrTAHrQ41UKbrqbHlIpuvQsgSL6AW2YRBPN6G9/
	 gMJ4Lq8AsxOyUba3KoPPVBg+m62tsDUXJDS5IqRhfwAsZBImkyt1CyLyljmAojUbnRI9u
	 iVAhv3oj6iU6qd9UJgZDTswUj8SZ5lynPJNiO7w0qiZms+ZQ1/mZsGlgO5S8cEwmAEdyL
	 wbgm9VEZZb+PnRl0LwHQGbJ7kJkKNdAbCPqigzj28I76WxM3nrzNWkgY4+kDW15x2tCrW
	 w9COWtppWpzeTIInscDKRzJuOmHdhSPUo5gB5UezxrTyciih2rS0yTRvbkrnO8nuv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UB3l0kRq;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A77606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UB3l0kRq
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f058e2520fso396450b3a.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870374; x=1799475174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGaHKCrm0+tc5ooQUca0UafDoB0ok9UDedevzRcS/1U=;
        b=UB3l0kRq7DExS21FGK1ytzjqN4OFuSrCMzhhw5g9plfAccCenAQPYHSPPvetnc0o/R
         NATXqV09XTW58zOS1K48RU/04vt2Qn3UbyqrXYlligCo8h16mOONLYYJYtkHFZSv/FbB
         K8Oy+xuu1nN8nYY0jZUvDquuYlo5Y3Exy/hwm4ieZgYMYiYxPwhnKGZmF6uuW9p09ZSR
         2MHraTGjRvFwFCfDgjBB7774Yy7EXAjfauNBryHHeGlfahX5DNNOVzz4Pf1mdF1Wu8Vc
         W8W8w1c+5FczmN3ApRx+SvfPEWzR3jaGIII/bF9YGPNQxopowARYQhdUwWpZTeQBkhSX
         1/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870374; x=1799475174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGaHKCrm0+tc5ooQUca0UafDoB0ok9UDedevzRcS/1U=;
        b=o2xXxozeJJAiOx6q1aKBJB61r5oIO409XhSQzC5ORSWZ+2Jn4cFZXtkXJKJXbAUaqo
         ZJ7HpaYqMz8iUCA+pO8EOt1nEvK/bD9mJsNnyCWMED/L+aebP7yL2ggiDgblUckAbaxK
         qGVA9sy+SCKsfLRYXWDgonb6mTPTWLqZmoV0QExvUB1U2FjkKysXOU+/gRl/YBrCX0mx
         85TxNSFKwr5QSyc98ywUJvKCITwN9tYuFW7nEL6qB3Xw+Ba/L4S/zqU4yKNwX79IR1bU
         Bq3cZTVdKvxS/PLojMSPbMoJHpuO/mx3M28+8WYOpKoKTzhl6y6Mrm1zDYvVPN/R8x5U
         WwNQ==
X-Forwarded-Encrypted: i=1; AL+hErESoDC+YwEhzrKpqvjqnljWR47wxswLIXWqLBjgMDwSo/R4055rLK/5Z2Sg3F9SrcSZeF0TOfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZHEvWqNAS4QmndFdrPeHvxJynT2VzczjCL9IrXK271Eiv77gz
	fmakCyFEGTbwB4xHitwsCxMqekxQe3TpdYL8LYz55NHTG4SkO6VcGD2X70ADdg==
X-Gm-Gg: AZFdTZe0LyzghvA+x8jwYciFfTa4RJTRrSpCXBLavg+MirSop16AHhBIxzyhP+ZW8bc
	cFAC6HX/y57IB/XcOvNmoj8cWZXaZP2TQsEYAus2hrr8VDr7HGDij0GF9NMwq4hdkFI2pzE9Zet
	HnYoLn0e19BYMuWW8Inm1+TqqHDUAN9cfc8OS5O2F22015IxN79tJYge0/dXwAGd8E6uxOf8sgr
	r4UyBSdEwzSHFDbcRa/bnmnLeMSvwCafOe4Y52bg1Tkd8oMRpAgMQtZDVHoZLaVXA1iwW0XejBe
	ar8M4j9FWIqiqPr1XJz19UBai4yw1aNC1NPmeDskUhkOzskX2UZ3ZAxcfjnErM/L0CE390Dm6Bn
	g+PIhiDo6y9fnnnVk6efLY2h2tJqo1EMIQHjC94Uvz/Q+E0IMBYjpPJqSPWl8PcaTCmUCZmSHcr
	0rVTNFGTn8rwolcksUwzBJryeQv2ef9IC06Lv4LwRR4LJ3Jr1oPC3gYSr2EDfDfNJR83n4WVXIn
	s95lrnmmwG2k57etG6bi9HGjSfBSgbYIdP0hRpFiF9cJVYG90Ajk2CUaNRHQoTJRgEz0BDEptUX
	mh3KhC53Qbv8um9ABXinrwBRODdZbZ5iAqPISmByNDihPtII8FExUVbH5fcVYS2KbPzAZdnfYJJ
	rl+X47wRqZZQP/RmC9PhMKkSUBJZJ
X-Received: by 2002:a05:6a00:8895:20b0:8e0:75d3:12b5 with SMTP id d2e1a72fcca58-8f274c092ecmr33635490b3a.1.1798870374391;
        Fri, 01 Jan 2027 22:12:54 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:12:54 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 2/9] ubifs: don't un-map LEBs with nodes of the current log
Date: Sat,  2 Jan 2027 14:11:57 +0800
Message-ID: <20270102061205.4041-3-zwwe1f@gmail.com>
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

Every commit which does not finish makes the log one LEB longer. If it
fills all its LEBs this way, the next mount calls
ubifs_consolidate_log(). It copies the log to fewer LEBs, and un-maps
the ones behind the new log head.

But these LEBs still have nodes of the current log. After a power cut
they may be back, because UBI erases them in the background. Usually
this does no harm, the replay finds the same references twice. But the
next thing which this mount writes to the log is a commit start node, to
the first one of these LEBs. If the power is cut during this write, the
LEB is corrupted. ubifs_recover_log_leb() accepts this only at the end
of the log, but now the LEB behind it has nodes of the current log. So
the mount fails, and so does every later one:

  UBIFS error (ubi0:0 pid 1): ubifs_recover_log_leb: unrecoverable log corruption in LEB 5

With a log of three LEBs this takes three power cuts in a row: two in a
commit, and one in this write.

Atomically replace these LEBs with padding. UBI erases the old PEB only
when the padding is on the flash. So the old nodes can't come back, and
the log ends at the new head.

Start with the last one of these LEBs. Then a power cut in the middle of
this only leaves a longer log. The other way around it leaves a gap in
the log: the replay stops there, and does not see the nodes behind it,
nor their sequence numbers. So the next commit start node may get a
smaller number, and then these old nodes look like the next part of the
new log.

This costs one page write for each of these LEBs, and only in a mount
after commits which did not finish.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/log.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/fs/ubifs/log.c b/fs/ubifs/log.c
index c6edcbf35e..0215392b9c 100644
--- a/fs/ubifs/log.c
+++ b/fs/ubifs/log.c
@@ -702,20 +702,27 @@ int ubifs_consolidate_log(struct ubifs_info *c)
 			goto out_free;
 		offs = ALIGN(offs, c->min_io_size);
 	}
-	destroy_done_tree(&done_tree);
-	vfree(buf);
 	if (write_lnum == c->lhead_lnum) {
 		ubifs_err(c, "log is too full");
-		return -EINVAL;
+		err = -EINVAL;
+		goto out_free;
 	}
-	/* Unmap remaining LEBs */
-	lnum = write_lnum;
+	/*
+	 * The remaining LEBs still have nodes of this log. Atomically replace
+	 * them with padding, so that the log ends at the new head. To un-map
+	 * them is not enough: after an unclean reboot they may be back. Start
+	 * with the last one, so that the log never has a gap.
+	 */
+	ubifs_pad(c, buf, c->min_io_size);
+	lnum = c->lhead_lnum;
 	do {
-		lnum = ubifs_next_log_lnum(c, lnum);
-		err = ubifs_leb_unmap(c, lnum);
+		err = ubifs_leb_change(c, lnum, buf, c->min_io_size);
 		if (err)
-			return err;
-	} while (lnum != c->lhead_lnum);
+			goto out_free;
+		lnum = lnum == UBIFS_LOG_LNUM ? c->log_last : lnum - 1;
+	} while (lnum != write_lnum);
+	destroy_done_tree(&done_tree);
+	vfree(buf);
 	c->lhead_lnum = write_lnum;
 	c->lhead_offs = offs;
 	dbg_rcvry("new log head at %d:%d", c->lhead_lnum, c->lhead_offs);
-- 
2.53.0

