Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512329;
	b=h29OFRbotJcldAufst+2+UJWIR/zKkUjkpKBVWDZ1hYHGA7FBgCV5R+oCgL9Ft5YaRwO
	 Gz11iUsCaiYU5z24fTVQSbw/5NxY0MXhuvPxSlhE/l7MXpTRGyL/EcRQr+dgwnydzN0ZS
	 OmaQpPhSNWk5sZh9Wlwewne83sgPPSnL6I4NjdvEoITY/BYC/TtLpDCGs56jRUizJbUhm
	 994Xzlum+zJKQnhwgBZiXrn/e8OVSOFqXILtimR0qseKjCUapnfVvSaKkdznCQkXdq555
	 nmxSDPkZfLPS+cxlGjKkLWZ/u4pvSM+7Qwl0Mf7B3y0uQADtlEg/gSe2zVCmL0TBUjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mj5d6cpDNOJ8IMNM/FrFlgtOpiZT6rEKeNGdh2ieXt0=;
	b=GeF1zDBfTxMPq2QTlnnzdEC27tQZbsvCTXIZMzNt3yqqB6r09AjwsCpkSc1I6QTMiUne
	 Anoudn4ONufNA8fmRrUEYfgpdd/KD8DRXPIKULYKE99DuzcIOOeUa4PD8H67QmzXQF/3C
	 4UMW9GJ06QjlVSgGz28tricmYUasrg2TeykqU+p82PSaURXH6w/DkRtSDfNZD/8JrNoqI
	 +FbNa7qIf572DIqEwADfuJN9lQGxeoPxoDrBJvtD2NuhSO20pWdHMzOnyGinGY5XkdEn3
	 F1fDNI4535OO2eZAMu6ulzlupikqIM8DV/Ut22377w3dUdmRf5T9+7jLcYsLdlOH7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cmGtqllz;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0704606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0704606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cmGtqllz
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-53dbe9b8d6eso2179467b6e.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512327; x=1797117127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj5d6cpDNOJ8IMNM/FrFlgtOpiZT6rEKeNGdh2ieXt0=;
        b=cmGtqllzDo4iW4eRzqlbfjgQRxOba1k29LtrEC1mIuqwrp9vlYkp7Itp+i+lxWh4yD
         qalZ24W9lCb6OoV2al21e13/JZGk7rrZZSw2O3A30OVvqn1t4DFZCKf6fFVYN8zWEsI+
         6Sv+Mk+Ok9pUqF1ueR9aB/eRKSW1/cP+UcR9UBsyMt0CYV7yWgQ8Tds8jd+dhlQesTmG
         vWcJE4nOfJuwE6/CYdsE4ZOAYl+DuNfGLG6QZd7Tgs8hrM40x01fSCaIcICCXMGw2J8V
         3HM2rI0L2DEclS3pzFg6UPodqfX0d5Mq53tbfuMCzH6e6kOEZ4D16xQst6cwdTyRPgqP
         ntCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512327; x=1797117127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mj5d6cpDNOJ8IMNM/FrFlgtOpiZT6rEKeNGdh2ieXt0=;
        b=IqBRZCf/U9Kq4pcxYDGUXt4YPKl7DFXnx8vfDya/63aferWKBn8Vjv9nvTuftBfLZD
         jsOUf8/V+4Vnu+nKAIy2cPGL7ev7lHJ5nfe1kAudiCRqDFeE99PV5XBDcHLsTxC3PN+W
         geBTRV300UwiS3wBPTYCsbe1IFA1R1C3hLgDT9Dt7iFX8kYdNmJNkCdyQHQJ5z5bKNzx
         SPDBckhrpi8QRZtqQ4gnYZ0AgtmFkOZCKacHS+5sVR6BNNThmRYxyrqNpI8uunkPrz1x
         XL8Ilvk15JLGyPSt9Zco6/8gTRB8S5wkSne2lV38GTsPgyk2Ne+2fL+HFAQqPrhPkomI
         4/sw==
X-Gm-Message-State: APuU4Z/Xtphn1SORWcTOv3gt4LXCylT/yBBUeor1u1QBCj4E0lRO42Ab
	x+AHa0f+ECKso7Oa4djwgf7373h3uW3bw3XT/DTyvaB7enldO7l1C2BK7zfLVLl+83eEkD1HRS1
	cCf1Sr5A=
