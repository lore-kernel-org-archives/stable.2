Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833914;
	b=LVo9GBjdsE3jkBz+FHTGKi5JhWT4mNzcM4QrSZ+7g+Qo+wwzygvBDLeApDy/cTK4y3Ey
	 veQqubZBkyWfKh1zDLSS1YRinIAxJcd79mPB/sb7SYyyFC6deT4EGNX++hipkQ8Fo94G0
	 XhkLNgDmo6oguQ6S3sCob4Xrx9qYDFPX66LHjYy4ZuJMcrmUIMXBvKvntBvSH7zn/1MFC
	 kvB8dZBQdEnO4PNzRGal8sRukZklQ5YyQcYAWjK0Zz4PNM4JAjNtoxy4b3NjZk14ZXUbR
	 r8F8n7KAU6EhAgwb+6b+lhzEiJGyde/AsnwZCPjRo7uz5Ezd6Y2P11WHjSKEd6BAybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=drYAO9jj3h2TMMUksY5PD1HdMVtjcQDBa3HrvBaeJDc=;
	b=tQXhdWgbfQukdcLWDP3OakzY/Kna8hFWyJby2bTPIRKJ9F/f7pROjftRFnPlA4wW75PH
	 7Iiby52OYXywYDM9R1eVVuyQ9Bri4AEm+IFJv/p/WojtRGuth0JcOe3D5NqPM9qMSH8Gt
	 TJAl6WPz+RyBnAD7bTDkwFgRmqLBI4QFXL0e9kzOOelmnwblAZ6NbijGLlOGNfqUvBUl0
	 iPkQbGW5sAgn/ItvSbqb5X+MeiDiRssI9I9UVBzh9NbCy3j+oNyzHFn7DpXSQrBhCGwDu
	 xBnkvrIpWmOWhiFTappWSoVtLgyXk+jsTcoG02P2Lg4DW178wKqLwxQnojrSDqdBOag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HFYgDN3I;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF98B606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF98B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HFYgDN3I
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-592db0bd7ddso2572051b6e.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833913; x=1799438713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drYAO9jj3h2TMMUksY5PD1HdMVtjcQDBa3HrvBaeJDc=;
        b=HFYgDN3Ih5zX5FroTDfojTTwRQYkNYMdMi0545hzdlVz2F1Md+bxYMoYwVeygMNqFW
         jaAwOwLSSwLFeWKiBcNo81Dz8gABcBuK8v8d7oEwcfmPrSF7MpJqXNmUWZcjYj0x/3ts
         MBrRnlO50jxi6rSCRNgZqsQTF/MMTx7WgMbXBRxhKEQ6hzF6FXtepYuXi5kjUSq2NUji
         sFfrXlP6ybCOtQb/DrrTRlgYkg2osmgOTiEwjsj6r97Y/pWf/otSr2vNwN/XiIT6zEpm
         7gLWoO88FJygr02Q1l25eCirjaaQ35/yjPVwcGzW1iR2T5jzOYF69ShUcx/P9ZTycC8s
         2jgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833913; x=1799438713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=drYAO9jj3h2TMMUksY5PD1HdMVtjcQDBa3HrvBaeJDc=;
        b=CUpTuY+vgDYq3B3LewXvbVdM1Jh+Rt1d0Wx+HoKxgU1XsKIqanarVgOqLobjXNmnfv
         0SprxAzfu2jLGiB6qXSx7aMYlMdYVw7vTJOZm+bXqJXIja4VCd0dmj5kZiHewcEdYnBf
         c9LSmL4c5Cr95imoBchulc2HBZcSCLDplp4A8dOOhc3EQTzVEK6+uTqqmxEvpiNDcyXs
         NwVNXdwOjy+x5/4vExM6ijL2BqIXhvDXLemu78tREW9GWOMvfYX3rv8lnNxOXfrsmXyj
         F+JctEN5/LgPKtVPJLzTvGlCa5VKNipH0dig0wTfiUg0HvpCoMkrD+ooNeVb2whESjS8
         rYkw==
X-Gm-Message-State: AB4q+uGTVcgd9ahMTRX0/rUZIKnTCc1TPBEFsAmm7ZtikuW8THAFr8tm
	E1wNfiK4ahAc3F7IksPZr5BQ97DMnrBZ1zLSs4JDp8uXrW0NEWIdXro53OCKb1nOINZjGF7xkSW
	Oy+u//l0=
X-Gm-Gg: AZFdTZde5siONwbesgV4LsHYQlDWclzBTokEkfLihkNznPDeOL/w+8XtZh01lCU4aWS
	Vd/qLawyqt00WzqaVPXiGXsu81CApSyfqJ1xVC1tnvaDjmOeYonsROgxmur6KFgHQDizqwn95t0
	AaOlUwW8KWlHom6G4Kcuuh0JgDljFFxMO9BUcqRe5uSOlYL5XKcg2zqjefTI8dE90WtT6CSXkT6
	oPMSLnQwULVKPtL+UbPGlelyGPXPf86E/YuWEOTZJA1QfFrJctSkkil/CvGhyVQ/TA6z14Lvp7N
	EVCiBkno9u73rwMozfNHYJu0K/V3YTptRqvoWFxDOOsvkCl5Jm5H+TiPaOtlRLNNBCOYdl9yLb2
	N3ryzuI0UHdIL0eGpbqsLpoSdCj/slqNFaTA4hWZHS+DS5+4xaq83D6UXYlEOeia5d9QcAEebT8
	dHgalbJgwSNzfs2zyXyVARuMTc0AQZGBpHLe9qNB2NZxGZZc8T+1Ieg6rmNBE2u/HKYWtwEn6Ug
	gsf5d2WiXfAlC/NozSdqraO0e3RzWrxRJdeEL7C9cxhDrJ8C/3N3kuNxp9SkHEFvwOKm5Z+7SW1
	NvhOmJb/Zwxy/UIR5XYkMnMTYqIHPvI8mbKmDRiyG0X4ATyUJYN/RAk15LlSx/csf9Y4eFsuClx
	eyIPEcOPgD1or9iZcWcvzcQUzkTlAQdmylwdQ5OuUnTSQb+ORYZJ7Q4mFwg==
X-Received: by 2002:a05:6808:470b:b0:57f:862a:d1a4 with SMTP id 5614622812f47-5899d3b259amr26698524b6e.46.1798833912931;
        Fri, 01 Jan 2027 12:05:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 14/21] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:04:39 +0000
Message-ID: <20270101200446.2885154-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

Commit a5734129720c2af321ead3eb5e8f06c61ca1d1a7 upstream.

IORING_RECVSEND_BUNDLE is documented and implemented to work only with
provided buffers (IOSQE_BUFFER_SELECT), but neither io_sendmsg_prep()
nor io_recvmsg_prep() rejected requests that set IORING_RECVSEND_BUNDLE
without REQ_F_BUFFER_SELECT.

Reject IORING_RECVSEND_BUNDLE with -EINVAL unless REQ_F_BUFFER_SELECT is
set.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index a7415ba2d24b..bdaf19adbee2 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -429,7 +429,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		sr->buf_group = req->buf_index;
 	sr->mshot_total_len = sr->mshot_len = 0;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		sr->msg_flags |= MSG_WAITALL;
 		req->flags |= REQ_F_MULTISHOT;
@@ -863,7 +864,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	}
 
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0

