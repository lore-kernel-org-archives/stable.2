Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888075;
	b=FxXJyCNY66MUrKqNS4qQJcJCo9ei5sdnZvb6Xqu3KMD9EK1D1B18vVgiIn43nbRcxfPy
	 HTYeSVnmwi9TuBvLCvJn83J0tO4Nwb+fTmG7kIRrNZumF5opzLAzlJVdosWVVQKtBFfpO
	 JS7QHTfNrISEw22Q8nKKyVwhLJeAecxcbDrHGMrNe6GsaXXWkm8dX6dQQU3mOjj3+XL4L
	 r7dSnU0nc1XwS0yOOF0MwjWAFRAN5cXGRRjqTN3Iqr4F7ph3yPEBgeDAFKp04zcDVqIJQ
	 efXRxD+al5q42naBE6txcvqHzBORrhjxaA3aLhndYBjjxnpWGMeGXCzCtdbLAs4Ib7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fy1T49Jrgss1wFMb9eSMSLYo6sO6tSUISvJctcdM9q8=;
	b=fATQ16nVBcgxQEGcK+urM/p9WNKDVEYru9AYHbvcmxs7pky46OjBvv6fL9xcjwBBkHy4
	 3JjavijH/AwPg9oftw15jrv4FvkynSPaTs3yjrzRDMqNo+w3KJ4pLpxuRclDT0Ja4lKlc
	 +tzNjgs2/CFfjs+7BgNNtgmJVnlkiEbTJW3HOiANX/0mXNJTHsLfF3dPchJaPHkqr229P
	 yb4OEirMmVhKhkhS+BStS7Qc1aU6ZPylX/vFbvC2FnGrIWKOOM274aNGoAC6kzFYEt8Sg
	 UIilHduvZihjCrBwz7afA6q6UuX0J8U6UBayW5U1yWbaIEdZUhdM8qI1QP/Y6KM4PQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNIUj9DE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F01606A693
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F01606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNIUj9DE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso85130175e9.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 03:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888073; x=1799492873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fy1T49Jrgss1wFMb9eSMSLYo6sO6tSUISvJctcdM9q8=;
        b=LNIUj9DEBWl+hMb8YuHEWrbBKfb2j9N6Gkg2Jon7WvkEcPuKTdh8+hFR741R+McdmR
         obXkYiPOTd5GFThw0rd6hIjDAkteEgu991Os2MsTqiM8b8gbGjfS1lERdoPtFq4O6FHk
         mPSEErAL9kTKAURarR+u1LIfZfgEduxScgjZi5VCb93VSZLs9YfwRgUuZ+5RP2x62ZDg
         COvWsSZa+iH/s2xDH+BsmOw+8WyFuF9zxfddJz7Rua4KWW6LPGzjrSp5+PaXk+gaHKOe
         N/3ZMhJBJqexhx/gnopgoYfvsek9U+yyhx+rWOgXf9RLEejaBATo5mIL+SJOiwXg71z6
         JUdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888073; x=1799492873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fy1T49Jrgss1wFMb9eSMSLYo6sO6tSUISvJctcdM9q8=;
        b=kVENNjSSaAfBpFuF4pmmJkFuEPapJL2F/P6py041e8Y1BOXGzzO5aKcISzfwp9ZEGZ
         vVFlQkYNq9aG2QC57snpNYPFIuiUcNKI2cUyyefvTTls1nNOoqpZCOYJ4XddHOOPW8X0
         bBSeuuJsYfcL0b8SKRL3/37TQsLrXW1Kaaq+7OKiX6lYXquB3AckNHTfBUQZhCuWQaPc
         0PpQs0wMFGlJBG5TWrkRrZq3i57PQ5h4K9gosoq66fwekhD9GFQ9wTTS3cH7+lRJdP8s
         RQkMDz6yLXrX2LQwFkIAwAJkb+ZvL8LjnAcg43ouTsSD9G0fA4/LM1RgaSeZmUuUyDye
         E4TA==
X-Gm-Message-State: AB4q+uF33zS9U5cZiec0g0Ccd9m05veiUBTAyCe+5iF1VbGgHWJMRP2S
	d1cvZtFY3Foeq+lKP88Tfxnv//cs2cGMGQIxP8kvEixDjS3P320Hv1tB7h5e3w==
