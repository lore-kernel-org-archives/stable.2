Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512395;
	b=tVDCXIM4vgV/ttwrZ6jrns8fgI6oZrJd4/NU6DAfL1iyjUPLWSibfZFmR8+Ou+eCB/qh
	 RwLUHiGk3py7XklcXyucIip5mZrp52LP9oWXsOeCU2lN1l1QBSRwYUsjCdZhGeroXY/eo
	 kJn+1cDbzLrSt3G96T+hX7EEwD20sNw4ThmTu+1ulJwBwfxneYnzu7a+oOoVqiYMxP8+q
	 bCjHk0I82Y4wNAHbhtPnbuKrQyITonw7TYDi0hP966Y+tSX3TsotPJIbiEIsWQ2X2Z8ol
	 AiQU9R79TqagOQ4GtNQZOPqh4NS91N7CXgI/lIJ3hbIGcaullT4sc2E6P7sZFHBlzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=raUcrBN2Xgn6pp3LZ4LXbvDeZvKSnvNlURi2orIxVKg=;
	b=jJ5qGiCpW8f3oghVE/c6SPqmlRuyF0Fz0WXpTXBB1JNvDIoeOdp4HcajeFp69U8CqCvs
	 mvkBehQ/RB0QPi1x+u1UMQqniHTyFIzW0GskmyVXtrGZjyW51dCEHaS4YvWN0NpTHxlNd
	 nb7DAPe08cnKKuDUcNfT5OgT1Q6IYcB4jam4fH5MT/iifWTu8TpnCznqfxyCcaWws4v0u
	 Lx1BygGzobEtRNo601Db8zfSBI1OO9QMA21EqHEhWXy94DD+q0nHA34CiG5aMRQJcCxcF
	 9+xxnGeyKA7rk/86Nk0DZBPdZ74IHEHtNlN7Qi33N37xfUZLEtQX3Mla/VPtIWVqkjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zBYuzn+S;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0516B606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0516B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zBYuzn+S
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-85a5455bd3cso1220306a34.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512394; x=1797117194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raUcrBN2Xgn6pp3LZ4LXbvDeZvKSnvNlURi2orIxVKg=;
        b=zBYuzn+SWCKXgwybm5tg+eaQ3RIFw4NBpON51+1fdbT8JPItDmAdAbM0nYj39SuAmz
         ZO3eSuj3wlzUoE080rGn1F+8z9h8vFObvbHr+Merry38OSMSwPo4wMZI4f/n5ZMArmwp
         /1284UePGLz+Fcy+sUD3fMdHO8F/rPL0azVDJetWdArcS2jeNvtCkGfTkVza60ZVNeOa
         T2DkNF8Qy1NKvWd8nCqo7B5IaDDDkrtpqWkAIQeRS/HxKvCv0YheRv2tQ0rgofr10X/E
         CJGyuTfYmS5s8Eb6ZkCg34AmEz27gJ/CGoc7e2Yt49ge4VLMcXacQjcGd7As2Hf/m+sA
         g/sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512394; x=1797117194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raUcrBN2Xgn6pp3LZ4LXbvDeZvKSnvNlURi2orIxVKg=;
        b=xxQIcC5QCWtGuGZKtBEKD59q86Rv+fCSGreQSk6VHmpjU1oHgzGomjuG4gvfDjmH53
         KXU23niYdrQ9EIz1/XJJnWes0C5PmW+VqTJmv4pu4Iscy1S9L36od4yWvYRvOhE7E/WP
         5RksncTZVnjMemPERXwKhLKE9Boyt/aRQ1sg2Vu9ONMPuKwv6Ne7UepAZhV4paBk6Efg
         tBR7DHZ9LiCkW2t/4of+UMfVRk/a4cxufC2PdqWJqmBKcAlYLeRFVHX4z6LmiHcQTUIi
         yv4au7G2/PaxmQMjlZ1eA+mxIgUHvCnyZNLEZ+/kXXCK756JBD10mYIQtenVuIgNOurO
         SEsQ==
X-Gm-Message-State: APuU4Z+plNQG/evvEDIj/pzGNTVmnC4RGcj8aQd1r0mOtmwnBfMw+GbV
	8kv8JkQHye6Lv6n5qcXywghtcqvPgWlaza3Uzwkr6ziwTkJ3+ljAypcLnUpyWVH68v1UrJ0mWEO
	ELVwrHvA=
