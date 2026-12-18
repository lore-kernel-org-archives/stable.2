Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578329;
	b=mwhVBQuuQh7C8UDSCugk1JYl5tYH6xCRZkNH4XcoGwlMNbyYbb6H07idN02b9BEnnUzV
	 TPBGScSNzjfmUURjw5M0VmWo5G98cw6dcj4x3NnL8tUWecPc5a9bUnFf1c+2kh3GWu1HV
	 +ZcWCsyGf1iNqC4R4ov+pZRVLpm9fLg4J0+itkrSbe0SAIEGbhqZuMffofFQp5szTnFFH
	 w8yqO4hVdY7rxifVp0bo+zXmu3HTtRcKIDwL3KIqq+ZS9K7FIRkZmOyBESQyex4V+eDem
	 FjY5VLoVxPJ/1zGyaG31KXxJ+sKX+tEI2rSeNMfCcQ2O/VusmZHuMFgkfooLdoy+Fgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
	b=vXGCoV6brLIxaCiGR57X+2E/fNrN+B3DtxTjUsg0B9EPce4/9rOvomGt90YULpBk+K5N
	 6GaEYDpYODkcx0Iku4zEblWFHOIEze42oCxKpeMZr1cH5mZB6pUpQWcbx4anX6ucsrink
	 JZ1dhS/z7/CWWJRYg7aeb5pE6Fb/9OE2+1cbKtVlwzXN7XfqnfynOchn8Htu6MpfuU0rK
	 g+EGd+IndqhAsbDmY8Tx9JjWZgeDXduTLV3giZ7y5GYaoKQdXbJEcmrgTTIp8JuqMsLhx
	 Xamzt+T6mHrCK4F/w3vZ5vt34T6+mrCSBLCQClBWn5Pe4cafPXktLGCOex6IuRqPRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=MEf3Ohbp;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F4B606A336
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F4B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=MEf3Ohbp
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2a394335so2084626eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797578329; x=1798183129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
        b=MEf3OhbpmA53EHfBq/Lui3qQwNVGgrI+H59kX0VHjjBRJ4SNwJu8OA2SwyIwOozAx1
         ozGQ1Vjy7dhNZzAbL+fkMl1fcGTrr41Uvabshq2VN8gsbJvIEMqjKn4GokBRv2xD/Bl4
         eUj8NDVN4+IoAGSIYvqASWoYJd4DAa09Y7XAV4g6CRcRrkNUOBSEtf5g6ax1CxJjnWPS
         O2go0D2DbSQTeTmLsCYdMWxARd86i7sxUJH9gs8fvyhF3LIALvofd2V70/0t0yOBtlEL
         x/YI+k0kDq9U0icdj3UXrX0wGKmiyCBfMe66JpyHENp5Qgno2Qb4eC3Tw1uACVYWyOlW
         M/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578329; x=1798183129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
        b=hQpCwBQEpcLH2Pumu0sxlfmh6yfaKaTamNVpahTSJ6Qd9epMgz7MRpLB2FJFLvNe4f
         97JPEp7u8/k9+1/kAvyu+1n7zo14R7quLwkVdUK1+elhVrgv503hPol8fAK6X7gwel3T
         DQZv/UapJ7WLVrGYUifufST4INPG9UHITAhWKNpNV7RYd3cNyOKK8YEy2bOzv51HVicF
         hj57vjxrb78piOjZha2CAfVkVqzXwPP/oRAHjVKq6fckbskSZOt+94cmthP8HL+/2Pye
         mqp6GCOG52Q9ilY2N72HrFn8Uruv3AJ/GPCeRWGzQSjfFpJDhFUlLVTNuEFfv+6BNH9+
         O3Dw==
X-Forwarded-Encrypted: i=1; AL+hErHcl1QkjAjDFANZVZSZyHc+tcoUAacpUmknsSCq44DVJ40tiV2MHgQQ1L1XLOZtTPW+ClpElIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIDcSEWLISJDyHV/IHNYo2r7ENyk6cpyyzhaDnYwQKbmFqcXKo
	djIS52cNPkMIClk7yZFd5K2GSbP43p8h2a8fi0ZCoK/H3g0Te6bRNjUyUGToeeGoqg==
