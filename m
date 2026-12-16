Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425612;
	b=KPeLbfbnAycDfHJY1/PF4oEuD6FsjAmSjTG1vOU+ehGJVESoee3NAwwsQ9BtEuKZsce3
	 v8L/O35R2oSiBK5jz2XBPRhE9AbX+7nohkSiJQtV2II2mYY/rHadrVjJUiWcLMv0s67Y3
	 j3kWV+yg4qjcObERyonAiQAJAWkZSNyDJ4h5x059sirS2kmF8bWAt4LSlT7lzqCX24sRF
	 DGEK+pubgvlx4RB6tp4FQHIWPlNty9J58ZHGOUylc5jv38kkjSS6g1pB+if0eUZs/xXUE
	 KO9vd45VAknXDV9aa0JnTdONrKuP9xHtGHDSTh+RfKKKkL0ghp+O3dCkrIpVj0l2iWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425612;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1bXgErIN8eCCGKWk0aXGgrcgHvsZ7Ui5z99KcC5C7fw=;
	b=20N7fOhjfGTxn7bPY8w+6aGEAyM7YaGrpW/8y7ThJHWOYV9QajzbPagHhovcHeiqXNUt
	 N1gDA8KkgcliCY6UXzTZbIfJliiEdtwiRb1SV6YSW6KLNWiYiRqMxRUQUSoRNIr42ytHD
	 tdCN+zjBHOXSYoBBaum6l2pUMRdkrdf9MfwwXjU8wOjtV2MBZkFUjJcYKGyIjCFlslhNJ
	 t477FRzMUt3aZhhgSdkQWmXiLGV7lu+AedcWKQKw2QY+IoUZdw9QG1+4GTkxFjMcK4Tr+
	 to8eYzw+9P3qHXnG8RsbXwKOp58OrS8x8EAHVMNALYmqRZnMnQ/cDOIUAKtNUO+q/RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZiKuKj7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8954B606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZiKuKj7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59371F00936;
	Wed, 16 Dec 2026 12:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425612;
	bh=1bXgErIN8eCCGKWk0aXGgrcgHvsZ7Ui5z99KcC5C7fw=;
	h=Subject:To:Cc:From:Date;
	b=ZiKuKj7B1J9BjWv53XYx5dtkKgKGKwN3lF+2wPFX/Bj6BAy9VIH0ClLmdqlVcaaM/
	 2RhQY0lye4Ux/URyphtfNVixuNmSmneoCipoRzibZxwtITmodOLriikecWLI9ZBaxm
	 R7d2jS2Yfpk8elpdh0WFCfjElOHbiatE5oU//RNQ=
Subject: FAILED: patch "[PATCH] smb: client: return the real error from smbd_get_connection()" failed to apply to 6.18-stable tree
To: metze@samba.org,bharathsm@microsoft.com,linkinjeon@kernel.org,longli@microsoft.com,pc@manguebit.org,ronniesahlberg@gmail.com,sprasad@microsoft.com,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:08:46 +0100
Message-ID: <2026121646-droop-unlikable-5a3e@gregkh>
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
git cherry-pick -x 082c447bbf2b482e116c91af2883a606e91fadcc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121646-droop-unlikable-5a3e@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 082c447bbf2b482e116c91af2883a606e91fadcc Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Fri, 27 Nov 2026 13:41:35 +0100
Subject: [PATCH] smb: client: return the real error from smbd_get_connection()

