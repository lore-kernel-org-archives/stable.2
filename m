Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239530;
	b=a9KZgvBPcRPXbW9GFnujaDl4P7ixeGUs813aG0Wbqi+hceSv254flYGFcBFxpYFMd4Qw
	 qmhWqPt5uXM5BokzmB0u0UVeKVDzX+owCdtMitH6oRAKbpJVt78OB2DrRuWO+fmKe3QWW
	 UzKtCUDNFHkD2fOxYwHfQEu19LcHPjKLPSY+zFGg9rNgr8jRsv3AQvYqlv8kAJLU9WMdD
	 ypKWLk5r1uIPa23iFvfVZyzOOVTx+8GR20rcFsuYLj+5ykAikaFA2zwn7SdPJHk9e0SWD
	 CiiC2Ygxc1Zy77ncIlUGUcHU55tE4sqrTLuK8R3kNxqAn4IJjvdvBhcxqwJRtkQCR/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239530;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GmZFASx1baUKrGQdE7Ea/bqg9Ww+4WMS/JhOBPAtbBo=;
	b=MuEK51RobgOqFQl6LyhwwlQ/gGYt+0vKx/6nsvKcUEEHknBVSxtHc7NC43F8kslA7z4g
	 2/AXH6zHLgFnhvcw+8cI84yxODDP71DyhjxV0/mjQ+PrY8a0J4vNgPEPWRGGo5ogS0qi5
	 faZEM7wgXzAETbcbDXdDUhiK0VaKoS6ahl35NLCe02U+dgSlHx5B8RkbUFyQIBzOOsqXC
	 zEuouZMPOUGqe3Lq8QuWibwbIt71DtDe0tkzPh4bJaj0Wa7xVkDPZDgofADm3bHWINZ8c
	 8jf8rpGDv1zFccM9iTfNzigAI42J+jhFWSobi7urHsM0j2WVT44AjmMcoKFDRCo6CRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IdxIlHLB;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAE6606A329;
	Mon, 14 Dec 2026 09:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAE6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IdxIlHLB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797239519; bh=GmZFASx1baUKrGQdE7Ea/bqg9Ww+4WMS/JhOBPAtbBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IdxIlHLBFoWTD+ff69kl00skJhmys2FsFATg5bx7XqjgLiwkMGh0Z1saSaOBzdZdZ
	 dSfnuUa91VjxMgmz91hIN6Y+mNsUIUK+KqG+xyGXP7cIy1jc2927SA07ZkNDXQ/eKh
	 Y4JCI1Smx/5L0Wcwkxe1bO2BeF5FeMlIe6ebwn3E=
Received: from kyz ([202.108.31.47])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2F708A01; Mon, 14 Dec 2026 17:11:55 +0800
X-QQ-mid: xmsmtpt1797239516tjofmazy8
Message-ID: <tencent_1343049835831372F0C71BC1D94F38043809@qq.com>
X-QQ-XMAILINFO: M+6QKz8nsrJQoqwBaISqdcUgLrhlsU9kQ+hmHJ148HUoQP2ZJ0F7B22fBY5fpY
	 nHBKs75ijokczx2H6qdnphrBX2TV0K6D4lKzC18fCbMa7f6xQ1ca0RgGR5NTiVPUE0rk86DTFsuW
	 RlSWdn0MP9VoqWLvusjQpvAKHF6Hpdu81sX3WEDWntlDtMRMzrCsaA8GvBMC/wFRS8MaU8r+S37T
	 X/9G7r1b7gTLmAHd8OguJS9v5XG72fsx5g64fQVQOFjkoHL9lTN9zvLuGka7urX6JDhkRORjVsRU
	 4jMHPLDctGqcNgUfg7DXQzaSGqZkLG7dJfUy4Z9b5qW2XKtWViTtz2T4FgRkRzkV19H6r7AZixBB
	 pIq+iOy3rJmXWO1tkKmIQ6p8MVZwE9jvI3Vao/qHOXIcfj7rR5CvH2A5+NZwDNxAh+jqfnKIEHTp
	 iExWQ5jDTpo7kD6c/ts9cF9jkInKimpOK7LsMA1vtKTqyMTN6n0Nm0nudAJZ2gkOYFF+HAhHZV5p
	 ib/HBp0QMIoBwFRiXPCC+PuUsaFyyshMgySvv3uLkjZb1m5rnMm5+CodH8NWb9kN0gQv72ErmpaS
	 hKdrjuPqVDTxaRqepKaF64X8hVBkG10g/52ay3dTh8BhiDgZseHljWO7eCfuM+vJvKQSpWMJW/UN
	 OfZX74QaHtvrkgok9UmOT+qk2iJ7kh2OLxizypzuI5rngEYKM2vOGAw2HlV9YCOCF5IMQkGv1qtK
	 T1N0Q2871riXWkdUcCTwpoOmBGZrs1Yj9HdCH0Yr54vnwwVmgcG9KKMOMW1GKFJTojyl2NXd5Oag
	 pDgC6kKqjvAdwH61qJwRSiVgI7FPCBQ8+2vk/jWVj5iD3XeAERCLdPKZyaXKXChIFBiPYSVKRxMs
	 W3wmf481WjdGIplp1lYNujxFGVrFkQQ5M3ryPkYjkv2sQxR7O1XdQgPCcTfMLeffC4PqIuOlIbQW
	 giSHX/eTQS3AT59f0o3skDuRMyXtzAbKz8C4vPubdfEqTRliC101MFBI2hWWWU1UjBbZJZAwhPPS
	 QL4zyzAjxTYoB0cSwq9kU8Ebu+8so=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yunzhi Ke <1578597627@qq.com>
To: andrea.mayer@uniroma2.it
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks
Date: Mon, 14 Dec 2026 17:11:53 +0800
X-OQ-MSGID: <20261214091154.1018-2-1578597627@qq.com>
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
address is used.

The pre-existing Segments Left vs Hdr Ext Len / 2 check is kept; for a
reduced SRH with Segments Left == Last Entry + 1 == Hdr Ext Len / 2 it is
stricter than RFC 8754, but that is a separate pre-existing behavior.

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 net/ipv6/exthdrs.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c..d286ba404 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -375,6 +375,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct ipv6_sr_hdr *hdr;
 	struct in6_addr *addr;
 	int accept_seg6;
+	int max_last_entry;
 
 	hdr = (struct ipv6_sr_hdr *)skb_transport_header(skb);
 
@@ -423,6 +424,17 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		return 1;
 	}
 
+	/* RFC 8754, section 4.3.1.1, S09-S11 */
+	max_last_entry = (hdr->hdrlen >> 1) - 1;
+	if (hdr->first_segment > max_last_entry ||
+	    hdr->segments_left > hdr->first_segment + 1) {
+		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
+		icmpv6_param_prob(skb, ICMPV6_HDR_FIELD,
+				  (u8 *)&hdr->segments_left -
+				  skb_network_header(skb));
+		return -1;
+	}
+
 	if (hdr->segments_left >= (hdr->hdrlen >> 1)) {
 		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
 		icmpv6_param_prob(skb, ICMPV6_HDR_FIELD,
-- 
2.43.0

