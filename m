Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718661;
	b=U6OuNqH+SE3yC3WJs45O3AYbYE0ts8qU9LDMXtXr+OG23OubWrtLagXi0dw+3Ffv0YZN
	 bC0wZ3pQtyd96S0hPPGgEhCBkanyeyk0O7NbjOynZVuCwW2ZAAGb+N+IQsvRjka5a/6Kh
	 zwFyDhqbT6LyS6mxxk9vHF+qi8omV6lW5qFf1lZio6DYnpBZUJ1Fi+0kxCKVcA2HRCZzq
	 M4M+yT+yR9eMONiv9c/rCnX3hM+UO5jDDQdzIhTOVAKsRI6rcVeuyW6gOauNEbpQabVP4
	 HLL3DhyN/VTQu4A1sOiML3mEamQof7rL2j/8Fw222h2yOX67EsKZP5yrEb+WJwOECzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hESr1DGD9gYLVKsWHLgmmwmjp0+tdaOiv9wrhQbqy/Y=;
	b=FHqhdZl1qwLNzkxwaqyWQJZP+nYmY8GIVrKWXGTnAL/KJyOcg3cN/xAZGp43JMbi+8rn
	 oICPMsXSx4SM449Hke+rstZ8Nyv4jICcsnOogJn9MT0j6PW5tF2FJGS2s15XCZuqAdKq3
	 24x31DWa0sax/LZ3POalqAxOoiPMN8enYeG8EwER+b7B4Jb07yCDwUynPkX7g5Rv0uONN
	 hWsIwWPReRrgNVoZCLykC6Zfyv06rZT4a7ftPBhjnUdSc6JPp0EhGzB5Ba6KNLT8vuUqY
	 9VdBl4iTzXagKiGRv+NOEqOpm732AogGGlze8lhJuSkAYzWvZLenw0mjPYyh76ixgsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Thd0g6EH;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E11606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Thd0g6EH
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso10655150a12.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798718659; x=1799323459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hESr1DGD9gYLVKsWHLgmmwmjp0+tdaOiv9wrhQbqy/Y=;
        b=Thd0g6EHoOw8tx2zmiWVCsukrJ1JdKyjFFKFcOz+CUvG4XcufMOpmtDYK+eNz9JU6J
         QsWNC7M37V7nNDqhRPzCIRU/DvLLp164qjMO8N9mJR+vBGyWLFgL5rS4Ro+xAAQgrQki
         lstY1eTK7ykAuJr4qK/XdEOCOgpOCI3hFQsQcDGAQERog951SRsmhrMuxCej/WXb0NT/
         OqDWrUYI+cElwEbGg82WBLN1U1XhMv7tSHyl+0wOWaNWNpSd0ZLzdwXoULjFll0xPujL
         69UwdpR5t/ydk3VySbxxrISiboQa2tXH4q35SLIkc2DE4H6ivZb+RjooQePp1IYRwDk7
         cTGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798718659; x=1799323459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hESr1DGD9gYLVKsWHLgmmwmjp0+tdaOiv9wrhQbqy/Y=;
        b=zlQNyKs/49WuybGMZIbXSZyFzvq0v1fMrgGRqnNDfkzGdI7jeEK+qpSjWHXHIIQIjK
         uHq7R6rlBB6KZXCz5VoVjArRzlpLhWOH3CRVmxW2m/eKemeZ46apVN+phxpQo8qgGxyJ
         UaxtzFCYJLw8meiKGUqA1P6sfYWIIaACgdp1XV3lfJB+lsOscfl3q3+mnuL8GhyMp9Yy
         Fj3oELXw2deUslb6jsGoPJYXhFZ3jYbDv2M1jGha2fAlRjhMydR5FoGTIqAXkT41kg8r
         ZcqyWEPGZUMxcAs+oMneFLdi/qcadIQwU9ickcf2dWNMAHirUAbPaRPvfmpBDwDf9lWR
         PsCA==
X-Forwarded-Encrypted: i=1; AL+hErFTkD8Gbw/kAXRN7sznHxJwQn274f6E+5MRIZRkQooTmq9vc2vgHalHhpnyZHd784wAXQx7YPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpGdyAp1kxUR75dDvNnuxs/Dzsf8IOt1tbU3g8zBcPmRAAikUp
	pBdhUMJYagiVkxCM4ILbLNQ0KSkOI+ZA7BomGJJKlhps2nEPmNdg6DCb
X-Gm-Gg: AZFdTZcsqlUicbhHB1S4hKmp4g7LFwhnMShmqkNi91rP4fmTe4NYXHeQcJH6msoZ/dE
	NMyRuvCup/xbdDjiQ7/PAgKQgT2xKvtHq40u8MnOoxDI3+V3tk9QYJCqHwTtIlSwIHI4isPsLmi
	8ek1BBw2BGXlLIuJ8YDSTFYPwvHNkomIqYJGkcYjFql5PD130gckQG8mV38WDRxXdsOoxYMj2r6
	3QFXvkAhnvJOpgWqqAtg4EjpGlJOGVe+h3CSc+MJRmk4LYP+vwE0r+sq1n6zCSNu10YSQ01pVtQ
	Vadvr41KdJ5wlCcIWsjUXkvsNgngyCG1XBgt1QmkhvsVagLXuzAFoIcs25jh/V/OBCT+kG6UE4s
	0BnrKlcLc0WZ7AXcojPQqY4h89uBtWRmEwJwZUFHpEc9J381wWcBmxwi4CtbQdJoduqGcGfH8MO
	5v3FM5u8XL3rPAoHt6mvCNSkDj94xamAZbny8Qe/57DlT/sELVkwvG0bUHw3g6s3bHrAFdQ6BSP
	E4wPgM/2AotvkLbvMdWNkrBwwaGgfFqEpP+tvArbYEjICxMDPzbV+h8yNfNuA/12/a6W0QV4peg
	Gm10O5tHsEqGbUJjTjZRiwxJUv/DEManLscdsmdfFiWWIYw7vK1q26kld2ZoDKX0E14B6IeRg57
	NB4zIFFJtfRXQtN4JPftZz0mOt2ovyveYIgD6zcevPZ0RQwBchLw2saAPOyITVoeYjnhNlC2MnG
	ztB0vyvoCe7yKQg45mrsUUaAsl2uhUJWlWekb1ek6Vbb7VGozy5UiN7odE3V8X/LWNbpfsYocvi
	/yW07PSmUxfdi/dmQ9Bhw==
