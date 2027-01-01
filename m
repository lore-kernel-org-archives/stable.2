Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833870;
	b=oiZl4lUdam+WUyGZACJQt25f3eSORTwomOLjkXKkjNxGEw6uWzn0jAbRqk9bT0TDJZmT
	 gT6oVixhWnxTXTmVX1L1egJY/pdViFMo2PEJUL6sO0xBWBnkNeo43VKvVE2t3s+3WBjx4
	 FYu6KN24WS0MC7EExFbqOgvwYJiOJHw8iCNUXo2y8t8W8tGX9qI0ObwaI9Hksixbmr5fe
	 oBt9qpz/ENiGomtnvgkJUfglAFmaRb13AMUN1949Ocf4pliJee7btsFYy5tvfDnAn2f1C
	 bZyAqOjx6WdFJaG/24E9dEifc+hU7uMWOMhn46SVcnes4IGAfTceZKa9ayXXwDzqnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qg62jVhkyxCxKX3uFAv6DTJu5JC8+4ej+L+GrbhN3Xo=;
	b=E6RCQhYQWDzpd8o8sDDcURoaDkhpk4nGIxzetxOlUAt6HszSoOyjSCMwe1xOxF1QBZFm
	 tRkdWoFCkv1Ej49meEKu8SilSos5fZKqMwn1rc3HnTJgX6k68LNeAkO3BD90je3VsZm3b
	 kxBU5etRDSQZLJMsKXHDxP7/veSuv2Mmib3u3WC7jQc7mlDCzeta7M68Ghq/cmeT3lNy5
	 uO07MgOZ3utH3mXO7sKnwSh/4xCOjsGlOrgcUA3mNctL7kKKTu+rCwGapKuSB6TiJKDGJ
	 vgM6VDJZ53yVPUISqNuNONJjwZ3ikd+rF39WeFhV6cGgehNxkROTRwQKeh2GboROwhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yMbY4s7+;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD340606A688
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD340606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yMbY4s7+
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71e0105c82aso4626150eaf.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833868; x=1799438668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qg62jVhkyxCxKX3uFAv6DTJu5JC8+4ej+L+GrbhN3Xo=;
        b=yMbY4s7+dOyIUg6o9jRb/q9c7wxTLYwp06w8mYREN6VkjpYy8NAjF3Fl6REzj2w7Oj
         r3uxJ02poudCOZPCE70EtndRoVoIJ6zoz7rhai1pM5J5PG+AXOMF5BmNdjZDSJ3BFaht
         7ZT90OeRaZxafHj0QVzuMEWu6H5sQ71GEnN19UfruJyviDp/Tvus7qK42F9gwrXjdKIP
         E3Ukmttn5MC6BSxR938HWwQieUXdlcmdGrGhqXoiKVXuY8xLkQmjIP5UroU2lYDZ92pd
         rAwipkVZnqKIpGyxm5CUdfhHYAHcpo5TUMrJEuda8qajcDNZ4k0/2RzeH+WMERDRQzfY
         uS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833868; x=1799438668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qg62jVhkyxCxKX3uFAv6DTJu5JC8+4ej+L+GrbhN3Xo=;
        b=Tt/QibrahX0/Gih7hzKRNgFRUGL9ViPlv1IHbfYXyfV21ujwdK/09uxGMbz9K8++2W
         SBYOIRxZiHW+fYS4y5BTUnn5CEBCDvixdEv0asjDq7A+eQj1jFwIPuXWoQp2m3r4hHfT
         TlwlSe2mA+pYla86NiaX37Al9OAHzKHvjDV4FduNzUCc5dRI0kdRexURHeYy2FpW9jas
         i7/y/4FKrcB+3dYg36Y8DCZ25fZzrpLEQQJrpxcA9I5GVpkfNFmicHNTtK4DjTG+3Ady
         OsqtE6vmdqRz7ct2Mh+G5hzhTFW3n2eoanhLLqbzEvQzGMPSGv2vY+0Sq1HSH9pX401t
         8EGg==
