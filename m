Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729728;
	b=GJ8G/+HWFT2HGwAxVvTD1IHZyNDuI1QAdS8x5RQyDnF5avEt1tr82+geHpB9UZn885UA
	 TiqEBu6B1DYD0ZhlRaITEQCY+z6WhKNt0y/HJDvPwMH/Gy7vrzwXKoVd+1vm6dw0WO9pu
	 +5aSF+DbHK6KCQ1U7BCu+Wx1C3D8U2KWDsaYEfMf6NNNluLxFL6fxBihhD9cJl3CYEEgx
	 SKj6bs9+yTh67fJfQnb7xMjhPsgISy9aTWSWjf/JLFTj1ie9gAT3wqg3tnVUci3YwnmsI
	 G7PgGh6SLl/dLuZq5sHivbX8bZgrQIibcOMP+oxi+erkTWZzXchL/JgWdpglOn7Gckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M5a6kjv/ESg9A0uopHYkP0dtUli87pwjILt0i/Omjyw=;
	b=efMUfVEvKbDOEgyDZNveHSCAVwiFULAJqjx53WFUHpCqWDlT9iSKVCj6rJSIMVsEEOwc
	 lbA/eaOhDxeMEP5Z7JrHv1m2KnHCStbWowkDhtEJc+luYDAQVYZa4g3gs2JNeUx5ah+00
	 UGRFz6xKro9XjheSLOni1sDGidwowHwqAPrJ0gudQlynntwNa19Qg+ad4YAFxN/8J5rWj
	 M+/6vEt6Fg+0W8WnUGC3Rv7/50UnoktRgwHujlX44sDTGPWlTi/aYjtEdKOsLalTnrpcU
	 jMgPKI4WfG5f31xb7i2QdbVanIP8mSlAW5dQrGm/drwBmfbw5V+No9KoIxupUXkZKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQTKaIKO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4B2606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4B2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQTKaIKO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce28383aso4992704f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729725; x=1799334525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5a6kjv/ESg9A0uopHYkP0dtUli87pwjILt0i/Omjyw=;
        b=jQTKaIKO1Cm9Iv/6fxQh9PbigcngK0C6kkTCPD3mhl0by5wWQ/pn2egG6et91S/mnm
         V9AFZGZaKiVJjUMHzq/rdaDE9UFeXCsQbyhPgnbfbA1e/SP/lodtb8nVGByWHkIolSPR
         12ZjQ7KuIHMhlaytjc2cJDjKGvoWJFj+BqgdWTTIO7lpqrdnnDRiXEdCTXIs9A+iQMVH
         T/noy2rW3w72z3EY5eUY3lDZ2vWwHYWRtzuqZBJ4HRGFFly8aCEmuseDAs/5KKDsPzej
         RJ8CKMFwdYnZD3IT4PidHfb9CLtjX4fDGcq2ej7X0ovqBFftWotFBnOTU3LSSNlbIHGh
         XOFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729725; x=1799334525;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M5a6kjv/ESg9A0uopHYkP0dtUli87pwjILt0i/Omjyw=;
        b=Hke09WuX9nY/0v9bSZKPiNzz7/QtmtEOvLWPIl0Y/fbykkIlC1Z91ADs1xo+AJ51HG
         HTyr7vnzxdwxyJLxY1YEQeCa8Nq8zO/807bPt4I8g/q1RHIOZvCDz5AYlBHdpZc223+W
         xC33A2OxQE2OX3AOsuHz+qyNDLmHmaZDuqvXmblRM8HEgqKQhMIE8n5SZoy4DhzemCTG
         TJXT7tcYH76v6G1eF+k/1JrIHstWM6eG8WW3kkb/Kbop2P2GB/3M3T9Ph7pDcJtP6XW+
         wPqu3OwRAmsDk9Ly61Ino3iwKRpbpq2A23bjIl/5xuZylMvqEzHlvoXW59CxGRrHiD5l
         0DLA==
X-Gm-Message-State: AB4q+uEHxMjU4Kd10Lwn7ARGvu+wnIqdjnV2CQV4rInxiqp54TnD+Ut/
	ML4vcIDloI50cmkRCzv4rHMtGKnK+0ORf8b5wrFcUkj/Zj7IT3IS39J6
