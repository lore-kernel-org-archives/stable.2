Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668448;
	b=Y4zdwBUIOep8prud7qVu2VrBiuKUZDcHtfsTjg+e3T5SxSlpJoHTUqyqSYDtVspSbk5l
	 1X6jhj+lBDQHkg8/lp8llLa3eG22Fvw/5KPLGyqogdgHxYP2dYdc6ITJ4PwcoKUys1JxV
	 EQlsrxgt9iSzN5sPz6jUAatm22rCooGJwU9G3RoWTeztCSROnAPlvkPXyd1c8sC4UcDIJ
	 bCDO60CHPjwYgfG9nAOrv3nM2zSjqW/MrLoMDIrpB5eK6dg0qkRTZquD8yzBNMtvqODJK
	 cIyg18dMd/9RqjLN2ZSyutnMQCr7IjZ+VwbHSWJhn/ACUmMUVRcqqa/+/eJUyNSvqgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668448;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Well-Made-Bottle:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Analysis:
	 X-CM-Envelope:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EZEh97wNmvTnwcY0oY+17JQnsQns6cEF7UyF1olOUro=;
	b=e2VUYv+H7RdmH5cfutsHo0Kq4ojGro7h2S4z+PGl0Xd34kmtJjZtCdUBDl6EdqIuRheq
	 cTuhkTil34rEOrACgNcFKCkjrsxTBE/1Mdu0k7R1FG7ihkrZTbQCrYO8AOdIshkpeJzsm
	 0mXN7o6l45SybhsIR29K75XD0n3jRQ+0R7PsskSzgA1Jl4Wde76ZMhV3xiCQmQrO+W1To
	 9G1PambmoewwO2Cf3mzD6FHTtka2x4JmDWfVAr+i+8072MIgB/OzuchKG6jqmSUBir3P6
	 u3FkZ6gKZfqhesBI1bjPlwD7U7rCU/dTQE5RGsHbaC5rk4MEeUT0LiLSsOpAT88M1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=TwHgS0qh;
	arc=none smtp.remote-ip=23.83.208.70
Received: from glass.apple.relay.mailchannels.net (glass.apple.relay.mailchannels.net [23.83.208.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6410C606A689
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6410C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=TwHgS0qh
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 02F978C2968
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:22 +0000 (UTC)
Received: from fir4.relay.mail.hostinger.com (100-103-61-80.trex-nlb.outbound.svc.cluster.local [100.103.61.80])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 4AA4A8C29DC
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:17 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Well-Made-Bottle: 4e7c9b8577f2e976_1798668441882_3498294436
X-MC-Loop-Signature: 1798668441882:2136765106
X-MC-Ingress-Time: 1798668441881
Received: from fir4.relay.mail.hostinger.com (fir4.relay.mail.hostinger.com
 [148.222.54.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.103.61.80 (trex/8.0.2);
	Wed, 30 Dec 2026 22:07:21 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50Ijoic3RhYmxlQHZnZXIua2VybmVsLm9yZyIsInRlbmF
	udCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eUBpb2FyeC5jb2
	0ifQ==
X-Hostinger-Mail-Id: 5e26f38d049d11f29971bc2411963110
Received: from smtp.hostinger.com (136.159.30.183)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 5e26f38d049d11f29971bc2411963110 for <stable@vger.kernel.org>;
  Wed, 30 Dec 2026 22:07:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798668433;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EZEh97wNmvTnwcY0oY+17JQnsQns6cEF7UyF1olOUro=;
	b=TwHgS0qh5a28N2uGDl9VxKVS3PCt3mCjHl1Zuevsso/8bs5tl90uRHFoMoo9m80EQBNjCu
	W8bJw1jTZ/PgH4DUxUjjw0Hr3T0ChdzwmSMJqCHnulNKNkCORCaDCJrfKHD/U6bPwId7b9
	pcweXilBHfYt61MpyjaE30NPtNdB562zqBgZlrqa4RfZmLw9gQQC9Og8MnclPfb32i/4/c
	Q9YWIBOH0sQEMm782TypjbPeHhddXcpnEh37HvCnrNzH/dEzNuyYvi0rZbaOaI30wTxZE1
	8Qf+YbsQfBVE49BOs6v1z+uTT4mUNActus3toQ97SO92iDPk+j3EkLWshIrhSA==
X-AuthUser: security@ioarx.com
X-CM-Analysis: v=2.4 cv=UdEDS7SN c=1 sm=1 tr=0 ts=6b358091 a=E0bnLSsyYiZzMZiXWNkdgA==:117 a=E0bnLSsyYiZzMZiXWNkdgA==:17 a=pUM-KoujPXoA:10 a=3HDBlxybAAAA:8 a=YyWad-C4AAAA:8 a=2nUGIkLQ6qdObFAXxjoA:9 a=ZXulRonScM0A:10 a=laEoCiVfU_Unz3mSdgXN:22 a=axF2gdSAH91XkHQ5xmYM:22
X-CM-Envelope: MS4xfFGPUDh7tNoyDhbCe4uvgoKutBOX4/2cLfUjcH6H4ia8vwg3CpNO8Tk5T4i2OSmqlPFJNRxjcOOQRPx6k4oYC7qyJ6vVaZmjS/8JyGThYmfThhpsA+Ol dlrJ7EAWXBtvi6gI6Q2hbTTGHEk6l9rnVhG9su7Iq0tD16hkcd9ZiIsDJxFnIB1ZQQsRQeP38TgRUH2gDIsrhaW1lfmXq2l+ZJSaQsMdKkaaAotO4w3ZB946 d0k32lkDcoXmd+R6OoI/deS3d0A/lYWdaF4UWNY1DOCpshb2j4gYNuOm92/R1COxgqInKX5dE6p0XmPlVTkVkQeAxvneFCjMqg8FLU0QQP4OPtdaKsC054kO Phu1Kg/tDe6E2ncoCZnOJmeGIUl18XKja0W4NKWL0k6675WPlMbBkd4y7RbDAXFU1zFii+gy
Received: from Ruzbahani.ucalgary.ca ([136.159.30.183])
	by smtp.hostinger.com with ESMTPSA
	id kCChMIWANWugDToA1MgVLw:T5
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 22:07:11 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Weiming Shi <bestswngs@gmail.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH 6.18.y 4/5] netfilter: nf_tables: remove leftover set_update_list
Date: Wed, 30 Dec 2026 17:06:06 -0500
Message-ID: <20261230220608.3513-5-security@ioarx.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230220608.3513-1-security@ioarx.com>
References: <2026123035-synopses-famine-8586@gregkh>
 <20261230220608.3513-1-security@ioarx.com>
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

From: Pablo Neira Ayuso <pablo@netfilter.org>

commit fc04229727d8fffbf02e0635de38413fe0102d02 upstream.

This list has been moved to per-netns, remove onstack list which is not
used anymore.

Fixes: b343ededb3f9 ("netfilter: nf_tables: move set_update_list to nftables per-netns")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Ali Mohammadi Ruzbahani <security@ioarx.com>
---
 net/netfilter/nf_tables_api.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 27cc93bb0d85..1d71ced73e6b 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -11288,7 +11288,6 @@ static int __nf_tables_abort(struct net *net, enum nfnl_abort_action action)
 {
 	struct nftables_pernet *nft_net = nft_pernet(net);
 	struct nft_trans *trans, *next;
-	LIST_HEAD(set_update_list);
 	struct nft_trans_elem *te;
 	struct nft_ctx ctx = {
 		.net = net,
-- 
2.53.0

