Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517137;
	b=PT+3VApyDA43XyyWXUI5n8htFhwrT3uzvUON2asq54LeRUZ0QPNc4GYeEu/hwQ0YQnh0
	 5h57/c94Xj6K4dfOJ81glWAEiyQws1103MBnsMtiLhJ+nE4CqDKxyA4glhLoTYHucl+fh
	 TShjiZTMfLu2MUBP/yqnIbnSuMRontElJbRfSZEf9NHSvTiMko8QywhzDaiwlNDZt+dws
	 ajERJcC9E/I9iaNNdFSTybbqnKhe36Rndf3b650QoQhOh8YiOSXd8oG+VvRAFlQTi4AMp
	 uHiXianX2Gix/ptmbd0vmBByiLUy0NU9KJGEOLWCSEKb9XM2pHtQvT+yP3uMPrnLc0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xzn+ujBpvq7sk8yZflMGQgNAKApgsxlzD6en68H2CC8=;
	b=qoAGzcaVSudQPsHqjJt4w/CrvhHepOmDsstX8/m82f3tYzhH5o2d0P5JuRJdxDoP0Kgh
	 hNnDCKG1FjwKNgfAEHeR5Eu9NhD8lNSpDcYUXiVDnEMYOleFNc+LcpF9KMpH5pDiK9Oci
	 umEHlIyhgEqJQZNd/Cxy3HrAyHtOGx/3po5Ctmzn4XbDHg1EOy6hRvKNAryBIEm/Z0Bid
	 wS+7UFkSmlznEVqWuWMEfV7qjyrswrJI3CaBkFrP/f5d4RqFDU0VZiVOlN79BAMV8uHXU
	 81a4FT1HLcRn5zHYFKgZSSeye/c39RsY8ADpF4nzxf//YI0sF6zhUzT/P8H36sowmMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXPGiqFY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766FC606A330
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 00:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766FC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXPGiqFY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso20320555e9.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 16:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517136; x=1797121936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xzn+ujBpvq7sk8yZflMGQgNAKApgsxlzD6en68H2CC8=;
        b=dXPGiqFYyDNVqcwKoBQw2mvJZQCD1FQeYnuezU2+jLuv78HkixmYxbPUL8HW+izBf/
         4NV+wKUX3WW9ocPOr9/YdAHaF7XCYICYJr+BN6nMxhdDCmFFrTbngLFRigsPKBkmM9Si
         0YVuIu0A+dwXZTuzNVs3bcWN6QkihGlvzg7euy2/gJsjfonHhHit+7CmnAt+1onEGQLO
         Br00HTy06U3L98d8hbSRLfdxxf5Cd/XYz/2Eua0URI8LCopicB6ua31qaz2O9Abxk0fv
         I+IZv9StV1XNTjwWLC5PM3bgjR2U1nhyjz0+j8TaoozaDC+miJMwYW4De8KpqJZRHS9f
         GqTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517136; x=1797121936;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xzn+ujBpvq7sk8yZflMGQgNAKApgsxlzD6en68H2CC8=;
        b=kziERz4z0eJLDb+D99CfJuySmPkJMfmB5FnKM0zmZvgZNN7VvbXRLh7QBGDzvHXxmT
         t1lrZ4WsWZWxRgAcDGs1pmhBeQ8OHzunugX3YIaauraTkrPrIZ5yORTrW0Jp6o8mvCsW
         KdM+ENtbhspH+RCnwwQqMs+swkrim5d+YkwO3DZYk87sccnrOYxegW+/z+Lh1yCPUQnp
         EsgZ3PL2oeXcQzrxVhMWq/3aMCDwRbhFOBnmrZsWMALSVjkmGmQC5mxAl5n2/Lpmj7wL
         pM/zN8JvjPLx6EtHnG7T1hszJo397lmjcIh5s0SS3rPvOfUfeSLRZy6g6H4gEXpnmsj1
         srEg==
X-Forwarded-Encrypted: i=1; AL+hErG3Sjvx79UmZb3IGpqmwgsEVHf4cDEn8DUi8SWiazI4e19OIrk7Kenc3s48YsmIFB8rnB6Rddc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ofRfOpb/mHbT0DrakBoH90VsmV3A/IFeCaHEROO7a4dxblzV5
	72TEOadgjn8CZi95TSV4bOOmbkzwNjqR0NrfS+qfEZU0duoCgbyOJit+
