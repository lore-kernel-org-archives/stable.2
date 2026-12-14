Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239531;
	b=KoJOuDyPNDUmXIhk6Pzqdrl8SBISkBOZHs4nOYW4Tz1ulEEXCGj08DN2K3xZ0cfYOio/
	 OpyOyiGj48z1Yg0NjNTZQSw7Hn5gEYAp4NfUJ+6dMPQGjkVcn9YYaGVHkEnweokgpY4Fq
	 hk1dUceLl8lqkgc/1VxIcL+SfqgLt2aZq+EGaha4xpF1J2X1LuZMOmrq/dpuQvblcBV+h
	 G1vPGEUW52etytyjYpHgBS+Zo41NOEMhRRMO2DlJudp1YZa3jzUZcBLJe65+VGdBttBdk
	 OXxuwbuB4dWx6VL66+axTgAb9VFTEvoOzUOx4XHYL95T2BoHKhULkq5TKmC5ykiatRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239531;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uBIaYdMuMjbLmSO9uK5uxbjl3P2DBamlaH9NsMl3EXU=;
	b=eYQX3gJl9Bd11WcASxAK4v7zQVgDwTuvomj3OGVFrtkNFhTsH7W5K2dzZduy5XrGyTrT
	 OPLQpmhqfmFgvCpsoQJA+RtQUAsK+hs7cMchmEx/6KFxyltB6QStRBz0X+LW4YskVleuS
	 ZtlGdO2MS9/KaJlGA0CmK9Pi320+rd6kaYWY/1LMv55i6XyyHmjsW/W1+vLE2KBRHfEh4
	 Mr3rsy9QM7W9hPBFlYv8yVNGGjXXik0R03SFpsGBqb94nY5m+YQ3g1IUbUtEhJ6SY+oVu
	 xr0sjCjaTM/tbyokbx638ZbJ9AixaB5jUsZFMAhoGgbVLf6tNjXG0m/lG7g2/h1ctpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gyHnhfuk;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FBF606A688;
	Mon, 14 Dec 2026 09:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FBF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gyHnhfuk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797239519; bh=uBIaYdMuMjbLmSO9uK5uxbjl3P2DBamlaH9NsMl3EXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gyHnhfukbcxcSIGu6q5/l2OuPFr16XcGzJqlTVX2K9UwzUEhvcXIV47pqRm2oG6rg
	 6INKiVJxFXJe5OLolMJKo50LLZkpMg/7hKE4J2Sn6JSqKsAYT7OC6ouHzod9m/CNGu
	 aybnctLGpKhTVOS5igzioTHuzL90DjrQuzNJi1wM=
Received: from kyz ([202.108.31.47])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2F708A01; Mon, 14 Dec 2026 17:11:55 +0800
X-QQ-mid: xmsmtpt1797239518tdwwejfap
Message-ID: <tencent_DADFAA718BBD8FC3999352E0425323411505@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeAgQEhxhIkiZT14eX1TOZwXKBWMDrUzM+Z4KSP81he3Dkzi+1R2
	 ehlWHIDjqX2J9NMApVMT+vQz5J00OAZnPOoE2OgbaNPlVgjDtwZt8Lh09Ar2DTSa7iEQjLbEJKBt
	 kK7JXp9M8JM21TS0cVi6QK0FWTREiayGDFhpajhHgHDr+TydMfA7I0jYa7flT7foPtyC3w0vHtWG
	 a60jjgBlrA+CPVO8II6hSm9wWMifnVKn2Rtwr786m85rmGVUt4BbzDPFAhhwuQ72YAySr05xGL2B
	 nxO5Ph0tw96qTh489nDPnkG5EWBBe4/HMVR/pJqZCmuG+Dn3T9MFaiZYLFTpRPCCIHWHobCwtUD0
	 +kboYRsPVitkbpA2qiAJd8riNRuAS/tZmptiN/vE3aIAGNR5GxOlSzGo0OWNzyqT2vXQATN57d4U
	 5eaFgn0o1YwqhDoT147NNav/A6ZLhl+UKbBHF07UhC6xMXiwYkyaZWsuEhuvOQd+CWnksjxqW7Rw
	 cNaWU4UTYG1h5ogYIRzsW+Jiyu3FePHa3LZSTZA/r09l+DuI7VPHEu/FEzYKcMV2VcFtZZJruh6T
	 3zfzn68Kl/lTXsYfRDcCLOODquY+5glsOEMc4EmW0nPAiIzW3xPj1+lKjFXjf2RrR+/sxAVmBPeM
	 kOoeFYTQDgm+yMsDpRK/UdEofz7rN0FlW+qZuJmgQuXptE7H48U1egEhidkOd76s1X/i41hq0aFx
	 f4byrcD7GNF0pRq4E1bL1LN55M3EPnFal13qfxDnivcNtk0T2T0JG909+fEeTzrCMdUG7Oz9oAJc
	 TeQmuFE2XWJ3Ed/20rS2bSGrYklnzBFUoA3NahsiUxhn6zf94EFEpR6Rtf8rq6z1WniSkUr+QZg7
	 EEUlNF17nWDEud88MJI6BXMc/8d7pwO7xJMvH94hW6K5CTbw5pEIPS4EPzl7EPCnWf8rD2UHPnXb
	 hvGq4fg2CR78arMxsQaKzuBgUyPB0CyWzMXE1RFDX1dXMmYPXlThQiK4NOLt0jZrVr8mZWIxzWe9
	 RuyB+WJFiYUSvZjQshHbfaUs6Ewmo=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yunzhi Ke <1578597627@qq.com>
