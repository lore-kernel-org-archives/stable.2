Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653645;
	b=ryBhmOVMYP+3hO9ByHdjESdvDWRS23MZxJRHryDy6Pnw+u2Nt3OaVWjTyzMBaegsBMjA
	 Rm7xCSFbnYJgRpM876xhKFqELQ0WC2CrV1qER5cXx4574LcBO+j6izI1AlT2xLOxzSt4u
	 mpdsDoJS8Fs/EW4sPK0lY2d3pAI+LTqYzjMFolN7HuHwrRIsgRdA06Fk5ik+blyI35U/t
	 CCwNG6xXAh5546HTcR4YCk1+pH+NvjOhFXoXGza87AplEPfLuU86AYxPOkGtqbBO40rU4
	 GsT8rf4F1YsUwrxO5HHepZoxp9KeDn4qqzyvHu+taHvjZIKShm7f49dZ6SLVByneDdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kZ1J7ONG8Yp3xXJ5/5Vf2mF7+tw/QH/Ri1UsfrN2BvI=;
	b=PVoxP3vIwMBJyyeMhiHwcjPyQ28Q0vJ1EY2+ZiXCUjr5V9Z8A4wS/YvyMu+aIWw7R0wt
	 slA0wu4kA38gx4cxi17a/syI5RRPLClqKRnVR1nReoyZo5xKZWdu/ovBlJPajleRGpMCH
	 et58vFNLPRmCezqwJSNlkBsUcw/U2Npu93Q8cXWA6B4qcItjXgD5qK0p0IbHx1eQdeA/B
	 7VRmlEOns+ESl3cp0F7pZdiMlR/AToXYVKPebnLLSjb1sjyIc0F+hl9lb3XoghVXmXGSY
	 Xe1eA6e7IBPcW9WfCz+Z2ooJjp2s4nRlXewrYv8phAsuqTJNGmzFB7jmhki9PJ9XaLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pceMnGhB;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DCD606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DCD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pceMnGhB
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d6231bbce7so2971207c88.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653643; x=1799258443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kZ1J7ONG8Yp3xXJ5/5Vf2mF7+tw/QH/Ri1UsfrN2BvI=;
        b=pceMnGhBE9rXXxnf8GfwHGpC4pZ7lDnUprgWxgv8VeWFXqtkasfyRGhciqPIrCmAXu
         2LQD9VSiYHI1RgjsmvWhq4cR7ru9UMmDeM0zim+R5fSIHmvRn6DfI7kBfoEJupoVXCom
         NBWpb0/4z3GF3xcduIu9XnB9+uOWap41DcbQO6gJv8Ereugl8z1dNIt928+NwnVpLySF
         Cl0QR56nPXtMeEpukRZnreURdLG+UXRekeL61zdt0bLqw5yp7bwJzJI5s0SJAcznteEQ
         5SRxqIwaZxODArjcizXTWTuz5dvdYSQeUoS0gPBm41/e3Os1SY1GpmStdWDESs02+hQG
         yM/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653643; x=1799258443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kZ1J7ONG8Yp3xXJ5/5Vf2mF7+tw/QH/Ri1UsfrN2BvI=;
        b=MdES9gvKMVtfesTHzZRZbUUwVZJDaQYDEKyIROKzEEQ8b8cmJcIUHUyCnVjJay4O78
         8mp7WecIHBVex9NR4PSMxdjFKGn5kK69VlVdBENApDpVOmRbAPXpp5D8Pra67v/OTJb0
         d/10CKxclXHMdWQn+Gs4VXovCK64gWkRb5xOV/mwkGhRIoCx1fZ3Yx50ozTtvMNnOLUm
         oSp+ii8QEInMLDKGnFB3LPnKpqLXitcU2JoK3lZawbvvk7DwTxB6+/z8qB1Hq0ZhVCrK
         8iG6fcJYEs5jTBTsy6FYCE05/61vzq3y64o9nLKE+H2jSBVmKGXH4G2xs7NaN5FvLLjx
         qqoA==
X-Forwarded-Encrypted: i=1; AL+hErGWHPK8OO0RKXHNY9tQVaGn+vSxs1it9Ln4p/qjpOOSl7ZB8mEVUMSdQWisIa8CfsqrmDrlXX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3OvEjFirxexSKVH2HQ8VBGef0KyjsCsrsUobJl8/KROLzMy76
	4JT8grevpWZXW9ovQH/625EziYyYV1yplBFxoCZ6gA3HRkpb2XG/ssmy
