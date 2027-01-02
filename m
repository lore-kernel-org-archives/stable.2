Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870400;
	b=0DxuOME1z7/iuWOX6Vpu/3f6JPCoBKk9NWE5FT6tkG8tGJ2CF2+ST1igUjDYnqwvSiw1
	 8cK5pljTQ84mxIOa7mtz0+LLcXZl2ZCRgDPVLcbYvRd6i7IS6KXYjkZPVkrZ896tJAjot
	 TKIUmGvrGmVTp7Mpi4yOR6UjCZp+bO7w0/bHMlO2z9DAQQcT06gdyUTkcSy5mOBvq1/ko
	 q4ZbPvQwyfx3gp+xIZw4vhiF/WVl+qqQVzdYn5EF0QUVgFFNQQ3Fj6GrgiTctEY3AzB57
	 ZB5Y2yqjEtQLiK2PQVFLQ4ppGs8xWSMQ7Nc67+SvgLMDiYcSlwZHzuEAbCJq74G5ZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XOdoj7ax80d78kUjah9ucTTSa3H8CzjQtehRYfT/4TI=;
	b=CYMu0v+Sr3VKkXGJXyA46r2Eugpuyi3GAv+MUYY8G0qm/zdaVtAzdkldnWBvn7Wwuwc2
	 KP+u7R6RXUXVoXZ+HQhmtFfqIgbADf3xuY8bDNCkY5YMHO5FQ5dE5ki2pv1r029YHe8FI
	 uQ6paX02IxXqDIVZRklNwOEe+8PZXDVue1Si/RzLHLKBW9oUQQlIydO3+OheH2LoYGNjQ
	 013JVRvoHHQr91EyAOTh+0eU7BLvUg+nke5Xti76HcNwde3O4+qLn9xA/uLudhI+0ip9o
	 TDXr0JW3zfZEzHJswtY4Sfeszn3PMQBc5flTuZYeLHd7APMGc11FjtXGs8g3lsoLNEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvwGX9dj;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50A4606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvwGX9dj
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f84129609cso11986735ad.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870399; x=1799475199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOdoj7ax80d78kUjah9ucTTSa3H8CzjQtehRYfT/4TI=;
        b=FvwGX9djgZa+JC4e8OxkBJo2Dh9Gz25i2o5axiu7lwN8rYCK+CbUubahev7TkhmiVc
         3tZYPJaChxCrsy1RPscySF4bwBLA+07UJZCE9cx5erd0u383G2l/ZPXNs3D5Z7BrIHUg
         5J8pt9QtNwrzAK0m2DBaAVDJQKO4ZSBQ7gdPYJsC0STlSjsSVKEEQwt1y5hnBMRX8hmX
         EPa4q76KyJW4m/9/6AkJ9YOd8yEESMy1nDxsti0OQMOM6WWXfaBeuGQ/aVc4Tgc3ZDdG
         8dpyhz2auDzYgBtSpbyweuMz8xHhtl6NRnUMBuHrYwP5zgvShOffnP+f5zJeUMbe8aXY
         lkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870399; x=1799475199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOdoj7ax80d78kUjah9ucTTSa3H8CzjQtehRYfT/4TI=;
        b=g44vt16LZrGEYyUJ4nVmM3oVihinjt7SqkxLO5br4CtNwAiZfHPQvXqpzwNTPdKpxa
         WCqhyg8MFD9wnAKI0zhP1mos7lMIWTHRRiGC58L2MbvkBH2z8mVuHF/pAPU4yW63n06c
         Zn0q6kMyFheq68JN/OApmel1IgpFj1kyAJQeKFfD4KEj8apOMUIvxcjCFoIQ5E0dHzZb
         4WwWR8IEnNqchLGQJtPtKWJKc7xFq1dBgjBTzknwGeAf7GHvr6+RtE3gCJ9sAP9RB/wW
         nkihayLbt/zj5akaJM7XadxRLp3y2mMHErFoFGZzvCTKE6ks3pXz/Ra35IoMFXk/zTh9
         0WQw==
X-Forwarded-Encrypted: i=1; AL+hErE5SP5DYHchXDdlUSl8VwS4MMkpuZ+VQ3TcnHss4qTxNL0w10CXBapgaz/ELHwe4Qy6Xto3EQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS8Zj6kKm2ic9n1+HcPYIjo2H0T7aBN6ijeDW2ntptxBzXOJo3
	z0AO79gpdcoYb8HDN05k4vE6f6Yi7+jhAJSt5avO39JsuzKjeB17l9aV
