Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142280;
	b=wGkH1SqQxsIJyTsUp/we2hT0S/ov+pkrhMI5lgtMDeCK9FDE0fy1JyOXCsvnpL2E0HqQ
	 ikh3Cqyfo2GHoy+ZfyICVQ8Wx7Iq6a3AjvPr+8vcsNJiraz8wbxlA5JebTRGj11vdWsbE
	 XnkjGQNT5qOE1vrLbMoExcuhN+NMQlCmOlChocnHvhN2KioxchBgKmia+p+Yetza6uX7o
	 FB/NV8nR0Hv6s4YLzLDsZv8KgZGTOfM9L7plvPP5EQhwMq6XqIVLq2RBY89ykBUn++jNL
	 tg6TmvCRzcFDouN2tuDyVC4p/RzDAqZxaM//Gonn95kfpwyBa5qBWRAG3XMYcea6M5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B0K+ZC4PLgFvGBuchNmNhjb7HhEGqoav6NrkDZ4caDU=;
	b=YxF+cvH9GGy44D6jNcUtEsU4DfgZDJ9mKarjtT1t5/sqUqe0UfwJlOJw4UX490ZIMi8/
	 XmHS1gj+W+7br5ys6lhjUQQVkEhS5SBnlPlElYQSp5PbU7jWtEKT9eDlNbUFr5mYZ8CJZ
	 Vk+oaCG+MSlUY8w6m9FwOCaLlw9k9eNyxmMtEW1t0fYq2oe4nPyrU1+kHFwKMq70Lk7LM
	 l+SGu7Qwc+ptDHRYiI//7ANWTAxbPdOTtPdc+RumOtbGbaaf1ryvy77qJA6htPlugO8ZE
	 IN+sWs6Dz/acHtQJ/V+aB0LUKLRvK97q1Tukz31NCJKGUXjjwo4/9XECsPX7NpWPiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NT7+RNtq;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A684606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 19:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A684606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NT7+RNtq
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1c00498b961so1205797c88.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 11:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798142279; x=1798747079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0K+ZC4PLgFvGBuchNmNhjb7HhEGqoav6NrkDZ4caDU=;
        b=NT7+RNtqZ8cnsi4vhOwdoNUHtsA3KCO7w2xSEsyrtZFEDagQRDgO+2/I+g2E3Noicf
         FxeqeHqbEGSIu+dS36B0xJ0q6I9I/cS7gIbp+m/tcskUJbXbSgkov0P2Q+mON6KziGHi
         Fxx+Lsl7HgOrKOpXEXJ0J9odrE3Zo/2g7QGT6KG3HX1e6OWBfxBIXgyYx5iGa8ym/eoT
         KzGgk/dVqes3QOdmyEdbvuKvgYFrm2YkJeZPug/FNpr1ET5zE7rJspl3YFSj91kQCwvu
         Z07FQD4L5Q5F60wHDh16IoFhWBmAJ8AAYMaN2kyViO7vgCSqj+iLZZ0i9g2DDHqIQVCx
         MSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142279; x=1798747079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0K+ZC4PLgFvGBuchNmNhjb7HhEGqoav6NrkDZ4caDU=;
        b=pY5GdrYB9B35BU2COYxadGFgmUglRMTpdGgZBerV+zWEh+htQy/eCiP3IfenPpxwJd
         hSp9EpSiCKEu+n8RsnVdai+MBSnq+OJ2lhJlfIZ9siYGHTeS7cSBD4yAX1jITyx3xku0
         jez8ylbhQydy73KrgKI1mG7C912ISbBP5Miql3b8jWhMPHNkbxgyda5CyNWBM+VVx69U
         cga3Xfm3+ZGXDJEPbOD9bRY9ry4ATQwymjChqVsSLPw9LkKr7THc7tI4B1qxZ5UJOMIs
         pSghFPRNdAQdci74il83kQc6rmXrPejPJhMYatWLS2gWI4c1weJFo4ZzU9kfs1JJBQkI
         8BsQ==
X-Forwarded-Encrypted: i=1; AL+hErFVvV4V6ncCYmHfPxi6vMUgxfWsMNgeuZT3OnoR1ZnUyS4rE7TS/CWYNYBKKsGfKbxOtYSXrhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkRel2Ama7+arVUKf7Y2Zaz/8aGfkttgWSc1o001tniMRuoQpn
	3SXm5RoWBIVyniK8iQAX+Njr8Fi1FiW9AVBopsoOxINShkUY0YcXxo0L2//89Mxodw==
