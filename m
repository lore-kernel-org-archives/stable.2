Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833865;
	b=wgyo+fq7TQ46XeQEK44CCGVpAJ5i3q6k7B6LkqQp/dDk/1K8SGLXDsizE2vFKOhTsu2J
	 giV5LRHORu+02iH32fTQGCurR+Xc0x44Vv7oXLjKpWm4Ou+ZcvueXUVjUKzvlVFhfwUHZ
	 yAJT49eEfjeozx25m0c5h11/cgtrLHhdY0/VMKARzW4F/9twEsZ3xW3g5n+k0rwWQPqCD
	 R/qibFJtOzv2fLKmY3Z8wDBFZVwWdIrUfMjDrwAzQ7JaIDlUrnd+2WpUIPwMfwFRUixVE
	 pe2ASyVPC9cSW0i1+Fr4WnSRU266kXw5yvjAYpq8JdyeMgr60Qdu7wX5Yr+Y2WK+uJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nuQMtzo4EmzcBXgnZfuvJ5PChQXxU+CjZZc8ZT4dAM0=;
	b=A1MSKEQ3UOYKhQVgoSHuceohFUHKVBiD5ySo+OYTc6IQQfIOEyV+K2WVLn9pZWbzv8kF
	 5+T9h5a9Og2I4It5aZ6Wb4N4q9FktGleKafd3j+N6wmws65yxWO8uqNAJDdciEiDd6xND
	 2lmdu11EmM70fXiFw8Y3L9P8Gvr+6swpgLo1cFNajXeonayd4iLrYaTH1VbjsdtEDMKcS
	 Si9JnlSW0NSPHQskVmSPGISsBi7ez/T904oxSwedy+jyOau60VEBn1vOhxgd4v90mwVqH
	 Ja38b5GgrAEImMz+BfQsNJaqoV+NFalKKhDeEbl3Vlri60ARlQaGEFVSx0o7e9Gd2fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="WE/r793f";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78582606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78582606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WE/r793f
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-864d8135184so5190909a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833864; x=1799438664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuQMtzo4EmzcBXgnZfuvJ5PChQXxU+CjZZc8ZT4dAM0=;
        b=WE/r793fOTqBUQbvNpvauspSr6PNMZtU8Fx8PvPYFqJx9+9hzLeaYe2On0QFm0L+i+
         73B/6OHoVQAFf7OA/InWEQQr61Mf2JZSWXbT7D+hlI9krNTVVHaHwvR/VUV8NngAfRIO
         GP0SIJ4fcQMP71cmZ2YpiiK9rGbH6g4oCMwWMqLoq47dVgEOse9hY5R9MDftIbVnR+5a
         d88CLheZ8xf4jwWcUjMaLCkff/+CbWUCxwKp4IzjuEAfUl/sn3LYKeu/g41MHghK+W1I
         E9ZDxZrdIfbAgBTRA8g/u8uvbAd0lM+70vfGmCnS2K+4/lJJIG/ZeOCRLU3GGLwWh4I0
         oU7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833864; x=1799438664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nuQMtzo4EmzcBXgnZfuvJ5PChQXxU+CjZZc8ZT4dAM0=;
        b=ufMPL6+CX2PQBFi7p9Wmr9EjgU13fjjeX+DdTxYGTOcmn3ILcbWA+XOmVxCK6tBV2M
         01TNz/WIgfDHl6gEN6RVc+bwn1X4DN8LsTVJnkoxwbemhISIJgT4ceywB0hVTXj75xzz
         JlBSbFfuNlUYApDncuQZesXNBOy3ZsRc/uoNrxMOgJPVDNpWJQnPtP5CZ/39rQZsxwn+
         cZH5Gu2OvEUqHjtYrXoc2QZuy/NvfeA2TrBSGKTLrgYhxfPpzfpjiOXoC/p6mtCs9UKG
         X011N/wK/AothQXaMMuHQEDtVA1MMTfWYyfQYyBiRTZTJVofiVsePfMD9O1sTDSvgOXa
         wFIQ==
X-Gm-Message-State: AB4q+uHtdsat5mDRH4kOUHtw7l688KnVigKXHCw7s85xEpjTq0T786fV
	7tyHQDoAOrMNsLytmgP93r9LK0f8iO1uKNNQ/SG9kIw80B+c8ScKlPU5NpJGhinJ5wmks1z5ccV
	2T++s42M=
X-Gm-Gg: AZFdTZdDBReezEJMb4N8uD+92L5DcbwsxlPOUnuL8sZiUHHAupSqvb/3fvkK3t3h9kx
	fCBswrxndW2ubHdxDPrw5/JsIjuK2XWDLPGU/nUADuZpnoO9QEJLDstNyaYtpUs4EP8ySO2v47e
	Atz/0x6fWxX4MtglCOXs/Tz8xKjqktfXm6MF16nwbVeAkxzS5/y5KucKEiruqT1dS27Z81N7M1N
	I2DDlHVeMp26OfdYiSjBV0E9uinanws6JWWpexC5QdQDWL0wCrHUTxo7/d97SiOVbCAPZr35x43
	MxRRbXeng9V1KNa+U1zDJqFuHtBvVXmIrs1sxSAqAI6BhZHBygr4Hxk0b7r/ikXkplUvIXo2Gg5
	bWEWr/ab0OhWw9zToWKYzDbDgDoJ5eeg/mufwynHgwmi3CCRGOd75fOu7JQcXJU0vi4KDR93ugP
	PvViVwJFkCGLorWNBcz1sXcpZdtS9l0H9G8BNdJlREX5TLW4K7eUesu5gcszcMx6m5PafqUB9QK
	GFITTxL0osvcoiuAStFQYXfMxr+O9PGzvxnagyLS5eAyW8mlM9tuew3ybJ6aEptQ6DOB7BcJlen
	VnNkwi0UA88JS2Yzxiu98KyE7k+LPxK0h64YKgCna4knfZIgqfIoqMs847mCgT/MZRJsrSXnMLu
	974i4RM1lIKnNC3sCncqeqgBtyDFEtuF6lJYKAXgMNPeRsJeSlJfcBF5Iqg==
X-Received: by 2002:a05:6830:6809:b0:868:7e67:6bc4 with SMTP id 46e09a7af769-8687e676c0emr9039318a34.5.1798833864649;
        Fri, 01 Jan 2027 12:04:24 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 07/18] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:03:59 +0000
Message-ID: <20270101200410.2880912-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index bf7a23726d4f..39967e4734eb 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -453,8 +453,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

