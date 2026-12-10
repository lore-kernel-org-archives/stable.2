Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920434;
	b=haDiLzgyx9MrszjsA7tmDGFCgooQKoEncYPwSWi70rNxyZP3NCn7EUKt/eyzbk3Ym2tI
	 O4lg+EtB6+M5QMv14npcpQdXiMmYtTHdZGQoxQjz297ifmfJNINEqjrDFS04wWb+WX1IE
	 /6lkbAI/RKjLjD3+/WxxAZVEzBYCP5d/wV743U6HBbFFsG0SzE1UxsBZ+S2dtqv4Xm8hB
	 b4KRz1i5e76zIuKWIRmALDY6OSZ5Ig1MLeFQcFbTh+ndZ1H5bWAANQtjMfl74uk3PKQLW
	 6s+TkgiJwgrdAaG/0KlLBVjBKroLn3FkUNtjBbf0UiPcQ1oRJJ7U4jmoStfk4DC5KRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ANzQlhkKrh+/boYvvTx9EACBNjN8ZNzHiEiNM9YPepo=;
	b=qoLFUCQb3/blx5Y0Yu04oYFtRCodEfEMTCXaAnHLeeuXWOAredd76eZahfmFeIfVqarY
	 yd7ddHycucxKnu4XHHXDDE3UovXH1vyv+h4WWCvjPtWjUL4C9UA6SfSZqUx+01FF/AnnX
	 UmegG4lBNwFqoQ3AxNt6LWi+B9KV4LpSKAOLpRICLE4Qn4e3zqQPkRxIDG19n3YG6D2Jn
	 PTLRe07PmPetguAJ9YE5Vd9WdVPS+8Btbt+Oj/aSYRJDMHbpgnnOWDsLpCOi2bNoaJ0TV
	 Z+M6rgOxad5jXUUASCEeo+5qzSDE6Zchp5TCfCOSLZIe24M6yg+4EhG7MYBwmwSy37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd6bwFs2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770BC606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd6bwFs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68AD1F0092B;
	Thu, 10 Dec 2026 16:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920434;
	bh=ANzQlhkKrh+/boYvvTx9EACBNjN8ZNzHiEiNM9YPepo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vd6bwFs24fx+UNTGQ+mU+lQJmJC5IDnoeffARmPCpR7mbD1lsx/1i7U4PD8DANxOI
	 /+1eIjDWRpnBwzsKU4zZMZfnRIAURseZIVT5GXxGkfbE+MmpUZWiZl3NlTgzQ941Lu
	 4dkQD0XRl+i23AfE5NGrpWdtN8PATeSQ9FY84vCvM/M+9/02HzZll35baeXZK/HRt+
	 GcYttB+XymU/k23mle1Je4eveNbZCQklXNcFTjwmEbjeIgG4/TPIFXXMW0HiPVESxA
	 5fNPFCgTCf1l0sn6mua7lLxrNW2Inz9bn75Y3wtEbotw/H9IfgMn7y8QDLE3ZTKum8
	 IOPls9TtbeveA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mptcp: gate diag sequence counters on CAP_NET_ADMIN
Date: Thu, 10 Dec 2026 11:33:52 -0500
Message-ID: <20261210163321.3807486-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121000-overhang-nape-dd6d@gregkh>
References: <2026121000-overhang-nape-dd6d@gregkh>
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
[ sashal: Kept sk_rmem_alloc_get(sk) for the receive-queue calculation because the MPTCP socket lacks the backlog_len field. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/mptcp_diag.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/mptcp_diag.c b/net/mptcp/mptcp_diag.c
index ac974299de71c..ff351aa7a277e 100644
--- a/net/mptcp/mptcp_diag.c
+++ b/net/mptcp/mptcp_diag.c
@@ -193,7 +193,6 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
 				void *_info)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
-	struct mptcp_info *info = _info;
 
 	r->idiag_rqueue = sk_rmem_alloc_get(sk);
 	r->idiag_wqueue = sk_wmem_alloc_get(sk);
@@ -209,11 +208,29 @@ static void mptcp_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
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
@@ -221,8 +238,9 @@ static const struct inet_diag_handler mptcp_diag_handler = {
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

