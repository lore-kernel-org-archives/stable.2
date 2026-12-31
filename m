Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748947;
	b=kJGpDkmf8B+QvcwMUJaIikafx6XjPZZPx7pcA6Y86zK+Cv4dX3GhvvbsBgHZbIPnUN5R
	 /ZeR87+JuA3e93EEYbUoUeYqZsg4MxaEB6en0sJfKGoJoFCwylaWRvBD+FknhgoKHMaTd
	 SFkmSptKjAnX2q1WuzO0U09NSRKYORH9ud7XCFIkjYHJ0rHW3E05So+uQEobmxrKHnNT4
	 brljMr3W6BZVlPSGMqkWQzNbdB3J14xy32+zJBfCaw0n+5c8PX9om8h3nr56arAjZJKG2
	 Mt638b9mM9ttj2YClV2VlnT4TxNcUZzoW7wpBKXGcpedJbjWt6NBi174YufwRy7p3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
	b=EXkhPzlvs3LF9F5L6f/x655/gNpFQ1UbZaCeDKOoOiJmv4faXtrrmfA11IHar1iHBZGR
	 21dW0In9hSTiw+kHwXKD0TqtBSLoddwaQvnqICzLfKdhDDGKcw2fyHyEacOO5H1j00lab
	 +oalJzahPkd82IJgjocglXjk/DK4kOnhWKbCJl1nK5rMf2kmbnv2yJ+J4c6yQ3KxL54Tq
	 vxFV2XKOsNaOXf/PID601ELDc9LKMreZJJ3xIsBjYbaaPMd/rf9SXnti8b6BINx/K68ML
	 VYI5CddVITszigiWokVTh0+nbHgbBlWDZSFVPJf+o4qB6PVHSxKWY6DnTaF6uT57J/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIUW3zMg;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196AA606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIUW3zMg
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so19528197eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748946; x=1799353746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
        b=xIUW3zMg6ee/0weASgFtqiNByoGT6GP/sgDHKEBVnC9lyxyrA+ErDwlNWc0Gp3PvKZ
         FbOS/JxYE79eI0yNTy558FokURkp62Zl7wRn0PMhWWq4K3FdaNxgUg2fFli3kNPLLS8z
         zGQD9hNgcFeuFejBY2NAy1Y71nkudrwUaufrJ35onmOKKiYn09Wm4QvIRCuPDEo7O3Qg
         yo0a5wkD5R8bwp8n5c+awLVXcdfHJdHA2oWHeARaBLaEjPb+48yZrf7mCF3GIIzzp4PN
         a7q2flVejNHqrJRb8IEHOGnl5Ii6ca0JrJZQswNGSz/iFYRr0a54gQz07uwHgkeEuFmC
         PuKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748946; x=1799353746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
        b=ppacluuoI7fn1FBzeggTr2foemI0H/khRJd/E2nc0fhM2p5rWbcSKow3E701CtXAEo
         rpHtWQC7dxNt8Gg+T4zTJFW+LNUBxFExm420n4YRwo2teWC3xnBvcQ0u1Y5yEyJT3EK+
         /LKOkPiqI6aqzCoDKg0PK5E0Ovb5GyINQR4hFPlYNlyWM51kG/4+Mg9QC1g90UF3fgn3
         3nNnZeQ5RuTHsdXAzf8Er8DbMSRAecVkAc6ZjMlTGtD8ep6wYrDLYvlaqxdH/rwC+kpH
         ZgVDV8OvkUh8B0OGpFmANxLVlcOBtJaOjmXDDTOpv8f8l9k696/zoGq8ty4VeusA12Gz
         XSSA==
X-Forwarded-Encrypted: i=1; AL+hErGcLzrIKX8XmCjc/5eS8k2FGXdYKqaE+83QT/iv3eglXB/FXpUgY3rOLuhbD/07n0s43XRBZRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE/sM8a3OpHNdfUF5/PfQQ6ZE0Oyuy7w3v1x/jnxOnagkEMG6I
	+PdEw/BaR0tKUH1+Yx2JPWiTEqyl1aFte6GHcBicwkbA39qBeQZ8TkPS
X-Gm-Gg: AZFdTZcordF+MFeAZfew/RxUvkF12664KsOhHHyH+Mni0ROpoKbHzzaBsg5+nv045si
	EUMBcbhi/965wran/br8mLRJq5+d1rfoyfb8Fhpxu2enmdd3y15Mn1XCOFVNpkySNXhLDsezmZQ
	CmH8Y7D3uxZLLcxxF7HiEBr5E36aAvZMtFk2KBdX6jLP0LFpEiewTEeB70jnEQziEXe3hs67V2r
	1lHhbMnZUruy7HMED+EoLuh+VPzzUChSgHH9rUoiXqetOzEVrQyKfrEtfMt2Ybetmm3ixDgMjic
	iRRhuRmXoad2Mr+BwxxAU0Ta4nM7NFRqKvkKIXiI/vtdaB6TZK0TN+mRl8GlMuNZtyfPJRxU0EL
	57nmUtCT2TePiqaCAc2d6yOIdkJl8r+vG006/UZnr0rJstfvsq4aQMpKNeNNclOG8DCgDiGYcB4
	CuHGUTSKOQPw1vEnjImxb5ZpC/0EHFXDbauXZqxrzDYrmdI59So23OqUsHFb1FJM+06roU3QxWI
	TQn/BhVJOsMYlwQsF3Gfd6ucVVUWLA7GMfyL/+lLiAgl0S3kQc6h7oapQINT1vae9M/BoylwZJL
	doHQ1cQ27vlyxJsDIUFzy6Gujwy9cqtSWCE=
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr43145420eec.28.1798748946046;
        Thu, 31 Dec 2026 12:29:06 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67556246eec.26.2026.12.31.12.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:05 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] xfrm: policy: keep held skb alive across xfrm_lookup()
Date: Fri,  1 Jan 2027 04:28:59 +0800
Message-ID: <20261231202859.3225436-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

xfrm_policy_queue_process() peeks the first skb from the policy hold queue,
takes its dst and socket, drops the queue lock and passes the socket to
xfrm_lookup().  A concurrent policy deletion calls xfrm_policy_kill(),
which uses asynchronous timer_delete() and purges the hold queue, freeing
the skb and its socket before xfrm_lookup() uses the socket.

Take a reference on the held skb before dropping the queue lock and drop
it after xfrm_lookup() returns.  This keeps both dst and skb->sk alive for
the duration of the lookup.

Fixes: a0073fe18e71 ("xfrm: Add a state resolution packet queue")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 net/xfrm/xfrm_policy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d..fc2389f 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -2915,6 +2915,11 @@ static void xfrm_policy_queue_process(struct timer_list *t)
 		spin_unlock(&pq->hold_queue.lock);
 		goto out;
 	}
+	/* Keep the skb (and thus dst and skb->sk) alive across the unlocked
+	 * xfrm_lookup() call in case the policy is killed and its hold_queue
+	 * purged concurrently.
+	 */
+	skb_get(skb);
 	dst = skb_dst(skb);
 	sk = skb->sk;
 
@@ -2927,6 +2932,7 @@ static void xfrm_policy_queue_process(struct timer_list *t)
 
 	dst_hold(xfrm_dst_path(dst));
 	dst = xfrm_lookup(net, xfrm_dst_path(dst), &fl, sk, XFRM_LOOKUP_QUEUE);
+	kfree_skb(skb);
 	if (IS_ERR(dst))
 		goto purge_queue;
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