X-Gm-Gg: AZFdTZfUXaJJRz59449L8GZTi4EFRf/k0RcLN2u9xAR2t/kYh41y4OMJZ3DO0aLgtJ1
	9BM5hun/6aVItPCj/9w3BkosK5/FkkwSHg9Rdlxbaagj+JtfnNiboTCJRwbmzUsAU0trQjP3vU7
	O6xwX53S/rVko/0vGXEHn7dZu+wKev2s84WFQmW3ODxf5OBAcvN3CnQV9XCXWW3JMhWidxVFxmb
	XAUnLCqgQsq5JxMq/YHtyycNj0PnFfkETWpqvtU78+dUW0XiCDGldiLbBDfYetobavqOogFAG82
	kCZC/Go4rRSzCKdWPL/nvHFOZuZsJcFV99j4nr4iJPJNDj2PiylkH7nGsuRGHX+Prm6fd5+6aPI
	9Ywz80+Cuk+UCQSRK/H+UYVxLyvTvWhk1e5926xWS61QOBANavgihrVIE/hlI87ZV3vjwlW2sun
	e8F9Nkm9yW7kM1275VyrfEOUK9mbVgr4LyesHwF8ZbwOrXd998S6GSzlskFd1USmmyvpTGcirnJ
	uW1WbG96AJSeAU09zbwS4EnoX1Vkn30SOL3C56sR8hmZGVUODRMFW4iMMpZ+0VVSzTMLixwkSoE
	vE8fxceYADSX7PpH0Nhi2EM=
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bbeb6ec6a7mr129067135e9.2.1796517135678;
        Sat, 05 Dec 2026 16:32:15 -0800 (PST)