X-Gm-Gg: AZFdTZfVxrXFvUy+eduh5iJAwhB2zhK9JIEhsq8oeJQiKjKiItqPEBdPJDYMHfLupwh
	5oreZidCefC9vxoQMuUubTAzykUdc5o0T9T8U54yCOkWxzVIoE+GN/PyCtvT5fsDKK7/v4r6wxR
	ZMrO6i9zS6mwjd9NsN/9PGNIZkCHt9rXuFTyunzd18eJ8rtRExdYgXhcexTXvWvMgUxVbUZvImI
	5CBWdbw9jwDG4GFRfIzHHgp88uZEr/vNJyZVUSmx+s6wbU73eRzO8a2QhwOx5l4OFDY+mhZ1Fsp
	5ub3LV19cAqMUYWb+cV4hZnP2q+aPyLwUvafo3vQAfnR+jPeyspY65GiUo0juBbWPS6IsrkdXfQ
	p+qiMV/eyl+QIiQ6iOmI1vKPNi0kVKHxOYOYdtZ4zmDzTX+38iz3qovEytRAwV+as1nFZge9sKW
	Q5PD1o4So+bFM7TbNleVVixigSsZzU9JNRa9X9+/lqw5nsiGTnvVItjZxJ0RhuRikc+SMqmCSK6
	UTGgyobcAg1W0ULiBo5mCP7MgjjwYDocEwPVpS7bjmm35PioiYzvj3CRUFr+PcTclECt318IrOD
	tSDDZJFWOwkMkVX4AFaMCq0UkFGkmVbnfg/A4UOQpsrq+6cuE9aaNhiYDpT8p+KFY9Jy3+UjWPH
	ZmeUufjk9Znw/hMUHM9XjjxQmPPZ1UOM=
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr44587264a91.4.1798870399094;
        Fri, 01 Jan 2027 22:13:19 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:18 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 8/9] ubifs: replay: don't miss a dangling branch behind other names
Date: Sat,  2 Jan 2027 14:12:03 +0800
Message-ID: <20270102061205.4041-9-zwwe1f@gmail.com>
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

The garbage collector may move the node of a directory entry and un-map
its old LEB before the next commit. After a power cut the index of the
last commit still has a branch to the old place. The replay knows about
these dangling branches. When it adds the entry at its new place, it
also removes a dangling branch with the same key.

But it may miss this branch if three or more names in the directory have
the same hash, and so the same key. fallible_resolve_collision() starts
at one of them and looks to both sides. To the left it looks at all
branches with this key. To the right it stops at the first name which is
greater, even if it looks for a dangling branch. And ubifs_tnc_add_nm()
looks for a name which is less than all others, so the first valid node
is the end. If the dangling branch is behind it, it stays in the index,
and after the mount UBIFS may find it instead of the right one. Then a
name is gone which was synced before:

  UBIFS error (ubi0:0 pid 1): ubifs_read_node: bad node type (255 but expected 2)

So look at all branches to the right, too, if nothing is added.

It also takes a power cut between the garbage collection and the next
commit. With random names, three equal hashes are likely only in a
directory with about a million files. But the hash is simple, and for
alal, alba and baal it is the same.

A model of this function, with all combinations of up to four names,
goes wrong in 4477 of 22376 cases before this patch, and in none of them
with it.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/tnc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/tnc.c b/fs/ubifs/tnc.c
index 2a9830cdb1..1380db5c66 100644
--- a/fs/ubifs/tnc.c
+++ b/fs/ubifs/tnc.c
@@ -1009,8 +1009,12 @@ static int fallible_resolve_collision(struct ubifs_info *c,
 			err = fallible_matches_name(c, &znode->zbranch[nn], nm);
 			if (err < 0)
 				return err;
-			if (err == NAME_GREATER)
-				break;
+			if (err == NAME_GREATER) {
+				if (adding)
+					break;
+				/* A dangling branch may be behind this one */
+				continue;
+			}
 			*zn = znode;
 			*n = nn;
 			if (err == NAME_MATCHES)
-- 
2.53.0

