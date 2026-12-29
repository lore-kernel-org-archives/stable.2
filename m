Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528830;
	b=45v5qX4v/c1Z3vZ3hgib5cBy+ApWznI/oWt47gqlQvGuBgFVOsXVjAmlbAvK0M10fLrT
	 hMofsqdfcWoIzQKWfYoXufggnwgdgCy2zAAdtHrxCslI9/cjE7FGv7CXI6YTSlZ6NYuSR
	 yJPdi3tbpCHr/P3C/RQu3UXhBhohTYljPjBR1h2dDZLp9cQKVaNIP6OEgGSMRMw7lJILq
	 Vgyt2882ce1IdorPZP0rUDnX8PMYxuxbolbVTqd2O2zeyAP5mOdBPcizlFxxrFWlje2/1
	 ieZ3gRSwIYvpC1Yw+o78TJxjKRlqHN0ynm6AkDOKQ02f9mrIGnElJjWbgBQmE7nwi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
	b=Pa+vrA+kCFG/9HxVtZYxDXALa3csyY5lAFlYuR9ggDs5w/EOOn6blmr/tSyChl++Yp0k
	 xcriBzL2XloC81peX+RIKAFKo9QQCkNU/nzzb4e2/4KddZHNC255JooI6nu08onmnoUXw
	 dyIIpwBXQawJfC9yGk/VR/fzbQ0VR7aLn7fobypucJOKgHRlkAV/mIUIGKvWt+z9oW0CH
	 rkdc6ByXTL5jd8yiZ3O0cu0b2wfcH3qHJ+NwMiGwehGmAlzeiE4vg0FyHGPzvHaRnhQBv
	 awI+kwiUNICg/rKyC0Ttbcm08QegVJwnfrJ3P0I1sly+6DD5ErQ8tHXotzJc1lQHEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+d3Brp0;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ABB606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2ABB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+d3Brp0
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so2674447a91.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528828; x=1799133628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
        b=i+d3Brp0wlGYJgA7FqkKUbv8YQWPfuVaDMXQ21vedsBc3RyWufGCIo843M6TppIntb
         5ElJ4+kr9OXJhYEypRuYnAbxi4d70F/K4vJXJCjzQQWfDAWp3L9Dn+EuaIRXTffjzbXe
         H5IxOErBbFWv8w9lYcI4L6Stb2XLOd7s5DDIH/ZyVjOxkBABFbkDth1I/8HeXBwsChBr
         CxvX/aFq7FMuXuKoY2ip9XtoTqp+3JTSA3NJQaAPjlS6rk9Z/D0WwhWOqNh18stmqoGg
         0JraNywWyAYDGy82mzLxymPCf4VgqxxmegJGhnHK9MkGqfnYFd2keF1DadP4gz5LJOKK
         CCdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528828; x=1799133628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
        b=RGbKwKr2gv9xyXdzmdARtNAvW9K47ZrZOyoo9viPIgBy+x7Rcn+TfI03SCCrk8qS31
         JsL630U4jb9XV+o3dRGR+ZyAiY42Z8TRxnMr/Ut43TJlIGkCbjcG1vwxj3xfe7gM/g2W
         XP6t7DZGo+6vwnEOhBC6H6yMnGwRgW5jPn/ktEu1P5Q9CWa8F5+h5hyXnZXq5ZF5rLqV
         6upjkm2LhBybUj2ivnc+QI46fL6KrrAvq3ATEXzzyRkqmMxW0tXmBqV3iJ9hLq79+bXo
         31tK12f+DItIRYxulTX5sA4tNlgPdIXKp0x6ZeZ4u0iQ835Bt7zYkkoDrx8ydoMd5yy3
         pPlg==
X-Forwarded-Encrypted: i=1; AL+hErGhHh0/mJeXAEPl1xXWkh2MGbBEGjGZZ2e6nBKjFCgBVCAdJ9mB0eP5q924WM5c8xVh9AcKq08=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwHz8/8mgV4hkFpHTZT1N56yfyGEpLeFpn5la32HuLxPbyeC9z
	NsrE3qEVDbq99UrD946eHD00X/Phw8MwpTygOEuvOj5v6oEErhDki7Vv
