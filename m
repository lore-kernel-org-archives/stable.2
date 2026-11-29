Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969135;
	b=wDJlKiAfnWeXMHvbD2oG0u/aXXsR7Nq0etuClaXsE4wUtgaU5GCGDquCpQ2rrnuEU+rh
	 jZtzK6pFOeHS61tXjz1uuSd+nU6Sqlv2LyLuDoYCpA2B94n7tI67qOtKLdUeolBcal9AN
	 gjYzgSkhc0diKkwejrmC2KIG2U/bu7oXHw2rtu4UBSyLuK8qYE9u6X2n4KX6FdPR90pKu
	 hnRBJiYu08mrljhdtU2s6q+J+azKNxTEjMRWvY2BA4pCfxAbPEP91r2aJ2ft06+NR1mQQ
	 PlocSnuDJRv6465MOVlrcPte0Y6yZZ+dfAY1qLfrNIoaSWUXNd4eFygqsT7YC/XuexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
	b=YnX8Scs9uVLYnGdG+cPyUVYIa1giDGnc+WhPzJjd72PK0vJIjb4Fu4FhNFkFCT9racqC
	 +VSLBQQ+AcAEEystysDk8iO4eaQfcn17MjLioL7NsQapUQ8Xh1jRhz6z8toRwETgcSlIk
	 hvZddcuh8w6sC80LC9m9TOdLohXkWc23EsgB57eYSdQjXPuy6a4gqw0Vz3vYIA2mpSoHR
	 VWA+YX71Zg3NtYMX4CzoXqsXFhrpcD74hqeqpRF2thze9BvePSkdPzfV7ogRa0QtIzxo2
	 Bwi9KXm5hPDPob6R4l1XIt5sq4EHA4I8FU24PPO3Z3ke4+J70wTsYlmst/WgbHD02Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=BMjLhh82;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BC5606A32C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 16:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BC5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=BMjLhh82
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cddac941ed1so4272892a12.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 08:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795969135; x=1796573935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
        b=BMjLhh829h8bxFQETvSUdqPchB7wfV7vJyPiB1UYwIjnQOCnw/eht5GARCdu5vhq12
         uLHXgS1qtaCOG1Ed6y4xzANvyTuiY67sae+iNE0a0Ptwdhw1w5WW0T2phFi8SC+dJZWL
         fTlM9hgcyk/nf2u5V9IPb+el73tN/Zg15MhebZ1xJU5wYqQO7fWEwEpcN3CHSYH9d96q
         rJfusRxmVPHsNFcLtHkADxpvLOOoq3En4o10yqnbnborJw3wNE+77S/MahsrGeW8ZO3t
         XBVKjSNO6o/FM6Sh4f7VDwSAHIHnqn1fTj5cd2P0+UNwQD7tw9N0xzRWiKoCIHF9FW5a
         cjNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969135; x=1796573935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
        b=oryKYNwJTcPzp5dedXT9h6HbydYxF6LY4hDw9DIi6WchMSGcPSp7hBIKGBU/LvrXRp
         pWe0QOMqu1R1uNIg49cI73lIU16O46upHuthOgGqHLvHopYKvyZ8r7FfpLVAWF8mLNEM
         bfpkSj8CZivBcwauDFpSXbpsBNHmvpvNqe0UVO7mDtITtz2mlH5iYHsB03pCVANUNw9+
         AhWsuFKgHKSEDTgW2xVUzLRjT0vIRlcUEvx+jpyAHj4PUPSBPU6ivwWMQCzeJfFzCdXa
         Dj/dvD0wH0vRIJNYPmT/8Z37+qWVsPCbCIjoPUBoFLhRWpxorWEiRDt69vSDn4VBaWA4
         MZdg==
X-Forwarded-Encrypted: i=1; AL+hErHfBKmh+AfIxywT9WtIeTO2wFaIhyVuOTfQqDin+B14o2c8tN4DJP/jnf2esiD1R2ZepCFaqEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DpHcEGRzN8CB7I5/HIsevTIuYQZShTp4Vm01etMALf3LzXXL9
	/retRrtsR0baqOQNQE/h0sBjwkCMxmxdspR8wvzMIXlft+DUWzARgWI+JHQ8RQc+f+kyF4S/ATL
	zU7G5dNhVr9XqoZ9tY07xgV50Q+3PaeeB6vgAUpeQDMEPD4sXeD7i
X-Gm-Gg: AZFdTZf9bdQCdZ6V/J9C15GRziTKMJyL3i7MTbYDy/3S7hvuYKu9EjqnS9vxpRdI4Gb
	o/T4qDINy4Vd1y96bBty7HpdF9oltb6VBODQ3m+MkKiwai8mHOX/ORthbqLNEtHoPYiBj2xMbxZ
	UkStwVj0dnjv39mRzBHqT8h74sk6zt+uiLcbCTny7Fq9rRsElwUILpZLQd0+zo536fmyZG7nJhG
	cPsDH8LZPw6+PFVXDTswDAc4QHNz8LaeTnGw9lcgwZygVow8OFoTvBQdWUQtTfkSjrshoaRhYHd
	PQSLcy+ekaxFnTB6KNDGPweP08LBMtTc8N13/vlHMWMJYPnsFIU04ITYYvvHDlSQ9JQ6dTbvHsS
	lIsE+EDoS/QkvG+gcPGWlDs32XN8=
X-Received: by 2002:a17:90b:1e4f:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b535eb5fadmr8790749a91.27.1795969134747;
        Sun, 29 Nov 2026 08:18:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae59fa2sm19848386a91.8.2026.11.29.08.18.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 08:18:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: iptfs: free the first skb on checksum error
Date: Sun, 29 Nov 2026 09:18:52 -0700
Message-ID: <3cb0955a-5a30-4c85-b032-c9a829131406@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

iptfs_first_skb() returns a skb_checksum_help() error without freeing
the dequeued skb, and its caller moves on: the skb leaks, with its dst
and socket reference. Commit 8579d342ea2b ("xfrm: iptfs: add
fragmenting of larger than MTU user packets") moved this check out of
iptfs_output_queued() and dropped its kfree_skb().

Free it and count the error, as the other error paths do.

The patch was written with an AI coding assistant and reviewed by the
submitter.

Fixes: 8579d342ea2b ("xfrm: iptfs: add fragmenting of larger than MTU user packets")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent. Validated with fault injection:
failslab failing allocations under skb_checksum_help() while TCP
sendfile() traffic crosses an IP-TFS tunnel. Tested the same way with
kmemleak: the skbs leak without this patch (3 boots) and nothing leaks
with it (2 boots, KASAN, panic_on_warn=1). A selftest doing this is
available; it needs kmemleak and failslab, so I left it out.

 net/xfrm/xfrm_iptfs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a18296..24f2f25ec4fdc 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2132,8 +2132,11 @@ static int iptfs_first_skb(struct sk_buff **skbp, struct xfrm_iptfs_data *xtfs,
 	/* The opportunity for HW offload has ended */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = skb_checksum_help(skb);
-		if (err)
+		if (err) {
+			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMOUTERROR);
+			kfree_skb(skb);
 			return err;
+		}
 	}
 
 	/* We've split gso up before queuing */

base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

