Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749014;
	b=NYPJUMePiiURaT/Nd5et3c7v+hsv6oQM6PFj/QUE/h7DYJ3XVYB6eEv+oTk3QfJhaFfU
	 c3+eL9/C7aFthCqp4w78gXIIgbe8cquRxQ3/2lTKGzBVHXywbg7MVAi8/Ekjj8Bfrv9so
	 aQ5VdrZZDgLIXgKW9cJ5i60Fg5cNJXNxGxYwRYaRswKoXQm4iSsZds9onRAfEjnkS5n7M
	 nipNokGXMvYpxVveEu6liwIPt4ym64wXtIDNHx8djdCJIoJEhNNWSwnIp31O4eOQAx8uy
	 b26LNG9XCAUYrvw7VMxeZIIjcAZtfJk5EVKmUjIHQXMtEFE/9wNUBYDx9nKQb4tOZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mMH9DkcrCItBX+a9AupW6kWgXvSOmAPYyf7KGmYOfUw=;
	b=34Sy1j29gitqZfQiR+UCBe6FOB0lwzG2J8f8TH1JavJD/VS0yp8ZkuTSP4bQ4oOIOeFf
	 behOfUKfKOcVx0a3WAeq9aahHjp63WuooZ9Ay1jSL6VmtLU7Pa3iaYPpVO2z3zAmH5gl6
	 ep7ggkwDCH2QkqpUi0auIMmjDx4c0lBtJvr8TZJMIxzd5hLkGkfq6V9zU40YJuWgZBSyT
	 2AG75yJAEYW5FQA+GDbpsnvuFWpW2npNsJD8T7cX9QLmuCUwEIQj5Isn9ifnWwGNwV8LY
	 NFQ/4LXNXUXyuIHCV0bIP095nG15bMPHGW/XiThNQQSnjeVvXMT21Qm7MTu95TMZfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFXxf+6R;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE940606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE940606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFXxf+6R
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so11130540eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749013; x=1799353813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mMH9DkcrCItBX+a9AupW6kWgXvSOmAPYyf7KGmYOfUw=;
        b=xFXxf+6R/Hr2jPYUk/3dNyEe9BWWaUZkkZpTIUU+2N1Ni2BKIn8F8r2apvPLl5v1zB
         cH6ZGcqTujioqunbMZFzkHQyJ1loMXbZ1VPzJXLcIk1gAMwB+WeE3n6ZrMCw/Btc5FYm
         hk0KOWCLqwbxMKAENhjCm5W1IzwGeRH8VJO2HoST0d2aI5uoABUuONMXdRAlJ9l9294H
         LPidstP7uTVyOhqJ09jnoHZaFvRn8BGROGURRUyfHIqW+IXzFOtBpVA6OlMtUyoZ6XsA
         ccbKQR7dDUSIia7P2oKYtErB31Nd74L4/R689gWaZwH/+vVac/UB2FaeoCpGEBzxlALQ
         UDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749013; x=1799353813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMH9DkcrCItBX+a9AupW6kWgXvSOmAPYyf7KGmYOfUw=;
        b=N9Gotv4aRjcZyjp7fGeWaxE6ZcP0beePkSpo2xYGoiJI3h5hrkAOo86YmqC6tTtNGC
         8Kxm91xz64zfVQsqW5FoBmKHNQ9xwaU0xtFuKOHz10iuM81Yev543ydt/JOvYPh614q2
         7kmtZGBmA2W+qJGVY1Mt7hgjCU9C/BVyEZ/BczJo/B+uWZUB0RPEmItm8YJ7dTndljD5
         sTpfdrxub24aEusRqDXx0T9fwDIcpRsxdcjSEaJtd4BTGSzuFcQ6rB3fNEW0hy9qRq+s
         aN/9If7yl0SHErUYGY5GhH2Wjn2iLTfH0KFTF1gEko7VZXL3z+fKI1pD1TehTZKVjWd9
         nC7w==
X-Forwarded-Encrypted: i=1; AL+hErHdDPLWIEUCv2j3HFHKFFzSWqP4EhPCZL0sHRUX121yj6+wFirkdE2WTrvrxNJTHyyel2ziYBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH9IOrKFGCkKYOAyEYNQkJ8mmPuhScrQlpLV42nTqvJDzzDRPQ
	AGei8sBRw69mAJKTwzj90bTQP7nMszsGHtUlgL7kp895wYCwRqZ4Q1QGuKO6wZK3iEE=
X-Gm-Gg: AZFdTZfqNQC+wsdvWutPk08Km/UEYQjV+3yMEsopjxPRdIv79K/xho1c/ILyvCDqE5Q
	clh3BSdH8OiusDX4uJH5GrgpIyvRM0L7N8YNmAIx0OHQFvfpXqx7ON5xRuxM9ZMnZqoaef482pd
	Xl2qTp1SFs2dfOP8lzEutNbHQ5D8hTLuVQYpxEHw9YQj77V5/x1mUHDIFwgY1KmODViLqfokc2t
	TwlaG/6XJXoJnZoz0wtjnlAmKy/mlGJ+/VKWbiWMw4kG5g11AYAaiZubQ3B6+kZSM7+vfDlkWXT
	dezD4E6jWEvc++kWrWCPEP+BN0Ngkfxhv5K4eL+c2ljRyVTu14HR4SVH7SrvK5sy7NpkTB1h+m+
	1B8RGKRJfz6EfmyA+QkrPnCZwQb9ORl8ttIpG4aFyMZD1SdVw/3EBFwqydUIgFaMw9bwHpDYOF8
	9qmmALv6UFkcIsKrW86Drp3lwg7GwdlLyvH8NQ+FFUwTiphOAkbs3HZZJiZ0Xjzy8CokHJ1mhLA
	E4CJipDlQfRXO7gsAO6HK6Sqo2UhijxAONKqJow0X5LLRAyYu8uVvSwS5OeBcyvUYryG9ziRlXD
	TWnuIvcS9QwyOCfv0p4jFhSD+MBE9B91rSI=
X-Received: by 2002:a05:693c:2d82:b0:38d:5ce7:e0a1 with SMTP id 5a478bee46e88-38d5ce804cemr18332300eec.1.1798749012591;
        Thu, 31 Dec 2026 12:30:12 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm95710174eec.0.2026.12.31.12.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:12 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] jffs2: cancel wbuf delayed work on unmount
Date: Fri,  1 Jan 2027 04:30:08 +0800
Message-ID: <20261231203008.3227053-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

jffs2_kill_sb() frees the jffs2_sb_info after put_super(), but a queued
wbuf_dwork is only cancelled by jffs2_sync_fs().  A read-only unmount
does not call sync_fs, so a write-buffer delayed work queued just before
the filesystem became read-only remains armed after the superblock
information is freed.  It later runs delayed_wbuf_sync() on freed
memory.

Cancel wbuf_dwork in jffs2_kill_sb() before freeing c, after stopping
the GC thread.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 fs/jffs2/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/jffs2/super.c b/fs/jffs2/super.c
index 81396a0..63a01a1 100644
--- a/fs/jffs2/super.c
+++ b/fs/jffs2/super.c
@@ -347,6 +347,8 @@ static void jffs2_kill_sb(struct super_block *sb)
 	struct jffs2_sb_info *c = JFFS2_SB_INFO(sb);
 	if (c && !sb_rdonly(sb))
 		jffs2_stop_garbage_collect_thread(c);
+	if (c && jffs2_is_writebuffered(c))
+		cancel_delayed_work_sync(&c->wbuf_dwork);
 	kill_mtd_super(sb);
 	kfree(c);
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

