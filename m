Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997916;
	b=DaGRRNQz2Egwp/7bnqCGas4cJ0cVkTnM9uMCx9jisj7Fbde+h+gdpTzEZ8WymOLNZ3rS
	 zkQ0L70We0DC/VySCqw5PCHXswsxqY5UvAtORMIgBqG1z5kds2kJ90cFIzKKbcfwrFIRO
	 pheoQzrh83dgkxIJNVJ8+vkHk0B2pQnHjNm0GkmKFJwhlQLWli+rD6hFecNvlsgHS774I
	 mWi1t+7JBlR+nPdKWItVdOrBpzF8+6UhaltRPP37K0u2TryTsTIOrza6B7jY+9e2Ls0+d
	 kqfeukw1g0Uu7jgMUNg9aSb53p1G0FPRoESF4YNMgoZ3z8hi6hSsjnoyNBbm2WGdunA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6lr7Jyky2QnXmqOHVeGoxuOJajSV5mRgywuM2qLEMxc=;
	b=zyvzrvclxdcsox98tZlYDguEIeaM7ZiMv0x8gxlmOlJLZgeLTTZsSZB1h2zO1BchCk6J
	 yqJNEwwSFMRkO5gtbzOG41kEqmKTqBMb5KaSoeUAmgk2Ikkvgnvy3ngRPgJdvvK3FN+56
	 neYS7wrUKP0hUVMMao5mAwAJG1fs6EqE0h1fa9yWdN3e7mnqJXD0I1Ud8XfrAKkHoPzIK
	 R6ZWxfqWSbK2cwkNw+k4kLNhGYWj0RhDZ63DEe7FP6/s0v5vir6d+zNYN/gpLH5VSKfmR
	 mhW2e8ZLqL29+oMZ+17yLTuUUaprMtw6ZEVisKHvm1eDA0JWRmku8xXCgSzRa+AwKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBCDUKhg;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B7E606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBCDUKhg
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so3508552eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997916; x=1798602716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6lr7Jyky2QnXmqOHVeGoxuOJajSV5mRgywuM2qLEMxc=;
        b=fBCDUKhgIKDWafOJEiO/fKe3ZATrBIVMihu0aE8HkIcUcmx8Nv7SjPxaYbex0upYFi
         qILhG6+X5CV416xNdFF1yg3xO13gbGIpIxn2EZlzhXVnaTb8UGwM6sJCi/Jsv1YPa11Q
         L0wlRKnYOcCBKwtTAPiHb3BmC958BxW0Zq89fWBOopd7gfOONBmPhMEUkGZt3uzOZTWB
         6lTjHU5VWQtJZDPsq/XBxcNIcQIDyLt+Vt2pE8GL2gLc5Bl7huDou7paZhItDzEG0jN4
         Xmho2AujATgFXogQJMY+NZJfDvkOKNn8y2gQnTwXjsP3TM8Rr4qmc69TiNxfE/2RPR48
         RbiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997916; x=1798602716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6lr7Jyky2QnXmqOHVeGoxuOJajSV5mRgywuM2qLEMxc=;
        b=vR3wA0A0R2Y6bOyZFsmcX8RJj6eS1+UFrBxPaDlhtzeSa2mZP7tXD92FV8IhE9AbuD
         Axx/sS3Nl525tPSBLr+dx+pQ1bWeQp2yGHe/JDAMyOTyMraW8VKGjcoMPzr6sSc1mxaA
         owrFjWZECgsOd3sSlW25inSkX6ZL+8k4xr7I5JQHQ1gg7dt5cMX876YeOpWKpdf2h0qX
         WLp/dplYfunYiVCQxI+5TFOK2pikoyBswxuYbZmHNdVdwlS8yHWPzy47FCbzjgXYP+1D
         nHLTtps9/y5bm+E/J3TUu6nF4JHSB+P/HyJEugREKV3SDSwALDqEDFPcrTfXmIN30+R8
         ZkHA==
