Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184922;
	b=NqBXp0NM1WWSEy5nTTwTSLvhO+6OTOLpWVspJQPlGIgvrOB60HEIYuxr66XKk7am/3JT
	 5FXMlWcPON3F1jC/h1nqG9sorDB3tOCb0161UAIspLX72m48uino+XsO0fT5Z+uXbO5GM
	 ol+wRH/gY6tnqcc15O3zi2OVPx3hDfngUwI2OXMHs0wq42Jg1zeMR3lsSIDovdDyI8o1+
	 W6QCEIxPPt1W5psLGuqcJl7d68vxCXcsbL5K3y8NwNIQtadYTlEsVMpj+mBW1jA3m82vg
	 xiP11K1HPgeeyB4u08bbZLjbYjePuYCnF/ZdCAG2jhCSoOI2ze3voY2xZe1J/8ktSzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
	b=QoidBa/ib5YUyZRIqb8CQBp+d6NMpVR4SAnmTu8KP78E8jJ9ZaBkVpW55oquKv3pOXsh
	 m6SsotfR28VwF3Qb0C8JWlhZshVuMAd97z+7lRXzd4XrmaXypXmmnO2e21dkuUqE4l6Ac
	 wCGUIpTpfDQopveJ/Sb4sd89DmS4ITg89O9Ubp9j9QAbIyIUhJb7LcMNwm48WJ0dg6n4O
	 Qwme0Q/+AqxCrZ9x//QuLkJ9g4XRvHvutBU4K06YHejz8chSEuqhRQV3J6QaY3l3334Zm
	 KnJyVorEk9lNuP2AwSXqrR7iP7qqe9lQf9wftOmUCvF6TwA+FR2wULpuH1p7Vl2y9vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30350606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30350606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b563e32936so8165389c88.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184921; x=1796789721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=uS6K4w6loct/565pk3GqST2ZEzHfgKPAMFIz/fNglPfbhNbUO3ChPVv7xg3OaRrjNi
         OSgH0WaHkKJpmytER9ufpwBRALn4c1FP/ujAHtiewVxMKqj2Y8DGksQ5nHSVdzqeu85q
         vGChjTPjkTngSb1xTE2Kumc1ewQ03eyH2wELr1PV4oaDdovKnbWB7rx1G//ePO7t9O7R
         GIZ1q3MqsDio+Ye25cYbTVcjJY2VnNl6s6eh6ylsPazwWsyU1DyPQaQRHTopyQfGtDjJ
         iulF265nyiRV3rXeLh08SqL1RuCzr56bZ6TjcWYHI3k7tfEhi4JcA6vJShGqO4Fp5N9A
         ZoVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184921; x=1796789721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=WOIpZXwNT9AfMdjB/EvJ5xVjUKlbO1vATjz1R2jFpa0N+/wWW6n0C7PEuB5lQdgXps
         7nXwZpnTmUD36c/kY66v4AcnFfurYHrSrS1J0S5PU06DemoT4SCbzxL98myWB02I2NeV
         CFaLrwMjptWgZHU865fuSIOnnkF20L/kMd3EXgvCzZGFVHdPap6UU0BLOjgN5NjWcCs6
         Cflnr/dt79x6P2Bz5hteprd1HqiJseuQ2xofgglmkrFr5+vo9vMdIzP1CCkMfXoiu7Y7
         cHT638W3+gMePbuCRQ3Lj9TTecJ6gmffs5UtIBldRxnhygPirQDYRbmNgs54Myt+r818
         bT3Q==
X-Forwarded-Encrypted: i=1; AL+hErGWO/Rm2kFJyV7KB1LJxqf5xR4sEAr/46vD1+nSIrKSXEkeJLra0hqgHhfUA5y+UdcYjEPjFGI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2EZXR96u8+VIeDgdmWRw0mYfk96diOM20U86R/8z+ktNp/rbr
	3bJoiElmy5gCwpVZPo+C8i6SvfYGoWsGkAlXEF/yU42Vx62B8qHTPCKXB5S0zHnk+vv1Kh5s
