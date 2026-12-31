Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749099;
	b=krr0hHNybKIv5qN+Jj3N/xCWtDDecB4bDy1qcXgAtZfzajwHcITYElJi3jWJQIWMOjKm
	 uzSRMlPBw3bY/VFxxdyGS2wq6dBmTdaiR+yGNniOrd5juk+eaXSyngTza7vFzAm4j9sXa
	 0LqvV7K+2DQQbAy12VPGSgA4XVQgYAfQyslixIAS27DqiHEyhqHG1To+UWSgL6Jd++qLV
	 jAfTcpgqnC+YGqZHavry/ze5lkm1ssXt5Xj2zD65tCcNIjBWUWfQf+ItZJKkk7/xx3jgn
	 P4pFcwWMKRts+qnx9S/aNKZlFrf896IFXo8NKYErXxaqn6VWtz8kdbIl6Io4H6IX4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0exNgox3wqdVH6D8dP+99tBa9AkkvXbj9E7EmSLctHQ=;
	b=qPpmpdYT0u1GZO2XUmw4rd6ZcaQ5BkqkKf4E1TKGQlMYktIYoZ98/6JRp+1CcbNZKcVx
	 TnZj/GoU6BHQhUmXduEYc3zGQr1aQ9kvJXj9u8dcn4870FHg9QXuzqpNfDKdSRFPEBToW
	 mNJtSR2MQjUdU+x32wd52pL9NunZbUcykiL5oE3oQiG1UQSkygk24RtsLB3mzVQdFlfoQ
	 6w+dg5e/rOPoh9tgpD7CWDuL/AoYvGH6rtXsFidCmr8kTXZzr/9JfC0XCgQ1wy/VxWmAK
	 UXjSVYRqsK8lmu6UnfsYUoijtZIldOhge3vN8VdtQT1PHvjXfgqALlPHdr8h9T9BIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFsefBCP;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37018606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37018606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFsefBCP
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so14017143eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749098; x=1799353898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0exNgox3wqdVH6D8dP+99tBa9AkkvXbj9E7EmSLctHQ=;
        b=oFsefBCPeyGND2bk/wnkMFPH2vkOq9/q0lA8ayiR9lYZN3oYltfl2v8ZlszqLjJtqj
         GpSB5eknRTlg7LOVGPN4zbgs+J5ZIfmNSesr9E4YbTtRXJXmWS7tbFMSu06p9Km8BeaJ
         wC7pHhLiaRvWNbuNDAJ5kTeLJ75u8yHGQ4ua+vYnhznWqDlHjBndzrHV9HUiKfwSU/9f
         iAuqiVp5VjeyJuczXVkgJjhmDV3dp69nvCMyXk27x+M8hJZEo9YufWMWWvAGVALOT4fJ
         oGBbowWzwApWZ20fGipgUwsycA8gNuAzPdn0KnTuKyiZxCiyv5Yg6TjaKbzeTSb80eBK
         +ntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749098; x=1799353898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0exNgox3wqdVH6D8dP+99tBa9AkkvXbj9E7EmSLctHQ=;
        b=Uldo+y4sFGHi0NXSEEn788x83g0FdoyoXULJkfWJqoGrUtUTTVFaLkm00b1Bncr+Va
         TP/vbX4FSAgPJLMsjr52bvj7jkDo5BOsGRyxQvIysa2vQDnxkWUXK8mBcx2JwUWk4MV2
         7IqfZ9C65mCgcORh1dREq+4g4jDUTqeBLMQfU6MI1+vfzVF9AGlDjVWiIVEiIJDg5etR
         QIPMnmPEvE2kEDYEBxhyKEdEzm3FmtpHZpAL5c/1fLdoydtM71dUQ1UpC0xFWiGToZSo
         K/GSi3dn7Jch2Tk26+xLvaN58I/+tykythOU7NioncGQGJMBUpD6tmQZOD4khp0mhpN3
         +krg==
