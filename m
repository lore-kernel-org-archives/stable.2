Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918746;
	b=g/csCO2jE+fdQ50LVfs1ZDUwQMUp65Hmp9QIRM+GfKPwJ9Av0x5z0DYWTr4sKPDmSJFA
	 5qZ+SPN6+42juAJnWGaZBr8DezoXWHswrnUNV9WI4UE7g+mA74KKArqF99g5AkfvQSi4V
	 L9QcXLVrfczLRNfs0XmJ/h16UujrwW40T+Jlcu09Nq91mRj6WOV6ip1pICZ6qpJ3RlrOr
	 FuEtvsuJ/7Vd7d2R4KrNAXSM5jjeV08A8OuAqc54X1jxUvwCaU0feoRFJ3UWJ0r1CZAJB
	 PjPeq+QnybPq2l2HF9Oi9bRAggzNhpex1v+eJu9GSKkkwgLooR2gPwYojm9n9QlW4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B0VM0bkmkLOcUamFnpIBUeZi3S/PPXkvApOsEyb7dXs=;
	b=5S1WXrjkut1nqHSxUHdfYH3E7Xe1YROaLw4Zyix42pWOUfEu55uuzbWtHyLWcgS1eDOV
	 YSmgewYvNkRwXettqYAkexp7+Y97clczQDPY8xw5sXN80xLXJAnxkHI/yle/xhv0f7M1a
	 rY7AQxBYrp/38+/VIXdIbkecIB6AGkd4btL8Z127SwaDJmx7tjbOcTYhtoyVqv99jMmq2
	 m1K83di5m7qAfLN3NvKnooOq7cXSZvBmkOsHNIpcvvJwRtr5/1beLnq8ZmzNLwwpV3Rg1
	 JcOAA0IyCP8ZSK0BKQuoRKp8S4cf/2tvlTzyFSeLHPkFPfzKJWmh2gjX1w5bKPqY+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8lxMGyc;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87744606A699
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87744606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8lxMGyc
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1747869f8f.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918745; x=1797523545; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B0VM0bkmkLOcUamFnpIBUeZi3S/PPXkvApOsEyb7dXs=;
        b=e8lxMGycHSfoZQBLzm4iMhKaYGM1pK8go86zLZYagNnL0d3xJcK4UK5OxPFiyP9fvW
         zLbokUqiSMwSWAvHbr4fXSFtjy81wK/qIdBLz9jqLgrD3sDAYJoQ254X+8KE5hRB0/bU
         DvUeGJB7FFw+VBc0IYf2N5PkWBg5iXRMApTvO+PGPUHGbsszqaURA5ILfg2dKDr++KFs
         INA2b5YUhdmGj6xD2RPy0/2kR540Y9POICfgyEICcuXYc11RyVWD4OXck4I+n1Ug4Id7
         ktl2Zpzd7Zn6/evPGuA/U9e+fMJPTn4QLd/cfZlKyeT8wkzj0gnIGZQ2Qggnn9ok/JPL
         HKQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918745; x=1797523545;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B0VM0bkmkLOcUamFnpIBUeZi3S/PPXkvApOsEyb7dXs=;
        b=E7Qyp0WjkxAO6S0P38F9pZIWfzsuTs3XCcC++6Mj56hk/bo5sCUKEwNY4/woCsLujx
         LV/fNodbPL9L49lSeeFnu0ovsYWAgu3341LczEuQAXWWoVrnZt9sblcF54WEoiW23tjv
         4NKAvtHNfUliyjfJ+6QS6ZSOarMGPhaS+e/MDWU0g/Adn9fR71wgXvZhDcEWuLfCbcik
         lYJ2Fg9G9WBxkPFY2drkHl8gZZTAMNvxzc9W1XgisKvTh8mmSAlNxunUAkP4A5pzz/SQ
         Ync168spI9eURnoDCqyCIooH4BgEQK/ZbkoBEJHSXT+QMTAtQkbEL0hTL+19acoP20tU
         Tlgw==
X-Forwarded-Encrypted: i=1; AL+hErF8eEUw2CVkzHnTul3q4EoDe1rTMT04ooTJoarOnvOTbeQL3tyADQVX4quZs+ev0YX9Mho66Do=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mm6PsTdu6vQDz67FP0AUikpp1ttkMrF+P21WTZ5YxWJd2kRc5
	hT6vn3od6Jn0TzODejo1D400j0izWv9upEKebfeW5XaspvwFx2frIwpw
