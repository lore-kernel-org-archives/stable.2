Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896803;
	b=004DgIM8cfuLRHGTJ04GHT6cAfBUfi6IsVAslVJefc28PqnF7YgJcnprE77efaB88Hr7
	 cWHH4wVjdwXiJlNFFR917PRhNKfRk1BE7r5/Zhy+k8hlLHSoROkKw/tvsgeYCsvYZh15T
	 zFuoh6PME6jGJwoeb/5RtKVS6/zDshBqiJdfza0ZgYkmVXsSUViU6zBTAbgV8hA0VeOFW
	 IJ8LuXFUxdwUnjOEDjbaPmNSOtjp4L4PIN3PW7Yy5d5XRcS0RP4sJFWvOHStf+TPgV9k6
	 Imz+MBU5avQ3kmKjpvG9OkwiWuxwQ98Sx69jBlkmmsxf49miwc4YTOCsy1PQbb/B2pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896803;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DDLFFjGlHcHWXsw/Ezl7EnfqZbDvssc9Kgc6lfiLAN0=;
	b=kPTOwd+k4fFF/1quOfKWB1FhjLUd4Lns7Uzf78bCpf1LtmwCtJ+Fd5ej5o8DDQpPNa2/
	 945zhDSO+7g/l10dBLyGJwcCJ0+iQRgTmCazCnO5Rz49EtRtMqY3+QO3NNIFc6yUAa/w8
	 E8qAur0naO+EVhR+ZyPPtrZ5TaKGvooIEa1SW1d8OT2m65bKFKVxJqZfCzqI0KhwTfAdx
	 0YzJfRSxB+kq/N4RqTy7Tf7ExtRoEXXm6gnUHDCMZKSHVMfmjkUxdG0O+del9tIjOaPJL
	 qDE8heeoJ5AFK+WhGRXYPS1pvIGHBzHUmMb/jcaCtMrjRCdMeJ1y4IVgc80WKIx66zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=afR+naq2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F02606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=afR+naq2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105771F00936;
	Thu, 10 Dec 2026 10:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896803;
	bh=DDLFFjGlHcHWXsw/Ezl7EnfqZbDvssc9Kgc6lfiLAN0=;
	h=Subject:To:Cc:From:Date;
	b=afR+naq27Qz4uz6tkl6gkDz6JSL6aeIlmy4J9iBnoMtt9IMA0+eSGOYc/hOKC4rUB
	 sqREFxq8+8+FmZAzJJRBpWX6J4c2C5cVrDV3A9RSldu0HSltmL6WW/b0eigqzPkCCL
	 XjiSQXEmobyx/yuD/hS65qer3VwsQhUr7rw/Qyfo=
Subject: FAILED: patch "[PATCH] mptcp: gate diag sequence counters on CAP_NET_ADMIN" failed to apply to 6.18-stable tree
To: dmnk@google.com,kalpan.jani@mpiricsoftware.com,matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:00:00 +0100
Message-ID: <2026121000-overhang-nape-dd6d@gregkh>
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
git cherry-pick -x 7ed616970b652ae76d99a01b468588e491021648
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121000-overhang-nape-dd6d@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7ed616970b652ae76d99a01b468588e491021648 Mon Sep 17 00:00:00 2001
From: Dominik Maier <dmnk@google.com>
Date: Thu, 19 Nov 2026 20:21:59 +0100
Subject: [PATCH] mptcp: gate diag sequence counters on CAP_NET_ADMIN

In net/mptcp/diag.c, subflow_get_info() restricts MPTCP sequence-related
subflow attributes (rel_write_seq, map_seq, map_subflow_seq, ssn_offset)
to callers holding CAP_NET_ADMIN in the network namespace.

However, mptcp_diag_get_info() unconditionally exports mptcpi_write_seq,
mptcpi_snd_una, and mptcpi_rcv_nxt via INET_DIAG_INFO because
.idiag_get_info does not receive the caller's net_admin status. Any
unprivileged local user can therefore dump or query cross-UID MPTCP
sockets by token via SOCK_DIAG_BY_FAMILY and read live 64-bit MPTCP Data
Sequence Numbers.

Emit INET_DIAG_INFO from an .idiag_get_aux callback in mptcp_diag (which
already receives net_admin from inet_sk_diag_fill(), while msk never
sets icsk_ca_ops so netlink attribute ordering is unchanged) and zero
mptcpi_write_seq, mptcpi_snd_una, and mptcpi_rcv_nxt when !net_admin.
getsockopt(SOL_MPTCP, MPTCP_INFO) for the socket owner and token-based
lookup in mptcp_diag_dump_one() remain unchanged.

This issue was discovered with an AI-assisted code review tool (ARTIST)
and reproduced in QEMU/KVM on an unmodified v7.4-rc3 kernel without
kernel modifications or error injection.

Fixes: ac3b45f60954 ("mptcp: add MPTCP socket diag interface")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
Tested-by: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261119192159.2646113-1-dmnk@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/mptcp/mptcp_diag.c b/net/mptcp/mptcp_diag.c
index 136c2d05c0ee..62d8f1fa7a40 100644
--- a/net/mptcp/mptcp_diag.c
+++ b/net/mptcp/mptcp_diag.c
@@ -193,10 +193,9 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
 				void *_info)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
-	struct mptcp_info *info = _info;
 
 	r->idiag_rqueue = sk_rmem_alloc_get(sk) +
-			  READ_ONCE(mptcp_sk(sk)->backlog_len);
+			  READ_ONCE(msk->backlog_len);
 	r->idiag_wqueue = sk_wmem_alloc_get(sk);
 
 	if (inet_sk_state_load(sk) == TCP_LISTEN) {
@@ -210,11 +209,29 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
 			r->idiag_wqueue = READ_ONCE(lsk->sk_max_ack_backlog);
 		}
 	}
+}
 
-	if (!info)
-		return;
+static int mptcp_diag_get_aux(struct sock *sk, bool net_admin,
+			      struct sk_buff *skb)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct mptcp_info *info;
+	struct nlattr *attr;
 
+	attr = nla_reserve_64bit(skb, INET_DIAG_INFO,
+				 sizeof(struct mptcp_info), INET_DIAG_PAD);
+	if (!attr)
+		return -EMSGSIZE;
+
+	info = nla_data(attr);
 	mptcp_diag_fill_info(msk, info);
+	/* Only export seq related counters to user with CAP_NET_ADMIN */
+	if (!net_admin) {
+		info->mptcpi_write_seq = 0;
+		info->mptcpi_snd_una = 0;
+		info->mptcpi_rcv_nxt = 0;
+	}
+	return 0;
 }
 
 static const struct inet_diag_handler mptcp_diag_handler = {
@@ -222,8 +239,9 @@ static const struct inet_diag_handler mptcp_diag_handler = {
 	.dump		 = mptcp_diag_dump,
 	.dump_one	 = mptcp_diag_dump_one,
 	.idiag_get_info  = mptcp_diag_get_info,
+	.idiag_get_aux	 = mptcp_diag_get_aux,
 	.idiag_type	 = IPPROTO_MPTCP,
-	.idiag_info_size = sizeof(struct mptcp_info),
+	.idiag_info_size = 0,
 };
 
 static int __init mptcp_diag_init(void)

