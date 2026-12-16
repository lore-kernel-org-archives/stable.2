Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425688;
	b=yBtWs0t01N2gFJckxO2B+SdxFzwsW/qp9Fw8fq5z9+OD9tCd94Zw5yCX5x4zkDweUwmS
	 q2CLQrVOc/xE1H6KnTwsgQ0gTxKv8/bOTPhxRa2NTqxaPpnx6BfgbHoFqbF6h3b3FDbe/
	 UDJFBWnUro0bPaXLylaLVwvPQlrqR+uaoxqYn25mL/7L8rKzxQlSP0WejfV/yYPefl3DV
	 BF3hLckz0WAxzangtTPS+Piq735WZ74UJZ20pKTA3a3Urx/JOmfnkn2WJZE3iZTZEPgDn
	 N/1YoDYrlLjncERR67dJGPVeY1RU0Jn9IifyWNJtQUGr8jWfBh9MGMWevXGccWu/5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425688;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nORWZhDewpuf16D0NNKV7tWjCrqblBXSPPYdjz+X/4g=;
	b=HHBy39wvjyOzg/Nm3EwElYp3DgumcqzwrrdQf7W/70vpImy4oEfA5tHAGm0N7VcMOvrc
	 j1KUSdiO2p5n8k1uvHFf7NsIOYNCfH0zflxtS3HdNkAnCUWzMNmN0cut4QHMy1kYlo/xh
	 X5R1Q6j+/e/YFYBcyzq5sbwrnH644qhdPgwkYzRw6nknZEO7me2jlnQQ10Iq1zXNcZG29
	 6RTOFaGeRV7MkegWy0fAzH/jDHGbiLJXyuAiWjDtdrZsDBQzjZhoWFwkfpjzXJLwv4Nx8
	 4510gETPfzMjI16OKLynNVNQKeBvHepDQKRyUCCMD3FqWLY6nos6uVinnq/7UQqZhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G9xhmiNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3095C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G9xhmiNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E461F00936;
	Wed, 16 Dec 2026 12:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425688;
	bh=nORWZhDewpuf16D0NNKV7tWjCrqblBXSPPYdjz+X/4g=;
	h=Subject:To:Cc:From:Date;
	b=G9xhmiNjUjDW2iMw/iCdewjfKBXc3US/oHk3pZDlbGfo7CUNNvk1vtSvRKZBcLm1+
	 d4e4lr5JtjxByKqhwpOQIYH8oHK/xY+2nwUEHP73bXIP3hyXbAh7FkboTjvzq9w+pW
	 O9W/KiOyhArxC7UftGXT9tlOLqWHNMCpWl0W8RD0=
Subject: FAILED: patch "[PATCH] smb: smbdirect: don't let the connection setup overwrite a" failed to apply to 6.18-stable tree
To: metze@samba.org,linkinjeon@kernel.org,pc@manguebit.org,sashiko-bot@kernel.org,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:12:31 +0100
Message-ID: <2026121631-ferris-xbox-28ac@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 869dfd99deef4de3a5cc8627d8b26734c0b91c1c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121631-ferris-xbox-28ac@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 869dfd99deef4de3a5cc8627d8b26734c0b91c1c Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Mon, 30 Nov 2026 23:29:11 +0100
Subject: [PATCH] smb: smbdirect: don't let the connection setup overwrite a
 teardown status

The connect and accept code and their rdma cm event handlers check the
status with SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}() or
WARN_ON_ONCE() and then set the status of the next step, but a
concurrent teardown can run in between, e.g. when the waiter of a
connect was interrupted by a signal or the listener of an accepted
socket is shut down:

CPU0                          CPU1
CHECK_STATUS_DISCONNECT()
                              __smbdirect_socket_schedule_cleanup()
                                first_error = ...
                                status = ..._FAILED
                              smbdirect_socket_cleanup_work()
                                status = DISCONNECTED
status = NEGOTIATE_NEEDED

The teardown status is overwritten with a status of the connection
setup. smbdirect_socket_cleanup_work() then no longer calls
rdma_disconnect() for a connection that was established and
smbdirect_socket_destroy() warns about a status below
SMBDIRECT_SOCKET_DISCONNECTING. smbdirect_accept_connect_request()
even calls rdma_accept() for a socket whose teardown already started.

The teardown sets first_error under sc->cleanup_lock before it changes
the status. Add smbdirect_socket_set_status(), which only moves the
status to the next step under the same lock while first_error is
still 0, and use it for all status changes of the connection setup.
If the status is not the expected one without a teardown, that's an
internal error, it warns and starts the teardown itself, so that
first_error is set whenever it returns false.
Either the teardown then sees the new status and handles it, or the
setup sees first_error and gives up as if the status check had failed.