X-Gm-Gg: AZFdTZcKpRz6sNuNza0LCQBYfbZ1dhmoj0FAw7ijhE4/ufUDIhqkPxsZpEIOhND65mq
	qktOkepy6bTXX5azwIaRYwSDCWGRFLobvpnS0VE8Ns46DVOPNetZr59VlFp8GsXJ4cIOqFZD+3d
	qtr3TaKy3cCCuRBH5Fus5HfFZ72wtbiC3sm/3xjL+m8ZJ8toOLSldK8x5J7ImCYxGMDISPiKpPG
	ZDhjV2/bY62JtBGBkSLQZ+GgPAp/JxGDH+7Ylq2/Bp2DV/1DASyiXY8HviS6lz8jIFgQqTa7Zaa
	EIkJHXhg/ewZMHdmPWRYqtxBzS3Dc4ZsOyZ3pp7QeUzNg5SXi/9iPFCmNdJeRLxnnSo+n/ScfHY
	/1Op7eXpIIwZnU4orhG2ycnap0dTh948uAdvzk278AsXXhB+/DhYC7/GNfOFGDq4pLjNOuz6Tuy
	DXFNiZi/8JGbktq5iynlj+RE0M6s/+7bJeblL/SIx9evJTtZg48BlbGJCZWhYdNGrlPoXXkgeMq
	FPWGFPnNmKfWo8KETNvp13mPRJwvxKYL/Qj6/iyWzPNvN7bNJosAYS5nhXJ+G/JobTLAEcIkuS7
	bq4GRuHbKFTK8GY1zzz4Z5C8Mt3Umvzz+lSPxowzZjKiR/T4YbS+o6O2D1f1pZ/GHVPIxuCvGv7
	PlhYhiOSdl/mqc9ABjXquEGEhRhHaJg9T873HfoojJWe3ArzQGLW82TK479uMP9Sam0rI2hB3AI
	iHHfXmZ0XC4RYjnIbJ1GZLXQ+YBKY/bljsXz/UPkssvg==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr472908375e9.9.1798888072921;
        Sat, 02 Jan 2027 03:07:52 -0800 (PST)
Received: from localhost ([2a0d:6fc2:4f8b:e900:7a8c:2814:6712:6d48])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bdb5d788e9sm782617425e9.5.2027.01.02.03.07.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 03:07:52 -0800 (PST)
From: Rani Hod <rani.hod@gmail.com>
To: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	Rani Hod <rani.hod@gmail.com>
Subject: [PATCH 6.6.y 6.12.y 6.18.y] ksmbd: close the connection after an incomplete send
Date: Sat,  2 Jan 2027 13:07:14 +0200
Message-ID: <20270102110713.303-2-rani.hod@gmail.com>
X-Mailer: git-send-email 2.47.3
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

If a client doesn't take data for more than 5 seconds
(KSMBD_TCP_SEND_TIMEOUT), for example because the network cable is
unplugged, ksmbd gives up sending. A part of the response can already be in
the socket buffer then, but the connection stays in use. When the client
reads again, it takes the next response for the rest of the incomplete one.
A READ then returns wrong data, and the client doesn't get an error.

kernel_sendmsg() only reports the timeout if nothing at all could be sent.
Otherwise it returns the number of bytes sent, and ksmbd doesn't compare it
with the size of the response.

Treat an incomplete send as an error, and close the connection after any
failed one before another response can be sent. The client reconnects and
repeats its requests.

This is not a backport. Mainline fixed the problem in v7.4 with commit
c0632d2010ff ("ksmbd: track delivery of queued TCP writes"), which adds a
send queue of its own to the TCP transport (about 300 lines) and depends on
other changes that are not in these trees. It is already in 7.3.y. This
patch only does what is needed to keep the stream intact.

Tested in QEMU (x86-64, KASAN and lockdep enabled) with 6.6.167, 6.12.124
and 6.18.71: a client sends 16 READs of 1 MB and then stops reading for 8
seconds. Without the patch it gets one wrong 1 MB block in a response with
STATUS_SUCCESS on each of them. With the patch, all data it gets is correct
and the connection is closed. Plain, signed and encrypted copies work as
before.

This patch was written with the help of an AI coding assistant (Claude
Opus 5.6).

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: <stable@vger.kernel.org> # 6.6.x, 6.12.x, 6.18.x
Signed-off-by: Rani Hod <rani.hod@gmail.com>
---
 fs/smb/server/connection.c    | 6 ++++++
 fs/smb/server/transport_tcp.c | 6 +++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index e8739b4..d25ce38 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -372,6 +372,12 @@ int ksmbd_conn_write(struct ksmbd_work *work)
 			get_rfc1002_len(work->iov[0].iov_base) + 4,
 			work->need_invalidate_rkey,
 			work->remote_key);
+	/*
+	 * A part of the message may already be in the socket. The client would
+	 * take anything sent after it for the rest of that message.
+	 */
+	if (sent < 0)
+		ksmbd_conn_abort(conn);
 	ksmbd_conn_unlock(conn);
 
 	if (sent < 0) {
diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 83ccf92..2f60900 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -437,8 +437,12 @@ static int ksmbd_tcp_writev(struct ksmbd_transport *t, struct kvec *iov,
 
 {
 	struct msghdr smb_msg = {.msg_flags = MSG_NOSIGNAL};
+	int ret;
+
+	ret = kernel_sendmsg(TCP_TRANS(t)->sock, &smb_msg, iov, nvecs, size);
 
-	return kernel_sendmsg(TCP_TRANS(t)->sock, &smb_msg, iov, nvecs, size);
+	/* A timeout in the middle of the message is only seen from its length */
+	return ret >= 0 && ret != size ? -EAGAIN : ret;
 }
 
 static void ksmbd_tcp_disconnect(struct ksmbd_transport *t)
-- 
2.43.0