X-Forwarded-Encrypted: i=1; AL+hErGhlKVMWSQHAiYcvCUAgSB/j/5PXLU6wdHKAsdl5FfCwQJC/RfjQAIBYhqRtDs5vdJPhINXPzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3XNzzhHPVoL7FcafzBeVezHYdrXfZowIyn8bo2FILOHPRnxMK
	XtPStOTUR+JGI39UALrznLVlcombEZwXfI+3Arwy30//XyQ6Xz1oeano
X-Gm-Gg: AZFdTZc2iwiWs9KVEzl/6hS/L+Lxy40L2ypWpscsE+fafGtdddFW6BvtA2GccKr4Lq0
	xl44Y7vaf614P7DysdJ60bCaCt/lOcRGfNtbkY3xvCwQ6BbzyPgqH0dJu6FkbQu7vmD8n81vVMM
	Xqr4X4l9BGl8qLlIo8UBGguao/bbMGbEjhpiQrPmSXmt1uGNh/hK4/Dbv1fgDjQAMfhHZKW4HCE
	H4wqp9cSZ+BtsWbu9lBT/0htWCQoKu54otuFLcBKVVqOf0otY2vSoQvNMFsudgu46cEskvMT54Y
	lsK3kX7uJjvsuaZ3mKZthif2q4NcIkjWFHBHzARPO9rluCz62rHDuvGBs2rJsQil0HYMqAX6NNE
	ZwOV2MbugscvKQ2zXC1uPMLtkUXp50CXacGBPdqFEz4vAI7JUTbvSZYFxpg03XQujPRknc2OAyP
	wsTTttuMEoC6V57TXfPWhjg49Z+4kTpN0BMi15MXILbmXVnUJuzWaUFQrcCpFq+bGwLE1P61NiJ
	tL/X9+Huzoc2yxihaWuXhaIY3i/qFYd37cDlR4ZV7jR6BrguEgiYqGrXe53L0TF0c6b5RDopy58
	IQEFZnHRubxYMmFQl5j+YT6sC5K6O/0Hshk=
X-Received: by 2002:a05:7300:a947:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38b2785aaaamr50268360eec.5.1798749098392;
        Thu, 31 Dec 2026 12:31:38 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm70368624eec.2.2026.12.31.12.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] dm log userspace: cancel flush work unconditionally on dtr
Date: Fri,  1 Jan 2027 04:31:33 +0800
Message-ID: <20261231203133.3228639-1-0xbeac@gmail.com>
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

userspace_dtr() only flushes flush_log_work when sched_flush is set.
A racing do_flush() clears sched_flush after userspace_flush() requeued
the delayed work, so dtr skips the flush, destroys dmlog_wq and frees
the log context while flush_log_work is still armed.

Cancel the delayed work unconditionally on dtr, and flush it
unconditionally on postsuspend, independent of sched_flush.

Fixes: 5066a4df1f42 ("dm log userspace: allow mark requests to piggyback on flush requests")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/md/dm-log-userspace-base.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-log-userspace-base.c b/drivers/md/dm-log-userspace-base.c
index 48daa41..886ae5d 100644
--- a/drivers/md/dm-log-userspace-base.c
+++ b/drivers/md/dm-log-userspace-base.c
@@ -335,10 +335,7 @@ static void userspace_dtr(struct dm_dirty_log *log)
 	struct log_c *lc = log->context;
 
 	if (lc->integrated_flush) {
-		/* flush workqueue */
-		if (atomic_read(&lc->sched_flush))
-			flush_delayed_work(&lc->flush_log_work);
-
+		cancel_delayed_work_sync(&lc->flush_log_work);
 		destroy_workqueue(lc->dmlog_wq);
 	}
 
@@ -373,7 +370,7 @@ static int userspace_postsuspend(struct dm_dirty_log *log)
 	/*
 	 * Run planned flush earlier.
 	 */
-	if (lc->integrated_flush && atomic_read(&lc->sched_flush))
+	if (lc->integrated_flush)
 		flush_delayed_work(&lc->flush_log_work);
 
 	r = dm_consult_userspace(lc->uuid, lc->luid, DM_ULOG_POSTSUSPEND,
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

