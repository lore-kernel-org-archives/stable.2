Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843504;
	b=AbkThUMYK/hKQ2ipW8GpnnkurGIZ8XxRfkZ9w/tVEezdpg1ri13I9yyC8t0DTORgDTSI
	 asiKB22sWq9JEEwinkmABz/pYCJEfIMe/F1qfgXaNGZK/HYM9+HJ5+Z0MRFHSuThd3h29
	 PqPNad3Q1wJWEHySFus40ti5Gw3bWKrHUVZp9b6oeAz8qLM0QqhmxwKvuM5Te9xgNOiTO
	 EKYPbBRxfwvX7GelEWm4toB2EABN8ZWH/MmXR08ZZznAU/SWMrXIciC7ecGulcfn5c0yI
	 IWgVnWA97Dq15W8P4iFhehSzuwLCnaE0kxWQrOyprPZJzXqWzWOpKOeFmaO1g9sSA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843504;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K0gPr+ub8AXkkr/CBgGtM37Ef60j1sAMYDAuL0kLno4=;
	b=zc+UhYUQEXwe/BfcgbeM1sYLxlLIv/WY706sPZ1IaQns1carJR5LJMgnmvgn9OaZj8z4
	 8MDg+ZnRf8ZlnjFufmb3gmJRgFA3weV58Onk5MJ1KAGK8etSdpqs0Q35j/pFZ/DTtPkFV
	 SwN/RbTDciF6pKhr8rc+1pf/ND9usxkHX7+lsJBJJpuzuI41F93rNt8CXuM85k26NZvbY
	 dOh69vTVYUOxUnI/NjXUED3pT2EC0Eyg+gXzD+u0BQympn5tHO7LtksvCd2LgTcCzDlMr
	 cC1Hbu/SaFFZY0GM8/lA8XjzenpjAQYJEIw1q8Ixa9fz+euBTPO2h6ZdvI/4J4l9h2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ko9oUeOf;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48530606A31A;
	Mon, 21 Dec 2026 08:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48530606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ko9oUeOf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797843498; bh=K0gPr+ub8AXkkr/CBgGtM37Ef60j1sAMYDAuL0kLno4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ko9oUeOfetibBTW3IcHqcR0nwkRCaRQKFMArWzbSwFpxCLa1uWcZqgofTK+7sAo8l
	 BGpqeoKTvvIOqFSWoMas4EJA9g/VuAVLeuzC/cNxjb6SS8tHNt0UogS4mwaB5F/Q/i
	 PdEzxR2iJXmr6XyZtCaDL83q6zaAqV66GMc+ufCU=
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id E8DB7685; Mon, 21 Dec 2026 16:58:13 +0800
X-QQ-mid: xmsmtpt1797843493txrs9z0gu
Message-ID: <tencent_EC3B3702B07B71E471660BD4683224ACE20A@qq.com>
X-QQ-XMAILINFO: MyIXMys/8kCtLk9ECen5yrqgSokmib3iXOS1zbmEkGoZ29RKhEc7SKsXagVBQg
	 9q75pSv56VR8NmTJXEbIfmOOHB3shDKRh01z/RXnlYGwFht+kNhhlaheuMbz4WeTHhp6IBEOBHdB
	 2DoAw/L+MHoEZrzp9Sb7Rzg9wiL1FPl8qgo0jkLH9OQ5Km5iSq8MDA4J5y6COzweYOIcuogk/OVn
	 7ewzIdtscD5Cly/3/XLRAwG2XKHyQBz9hkgA/6ACEDaTVYXc9SfkRcu6i9A3+x1zg2i2yelQtorC
	 jkH1BIERrQy3RF4TdCkrcJo6zTFaWaT5f2HmeluI/iStsdlgZnXvsJScRbthnsK2RWBZOPkF37Wk
	 O92N+sf4RvrQ9MvxXIbsLm3osU2MnfQE4i4Otan9PrdmWEUX9KXP7CeMn2s+h1X0IK+sbpKuCLx0
	 QFXxH+pp4daNG6gLoDUPWLxj5vMSxrK43bWYOok87jvicNam24fRzd8JPqhoeBcfV82I9JKE8OEn
	 VwEfhQrj6YKnrE3woiNYtRdjKdI0HdDIPRjqRg+l775fJgab1aZpqbCgLNfZBQstu64tNy9nvRw3
	 pPVSOc8FRxjD0W32wqbZfFaOLuP6MA9ukb5dU68d47k3kmYIe/pLU6ljht7xYzZQuGJtDt/2eYY/
	 zI8M1PZLogkvl8G6g05/KMjOja3OEh8Iazk9LkKPzkRseGwvVa69SljWEj5yjV6FRJiH5K8UzQOl
	 VbOQlvAGse2WQmqp0/Jyxyh13ewhSrW9A0F/2heSEF3HvMiISMqrz41K4y16Dt4p63cTfhyela67
	 ZaZhWEylcTt+5cljMhZz9Rp4Cyc1OlSVh8WIIjcJ9EgvpAuBJCs+tVcHxPCmixkWoSZnh0GnKzX6
	 6L8MdlE9bB1qPc+OAYhG9tZp0SLFk3fwk48R/yZjwQVcSm3tLKiA2G6PSIVO6C9YZ2EyPCwkgKqa
	 uSSKhw9cmHXOsEOt0H5fKfPWjVQ+LxV36LayXgTOKWzxoxUiN1kvFUedMyA1KJF4JkuLyEN1NcC6
	 4Q3/HHTNTeqcg+Shu2vMTxnzvS3j4SOFgNTkaYwRsyyRsPoiewdb60nQ66bY5zO2IqFpmWhH1aVh
	 akF/WGcULYNRbKWroSSOGvXoP66kQyvjo+V6FR4g+e7eswjLQZw9YWK9PRHA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/2] ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks
Date: Mon, 21 Dec 2026 16:58:09 +0800
X-OQ-MSGID: <20261221085810.1105-1-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261221082818.221-1-trueringeni@gmail.com>
References: <20261221082818.221-1-trueringeni@gmail.com>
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

RFC 8754, section 4.3.1.1, S09-S11 requires an SRv6 segment endpoint to
reject an SRH whose Last Entry exceeds (Hdr Ext Len / 2) - 1 or whose
Segments Left is greater than Last Entry + 1.

ipv6_srh_rcv() only verifies that Segments Left is smaller than
Hdr Ext Len / 2.  An attacker in possession of a validly signed SRH can
therefore set Segments Left outside the signed segment list; the kernel
then uses 16 bytes from the SRH TLV area as the next segment address and
forwards the packet to a destination that is not part of the
HMAC-authorized segment list.  This bypasses the segment list
authorization provided by the SRH HMAC TLV.

Add the missing checks after the HMAC validation and before the segment
address is used.  On failure the packet is dropped, Ip6InHdrErrors is
incremented and an ICMPv6 Parameter Problem (Code 0) is sent to the
source, pointing at the Segments Left field.

The issue was found during an AI-assisted audit of the SRv6 receive
path; the model proposed the checks and the packet construction, and the
human submitter reviewed the code, built the kernel and reproduced the
forwarding of a signed SRH with an out-of-list Segments Left to the
address placed after the segment list.  Reproducing it does not require
any kernel modification: the packet is built with the documented SRv6
HMAC layout and sent to an unmodified v7.4-rc7 kernel.  The same packet
is dropped after this patch; kernel-generated signed SRHs in encap and
encap.red mode are still delivered, and the existing SRv6 selftests
pass.  A follow-up selftest is added in 2/2.

The pre-existing Segments Left vs Hdr Ext Len / 2 check is kept; for a
reduced SRH with Segments Left == Last Entry + 1 == Hdr Ext Len / 2 it is
stricter than RFC 8754, but that is a separate pre-existing behavior.

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Cc: stable@vger.kernel.org
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 net/ipv6/exthdrs.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c..d73fee988 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -374,6 +374,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct net *net = dev_net(skb->dev);
 	struct ipv6_sr_hdr *hdr;
 	struct in6_addr *addr;
+	int max_last_entry;
 	int accept_seg6;
 
 	hdr = (struct ipv6_sr_hdr *)skb_transport_header(skb);
@@ -423,6 +424,19 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		return 1;
 	}
 
+	/* RFC 8754, section 4.3.1.1: the segment list must fit in the SRH
+	 * and Segments Left must not exceed Last Entry + 1.
+	 */
+	max_last_entry = (hdr->hdrlen >> 1) - 1;
+	if (hdr->first_segment > max_last_entry ||
+	    hdr->segments_left > hdr->first_segment + 1) {
+		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
+		icmpv6_param_prob(skb, ICMPV6_HDR_FIELD,
+				  &hdr->segments_left -
+				  skb_network_header(skb));
+		return -1;
+	}
+
 	if (hdr->segments_left >= (hdr->hdrlen >> 1)) {
 		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
 		icmpv6_param_prob(skb, ICMPV6_HDR_FIELD,

