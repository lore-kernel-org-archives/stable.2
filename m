Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833834;
	b=bbiHKfuLRlrF1++bkC/6ZRmmV0zE+fbt3taSu1N4aBFNwPu0r/cKYP1PjTHE8Q9VdAjd
	 +biqW2ja5iwsOj3WEUmRjW+9eQa71zu+pwpvb9/Rh5LuQRazvDZj4k1I+SVGhv6aqcGd/
	 tKS3+E8+x/9OGzGTS9DH4OulFz0Abr1nH3ZdUBEMaJ9va1hLyVD+JM3jHTSMBlq0XC4rQ
	 kD60mdSrDF2Tmbzh3qoy3LeMNV0ihGIKB7ghiJL2GwXBDz/M8ws3xkXt8fLsNBf58h/oG
	 keaPGXo2nL23BVDjq3BrJ1sskN2yo1KnwvYtMntN0wT3oow7iZbyLmvW9yLawvAxrag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qg9Pa+Xu4tKlW/WIy+0TTXLR/0B4XS40Sq896hH1VjI=;
	b=ckpqr6YvPhNoGcD1Pno4VJWhf2GEyari2en0ciPBcbeBoA+eOYl3eG+C3FAJg6J38f4s
	 d1DiDWSZNi4E7NTApnmo+cvLcnyuQ1+BCSt6X7gJ2DDg+28OVv0VwZdnG2muwNgkNTJIa
	 1pWXt1u4CiWMPBHi+JQL7QYmw8p3h1unoqhknc2i9QVz2aXbFwXDeoyk3xekcL8BighH1
	 qU9RwqCCTpLPn72e/V6bRw4lVFaSETJxKnDRGdH3ZeuneBoI2Q/XKrEBEBufC6TPYZPVG
	 X60ltSul2yTFu4RFMaZmSXicREXYhrtiXLBGNgo0SnKiUWIl7h73+Bix/1TkWUxNnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iwyzQuF0;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C6B606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C6B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iwyzQuF0
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-5135e1fcd25so6601287fac.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833833; x=1799438633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qg9Pa+Xu4tKlW/WIy+0TTXLR/0B4XS40Sq896hH1VjI=;
        b=iwyzQuF0MBAI06k5SL5OpJyknsI9ewHYpC7jKOQLziHpc2oJoeKkJTKlh7HDHY8SNL
         5OG3aYgP3lMIijkFYzsIGoy5RJTkd1NMHV2qggek6JeB4ECdLScWIirgbJS70VbzioGM
         Zx9BqA99hgQyjge3ckzipB4xZir0ceFxAT5Tqx89AjtttNYMVjO10tbRZBUGaiSNug50
         I4gqkpCdVfdptbS1X+jTmTcWYtEHnHcnaF1f3rjtIeFwnkSynijp8bY8fbpBiOzRcW7C
         lSnMdC5FjeuaNWUANQeMmCxtF8Kq+PdeXbBrxW/kbt23NxSajFCAj92t/Ck3Pm1r4RFF
         9wHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833833; x=1799438633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qg9Pa+Xu4tKlW/WIy+0TTXLR/0B4XS40Sq896hH1VjI=;
        b=RBdNX22dAy/s/CfYqmMfn4bw/NCJHb0Et49+2y4/ekBYZ5P8/UnBpdMCsEjMU+lgrB
         Nb71iwEsaLap4zgRYmjN+c6gGSnfn5ZVPDo2uPZY2kHuGZUVfQTNG5QOhhw8bgTzEFG6
         WWst+fXWHQrDomcyFIFpKBpFe3iX6sCYr299RjRomtGIYImd0MTV035fgo7z5J5EXCze
         2mQT32gfu5yPVdrfeJUhFfDTulMMh+pBP6BtsBI69YErN0Zx6l+xiV5gbjswXeMFMkho
         Bv2EIbemXrekhzWZyOYXGVdoORlika/dA/0x4J2WX0g5AWQ1+bauDJ5UYxKSFb2gGs/I
         BHwA==
X-Gm-Message-State: AB4q+uEwnkRF4M5RuwAfWj1KNqY7aL6tVzvY5wkzs0WX+8a/WYCzBzyi
	/rnQpA/nKkEzRmtjzekVvzALNfcUp+XaZuIt0//lpojFWXVyghl8pJai6JfiiCvSA0iOSvgPBY9
	PTjhg0Oc=
