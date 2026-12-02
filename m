Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221202;
	b=finpErEkR5MGCVBYIimtvKpPXQW631YHBcCnv35yEQhrM+6u7T5ZppU32Nb434yrC8Gv
	 Y5rcGTG3PPTsrnrV1vNeN5xGsna7FmSyJkN2HnKSDiTf80rM9uqBmX+fEjTsnHwFwnNUA
	 X/uFdtWfPqbeBHyZVPSF10sO7kuK65Ua6Uc+sCAbGivqMlKsyruckokHAsDsWYfRrS3hY
	 Y77cRedZyjhP1ePrL6wrEOg7txerHp8gIDzh/tnz7OZQuvI/5ga7JNPDij4Bq/OrG3pen
	 MrjY7DQulNdckJSh2li+pErkcQVR1POFFO5E93YnN31Ive7Ke7A7qguVb2Fd9FkpaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221202;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tcFyVo39ciS0+dUq6/tDkcN18EJo3LX5KLCSf9Dkspw=;
	b=WCeAYNG1lHvpWvImYBqn37ko5HbK2CdOj80ssUvWlajDKAbdkIAIfiAF0tfgW/kyjhLk
	 zMT2q4gN6Zen3tM4EtNFIJTo10TC4o1qxOec0GuBg6zTCDNjhQkCn7vt6d7Cou+t8s7CW
	 X3ApFaapDIQosxh8DN5Ekz8ziOSOlD7W4rxTxhWiT+Xex0kjTpZLL6SbROvw1DSZsBqSX
	 RrWei/nEIlf/yohs6H8G1HIcNWnm0ByUNsCgWeHQTvy3mHh64rKnV3gNVc6RmgflnMUUJ
	 dm0SeuwWJPPyHruQn9DfAHdEY2pTOmVxiUGaxZertBgEfYNInFekLJ5qJQNkYcZcdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Dwa/kdDL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90E1606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dwa/kdDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09A91F00896;
	Wed,  2 Dec 2026 14:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221202;
	bh=tcFyVo39ciS0+dUq6/tDkcN18EJo3LX5KLCSf9Dkspw=;
	h=Subject:To:Cc:From:Date;
	b=Dwa/kdDLeiNHPBeGOdgdat1Xs467T8oHwAea+R3vUbT1kAGjbfP15DEhqq3HIDjaC
	 eKE92iSW3gqjARiR6/su5EiKgJA2G6v9TVUyQbmGduZdVM01ggCCTosTLOlBqAiLtG
	 Wn5NNGPePhL54BLPgt9hJs0KFu7wQYcBPbvM3SCA=
Subject: FAILED: patch "[PATCH] ipvs: skip cport 0 connections in ip_vs_conn_out_get()" failed to apply to 6.6-stable tree
To: axel.mierczuk@1password.com,ja@ssi.bg,pablo@netfilter.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:14:23 +0100
Message-ID: <2026120223-driveway-passerby-3837@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120223-driveway-passerby-3837@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9 Mon Sep 17 00:00:00 2001
From: Axel Mierczuk <axel.mierczuk@1password.com>
Date: Tue, 3 Nov 2026 11:57:46 -0500
Subject: [PATCH] ipvs: skip cport 0 connections in ip_vs_conn_out_get()

ip_vs_conn_out_get() does not filter templates. A template with
cport 0 is matched by a packet sent to client port 0 that traverses
the out hook, and handle_response() then runs ip_vs_set_state() and
the timeout update on a connection that must never see packets. A
backup server receives such templates over the unauthenticated sync
protocol. An ordinary connection scheduled for a client that uses
source port 0 has cport 0 as well and is matched the same way.

Apply the rule used by __ip_vs_conn_in_get(): a lookup for client
port 0 matches only connections flagged IP_VS_CONN_F_NO_CPORT, which
still wait for their cport, and a lookup for a nonzero client port
matches only connections without this flag. Test p->vport, which was
already compared with cp->cport, instead of reading cp->cport again.

ip_vs_ftp_out() relies on the first case: it looks up the data
connection with client port 0 to find the IP_VS_CONN_F_NO_CPORT entry
created for an earlier PASV or EPSV reply. That lookup keeps working.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Axel Mierczuk <axel.mierczuk@1password.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 66fcdc00ef37..83d8a9153a34 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -590,6 +590,8 @@ struct ip_vs_conn *ip_vs_conn_out_get(const struct ip_vs_conn_param *p)
 				    ip_vs_addr_equal(p->af, p->vaddr,
 						     &cp->caddr) &&
 				    ip_vs_addr_equal(p->af, p->caddr, saddr) &&
+				    (!p->vport ^
+				     (!(cp->flags & IP_VS_CONN_F_NO_CPORT))) &&
 				    p->protocol == cp->protocol) {
 					if (__ip_vs_conn_get(cp))
 						goto out;

