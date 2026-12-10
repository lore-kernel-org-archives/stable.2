Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920615;
	b=178jjxIs6Ke6lp4KEALRfARmDIkX0Om8eeUvDaevI2rITPLZSYZYRLgYFwEA5Kc3+43r
	 Z2ED0rUE4tjNxdwhOB8ig5aRW2QUEI5jShhWflBcRw8ImfxXD3m7AiWDWLRkK5FIG8cWT
	 +BNiwU4eJLwxGRswgMaOy75I2HIYQ3o7s32uKAAajZmTtZRjUDWzUEKm+UKyySs7M9kHi
	 nq9C4ZNkli4gq8d1y9cXvO5zAFYOHOtPuBV2dYayiVGK5ImklEJ/33dLjI6AKWK0aa0lk
	 xl3VQ+mBC3IcBYNeWLMZhKTWLkfOZtREhQlTVWloYvNbaD/Ikf4+v7VuAETzJGn1OMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t9sVfwUcxPod9Ej7ANEmttNzn6nL7l1nxZBh9Dv2vss=;
	b=FMwUbhV+FragJGf1Hsp6qhEBN+SIN6c3iTIgJoJfznzG7gGCraNSYPDq3m7ddfRoGfSU
	 k6B1hQq+Q/MTjKW011MVDNWLsuMsEqcefOn0T3+Iu1G0oF1gbhMAwlOBu8zQuTiwbBGG2
	 ltDEHuKLuADVl3+kBWmMF5OH6zOJkgera2POw8AGkKQuZ9xwO2tZNZvzsqQBgmDV0slUp
	 5XxZQUwpRIL5w2F5pv3KgmC1eKbszBvgZ/PWOQYrvTjF3vOvn5c3axTI4AsMsnP4VTrcG
	 +vOUZkTrIiZRPrmDsoeKwAjDlK+WsnSFhVd4i7r4Vm1elurqUtjIjXSmxJNL8ila9gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVTelFif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E6A606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVTelFif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09611F0092B;
	Thu, 10 Dec 2026 16:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920614;
	bh=t9sVfwUcxPod9Ej7ANEmttNzn6nL7l1nxZBh9Dv2vss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aVTelFifIzUNdsn0W8+2J/uyHHKXEXG707R60Bqop46vRMT8zmdUAPYiixpiVSw6G
	 Wt0gUFGlky7Xqn0bizLypcFfdlWws3W2R9MLJ0Z7AnFou18W3W1yDGc6vVoxoBKg78
	 LD1Njgz2L8rq0v/NuhseQjOXjlvAt5nOwvJq5wKI+O4xBC90SHibKPnj1ADDxV3MaD
	 cLDAxkXK6FOGCo1Rf5+7LLWI0cBjybxjYhfsQdHZBm9zqp0xOR8w7DYPpM7yJSRpuk
	 fGwIe2Em4+G5iwCvuYQVayDuWzoTrxksptZ71ec+Gvc+Nm81FUdb6gIeIU09XTRfTu
	 kZQEKAIF4CkVg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mptcp: gate diag sequence counters on CAP_NET_ADMIN
Date: Thu, 10 Dec 2026 11:36:52 -0500
Message-ID: <20261210163619.3826463-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121001-whisking-clique-b733@gregkh>
References: <2026121001-whisking-clique-b733@gregkh>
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

From: Dominik Maier <dmnk@google.com>

[ Upstream commit 7ed616970b652ae76d99a01b468588e491021648 ]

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
[ sashal: Omitted the backlog_len access change because idiag_rqueue already uses only sk_rmem_alloc_get(sk). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/mptcp_diag.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/mptcp_diag.c b/net/mptcp/mptcp_diag.c
index 0566dd793810a..4763933742096 100644
--- a/net/mptcp/mptcp_diag.c
+++ b/net/mptcp/mptcp_diag.c
@@ -200,7 +200,6 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
 				void *_info)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
-	struct mptcp_info *info = _info;
 
 	r->idiag_rqueue = sk_rmem_alloc_get(sk);
 	r->idiag_wqueue = sk_wmem_alloc_get(sk);
@@ -216,11 +215,29 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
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
@@ -228,8 +245,9 @@ static const struct inet_diag_handler mptcp_diag_handler = {
 	.dump		 = mptcp_diag_dump,
 	.dump_one	 = mptcp_diag_dump_one,
 	.idiag_get_info  = mptcp_diag_get_info,
+	.idiag_get_aux	 = mptcp_diag_get_aux,
 	.idiag_type	 = IPPROTO_MPTCP,
-	.idiag_info_size = sizeof(struct mptcp_info),
+	.idiag_info_size = 0,
 };
 
 static int __init mptcp_diag_init(void)
-- 
2.53.0