X-Received: by 2002:a05:6402:42cc:b0:6dc:894c:396a with SMTP id 4fb4d7f45d1cf-6dc895b7ea8mr6366501a12.0.1798718658713;
        Thu, 31 Dec 2026 04:04:18 -0800 (PST)
Received: from Ubuntu.tail0f733b.ts.net (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm8104358a12.22.2026.12.31.04.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:04:18 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: linux-media@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Andreas Oberritter <obi@linuxtv.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	nogikh@google.com,
	Rituparna Warwatkar <rwarwatkar@gmail.com>,
	syzbot@kernel.org,
	syzbot@lists.linux.dev,
	syzkaller-bugs@googlegroups.com,
	media-ci@linuxtv.org,
	stable@vger.kernel.org,
	syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
Subject: [PATCH v2] media: dvb-core: fix dangling feed->ts pointer on start failure
Date: Thu, 31 Dec 2026 13:04:12 +0100
Message-ID: <20261231-dvb-core-feed-ts-v2@krystianmkaniewski.gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org>
References: <ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In dvb_dmxdev_start_feed(), allocate_ts_feed() writes the allocated TS feed
directly into feed->ts before tsfeed->set() and tsfeed->start_filtering()
are called. tsfeed->set() can fail not only for a PID above DMX_MAX_PID,
but also for a valid PID when another feed already holds the decoder slot
of the requested PES type. When set() or start_filtering() fails,
release_ts_feed() marks the demux feed slot as DMX_STATE_FREE without
clearing feed->ts, and dvb_dmxdev_filter_stop() returns immediately because
filter->state is still DMXDEV_STATE_SET.

As a result, a failed PES filter start leaves a dangling feed->ts pointer
on the filter. The released feed slot is handed out again, for example as
the section feed of another open file. A subsequent DMX_REMOVE_PID ioctl on
the first filter sees filter->state >= DMXDEV_STATE_SET and feed->ts !=
NULL, so dvb_dmxdev_remove_pid() stops and releases that active section
feed. Closing the files later then runs into an empty filter list and
triggers a NULL-pointer dereference (stack segment fault under KASAN) in
dmx_section_feed_release_filter().

Stage the allocated TS feed in a local tsfeed variable in
dvb_dmxdev_start_feed() and assign feed->ts only after allocate_ts_feed(),
set(), and start_filtering() all succeed. Also update
dvb_dmxdev_remove_pid() to delete and free the matching feed entry even
when feed->ts is NULL, so DMX_REMOVE_PID now also removes a PID of a filter
that is set up but not running.

Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
Cc: stable@vger.kernel.org
Reported-by: syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0529a977539b72cc00f1
Link: https://syzkaller.appspot.com/ai_job?id=0d36254c-ea4d-454f-a4e3-0721940bb14e
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

---
Changes in v2:
- Add Cc: stable@vger.kernel.org.
- Remove the Assisted-by trailer flagged by Media CI.
- No code changes.

v1:
https://lore.kernel.org/all/ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org/
Media CI report:
https://lore.kernel.org/all/6b323799.a4980d0f.2954c9.f1ff@mx.google.com/

 drivers/media/dvb-core/dmxdev.c |   14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
index 6a825d9ba..768afc615 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -641,12 +641,11 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 	else if (otype == DMX_OUT_TAP)
 		ts_type |= TS_PACKET | TS_DEMUX | TS_PAYLOAD_ONLY;
 
-	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &feed->ts,
+	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &tsfeed,
 					      dvb_dmxdev_ts_callback);
 	if (ret < 0)
 		return ret;
 
-	tsfeed = feed->ts;
 	tsfeed->priv = filter;
 
 	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
@@ -661,6 +660,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 		return ret;
 	}
 
+	feed->ts = tsfeed;
 	return 0;
 }
 
@@ -924,10 +924,12 @@ static int dvb_dmxdev_remove_pid(struct dmxdev *dmxdev,
 		return -EINVAL;
 
 	list_for_each_entry_safe(feed, tmp, &filter->feed.ts, next) {
-		if ((feed->pid == pid) && (feed->ts != NULL)) {
-			feed->ts->stop_filtering(feed->ts);
-			filter->dev->demux->release_ts_feed(filter->dev->demux,
-							    feed->ts);
+		if (feed->pid == pid) {
+			if (feed->ts) {
+				feed->ts->stop_filtering(feed->ts);
+				filter->dev->demux->release_ts_feed(filter->dev->demux,
+								    feed->ts);
+			}
 			list_del(&feed->next);
 			kfree(feed);
 		}

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
