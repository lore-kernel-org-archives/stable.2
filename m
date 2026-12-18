Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552160;
	b=10s3wo22+k51zCh4Fe7aVRmoP/fZeSuLmzZqtfng0dvKU+kkKIKI7mPo2xyHYKEnlqcq
	 qYBWwd7DeVNN0bNEwSy4v0G3kAMG0dSZrT63uOlL9NZ71P3vYYUTwy4AfCxKopwj9kwgP
	 wyy8LjqLW1euuUU8GFrCHFkPO2QpNmi27mdQz86xrXdBJbwXEOhUdGv8MFd824QyPc2WC
	 spzJszoOB5GQ/Bs+EnvwjZcv0iDtq8lfrun9s/a5N+05Cc6q61kqxIZO9gjtQeWsGcfBE
	 7C9eDBtkBxmHxUStfZZmLBPaTrn2KqeuZegiiFOUHORHVEzt7el2gyLB5B8oHZVltkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1YKISQtOEnmk3ex48qiC9W6qLSgs14+Keqq3GCAcflY=;
	b=i5bDUX0ayA6AtaxP4Grcd0o/4qjl1odgmAHfKQh5llKsyDEmZ6U3bfum+qtPYpemrdb5
	 3d1rCiPadohuvnGV129bA/kZS27vqJD2bz62YdtCUFnp4gT63UIblx7nNMwLSH5v9LsYv
	 WwNgKrs8oo04Jp6n9h3apCFPz7aScLLR7Mk11Kg5PuhXZ0EIYTvow2L7YS1rH3H4PB032
	 Sp9hPOd2LxJcM59B/oMOaNldNGVTBHQkOp+ex4KnOqURRPMO+hC4wI8KAAaiNhW69pcbz
	 l+/+KTbsD3nyoNMscz4ZeiKLY0UMgY3NDXtJN00eHIju4QO+Ngv4G2BNQCdW94aJCqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EN+L7hO4;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1BB606A329
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1BB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EN+L7hO4
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso1272737e87.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797552158; x=1798156958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YKISQtOEnmk3ex48qiC9W6qLSgs14+Keqq3GCAcflY=;
        b=EN+L7hO4zZp2q3FseTb7h0xvpwF2wmTlRNUAv3pA+8YOwoQr76g4N3MidI1CUuF97L
         YtK5RtESa1S0/acByYE4xtrK4A2p00vEOWw5DeOOLAazS9lpdHhAizYxigTTPJzNf5Lh
         mKBwdEig0AOWEao0FcBohQV/+mLpxZLYjd52hq+Q0co+T3EsTzat8BOs6F1zOT4OOq66
         v56f6l1HP3dSVTrBLB9G2s5xq2pl1b2/3cyziRiJr7xr6ugyY0V0CtpDXafzUUaqzfa+
         IlyprXhfjgMvw07dVLvjy5hfs+tdAbJcPnYQT1Y1L1+y0u2ir34VFUbPTHsOsbxtD+5d
         7RwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552158; x=1798156958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YKISQtOEnmk3ex48qiC9W6qLSgs14+Keqq3GCAcflY=;
        b=JOfwlt/T3AiffuSQ3bo+YsIzSMk+ArWJvZpEHi0cj5PQXQl7ew8wQmW4aqOJ5m33TK
         TOjvzKUMqWL3QU6jpwKLqWITs5ljFxGw7SUnw5iy2cMSxWByLFzqvlrGji+7oiO79uLy
         YY5Tg5zb9wPUzlQi9I/FTyoUi1sxG6Z8NIrbMrXXlpCU5bqAhtDvxiN6RBShmzOtn47c
         AALIv2HPd7TWsgctBA3YSvXs89bCd6SP6M8mciPxZAsioQTB8PBvPo3KASZhFYljpE0O
         D2rGWmjtBpQ8fX95qDjxXPEfu3bgSWVnJKHLqj/Iz5hjnV1RN5WfGeCvD7bpOgCthTNJ
         1u2w==
X-Forwarded-Encrypted: i=1; AL+hErGwi9dHWPPpbGbYgthPjCX0BO278TIxQp9xGRY5dOsUamdDecqjiITceYHH/QSU+C1tEtAiSQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkF3Usd2qQd7roB5D4sKzZLOML9cGVteMNwJSqVYkCmX1HKBgN
	UpwH/7t2KVOStyV4s965clkANjk4yjMawms4iQgklnr35qWNa3vJ9fUk
X-Gm-Gg: AZFdTZdRqY9mu8uGryOxekna1Aza6ERUlg7DvfwjOU4jpPJYgytupvR/cOicgKKXnIT
	mIMdzV2hEJZdT0u6rOfKra8ROGuBILThW0RBbsehEOk+qvEd8/3nSpmK7MjVdn0GUhYq/AWuTjx
	FwM9BeMoIB7PgOBJ3UdJwwkUg/t7JPxqeqanpmyShndV+P6AgL/pSiHUZ5iyr0OizYOqAWq9CcS
	o0eOYnspN4v+l3qc6Ekd9L24xE9QMLvrbcY5ehODladciWrt2GZIF5Zv2N/5lFHpuXyl+JLsiXL
	EUOlJJDEV0UX1HRNV8oe3x3LEUZcYTl9wHj6K7zef4lHRrb5nvlnNoVYXYxNp5dVSzaCRh1eBh1
	30K2xcbk+UcnmsU1+GQGpw83GUNcBfioGUye1buMdgJFfHrQpwB9ag96hbIrCeYssTfbwlK1/BD
	l2BUt4jm+fE8KOxaOdEwe3Nu/GYuAQf+YldWrkxAI0JzkcB6UtuErIKgWAyIr3yP7lGEigjsJE0
	RbGnA3zqvjYTNKOTX+4SDQMQc+2qiozYxY4fJmVEyb/jGoaGGlR6wppSpsPf3pRtW8Wk1hp+tX+
	1f/gymD0ZrA29jR9kuIjzubICG+1Gqa/MspH5zGgck/QWRZndC3ZY84ABKmfVtLzZcAjZDbLsQb
	cY4Kq5HNR1PkIVX60NRtwAMNBSSxgTSNGn/X2NL9Pw5Ed
