Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410263;
	b=fqQbgEiepoY2rPI3Q3BRmw19bwKWNwLSCt70HHnlM1iAtzTtEeleuStz7ExsNvFJ1Rc+
	 ZXaAWGJ02E1pJysdvZrFlqnk31ftxN4qwFiPV8BoQbA+r/b6aGSMuim3SX3kZtnhadVtI
	 nmoUrFg9hF76Xnk6GIjf1XfiTYe1dXLoacU5yZGwFlnjQpyTRYuKIoQzPnqDdxh27U5oc
	 Nn4SrCl6J+zA6x8O6vDQtUvMZaMxKTWe51wQPm70dQ2oGNjn1kAA/EMk8ICODsuqDebB3
	 eUQivctmlEvF/46UxViSW1ol/0qHDuXGNnqda8BjGloEHzpQ8PEIqablzZNTQHfvH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
	b=ANSuFsB5FYnv+1D3uLJZKTFeilkQ88ljGOBCedw/qTf6a9qJNOdI/W8ItPfjQNQbby/q
	 n2E4kl+jVlHPvy+p62aMjRXT0m2YkOER3uyk7OWrovZ5HF59lfBCuA6MU/qcmywRv570/
	 Pj8IQ9LZLMSy58INO/0YWPTh8xpOyAwvmStM+6zdzkTTgNUymBm5CPCLrNrBqiCPDezd7
	 jMf7q2MtWUtzHZ8oEvoWuyiyCB1DDD3CqMdsIHsXGiYBTiO/OaHySkKHO4TDQKmSXdrV5
	 VISPZorW0kbctQeoE1Ec32j9yRe1ZsqFF4019bG7uEOHGI150WqQ/TN6mWbwXKtrRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNWoc9WY;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0048606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0048606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNWoc9WY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dee593f18so1303703f8f.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 10:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410261; x=1797015061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
        b=YNWoc9WYNkJZBjSbdWjhFxBIlpQj5SCq5pmv83c1w2LWEOGugoqJT/MZ+X8P2Tue8Y
         /UVczUcMDfJ4xgbwLr2kJRX1ZBGC4DwbOSkwX8nOrFdjderiu9ELXVI2vD1vc5V3mqX8
         PrUkWfCM+/tA1xCbxVXCCVpwS77nHsYOugaVouPYa/KPeWu91BW87x3ipDghQb17AToG
         PgWOGhnYO0Zy8ba2gVlpp+s9B81C7+S6L5OcuO3zZq0mXJEzzUjHDazBeGkTX1lIhhA/
         UwRoqMAMnRhJQLffRBshWrLLyNyMf3aDfSUBiXVm+qgufofKtDBeqVsdh/l9xws7uNqY
         gJug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410261; x=1797015061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
        b=VFoWXydxud4JvmMwXEva37pInYyVpr3+4l4DJP1l7p/YRFXP96o1h42KQhzYidOUVN
         vpgMpBklpUZvZSjEGBW9VpF9g/Orpo7G8JHZmpE/EWnIpV3Minm7d+khqD5eMAi07Vb8
         /38oDfYLZusN3yCGHoSKaniC9cgl/JRh/06n9VVI6bZyamOMxvaJ4teYWrmdqUKekChX
         cx8glk1/hk832/qq1wACqrG2Xfrcl8dGLx2hu5HLWodSbz+yYURUWJEwtfqKm/Xg94cN
         DHlPELWa38VrBJmFMQYinjpV2nb2tyxIjnji1+zDfb8ncV2+WjC2TOhWfhDC0u+zdKtI
         iNBg==
X-Forwarded-Encrypted: i=1; AL+hErFItAZpb59JN0aS3Skv4Cd0tuVwFY8ZTzXdN39uEX74of0hWtKgq99b9SbDr9TU1pJSoOTSHaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuew3NOr8aFfMOUYjtP1g6TplH5Wz4nPCi9gtR1FfJRvI/pNZn
	KQde8b3PbS7oZYFKblNnWqeGO31n6xXAj02U1pzRJJsKqSDYKYykG7FX
X-Gm-Gg: AZFdTZfFcuxi+kAOLnuMUhAskzVUIRTIp112LFRCP75uqedw6PgySYNYt7Whu9MPwnA
	fpTU686nxv4UIcZUD25ijvWX0NuLgx81/8qshrcQje2/apS15JlUB5xD9LIFl2tbJjG+aPyWB0g
	xeTXii+UiYwu9jQwMyjV5ZPOeGX5YTihAlmK3O3ZL+dEy6cVQ/qNAm7RwVUp9TO7J4nDi6pQCbm
	QYON1aQYckTeG4WNOGnILD7Kg/zjGDybhzEIDZdo9tCBm6Ts+hBwNHIuGOHoFMcF9Y7EaSoLOiL
	kOWqi40njg8MaKSI5RYPrtjyiMuhpGOeaz9L5LJ/CYdk6kUZEfk38e3a7QaefjBuFICQkkbC9JH
	ItO+baMag01wE4BQIHZaqZPL+k5WSwnJIQr6ZcpofIhxShoSooxE9Bj2JhrNxY5ErSoR5/ua/0z
	MWMse2Z6gLsix4mPKZe4k6loCqfWM85WXT/Hggu9XTrZg7m1YxzZ7v3Mu2GfOg85/a2Ne/IsFta
	/2rUXpOT2RBWqz6TgzU9EfoLZmIs4ebOx9cd4rwY4h2QgyzPCIplAUIrRXVV4/vXs6QwgFWQY6X
	k+y/M3qztr60szFlssLPi5XTSN+Mk/TkidyJFWBhwngnw6LMgNA1utfxP4JT0qJNd1ICPtrI3d2
	Yxyzoypn7w566qg==
X-Received: by 2002:a05:6000:4616:b0:4bc:bd14:2fb6 with SMTP id ffacd0b85a97d-4d1e9b1f33bmr5490062f8f.21.1796410260859;
        Fri, 04 Dec 2026 10:51:00 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm7109497f8f.59.2026.12.04.10.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:59 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Do not cache the event across trace_pipe splice calls
Date: Fri,  4 Dec 2026 18:50:56 +0000
Message-ID: <20261204185056.207092-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tracing_fill_pipe_page() leaves iter->ent set when an event does not
fit, and the next splice prints it without looking it up again. The
reader page it points into can be freed in between, for instance by a
write to buffer_subbuf_size_kb.

Look the event up on every call under the reader locks and clear
iter->ent before dropping them.

Fixes: 3c56819b14b0 ("tracing: splice support for tracing_pipe")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 181b565786a9..a399707b62c7 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5626,14 +5626,20 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 	if (ret <= 0)
 		goto out_err;
 
-	if (!iter->ent && !trace_find_next_entry_inc(iter)) {
+	trace_event_read_lock();
+	trace_access_lock(iter->cpu_file);
+
+	/*
+	 * An event that did not fit in the previous call was not consumed
+	 * so we look it up again in case the buffer changed in the meantime.
+	 */
+	if (!trace_find_next_entry_inc(iter)) {
+		trace_access_unlock(iter->cpu_file);
+		trace_event_read_unlock();
 		ret = -EFAULT;
 		goto out_err;
 	}
 
-	trace_event_read_lock();
-	trace_access_lock(iter->cpu_file);
-
 	/* Fill as many pages as possible. */
 	for (i = 0, rem = len; i < spd.nr_pages_max && rem; i++) {
 		spd.pages[i] = alloc_page(GFP_KERNEL);
@@ -5657,6 +5663,8 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);
-- 
2.55.0

