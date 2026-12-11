Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012067;
	b=IeT6viRAKthwCckMoBMoRXdhi12gGo/3cpP9TNv9x3yD8kEi09tn+yj1kXmaRK936ymD
	 x2FQCFoVAIhuWr4pX4Q7R9n59jaAhGT/XnhUPupvisczGBlwHS5QdjWjyNv0KEWA0i2wL
	 asJKdORygHWvwq8cgFhw8AxMnwAhw5W4M6FwJN6WFhyPtdmsXVcNDQojwgaHdeMDwMCjA
	 pz+YuQZYWh9cAhMyfMeGPbcU3uvV20zkQpQ8HGpVgT77WKRzb6vXI3dw5TL0gJtuqZ0Iz
	 jgNvbyDWrs1BwhSgRQCDbgA5Qlt8fM2Ej5lVUUFBt2IXDvsY+B96ZdRhYmwwfagyL9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012067;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=V2ZSOxyx9EDY35zultLsrohTTdnXmP8FXHoNeM7qyjM=;
	b=jvqmITV0rvwaJOFWdegXEDXJ6oCPjUBLembiV+bm2O7hnCjnxiAJYIYLSI0McLxEM5G2
	 fnWIgUpGwZg9pfs94AMHy2mWUqvuWvQczfDGyc4bqyDYx7LIY0Iy3YUTyo1zIZRIxwvM7
	 ead1JKYm/DfQG6cG8/1K5qRZYk5up+6d8v+f48CGN4OvgJiyJPifpy4lI7DgcKPTDWXGm
	 NUzhr9njwinLcg7fM2AQ/JSV4FUeWc7Mt3eGX3hjrMJrr+ECr4rd+EvJh3g8xyttW0827
	 IJKmd3EuA5257D0e6MvcTjwiMXUbcZqUZ/RmRHOUL9pvrHarzBtSXIapezfpXfF4WkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMwJnvYH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0FE606A32D;
	Fri, 11 Dec 2026 18:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMwJnvYH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797012066;
	b=uLoC2rVZ+PUk6JToIB01+AbujqZC9TMpL+iTpHk/HAtHFi2Gt/yR6SwHRAPB6866xtm7
	 TIaN8pXJk9V+VGkF03E0WdaTpnlTVL2yX33jDxfC8d+reszHJaPXc1Hrk6Pi4Ev3TpO/x
	 /FNvlWY11M2DeuUR/E4QjOzdImrVxzWUm0P3Ifh5fZBCR9Z/eU3iEkcyrMQuPCBvV5pNe
	 oepvP9Mgjr35lmVSe7tekmD0rCCNBRFJp2ymOQRwdmCuu8klKXkqwRSX4w3WpYrsdUMm+
	 piMY6IFiATE4W5cQgJaMTcJH311XBK12dKX3ZPwmp4VPdlyk7X5CRx6vsIiqFK23Glg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797012066;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V2ZSOxyx9EDY35zultLsrohTTdnXmP8FXHoNeM7qyjM=;
	b=B+8Ksdlbll+XF0EXAwv9150Uf9dl9Faj/ru4EZWc3oIZNPKYBYqAazE9qnKC1q7MrggN
	 YWmS/7MytmFxDqJxCBv9IUu1KystGuzaOlBZPzelPZOEAkhc5OmZEtK71fBNG8PnMdK/g
	 ktCU7VIa9IhSHLDB/FMagCZr1Z3rschtvBnOsiflp/19ZCz3UX9E1QaRREMNtrcdkzkVZ
	 wUwfiFvM5yWnLod/haqWCvUeL9s0RGdBdJpF0xxcM1Vr6Hq+U5JVOxlr2Esgpxih3NEZs
	 mD0PMZIiqV4Ewe9OlbNbtljbDTdlSXP3gZBE2eaH7MFRGht2UdnHDQFsDFfyUCQfv+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FEBF1F01562;
	Fri, 11 Dec 2026 18:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012066;
	bh=V2ZSOxyx9EDY35zultLsrohTTdnXmP8FXHoNeM7qyjM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bMwJnvYH2yB+jSshqrye9Iy1lc6lppaVAXBZAqz1PfQ91OUYUAT2CjbJ84pCdQ9OW
	 8gzH9H9Szis8HroaYqGWwKqf2nWlF7ZoWG1rYN33C3k4rDeouUEGxrurNGAg+Xrd/P
	 bHllYvDRqufegZ1uTvTsWtTgLumwpBt/txLxueNxIClbrMqAYJ0ztMum0AOnk19DC2
	 zjX+VHAf+FaHLcUtyQSjxduW33c26sa/z2dh/syOnz3FUZ8Z5dRHHyywXVvuX95QDF
	 qf0lsmcuRAhXXFs8EmLgyjr8ERaqFsoslj/KT5xrQOs8M4MEL+RKxIUk9SR8w2E2/e
	 asZotKOzBQ++Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3A5352989;
	Fri, 11 Dec 2026 18:01:05 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 17:58:15 +0000
