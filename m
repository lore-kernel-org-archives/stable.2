Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509136;
	b=NXkZFDBqKNAfTVURauJEGT45MRtmf+YWJBUYeU4F9CAqmHux/er0R1z9HEn/K72baDsd
	 zrHYzV9foaj5hPmvJRGu+Sw3XK9FIjZhLL6TELjRSG2i6+G2Qg8nQ9EBoIiwiV9/pnRIZ
	 O9nsiAsaSLfTbp88t/bkIYg9YJ7H3GAA5FwyqpjPpcnWFmnW1X4yOUEJ9Ep+o12zwqtfG
	 kdY9NiJZPdWGxOb+v5v4lQD/R/zifSw9noNLJLTnTw1otE06dComAK9zM6n3gRZLgNoe7
	 iWCrpdItjNE9xAfR3Qf4sJz2W2JDuhvIO+5mUf0+6KyJgi90toKtP7AklZwiZpqoDoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sIemsWa0TS8U04xwu/5IGneaoIPQyQ3Nsmq2BA/LjQ0=;
	b=NG6Oyrgw9cFC7wcOuiCvLVfVDIzb7swq0Ap0vKFz6Rl7KdhQrh3ARFbcfUkrGVGjrRy3
	 fruY1QOxsrIZ97Lwc3Dhg5WNft766ms0ac+h9C0cVjZj3C3awpHSvzBGedqvyWh+lKzmM
	 lNPaifpc6ZrzP80uc6RZi9oiRy7GL4ISBPh1rHR005dGyn3hbKBcUQLW4Ov7ap9XXtlXR
	 vVKkffikukg4FPoO4guxg9pPQo7UBDDwnj1AALoQxFGYq0mKWjLytE9LUdXYVDrkVyFwA
	 WErAfq70LLx3zZ4QAY63Qzz+QFV/g+fxoDzR2qNrWewr02q21KuwrEeb+HMJjaspCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Kdgv9T;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FBB606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FBB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Kdgv9T
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so2597672b3a.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509135; x=1799113935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIemsWa0TS8U04xwu/5IGneaoIPQyQ3Nsmq2BA/LjQ0=;
        b=J3Kdgv9Tz/ctnXmWMx0OW4tnGJazMx0j7OfkKx2O38giF7x2VGiP7h6IoSF00eAB+w
         G+6xll24pagMwFTcgSOhLH21zlen3A66XBzYPdBIbZ+Aki2ddobjICsSMm4gQdSkA5/Y
         J/BMNknlEEh7x26K6ZiDsiL2Hb8+E8MdFPy97Gli+plUpY5p6+AXGpCfz3ak47Qg/FY9
         vg8ISTHg5ljEFin5Mux8+co4t4XYg1edqazSBwJdEwFoUDdjbXHAyRHwKLumbuUCpUp3
         x4mLjNm6oFOxvoV0PDDPOkqjhkd+B0/upudkyVC5aWpsEJP3c/XQWHPKmv5LIl8hgnIu
         wlYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509135; x=1799113935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIemsWa0TS8U04xwu/5IGneaoIPQyQ3Nsmq2BA/LjQ0=;
        b=vZLOhapoBivLTWZ6dXAAG13iP2Rj8Letj4ZTjUa6BEEAWXEA4eKGkJLOUY1fBmhyUX
         jRTMpH59u64DxWR3hUxm1QsBxf/tc/BfGVyEo8EV9RbVLl2bsTcHboQY4TcfZHdvXDZS
         3SmDRItnMM4AmjZqb/wdZ4qec/bnVdlnsUqIQeCgWZ6n++f2FftXQIKPGwqeSODLbxl/
         BtDSFYXn76Ps0pbRWErsYT+0nqokPKFCmbeTAMzbqlLE5iLO5Hh3Hh6cwulY2WXklgds
         m/H4xWswDTjXbtw3Dgm/++GQW7IA691HoOajlS6vK2mhK8Fq+ZweuVt8klGgulTgLpfv
         oS8g==
X-Forwarded-Encrypted: i=1; AL+hErFiTJ5xLN0qhDjSh1Ip00HluIHA0u25u4tXACNoX5+mlV3v2pHBrckRcbeCrXo1az60tDmohHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaAHsFbJ78Jq3wOiwEbCR9CHcvT6kzGlK41uIauA8k2jR7kT1j
	STCUbfUfe6jdWTUfhuN7egS2Ne6EABOYWpwwbx4dyk/mTmh3jSJVOxPm
