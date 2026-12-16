Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417692;
	b=JS22VPqV87xX2qASvjWOfsx3HNqFe3BlV2rJRlVEfoikcoR8pb/BKO4IbpAkmG3LEjX0
	 gKdr1m7qNSanjIdz4Kbw40En+Tfh1Tz3nkFahb+MGzf2t66XGrOS4V82oxlKigQksccd8
	 fs0cB2Px+obnnvJfP3wI3qGUQua/RwdDRIYTByqDktQPntT21Wt9fwsoccLl54fi4W0Q3
	 2x6wEdxYPZXfIu3vEd2GJvTwU7A3lKFIJRTVPA3UBfUbcn3Vno087nxOE0yDaMlqcNrzj
	 UkJEq4mcHvUFAm7qou0psajaZ/Fv7PG3MYJy/Vb3JQykfNT8ugt0oTUDclWc0oskfYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
	b=t5Lw3HNbO8BkZK+TPFtj/Hd6quJSt0BXQziNafGKuDm3nfnsI1vjUPYQnyQlicMC2LVz
	 s6N6n2nYTUpXil6vSrPwOqlQ+Am5VMnuzMvM+nscRlHyqC1w5fRDjKKnlCnCpDn9pD+Zl
	 oWEV9UFqSwZqRnmdZv/QpJu+hbf9ZtGiAm5YBG0ReLU12vkp80+yXxP1/E/Jeug+6PvWH
	 WN97s5C7acHm7DqCVayP2sjEJL3vYKR57NJgKeEpgdfu8uvzwQMNM6j7Z1KxPX/YbACnd
	 vvMhO8Bnmw5RX2SWqgUnT0yDS0Yqz6QkcgpwG3IsoEWNFpnxWeUAu2dHTgyZB7SjShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYVTcWzu;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA8C606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA8C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYVTcWzu
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56036ab118dso16918501cf.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417691; x=1798022491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
        b=ZYVTcWzundM79tAjG4jQ8SHhZAllG0nhEPyt2W+F9qcX/fy63I2mgFYuLvIiZOsM67
         aeHN/bCKHQADYRGQ+qCHqH/Bb3RGAf2gcbDq5Dkya44Q+XIb178IAvRXqfIlsBdM8QFc
         PpdRjZfhWQSEYhDeDapIEG1V/R/RRg6/llDSS0lfbKl0W5RPCjn2mgOeieNjXvD3Fa92
         iXvYvLbQ9tU5rgJgab8CRvcJSxPez8Kk2DB/ymfi0lRoyc4wKpHZ0LlnpQVC52xjQLyt
         bCAd8pjYr9zNlPmPT2qLdG7VmaOi/OLIC1fThqb537vm+uNY8gQ8PqupoCi1Z2iQSAfE
         PN3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417691; x=1798022491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
        b=PVbs+Y+I8WGw//mqnnvQC6EW1tR84GH7jquxkY4BIFfx52/VEEilG0w40Gf4N+gdoW
         LgrgwFJzOoFjhfUVy5y51abk5lWdCIqyy+K5+6Jxj1k7rf2GlVt65G+pWxIbFKH2iT+D
         PPhekajkjSgfAawCJrp/0yr+R5nhBZ5+f7lYQOBucZtN662uTKNRHC2qjzCweEbhKAaj
         Q6094lKVVTlXyv6ThQFEoKJd8+UGpMlaJSMT3r6ZTSIjzWZHRNUSx94gEYkzQh0UcMPg
         V/cuDVeldXQrogtOaCeJkSgqpt0oQsL+MlIBmi9p5KzZrwTcGYQSw8wW//V5ONc3Dih8
         V4yA==
X-Forwarded-Encrypted: i=1; AL+hErG3RyGw7emyUdf1jB7QzwKXxgMbo7q7zpL0UkwAfpC2GNChzWCiGuJHL9xPki6t9Saz6+blufM=@vger.kernel.org
X-Gm-Message-State: AB4q+uELdZrO1T+4RL1YVPhUL/4IY00dZryzS75TY7rANESRNaXUHyqb
	5Lr/wRSayiPtUR+sUucxosURyxeZCBEloNkw69rJ1xTLiqeep+raR8+V
X-Gm-Gg: AZFdTZczvnggzj1Rh/k7wTLwwabaflDdw9iafADBW6kyfesSjrExDkKNxbFZwZZBGB3
	iUpz/x+d8YXmlP576eeiJ35DMUdxwRUwnSOjHqcuJypio7NZ7f79rPPUn2bK0y9J9yD8qMArn42
	0iCUCdQJHp9HqOv3558cy0TqXH+q+G2XohE5citaSlptf2NFd+EhQZ55n0m1HuOy+HbTf1pAij+
	6hNMKfCanW3JWJFfUMHxT1pjebt4pu/nLp5eHPpc92I2DBMAPF48jey8LhFMvi6TBCvfkegdS1u
	pKK7ITwWmUfzTmU8ZCdIE7eqrI7YmxKUhx2x+HUeCI0k9qnnrzSi1tsJx65a5RyAxJ4qLeb6pxy
	4N8ry21BC8aNCQBEwUdHq7uTBHD4DZ3YLQMtovebcRgAen2M+NJp4Uu7y/qIAY1YDhkuY7Yi/mS
	/KybakqbX+VpbWMGC/oQraIlG/CJBjyh7z12PAkgnMg3rYJlvmUmNvASf0j5FwWolswS2vpQaCL
	HC47MedGfTf2UwE+PwsPq7H5z6LTARsSsXNJT4gw48EE60nTWetA+6+RRt11xbcgWwdrXajoCY4
	YCiycpYp5BzTNc+/noxmtUPSW64Fvl9McuBQ63eTtDeVdQrmlW4OWNwlAmL5GOzykAsUgZHwf7u
	ziaZeeErOjbqm/CLhI38pyDbNHGo=
X-Received: by 2002:a05:622a:1ba3:b0:55b:ccf5:c04e with SMTP id d75a77b69052e-5603fcff512mr24214231cf.6.1797417691097;
        Wed, 16 Dec 2026 02:41:31 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:41:30 -0800 (PST)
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
Subject: [PATCH net v8 1/3] net: openvswitch: read the datapath features once when sending an upcall
Date: Wed, 16 Dec 2026 05:40:11 -0500
Message-ID: <20261216104013.2701388-2-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216104013.2701388-1-houminxi@gmail.com>
References: <20261216104013.2701388-1-houminxi@gmail.com>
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

queue_userspace_packet() decides from OVS_DP_F_UNALIGNED whether to copy
the packet with skb_zerocopy(), and pad_packet() reads the same field
again after the copy. A concurrent OVS_DP_CMD_SET can clear the bit
between the two reads, so padding a nonlinear skb can trip
SKB_LINEAR_ASSERT. skb_put() asserts that the skb is linear, which can
oops on certain system configurations such as panic_on_oops being set.

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: Clarify why zerocopy and padding use the same features (Aaron Conole).

 net/openvswitch/datapath.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..960d97c71fc3 100644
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
 
@@ -494,11 +495,16 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	/* The zerocopy decision below and pad_packet() must see the same
+	 * features to avoid pad_packet() tripping the SKB_LINEAR_ASSERT.
+	 */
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
@@ -598,7 +604,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
-- 
2.56.1

