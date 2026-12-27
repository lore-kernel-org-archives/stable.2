Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369815;
	b=Ok9Stp+lLuFoL3DT5r/2oW80i/17ch+IjnWP69X+OyLeri3kh6T7fd8EoGJLbcXkPCBb
	 jbeWB/je52RoLX6Cf03t2eKK3xLEx1In2bMNUVIU4aIQfW45ha3HYm5pZLAwU8MxwcKLp
	 UCA/YtrJnA6Go5iCV4u4EyPq5zCgBWESn/pqPUIzxZKwlXkZHRExkGfkjYZi47Oa82Rbi
	 1wQbdes8xN75avl0AVZFfyCYjEDMM0WEwwW+VWs4M1l7me1Z2W/G7g4sK2RAmf81lgOnk
	 +6hzHWY76W0XV4+gsL4Eak/q4DIy8tvp7Za9eSaIv+UKB6kztJfkae6G9t384Y2FihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1pbrSBQfKzwSEzDv8dxi/5X3UxUwkKywwQ6NCDe510Y=;
	b=KQGvW0HDXkEzJb7COCsBbI1xCy15p2acIdJs6UT7RDYWwG7xuYS+tJVmcSa9ezB0K3w4
	 pX9ITH0ehn5jQBU6X9QM2v1O7rgbAc7k9SVHAqEhV8xplq92hE94SwuPpzbbC5bZnSmiz
	 06NFkFdPBFsXxSThOoRfDV07ZbyU/4n+ahw6a7A25mATui8yy5G+p6CsU56KF2B77Tq6x
	 1tAwKJliNJ928L+LbIydWkCraqXKwPEERKTa2T7AiOi5TFHZ+juzHLOzCPlwSy2pz+OKR
	 rFVD5NeRC7dFlFdInQSmno+ebvs4ibrAH9RoMWs5/1UbaHv0/YbwMAcbroFYGgy6Szg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmlwwtWe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1DD606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 11:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmlwwtWe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so30709245e9.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369813; x=1798974613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pbrSBQfKzwSEzDv8dxi/5X3UxUwkKywwQ6NCDe510Y=;
        b=HmlwwtWeOGv+EQOV1WtKSZOZ9BuLAcNv0Bdv3Fo9ky1BtBTHz2GCIC7r1O5dPr8bGb
         5/U7dZQQZdnWydBWcmb97u81bmw+p/mSEXWMxDyq3owp57j8Lm06jQO+9TPwFd0j8AQw
         JsfYAMiNE/XzsjMMdnEcQvzRiHK2dsPAxtsGBAprUJKprr2zCPfy5Q5ZMtvLpJHrx+hq
         KUHz60SpOgA/64PKc8hF2Fuyu1xIkC800Ibo96aehT9pD7xHfz/XvzGnobdcewk4Uwym
         LH5Nl7TwETc7CGyvb2LuZAWv4U1VjE0y7VRPB809xCPhVDgQ5r2OdqrN5Pbow5oiJdJP
         84cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369813; x=1798974613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pbrSBQfKzwSEzDv8dxi/5X3UxUwkKywwQ6NCDe510Y=;
        b=LtvjoWIRWLIri+OiNyENXZZQH4T4XYU/hUh25a47sqoh/JH9+HnfK4mQw+Acmc0qu3
         HeZKrBASfHiYrre5fT5hGAUlzMh92DsZ2HKHtHTWpAUqeGXFWv/SbjWrGsKxwX0J1KKS
         poSumQOnWPX1gGZs0AiFCZDPwJawrp8TDVcQb05H6Bj24iqFJyKghSKTxmYE6WESDTyR
         flX4YWlLYgxuZwnXFD6jUi8M/dA/QpFNY6wPGgr6YE4DRmDOGXbXuhte7U3cB/BFplM0
         GPECC4/ImtCg0H071ubsGxIEbH8l3H++V7+zcNCzNKRzOJ6rAkCQpeLG9GDWllVT7paV
         J8Tg==
