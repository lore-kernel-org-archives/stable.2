Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709221;
	b=HD5ZtLeqjrya0rIQG7thVbZWCAR3Vh5IGzNLVkHNSDEUZLNfmE6RRYPTW4wthEcam940
	 BWsf5q6Em2HOzbEKGNWKQ+p94OG4tIVbvl0MB2CdqjBvn5IVe92qfDqoLZxa4PymsxkTl
	 92GR320ibeqsEc1GQx/33SeYaOcXYqkPufPAs6nVG8YvGDutOJe6InX8M2JYtx/S178v9
	 uVnXWLJusGGY+Pks9BYG9olyPkQ1fnGdk9/JoPcTd/VvZPMy33W4zKNHsE0u4Be/kC5JM
	 o2n1XseZLgCnsu6V1apSMomE7igWq9Z2cLMIfCBTa9dAbLWZCYmb5d8ON8AYP4LNtJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8zaefNHMFlSAivlcVWrhL3qwdf31Zdoa9xsYWjRTbrQ=;
	b=XRzZUucy5VLBdw0hZ7wgZxhoLky9XA/Jx0xKFRDEQcQyL4jlUxNwJ/mZYx792b2PLm0S
	 aNJhwNSKLMOcsHFkoK1kPlPmm4OFsRS1ztOe4g0jdAYApZZBxGjI9FHhvamwZh7wAY7iw
	 2DcanqYd7BwB53FjJwgfX0e+J2XlXgtIq052R8hYsCgEkueAJq3GzCE6n0zTr4q1u6inL
	 BgY0MATZEitx9nrL9xLPG/l9rZmJrVHkns+VHuvRsHeP6sDb4g9PLKbdaz2BKE3bmBBb9
	 sEEYmbDCPQbizRkpffHIPmzFOMabfsaK67V7tMsX6eM8sDMBho4BPU29W9Yk0m8ohxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eShvqIbF;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A10606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eShvqIbF
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7309e15a4so64459625ad.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709220; x=1799314020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8zaefNHMFlSAivlcVWrhL3qwdf31Zdoa9xsYWjRTbrQ=;
        b=eShvqIbFG1mDkiYUDqwd1MVwLzNsF+gyc5Rxw6m5EuyXO+uoeVD4fSFpkEoapMoX/f
         IRgA+7zGkMe0ITjFgDO1TDtq2OWDYjw0qrS/tp8te410XINtxLMxGHVLXo44I6v7bKcu
         rDbhQ+VPWhDJ7zEpd9/w7lSGYZn4zvkGuxjReG/GhFxrIZUdknPlhA9LpsvfCcoa8/mT
         wozhq2ElKH0pcgP2gbLfvm3qXy94eHkxPcQn8cvIQizq3U5z/DqzEqT0RAqulsd8uVdj
         SFAqK6fsltA1HgbMQbAp03TBVUC5UWFZyn4Dh7IIB49C5n7kMwRTo0hXyXqvPhjOuEXM
         t8DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709220; x=1799314020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8zaefNHMFlSAivlcVWrhL3qwdf31Zdoa9xsYWjRTbrQ=;
        b=bBEmqSPg0DG/ct1MvOwyMhy2EKL8JDFN8fhUAAmis2LUiDWTBDZ5v+riGTFvi6LhcN
         UPLJQ3vFOmiVt75apgrAu9wnTqnjUlSzQcHCjwNki3u/DL69iyUnmafATefuSM6BmEeN
         slFftPS7j6v6WF/O0+sYQEEV0g4xykxn1Acf6FLlCB2nRQelhwYBpA9NSORdGXd9691A
         xZsThoE28oz8PF1j5OoxB2ZxhIELt/PELV8fnYFqvZon4CHtUGwTF7BRNiDV1p0Z5ELM
         tYwrIB78KMtLmGIbbDFverW7TfihHR3GFIVu+m7bqVFhmcXTs3Brk8pYU54ZXKAnk4XQ
         wBow==
X-Forwarded-Encrypted: i=1; AL+hErEHk0GUacWnFUNOSwLatuMWBb8dzLp1pWS9u54QBC8Wej9ip4b7dj/BzJ6/jw5skmJ5cdDQfzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg/qYaxJRyE4ZqctCLEIEVd6BS9bGrh/a3uOYWj342q20m50iD
	lZ91GubqHFVJTxA6nKQOGg8Hv9ttgxb649Jqvj3Hw5dHQxRz448UMKtO6Fe4BaT+d5c=