X-Received: by 2002:a05:6512:6ce:b0:5c1:53b5:92c9 with SMTP id 2adb3069b0e04-5c55af0a4d2mr1072896e87.12.1797552158129;
        Thu, 17 Dec 2026 16:02:38 -0800 (PST)
Received: from winde.lan (212-149-227-219.bb.dnainternet.fi. [212.149.227.219])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c5c9sm2055936e87.51.2026.12.17.16.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:02:37 -0800 (PST)
From: Elias Kunnas <elias.kunnas@gmail.com>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elias Kunnas <elias@kunnas.com>,
	stable@vger.kernel.org
Subject: [PATCH] tty: n_tty: Prevent input loss and stale reads with EXTPROC
Date: Fri, 18 Dec 2026 02:02:13 +0200
Message-ID: <20261218000214.3642672-1-elias.kunnas@gmail.com>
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

From: Elias Kunnas <elias@kunnas.com>

With ICANON and EXTPROC set, input longer than the read buffer can
be truncated to 4096 bytes.  After the reader drains the buffer,
switching back to canonical processing can also cause subsequent
reads to return stale buffer contents repeatedly.

Canonical overflow handling allows input to continue when there is
no complete line to read.  Once the buffer is full, it backs up
read_head to replace the last uncommitted character.

With EXTPROC set, __receive_buf() publishes read_head to commit_head
without waiting for a line delimiter.  Backing up read_head can
therefore overwrite published input and leave read_head behind
read_tail.  The resulting wrapped count makes n_tty_set_termios()
publish a bogus canonical record.

Restrict canonical overflow handling to locally processed canonical
input.  Use commit_head to count readable input under EXTPROC and
allow normal throttling, since the reader can make progress without
a line delimiter.

Fixes: fb5ef9e7da39 ("n_tty: Fix read buffer overwrite when no newline")
Cc: stable@vger.kernel.org
Signed-off-by: Elias Kunnas <elias@kunnas.com>
---
Affected: v6.18 and v7.4-rc7; the relevant n_tty.c is unchanged in
current master as of 2026-12-17.

Tested on v7.4-rc7 with the three-site change.  The overflow test
reached its 64 MiB limit in 8/8 affected cases before the change and
0/8 afterwards.  Under EXTPROC with a draining reader, writes of 4094,
4095, 4096, 4097, 5000, 12000 and 1048576 bytes arrived exactly and in
order; stock corrupted or lost bytes from 4097 upward.

Delayed readers, nonblocking writers and repeated stop/resume cycles
completed byte-for-byte, and a 64 KiB transfer over a QEMU 8250 serial
port completed after throttle and unthrottle.  All 48 mode-transition
cases matched stock, re-entering local canonical mode delivered pending
input once in 6/6 cases, and the 57 waiter/poll cases matched stock.
Ordinary canonical overflow, erase, line termination and noncanonical
controls were byte-identical to stock.

Compatibility: under EXTPROC a full buffer now applies normal
backpressure, so a writer that previously completed by losing input
may wait for the reader.  inetutils telnetd's nonblocking master loop
appears to handle partial writes and EAGAIN; that is from reading its
source, not from running it.

Found while evaluating EXTPROC as a way to pass pasted text to line
readers unchanged.  AI assistance was used to identify the problem and
prepare the fix.
A reproducer is available privately for the maintainers.

 drivers/tty/n_tty.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index e6a0f5b40d0a..854c5a90f9c4 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -213,7 +213,8 @@ static void n_tty_kick_worker(const struct tty_struct *tty)
 static ssize_t chars_in_buffer(const struct tty_struct *tty)
 {
 	const struct n_tty_data *ldata = tty->disc_data;
-	size_t head = ldata->icanon ? ldata->canon_head : ldata->commit_head;
+	bool canon = ldata->icanon && !L_EXTPROC(tty);
+	size_t head = canon ? ldata->canon_head : ldata->commit_head;
 
 	return head - ldata->read_tail;
 }
@@ -240,7 +241,8 @@ static void n_tty_check_throttle(struct tty_struct *tty)
 	 * mode.  We don't want to throttle the driver if we're in
 	 * canonical mode and don't have a newline yet!
 	 */
-	if (ldata->icanon && ldata->canon_head == ldata->read_tail)
+	if (ldata->icanon && !L_EXTPROC(tty) &&
+	    ldata->canon_head == ldata->read_tail)
 		return;
 
 	do {
@@ -1698,7 +1700,8 @@ n_tty_receive_buf_common(struct tty_struct *tty, const u8 *cp, const u8 *fp,
 			room = DIV_ROUND_UP(room, 3);
 		room--;
 		if (room <= 0) {
-			overflow = ldata->icanon && ldata->canon_head == tail;
+			overflow = ldata->icanon && !L_EXTPROC(tty) &&
+				   ldata->canon_head == tail;
 			if (overflow && room < 0)
 				ldata->read_head--;
 			room = overflow;
-- 
2.53.0