X-Forwarded-Encrypted: i=1; AL+hErFSQzo9uWdRCCoAv7zFsR/PdyWW4aHhc1ijkiYOP67LyGTjyLNu7keej7yWnzd6WBz13GRgNDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkKRDsSNNB3a9EewZnaGvMHeIJ2TvEy0wQZ3LfAvwdNoA2WVjl
	8Epd66iwHc2/mFRanD4hRjBRpVx6gtQThjkQt2dygzhnFbFHM+7dyCu5
X-Gm-Gg: AZFdTZdRkPBscPixBOacrpwv4Lb+4Fzfj05uM/whZfUhOD5RSb8til3vOd2EgRMxnmS
	mrHfRMUVXdkRAmufonZZp57YXCm1A0IyuAZWMaePNfQ6k9YE8apde2sW1wLeBZHQqD45LqCh7I4
	zxkliFXecr4JZquaYF9SX1ekJZ9+dn2APfi9dhlheSv1NvQUWv0FUZ0heDxMB0qTq9la5WCOwrk
	m0DZT3ypB9srqKMRC6cj+2lNIoZlBUR+pzJDsyiiMYRLwjioDrHS1BV+rMY2sIEQye68WhbtR6z
	S3VnqvJ9VM96FK0b5CnyRhKoAZfV486pT+UHSMQjX0QPTxW2c+br/Zexo4k+b0pFTJBu4pVOk1Q
	VhQ8j6IA5fijLG9sPHqdhPSaM1IvnkoUL0ofG22Hk9K3Q426w6uTyUrh0hGaMWsyxwhIHoO69FS
	BOfGpLXWZXVMWlwRyI75o57UPbX5/2VFXvzhyYY9U5fCJN9yvwP3m3+UM6hXlJMndK+24LFTMsG
	LH8qibaiRrYMP6JApLp+Nr+seEmvj4X/SeSanizyxW6UWfPrV+aYJ9HI4h+WGm9rltJBdXgu2Gg
	ALQbbfXwCZIJII0WILMJ0HSOGuS4Z5Zi7hY//gAf9WLhWpux+/1ORn/f7Y20ZTgSrsDbBQyIOlO
	jZP9IQx3mLKW/b2rkiRJNXG0q01PAp3azQF5HOFg0DAk=
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr269671245e9.3.1798369813195;
        Sun, 27 Dec 2026 03:10:13 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9814:0:e5cc:6901:e77a:a1a7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm636249065e9.6.2026.12.27.03.10.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 03:10:12 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ksmbd: clear the cancel callback under request_lock
Date: Sun, 27 Dec 2026 13:10:09 +0200
Message-ID: <20261227111009.78925-1-mike.michalo@gmail.com>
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
Reviewed-by: Ian Bridges <icb@fastmail.org>
---
v2: comments only. Say why the cancel callback is installed under
    request_lock, and that the work must be off fp->blocked_works before
    release_async_work() (Ian Bridges). Add Reviewed-by.

 fs/smb/server/smb2pdu.c | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3d4045176db..45c433fc2e0 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1322,14 +1322,22 @@ smb2_get_name(const char *src, const int maxlen, struct nls_table *local_nls)
 	return name;
 }
 
-/* Link a fully initialized async work item unless the connection is closing. */
+/*
+ * Install the cancel callback of an async work item and link the item, unless
+ * the connection is closing. The callback is installed under request_lock,
+ * because the work is already on conn->requests and an SMB2_CANCEL that names
+ * its MessageId could otherwise see the callback without its argument.
+ */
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
@@ -1352,14 +1360,10 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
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
@@ -1374,15 +1378,25 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
 void release_async_work(struct ksmbd_work *work)
 {
 	struct ksmbd_conn *conn = work->conn;
+	void **cancel_argv;
 
+	/*
+	 * The work may still be on conn->requests, where an SMB2_CANCEL that
+	 * names its MessageId can find it. Clear the callback under request_lock,
+	 * which smb2_cancel() holds while it runs the callback.
+	 *
+	 * A close runs the callback under fp->f_lock only, so the work must be
+	 * off fp->blocked_works before this function is called.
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

base-commit: 77633aa6d1cdda99a1279d2697a6c525937a5b56
-- 
2.43.0

