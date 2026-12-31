Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729839;
	b=axRHxWer3SQZxAUg9AAYF/tJUo/DBDze0p811vqphNKunTwl5F/puLsXvax+ZzUb6/6u
	 nkeNlYPKan9jCEkpukryFoy7s7oWhfcnwIv9S3SCQZIQcFN2aI1amCgJqg+09v6zM1l5Q
	 3Wu/UF4+DCv1jZMQGIOLwFSbDA9pFvInLcJx0K3fqfTkm/HUjaGQzR1HXG4hO1dlXvvj9
	 gZlkPE+ZI8RTfPCpw73mu3I2CeCfhvFAuZz5tMUM4NDrMt0xgPoSkgztE4Q7u6tlJi092
	 rcHR1/A+NsyyP7baWJ7xICiPjT9+7TwvZelcyHnwdbTNaLFCKl+MMffXi++j6f81CXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kWRuh3Wsz9Ik6kUUyEZfb2DVbu4emuDmY26mVozw00Y=;
	b=R+9co6XgaGvYNxG/u7Wm92IVXptm6a5dgRYX134Lf/bDQDAPUXZEk3cJ9ZSp7ObzF10w
	 RFGlJkvHcYT0lMBnJCO4TUkOv9y4tgLoK4OnHIaSSIBGp7moyWXyQ+tU+N63eZRpAoHjF
	 VfwIcZ3RsM8UNWWdBW8FRtZT+fMgOz8OvZrKc/jSdBeUJ6Aqpx625cuAHJ1hR9KomXgCX
	 MjG7v0X+/vrda0MEDNKsM1tnY6PmdfUM3f1LS1hDDCRBkKJadNHLYjn0S7GefDf6PHvHm
	 PJ5iNSjyK4PNXBszf+gWAObSkq29OMSMSeTYjTR8UaNliMXSsN3gFJBejXk7Qu1dVjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXlZTqzR;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7ED606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A7ED606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXlZTqzR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so10351765e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729837; x=1799334637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWRuh3Wsz9Ik6kUUyEZfb2DVbu4emuDmY26mVozw00Y=;
        b=vXlZTqzRoP3mhFx5vxqeGwZZj6n8pc+TW1N38+LHZXPsVRVx/7eLef+FwxqBaG1kQw
         nu+DQgyA0ireBhqVkHyK4ZAGVTQK7MiY645Mp3GmZM9yv1N8BV7trqumEuMXmiXVdOaA
         ay5Lk490GWHZsgnkIR95PGTDP2/Ua9BIm/GqatMd7yHFrSFRVT8b6an4msXacuKIPx7G
         4J/IVjR7NxEzIF4BzxN/N4CdK5eoRQA3JF8hj4Le1XP+zR0iiPu8ASFLONuPiisxh8Y7
         xxkuu/mPjx4VnpKCgZt83fZhbVh9OwX41Od5Y2umfA1zYePwnCkJImQMqC1qC4MZscP5
         03jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729837; x=1799334637;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kWRuh3Wsz9Ik6kUUyEZfb2DVbu4emuDmY26mVozw00Y=;
        b=OsJydaHOaLYu4KeZMpO2lx2hHDQH/v4+Zhshmvdu/gpFk/hsvqcX65MSttrP+IvsCi
         f5mZve3Rh5Pkdx+p5Ybw8IMjDAQCwH+8hwr4tBDnUndTk72wnm3GGOQ6ab7QxD8+SCVn
         PM9XKMpgTSHHeX31N0RkgOZvL22lN0H1bOHOxG7VXGkHTgosDG2kGNpsYAsIVFcQ5O1c
         kpahaDNokTNkZaq/3XijvD/QPHZpFsyAIG/YJ3n0O66OVFyyLrjZHUKuffmYTnihtqOL
         yFtLFtinrWJ4yDgTkiC+qXKEw/VEroO5UHN1pTP/chgD4Qfnxdv8GbVyAoilwLfPkdCU
         EV5g==
X-Gm-Message-State: AB4q+uE0eKg6EpojvUSGID657powb+u4NXzu9pWjHhnW/BqLYVH5Fe8N
	RlwJDZ8DT2kyQZ/vAjJ1D9y07gtSinNdBwKHDQ/BsA4N18Xbzo7/QZyn
