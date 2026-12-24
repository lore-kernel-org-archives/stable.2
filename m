Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147428;
	b=QtO0C9abh72FoJOUhz+GuzKk1/elPxHzM2CNR1x6uwd8V0R9V4w8yxR+lmhncAI+Ro1t
	 HnpKDqlh7SVVSaKU6kejCDIrIe8yl85cbbrcjfNdZXE8g5odFRqG43kJufti5RuhjVz8g
	 5oqKg6a1Qy/QX/DbhvAyxRHjUuDgTzAVuLDqYhxlThNlXiuUoXh3JpycPEeV8bJaEI8li
	 W4zEcjEcxW+NELQypFKP/xuLnt+EvAWb6LZ/WEq9OYhgiJhze6qAcY7VV47yx4L+5p6Hv
	 rdQsDBWq3XDhKOm748TUIBjJ9m4rfwhBLWwqDardyG/cVpOpHQ0VxFNXKKr7KvwGzBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cob3hEM4ceCAcpjLpQVoxEF+jxUs5M446pRnvUDZdwQ=;
	b=WLOAxgDnJ14Ke2tSusXKTxRLG8S212UMkAgxUtyUhDys5XTw00nJZarlti7wYWJwXau/
	 RGFzdP6a7z/+nb4YIjSMt/gcyugXSnsfEcMu7WPKvG1nMgnsJ8/qcSpJ9mxTS1QJA05FK
	 KAc3lq9N3Kany6YI+/GMk/QzAIpSogvIf3+Q1cJaavbUsbsP6yKokRtG4E2fOonmgu8nh
	 O/VXqFaDy3rrmerfNeGaOQ5xBh6fFFufci5EV7ya5xhXd2ve1kJavw2Sia3EXOFceVwjE
	 5eXcDMGyuy38S73Pknq9fPnRDMeKbj/N6TSnlWUQ0Lu5L0LJZXK0EVi4jA/8OGuJCRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBmyRfs5;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F8F606A337
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F8F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBmyRfs5
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so16528875e9.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798147420; x=1798752220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cob3hEM4ceCAcpjLpQVoxEF+jxUs5M446pRnvUDZdwQ=;
        b=iBmyRfs56cTuC0H+CD9OCViz5yUBdH0ALb4fIbN+/Vsj90xn9cqiQQ9LkGB0mkKcje
         IxjRbBiKo03lbhxtLPmAahj2NP9mYc+3RFN7S7be8YMGn/Mo9DPPGrnjw6ZGt4FfGifF
         sxn5zAWu1mHlpCrKvjjCnP4B8HOr/NexQ4KvYJcPa035Y3X/i2NrPltZn/A/hJ3RTxNN
         ZgmFAEqnZik/MMZ233XS0s8o6VFbb79ZNM0Dq1pUIa4yvqgp0ZL40xbJRJTllVJX6XzS
         G5FGADyqbiMd8GkLisiVGlRixrUqP9W30Nmqsb1tAGqv+zsZowCLcStj23X1dzFachDo
         vavA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147420; x=1798752220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cob3hEM4ceCAcpjLpQVoxEF+jxUs5M446pRnvUDZdwQ=;
        b=j1TsSQYluFoi8tHr73tSXRT3/ZbkUP4bpHNlHFw/VNPgNw2uZq/YGjgVgLooMRBq+a
         1tecvArLDSnSl7N4nlV9e6QI9qM+wmZ+ExV+c7jkWOWjca1Yuw2aqCJsjHJF6HltSO65
         YpYroUfoPV4CnHo8cda/kD7INHRyYWEzvDjbnP3TzG9fpflS/YGLydPI08vamchfnaDr
         yMOcbvv90VU5VYIHcJb/PTq23U+gBw1gcvoOpJ2knqzxV92DTu6TENPPRw75pntie3yx
         jDGnGFIrXwmlrqRHn0gDuLvkuHyDc5OvTvposj8jwbhW/efUqylloE04Fd4fiz89PQD0
         wn3Q==
X-Forwarded-Encrypted: i=1; AL+hErHnMj4jnxWaKMjgF/AQ2zrtFZBthadrsrdASMrsJNfU86V/ANCg0aLZkzUapittsebUfXs9O2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEpglpAe9Wx1bCJl7g32zY5InF9szPvBetMw7ih8+F/n+bxxS8
	ErA/wOi6wdOcordec9es+2s1BhCXS52wFLaYQdoYvEgnYs8ytZx4Q3Ef
