Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784173;
	b=bElXnCWCx9rBsQEWrRKbK2CagVOQJjPSoILb1CCnyNLciezeF9c4sHLb7PEv1eMWGm9s
	 edmvuAZhoggjkwg4d5N93ie5F1qGaDb7atdZWgP+67vTPsXVTqTfj2K4ozVvtVJqIgv2e
	 o4sdKYrPR1mgqQDtFqolXK1/27xjomQCAO9CLWvXdMGf5CG5Zq0m2vf539OimmFM3e6lF
	 b5r2yJ+Ba1oWcPWPTyTR5pleshQEVcwItVlzwpkihc0wb5ufZyZpW/1XpwqG3L3g3QUdV
	 EWFJq7+kGsK6jl7UM9lpYc5WIAGahd3EuPZQKbAdOg00ksdJrGv705RJl9R1BqTEo6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SkAF5YD9qOqeWEbKFUfsNuD7SGv0NdvLw2PR6x/AAPU=;
	b=TI52xO+S9J6rBOcjAKABUwPJSrQWuuCWolb/2CRVNq2GxzfPI2TvCeJApL5sOlgOreg3
	 GR71fpO7yEyaNr4tSfJpwcK2T5Vivyf+NkaNFRR/kNrLyUb3nytjMHAZfnmr+LQNLat96
	 2/AMhtqkndeiGXfag4b9dHF+iqJZ/7BJAN5s2izewbMn97C1seEoWfoXtfOfyWhJtHOdc
	 9F4z3vloEDVDYbwAS9LZy0Gh1zLjrL8wolCYZcwgypqvLKM7LzqWn0RDfsWk1g0PQRByH
	 pzyvshDsu50IFDfysSzuICnx03s9Fxkinwfj51vfdjak4jqM9KPaUjrGGdXmHDLhf0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fZIn33qT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D59606A31A;
	Sun, 20 Dec 2026 16:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fZIn33qT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96CE91F000D9;
	Sun, 20 Dec 2026 16:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784173;
	bh=SkAF5YD9qOqeWEbKFUfsNuD7SGv0NdvLw2PR6x/AAPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fZIn33qTm+UvMLIiIdEqceIcYyHJ0KNjnOhib2GX2J0lz6hbLO1lwVLixOVqZutwc
	 FLd80aaluqesgbYodYEjSbPw7SqnLEhqmj/ge07BHEDR8WoTZTk22Xedo4CvceFs1n
	 zoWjbNUSxgkgzo8Gww21d37C4VuwRz2ZLzuhyvkc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: Linux 6.18.70
Date: Sun, 20 Dec 2026 17:29:19 +0100
Message-ID: <2026122019-recolor-envious-b329@gregkh>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026122019-dance-cocoa-009c@gregkh>
References: <2026122019-dance-cocoa-009c@gregkh>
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

diff --git a/Makefile b/Makefile
index 811337c26086..1c5aef42c674 100644
--- a/Makefile
+++ b/Makefile
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 VERSION = 6
 PATCHLEVEL = 18
-SUBLEVEL = 69
+SUBLEVEL = 70
 EXTRAVERSION =
 NAME = Baby Opossum Posse
 
diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index e2d587be2201..60638889db9c 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -135,7 +135,6 @@ struct tun_file {
 	struct fasync_struct *fasync;
 	/* only used for fasnyc */
 	unsigned int flags;
-	bool nofilter;			/* attached with IFF_NOFILTER */
 	union {
 		u16 queue_index;
 		unsigned int ifindex;
@@ -175,8 +174,8 @@ struct tun_prog {
 };
 
 /* Since the socket were moved to tun_file, to preserve the behavior of persist
- * device, sndbuf and vnet header size were restore when the file were attached
- * to a persist device.
+ * device, socket filter, sndbuf and vnet header size were restore when the
+ * file were attached to a persist device.
  */
 struct tun_struct {
 	struct tun_file __rcu	*tfiles[MAX_TAP_QUEUES];
@@ -195,7 +194,9 @@ struct tun_struct {
 	int			vnet_hdr_sz;
 	int			sndbuf;
 	struct tap_filter	txflt;
-	struct sock_fprog	fprog;		/* header, for TUNGETFILTER */
+	struct sock_fprog	fprog;
+	/* protected by rtnl lock */
+	bool			filter_attached;
 	u32			msg_enable;
 	spinlock_t lock;
 	struct hlist_head flows[TUN_NUM_FLOW_ENTRIES];
@@ -210,7 +211,6 @@ struct tun_struct {
 	struct bpf_prog __rcu *xdp_prog;
 	struct tun_prog __rcu *steering_prog;
 	struct tun_prog __rcu *filter_prog;
-	struct tun_prog __rcu *cbpf_prog;	/* from TUNATTACHFILTER */
 	struct ethtool_link_ksettings link_ksettings;
 	/* init args */
 	struct file *file;
@@ -708,7 +708,7 @@ static void tun_detach_all(struct net_device *dev)
 }
 
 static int tun_attach(struct tun_struct *tun, struct file *file,
-		      bool nofilter, bool napi, bool napi_frags,
+		      bool skip_filter, bool napi, bool napi_frags,
 		      bool publish_tun)
 {
 	struct tun_file *tfile = file->private_data;
@@ -734,6 +734,15 @@ static int tun_attach(struct tun_struct *tun, struct file *file,
 
 	err = 0;
 
+	/* Re-attach the filter to persist device */
+	if (!skip_filter && (tun->filter_attached == true)) {
+		lock_sock(tfile->socket.sk);
+		err = sk_attach_filter(&tun->fprog, tfile->socket.sk);
+		release_sock(tfile->socket.sk);
+		if (!err)
+			goto out;
+	}
+
 	if (!tfile->detached &&
 	    ptr_ring_resize(&tfile->tx_ring, dev->tx_queue_len,
 			    GFP_KERNEL, tun_ptr_free)) {
@@ -784,7 +793,6 @@ static int tun_attach(struct tun_struct *tun, struct file *file,
 	 * initialized tfile; otherwise we risk using half-initialized
 	 * object.
 	 */
-	WRITE_ONCE(tfile->nofilter, nofilter);
 	if (publish_tun)
 		rcu_assign_pointer(tfile->tun, tun);
 	rcu_assign_pointer(tun->tfiles[tun->numqueues], tfile);
@@ -1019,7 +1027,6 @@ static netdev_tx_t tun_net_xmit(struct sk_buff *skb, struct net_device *dev)
 	int txq = skb->queue_mapping;
 	struct netdev_queue *queue;
 	struct tun_file *tfile;
-	struct tun_prog *prog;
 	int len = skb->len;
 
 	rcu_read_lock();
@@ -1044,21 +1051,9 @@ static netdev_tx_t tun_net_xmit(struct sk_buff *skb, struct net_device *dev)
 		goto drop;
 	}
 
-	/* Classic filter set with TUNATTACHFILTER.  A queue attached with
-	 * IFF_NOFILTER does not run it.
-	 */
-	prog = rcu_dereference(tun->cbpf_prog);
-	if (prog && !READ_ONCE(tfile->nofilter)) {
-		/* A filter returning 0 drops the packet, any other value is
-		 * the length to keep.  pskb_trim() does nothing when that
-		 * length is larger than the skb.
-		 */
-		len = bpf_prog_run_clear_cb(prog->prog, skb);
-		if (!len || pskb_trim(skb, len)) {
-			drop_reason = SKB_DROP_REASON_SOCKET_FILTER;
-			goto drop;
-		}
-	}
+	if (tfile->socket.sk->sk_filter &&
+	    sk_filter_reason(tfile->socket.sk, skb, &drop_reason))
+		goto drop;
 
 	len = run_ebpf_filter(tun, skb, len);
 	if (len == 0) {
@@ -2323,7 +2318,6 @@ static void tun_free_netdev(struct net_device *dev)
 	security_tun_dev_free_security(tun->security);
 	__tun_set_ebpf(tun, &tun->steering_prog, NULL);
 	__tun_set_ebpf(tun, &tun->filter_prog, NULL);
-	__tun_set_ebpf(tun, &tun->cbpf_prog, NULL);
 }
 
 static void tun_setup(struct net_device *dev)
@@ -2888,6 +2882,7 @@ static int tun_set_iff(struct net *net, struct file *file, struct ifreq *ifr)
 		tun->vnet_hdr_sz = sizeof(struct virtio_net_hdr);
 
 		tun->align = NET_SKB_PAD;
+		tun->filter_attached = false;
 		tun->sndbuf = tfile->socket.sk->sk_sndbuf;
 		tun->rx_batched = 0;
 		RCU_INIT_POINTER(tun->steering_prog, NULL);
@@ -2989,34 +2984,39 @@ static int set_offload(struct tun_struct *tun, unsigned long arg)
 	return 0;
 }
 
-static int tun_attach_filter(struct tun_struct *tun, void __user *data)
+static void tun_detach_filter(struct tun_struct *tun, int n)
 {
-	struct sock_fprog fprog;
+	int i;
 	struct tun_file *tfile;
-	struct bpf_prog *prog;
-	int i, ret;
 
-	if (copy_from_user(&fprog, data, sizeof(fprog)))
-		return -EFAULT;
+	for (i = 0; i < n; i++) {
+		tfile = rtnl_dereference(tun->tfiles[i]);
+		lock_sock(tfile->socket.sk);
+		sk_detach_filter(tfile->socket.sk);
+		release_sock(tfile->socket.sk);
+	}
 
-	ret = bpf_prog_create_from_user(&prog, &fprog, NULL, false);
-	if (ret)
-		return ret;
+	tun->filter_attached = false;
+}
 
-	ret = __tun_set_ebpf(tun, &tun->cbpf_prog, prog);
-	if (ret) {
-		bpf_prog_destroy(prog);
-		return ret;
-	}
+static int tun_attach_filter(struct tun_struct *tun)
+{
+	int i, ret = 0;
+	struct tun_file *tfile;
 
 	for (i = 0; i < tun->numqueues; i++) {
 		tfile = rtnl_dereference(tun->tfiles[i]);
-		WRITE_ONCE(tfile->nofilter, false);
+		lock_sock(tfile->socket.sk);
+		ret = sk_attach_filter(&tun->fprog, tfile->socket.sk);
+		release_sock(tfile->socket.sk);
+		if (ret) {
+			tun_detach_filter(tun, i);
+			return ret;
+		}
 	}
 
-	/* Only TUNGETFILTER reads it */
-	tun->fprog = fprog;
-	return 0;
+	tun->filter_attached = true;
+	return ret;
 }
 
 static void tun_set_sndbuf(struct tun_struct *tun)
@@ -3212,7 +3212,7 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 
 		if (tfile->detached)
 			ifr.ifr_flags |= IFF_DETACH_QUEUE;
-		if (tfile->nofilter || !rcu_access_pointer(tun->cbpf_prog))
+		if (!tfile->socket.sk->sk_filter)
 			ifr.ifr_flags |= IFF_NOFILTER;
 
 		if (copy_to_user(argp, &ifr, ifreq_len))
@@ -3367,7 +3367,11 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 		ret = -EINVAL;
 		if ((tun->flags & TUN_TYPE_MASK) != IFF_TAP)
 			break;
-		ret = tun_attach_filter(tun, argp);
+		ret = -EFAULT;
+		if (copy_from_user(&tun->fprog, argp, sizeof(tun->fprog)))
+			break;
+
+		ret = tun_attach_filter(tun);
 		break;
 
 	case TUNDETACHFILTER:
@@ -3375,7 +3379,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 		ret = -EINVAL;
 		if ((tun->flags & TUN_TYPE_MASK) != IFF_TAP)
 			break;
-		ret = __tun_set_ebpf(tun, &tun->cbpf_prog, NULL);
+		ret = 0;
+		tun_detach_filter(tun, tun->numqueues);
 		break;
 
 	case TUNGETFILTER:
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 0751a30aa298..623092e20305 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1143,13 +1143,10 @@ static inline int sk_filter(struct sock *sk, struct sk_buff *skb)
 	return sk_filter_trim_cap(sk, skb, 1, &ignore_reason);
 }
 
-static inline enum skb_drop_reason
-sk_filter_reason(struct sock *sk, struct sk_buff *skb)
+static inline int sk_filter_reason(struct sock *sk, struct sk_buff *skb,
+				   enum skb_drop_reason *reason)
 {
-	enum skb_drop_reason drop_reason;
-
-	sk_filter_trim_cap(sk, skb, 1, &drop_reason);
-	return drop_reason;
+	return sk_filter_trim_cap(sk, skb, 1, reason);
 }
 
 struct bpf_prog *bpf_prog_select_runtime(struct bpf_prog *fp, int *err);
diff --git a/net/core/sock.c b/net/core/sock.c
index a948f25decbd..280368ed92dc 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -527,8 +527,8 @@ sock_queue_rcv_skb_reason(struct sock *sk, struct sk_buff *skb)
 	enum skb_drop_reason drop_reason;
 	int err;
 
-	drop_reason = sk_filter_reason(sk, skb);
-	if (drop_reason)
+	err = sk_filter_reason(sk, skb, &drop_reason);
+	if (err)
 		return drop_reason;
 
 	err = __sock_queue_rcv_skb(sk, skb);