X-Gm-Gg: AZFdTZcMz8NU4r2p7L0ws82P3RvnSXBkgnrCOK9stUM6DpOp1VTvfmMVQPCAs5TD1rv
	e3cBzGq84BXXtm7eHZ3D0/A1S9PW5zNmiibu/fZT6Axrx72Y9QSc5m+0hWLEWxnyETPbAD5nJ4n
	CTD5JlMhxyI9s1KFeDoYw5TrozI6ECZ0ssHahkjgjZoBd5YnvcNBFwfqxv34EfEkbTXe7VAoc33
	NwMQMBd4nO65ZQe27xJk3t+GlmlbyGHdzLBNFvomr84IhYwiaUZOjRskdiBkVyPpIAlLmrtYRkJ
	kG+9JvIfpYjfFltpO9v0bRw841YwRDxBkENyBz66O2bFynW4oDupc5U0Enz/MK5MsPzuy8X/JNd
	md073QBLCfuNmfrXUmwgHmUY4Wj3c44CWHdmENA4OZxuZj9KGf4ggzpjhi+kx7GxqrpCam9CAPQ
	v02HaltgffR73MOuMDECKJSU8VQimows3eABJksHKQtVdf/EOb3tNthqDrx16ojyYY8E/zcjYZp
	/eYC82S3OVvZ/COSlFj3f4S7aJJZDURAROfPZ4zDnsx+keK9MGQh6phgaRLNJUwBhTpZIgJDAwz
	Sws8hN2T3PSHyohhW5eOUyuF31YWQWx+Yx+ouD0OBrduJL1qTrwujMEaCKkLt4vJ
X-Received: by 2002:a17:90b:5344:b0:3bc:97c2:463c with SMTP id 98e67ed59e1d1-3bc97c247e7mr2932446a91.36.1798509134635;
        Mon, 28 Dec 2026 17:52:14 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm21411802b3a.8.2026.12.28.17.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:52:14 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_dup_netdev: fix double free of shared conntrack extensions
Date: Tue, 29 Dec 2026 10:52:09 +0900
Message-ID: <20261229015209.291-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

nf_dup_netdev_egress() clones the packet together with its conntrack entry.
If tc act_ct attached the entry at ingress, before the nftables ingress
hook, it is usually still unconfirmed. netfilter treats an unconfirmed
entry as owned by a single packet: nf_ct_ext_add() moves ct->ext with
krealloc() and takes no lock.

If the duplicate goes to the loopback device and RPS moves the original to
another CPU, both packets can add an extension to the same entry at the
same time. The old area is then freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
  Free of addr ff110000084f6c00 by task swapper/1/0
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x284/0x16b0
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

Mark the duplicate as untracked, as nf_dup_ipv4() and nf_dup_ipv6() do.

This is the same problem as in commit 3b06e1686f15 ("macvlan: drop the
conntrack entry of source-mode clones to fix a double free") and in
commit 81da8512a8c6 ("macsec: drop the conntrack entry of delivered clones
to fix a double free").

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 502061f81d3e ("netfilter: nf_tables: add packet duplication to the netdev family")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
Pablo asked for the untracked part in an older thread about the route of the
duplicate: https://ratatoskr.run/netfilter-devel/2026/09/17542624
 net/netfilter/nf_dup_netdev.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_dup_netdev.c b/net/netfilter/nf_dup_netdev.c
index 918716629c1..85401ba72a9 100644
--- a/net/netfilter/nf_dup_netdev.c
+++ b/net/netfilter/nf_dup_netdev.c
@@ -12,6 +12,9 @@
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_tables_offload.h>
 #include <net/netfilter/nf_dup_netdev.h>
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+#include <net/netfilter/nf_conntrack.h>
+#endif
 #include <net/netfilter/nf_recursion.h>
 
 static void nf_do_netdev_egress(struct sk_buff *skb, struct net_device *dev,
@@ -64,8 +67,15 @@ void nf_dup_netdev_egress(const struct nft_pktinfo *pkt, int oif)
 		return;
 
 	skb = skb_clone(pkt->skb, GFP_ATOMIC);
-	if (skb)
-		nf_do_netdev_egress(skb, dev, nft_hook(pkt));
+	if (!skb)
+		return;
+
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	/* An unconfirmed conntrack entry must not be shared by two packets. */
+	nf_reset_ct(skb);
+	nf_ct_set(skb, NULL, IP_CT_UNTRACKED);
+#endif
+	nf_do_netdev_egress(skb, dev, nft_hook(pkt));
 }
 EXPORT_SYMBOL_GPL(nf_dup_netdev_egress);
 
-- 
2.43.0

