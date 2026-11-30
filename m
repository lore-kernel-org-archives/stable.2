Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063231;
	b=gIdtseF6v+M7zauruRW3cQNtnIXpnukUiSuMTBk0UvNhcl9haHK5mI5Oxkg2scavvC5z
	 32iFns9aBhkLOkmquYbWLtrXur7j1uwkJEpDJwMorfBZrokikt8cVJIPSVFXPSFuv8wi7
	 W8OnjBjcddZoHfFXWSB5A3K0QaBhhMd5kLkYtX4Uqfv8YCUK891QyGX3fvBlQa+5zMI7x
	 gU1px26IIoTYT1sSsvssbp2eJwhi3vP3Zhqf0mokTg3X2+K60yB37g64NKmXaFebHRmi5
	 a4gVKP80XCzr6rYfhIsEaH2sJWFwBL8ZZz0n5Iq/ilqb2691v9Lb3gSRzTWMOW6FQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SqV4Jv6wNfUGVd/YP57RFpsT3eJh+v6vOgo/2e6RqII=;
	b=b+R/VTVYQeaHwmLo4K01FdD4GV7Wah7xMiVL82kj8itYxfM91B+ztWlTB3R66/b8/xcY
	 AjbYWvTiEWH3wpoxPXe4Ri8Ye/we8fg/Aitqm0Ab8hwjasAWu0f/gyq7HKVS/cqSr9sNS
	 eum3j7ULrznvkY1dZKOBXKVcukrrIXyDXF8mCSDCgCgy3wgRbWWHwH3jUMngF3MDaK7oj
	 Z4O6y/t41noz5ikcM2O/2k83w0EFoOal3XJrWEhMTzX5QrdPRIB6M5BzWpMTHZfdPHqkH
	 MvsBKox7Svz15bxLX3wYX5Zu/Ez0794g7O7Q9CdQp3yMcy29CGDZ+ELFVJua+YlY2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=fKPR60Vp;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD09606A32A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD09606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=fKPR60Vp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so102558395e9.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063229; x=1796668029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SqV4Jv6wNfUGVd/YP57RFpsT3eJh+v6vOgo/2e6RqII=;
        b=fKPR60VpfGASxhOKAswrIpr4JOy9CLKuydE6humdjhrOTnrqTcXkPOUN6sDo+k43rz
         5icft/pps7jZnjYN3MgQfqbledGoYLZMnR3JgMM+plhFQkHY0aUmOxCfLPL8/85LQ10g
         8C1dVclWidrlzNTO0DfzsB5VHcvFT6WKhAGN4XWPjtjDzBtO13OKZqiOkuvM3vG1jMEt
         Y+4k/+HCEpzmL0487mqAu3v3xxRQ5NND0ZdINbXbEj6fNy6SdxEORnT3K0G2bdzhpMOJ
         mYD+hrtmdCe5ishIuc6+QtEEfwZWYz27ZFuz/VEyoe3GQNKWAHBz3v7MW1Ragm0GcTud
         vlTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063229; x=1796668029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SqV4Jv6wNfUGVd/YP57RFpsT3eJh+v6vOgo/2e6RqII=;
        b=jOUI3kp6aGizq2858iO7uidotLVnXHpViDIhfNH0MQBzPVnjNRJjenpjYkkEG2+qPM
         84xsYDb+84mwqPN46PiM9g6Ls29nfL3DRKTtzrFoQimkj7UH989DU9I0TCWUgj4UsbOr
         Wpl794Z5U+UtBLqLYBcs4ub2iDn7g9kjW+WPOKZu3ltvh1pM5CnpJz85NwaZ21B4jSCe
         w/Fj0idlEqCJSSRnXAvDzS/n87GfpNEW1K4F26Avhot0t6mJB+eybijKF2Burk8r8MvQ
         yW6Vh5w9HQ+tvR1xy9lwwqXGXkS44lHYIgBVZgDs/ZO2Zh95L/d/aQsrsuU1F2FRYq5G
         96Vg==
X-Forwarded-Encrypted: i=1; AL+hErF6x3ChXiPmHWMhwzPHsjC0B1DHveiIsT3oYkExZh7z6IpmFncnvcFqOGTvSR5eaDAzO/5SuQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WBV+xfsbnHW1H7P90UDBcEjtXjZD+cxw/FiLDfW/vgWfDrrY8
	EUwhKptj2nop9259t21o+gaMMNdELS9aarnIoXF+JS6FLdDe8JLP7BYwzAXn8iSpDdQ=
