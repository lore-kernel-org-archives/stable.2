Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735148;
	b=ddEG2VUutldTL9mzVqhclnHYm37I58AYn1H/PYCyZkCkNxyfVXDAJrXgiwQcCdyubPT2
	 Cx8vUS5jCd9MnRl6ldvn9HdprCqr3OmMpbDuQgghbz+vRrbbOCo/nmykD6iY8lhwML/Dj
	 yHkZfzevC5q8ccHhygvMmYUsYfO8LWtDk3/+diAkX+tYTPegnuqvcG1G1fN1AzZu/p02k
	 F0NG2HIHzWjDs0rgvwpod1t8iJmFau3gBFXmDF7f8p2dQA1trLEopiCc6B+Vp9iQ6AyIY
	 Mi0UflYEl2X1BPiQ3EN8mnq2uKQd7/xPW+2DEjfpydXGbOVPndkivKs7c9uigG/aYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
	b=VYDkhERI3kEV73xPKmLhi2+V4KEncelGrTub7TXKm3n2/hPJQ4iAim1F4MCKhSMraMPe
	 HoWj7ryF3IsdilPN/D4Lfm2Xj3A0wVzEcicsD3enbFn+VJWR1zzsKKU41WuAKslaYgDpQ
	 J4drwafWstYQRghJQ/BscES1ZXjZ1q/JVpbS+74IgFLaMx3Bmz9FyHSBNAcWIciQXc6Gg
	 BCw1y/RtOkcZIEt4JEOsZICBjNNI8Iga8xM73rWAES3gvb1IKN7+L+bkZn40JQoGGJ/sV
	 70V112Y+8Ux7eLAsJ31DldGzTs5hNjQUNMwauqjxkRCoHSDUMWNcjvUO095WU5SGd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnURX1g4;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AE6606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnURX1g4
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1964769a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735147; x=1797339947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
        b=KnURX1g4KuT4A8nej/jPPCEgIIq9rNSeYiBNAYCftXNwU7OAWo35MmM66rQ7qa5zEP
         8XZnxQYkUxy9p8NznjAKPRyjIcdc4uqbCHkegA9nkHgzy/oEYj5dp4z2q2tMzAuS0iPp
         yh8UYj7Nzrg9ExBQMnSArXf30C3aerAYSuq/Eb0GVPhSCVQ2V1ZGCjx39JB65KPnr3hM
         yf/IfZKCbjXKLO35dXfJLwN0MpJoR9YwLUc3dKvAPZNyv9mtYDSQZTPXpyKV72VYB2Ym
         3O9jF7GUSY/0eWPhKpAJoDPe31UhUcL9QwS1dmmKrmQV6Zfq7EPSg5gLs0y2kFA/ImAV
         0WDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735147; x=1797339947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
        b=IPNJ/sKnVQMZOtKgXP1d/sTnboRqoCSufsAOL0lAwVgDyIU7+DUZWc9GH+fc78xdJP
         zGfeemL8D2FXrO0/K1MmXh2DzvE03bzin2Nv0RmvFgNM7kKHFxO8UKfyvGG5jgFzJ3SJ
         KRLEAiHDJEj7k2QLlCX0HWjnSbfVd03cZpZkacJmZgHdGj1D7HbDn9PZA5QQLwN5T97t
         Eh5pJHIL+TWmZnggwadJJcEOF30UckpdvIdkYJqr9uFCE+C8vg5HX7yeQe3OPpeNk3RB
         SzrtfbWx/gcKd/ycGNAp0Y+5atsi40QfRXxNpyh1rCKyfg087DW0Mimyp3uCRoHBUp1U
         ULGg==
X-Forwarded-Encrypted: i=1; AL+hErFjG63c3LwO06FKUCMO9xLvEsrPpbOQxXPaEkMjpRetYjgNPNkB2H0eKZqWuDjfPIHePGDxmbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR9No9UDAaN631tvbSm/tpsikxjqgt2/xaLzCqe3kJ8w/rIfpW
	ox0hZOmNi36x6S+YzHslWvTvsJWItAvxRQ6BM8jwnizP1CysbKRt+JNJ
X-Gm-Gg: AZFdTZfFJ5RjjP5+d9BbvabrocWynH3P9xFYm2C/QqBuZ2OfqLQddzEbYNF5Wu4dJiW
	jAX+4GK37oyTFJD67JUQJTf1pAH49WT3cKaKGNJoG/hqbzxbtQ0oCrmR5u6MHoSlZYZBk3OvEfL
	NWxN8U0XNFnRuHGTah09cR4shH7IHdhR/i1bDfLH2XlPh6g9CIFYeZIvdrq+gcJ0rGwlilTR6DH
	9xCBEnrJLZtU7hLOnvauThDdbrZVEQCsQApyfQ8JycvmGhNvYgTm8b7dzILH9YEQHFBJZRlDaUy
	7OnvIR7r5qPDr/ZLwNFaLa7Y1IBOvG+wWelFPn5TZO9D6AmEb6o/npRdHIVz/W9icFxRil8raiK
	MVh3iW0om4gi8jIBpJkw2u4b1b+WCz3LNDoApRVosaYOYbwUQStx8JTxaGgt/lIvcguUPozEuIT
	913SxpEj25l9WOqqtmOggx4Ehh/6c+SVO+2BV+2K28/qJDk6M8CdtFeu4dohZiw+k+tBViCUavd
	dnWW+piWhiajva9VViQeKYV6XAfKAHRq/cNNHU8fIqQNVwPlPR/rWD/+DspkSM4Ve4ynptHQ44j
	PPb/hTcgYRY2oB3xT/1M2/D7XVzByAma4CzKXGy1+Eyz
X-Received: by 2002:a17:90b:2f06:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b5e0650b2bmr13006981a91.66.1796735147290;
        Tue, 08 Dec 2026 05:05:47 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm6709645a12.15.2026.12.08.05.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:05:46 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	akpm@linux-foundation.org,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ipc/shm, hugetlbfs: fix size overflow in newseg() and hugetlb_file_setup()
Date: Tue,  8 Dec 2026 21:05:36 +0800
Message-ID: <20261208130536.291507-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path allow shmget()
to create invalid shared memory segments:

1. In newseg(), hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0
   when huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with no
   reserved hugepages while charging ns->shm_tot.

2. In hugetlb_file_setup(), unsigned size_t size is assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and size > LLONG_MAX, hugetlb_reserve_pages() succeeds
   and leaves an inode with a negative i_size.

Check for ALIGN() wraparound in newseg() and return -ENOSPC. Also check
size > MAX_LFS_FILESIZE in hugetlb_file_setup() and return -EINVAL,
matching __shmem_file_setup().

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Cc: stable@vger.kernel.org
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 fs/hugetlbfs/inode.c | 3 +++
 ipc/shm.c            | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f83c85caf874..023fa25af383 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1531,6 +1531,9 @@ struct file *hugetlb_file_setup(const char *name, size_t size,
 	if (!mnt)
 		return ERR_PTR(-ENOENT);
 
+	if (size > MAX_LFS_FILESIZE)
+		return ERR_PTR(-EINVAL);
+
 	if (creat_flags == HUGETLB_SHMFS_INODE && !can_do_hugetlb_shm()) {
 		struct ucounts *ucounts = current_ucounts();
 
diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..cb7b480a3a42 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		if (hugesize < size) {
+			error = -ENOSPC;
+			goto no_file;
+		}
 
 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
-- 
2.56.0