X-Gm-Gg: AZFdTZdRXw8fw8OxyT4Jt0pqkg9tpOfFyFVSkUE8V6PxvCZ9NieviEvB7WeWgdYd4d0
	pFDlR91h+iUXNlNBl62Rfp5a6UvZisBzxNDDt7MUZSI/KwM0Wb7wsH98BHE9sN4inp7I2ReUfxd
	HkoysvJ2Ftf/ldENM7ZLCmf0Kplz0iy0GiLKo70AgP5MZx1WZd2Xiw5pqLV65n+QZm/n0YEaCr5
	VwULbfnoqtZX92pdSQjgKO47hQDRtgAtfDKIvBD9dckfBW7Rd93/PSM/y0a7wsCyyvCAbQHr46s
	1YhQ5qbViriScCfiVnFF9WI8ltTzogmI0pgolK+QnH7pQzQfW38o5dT9ETzBlk5nppmeSZZV7or
	OS4HKgRS25FNbIpkPhMd8QNni4eGrojWyl5VcyLBLpUnHfdhb3pUhBj5b/ObLS1fSQwo+x7e3Di
	gK0EAaXGSY1hHHeT7PMtz1aJJVz3FIKZhwI8wltS2wP8iVzqFc8/senXEtp0NbZAAUAOazV2FeP
	zp5undoKsDyD273GAZR5KdsUcA/fkzyJFnrIAMQmkbICQm/8oK4Xmd+qjZolfNbPTbcmgChskW/
	vA55jOHF9yNdjkAeanduZUvJ0OAFyPPvst0NPWZHt9obVsF4PM9LWesJXKjYm0srGnzy1Tyh03Y
	a3YwFrZ4PIlvZ2KHot7+HtQwchj3AGCZt0gz99w+PAjMdxRsJhMrlkE0ISg==
X-Received: by 2002:a05:6870:334e:b0:48f:e107:8e48 with SMTP id 586e51a60fabf-51a77c095b5mr30841012fac.41.1798833833549;
        Fri, 01 Jan 2027 12:03:53 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 05/13] io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
Date: Fri,  1 Jan 2027 20:03:32 +0000
Message-ID: <20270101200340.2877106-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

Commit 6a3c25e545e481f632ea564c2e7a7fb4848e9c8b upstream.

IORING_OP_MSG_RING with IORING_MSG_RING_FLAGS_PASS lets the sender set
IORING_CQE_F_32 in the CQE posted to the target ring. That's rejected
for a target that has neither IORING_SETUP_CQE32 nor
IORING_SETUP_CQE_MIXED set, but it's passed on as-is to a CQE32 target.

IORING_CQE_F_32 is only meaningful on a CQE_MIXED ring, where it tells
userspace that the CQE takes two CQ ring entries rather than one. On a
CQE32 ring all CQEs are 32b, each takes a single entry, and the kernel
never sets the flag by itself. Userspace that sizes a CQE by the flag,
like io_uring_cqe_nr() in liburing, advances the CQ head by two for
such a CQE. That either skips the next completion or, if it was the
last one posted, leaves the head one entry past the tail.

The CQE posted to a CQE32 ring is a 32b one regardless, so just clear
the flag for a CQE32 target rather than fail the request.

Cc: stable@kernel.org
Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Link: https://github.com/axboe/liburing/pull/1714
Reported-by: Karan Kurani <karankurani3k@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/msg_ring.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/io_uring/msg_ring.c b/io_uring/msg_ring.c
index fc75acadbf20..9b3e789aacd7 100644
--- a/io_uring/msg_ring.c
+++ b/io_uring/msg_ring.c
@@ -107,11 +107,19 @@ static int io_msg_ring_cqe_flags(struct io_ring_ctx *target_ctx,
 		return 0;
 
 	*flags = msg->cqe_flags;
-	if ((*flags & IORING_CQE_F_32) &&
-	    !(target_ctx->flags & (IORING_SETUP_CQE32 |
-				   IORING_SETUP_CQE_MIXED)))
+	if (!(*flags & IORING_CQE_F_32))
+		return 0;
+	if (target_ctx->flags & IORING_SETUP_CQE_MIXED)
+		return 0;
+	if (!(target_ctx->flags & IORING_SETUP_CQE32))
 		return -EINVAL;
 
+	/*
+	 * All CQEs are 32b on a CQE32 ring and each takes a single CQ ring
+	 * entry. IORING_CQE_F_32 is only posted to CQE_MIXED rings, where it
+	 * tells userspace that the CQE spans two entries. Don't pass it on.
+	 */
+	*flags &= ~IORING_CQE_F_32;
 	return 0;
 }
 
-- 
2.55.0