X-Gm-Gg: AZFdTZeAQD/QsNW4r/BU5p9ifA9vPCtD9htc1YHAcBVNFgjRKzxUFRBVUZgcCIAXxX0
	qx2CtA13BdBLnjsoiUD5t/lnL+gxHDCjcPnm3S0ZYO/ubazuaUhYuLlBFatN+UPD+dzo8GHfGs5
	rLoZxSuodpmsKOR7gvWQR0YyGgMDwnEUBOBAgPtD9Q6+lPxbRbctWUIhviZWXfa/qGWjzQiWQW6
	jHdXr2qEgDFdreEAGzmz+vtBM+liaKIPYwNe9GO2wBSQEWtWyEj1zJFLnvjPTzrAu5I36iMcdiX
	CvSc4e53oF3TkU31GkQXd5JHaA6Dy5pdByfM1g8xqWoXEGHCbVCwp/mtx+F6vhH4Fc6SM9Lj19E
	yPypdkTQFikJQ6WJLcQrx5kSSWf6mIxEMHdOuOLIO3GfQNH5V41xWOLOKuK/MYIAvIe5sb54YD1
	PkUNCNg2wCtYcdENCyRH2ahkhMsTv40WG4X4Dz3alpD0JFhzPHmJ6xA4vW3SxZ6gwjjCwYSEp1N
	kwSl9dLTfzmCsLRlQfHNEF1lslNTWrRUMFyvJ8tvy675t4vGxwhaa/+oCYJxI72jX+ghDi/jWWl
	BwSeUjRYoRlnNzrCStm6hUe3nbXmTmcdyIChG/ix24r5es684sDBUYoYQNq2TRGrL6XwfH5qYZF
	4rXrMcU5hpfimOyYA8BXx4vE=
X-Received: by 2002:a05:701b:4586:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c9b94df411mr25498527c88.31.1798653643473;
        Wed, 30 Dec 2026 10:00:43 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm90032747c88.2.2026.12.30.10.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:00:42 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	co+48333d2905a05204@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] vlan: require skb->data at mac_header in __vlan_insert_inner_tag()
Date: Wed, 30 Dec 2026 09:54:06 -0800
Message-ID: <20261230175403.3932783-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__vlan_insert_inner_tag() checks headroom and shifts mac_len - ETH_TLEN
bytes relative to skb->data, but subtracts VLAN_HLEN from a set
skb->mac_header without requiring skb->data == skb_mac_header(skb). When
br_vlan's __allowed_ingress() VLAN protocol-mismatch path pushes a fixed
ETH_HLEN on an skb with mac_len > ETH_HLEN (e.g. after a
VLAN_FLAG_REORDER_HDR=0 receive and act_mirred ingress redirect),
skb->data stays past skb_mac_header(skb): shifting from skb->data
corrupts the MAC header, and if skb->mac_header < VLAN_HLEN while
headroom before skb->data is at least VLAN_HLEN, the 16-bit offset wraps
to 0xFFFC..0xFFFF (hitting the ~0U unset sentinel at 3) and eth_hdr(skb)
reads ~64 KiB past skb->head:

  BUG: KASAN: slab-use-after-free in fdb_find_rcu (net/bridge/br_fdb.c:214)
  Read of size 6 at addr ffff8881040089c4 by task selftest_vlan/130
  Call Trace:
   <IRQ>
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
   __asan_memcpy (mm/kasan/shadow.c:105)
   fdb_find_rcu (net/bridge/br_fdb.c:214)
   br_fdb_update (net/bridge/br_fdb.c:1077)
   br_handle_frame_finish (net/bridge/br_input.c:146)
   br_handle_frame (net/bridge/br_input.c:320 net/bridge/br_input.c:461)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:6335)
   __netif_receive_skb_one_core (net/core/dev.c:6454)
   netif_receive_skb (net/core/dev.c:6569 net/core/dev.c:6655 net/core/dev.c:6714)
   tcf_mirred_to_dev (net/sched/act_mirred.c:248 net/sched/act_mirred.c:328)
   tcf_mirred_act (net/sched/act_mirred.c:489)
   tcf_action_exec (include/net/tc_wrapper.h:59 net/sched/act_api.c:1175)
   tcf_classify (include/net/tc_wrapper.h:178 net/sched/cls_api.c:1779)
   tc_run (net/core/dev.c:4636)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:4711 net/core/dev.c:6299)
   __netif_receive_skb_one_core (net/core/dev.c:6454)
   netif_receive_skb (net/core/dev.c:6569 net/core/dev.c:6655 net/core/dev.c:6714)
   br_pass_frame_up (net/bridge/br_input.c:30 include/linux/netfilter.h:325 net/bridge/br_input.c:70)
   br_handle_frame_finish (net/bridge/br_input.c:237)
   ...
   process_backlog (net/core/dev.c:6569 net/core/dev.c:6920)
   __napi_poll (net/core/dev.c:8021)
   net_rx_action (net/core/dev.c:8084 net/core/dev.c:8241)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   <TASK>
   __local_bh_enable_ip (arch/x86/include/asm/paravirt.h:506 kernel/softirq.c:473)
   __dev_queue_xmit (include/linux/bottom_half.h:33 include/linux/rcupdate.h:923 net/core/dev.c:5138)
   packet_sendmsg (net/packet/af_packet.c:3176 net/packet/af_packet.c:3208)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
   </TASK>