Received: from kali ([169.224.126.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm276945375e9.15.2026.12.05.16.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:32:15 -0800 (PST)
From: Ali Firas <alishmery18@gmail.com>
To: luiz.dentz@gmail.com,
	marcel@holtmann.org
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iam@sung-woo.kim,
	pav@iki.fi,
	stable@vger.kernel.org
Subject: [PATCH v2] Bluetooth: SCO: avoid deadlock in sco_conn_free()
Date: Sun,  6 Dec 2026 03:32:03 +0300
Message-ID: <20261206003203.76893-1-alishmery18@gmail.com>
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

sco_conn_free(), the struct sco_conn kref release, cancels the connection
timeout work synchronously with disable_delayed_work_sync().  It runs in
whatever lock context drops the last reference.  sco_sock_timeout(), the
work it cancels, takes lock_sock(sk).  When the last reference is dropped
under lock_sock(sk) while the work is running, disable_delayed_work_sync()
waits for the work and the work waits for the socket lock: an AB/BA
deadlock.

Commit 0f8a5dcc6664 ("Bluetooth: sco: Fix a race condition in
sco_sock_timeout()") moved the cancel out of lock_sock() on the
sco_sock_close() path.  sco_conn_del() still drops the last reference under
the socket lock: it holds lock_sock(sk) across sco_chan_del(), which
releases the socket's sco_conn reference, and on the teardown paths that is
the last one.  This happens on a failed outgoing link, shown here as
hci_conn_complete_evt() -> hci_sco_setup() -> sco_connect_cfm() ->
sco_conn_del().  The Disconnection Complete path (sco_disconn_cfm()) and
sco_sock_shutdown() reach sco_conn_free() under lock_sock(sk) the same way,
by inspection.

This is reachable by an unprivileged local user.  The stuck hci_rx_work
holds hdev->lock and hci_cb_list_lock, so Bluetooth stays unusable until
reboot.

On a PROVE_LOCKING kernel (bluetooth-next, 7.3.0-18264-gf57f78086ab5)
lockdep reports:

  WARNING: possible circular locking dependency detected
  kworker/u9:0 is trying to acquire lock:
   ((work_completion)(&(&conn->timeout_work)->work)), at: __flush_work
  but task is already holding lock:
   (sk_lock-AF_BLUETOOTH-BTPROTO_SCO), at: sco_conn_del

  -> #1 (sk_lock-AF_BLUETOOTH-BTPROTO_SCO):
         lock_sock_nested
         sco_sock_timeout
         process_one_work

  -> #0 ((work_completion)(&(&conn->timeout_work)->work)):
         __flush_work
         disable_delayed_work_sync
         sco_conn_put
         sco_chan_del
         sco_conn_del
         sco_connect_cfm
         hci_sco_setup
         hci_conn_complete_evt
         hci_event_packet
         hci_rx_work
         process_one_work

   Possible unsafe locking scenario:
         CPU0                    CPU1
         ----                    ----
    lock(sk_lock-AF_BLUETOOTH-BTPROTO_SCO);
                   lock((work_completion)(&(&conn->timeout_work)->work));
                   lock(sk_lock-AF_BLUETOOTH-BTPROTO_SCO);
    lock((work_completion)(&(&conn->timeout_work)->work));

   *** DEADLOCK ***

   locks held by kworker/u9:0:
    #2 (&hdev->lock), at: hci_conn_complete_evt
    #3 (hci_cb_list_lock), at: hci_sco_setup
    #4 (sk_lock-AF_BLUETOOTH-BTPROTO_SCO), at: sco_conn_del
   Workqueue: hci0 hci_rx_work

Fix it the way the ISO transport did in commit 200fa1629c57 ("Bluetooth:
ISO: avoid deadlocks in iso_sock_timeout"): move timeout_work out of the
refcounted struct sco_conn, which is freed under the socket lock, and into
struct sco_pinfo, so its lifetime follows the socket.  sco_conn_free() no
longer cancels the work; sco_sock_disable_timer() does the synchronous
cancel outside lock_sock() in sco_conn_del(), sco_sock_kill() and
sco_sock_close(), and asserts the socket lock is not held.

Pauli Virtanen proposed moving timeout_work into sco_pinfo in an RFC
("Bluetooth: SCO: remove sco_conn and simplify locking scheme").

Reproducer available on request.

Fixes: e6720779ae61 ("Bluetooth: SCO: Use kref to track lifetime of sco_conn")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Firas <alishmery18@gmail.com>
---

Notes:
    v2 base: bluetooth-next f57f78086ab5
    v1: https://patchwork.kernel.org/project/bluetooth/list/?series=1149255
    
    Since v1: rebased; the changelog explains the remaining teardown
    paths; the lockdep trace is from the current tree. The only
    conflict was comment-only, against 816fb1590a4c.
    
    Tested in QEMU (PROVE_LOCKING, KASAN) with a /dev/vhci controller:
    unpatched, the deadlock reproduced 20/20 with a Page Timeout on an
    outgoing connect, and 1/6 with an injected early link failure;
    patched, 0/6 and 0/12. A debug WARN for a socket freed with its
    timeout_work still armed fired 0/12 (4/4 with the cancel removed).
    sco-tester was not run locally.

 net/bluetooth/sco.c | 76 +++++++++++++++++----------------------------
 1 file changed, 28 insertions(+), 48 deletions(-)

diff --git a/net/bluetooth/sco.c b/net/bluetooth/sco.c
index 8be48ca9f4c5..b553f3ab57a8 100644
--- a/net/bluetooth/sco.c
+++ b/net/bluetooth/sco.c
@@ -46,8 +46,6 @@ struct sco_conn {
 	spinlock_t	lock;
 	struct sock	*sk;
 
-	struct delayed_work	timeout_work;
-
 	unsigned int    mtu;
 	struct kref	ref;
 };
@@ -69,6 +67,7 @@ struct sco_pinfo {
 	__u16		setting;
 	struct bt_codec codec;
 	struct sco_conn	*conn;
+	struct delayed_work	timeout_work;
 };
 
 /* ---- SCO timers ---- */
@@ -91,9 +90,6 @@ static void sco_conn_free(struct kref *ref)
 	 * left to release towards hcon here.
 	 */
 
-	/* Ensure no more work items will run before the connection is freed */
-	disable_delayed_work_sync(&conn->timeout_work);
-
 	kfree(conn);
 }
 
@@ -140,53 +136,45 @@ static struct sock *sco_sock_hold(struct sco_conn *conn)
 
 static void sco_sock_timeout(struct work_struct *work)
 {
-	struct sco_conn *conn = container_of(work, struct sco_conn,
-					     timeout_work.work);
-	struct sock *sk;
-
-	conn = sco_conn_hold_unless_zero(conn);
-	if (!conn)
-		return;
-
-	sco_conn_lock(conn);
-	if (!conn->hcon) {
-		sco_conn_unlock(conn);
-		sco_conn_put(conn);
-		return;
-	}
-	sk = sco_sock_hold(conn);
-	sco_conn_unlock(conn);
-	sco_conn_put(conn);
-
-	if (!sk)
-		return;
+	struct sco_pinfo *pi = container_of(work, struct sco_pinfo,
+					    timeout_work.work);
+	struct sock *sk = &pi->bt.sk;
 
 	BT_DBG("sock %p state %d", sk, sk->sk_state);
 
 	lock_sock(sk);
-	sk->sk_err = ETIMEDOUT;
-	sk->sk_state_change(sk);
+	if (!sock_flag(sk, SOCK_ZAPPED)) {
+		sk->sk_err = ETIMEDOUT;
+		sk->sk_state_change(sk);
+	}
 	release_sock(sk);
-	sock_put(sk);
 }
 
 static void sco_sock_set_timer(struct sock *sk, long timeout)
 {
+	lockdep_assert(lockdep_sock_is_held(sk));
+
+	cancel_delayed_work(&sco_pi(sk)->timeout_work);
+
 	if (!sco_pi(sk)->conn)
 		return;
 
 	BT_DBG("sock %p state %d timeout %ld", sk, sk->sk_state, timeout);
-	cancel_delayed_work(&sco_pi(sk)->conn->timeout_work);
-	schedule_delayed_work(&sco_pi(sk)->conn->timeout_work, timeout);
+	schedule_delayed_work(&sco_pi(sk)->timeout_work, timeout);
 }
 
 static void sco_sock_clear_timer(struct sock *sk)
 {
-	if (!sco_pi(sk)->conn)
-		return;
+	BT_DBG("sock %p state %d", sk, sk->sk_state);
+	cancel_delayed_work(&sco_pi(sk)->timeout_work);
+}
+
+static void sco_sock_disable_timer(struct sock *sk)
+{
+	lockdep_assert(!lockdep_sock_is_held(sk));
 
 	BT_DBG("sock %p state %d", sk, sk->sk_state);
-	cancel_delayed_work(&sco_pi(sk)->conn->timeout_work);
+	disable_delayed_work_sync(&sco_pi(sk)->timeout_work);
 }
 
 /* ---- SCO connections ---- */
@@ -210,7 +198,6 @@ static struct sco_conn *sco_conn_add(struct hci_conn *hcon)
 
 	kref_init(&conn->ref);
 	spin_lock_init(&conn->lock);
-	INIT_DELAYED_WORK(&conn->timeout_work, sco_sock_timeout);
 
 	hcon->sco_data = conn;
 	conn->hcon = hcon;
@@ -293,9 +280,10 @@ static void sco_conn_del(struct hci_conn *hcon, int err)
 	if (!sk)
 		return;
 
+	sco_sock_disable_timer(sk);
+
 	/* Kill socket */
 	lock_sock(sk);
-	sco_sock_clear_timer(sk);
 	sco_chan_del(sk, err);
 	release_sock(sk);
 	sock_put(sk);
@@ -577,6 +565,8 @@ static void sco_sock_kill(struct sock *sk)
 
 	BT_DBG("sk %p state %d", sk, sk->sk_state);
 
+	sco_sock_disable_timer(sk);
+
 	/* Sock is dead, so set conn->sk to NULL to avoid possible UAF */
 	lock_sock(sk);
 	if (sco_pi(sk)->conn) {
@@ -619,23 +609,11 @@ static void __sco_sock_close(struct sock *sk)
 /* Must be called on unlocked socket. */
 static void sco_sock_close(struct sock *sk)
 {
-	struct sco_conn *conn;
-
-	lock_sock(sk);
-	conn = sco_pi(sk)->conn;
-	if (conn)
-		sco_conn_hold(conn);
-	release_sock(sk);
-
-	if (conn)
-		disable_delayed_work_sync(&conn->timeout_work);
+	sco_sock_disable_timer(sk);
 
 	lock_sock(sk);
 	__sco_sock_close(sk);
 	release_sock(sk);
-
-	if (conn)
-		sco_conn_put(conn);
 }
 
 static void sco_sock_init(struct sock *sk, struct sock *parent)
@@ -667,6 +645,8 @@ static struct sock *sco_sock_alloc(struct net *net, struct socket *sock,
 	sk->sk_destruct = sco_sock_destruct;
 	sk->sk_sndtimeo = SCO_CONN_TIMEOUT;
 
+	INIT_DELAYED_WORK(&sco_pi(sk)->timeout_work, sco_sock_timeout);
+
 	sco_pi(sk)->setting = BT_VOICE_CVSD_16BIT;
 	sco_pi(sk)->codec.id = BT_CODEC_CVSD;
 	sco_pi(sk)->codec.cid = 0xffff;

base-commit: f57f78086ab54f3b3122fbaeba2c842ba7bb6d00
-- 
2.53.0