smbdirect_socket_accept() changed the status of a ready child socket
with cmpxchg() after checking its first_error, under the listen.lock of
the listener, but without the cleanup_lock of the child, so a teardown
of the child could start in between and it handed out a socket whose
teardown already started. It uses smbdirect_socket_set_status() now as
well, under the listen.lock, the same order as when the teardown of the
listener cleans up its child sockets.

Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Fixes: 5c171c90c446 ("smb: smbdirect: don't hand out already failed sockets in smbdirect_socket_accept()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-a45eaa5a-b564-4557-bd53-2c0b037a6acb
Closes: https://sashiko.dev/#/bug/linux-cadbc11c-02d9-4f3a-93f8-fa3a27f45acd
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index 5a33fcde3653..6ba1f8d8e2e0 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -114,9 +114,11 @@ int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
 	 */
 	recv_io = NULL;
 
-	/* already checked with SMBDIRECT_CHECK_STATUS_WARN above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED);
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED)) {
+		ret = sc->first_error;
+		goto cleanup;
+	}
 
 	/*
 	 * We already negotiated sp->initiator_depth
@@ -139,9 +141,11 @@ int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
 	conn_param.rnr_retry_count = SMBDIRECT_RDMA_CM_RNR_RETRY;
 	conn_param.flow_control = 0;
 
-	/* explicitly set above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED);
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING)) {
+		ret = sc->first_error;
+		goto cleanup;
+	}
 	ret = rdma_accept(sc->rdma.cm_id, &conn_param);
 	if (ret) {
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
@@ -371,7 +375,9 @@ static void smbdirect_accept_negotiate_recv_work(struct work_struct *work)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
 		return;
-	sc->status = SMBDIRECT_SOCKET_NEGOTIATE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED,
+					 SMBDIRECT_SOCKET_NEGOTIATE_RUNNING))
+		return;
 
 	/*
 	 * Note recv_io is already part of the free list,
@@ -816,7 +822,9 @@ static int smbdirect_accept_rdma_event_handler(struct rdma_cm_id *id,
 		 */
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_NEGOTIATE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING,
+						 SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
+			return 0;
 		spin_lock_irqsave(&sc->cleanup_lock, flags);
 		if (!sc->first_error)
 			queue_work(sc->workqueues.accept, &sc->connect.work);
@@ -935,12 +943,15 @@ struct smbdirect_socket *smbdirect_socket_accept(struct smbdirect_socket *lsc,
 		 * a failed socket to the orphaned list,
 		 * like smbdirect_listen_orphan_socket() does,
 		 * and try the next one.
+		 *
+		 * smbdirect_socket_set_status() checks first_error
+		 * and changes the status under nsc->cleanup_lock,
+		 * like a concurrent teardown of nsc, so it can't
+		 * start in between.
 		 */
-		if (!READ_ONCE(nsc->first_error) &&
-		    cmpxchg(&nsc->status,
-			    SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
-			    SMBDIRECT_SOCKET_CONNECTED) ==
-		    SMBDIRECT_SOCKET_NEGOTIATE_RUNNING)
+		if (smbdirect_socket_set_status(nsc,
+						SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
+						SMBDIRECT_SOCKET_CONNECTED))
 			break;
 
 		smbdirect_log_rdma_event(nsc, SMBDIRECT_LOG_INFO,
@@ -974,7 +985,7 @@ struct smbdirect_socket *smbdirect_socket_accept(struct smbdirect_socket *lsc,
 	 * The caller expects a connected socket
 	 * now as there are no credits anyway,
 	 * above we already changed to SMBDIRECT_SOCKET_CONNECTED
-	 * under the lsc->listen.lock and with cmpxchg.
+	 * under the lsc->listen.lock with smbdirect_socket_set_status().
 	 *
 	 * Now we send the negotiation response in
 	 * order to grant credits to the peer,
diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
index fc834f8960fa..6c5504c0b0fc 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -70,7 +70,9 @@ static int smbdirect_connect_setup_connection(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_CREATED))
 		return -EINVAL;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
+		return sc->first_error;
 
 	return 0;
 }
@@ -91,7 +93,9 @@ static int smbdirect_connect_resolve_addr(struct smbdirect_socket *sc,
 
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
 		return -EINVAL;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED,
+					 SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ADDR_RESOLVED;
 	ret = rdma_resolve_addr(sc->rdma.cm_id, src_addr, dst_addr,
 				sp->resolve_addr_timeout_msec);
@@ -112,7 +116,9 @@ static int smbdirect_connect_resolve_route(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED,
+					 SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ROUTE_RESOLVED;
 	ret = rdma_resolve_route(sc->rdma.cm_id, sp->resolve_route_timeout_msec);
 	if (ret) {
@@ -219,7 +225,9 @@ static int smbdirect_connect_rdma_connect(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ESTABLISHED;
 	ret = rdma_connect_locked(sc->rdma.cm_id, &conn_param);
 	if (ret) {
@@ -313,7 +321,9 @@ static int smbdirect_connect_rdma_event_handler(struct rdma_cm_id *id,
 	case RDMA_CM_EVENT_ADDR_RESOLVED:
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING,
+						 SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED))
+			return 0;
 
 		ret = smbdirect_connect_resolve_route(sc);
 		if (ret)
@@ -323,7 +333,9 @@ static int smbdirect_connect_rdma_event_handler(struct rdma_cm_id *id,
 	case RDMA_CM_EVENT_ROUTE_RESOLVED:
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING,
+						 SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED))
+			return 0;
 
 		ret = smbdirect_connect_rdma_connect(sc);
 		if (ret)
@@ -335,7 +347,9 @@ static int smbdirect_connect_rdma_event_handler(struct rdma_cm_id *id,
 
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_NEGOTIATE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING,
+						 SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
+			return 0;
 
 		/*
 		 * Here we work around an inconsistency between
@@ -392,7 +406,9 @@ static int smbdirect_connect_negotiate_start(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_NEGOTIATE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED,
+					 SMBDIRECT_SOCKET_NEGOTIATE_RUNNING))
+		return sc->first_error;
 
 	ret = smbdirect_connection_create_mem_pools(sc);
 	if (ret) {
diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index 40b45759ebb3..832aef84dfc9 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -184,11 +184,9 @@ void smbdirect_connection_negotiation_done(struct smbdirect_socket *sc)
 	/*
 	 * We are done, so we can wake up the waiter.
 	 */
-	WARN_ONCE(sc->status == SMBDIRECT_SOCKET_CONNECTED,
-		  "status=%s first_error=%1pe",
-		  smbdirect_socket_status_string(sc->status),
-		  SMBDIRECT_DEBUG_ERR_PTR(sc->first_error));
-	sc->status = SMBDIRECT_SOCKET_CONNECTED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
+					 SMBDIRECT_SOCKET_CONNECTED))
+		return;
 
 done:
 	smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
diff --git a/fs/smb/smbdirect/internal.h b/fs/smb/smbdirect/internal.h
index 3215f76302f8..ecaf95f629b2 100644
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -57,6 +57,10 @@ void __smbdirect_socket_schedule_cleanup(struct smbdirect_socket *sc,
 					 unsigned int line,
 					 int error,
 					 enum smbdirect_socket_status *force_status);
+bool smbdirect_socket_set_status(struct smbdirect_socket *sc,
+				 enum smbdirect_socket_status old_status,
+				 enum smbdirect_socket_status new_status);
+
 #define smbdirect_socket_schedule_cleanup(__sc, __error) \
 	__smbdirect_socket_schedule_cleanup(__sc, \
 		"smbdirect_socket_schedule_cleanup", SMBDIRECT_LOG_ERR, \
diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index 2c4a2f249f45..56929202041f 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -111,9 +111,9 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 			"try to listen on addr: %pISpsfc\n",
 			&sc->rdma.cm_id->route.addr.src_addr);
 
-	/* already checked above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED);
-	sc->status = SMBDIRECT_SOCKET_LISTENING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_LISTENING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_CONNECT_REQUEST;
 	rdma_lock_handler(sc->rdma.cm_id);
 	sc->rdma.cm_id->event_handler = smbdirect_listen_rdma_event_handler;
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 8426fb362923..551c0ce5dfda 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -409,6 +409,49 @@ void __smbdirect_socket_schedule_cleanup(struct smbdirect_socket *sc,
 	queue_work(sc->workqueues.cleanup, &sc->disconnect_work);
 }
 
+/*
+ * Moves sc->status from @old_status to @new_status for the next step
+ * of the connection setup, unless the teardown already started. The
+ * teardown sets first_error under cleanup_lock before it changes the
+ * status, so either it sees @new_status and handles it, or we see
+ * first_error and leave the status of the teardown alone.
+ *
+ * The callers already checked @old_status with
+ * SMBDIRECT_CHECK_STATUS_*(), only the teardown can change it
+ * concurrently, anything else is an internal error, then we start
+ * the teardown ourselves, so that first_error is always set if we
+ * return false.
+ */
+bool smbdirect_socket_set_status(struct smbdirect_socket *sc,
+				 enum smbdirect_socket_status old_status,
+				 enum smbdirect_socket_status new_status)
+{
+	enum smbdirect_socket_status status;
+	unsigned long flags;
+	bool unexpected = false;
+	bool ok = false;
+
+	spin_lock_irqsave(&sc->cleanup_lock, flags);
+	status = sc->status;
+	if (!sc->first_error) {
+		unexpected = status != old_status;
+		if (likely(!unexpected)) {
+			WRITE_ONCE(sc->status, new_status);
+			ok = true;
+		}
+	}
+	spin_unlock_irqrestore(&sc->cleanup_lock, flags);
+
+	if (WARN_ONCE(unexpected,
+		      "status=%s instead of %s before changing to %s\n",
+		      smbdirect_socket_status_string(status),
+		      smbdirect_socket_status_string(old_status),
+		      smbdirect_socket_status_string(new_status)))
+		smbdirect_socket_schedule_cleanup(sc, -EINVAL);
+
+	return ok;
+}
+
 static void smbdirect_socket_cleanup_work(struct work_struct *work)
 {
 	struct smbdirect_socket *sc =