Return -EINVAL when skb_mac_header_was_set(skb) and
skb_mac_header(skb) != skb->data so callers drop misaligned skbs rather
than corrupting the MAC header, while preserving unset-mac_header TX
callers (broader mac_len normalization across act_mirred and bridge
ingress is left to separate changes). Prepared with AI coding assistant
support, reproduced on an unmodified kernel in QEMU, and verified with
KASAN.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: <co+48333d2905a05204@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - update kernel-doc for __vlan_insert_inner_tag() and __vlan_insert_tag()
    and note in the changelog that misaligned skbs are dropped (Sashiko)
  - remove stray character from Signed-off-by trailer
v1: https://lore.kernel.org/netdev/20261226114037.492521-4-bestswngs@gmail.com/

 include/linux/if_vlan.h | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
index c0cfb87d6682..4268127f996a 100644
--- a/include/linux/if_vlan.h
+++ b/include/linux/if_vlan.h
@@ -355,10 +355,12 @@ static inline bool vlan_hw_offload_capable(netdev_features_t features,
  * @vlan_tci: VLAN TCI to insert
  * @mac_len: MAC header length including outer vlan headers
  *
- * Inserts the VLAN tag into @skb as part of the payload at offset mac_len
+ * Inserts the VLAN tag into @skb as part of the payload at offset mac_len.
+ * Expects skb->data to point to the MAC header when mac_header is set.
  * Does not change skb->protocol so this function can be used during receive.
  *
- * Returns: error if skb_cow_head fails.
+ * Return: 0 on success, negative errno on invalid header state or allocation
+ * failure.
  */
 static inline int __vlan_insert_inner_tag(struct sk_buff *skb,
 					  __be16 vlan_proto, u16 vlan_tci,
@@ -367,6 +369,10 @@ static inline int __vlan_insert_inner_tag(struct sk_buff *skb,
 	const u8 meta_len = mac_len > ETH_TLEN ? skb_metadata_len(skb) : 0;
 	struct vlan_ethhdr *veth;
 
+	if (unlikely(skb_mac_header_was_set(skb) &&
+		     skb_mac_header(skb) != skb->data))
+		return -EINVAL;
+
 	if (unlikely(!pskb_may_pull(skb, mac_len)))
 		return -EINVAL;
 
@@ -408,10 +414,12 @@ static inline int __vlan_insert_inner_tag(struct sk_buff *skb,
  * @vlan_proto: VLAN encapsulation protocol
  * @vlan_tci: VLAN TCI to insert
  *
- * Inserts the VLAN tag into @skb as part of the payload
+ * Inserts the VLAN tag into @skb as part of the payload.
+ * Expects skb->data to point to the MAC header when mac_header is set.
  * Does not change skb->protocol so this function can be used during receive.
  *
- * Returns: error if skb_cow_head fails.
+ * Return: 0 on success, negative errno on invalid header state or allocation
+ * failure.
  */
 static inline int __vlan_insert_tag(struct sk_buff *skb,
 				    __be16 vlan_proto, u16 vlan_tci)

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