X-Gm-Message-State: AB4q+uFziG3Fn4zBpKiXSJkk6Xo3npK6dnD/blcexMeYzFstCbPwISyY
	vifu9NJCw9ZZ9VPhxi3FV+qRvhobqFiUd/dLDSJPy8Zbz9H5ksCcLMunm3WHQx6bdnNmjdwxju/
	V9PipWRI=
X-Gm-Gg: AZFdTZeZ//AEZOnD8YWx+EZkiBfNQh9n6V1rXq/y3xyiwYbwBBp59c9rgWjpKEL/8v2
	tRwNYvl6DKSBWlNjRXo9sq7x3I5chbQDQjfImFnoCd+yRp6w9Aqgmoej46ipOGZI248BUN62jLc
	dMDS5LyIbuluZ/8wfsFLICupHIrMvuf4c3Jku5o1UQ4dz2SaHpouxv+PrkdNFsXlwlo4OEE3E0p
	KEEM0cPi6s9gv66XmZjzg5QfKyqauqhcwXKRdZG+mjL4CHJtnMGDSoo4xp2JEFBc4EbzVLDM1IH
	r8UUo1gImS5cj16g6uXEBqskW5AnssUZre/k9R5rRO++WrF/HTscD66p+mFr8LaHKjmc6EwSojP
	T/8vyr+hFL9F9RjfTsbeEak5WkwOd5rR4yhmqC23ouawiQHApZhPyn5Vfop3FqgHHKJX0vXR0M+
	OEDI0ESf+/he9JLi9o90ZuwMTTJuJeF8uAJaXtNMdYAdyZ7RvQ7gjdvRTPd7JMiPvlBLHqxP6D9
	Mn4SUrJlLDqD8JqIbUFRopFCXn5y4Y4wn8Pp4bP660XxpzQ+287Tsq9eYUhNWzi63G1OtvA79Vp
	h2yP19S/FLn13sCz4nMMXVqeULjIgmAUKKkrOhwUtsmVPePcJo3PoCEZ6746aD1HOGFMAsS5OMr
	hu/lHNGgrFwFDnztv+ofGMuSB3QAKrxUtBv1ju7x42nPUoYKn/a8AjT/Rug==
X-Received: by 2002:a05:6820:c2c6:20b0:727:f320:2104 with SMTP id 006d021491bc7-73ac45c5cdfmr17471197eaf.28.1798833868305;
        Fri, 01 Jan 2027 12:04:28 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 09/18] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri,  1 Jan 2027 20:04:01 +0000
Message-ID: <20270101200410.2880912-10-axboe@kernel.dk>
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

From: Sidong Yang <sidong.yang@furiosa.ai>

Commit b8d0f9b9c426a4a647e4292f1ac5c79f8f5d0244 upstream.

A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
is posted there first. Since commit 4f3c75125533 ("io_uring: check for
room before posting the dummy skip CQE") that is only done if 3 entries
are free, one for the dummy CQE and two for the 32b CQE.

A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
at the second entry, the check fails no matter how much the application
reaps. The CQE goes to the overflow list and is never flushed. As pending
overflows force later CQEs to overflow too, no completion is ever posted
to that ring again.

Cap the number of entries needed at the size of the ring. With 2 entries,
the dummy CQE is posted once the ring is empty, and the 32b CQE follows
from the overflow list after the application has reaped that. Larger rings
are not affected.

Fixes: 4f3c75125533 ("io_uring: check for room before posting the dummy skip CQE")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
Link: https://patch.msgid.link/20261225032131.1539912-1-sidong.yang@furiosa.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 3cde25ac500c..c8b01eb2e338 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -805,8 +805,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
-		/* one for the dummy CQE, two for the 32b CQE itself */
-		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+		/*
+		 * One for the dummy CQE, two for the 32b CQE itself. A ring
+		 * with only two entries never has that many, it has to post
+		 * the dummy CQE first and get to the 32b CQE later.
+		 */
+		if (ctx->cq_entries - io_cqring_queued(ctx) <
+		    min(3U, ctx->cq_entries))
 			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
-- 
2.55.0

