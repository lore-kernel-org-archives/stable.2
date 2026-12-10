Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920938;
	b=fv8Vki/IjYWzEuX3vRry95avwVfj61sY8Swa6rhz6q+iYJXTVgoEX6Q7cLdeDObGGJAG
	 pwmdvguRh6ylWACA4qnP7SwtpF6r+hMjiaTkKw2h5PQEyZsVOfV3lwwlNCmuLAN82do6O
	 G9LTtoJConnXQcMhgLJbCefmvDC0zfC+bSz1aW8g71hPsc2dgtn6LZB80apjhs8qSf0xb
	 g8sviVg+PBjNIjvKJpPSUUruC4Sb/Rw/UkBHyjW9KZ61VzXYzYZTVDRAKXBh5Y9fzl+s+
	 L63AwQQJJCZW0y+/jee5T/9jAt5VCI3Wos2YXJBwyxgB0HyVaM9Pa1lAzWGiH6MXMmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IK202/ukQV0j9qKDKwlAoHRuDrusHBAx3lTvdgK3RKY=;
	b=ycPiGyWfOrMJg9QzlfHq1uog2SlShVnzQRMoBhrNm8gbH1EyAajNwX3DcusdsqG9jBcU
	 uf2g3YnNfGUFnXg7KZX3ojY/tH8ZrGcZV9oOdAkrDU68ATudJQeo3ucRHf7zlaLKIDPEF
	 vShAzrrFA6cY5vcQy1etXk7860FbzXIvf010zn8zf5lBKvOwTbFKcosSBXLoHRvHkbQG/
	 qQtsEft0QtB3D8WFz781dinLz3X4U9sZOmGIwzO1ra9Apri4a0s2BwtjnV+oRqL12eI4U
	 1UeQaD3Y4yiLBwhyb5qkoHstXsVONkriKD9fHsJE5/QsYEss+hZy/l3LprJ46Gf0z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cr536Tgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A7E606A331
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cr536Tgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB561F0092B;
	Thu, 10 Dec 2026 16:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920937;
	bh=IK202/ukQV0j9qKDKwlAoHRuDrusHBAx3lTvdgK3RKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cr536TgmX2MClZ2s0rfPljytJX+RKBN3R2SPuc7byQr9ZynLPza/7YWd5CwRAl7Z2
	 S+oxkTcF/sB2buqwXj1SnI/3pojoIbHcBjrJycBlzzSg04gmSwC7dqg893kDt/PtzE
	 pXH5UkMFh2OI9VBrRG0ldstD9QlaaG+T0tO00fhz4nGNuXk4Ce4vQXPjj6QT+fqOv3
	 ymQ7od6iq1s5bSje4mAf4LiA0g495pGDiseDbWU8t9rC06swUP/jOgVBjSMbgpgRrE
	 aoYmfjWeS4o5DSEZcC77gGOkOjVFFhWB9uptHQK6Nv0K+ooF0BD7Jn45fqwy9+ENiu
	 EcLau2iTnNvXw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mptcp: gate diag sequence counters on CAP_NET_ADMIN
Date: Thu, 10 Dec 2026 11:42:15 -0500
Message-ID: <20261210164129.3838794-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121001-skipper-baffle-e522@gregkh>
References: <2026121001-skipper-baffle-e522@gregkh>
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
[ sashal: Omitted the backlog_len access change because idiag_rqueue uses only sk_rmem_alloc_get(sk). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/mptcp_diag.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/mptcp_diag.c b/net/mptcp/mptcp_diag.c
index 8df1bdb647e29..8956f2d7a0b3c 100644
--- a/net/mptcp/mptcp_diag.c
+++ b/net/mptcp/mptcp_diag.c
@@ -201,7 +201,6 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
 				void *_info)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
-	struct mptcp_info *info = _info;
 
 	r->idiag_rqueue = sk_rmem_alloc_get(sk);
 	r->idiag_wqueue = sk_wmem_alloc_get(sk);
@@ -217,19 +216,38 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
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

