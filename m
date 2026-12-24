Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117378;
	b=GMgAsYFas7xVcv40V7zcSSEs87uh58Lf5rzYd4NElb2I75ll1w3FFnvfmIcxp9u0Yh9o
	 /mAmOQZ5tjyRzAwOkg8eLydjvzx7wD39P9Funr4mhXtFErugEq2HJKmqNYroi+dqWJxWO
	 /5rrbN9/lQWv0RAWVrT4QsJB1rb86RjrzpAaaHNsctkQYHbaomIR8cBsdBPBAB4+z3SPn
	 +g9A7qa1nPFLgN+hp+mlRNtlHxC/EGPXIZsNvnH2O8zUcq4r53pE7vdwM54YS3IIAua3K
	 XlmtiWtVYsyQPWMvS4QXGqmbYUY/FB0me32BcEaZTm1CNaYQzsOA7rhuBFAZBAXBgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IhTfzv9tyWLFuRUZkbO8nZ5UxRgU/MTrMQ+YeiF5kr0=;
	b=TxWsBlUAJvOQ3xmXvm4gc7r7ca1GbNzUS4sMcGIifvLulcXbN1rjZuUCsNytgCh9kBD5
	 umSFRUkm/4Hwi0TYnEuY6GB+x2sqqZsyivYRP9FAvx1Jk8LdfX5dLZieLNWCIkEUg2Cka
	 iaJal3+5CdmzBoxg+XDcHRRw4cc2kBeTPHokgNakMQy4/xqNJP6jxgWXJ2ZLzHfyBRlet
	 nJAITvF1uLXw0qtaGjJV+Qq3dTVDCHrB4Y+GaB80Yfdt8pNxTEMc6H7CS5J5GVQthW+Mt
	 U0l/X8ac3rH89k65GCndgfcrkIZ/FZTbQppi22kn2k0pqJti930TYANjBLt2Ah4tfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2l8xJIR;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B82606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2l8xJIR
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a456f1491so600574eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117377; x=1798722177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhTfzv9tyWLFuRUZkbO8nZ5UxRgU/MTrMQ+YeiF5kr0=;
        b=c2l8xJIRwqKugTJxhgtf/fbAkvnb3aLNl2ul8k7Gur3T5DIw7MeGjPP+gff9KU0R9u
         7cchmK3lmup+JWEnXNppe9+DB7eqflXpINCoMITx/1FdwY1bVhJNm8XTrpNVtKSaAuK+
         +HdwEPAjkivXBzunWoDTSwO3gp9ErMtGy7rdm43FX5OPs7ZKhvLnH73Bzyyi0Ee8Ro1u
         jZ28PZUhAsgWnmTCo7D4dS8r1xe+zCj/XqRZfSr/uYwNTFHfjvH07HT9mAb0EouheV+Z
         q4wPDtHGVBnlSFwrlrhPxZkQfJoTsw0EpZ/Uo5YKnBKoiYAm2u98kDqFnbtARD0YGm78
         CsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117377; x=1798722177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhTfzv9tyWLFuRUZkbO8nZ5UxRgU/MTrMQ+YeiF5kr0=;
        b=Z2v1CNNRVZnC8dg2H4cU7PaqfdS6JFGF+BVEWJHarK5/ObBAbfjL0l5SsMCTi85iA1
         yrHlAGUGZJmtn1xigQaxxqpb6wLWQhawqwVIMIADT8YVzhmlshl7UxA8Vu4TFm146F9t
         riweMxB3Ke3P3UdC+NRjiOdgdMmeV/36orc80Xh+gg6SzY4yyctzstHm9JgFksybkXDU
         +l5lf9So2xM+woyaJvin2T2Kc0HMhT2Cv6fu8GazbW8AnRHw4jNrBi+uNgG3tDYb3oSe
         BUMFkUAfJycSLPkkEJb9XwWGSP+JwQdaEcuoy2/HGXRL1Pe2ANE43ky099DBnTPv9ZKO
         8tJA==
