Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748991;
	b=UowsFMkQRz2Kbvy9nTJ2WHprOmXjfdRLzj7GHFn+a+3yqqTfd/u1nvSDjU19fHMnRIa8
	 XWKBQiApXL6sqT6GDqnjNCjJqBOBFb21JBGWgDWtrwFkmJNfvZz7nmufzA4g7TGH7vxr2
	 W/UTldtk9xKnN6nZJSPry23/aqkwb1YwsM0pptarkgE55rCd/ujqvgd5sYsk0Huy4chxM
	 OpByFtQbLSdbTjcvAtt2GnfRVSdUXRiUjIJQE28MvWn7saYgOO1Ku4Qmw7RINR/Xpt7eY
	 aQs0yF+SqJ+CILhJr6wfBGF5QKYou+IPl2xYKf9csIpmd8NiK7I27CdJXP6sn1q5dyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GNMdE/todrGJWSlxkd36Kz1UY2a7iKzVaQx+OQrJWys=;
	b=WUSPIoeqCBNK0to5u0wAr1DG3qSbSjnNMLRaOYZSct8PrGLi33Jbfm1BNyXvWfVjpB/3
	 /6nzBCaf2mAt7nr+3LgOHnTSyFcjFAEsOeBTUigC9MJUIdqbSqVSz1MfmiqMQaDne86uK
	 ZmdFsFR2gkTeUYrmyOY1EHy8PLg7o5N9cIjaoRJUtz9dx9DxkgIwwk6vz9OU8II5DS9/I
	 3eiR2JRbdEUIkxzFjW/bVQFNinFpDR0lTMSk0G56IJGQH7zv0vBI9Gt2gO7AOyynz/fQb
	 Sowv8NC35747DrBTKkht94KL1sNlyKFF8HfNh+zP2hd7U7X8MO61dQKozF5bNs0RRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqQNQ05a;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039D5606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqQNQ05a
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab8092b33so12577322eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748990; x=1799353790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GNMdE/todrGJWSlxkd36Kz1UY2a7iKzVaQx+OQrJWys=;
        b=WqQNQ05aZWn9kWjw80EW4C1sIhVVnrxjZ8dngWqkG8QDSgHyUjliXsTBns6ux1yvjU
         yolqyxK/4mzb39khFwxpqvuii9vs4YKwYsvHmKCtcSmxwfoJ69QJ7J/UUYm7QH5PV5o+
         7+evjo0zmHhtsLggNCjEGiqh8DKmwxReE9ZXj1KxRfFGakfQnKhAujii1G+thLMORxIF
         /F+NXZjXgcQ3m+sQ1QPgpuZMuoXGR3JpwjbXbY6fTKXMnH8AA1xcDP0N+eIu8XHsOsNa
         cAwEaikqUAwMPT3giTLmmwuVp3iqPl/5v/Z6dLS11bM9QLBQZ8w4ZNLo3a+bh8IB8i3o
         C+rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748990; x=1799353790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNMdE/todrGJWSlxkd36Kz1UY2a7iKzVaQx+OQrJWys=;
        b=EqSHDuZilue1wClI9zbeezkDpIseI7IbEVTv2fZgkWr/hpquGN99K5T3sBiC6k+LjF
         31PZRC7S1jRutxmVqgzy4eSsrJMfYZBP31Js9G+vfcNAkVaywx584hvFBByrcfzW419G
         PZao9PzjK3YnKr+cTTRTm4u3L7r14tTNGYSddLsDjkjVQg8hHO5jYwom9k9MW1A+8xyo
         FJJw7zPSnL541ww4jPfd1dd1VQBCCB77oRX8l8q1WFo/z/AH9Gt3QmwWC0WSch167rO4
         cJMvdg95J6iqY04rjbaLjd4LJTg+bxTNunYBDbPpYM4gp3hAYq+UzV5+UdJEOsi0+FmP
         03SQ==
X-Forwarded-Encrypted: i=1; AL+hErHqayoqyetmXuZ9vO/aaNPVQPqqYRbRxCBpyp8Rq6b+uA3lqLxeWvWSLu6bhYQkv+iQIHa6yUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfKjdqL3jfMiUMMK0oixReBb4qsgOoJrw5znG+Jk5dDTPu57hg
	3OqDSY+GRPkAW3EUTufOJDA899ExhFtXY+vzyJ4CSBUYd6gaK0QHJXco
X-Gm-Gg: AZFdTZfV0A2sDKVAEab1g8//jurCOnqWWdMAwvwUor8zssdt+ZNbL75I30zzBgxiKoS
	HKQeQZeaSzD7sEJovTj4TZ4vqQLyIm767BHdDW2dZ89UiIjk6tS2NdzMWflVboV5dCjA146pccP
	q6imESyVm0oK+pZU3aTYMwSMbTIZ1H8GBUAMJpu3DwTCqGkqM11PYtZsrLFV+j7aqy7KamvFTL6
	DWmxUni54om4pGp9EkW0NRpKl46ruMXoP7FVK3HumiTYP6Lg0sZ8ZRX2RCZjtLj0GuKgXLB2ctI
	/OL/a3unm2xo+MBcDOdpSOmWgcwH4XvFCTZzYE7oLWBfZS3neRWYeLUga+ISBX7i8VxIwWzp1v8
	gJg+c4xbssj5ZAKfdAYbYIFjYKxdaJsZ/AKMtWnxtxgn5tEB6eiwKlaAhlKHHPTsv3nmQs3FrIB
	ZmOQZ9mbzhkyLX78OmBCeswuX6kEgQj25ugVBn0AmgZ5z9+lBAuAdDC6e6t8Pf0pcDoW3iB7cK4
	fLzD9pRd+jMdLss5G2W88vkcxOTz05Sx/8dV1sBmQCXnmzP0qOYj0mTnjf5KshM7TqRYRDRsqg3
	T2MyTiaVduVzwohoCHbbmZI5d208TLvmtFGNpCUdfpvOGnlMTyBBB5Tl
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr42091067eec.6.1798748990094;
        Thu, 31 Dec 2026 12:29:50 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm77037850eec.8.2026.12.31.12.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:49 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Philipp Stanner <phasta@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/sched: stop workqueues after cancelling timeout work
Date: Fri,  1 Jan 2027 04:29:43 +0800
Message-ID: <20261231202943.3226501-1-0xbeac@gmail.com>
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

drm_sched_fini() stops the scheduler workqueues and then waits for a
possibly running work_tdr with cancel_delayed_work_sync().  The running
timeout handler may call drm_sched_start(), which clears pause_submit and
re-queues work_run_job and work_free_job after drm_sched_wqueue_stop()
has already returned.

Call drm_sched_wqueue_stop() once more after cancelling work_tdr to stop
and cancel those newly queued works before the scheduler is torn down and
sched_rq is freed.

Fixes: a6149f039369 ("drm/sched: Convert drm scheduler to use a work queue rather than kthread")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 1ebda48..0046e88 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1220,6 +1220,7 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
 
 	/* Confirm no work left behind accessing device structures */
 	cancel_delayed_work_sync(&sched->work_tdr);
+	drm_sched_wqueue_stop(sched);
 
 	/* Avoid memory leaks if supported by the driver. */
 	if (sched->ops->cancel_job)
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

