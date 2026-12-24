Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095192;
	b=28I4EnpIqxwWefboTb+SbghGPuGeXeV/GNxOmPk8gKaR4skaZdyRV8nqxrndte0d9QX9
	 HaPsh1dvl9jCDMAoGQOfn7P/ig7VLxYrN2d60bUqWPIUBH3zayzNaWwdxRN2+YeTZywYa
	 HY0WdiGcJnLaj88HjVEzx0gV5av9jHMI3fOfh/kpIXsvonjgaP8ghGlabSE9EmMjgSAiE
	 lpPRvWBZRUZMiCnxCzKZ2nwGhNniHSj4PgtUvdwIs/r5WJhDpaWYMzsSNWYjW8SDHwplo
	 EY0AZYea9i2T879jgcw74IsghOshyKDbrOrYWMWneDRwKMmQ9PwJ48aStbB0D5KowIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
	b=11L8CMjKGbknGhq1W+9hYeZaHweqHenOP88ld6dEOQPi0Fjym+5ymU4bw3UMR/Xa8AdK
	 d/gHjgLH4wKgqSTdsbJjgDkYsWHS/oz/mZ0pKMVh29jf2pgQrxBASh+PDMUB/5IJTUHoB
	 Kf1vElrdMqkFVzHfaTQQR3OC66AvhhHLw7yBaV1TQLojTkGqbYLjYWL5zRo4YI1e2yg6K
	 QhrI+GsCyp7846Yd/lYYufUKmCRFxZKqNfcTMu2RYWMtBDl5pQTYcr/TvYx8lg7sM3oSp
	 g9jX9eSqv8Slx7hHDA1Euyt0gB6Y39oCKomgTGxlroMHguiYaz20Aqp9OWbMSCZssvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX449In9;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFD8606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX449In9
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f04b691931so793019e0c.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095191; x=1798699991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
        b=PX449In9UQtkZ/qe43jvmovtSbIL/73/I4h4MtMQ9yTq6aO+45f3w959CpN4KtNnhn
         itUc8/kPKqU6izNq+uMc97vGJZs72QF5WxN7l/JcVkaz0YwqfsJ54BKjFzaTLNyl3BW6
         wbPlDObAqvmqTCMnbY1RLbbMsV1UCiy3c8ufBwPehOlm1lAApnGe+6nteLul0/JyqjUE
         jwdv7U/xcruHBWLG7vCWu3kBBsv7309eKyFh98MuQXNrD7H0QZrVAv4jz6cBCf27/2Nu
         IP2b9OQDjQc2wr1WGWCQgZyb/2CClnYe7L7NKngGtO7F+3FbZqt5/2y+yoQR0YFPWxIG
         Mh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095191; x=1798699991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
        b=0ULB6gpQodzd+K05m+oZ4s+mYRgYzt2JPHgsvBnnKMKeU1Y3oqtfngPpZxqkin9Gfc
         P2B4I0vqVkWsYThMPrWM6lAQse3FZKzO6c/YVNwc8bIyn99qoyLqSESELov/N2xlanDJ
         DcWUaRw+O6AEEOb4nduqsFZVSZ6kpohptoF0SR1b+T9taUVGKtnfbF1crRXgyHySAuld
         wsbYF5V3FhRp7wSh2yQwJKKi2AXr1expHXQ1kH6Rg73chFyzeoAntylb8lIio3x//hmy
         waiFqzVu5sI1u5zpBXhfHKO3D8PkFX/gU3uwem0FF96g+3/XJWtReHQypi20FsR/G2a/
         B9cQ==
X-Forwarded-Encrypted: i=1; AL+hErG0Vi9QkulAJSuMgCI/7v/bzZoAzY2RA8HyQ+/TAkW5k66OtuwY3Y+EvTu2uXb4mYD9mF4WhXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN2GdvPRI8t7XNxdENQ2vLv4J9r+mQB/MEUw2CHuS9Vi3qDmq/
	vbNNqnSazEh7i+1IQtL1F3niyZtIXz74zsRzurocxyxRCvKp26zari8S
X-Gm-Gg: AZFdTZewHerQurFl/3dmg6wxzQzREf6+vk8MbhMFlpWsHtMgti/hq5sYAyphCKu7IMn
	NniW1wxXrOBJRcXV9BYJKhuwkYk6lDpW3Z+nif4P+zM/KXPotAeJglLqDtAqAk5jwoqPIun8YP6
	m5idmnr7gpdMhWubtyW3DzsBoYzVhT+XEa2Oh+C4wHpiRPdhX5RdcgOWyWslTC07Kxoskymu0zS
	Wn7UP21tho7bBj7jPpQyxwYgvimyet+SyeK1ej/wSt05QEi/KGE1qje6066wAU6A4RrybCA5RfY
	y/jLnxUdpoB4eqRvAHMiwDsYAOLnKBXi2PLkeOh/H7mbRsFyK9sLkD/EH9nAVFs+pap2xNJp4Uu
	sXBYGwi2TLwmD+O+MflWhUmCpFDaQ1RYX/hqaNiCUuCqEkl1CkmMk8z5wRn1JYjVXwwq9Dew23S
	goGmn3YXlNg6LMrBk/8uuje0RXmlG7azRaMeGU8vNZgRfii2ME+DObx/IfR2cysPhmO19AEP+OK
	1GKVTa/GK0Hw9IcjN9pzn+RQMBSI5UOsMZbywzdWg71SfOROkidBE33zOuOAwleQSkIBd/wIAcC
	9+kZIoHr6cngUQXcWNFehmd6hiN/jn6Avlbw/3nIMmlUBF+rBafoPKRHsSR0j+OQnMutLbCI7P3
	tRLAkDg==
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr2852618137.6.1798095190990;
        Wed, 23 Dec 2026 22:53:10 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:10 -0800 (PST)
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
Subject: [PATCH net v9 1/4] net: openvswitch: read the datapath features once when sending an upcall
Date: Thu, 24 Dec 2026 01:52:43 -0500
Message-ID: <20261224065246.3615325-2-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224065246.3615325-1-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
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
pad_packet() may extend a nonlinear skb. SKB_LINEAR_ASSERT() then
triggers BUG_ON(skb_is_nonlinear(skb)).

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..0454311377fb 100644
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
 
@@ -494,11 +495,18 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	/* Keep the hlen decision and padding test on the same feature value.
+	 * hlen is the number of bytes skb_zerocopy() copies into user_skb's
+	 * linear area. If the value changes before padding, pad_packet() can
+	 * extend a nonlinear skb.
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
@@ -598,7 +606,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
-- 
2.56.1