X-Gm-Gg: AZFdTZeqaWMUTuhI/IZg4Y6zfDuzQF/FB3LjLwHnvlxmU2KEPkhowe1H6deYs/HxSOa
	EV7ecjFfxFIRYyoydaFix6HwFGZx2jMwulew8gJQxazA03CIa/w/Wx6qhDUAxmhBZhODtldbMTP
	J/PqiHPzYGbuv7N4K30GqyQJg6XcFLF0x4MS3DEwYy6Ptj3aACwvIHo0qPxQF6Uxqfa2eT+R6ml
	FQzdjoTHQZkB9dk+cKG05RW9Ysz57skCz1Ehp9kaQpy40Nyp722CP0DZbhYM410K/sWlOvTwXkb
	bNWAc8GVkP48Zl68kwp1du4P9zto8wtNMmY1g6AWi9LEcRnkuZ/X6I1BtP5hfwcWnknHw394n9j
	4UC+t9JqEIIAGPqHn/znqHdV6zBrP31mihcA+J6DivbCaOgsYcUdhH+DG7iuaPcD2oevmC8+zH4
	34ku3ptt8+tqhgBfLbZgRbyG0snD6lBRf5BDmfDTV/Vxf826TEBz2Aiah2YLvPfXLGVwi6Z0HI6
	OigBwolxqIFvoms43tiYAX62f0TlKbbYL1R+T55nyReb9CiWs+22lOnV/oVL8YBomW6aS7XdQol
	9Ib6+RHvkkF75KHzDQ23wp3UPqZHYtiDyKd/OlEnwFKTb9lMjDllanfC62mLv17lxam8Yl4uxjv
	myN6WVaBKip/WTa10X/1fkcge
X-Received: by 2002:a17:902:ef12:b0:2f7:6c31:2784 with SMTP id d9443c01a7336-2f77233b4b8mr238628855ad.25.1798709219675;
        Thu, 31 Dec 2026 01:26:59 -0800 (PST)
Received: from DESKTOP-9G03TQP ([122.167.101.79])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm201875145ad.3.2026.12.31.01.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:26:59 -0800 (PST)
From: Avishkar Lot <avishkarlot.work@gmail.com>
To: haris.iqbal@ionos.com,
	jinpu.wang@ionos.com,
	axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	Avishkar Lot <avishkarlot.work@gmail.com>,
	stable@vger.kernel.org,
	Claude Opus <noreply@anthropic.com>
Subject: [PATCH] rnbd-srv: validate zero-length requests
Date: Thu, 31 Dec 2026 14:56:46 +0530
Message-ID: <20261231092646.1295-1-avishkarlot.work@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.1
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

process_rdma() allocates a bio without bio_vecs when a request carries no
data and takes bi_size from the message. That is only valid for
operations which have no payload, such as DISCARD, but the operation is
not checked, so an inconsistent message leads to a NULL pointer
dereference in the block driver.

Fail such requests with -EINVAL, like the existing size mismatch check.

Fixes: 4ac9690d4b94 ("rnbd-srv: Fix server side setting of bi_size for special IOs")
Cc: stable@vger.kernel.org
Assisted-by: Claude Opus <noreply@anthropic.com>
Signed-off-by: Avishkar Lot <avishkarlot.work@gmail.com>
---
 drivers/block/rnbd/rnbd-srv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/rnbd/rnbd-srv.c b/drivers/block/rnbd/rnbd-srv.c
index 1c80e8fe02..abd2d16aee 100644
--- a/drivers/block/rnbd/rnbd-srv.c
+++ b/drivers/block/rnbd/rnbd-srv.c
@@ -158,6 +158,13 @@ static int process_rdma(struct rnbd_srv_session *srv_sess,
 		 * For special requests like DISCARD and WRITE_ZEROES, the datalen is zero.
 		 */
 		bio->bi_iter.bi_size = le32_to_cpu(msg->bi_size);
+		if (bio_has_data(bio)) {
+			rnbd_srv_err_rl(sess_dev,
+					"No data for request: rw (%#x), bi_size (%u)\n",
+					le32_to_cpu(msg->rw), le32_to_cpu(msg->bi_size));
+			err = -EINVAL;
+			goto bio_put;
+		}
 	} else {
 		bio_add_virt_nofail(bio, data, datalen);
 		bio->bi_opf = rnbd_to_bio_flags(le32_to_cpu(msg->rw));
-- 
2.53.0