Subject: [PATCH 6.1.y] netlink: reset skb headers before unicast and
 multicast filtering
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-netlink-filter-61-v1-1-fa758a05c754@certik.com>
X-B4-Tracking: v=1; b=H4sIALY5HGsC/2WNzQ7CIBCEX6XZs1uFkKb6KqYHfrZ2lYABNJqm7
 y7o0eN8mflmhUyJKcOpWyHRkzPHUIPYdWAXHS6E7GoGeZCDkEJgoOI53HBmXyjhINAcR6ftqKR
 RCurunmjm19d5hqEX/RumH84PcyVbmq8Vjc6EJulgl4YyBVdi9Nj4/u8Htu0DDqrHYa4AAAA=
X-Change-ID: 20261211-netlink-filter-61-b98dac842b44
To: stable@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>, Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011894; l=2877;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=1D8WExLMLiMETFDhyiGTQCBHqmgR9Fo3p4awIpmCg6g=;
 b=Cm9bAEwcCrhxFZfusXjqgxly0QhLQqiMUn43aPb5yZ6C+X3u7yVcJXLVeZDpkLNCMMDCsIHUK
 oBuG8vDPoAPDAWZJoQ222H73Pe22yQXxs/Wm/tCiM6PMEKdTsRrPXzR
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Kyle Zeng <kylebot@openai.com>

commit 8bf659bd54e1f00e34cf5244b1d289c506fa47c0 upstream.

Socket filters can use SKF_NET_OFF and SKF_LL_OFF to read relative to
an skb's network and MAC headers. Netlink producers may reserve
headroom without resetting those headers, allowing a receiving socket's
filter to read data before the initialized message.

For example, IWPM HELLO replies are allocated with dev_alloc_skb(),
which reserves NET_SKB_PAD bytes. An unprivileged NETLINK_RDMA user can
attach a classic socket filter and disclose this headroom through the
length of the delivered reply. The resets in netlink_dump() do not help
because IWPM sends a separately allocated skb through netlink_unicast().

Reset both headers before running the receiver's filter in unicast and
broadcast delivery, as is already done for dump skbs. This also covers
other netlink producers that reserve headroom without changing their
allocation or message-building code.

Fixes: b1153f29ee07 ("netlink: make socket filters work on netlink")
Assisted-by: LLM
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Link: https://patch.msgid.link/20261006224232.50724-1-kylebot@openai.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ adapted to 6.1.y: retain the older filter context ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Only the surrounding context differs in 6.1.y; the added lines are
upstream's.

Tested on v6.1.194: x86_64 W=1 build of net/netlink/af_netlink.o, base
vs patched, no diagnostics. Under QEMU/KVM a classic socket filter that
loads SKF_NET_OFF and SKF_LL_OFF blocks user netlink unicast and
multicast delivery on the base kernel and lets both through on the
patched one. The uevent filtering kselftest passes on both.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/netlink/af_netlink.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
index 578997a3bc3f..1afa58e06f2c 100644
--- a/net/netlink/af_netlink.c
+++ b/net/netlink/af_netlink.c
@@ -1343,6 +1343,8 @@ int netlink_unicast(struct sock *ssk, struct sk_buff *skb,
 	if (netlink_is_kernel(sk))
 		return netlink_unicast_kernel(sk, skb, ssk);
 
+	skb_reset_network_header(skb);
+	skb_reset_mac_header(skb);
 	if (sk_filter(sk, skb)) {
 		err = skb->len;
 		kfree_skb(skb);
@@ -1468,6 +1470,8 @@ static void do_one_broadcast(struct sock *sk,
 			p->delivery_failure = 1;
 		goto out;
 	}
+	skb_reset_network_header(p->skb2);
+	skb_reset_mac_header(p->skb2);
 	if (sk_filter(sk, p->skb2)) {
 		kfree_skb(p->skb2);
 		p->skb2 = NULL;

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-netlink-filter-61-b98dac842b44

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