X-Gm-Gg: AZFdTZfxmqreY6lrLq0QuH31yrkXI0bDJDy3EU5TYjVc+nM21zy7+oL0dxLJ6jf3Z/u
	B3lm28J06ewoX5ZlqfreHKApUktLMMJLT3cnGIjPFNN+vlev8QPTm4573JLzIdPwVNkOX37Q+mB
	yhp0XacvoGOS0JldgU7q7oXx8lLqIbHx6bEKtxvSTzKCQ/k9LniqEzp5ICKadrNH1J7Xor+wflG
	NCKsaSVnXk+V/u6zQv4gbvWQDXMouVYm/LKH6PtqC9rGNCGXT2alJrtCSFnxnUWT5Jy3WZlpDZj
	fOj4zHA5Ai9qhNTzEzWmPW1TkZHI3orgvYv2FIrynd4F6QW2PPZ9KktlWPlkLsh/xnl8HtG7sVx
	WRO+qfIxc0cnMRWA4JEycKPb18s+EYL8Jg9kMuRrEvUwlFDyiJqjRZ6rYzjZ37HqKmlVakWYIy1
	ZjY236o665GxRVbfF8tqdJqv5rs0wvYMqdFRqzU6HJZxs0B85J8KMwJXEPmv6Ho3jY57Dqygqyq
	pcwp5+LlNCBtsU/E0AEFe5YHeJRylXcfpccDwhApy0Pj/j8gWcA7yzKNcVj9FkDRl6dHcef0vAQ
	v3Ow5zkL6TSQZOrUSr++D4YVxOjMiV0w75DU5ZNAPXpVNDTOQqbBW9T2Yy6URcIfCLa1fYsP+Gn
	C5/5VQUochey99Fb5EmPePfPuqqKZIj4t
X-Received: by 2002:a05:600c:506:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc0ecc49a4mr77787425e9.4.1796918744429;
        Thu, 10 Dec 2026 08:05:44 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029e6baf4sm13665383f8f.53.2026.12.10.08.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:05:43 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Chuck Lever <chuck.lever@oracle.com>,
	Jan Kara <jack@suse.cz>,
	stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Xin Yin <yinxin.x@bytedance.com>
Subject: [PATCH 5.15.y] fsnotify: fix inode reference leak in fsnotify_recalc_mask()
Date: Thu, 10 Dec 2026 17:05:42 +0100
Message-ID: <20261210160543.1687471-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 4aca914ac152f5d055ddcb36704d1e539ac08977 upstream.

fsnotify_recalc_mask() fails to handle the return value of
__fsnotify_recalc_mask(), which may return an inode pointer that needs
to be released via fsnotify_drop_object() when the connector's HAS_IREF
flag transitions from set to cleared.

This manifests as a hung task with the following call trace:

  INFO: task umount:1234 blocked for more than 120 seconds.
  Call Trace:
   __schedule
   schedule
   fsnotify_sb_delete
   generic_shutdown_super
   kill_anon_super
   cleanup_mnt
   task_work_run
   do_exit
   do_group_exit

The race window that triggers the iref leak:

  Thread A (adding mark)              Thread B (removing mark)
  ──────────────────────              ────────────────────────
  fsnotify_add_mark_locked():
    fsnotify_add_mark_list():
      spin_lock(conn->lock)
      add mark_B(evictable) to list
      spin_unlock(conn->lock)
    return

    /* ---- gap: no lock held ---- */

                                      fsnotify_detach_mark(mark_A):
                                        spin_lock(mark_A->lock)
                                        clear ATTACHED flag on mark_A
                                        spin_unlock(mark_A->lock)
                                        fsnotify_put_mark(mark_A)

    fsnotify_recalc_mask():
      spin_lock(conn->lock)
      __fsnotify_recalc_mask():
        /* mark_A skipped: ATTACHED cleared */
        /* only mark_B(evictable) remains */
        want_iref = false
        has_iref = true  /* not yet cleared */
        -> HAS_IREF transitions true -> false
        -> returns inode pointer
      spin_unlock(conn->lock)
      /* BUG: return value discarded!
       * iput() and fsnotify_put_sb_watched_objects()
       * are never called */

Fix this by deferring the transition true -> false of HAS_IREF flag from
fsnotify_recalc_mask() (Thread A) to fsnotify_put_mark() (thread B).

