Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900050;
	b=usu6Z0jEwlG/a6BbrYJAVL4CzTUr/Tj0QtgGc4O2Mmc5CRq3F/FTdM/CuOiTTHEZ5ffZ
	 0mHUE1sH0j3z7vaRmcceG0Xj7jgeTFAcVhL2+MofMJTwu3h5JyEvu1SHj6eWRd4xV8+nt
	 vlcMPy2HdwFRF+lPO9tBB98oFY0j9lTWgA0ww2g5dAknx6a+AiXAA8X5ZGVQeKWNc9uCs
	 VySKEWQt1Jxe0918K8CxDuPBbSu1vIvfYkiMkMlYaQp69wT1lVOmpjT42SbXykNL1ffkW
	 GWdBGiXwMew4qCFL8QgjAEU9nD7zbymSFdXdoUUrAj2MXYWbpcp3uDRjJat1c+F2eKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900050;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GnUiO76ZhqDd8zdstgHysS7GO9BWv0mbatYpbFRDx+s=;
	b=cVyZ8HxB0D6ttY7D8xpf80QNNwyivXCz2Qk9Xjd6Xxm1ZzF8SCv+o5nJnqNULzM/VU30
	 xwfiKpv23m/mC5K65saL+MBADQEP2jZsuiypkOUvroAi7QAZFZIdLgVFfEwOfs1kGbUnE
	 j1Oi9AsnNYkqTkwVhhLnh1M4aFiQ6hRHU/+xbAVPJdjXcaijRQwbUvbhd+ltdJbIc3FmC
	 5iO9ovWrmz1rD9IJtMgcLdFjb86Ztiwry3vVhORZjXjf+Zn8gIDD7Qr7YH5QZwtPY2Tf+
	 HNiADRJzuxutrBRj8I77UMjvZAPVceqwN7ab5EajgMBG5Km6YL3mfoO/eZtvaPwH6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="N/lv7TBw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600E3606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N/lv7TBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9651F000CA;
	Sat,  2 Jan 2027 14:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900050;
	bh=GnUiO76ZhqDd8zdstgHysS7GO9BWv0mbatYpbFRDx+s=;
	h=Subject:To:Cc:From:Date;
	b=N/lv7TBwuGy3vs2ayzJbciKfBpbadY4QZ00YrVjIXntBnmVoVCbayw+F48TV5RiV1
	 SVMPl/GSgIDuPRPZILkspGA60PP/sFeYeEtZcAbKcrst5bi55uvtH/h22jJkjIjEjS
	 B74iVCkM8KXHuAXHwhQPo5php2TUONVKqKW65/Ag=
Subject: FAILED: patch "[PATCH] net: reject oversized heads in alloc_skb_with_frags()" failed to apply to 6.1-stable tree
To: zhaogongyi@bytedance.com,kuba@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:28:02 +0100
Message-ID: <2027010201-percent-petri-729f@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 14ff4df73f235bbeecad20e0b0b76e3d49606241
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010201-percent-petri-729f@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 14ff4df73f235bbeecad20e0b0b76e3d49606241 Mon Sep 17 00:00:00 2001
From: Zhao Gongyi <zhaogongyi@bytedance.com>
Date: Wed, 16 Dec 2026 21:40:50 +0800
Subject: [PATCH] net: reject oversized heads in alloc_skb_with_frags()

alloc_skb_with_frags() checks the page-fragment capacity but does not
bound the size of the linear head. An oversized head can reach
kmalloc_reserve(), whose pfmemalloc retry does not set __GFP_NOWARN.
This can trigger an allocator warning and panic with panic_on_warn.
The original TUN warning was found with syzkaller:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
  Call Trace:
   kmalloc_reserve
   __alloc_skb
   alloc_skb_with_frags
   sock_alloc_send_pskb
   tun_get_user
   tun_chr_write_iter

Callers can request oversized heads by moving payload beyond the
page-fragment capacity into the linear part. Fully linear requests
also need this check, including those from older AF_PACKET code.

Reject header_len above SKB_WITH_OVERHEAD(KMALLOC_MAX_SIZE) with
-EMSGSIZE before calling alloc_skb(). This accounts for the aligned
skb_shared_info and avoids overflow when checking an unsigned long
header_len. The common check covers tun, tap, AF_PACKET and the other
alloc_skb_with_frags() callers while preserving valid paged allocations.

Fixes: 2e4e44107176 ("net: add alloc_skb_with_frags() helper")
Suggested-by: Willem de Bruijn <willemb@google.com>
Link: https://lore.kernel.org/all/willemb.2a642f9c61714@google.com/
Link: https://lore.kernel.org/netdev/20261108180953.67715-1-yanhaishuang@cmss.chinamobile.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
Link: https://patch.msgid.link/20261216134050.9165-1-zhaogongyi@bytedance.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..81c4fa52410e 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7285,6 +7285,9 @@ struct sk_buff *alloc_skb_with_frags(unsigned long header_len,
 	int nr_frags = 0;
 
 	*errcode = -EMSGSIZE;
+	if (unlikely(header_len > SKB_WITH_OVERHEAD(KMALLOC_MAX_SIZE)))
+		return NULL;
+
 	if (unlikely(data_len > MAX_SKB_FRAGS * (PAGE_SIZE << order)))
 		return NULL;
 