X-Gm-Gg: AZFdTZdQ8LHO4hOnYj9Lfq90q6JKuL0HxZWOFtRs8rU9Ewkr5xJAK8VtZTgtl5PS4bM
	hUln2Pvt9hscibQkYjuFFOmAEuAPq2rvvSW3h79fBHhBYRhk0ojn/Z8QJZz8wH0DpRJqfSwODO2
	OAauue0HJ5DKM/puTF0Ri+kSG9YSUFDn97CaJZOK7vWrgTQJM0GN+jMBLkl/b/jAXsrjaq7KPX0
	+VpU6PV9ds39O2M06PT4G8Cv6bYuh6j/2t6W/ja/kkinu+TZY/GHIY0IC73X7r0657GFqP2sJsg
	iIG0Lx2SLnRgzSNSx8YxorM/OEgzg/hzhkYds7e2bCqiI96yzcKaLEnTpRRNCELbmzyVSMkqR+Q
	44r3h4S4jcftg3Lavz6vSDb86SgMuu9fcTHqO8W16pFdHxNLJOBjfmizSBa+hA42TrGfRyUCcR8
	fIowoJJZVSExjOva5qmBr0I+/4Xnr31y3krL5WeRvnL9LUUKubQJY2XlKNO12uMxeEpGnEhgpm0
	sBXjkIKUzI3chLGQhlF5v2E/T0E/3rx3+33XYlS/17eNIMtpHdI+Gx5Lm+AuqnNMYYjqPu6SVkw
	cisEUWrZ34KGBR8H3qoWm4fVcpqfmCzlI26JAwOVtVFtL4ld
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr456981365e9.26.1798729837234;
        Thu, 31 Dec 2026 07:10:37 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm931675765e9.14.2026.12.31.07.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:10:36 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: stable@vger.kernel.org,
	Phil Sutter <phil@nwl.cc>,
	"David S. Miller" <davem@davemloft.net>,
	=?UTF-8?q?YOSHIFUJI=20Hideaki=20/=20=E5=90=89=E8=97=A4=E8=8B=B1=E6=98=8E?= <yoshfuji@linux-ipv6.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nfnetlink: fix stack overflow with long link-layer addresses
Date: Thu, 31 Dec 2026 18:09:04 +0300
Message-ID: <20261231151023.383639-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hw_addr in struct nfqnl_msg_packet_hw and struct nfulnl_msg_packet_hw is
8 bytes long, but dev_parse_header() has no notion of the buffer size.
fwnet_header_parse() copies FWNET_ALEN (16) bytes, so queueing or logging
a packet received on a firewire interface writes 8 bytes past the
on-stack structure.

Parse into a MAX_ADDR_LEN buffer and only report addresses that fit into
the uapi structure.

Found with Sashiko. I have no firewire hardware, so
this was tested in QEMU with a veth changed to return a 16 byte address
from its header parser: KASAN reports stack-out-of-bounds writes for the
nftables log statement before, and nothing with this patch. The change in
nfnetlink_queue is the same, but only compile tested.

Fixes: 6752c8db8e0c ("firewire net, ipv4 arp: Extend hardware address and remove driver-level packet inspection.")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: KASAN, log a packet to nfnetlink_log from a device whose header parser returns 16 bytes.

 net/netfilter/nfnetlink_log.c   | 8 +++++---
 net/netfilter/nfnetlink_queue.c | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nfnetlink_log.c b/net/netfilter/nfnetlink_log.c
index d923f2cb1398..d38a55746ab4 100644
--- a/net/netfilter/nfnetlink_log.c
+++ b/net/netfilter/nfnetlink_log.c
@@ -590,12 +590,14 @@ __build_packet_message(struct nfnl_log_net *log,
 	if (indev && skb->dev &&
 	    skb_mac_header_was_set(skb) &&
 	    skb_mac_header_len(skb) != 0) {
+		unsigned char haddr[MAX_ADDR_LEN];
 		struct nfulnl_msg_packet_hw phw;
 		int len;
 
-		memset(&phw, 0, sizeof(phw));
-		len = dev_parse_header(skb, phw.hw_addr);
-		if (len > 0) {
+		len = dev_parse_header(skb, haddr);
+		if (len > 0 && len <= sizeof(phw.hw_addr)) {
+			memset(&phw, 0, sizeof(phw));
+			memcpy(phw.hw_addr, haddr, len);
 			phw.hw_addrlen = htons(len);
 			if (nla_put(inst->skb, NFULA_HWADDR, sizeof(phw), &phw))
 				goto nla_put_failure;
diff --git a/net/netfilter/nfnetlink_queue.c b/net/netfilter/nfnetlink_queue.c
index 331c36cb2dbc..2f6610ec1a49 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -920,12 +920,14 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 	if (indev && entskb->dev &&
 	    skb_mac_header_was_set(entskb) &&
 	    skb_mac_header_len(entskb) != 0) {
+		unsigned char haddr[MAX_ADDR_LEN];
 		struct nfqnl_msg_packet_hw phw;
 		int len;
 
-		memset(&phw, 0, sizeof(phw));
-		len = dev_parse_header(entskb, phw.hw_addr);
-		if (len) {
+		len = dev_parse_header(entskb, haddr);
+		if (len > 0 && len <= sizeof(phw.hw_addr)) {
+			memset(&phw, 0, sizeof(phw));
+			memcpy(phw.hw_addr, haddr, len);
 			phw.hw_addrlen = htons(len);
 			if (nla_put(skb, NFQA_HWADDR, sizeof(phw), &phw))
 				goto nla_put_failure;
-- 
2.43.0