X-Gm-Gg: AZFdTZflu83F7Cu7n8yNVhHnhcTGFDfczJUa6YzBkqSa0skwlFgj3x1Eccn5w18t1kU
	YSliQIQojpUBGucpNWkUoM+erMfM5q7NPkfgUirsl8XAFNKVjgnbCto8q7GjfJ3EHepIq0/jm4L
	eXNjWgFpoAAmy6mPuKyp1RUtGm0x7yVkabCHPWJyDvw0k49Lgx6lrnNcaXK71c+0E5QjUy3jdOZ
	mfx9xnzC/WGVU2VEpG2/vEa+X7BfVxKEldMUQQCc7Kc7NE3ZkRW9sgeJpF064zeCrKGm4Vrmwpz
	fxe+4zpplNy1R/KyMezDWUPv9GBkGO5tEhELqlX3x2EGIV6XYWBf/pGZBlGPMxjp8HlXbbSLnQ/
	4282NRGCqkmR2UdkaPJHvoMihC4oUYR8Uyst/kRYBXn/ZaA3SQJQY15Amtbo1TrVDRsBFplqoYc
	WKdMWNo+qSWxc9YDVtXMS8F4EnlRQB360pCW4J94d/i2e1O7Qs6+SLUqCNwq6DBVQE6wl8XbqBf
	484PfFuVs730QOak9d1/VnaWHHMX467EvFB/8wRWcucFWWPKRsjwEbp8RYtcs1/6hxzybD1U+sL
	+mK1LH8JLnJWGMPxVkzvRf5ER9IsqwgqcYuXuUmYSD/uLvdf+DENIDIJN0yua8oN1sbH4FthdBt
	5WqD7
X-Received: by 2002:a05:701b:4583:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b5569101fdmr35904709c88.29.1796184921015;
        Tue, 01 Dec 2026 20:15:21 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:4424:fefe:cb76:64c2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm35392111c88.7.2026.12.01.20.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:15:20 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Subject: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
Date: Tue,  1 Dec 2026 23:15:07 -0500
Message-ID: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In sbitmap_init_node(), if init_alloc_hint() succeeds and the subsequent
kvzalloc_node() for sb->map fails, the error path calls
free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.

When a caller tears down the enclosing object on failure (for example,
scsi_alloc_sdev() failing in scsi_realloc_sdev_budget_map() and calling
__scsi_remove_device() -> scsi_device_dev_release() -> sbitmap_free()),
the dangling sb->alloc_hint pointer is passed to free_percpu() a second
time, triggering WARN_ON_ONCE(1) in free_percpu().

Reset sb->alloc_hint to NULL after free_percpu() in both
sbitmap_init_node() and sbitmap_free() (consistent with sb->map = NULL),
and also initialize sb->alloc_hint to NULL in the depth == 0 early return
path of sbitmap_init_node().

Fixes: c548e62bcf6a ("scsi: sbitmap: Move allocation hint into sbitmap")
Reported-by: syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4138704b4276d9a57251
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
 include/linux/sbitmap.h | 1 +
 lib/sbitmap.c           | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index cc7ad189c..620480e33 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 static inline void sbitmap_free(struct sbitmap *sb)
 {
 	free_percpu(sb->alloc_hint);
+	sb->alloc_hint = NULL;
 	kvfree(sb->map);
 	sb->map = NULL;
 }
diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 4d188d05d..59879e27d 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 
 	if (depth == 0) {
 		sb->map = NULL;
+		sb->alloc_hint = NULL;
 		return 0;
 	}
 
@@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 	sb->map = kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node);
 	if (!sb->map) {
 		free_percpu(sb->alloc_hint);
+		sb->alloc_hint = NULL;
 		return -ENOMEM;
 	}
 
-- 
2.56.1

