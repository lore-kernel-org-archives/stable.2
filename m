Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797274;
	b=tQGo1h1TsJz98PSIeme/dOiQHFidx4RjNeONolLSIRDA+fK7HNsm8h1KcpocpOz4DHIa
	 GSIcPBC8Np9v139orA5y5d6Ni1DNbq5KHTFZC6wp9frT94AWhJ80s+XTZejAucyyNfZSx
	 oWP6BjFxte+ff1TENo6AzCecjuAVkiTrwfpfjYi0cZjAS5Bz16DN8pTi/2GJ+GBQCSLeu
	 rRA3QFOAhdDUA5NS02lWoIHM4GFjrMqsBe7xeBHrm3xDoPQLybnCpBZbC3mB3dGAse/CF
	 zAiQ9XUopC2ro7aXbaGr1dPoytM+Ae6afpL930ANOhwm+CVUqO/fXL2bm1MDoom5S4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
	b=IvfSzyze9J5vbOI7zhxKEgMNTE0gh4r1jvT1U7l9++2HQrYRb5QJ1CcSS0k/ZqjFbEDs
	 g1D1QHfU338AsNDnZhQ+cjoXzGRSchSVVEG5spKAkXEG8S0rHv6xovxSLpZmmQLpnKgV0
	 DKRYOfnzaiVV5y9vlvrXM0wUGhxvzHvNUv47mRkHcGg6dvuH+kWYulv0T1JfTGOJ8z1Mr
	 Mjx/zLkC8soDX+XlDAWHpep34HNrul57W2jQuGwqP+BE5KCakV6No0G4F981EunpMYFi5
	 pv86AuxwY5kMDPEwPgx//IV6ibV0ZM/uQ4Mra0JhRhNgrrbbl6zigN537jxE31nijIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StgaQz8l;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA0C606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA0C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StgaQz8l
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f35d48c374so142402e0c.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 01:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797273; x=1799402073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
        b=StgaQz8lGJmqxkN0Vht/L3iL5Gk4lzdXW4LUri9tQuVdLpjivtlKgvEawMS8tKpVmm
         hN3UuvURyn7grx7VEzjg/nMf6akCmc085HOZWTtMnYSQyCvo8M2uj96nxIv6ZjyFFUyd
         w3QLdeRNr1rtYu61FcayKRIG2hTO4pikTDc0JC7QvLopX7uYiwVunBzPCBIhRqpfRadO
         wXWn4QIfffAv/O4hfOiykYFOC3WBA7NEcuglKedwzVxK6VRn6FXFCUpIP113IYuPr1qE
         qIUXkWYkLKqax+gknj0mlFEStzwXSRXS/5ucAsuFb44/Nxs42/Hi0OavOmLeeB+IcNTk
         qxzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797273; x=1799402073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
        b=0qf0oElU7s3HVo1HZZwsqGt2D3jxAcYww4xuyD7QasHUZDmlfo6fAKRhYjHVL3Mbdf
         /F2SL7wIsQFrFzAKtV0kyHFIweAxt6PF6j92m/81LMqFR5tN5sPIZHXMomWkuE4GpsrT
         6cEBAS/IkjNEfZmvEJ6+zd5+GNFLaFo+omBrveDy2450N8A+O2PP38BC1shw9umxLDS0
         ib6BVPYTDzJ669LKBosixlj1co/H94EGx6vR8/5jQguisRaVE7q76T3uWfsRe7nVxYMZ
         UiMhR/Higd0ElHua/RsTCsNlFM98VZId1LYC8/t2xJxl5n0239yXg7CQWJLFdDMx5fhx
         XCGQ==
X-Forwarded-Encrypted: i=1; AL+hErFbFHpgPdH6wxxppo475c+aAVp30SgAiixxw0PJZ4GajFy79zyT0jOcqBgPi+LX71rK9UpIYvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkCLQLX+k/dbPf6usDC1pj8yeVDCqlo26jlS8hmfbxZIsb4qBO
	CZjfCwYc+wCql1sPkPmsrV3B18NsTdYieosuebD+VHYefpixfBlHksSn