X-Gm-Gg: AZFdTZeRLbXZlGt3G4tgb5QWJtmbUZ8pTt7CFcq1ADNJMS6127MekZ3dTLVmNsHo2gZ
	VPpVH7xw3T1QgXcc4KzhQn8QRc/OJ49HQ/LuWv/fWqoWfEHBGgoGbBVjv2UzCMgdJ7sF7Ic51Bz
	WZu3mBXZCATJNfps6fQ1CyddrFRFqNrs9o9ImTbuCie9ml+6C46Oj1Y8I9p6hZc3zvMoZq9faPc
	pqt5k0AzKXoz388NGRglTBZWaMxDjHVZsp5Ce42kelLtrPqPbxzL5AT+jOJtFQmOxsYOvCzBE07
	zLEVRVDN//qCxgmirE280cEC+ELNDtoSLiLlPTPVYj/TMWWqAX2sdATCQcQmXRu8wmfT8Vllg9L
	AOBgdmcepAB0I4D+jUI5ccNZfmkzaxYTeXj7x/yixVtdsNRG7nRssuvzCDfNL5H2ZHhgrPi0eZO
	LB6J/22juYvvZjSrJnXARAkQto+yQYG+M+D3GbOXs7NWfNJCNPfzpD7rdyRfqL36DZ8jsxudQQB
	gXMFuc80Q47SaF+2A0jZBDPdncB8gQKC2TOqjiDr+pi4v3mBoQ556NmKZEtemAwd6hQpUIG5JXy
	bpJOCiMrgDRk0E7DYRWzGvo3sPx6Ud9lkaNMMC0ZBJvxRPtg
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr699983065e9.28.1796063228724;
        Mon, 30 Nov 2026 10:27:08 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:08 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 2/3] dm era: refuse metadata rpcs once the target is suspended
Date: Mon, 30 Nov 2026 19:27:02 +0100
Message-ID: <20261130182704.2728591-3-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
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

From: Denis V. Lunev <den@openvz.org>

An rpc reaches the worker in two steps: the caller puts it on the rpc
list, then wake_worker() queues the work unless the target is
suspended. stop_worker() raises that flag and drains the workqueue with
no ordering against either step, so an rpc can land on both sides of
the drain.

An rpc queued before the flag is raised, whose wake_worker() runs after
it, is never served. The caller waits for a completion that only the
next resume can deliver, and it waits holding the table srcu, so a
reload blocks in dm_swap_table() and the device can no longer be
reloaded or removed.

An rpc whose wake_worker() read the flag as clear can instead queue the
work after drain_workqueue() has returned. The worker then commits the
metadata beside the commit era_postsuspend() runs in its own thread.
Both commits allocate from the same space map and take the same block,
which corrupts it, and every commit after that fails:

  device-mapper: space map common: unable to decrement block
  device-mapper: era: metadata_commit: pre commit failed

Add the rpc and queue the work under the rpc lock, take that lock to
raise the flag, and refuse an rpc that arrives once it is raised. An
rpc that made it onto the list is then queued before the drain waits
for it.

Userspace sees one change. A status query on a suspended era device
used to block until the device was resumed, and now reports the target
in error.

Fixes: eec40579d848 ("dm: add era target")
Cc: stable@vger.kernel.org
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/dm-era-target.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-era-target.c b/drivers/md/dm-era-target.c
index ea499adca4ce..29b0602e7849 100644
--- a/drivers/md/dm-era-target.c
+++ b/drivers/md/dm-era-target.c
@@ -1389,10 +1389,14 @@ static int perform_rpc(struct era *era, struct rpc *rpc)
 	init_completion(&rpc->complete);
 
 	spin_lock(&era->rpc_lock);
+	if (atomic_read(&era->suspended)) {
+		spin_unlock(&era->rpc_lock);
+		return -EBUSY;
+	}
 	list_add(&rpc->list, &era->rpc_calls);
+	queue_work(era->wq, &era->worker);
 	spin_unlock(&era->rpc_lock);
 
-	wake_worker(era);
 	wait_for_completion(&rpc->complete);
 
 	return rpc->result;
@@ -1427,7 +1431,10 @@ static void start_worker(struct era *era)
 
 static void stop_worker(struct era *era)
 {
+	spin_lock(&era->rpc_lock);
 	atomic_set(&era->suspended, 1);
+	spin_unlock(&era->rpc_lock);
+
 	drain_workqueue(era->wq);
 }
 
-- 
2.55.0