Fixes: c3638b5b1374 ("fsnotify: allow adding an inode mark without pinning inode")
Signed-off-by: Xin Yin <yinxin.x@bytedance.com>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Link: https://patch.msgid.link/CAOQ4uxiPsbHb0o5voUKyPFMvBsDkG914FYDcs4C5UpBMNm0Vcg@mail.gmail.com
Signed-off-by: Jan Kara <jack@suse.cz>
[backport: 5.15 has no fsnotify_update_sb_watchers(), so in
 fsnotify_put_mark() only replace __fsnotify_recalc_mask() with
 fsnotify_recalc_mask_clear_iref()]
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---

Chuck,

Both 5.10.y and 5.15.y are now EOL.
Since you backported the fanotify patches, I am letting you know about
this bug in 5.10 and 5.15, in case you want to apply the fix in-house.

The bug, an umount() hang in unkillable sleep, was observed on 5.15.226.
Upstream commit 4aca914ac152 was backported to 6.1.y, 6.6.y and 6.12.y,
but not to 5.10.y and 5.15.y, although both have the evictable marks
backport and the same bug.

The upstream commit does not apply to 5.15.y because of the
fsnotify_update_sb_watchers() context in fsnotify_put_mark().
This backport applies cleanly to both 5.15.y and 5.10.y.

Thanks,
Amir.

 fs/notify/mark.c | 39 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/fs/notify/mark.c b/fs/notify/mark.c
index 136230a0b0176..465724aafd49b 100644
--- a/fs/notify/mark.c
+++ b/fs/notify/mark.c
@@ -153,7 +153,12 @@ static struct inode *fsnotify_update_iref(struct fsnotify_mark_connector *conn,
 	return inode;
 }
 
-static void *__fsnotify_recalc_mask(struct fsnotify_mark_connector *conn)
+/*
+ * Calculate mask of events for a list of marks.
+ *
+ * Return true if any of the attached marks want to hold an inode reference.
+ */
+static bool __fsnotify_recalc_mask(struct fsnotify_mark_connector *conn)
 {
 	u32 new_mask = 0;
 	bool want_iref = false;
@@ -173,6 +178,34 @@ static void *__fsnotify_recalc_mask(struct fsnotify_mark_connector *conn)
 	}
 	*fsnotify_conn_mask_p(conn) = new_mask;
 
+	return want_iref;
+}
+
+/*
+ * Calculate mask of events for a list of marks after attach/modify mark
+ * and get an inode reference for the connector if needed.
+ *
+ * A concurrent add of evictable mark and detach of non-evictable mark can
+ * lead to __fsnotify_recalc_mask() returning false want_iref, but in this
+ * case we defer clearing iref to fsnotify_recalc_mask_clear_iref() called
+ * from fsnotify_put_mark().
+ */
+static void fsnotify_recalc_mask_set_iref(struct fsnotify_mark_connector *conn)
+{
+	bool has_iref = conn->flags & FSNOTIFY_CONN_FLAG_HAS_IREF;
+	bool want_iref = __fsnotify_recalc_mask(conn) || has_iref;
+
+	(void) fsnotify_update_iref(conn, want_iref);
+}
+
+/*
+ * Calculate mask of events for a list of marks after detach mark
+ * and return the inode object if its reference is no longer needed.
+ */
+static void *fsnotify_recalc_mask_clear_iref(struct fsnotify_mark_connector *conn)
+{
+	bool want_iref = __fsnotify_recalc_mask(conn);
+
 	return fsnotify_update_iref(conn, want_iref);
 }
 
@@ -209,7 +242,7 @@ void fsnotify_recalc_mask(struct fsnotify_mark_connector *conn)
 
 	spin_lock(&conn->lock);
 	update_children = !fsnotify_conn_watches_children(conn);
-	__fsnotify_recalc_mask(conn);
+	fsnotify_recalc_mask_set_iref(conn);
 	update_children &= fsnotify_conn_watches_children(conn);
 	spin_unlock(&conn->lock);
 	/*
@@ -342,7 +375,7 @@ void fsnotify_put_mark(struct fsnotify_mark *mark)
 		objp = fsnotify_detach_connector_from_object(conn, &type);
 		free_conn = true;
 	} else {
-		objp = __fsnotify_recalc_mask(conn);
+		objp = fsnotify_recalc_mask_clear_iref(conn);
 		type = conn->type;
 	}
 	WRITE_ONCE(mark->connector, NULL);
-- 
2.52.0