X-Gm-Gg: AZFdTZezbG+Suq6MHwHaC/YRl3ELufxt1EQdNhB2S/qpXBv+gFkmIMNm/EtXoFD+pKq
	Poxm4WK5M9AUFkdX0SK/lPw5ZP5S2o3vHs2KCdy7NQaRQuHf3C79AXOmQ1WqrSysjXhlyZjjDhh
	KijzJb1ib6XUkL6i+/3qh2jNis1AZdS/6xxl8/clkfUcgaT1JCWAbhyPB162PxHBuscOk4WIav6
	lTpMjenTP4DsVr52p6ebLns7Ug9YiBRtMkZPrdgPPysZF+Q3Aq297xN3+5cdiBI5blX/tkSAudp
	x1YN0kMkBFoRhYGFTrdW0s48wKTK3CohMNYL5Fv3wl9j71l1WGfhfBlyUYtlpi5m/TEuj5ZLXyl
	vea3BRVtVMM63hkOk1IZ3pR7TWH1PSIkj77n8IoaR0iX0EcRr/rG9PMdX5qS5bZDyEAkjb40CHD
	McAkotnc6CShWKxwoEWAvUP7H859Yv52BT+WTXFkbEsfrcQQoJsXogleJ8cKvjHXRrbswqfG1J0
	msJIHOaIgcxHzrRbOpiExOCCmGZhRKBaRRp26oDJxSspUyvmRFvKc5eeznRR/BimxjjsxMTfM9d
	f4gcU6My5b3OVUaRHftyCPDOsdk+FVVWdwKslc9xUPrSA8rgsiO69IJ10so+8uDvxg==
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr17189291a91.34.1798528828039;
        Mon, 28 Dec 2026 23:20:28 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:27 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 2/5] xfrm: iptfs: don't keep the device of a partly received packet
Date: Tue, 29 Dec 2026 16:20:10 +0900
Message-ID: <20261229072014.142-3-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

If an inner packet does not end in the IPTFS packet that it begins in, it
waits in xtfs->ra_newskb for the rest. Its skb->dev is the device that the
first piece was received on, and nothing holds it. If the device is deleted
before the rest arrives on another one, xfrm_input() receives the finished
packet on the freed net_device:

  BUG: KASAN: use-after-free in xfrm_input+0x4b40/0x6950
  Read of size 8 at addr ff110000078d4108 by task iptfs-reasm-dev/73
   xfrm_input+0x4b40/0x6950
   __input_process_payload+0xb06/0x23b0
   iptfs_input_ordered+0x352/0x5d0
   iptfs_input+0x377/0xe20
   xfrm_input+0x251c/0x6950
   xfrm4_esp_rcv+0x73/0xd0

gro_cells_receive() then reads dev->flags from the freed memory and either
counts a drop through dev->core_stats, or queues the packet, which goes on
to __netif_receive_skb_core() with this device. An unprivileged user can do
this in a user and network namespace. The time to wait for the rest is
configurable, so there is no race to win.

Clear skb->dev while the packet waits, and use the device that the last
piece was received on.

Piyus Kedia mentioned this place in a patch for the same problem in the
reorder window [1], which leaves it alone. That patch is still needed.

The fix and changelog were written, and the bug was reproduced, with the
help of an AI assistant (Claude). It was tested in QEMU on x86-64, on
mainline and 6.18.71.

Link: https://ratatoskr.run/netdev/2026/12/18182382 [1]
Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: Piyus Kedia <piyus@iiitd.ac.in>
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_iptfs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 58bcab8104a..0c228faaf67 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -843,6 +843,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMINERROR);
 			goto abandon;
 		}
+		newskb->dev = NULL;
 		xtfs->ra_newskb = newskb;
 
 		/* Copy the runt data into the buffer, but leave data
@@ -937,6 +938,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 	} else {
 		/* We are done with packet reassembly! */
 		iptfs_reassem_done(xtfs);
+		newskb->dev = skb->dev;
 		iptfs_complete_inner_skb(xtfs->x, newskb);
 		list_add_tail(&newskb->list, list);
 	}
@@ -1164,7 +1166,10 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 		data += capturelen;
 
 		if (skb->len < iplen) {
-			/* Start reassembly */
+			/* Start reassembly. The device may go away before the
+			 * rest arrives, use the one that the rest arrives on.
+			 */
+			skb->dev = NULL;
 			spin_lock(&xtfs->drop_lock);
 
 			xtfs->ra_newskb = skb;
-- 
2.43.0