X-Gm-Gg: AZFdTZcEuHnk7V0AeBwl7ROzM0n6gpebuql201RVfyT6gmkZmjeQaeOzP1hZhErhLl6
	zStnG+PiO6a77JqNFoOKG3lIxO2G8jB7uuQRsuVaGbd+xn2HAanp0erVAa6CixtDSCSAiJ37qsG
	PfxGOulq9Z2cSX2c4wF73B4XQaht+982UWLQVDU3m4X3sxkBiolFaOJoBJBHEZuv24s44fh5c0u
	delPbfI9F/QLCqlhiC3tYpt+ximeDGpKeL1yCl49VfDkFjuD6cZlujGTpyMoJ1vQgZfFYs3yf8T
	N1MOAUzuL7Tuu0JgNnfJHT2y7igiMF1J7rwVvMsV9ap6709ylU6iSsM8W+xHAevNM9PJ8MQVVFN
	+IOvB/+46nr8vUYSyL4ttMpmI2KJr+11Qtg/tWRLxrMPRot/I3Xsf25nNPiuzyAOW/C3B/+cFTw
	Gd6b6AJKOetM3qsIDJf+onWv8kU5RZ3JT0wmsGihQLq6n9qQIREIxcPci7GPydc12n/soyKZSD6
	k64zrkMuN2PjfEv3hjSOXliFlY28W8FZBo+fsBFU0aNJzIsfYcVMX9FIBmqPntf08Uyb/C9cHu0
	wMwNkqHGQwqjI3GHpM7Q3Pplc2P7dkANPe2FUFtIyrL95p6izlhgc/VvOeTm/ogEYoru02L1Ehw
	73E03lg==
X-Received: by 2002:a05:6122:7cb:b0:5f3:5d56:8c4 with SMTP id 71dfb90a1353d-5f35d560955mr382547e0c.10.1798797272779;
        Fri, 01 Jan 2027 01:54:32 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:32 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v10 1/3] net: openvswitch: read the datapath features once when sending an upcall
Date: Fri,  1 Jan 2027 04:53:43 -0500
Message-ID: <6781c97a7c28e17e2bda63ad670cd6de4816c1b2.1798727565.git.houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798727565.git.houminxi@gmail.com>
References: <cover.1798727565.git.houminxi@gmail.com>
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

queue_userspace_packet() uses OVS_DP_F_UNALIGNED to choose hlen, the
number of bytes skb_zerocopy() copies into user_skb's linear area.
pad_packet() uses the same feature value to decide whether padding is
required. A concurrent OVS_DP_CMD_SET or old-version OVS_DP_CMD_NEW
reset can clear OVS_DP_F_UNALIGNED between separate reads, so
pad_packet() can extend a nonlinear skb. SKB_LINEAR_ASSERT() then
triggers BUG_ON(skb_is_nonlinear(skb)).

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..bed2ec57c20b 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -439,9 +439,9 @@ static size_t upcall_msg_size(const struct dp_upcall_info *upcall_info,
 	return size;
 }
 
-static void pad_packet(struct datapath *dp, struct sk_buff *skb)
+static void pad_packet(struct sk_buff *skb, u32 features)
 {
-	if (!(dp->user_features & OVS_DP_F_UNALIGNED)) {
+	if (!(features & OVS_DP_F_UNALIGNED)) {
 		size_t plen = NLA_ALIGN(skb->len) - skb->len;
 
 		if (plen > 0)
@@ -461,6 +461,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	size_t msg_size;
 	size_t skb_len;
 	unsigned int hlen;
+	u32 features;
 	int err, dp_ifindex;
 	u64 hash;
 
@@ -494,11 +495,13 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	features = READ_ONCE(dp->user_features);
+
 	/* Older versions of OVS user space enforce alignment of the last
 	 * Netlink attribute to NLA_ALIGNTO which would require extensive
 	 * padding logic. Only perform zerocopy if padding is not required.
 	 */
-	if (dp->user_features & OVS_DP_F_UNALIGNED)
+	if (features & OVS_DP_F_UNALIGNED)
 		hlen = min(skb_zerocopy_headlen(skb), cutlen);
 	else
 		hlen = skb_len;
@@ -598,7 +601,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