X-Gm-Gg: AZFdTZcVnm7RlchgLSaXWtw/YxdKuLgwjH+uWcoOt7P/VQA7myj/NK1IvBvgW64qZ2U
	BNM5mTN0icu/rwOO+XLOaNpTVk2Usal4jGLVodedvO59e4ZACV1/wXdxZV8cKEpipJC6UIXfIA6
	vYeFRPzDX1Dtg3sUH0HCah/KbT20H+XodIAL8OhImp555Ik462gdDQ8tnx1AGlZuZ6HYEjDevkx
	27QaBZR2Bs6BStH0XfXM5cSgSaAdBbNIZJo/LS+OPgECfS08seZsIA605hxP0NvyfqUPk73otcI
	EXhanGfGL2FMqzWU1c2wJk5IAIpEHixYown7onNqr1zYyKfOzSoSOjflBR2R7FQLVV9/yPRqpGY
	IcbVru1zMG3MkSYXXFihy99/huWJtt23IRqOJC7PkFfSAeRhmXn8zI+wclamMwUHmxZSRZrk3PY
	VEz90brSZ4paiw7ZFAYNMcRdXb8JYMN5xRix+WHU5eFZNFoFY9sj5IPExU6tprTQeNIswBWbxfz
	1jDV2drxgKmSeeUopstjdhnD0mUNa/56zthak3pLCq+aymoE/feXQ82+pGfjwNUJNVEcBOJWTmu
	IkBBTy7vfi/EY/ZRhxbewSt2kug+dhHrz4hj2luN+/56VT/n74wjHRRlDHlh7r8J9AVW3tWtBmb
	zxotZdiswHPk=
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr13378772eec.15.1798142278267;
        Thu, 24 Dec 2026 11:57:58 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm57340590eec.6.2026.12.24.11.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:57:57 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	co+49f83d0dba7b6c2e@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_tables: skip header dump on negative network offset
Date: Thu, 24 Dec 2026 12:57:53 -0700
Message-ID: <20261224195753.3825204-1-xmei5@asu.edu>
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

nf_trace_fill_pkt_info() derives the NFTA_TRACE_NETWORK_HEADER length from
nh_end - skb_network_offset(skb) and passes skb_network_offset() to
trace_fill_header() as the copy offset.  skb->network_header is a u16
offset from skb->head, so a device advertising more than 64k of
needed_headroom makes skb_reset_network_header() store a truncated offset
and skb_network_offset() turn negative.  The subtraction is unsigned, so
the negative offset inflates the length to the full
NFT_TRACETYPE_NETWORK_HSIZE instead of underflowing, and skb_copy_bits()
accepts the negative offset because it only bounds offset against
skb->len - len.  The attribute is then filled with never-written skb
headroom and broadcast to every NFNLGRP_NFTRACE listener in the
namespace.

Skip the packet-header attributes when the offset is negative, and clamp
nh_end against it so the remaining subtraction cannot wrap.  Return 0
rather than -1, which the caller treats as nla_put_failure.

A PoC triggers the leak on a stock latest upstream kernel.  The PoC
subscribes to NFNLGRP_NFTRACE and dumps the attribute, over a netkit
device with needed_headroom 65535 and a plain 36-byte datagram:

  NETWORK_HEADER[20]=4500ff78c3c3c3c340fdf4fe7f0000017f000001
  NETWORK_HEADER[40]=450000243be5400040fdd7e30a0909010a090902
                     8088ffff808380218088ffff408980218088ffff

The first line is a trace over lo, 20 bytes, correct.  The second is the
same datagram over netkit: 40 bytes, of which bytes 0..19 are the real
IPv4 header and bytes 20..39 are headroom the kernel never wrote -- here
two intact heap pointers, 0xffff888021808380 and 0xffff888021808940, from
a freed io_uring buffer table recycled into that block.

Cc: stable@vger.kernel.org
Fixes: 33d5a7b14bfd ("netfilter: nf_tables: extend tracing infrastructure")
Reported-by: co+49f83d0dba7b6c2e@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/netfilter/nf_tables_trace.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_tables_trace.c b/net/netfilter/nf_tables_trace.c
index d85b6a2fb43c..c65187475f85 100644
--- a/net/netfilter/nf_tables_trace.c
+++ b/net/netfilter/nf_tables_trace.c
@@ -145,8 +145,10 @@ static int nf_trace_fill_pkt_info(struct sk_buff *nlskb,
 	unsigned int len, nh_end;
 
 	nh_end = pkt->flags & NFT_PKTINFO_L4PROTO ? nft_thoff(pkt) : skb->len;
-	len = min_t(unsigned int, nh_end - skb_network_offset(skb),
-		    NFT_TRACETYPE_NETWORK_HSIZE);
+	if (off < 0 || nh_end < (unsigned int)off)
+		return 0;
+
+	len = min_t(unsigned int, nh_end - off, NFT_TRACETYPE_NETWORK_HSIZE);
 	if (trace_fill_header(nlskb, NFTA_TRACE_NETWORK_HEADER, skb, off, len))
 		return -1;
 
-- 
2.43.0