X-Gm-Gg: AZFdTZdWAdklTmsdrB47xpIAdPNp129peW96eFii9JHsMF3J7B4GvVmYSBdO2LD5gnv
	tLPi3QH7sZv0wo+plXWUp2ynzDgPNa5SFwHnMJdn3EIpGQKhgVsced7juB/w/iB1jg3s/T3Vr1J
	4LwMewM5NYRbk1fdWxFaYvPEgdwaE9OvVM1TfkI+UTwyiy97DFf2sYnyXGRB8HDgywTslsCt7C4
	Z4peIlLsxjMkmmpY3bo/P6HvlZ+TPvFqqm8W5ZeqlmY9+MN1Xz92P/Sz0kKirw++hboMpUHAcZq
	oTiDYzbC0LFA51DIW8CkdOMXu0HvPejV2ukv6MQ78NCSzUR6loc/Aecsj+bO9YqaqxLvz8LDJBL
	REZ3/WU/BQj75cP04dhETizNLaIYN5Syx06kDIFeEy5ocrIMLxZSrV/UlZbeMA7tTwW2tpyfU1W
	820zFW8r5ehzj7FWVg1Bot/UHou55WpQs3+l4kgRLAbwJvqGBOWpfVdl3rHnqEDfA7RioGKh1T3
	OMGX2ZfJKw3f+nEuwKXFIbb7b9/EH6TN68PKnd949XttT0M39qRsNqa0YSvE6yImRyz0gAdwWDA
	AMrGcP6HK5yweQEC71fa8+EogXbrBPVleOeuNT7HosJeYwMdATFM5sxbZl4AeJoGrsQaxbt7h74
	kzBYW4oAlVk8=
X-Received: by 2002:a05:7300:1484:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a725b834emr5554239eec.16.1797578328383;
        Thu, 17 Dec 2026 23:18:48 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm22438602eec.2.2026.12.17.23.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:48 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+0c01f3aae4ccc28c@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: core: reject out-of-range mac_len in skb_mpls_push()
Date: Fri, 18 Dec 2026 00:18:46 -0700
Message-ID: <20261218071846.497170-1-xmei5@asu.edu>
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

skb_mpls_push() memmove()s mac_len bytes without checking it.  mac_len is
an int and memmove() takes a size_t, so a negative value becomes a huge
length.

On the TC egress path tcf_mpls_act() passes skb_network_offset(skb), which
is negative when the 16-bit skb->network_header has wrapped.  An
unprivileged user namespace can arrange that with a netkit device whose
headroom pushes skb->data more than 64 KiB past skb->head, then send a
frame through an act_mpls PUSH filter:

  BUG: KASAN: out-of-bounds in skb_mpls_push (net/core/skbuff.c:6809)
  Read of size 18446744073709486094 at addr ffff888021960002 by task exploit/201
  CPU: 1 UID: 1000 PID: 201 Comm: exploit Not tainted 7.4.0-rc6+ #32
  Call Trace:
   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
   __asan_memmove (mm/kasan/shadow.c:94)
   skb_mpls_push (net/core/skbuff.c:6809)
   tcf_mpls_act (net/sched/act_mpls.c:85)
   tcf_action_exec (net/sched/act_api.c:1175)
   mall_classify (net/sched/cls_matchall.c:42)
   __tcf_classify.constprop.0 (net/sched/cls_api.c:1779)
   tcf_classify (net/sched/cls_api.c:1828)
   tc_run (net/core/dev.c:4637)
   __dev_queue_xmit (net/core/dev.c:5036)
   packet_xmit (net/packet/af_packet.c:277)
   packet_sendmsg (net/packet/af_packet.c:3211)
   __sock_sendmsg (net/socket.c:816)
   __sys_sendto (net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception in interrupt

Require mac_len to describe a MAC header inside the linear data area, as
the kerneldoc already says it does.  Both callers drop the packet when
skb_mpls_push() fails.

Cc: stable@vger.kernel.org
Fixes: fa4e0f8855fc ("net/sched: fix corrupted L2 header with MPLS 'push' and 'pop' actions")
Reported-by: co+0c01f3aae4ccc28c@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
Kyle Zeng's "net: preserve skb header offsets during headroom changes" [1]
fixes the same offset wrap, but only where an existing skb head is grown;
skb_mpls_push() is untouched.  Here the headroom is reserved when the skb
is first allocated, so those checks never run: with [1] applied and this
patch absent, the reproducer still hits the same out-of-bounds.  The two
are independent.

[1] https://lore.kernel.org/netdev/20261120192330.48965-1-kylebot@openai.com/

 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..fbc515f8ee50 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6792,6 +6792,9 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 	if (unlikely(!eth_p_mpls(mpls_proto)))
 		return -EINVAL;
 
+	if (unlikely((unsigned int)mac_len > skb_headlen(skb)))
+		return -EINVAL;
+
 	/* Networking stack does not allow simultaneous Tunnel and MPLS GSO. */
 	if (skb->encapsulation)
 		return -EINVAL;
-- 
2.43.0

