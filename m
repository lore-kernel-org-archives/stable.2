Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142571;
	b=XIqaOuMz0AQLBRvgTntWNZZXaifrg0aZoHFJvwGSqrSnETdVeNhcaq0jN9wx7bz8vmqx
	 Ri2JOd13nZ/SIbrNnjzrZ0S7IWaSMXlQPjXtmrbTtl86SMRU87m5cMaa4Qo+s6Eof4EjR
	 NhrCNchlQXM508e4x5UsWN2jqhP9rLvKNW4QoJbW6naBWh8XxNY29/ZIIowXyb1lNKkg/
	 2XgKbiCE4VxQ/Zhg2cXJEH0H1xbkSULUft0zPbTj329PV6+f1KN9jPDmlLT0bfEID4h+L
	 pCT1vCQ0oWFQRk57sZvjAD4fLPkHKT6k1asMP2ZTVu7yv1JLQD2mUcz35bNHCXv87eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
	b=CUyXfUiEHxjvNV/nXbhwhJOUFYQgABk+reBocMHlaXEXod5ibutYXdxv67rGfQSE9Xlr
	 mBp3sHyCQdNjGSzPix7MboETz+9c/j8RKZRi/FZq2jel/oGFoRuxlqmyayGmjMDb+ym9O
	 yaKk3lz8fPTstOVzviL7wexBtlhGnAEBuDA4THsatSvps98m6OVtaSZOLcxtxJiK1iKwk
	 uMGCBhPY8PT9jq2Yh7tMRqQbl2cAM5HzkQjBXew/vUfB0N//pL/Kb44Chfs2FcVo6uFVv
	 vqlZo2fRqXMmDDQkloP9LgAh/E292yxYTw9KnSl7JokmUv7G0oZqLRn5IND7XM0E9wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CxhBGso3;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C657606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C657606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CxhBGso3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso5046574eec.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798142569; x=1798747369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
        b=CxhBGso3+cV1eXGkzDadKU9vvYDs4CRYr1DzmAHA5DhcF0CQrjjYrW42ZA+Wr5wLuO
         dyQPMUWX8mNG5N8EuGu3PA4Z96bfL5o361H1vNkaV1DEfdHXo08TNkB1mO1id+VYqiun
         YoSqdRhb2UEGmQv3a2CSEmqm9mEbPQd/MSJaypVc4ESBFklsX6IMS1qbbJRq2aSgK9Of
         3zY7UWrc1z6dTcehRsqMctGOf1mG7STCDNKbyUT92EmZguIXTTIF760eOcdYvDEd4q+f
         9peEXhDFFZtZNFCjj/9JXvSw1mwg99CH1EMTgfMPtIOjjfp5hWapN1cnhYHtk8uh/4VQ
         4skA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142569; x=1798747369;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
        b=RqMNshCboAGEbHVWKFjOniFTX1TqLMtbs4560Q9+LdHr4JEmi7yCGj92BsEDP6rgzS
         i64DFsBVjRLgtwayTu8+aqz9WZoELzuplHHsU5MVHNNs70NSvXeTK/DGfuMJB7o7Nd2B
         3CLPUqLf0XI0939BGod0C7AM8DLNV4Y1gvauGsY0+nsNM3P0dvgmMkB8jURabj5kaA1w
         pWtmNTAS8gtVFAhVZrONMdyrW46Zu1U9fTi0EVT/b6zQVy3L3U1qJcr1IDkwBx5Zd9Cu
         geaFomyhXCw0iInJ+RT631C2HkGpPxcM5N749X1Ew8nx2LEuT1UURmoSGceoa4EzTDcx
         aJbA==
X-Forwarded-Encrypted: i=1; AL+hErFgqdH8N7TIYxfxuCtmFrny95naY0FPN3T4lwty8VNvvCqKyI/TNd81jKjVeDlOslUE8zuLyTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9lyalmeUagCtrX6Vyk0IXXYOGc3h/MtLu4QN2sH90gCMc/EVb
	nrYCfJBBXPGQ/oeHJsV4IL9PncPAFr3fjlz/cbYCvgag0wWH0EIjRLPXZoIw+8RY7g==
X-Gm-Gg: AZFdTZd0sXTehpTpKcVV0hObBS3ktWBEIU//VzRhxN/87UyJoQuXH8PHJswa9wGjGm1
	77oYDRyiQ7FGfJAfN5SneqKqY/+I82BdkuxRpmByJULxxxGOenlvAjmrvPAbG/qSQ8FoCz0xU8i
	zRdoRjwIVao5To1/BDI/5pdEsgdnPX3FrpN7LNxSZN8hOGtYIjnfq3Gl4TwHtEUjzm44bSZjzkG
	qGQSsQWFvK0CeIadobEMH6i7w7auM1NC3I72vjo0sXgomAxmsHnygbrHnsUiwSATdQE8dgLjm9A
	YTTu+ushHxkIDXfTRuPyOA2l/PdvTTLHAkTlJQuHjk7LF9BCrkb5p+nWLBPH3IB9yNgbtqQjgV+
	09IpeDwtAiDY23MTuJq98rIsQGzqkFma81Yn4XnTiwqawrXyGUmRgcxA9LNdEBVD4W496+PvF2m
	Mb3sVSMAvnFYIvDnXhoYtQR5jStpvu1Y1PoSIjfm8Udre7+Osl/IOT7k7o+HBKqWSmL6HdrjbPP
	kPUMGSO/L0NC9tVF7g7oP+MXH2+AYeTCvpeR2fe5xJlAh584WzTbEwu/6VffI6s8rbh1fm4N6Vp
	9N8UQKBMxkLBuClV1Vr6ZbZ9xx3b1bVhQfK6HM9QHzyNGNbbL94N/NIQPKtSIpnTVN4CrQF99UQ
	m2jcnLScAWFM=
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr12119990eec.17.1798142569454;
        Thu, 24 Dec 2026 12:02:49 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm18668934eec.23.2026.12.24.12.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:02:49 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	co+b15c0f113eb02dc8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: bound the header offset growth in __skb_vlan_pop()