X-Gm-Gg: AZFdTZcXlZN1mcFd7mPvPMKFCooILbpPo8VoAJQe6zgjvNJdj2N1CCpH7zHKwfat2E6
	QqgG8nlCNOtK245c0Srdhh2bVj/OKiUH+htzU02ybRvx3c1Ze0yLdEnTRbbIOI7dzhFXDzUr5Z1
	zs3dhxwEQ8R2gjyygMVo72+8gtCbgJ54XMdW9Lr3qxBs06LWK6BA0Xy3/mrNrQ0MXykwakJy8T1
	RmgSksjsUhE8SN004ZdGfbhPzOJMPIuOBsHPDPEs3b/MuQ5wrdkKjbDaYcFsbjSvKWIlDKpyAl6
	GIvSV6PtMmVvpAIUriKchkQ33A0NAWcwrl4P8g1un0EINrje1HPGzXcHPCxvl04Q/sU3SKN82il
	HsqxnApZlrVyP6PC/GzoFAwysr5a+hH08LJ4ooFXDpIpwJ9Ukx/m/WioBVMWsDQXnpY2DAKTTo4
	Nb91g8BYFygL5/wJuHaF0R9H213THFlST2WaLSY6n+KwWGfvyq4jmrF+3NHs8TQoNoLOt49bIu3
	nK0zCPjpVU7XAsEHnLMmO+I1yfwxL6b/l1FCaU2UXPiKOFMYj9LGRj/L7A2KeSEATieHGzsU88g
	SCIdGNLXonM3JJYiLigAZ/mVji2FqA3qi6Vy9fKh421IPBJKk8ZD9c6Lahk6uD6FbxmyXDvif8k
	DwoXy5CuV9eJEK3mHEyZqYcmcB8Jkabu1wQg5
X-Received: by 2002:a05:6830:2702:b0:862:b76e:3a73 with SMTP id 46e09a7af769-863f89f0a19mr6723612a34.29.1796512393981;
        Sat, 05 Dec 2026 15:13:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 03/15] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
Date: Sat,  5 Dec 2026 23:12:53 +0000
Message-ID: <20261205231305.4158103-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

Commit 2f70f2cf62e87b908f301fd78b2d01308cbf2ea4 upstream.

A bundle receive with MSG_WAITALL can hit a NULL pointer dereference in
io_net_kbuf_can_retry(), or share ring provided buffers with another
request of the buffer group, if another reader of the socket takes the
data that the receive is about to append.

The buffer list is only known within the issue that selected from it, so
io_recv() has to commit or recycle ring provided buffers before it
returns IOU_RETRY. On -EAGAIN it calls io_kbuf_recycle(), which does
nothing if REQ_F_BL_NO_RECYCLE is set. A partial transfer sets that flag
for the buffer that holds the data, and nothing ever clears it. That was
fine while only a multishot receive selected more than once, as
multishot excludes MSG_WAITALL. But since commit 7c71a0af81ba
("io_uring/net: improve recv bundles") any bundle receive can put its
buffers and select new ones, and the stale flag covers these too:

    io_recv()                    partial transfer
      io_net_kbuf_recyle()       sets the flag, commits the buffer
      return IOU_RETRY
    io_recv()                    fills the buffer, msg_inq > 1
      io_recv_finish()
        io_put_kbufs()           leaves the flag set
      io_buffers_peek()          sets REQ_F_BUFFERS_COMMIT
      sock_recvmsg()             -EAGAIN, the data is gone
      io_kbuf_recycle()          does nothing
      return IOU_RETRY           buffers mapped, but not committed
    io_recv()                    sel.buf_list is NULL, no selection
      sock_recvmsg()             partial transfer
      io_net_kbuf_can_retry()    reads bl->flags

The fix used here is to clear the flag when the request puts the buffers
that the flag was set for.

Fixes: 7c71a0af81ba ("io_uring/net: improve recv bundles")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 873d66a06b36..78d29008919a 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -428,6 +428,9 @@ unsigned int __io_put_kbufs(struct io_kiocb *req, struct io_buffer_list *bl,
 
 	ret = IORING_CQE_F_BUFFER | (req->buf_index << IORING_CQE_BUFFER_SHIFT);
 
+	/* only covers the buffer(s) being put, not a later selection */
+	req->flags &= ~REQ_F_BL_NO_RECYCLE;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFER_RING))) {
 		io_kbuf_drop_legacy(req);
 		return ret;
-- 
2.55.0