X-Gm-Gg: AZFdTZenZTqvrV4I9WOzyPFyoTmS6dE2yZjWRm3Yx7+d8whnU4z8+EPAakzKDuVci/9
	nP5eAbK0VV7kFJYrTmXgJI7zwlp6TtX1otGan0aj1P0DF/rjEWNuxJJ5onM15X+4WtmxzEJGS5m
	MKJtGmcva4HuRxZTh/sLdFpPV7XrGv5B8y5GK3iR1f0wmimMgnuSe/qWNVvz4ZYiva1NVC5ldfj
	/sTPUXir4JD1ZEcGpVOxuHjL01Iu/V4cOXGJLAUwffKhI/RVyW5zwzx36fflA7jsaWwWpPmp8O8
	aYkVHco7S8TXfZbrIic/vyIEgM6MtsVKanpxNrNSmLoKslIOmgzvf80wzS0rC0aW/5HgYDcpkbE
	8fzP9IhTWmAorVq/p4j4GUywQhbP7aUhnKYudGpVDd0eMGSu5QAauPW4SdY/BxaanPI34mSNcoM
	jMl2/bpnkZoD/9ELgvoVQ1MxJSCHpbumkK2Cg/hQ2FWvo8Ug3CgM9n2YdMUTo/okkfui6/TNMaM
	/0qQE8/qKCb4MjAlXwoKdmb4Js0CNs+PcGaIgDlfoVYKKBj5lzJj7Z73UA3EjVa6gSepo5MnSzI
	gZXq51VkcH9B0b4C78PcmUvyeoM2O4gEZC3tQjspTnFwa0bgPbndcxQu2xcVUDE5OJMehw==
X-Received: by 2002:a05:6000:40dc:b0:4f1:5e3c:7eea with SMTP id ffacd0b85a97d-4f15e3c8767mr31619417f8f.51.1798729724883;
        Thu, 31 Dec 2026 07:08:44 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm82982642f8f.56.2026.12.31.07.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:08:44 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: stable@vger.kernel.org,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: ipset: restore lookup key before cidr walk retry
Date: Thu, 31 Dec 2026 18:07:09 +0300
Message-ID: <20261231150825.382864-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mtype_test_cidrs() masks the lookup key in place while it walks the
prefix lists.  When the seqcount check fails, the walk is restarted with
the already masked key, so longer prefixes are missed and entries for
the network address can match by mistake.

mtype_data_reset_elem() does not help: it is only used by types with two
networks and restores the second address only.

Save the key for all types and restore it before restarting the walk.

Found by Sashiko. Tested in QEMU with 2 CPUs and
a hash:net set that holds 11.0.0.0/8 and 10.0.0.0/32. While one CPU added
and deleted a /16, 38 of 42900 packets to 10.1.2.3 matched the set,
although no entry covers that address. With this patch, none of 30100 did.

Fixes: e80456d79ec8 ("netfilter: ipset: remove need to allocate memory on delete operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: loop add/del of a /16 in a hash:net set with 11.0.0.0/8 and 10.0.0.0/32 while sending to 10.1.2.3; no packet may match.

 net/netfilter/ipset/ip_set_hash_gen.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 9fd689085ad5..a849040625a1 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -1501,9 +1501,9 @@ mtype_test_cidrs(struct ip_set *set, struct mtype_elem *d,
 #ifndef IP_SET_HASH_WITH_MULTI
 	struct mtype_rht_elem *e;
 #endif
+	struct mtype_elem orig = *d;
 #if IPSET_NET_COUNT == 2
 	struct net_prefixes *nets1;
-	struct mtype_elem orig = *d;
 	unsigned int seq1;
 	int ret, j, k;
 #else
@@ -1558,12 +1558,15 @@ mtype_test_cidrs(struct ip_set *set, struct mtype_elem *d,
 	ret = 0;
 check_retry:
 	if (read_seqcount_retry(&nets0->seq, seq0))
-		goto retry;
+		goto restore;
 #if IPSET_NET_COUNT == 2
 	if (read_seqcount_retry(&nets1->seq, seq1))
-		goto retry;
+		goto restore;
 #endif
 	return ret;
+restore:
+	*d = orig;
+	goto retry;
 }
 #endif
 
-- 
2.43.0