To: andrea.mayer@uniroma2.it
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	stable@vger.kernel.org
Subject: [PATCH net 2/2] ipv6: sr: check destination address during SRv6 HMAC verification
Date: Mon, 14 Dec 2026 17:11:54 +0800
X-OQ-MSGID: <20261214091154.1018-3-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261214091154.1018-1-1578597627@qq.com>
References: <20261214091154.1018-1-1578597627@qq.com>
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

RFC 8754, section 2.1.2.1 requires HMAC verification to start by checking
that the current segment matches the IPv6 destination address: either the
reduced-SRH D bit is set and Segments Left is greater than Last Entry, or
Segments Left is at most Last Entry and the destination address equals
Segment List[Segments Left].

seg6_hmac_validate_skb() only recomputes and compares the HMAC value.  The
destination address is not part of the HMAC text, so a captured HMAC TLV
can be replayed with a modified destination address, or at a different
segment, and is accepted by both ipv6_srh_rcv() and the seg6local
decapsulation paths.  This defeats the current-segment authorization
provided by the HMAC TLV.

Linux also does not include the HMAC TLV D/RESERVED 16 bits in its HMAC
text (seg6_hmac_compute() uses a legacy layout), unlike RFC 8754 2.1.2.1.
The D bit is therefore not authenticated and must not be used to skip the
destination address check.  For now, reject reduced-SRH HMAC packets
(Segments Left greater than Last Entry) instead of trusting the D bit.
This is a deliberate conservative behavior change for that deployment;
non-reduced SRH HMAC traffic is unchanged.  A separate RFC-compliance patch
can add the D/RESERVED bytes to the HMAC text and re-enable the D-bit path
later.

Add the destination address check before the HMAC computation.

Fixes: 9baee83406d6 ("ipv6: sr: add calls to verify and insert HMAC signatures")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 net/ipv6/seg6_hmac.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/ipv6/seg6_hmac.c b/net/ipv6/seg6_hmac.c
index bd2704d4c..7d393ceb2 100644
--- a/net/ipv6/seg6_hmac.c
+++ b/net/ipv6/seg6_hmac.c
@@ -207,6 +207,20 @@ bool seg6_hmac_validate_skb(struct sk_buff *skb, struct ipv6_sr_hdr *srh)
 	if (!hinfo)
 		return false;
 
+	/* RFC 8754, section 2.1.2.1: verify the current segment.
+	 *
+	 * The HMAC TLV D/RESERVED 16 bits are not part of the HMAC text in
+	 * this implementation, so the D bit is not authenticated and cannot
+	 * be used to skip this check.  Reject reduced-SRH packets until the
+	 * HMAC text is fixed; a separate RFC-compliance patch adds the
+	 * D/RESERVED bytes to seg6_hmac_compute().
+	 */
+	if (srh->segments_left > srh->first_segment)
+		return false;
+	if (!ipv6_addr_equal(&ipv6_hdr(skb)->daddr,
+			     &srh->segments[srh->segments_left]))
+		return false;
+
 	if (seg6_hmac_compute(hinfo, srh, &ipv6_hdr(skb)->saddr, hmac_output))
 		return false;
 
-- 
2.43.0