smbd_get_connection() returned NULL on failure, so the callers had
to make up an error: mount returned -ENOENT ("No such file or
directory") and smbd_reconnect() as well, which hides the real
reason, e.g. -ECONNREFUSED or -ENODEV if the route to the server
uses a netdev without an RDMA device.

Return an ERR_PTR() instead. If both ports fail, return the error of
SMBD_PORT, unless it's -ENODEV, which is what the attempt with the
wrong device type returns, as SMBD_PORT only allows iWarp devices and
SMB_PORT doesn't allow them.

Fixes: 2f8946464b11 ("CIFS: SMBD: Upper layer connects to SMBDirect session")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Long Li <longli@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 750b5bb72dc7..e79f9afe4128 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1890,12 +1890,13 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 #endif
 		tcp_ses->smbd_conn = smbd_get_connection(
 			tcp_ses, (struct sockaddr *)&ctx->dstaddr);
-		if (tcp_ses->smbd_conn) {
+		if (!IS_ERR(tcp_ses->smbd_conn)) {
 			cifs_dbg(VFS, "RDMA transport established\n");
 			rc = 0;
 			goto smbd_connected;
 		} else {
-			rc = -ENOENT;
+			rc = PTR_ERR(tcp_ses->smbd_conn);
+			tcp_ses->smbd_conn = NULL;
 			goto out_err_crypto_release;
 		}
 	}
diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index 563ef488a225..d05d90482e74 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -220,6 +220,8 @@ void smbd_destroy(struct TCP_Server_Info *server)
  */
 int smbd_reconnect(struct TCP_Server_Info *server)
 {
+	struct smbd_connection *conn;
+
 	log_rdma_event(INFO, "reconnecting rdma session\n");
 
 	if (!server->smbd_conn) {
@@ -236,16 +238,17 @@ int smbd_reconnect(struct TCP_Server_Info *server)
 
 create_conn:
 	log_rdma_event(INFO, "creating rdma session\n");
-	server->smbd_conn = smbd_get_connection(
-		server, (struct sockaddr *) &server->dstaddr);
-
-	if (server->smbd_conn) {
-		cifs_dbg(VFS, "RDMA transport re-established\n");
-		trace_smb3_smbd_connect_done(server->hostname, server->conn_id, &server->dstaddr);
-		return 0;
+	conn = smbd_get_connection(server, (struct sockaddr *)&server->dstaddr);
+	if (IS_ERR(conn)) {
+		server->smbd_conn = NULL;
+		trace_smb3_smbd_connect_err(server->hostname, server->conn_id, &server->dstaddr);
+		return PTR_ERR(conn);
 	}
-	trace_smb3_smbd_connect_err(server->hostname, server->conn_id, &server->dstaddr);
-	return -ENOENT;
+
+	server->smbd_conn = conn;
+	cifs_dbg(VFS, "RDMA transport re-established\n");
+	trace_smb3_smbd_connect_done(server->hostname, server->conn_id, &server->dstaddr);
+	return 0;
 }
 
 /* Create a SMBD connection, called by upper layer */
@@ -302,7 +305,7 @@ static struct smbd_connection *_smbd_get_connection(
 
 	info = kzalloc_obj(*info);
 	if (!info)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 	ret = smbdirect_socket_create_kern(net, &sc);
 	if (ret)
 		goto socket_init_failed;
@@ -337,7 +340,7 @@ static struct smbd_connection *_smbd_get_connection(
 	smbdirect_socket_release(sc);
 socket_init_failed:
 	kfree(info);
-	return NULL;
+	return ERR_PTR(ret);
 }
 
 const struct smbdirect_socket_parameters *smbd_get_parameters(struct smbd_connection *conn)
@@ -356,18 +359,25 @@ struct smbd_connection *smbd_get_connection(
 {
 	struct smbd_connection *ret;
 	const struct smbdirect_socket_parameters *sp;
-	int port = SMBD_PORT;
 
-try_again:
-	ret = _smbd_get_connection(server, dstaddr, port);
+	ret = _smbd_get_connection(server, dstaddr, SMBD_PORT);
 
 	/* Try SMB_PORT if SMBD_PORT doesn't work */
-	if (!ret && port == SMBD_PORT) {
-		port = SMB_PORT;
-		goto try_again;
+	if (IS_ERR(ret)) {
+		struct smbd_connection *ret2;
+
+		ret2 = _smbd_get_connection(server, dstaddr, SMB_PORT);
+		/*
+		 * SMBD_PORT only allows iWarp devices and SMB_PORT
+		 * doesn't allow them, the attempt with the wrong
+		 * device type fails with -ENODEV, so we return
+		 * the error of the other one.
+		 */
+		if (!IS_ERR(ret2) || PTR_ERR(ret) == -ENODEV)
+			ret = ret2;
 	}
-	if (!ret)
-		return NULL;
+	if (IS_ERR(ret))
+		return ret;
 
 	sp = smbd_get_parameters(ret);
 
diff --git a/fs/smb/client/smbdirect.h b/fs/smb/client/smbdirect.h
index be205ec02077..52fef7354f2a 100644
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -57,7 +57,7 @@ void smbd_debug_proc_show(struct TCP_Server_Info *server, struct seq_file *m);
 #define cifs_rdma_enabled(server)	0
 struct smbd_connection {};
 static inline void *smbd_get_connection(
-	struct TCP_Server_Info *server, struct sockaddr *dstaddr) {return NULL;}
+	struct TCP_Server_Info *server, struct sockaddr *dstaddr) {return ERR_PTR(-EOPNOTSUPP); }
 static inline int smbd_reconnect(struct TCP_Server_Info *server) {return -1; }
 static inline void smbd_destroy(struct TCP_Server_Info *server) {}
 static inline int smbd_recv(struct smbd_connection *info, struct msghdr *msg) {return -1; }

