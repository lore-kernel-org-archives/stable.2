Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951315;
	b=dxPX2DoKHwm7LJZ9x4tq+oXf8aUsPLhkKYZndm5QWyqiZLi5k0/E3ySlsdjgwInqj/5K
	 n3W3FNTYa3D65VC/2qDIEJLIRx9RKTo0sO2OY93pYT6kp+piaRN7MsKzsQFoKrHUjFhRG
	 3u0DPKL6fM+vVKzvoAiuubghtE7UWuLsLYqz/1fkh0vc1DmJX5avKvjHFLkKRLCHsY5pA
	 vlnKaUS896JkNg/Q6dun21ij1tV/T/6Rh1Mq2sxphKa5kYcAPJCFOpQhdso0ZzgYxbjnK
	 KIiF3a6mwRwsLKgPrUS0YoVpctW04mQfACzrRZwMbpJYVesQEp+B5zI0DyYZo+dDRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8l6ytQtz4ph6kYG/07YtfSP+R4saJGLAWB7aVC35GcM=;
	b=yPm92BAlA7uLDJTYKPkh/uLkp2Ig9awe9CRpl7hL0pEBjGVESABWOEH13xTDhUSS7jip
	 q8iwRPr6hcx0OB1bgcba6z0YnMAKgydM/HQnLyeXF4iYkq5j1MvehXaFfyYgMWu0ugfo0
	 gKAwf2Sb4od8J8SF8VwS0ma2naH1h2Fa6q5Bl3pSUaw8EKsSW+NRlgZJ9lmEYlDrYgnjI
	 JbC0TzxCRl3Pggsj91v+SS3gcu6OYhf4F9oML81DoDtMDXuKgtTkn/WO78yDY69Cc50V8
	 xCeaCOpNTzt+awahZ+FGmofb88cNUiLu9o1IXCyUzDhDdWnQiA8rXCVcgPJh371jXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1X3yFRt;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908D3606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1X3yFRt
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso669969eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951314; x=1797556114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8l6ytQtz4ph6kYG/07YtfSP+R4saJGLAWB7aVC35GcM=;
        b=T1X3yFRt4cu17LDPOHU9TRnsgblwq1QDB0EGLvK0WiYRPwIH41Ieo74cYoYG3Z/l6S
         erUiSY9Sm5EwuHBa3jbj9BRmFBx3WcQ96JWPUxSDZp7YwKxr9qdGhrHdl0Pl/T+NX2Vg
         DGHYxbn+XGbM5ws5cYxPPtj3lEoBMvbdic8cgyUHJsvPQhnBeZB29yHuNyQ5NogZ5eod
         CA53J38F9PG4YkfMe85wX98ouVHNZnYJ7D70KDdOEpc8KSoPO5Syq2BrQQFO44Ps1VG6
         fq0K3rS4e7Fs4ZQIBfq+ZKflRMksWyrimLizHK+z7CMSY3bZSMEk+MURCsXCNcmUF5kt
         ZFrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951314; x=1797556114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8l6ytQtz4ph6kYG/07YtfSP+R4saJGLAWB7aVC35GcM=;
        b=m2Nyb+9TQg5Z67NlqVnJAMjU0eOPoRbUgGiyGag8rGBInS6B56oS7PxsWxgAJaB0sw
         ouL/U85hU/7LlGjQ/Toi8KriWpeJhzrPVEoSglUFamwxY1IEG8cxzf+I7UY8X0pbbXn5
         +p+O2OZT08SjeQU5z+qJnCQbRurxhQ/V7EeZyUg5lcgZe2YXM+WEbmBdHnfHUtkwczWj
         TWTdhn+RLnrztJ21NBQviEoVMuX1Kue1tzwcxj8kqC0/ajG27WNJCz1eEPM3mKGZRHZM
         JJu+RKYLFCSJvwU6xCaEnsvr+pJO692fxG5cFauRjKI4B6Y/wLsLFIFpGLlYPkEG7Bpk
         ELDg==
X-Forwarded-Encrypted: i=1; AL+hErGgMCBFCHdN+L/iDtzldGCdEVslKR/vj4VtR41nl3HI/DIOe7yjx1nZM67pgo1bvxj1BIZdJ5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgwwQhXxxP4d/9E6Bl612o+7qAb3luhugFtzRifS7QBdKkm7b1
	EsBr2D7xvhM+ZvpVJpHT9TTXaF2npwkzG/l+xhiDPuNizupzmNUAquE6ZBpFuw==
X-Gm-Gg: AZFdTZdBiMxilqIT4cNlyDzLrDL3Eo6IXt+TmCg3q3ovg77t99p7V9pbmybImNdL0t4
	/s1rXoF7Tf1nnOzfHAG9EMNS9qFRMsdyrt1kB2JnCIKhneWLpAGGHk3P9/oAmXdiQnHshCSahah
	Ybx9b3lR2WPM8gp0QdvB8LMH1FcyC0FcajDXPx1gdvfHoF0yj4Bqx5pfN/6ZWa82fQllzSdVELB
	s9BvB19ioV49Fxe9jsvsL0tSMgr52GotqMOxIi5iQ0BApqhLfWHFksTPtgMXhw0RNB9EOu7MZgx
	/m5djxODo96SVrGvGQvJS7RJKAOVxZLzXeZcDSR5Nm6fOTVYgvP8SWdqmcFuQFBMUtt0GzmoRQR
	SRiPuEVUdVZvWGMFcQqtd15PaAZjHD7KG/BmquxwTfipEP8sQusxzXdOrshBVp2xKKNI8gkRahs
	MG/SFVE1Eht9Sfn1ydMtYjao8P7lpHH0CSckmkCVMC/aCRvixBzvYdCM3C0H2rNpDAdZItcqbeV
	2nOgswrhEQ5vYCqeS/63u05L2wTgsjMc37Qd5VaKARxKpc9q4aUwhEHPmm3+eNAUKcQSCE4suvm
	3eXzFjMSDO09voqsGnwnTyh5LAuwf22x2u8O
X-Received: by 2002:a05:693c:290e:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389e3652e27mr784551eec.18.1796951313596;
        Thu, 10 Dec 2026 17:08:33 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm193312c88.5.2026.12.10.17.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:08:33 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: restrict AP_VLAN forward-path lookup to owned stations
Date: Thu, 10 Dec 2026 17:08:28 -0800
Message-ID: <20261211010828.2873876-1-yyh94306@gmail.com>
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