Date: Thu, 24 Dec 2026 13:02:47 -0700
Message-ID: <20261224200247.3827792-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

Each __skb_vlan_pop() advances skb->mac_header by VLAN_HLEN, and nothing
bounds the number of pops on one skb: ovs_nla_copy_actions() tracks the
MPLS label count and rejects an OVS_ACTION_ATTR_POP_MPLS once it hits
zero, but it keeps no such state for OVS_ACTION_ATTR_POP_VLAN.
mac_header is 16-bit, so at 65536 it wraps to 0 while skb->data still
sits 65536 bytes past skb->head. key_extract() then stores the truncated
offset and pushes skb->data back to skb->head, so skb->len covers the
uninitialised headroom and an OVS_ACTION_ATTR_USERSPACE upcall copies it
to userspace.

Commit b10c986f1769 ("net: prevent receive header offset overflow
during decapsulation") bounds this where packets enter the receive path,
but internal_dev_xmit() calls ovs_vport_receive() from the transmit side
and OVS_ACTION_ATTR_RECIRC takes no netdev hop, so neither reaches that
gate.  Bound it at the producer, which also covers act_vlan and
bpf_skb_vlan_pop().  SKB_MAX_RX_HEADROOM rather than U16_MAX is the
limit the receive path already settled on, leaving the stack room to
pull headers without overflowing the offsets.  All three callers just
propagate the error without interpreting it, so -ERANGE needs no caller
change.

A 65526-byte frame with 16368 pops wraps the offset, and the upcall then
reports a length 64 bytes (NET_SKB_PAD) past the frame, carrying heap
content in front of it:

  ntag=16368  frame=65526  d=65536  EXECUTE=ok  OVS_PACKET_ATTR_PACKET=2048
  OVS_PACKET_ATTR_LEN (true skb->len) = 65590
  head+0000: 60 fd c0 21 80 88 ff ff 00 00 00 00 00 00 00 00
  head+0010: ec ff 00 00 00 00 00 00 ec ff 00 00 04 00 05 00
  head+0020: 04 00 05 00 04 00 05 00 04 00 05 00 04 00 05 00

head+0 is a direct-map pointer (0xffff888021c0fd60) and the repeating
04 00 05 00 is nlattr {nla_len=4, nla_type=OVS_ACTION_ATTR_POP_VLAN}
from a freed sw_flow_actions, not frame data.  One more pop on the
wrapped skb trips the WARN_ONCE() at the head of __skb_vlan_pop():

__skb_vlan_pop got skb with skb->data not at mac header (offset 65536)
WARNING: net/core/skbuff.c:6921 at __skb_vlan_pop+0x79e/0x960, CPU#0: exploit/200
CPU: 0 UID: 1000 PID: 200 Comm: exploit Not tainted 7.4.0+ #32 PREEMPT(lazy)
RIP: 0010:__skb_vlan_pop (net/core/skbuff.c:6921)
Call Trace:
 skb_vlan_pop (net/core/skbuff.c:6970)
 do_execute_actions (net/openvswitch/actions.c:187 ...)
 ovs_execute_actions (net/openvswitch/actions.c:1630)
 ovs_packet_cmd_execute (net/openvswitch/datapath.c:705)
 genl_family_rcv_msg_doit (net/netlink/genetlink.c:1116)
 genl_rcv_msg (net/netlink/genetlink.c:1196 ...)
 netlink_rcv_skb (net/netlink/af_netlink.c:2591)
 genl_rcv (net/netlink/genetlink.c:1220)
 netlink_unicast (net/netlink/af_netlink.c:1342 ...)
 netlink_sendmsg (net/netlink/af_netlink.c:1927)
 __sock_sendmsg (net/socket.c:798 ...)
 ____sys_sendmsg (net/socket.c:2711)
 ___sys_sendmsg (net/socket.c:2768)
 __sys_sendmsg (net/socket.c:2800)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
 entry_SYSCALL_64_after_hwframe+0x76/0x7e

With the fix the pop is refused with -ERANGE and the upcall carries the
54-byte frame.

Cc: stable@vger.kernel.org
Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Reported-by: co+b15c0f113eb02dc8@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the leak on a stock latest upstream kernel.

1a37e412a022 predates __skb_vlan_pop(), but the same unbounded mac_header
advance was already in openvswitch's __pop_vlan_tci() when that commit
narrowed the field to 16 bits, so the overflow dates from there.


 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..3d014312c376 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6924,6 +6924,9 @@ int __skb_vlan_pop(struct sk_buff *skb, u16 *vlan_tci)
 		return -EINVAL;
 	}
 
+	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM - VLAN_HLEN))
+		return -ERANGE;
+
 	err = skb_ensure_writable(skb, VLAN_ETH_HLEN);
 	if (unlikely(err))
 		return err;
-- 
2.43.0