X-Gm-Gg: AZFdTZeiJgq2bNNp+punsdgCbI+W6ClczoAxtGxMisu/0kD0zdWv/c32/ijvufCGGkK
	VhKDX/9HKYB5P+1BGukl8DD2b9zpVM8qbLgNYuJE3WEOu7k5rT+cfeTG18gMLDv2D1Qaj1wAj5D
	Sd20YTAxlNW8KYEWlboI9p1xBKYPFoXegHmYqBjSAQSUhkZENSUGw/lwuSWlntfgmYXCnrhW0u4
	jfklaIEHAM2gS9LbhNVxmyGtSjVQpbOj/LRZCCu7owPeHmqQVYf6xPA5PmslO6dCdb9TxJByziX
	+d6s1UEiWmdLdbF7no1XJpkuXzF/mpSuR3K0rMb2s2qxRBDy4kVVxTJay+YvlCV22y8UozAAYM/
	Q+j23aouXPCsRbGfCr7XZ7N7D6wkXTZ9ip8ZMy1sgcyXVarENpvmd+TqM772hXGaP8YuwCXjHNl
	/Qudrwc5zjAzLkxPdk99+d4vr4dC2/GeHlECW3FaxpfPqLoXT2qo+SEuWNFgPdB6gI6UvE6GqVd
	htF+6R0I+kYgI+Z+TB7kazj3wgPEnYBkXQSkE0AY+F2H1AShuuKgrFSfc5aCoccR9FTn0KYMPFZ
	uq43k1r94qmxg+jdcxaZK9BZvGe7mixuQiOsyxOC7rpvfrAMVBbN9xKse0arM4rL+sOK16VFKpU
	UCsIziAGOmg2J+ocsvjvwUssdmoFRosCjJoBdqjcOuEe2HRsi
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr135495255e9.17.1798147419942;
        Thu, 24 Dec 2026 13:23:39 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:6900:7410:d523:29f4:53a5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm22674408f8f.54.2026.12.24.13.23.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 13:23:39 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: clear the cancel callback under request_lock
Date: Thu, 24 Dec 2026 23:23:37 +0200
Message-ID: <20261224212337.66978-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

release_async_work() unlinks the work from conn->async_requests under
request_lock, but then clears cancel_fn and frees cancel_argv after
dropping the lock. A blocked lock is still on conn->requests at that point,
and stays there until the request is finished.

An SMB2_CANCEL without SMB2_FLAGS_ASYNC_COMMAND looks the request up by
MessageId on conn->requests. smb2_cancel() holds request_lock while it
runs the callback, but nothing stops release_async_work() from freeing
cancel_argv, and smb2_lock() from freeing the file_lock it points to,
in the meantime. When a blocked lock is granted while the client
cancels it, the callback uses freed memory:

  BUG: KASAN: slab-use-after-free in smb2_remove_blocked_lock+0xaf/0xc0 [ksmbd]
  Read of size 8 by task kworker/u17:0/41
  Workqueue: ksmbd-io handle_ksmbd_work [ksmbd]
  Call Trace:
   smb2_remove_blocked_lock+0xaf/0xc0 [ksmbd]
   smb2_cancel+0x5f0/0xa50 [ksmbd]
   handle_ksmbd_work+0xaba/0x21e0 [ksmbd]
   process_one_work+0x8f9/0x1880

setup_async_work() has the matching problem. It sets cancel_fn and
cancel_argv without the lock, so a cancel by MessageId can see the
callback before its argument.

Set and clear both fields under request_lock, and free the argument
after they were cleared. A cancel then either finds no callback, or
finishes running it before release_async_work() returns.

The report is from a test kernel in which the two paths were made to
overlap.

Fixes: 3a9b557f44ea ("ksmbd: delete asynchronous work from list")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
 fs/smb/server/smb2pdu.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0888639227e..0656a6f9124 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1323,12 +1323,15 @@ smb2_get_name(const char *src, const int maxlen, struct nls_table *local_nls)
 
 /* Link a fully initialized async work item unless the connection is closing. */
 static bool ksmbd_conn_link_async_request(struct ksmbd_conn *conn,
-					  struct ksmbd_work *work)
+					  struct ksmbd_work *work,
+					  void (*fn)(void **), void **arg)
 {
 	bool linked = false;
 
 	spin_lock(&conn->request_lock);
 	if (!ksmbd_conn_exiting(conn) && !ksmbd_conn_releasing(conn)) {
+		work->cancel_fn = fn;
+		work->cancel_argv = arg;
 		if (list_empty(&work->async_request_entry))
 			list_add_tail(&work->async_request_entry,
 				      &conn->async_requests);
@@ -1351,14 +1354,10 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
 	}
 	work->asynchronous = true;
 	work->async_id = id;
-	work->cancel_fn = fn;
-	work->cancel_argv = arg;
 
-	if (!ksmbd_conn_link_async_request(conn, work)) {
+	if (!ksmbd_conn_link_async_request(conn, work, fn, arg)) {
 		work->asynchronous = false;
 		work->async_id = 0;
-		work->cancel_fn = NULL;
-		work->cancel_argv = NULL;
 		ksmbd_release_id(&conn->async_ida, id);
 		return -ESHUTDOWN;
 	}
@@ -1373,15 +1372,22 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
 void release_async_work(struct ksmbd_work *work)
 {
 	struct ksmbd_conn *conn = work->conn;
+	void **cancel_argv;
 
+	/*
+	 * The work may still be on conn->requests, where an SMB2_CANCEL that
+	 * names its MessageId can find it. Clear the callback under request_lock,
+	 * which smb2_cancel() holds while it runs the callback.
+	 */
 	spin_lock(&conn->request_lock);
 	list_del_init(&work->async_request_entry);
+	work->cancel_fn = NULL;
+	cancel_argv = work->cancel_argv;
+	work->cancel_argv = NULL;
 	spin_unlock(&conn->request_lock);
 
 	work->asynchronous = 0;
-	work->cancel_fn = NULL;
-	kfree(work->cancel_argv);
-	work->cancel_argv = NULL;
+	kfree(cancel_argv);
 	if (work->async_id) {
 		ksmbd_release_id(&conn->async_ida, work->async_id);
 		work->async_id = 0;

base-commit: a7d0bbf322f05eff5c875cec15387adad2821fcd
-- 
2.43.0