X-Gm-Gg: AZFdTZf+hwoho9snsRWZKf5U/wuqWJ5yFoaS6qfdxRv/9qwlnbY1FApZImp3DkYW6SC
	L2Qw499LMgDC+Kdm65PVAFokCasUXrB1axe6Udc1ACEdU6d5yz6zN92CS4y747tZdrnF8SrYjr9
	PwRYxz+Sas3cxMrHhBZisF5XKZJoZzizBl9FMr2X0ZUlRy4/eEc9CzwyNBgh6/d5lZOPssB0a6q
	bhFqdCuCekJFqZLACwOzLuEp6eMh7LwUePictPA6lvguzJWuxMhGKPqm61azXmP5dgdgCn+9Yj5
	Y+1BO5NaaojvUnEdf0yKyEUnRMEHMsDuGLsLCc3HO+RQc9uoj+EaB4EIZgjAa4KW/x4vvvJxvkZ
	hFuYLs4+/hFJcH43wo0tq5lTwjO+OA/qAdZjqWxmyzALUXlqqzZz+VKufruwbd0m3TQ/JGxzU2P
	9LecTFY4NkfZvJeltjlAjM3uSlVCcsrwKz7lhS+aUUUNJX8JvZ+dbnTBSTdYPmd3vH6RdH4RbBr
	0sYyE6UuLKHpoySJtsZDA/PebivTIm6qpEkYev62+htCGYbsKvQnTWm3D8PUZo8n4bpAnbRQnR0
	MJqVK0PldcT5a1LO19WwHhOvI4L8MmQs9/G+HSHK7XDyRR+MvwWrSP7pjIkbmcAiQwe9LNCAW42
	D1KLMlLU3Fpr7u96UeqJc39L3+YzkhHAPf9Hegg==
X-Received: by 2002:a05:6808:4487:b0:4f1:a3ac:a637 with SMTP id 5614622812f47-57f20811306mr4383822b6e.27.1796512327663;
        Sat, 05 Dec 2026 15:12:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 09/14] io_uring/net: don't count the buffers of a send bundle
Date: Sat,  5 Dec 2026 23:11:42 +0000
Message-ID: <20261205231147.4095031-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit 449c7dc8502404b3a95ffa75cf5b54be5350fc49 upstream.

A bundle send on a packet socket with a TX ring can cause a
slab-out-of-bounds read, if the frames in the ring hold more bytes than
the iovecs of the send.

io_send_finish() hands the result of the send to io_bundle_nbufs(),
which walks the iovec array and subtracts each iov_len from the result.
The walk only stops at zero, so the iovecs have to cover the result. But
io_send() only tests if the result is below the count of the iter, and
tpacket_snd() ignores msg_iter and returns the length of the frames that
it took from the TX ring:

    iovecs                 = 2, of 1 byte each
    frames in the TX ring  = 1, of 64 bytes
    sock_sendmsg()         = 64
    64 - iov[0].iov_len    = 63
    63 - iov[1].iov_len    = 62
    62 - iov[2].iov_len      is out of bounds

The send side doesn't use the number of buffers: io_buffers_select()
commits them at selection, so at completion io_kbuf_commit() returns
before it reads the number.

The fix used here is to put the buffers of a send bundle without
counting them, so that nothing walks the iovecs with the result of the
send.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index fa70b07b73f8..09ef15e0700e 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -533,12 +533,10 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	bool bundle_finished = sel->val <= 0;
 	unsigned int cflags;
 
-	if (!(sr->flags & IORING_RECVSEND_BUNDLE)) {
-		cflags = io_put_kbuf(req, sel->val, sel->buf_list);
+	/* Committed at selection time, so a bundle needs no buffer count */
+	cflags = io_put_kbuf(req, sel->val, sel->buf_list);
+	if (!(sr->flags & IORING_RECVSEND_BUNDLE))
 		goto finish;
-	}
-
-	cflags = io_put_kbufs(req, sel->val, sel->buf_list, io_bundle_nbufs(kmsg, sel->val));
 
 	/*
 	 * Don't start new bundles if the buffer list is empty, or if the
-- 
2.55.0