X-Forwarded-Encrypted: i=1; AL+hErEQwPYaJPdadyeTv+35kW5POJe/8i65080n+802gnmggJkupEdyKGTRU/1rd1gpmNkr4DQeD9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG96Ut/ffoeajtEVAET9hVL5FGlKwE8KsL8JxaJqz0PGWu12HQW
	6i9CfrwAvCLyeyObXBWCf82tL31czNUdcHFd+ZOM+0Kinhxg/SJeNcKg+Cq0og==
X-Gm-Gg: AZFdTZdBGreVBn9HRbMGnU9glXDWVnh/2R7P6D/9R2bChaG12N6jKucdRK0MwJT4f+C
	oXCQvH0fKUYvMQzPzJD5GD9tFDZsuM2A/YPHJYWs327YnxUG5ZaxctBpYi3tb4nC7o0BcRtj1PK
	ZCabnel7Tfa1embqoKcglH+TxlpeexAkVpy27q9kuPA/C/f0RnD2DxagOX5k1Eka+wJ+kkZoHSd
	B49stIE5U7FWo5wLAqng5XdFa9kW96BpN15b1qufz2BlcJ90Ubs66cHAlhMEkGxKErKLnZJCHwf
	KVdf9wXONZBhb+qpSL8hFVYWr0ZTzxJpCGYmEGrNpjS8obN53Dk1OE2kjGZmEX/2CSQJIC4PekH
	NeKYXkPN1KGr//phPM0efnPA4F5MdtgRLPq4IkUXKGD80ns2viy50qqoHGdUlhku+yVf036pDu4
	HDLH837mJ5nF27Kt4SUsUOOcAbcGuC5D0SbgkUqrGADozI1JW51ozIiZfdWm/nJI816d/ZldbmM
	iC0aZZ2eTmXTOpvgf4EODhTd6bSntJrAz5DSZJpCFID5ADyojZxCEgmZiGqdjB2hCODrPBzCmUp
	Q2QGALB6spJeChaehmTSG2x+8sDPOEBMX8gfq4gaFEtPCQ5b9vf2dqE=
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr6095424eec.16.1797997915669;
        Tue, 22 Dec 2026 19:51:55 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm38436031eec.10.2026.12.22.19.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:51:55 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Felix Fietkau <nbd@nbd.name>,
	linux-wireless@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless RESEND] wifi: mac80211: restrict AP_VLAN forward-path lookup to owned stations
Date: Tue, 22 Dec 2026 19:51:50 -0800
Message-ID: <20261223035150.375808-1-yyh94306@gmail.com>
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

In ieee80211_netdev_fill_forward_path(), the NL80211_IFTYPE_AP case
already uses sta_info_get() to require exact sdata ownership, whereas
the non-4addr NL80211_IFTYPE_AP_VLAN fallback calls sta_info_get_bss().
That allows an AP_VLAN netdev to resolve a station that belongs to the
parent AP or to another AP_VLAN in the same BSS and install an offloaded
forward path through the wrong virtual interface.

Use sta_info_get() in the NL80211_IFTYPE_AP_VLAN fallback while
preserving the explicit four-address sdata->u.vlan.sta path, matching
the data-TX isolation fix in commit 7f93ca31f7fd ("wifi: mac80211:
prevent AP VLAN tx from other interfaces").

Fixes: d787a3e38f01 ("mac80211: add support for .ndo_fill_forward_path")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
RESEND: Add Felix Fietkau (author of commit d787a3e38f01) to Cc.

 net/mac80211/iface.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 63a371c79..1e0ba8f63 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1045,7 +1045,7 @@ static int ieee80211_netdev_fill_forward_path(struct net_device_path_ctx *ctx,
 			goto out;
 		if (is_multicast_ether_addr(ctx->daddr))
 			goto out;
-		sta = sta_info_get_bss(sdata, ctx->daddr);
+		sta = sta_info_get(sdata, ctx->daddr);
 		break;
 	case NL80211_IFTYPE_AP:
 		if (is_multicast_ether_addr(ctx->daddr))
-- 
2.43.0