X-Forwarded-Encrypted: i=1; AL+hErHFnW+EA2KzEf8kkxO5kNp4YBxnhw4+I/tLcAJPOg8q6l+k1AjpHKp+JbAdZtKwd00pdeHUFfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWoVrYVIwj09Hq99zdHhdL2MCBTGR7MZ7o7484aIKU9hrvmVhJ
	+v4dZbReSwnIyFPeHW6mOWNKSkFE4UQktHmDnNQcW+glnLdXe1g+T8GM
X-Gm-Gg: AZFdTZfFAyIWYjS8YhuXTRS87XsQTLWhQERmJ4TcyrJcEiVVcDR/hjNYNeGELgWHqhX
	G/zaLzODlOVM2tWpzL+ihHHrx7KraC3Xza+/N7LL682f8AKacgX1tKjudlh0gZ8LeaMB5eWDgda
	ePwhD/ErckeIGHyZXLb+JxyMABAGS79JwyoBRbAMgMtIFZ1+arLyRjMiuG54rk4P/rKSie3gB7r
	oz23XcPzvp4h9IWe0pu7wSmjbwpXTiov3s3NLNcehxsrSfmQIhmxGzJqZ656X64FggZvIjtcdGq
	q2tRkwwESx7dwlRVATGBJlXihqmzmgni4zLiG21RadiX6apZK5ezyMDf+XFSwlaGgK6chPHHI2O
	YBpDbFhnXhP6rHAF/HTDepmX/ElrOffxtYVoIB4Rw6cxmuOWt+t4hw0P37vx7BqXTzdVICl1puK
	eS61a8F/QgdcRXDxlbwC6lbgf/RJn1OZGstrjxIFOyjbth6I18RmEw7sj5Cm52jLAq46Aj8EBN9
	LKprn3aC4sfk/g5z+vrIj7m/WyBPdIT9Izt53uUtbvzrDH5s+DCyopRJwxMu2fdcZANmKzCHk+D
	NOpc0wjaoq0Ib3QsBxbiQ8rZm94XdJD9ehC/9vnYEOyLbq/vbLicnmxUzh0tbiZP8B9PDZ/m2ju
	7klF59wczh8EXFQ+50wGxy68=
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr11959363eec.18.1798117376525;
        Thu, 24 Dec 2026 05:02:56 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm7110923eec.12.2026.12.24.05.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:02:56 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] udp: derive tunnel GSO outer header length from entry mac_header
Date: Thu, 24 Dec 2026 05:02:29 -0800
Message-ID: <20261224130228.2545831-2-bestswngs@gmail.com>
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

__skb_udp_tunnel_segment() calculates the outer header length to push back
onto each segment after inner segmentation returns, measuring from the
outermost frame start to the parent skb's current MAC header.

When a UDP tunnel (e.g. VXLAN-GPE or Geneve) is stacked with NSH in either
order, that span includes the NSH header too, even though NSH GSO already
restores its own header on each segment. Pushing the NSH length a second
time can underflow skb->head and wrap the 16-bit MAC header offset, causing
out-of-bounds header writes.

Calculate this tunnel's outer header length from its entry MAC offset
before running inner segmentation.

Discovered by Sashiko while reviewing the matching GRE GSO fix [1], and
compile-tested only.

Fixes: c411ed854584 ("nsh: add GSO support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/netdev/179809259157.179043.1785032580392231265@kernel.org/ # [1]
Signed-off-by: Weiming Shi <bestswngs@gmail.com> 
---
 net/ipv4/udp_offload.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95fb1..f6d29e82370d 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -241,6 +241,9 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 			features |= NETIF_F_HW_CSUM;
 	}
 
+	outer_hlen = skb->mac_header - mac_offset;
+	udp_offset = outer_hlen - tnl_hlen;
+
 	/* segment inner packet. */
 	segs = gso_inner_segment(skb, features);
 	if (IS_ERR_OR_NULL(segs)) {
@@ -251,8 +254,6 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 
 	gso_partial = !!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL);
 
-	outer_hlen = skb_tnl_header_len(skb);
-	udp_offset = outer_hlen - tnl_hlen;
 	skb = segs;
 	do {
 		unsigned int len;

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

