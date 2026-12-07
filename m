Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630858;
	b=vqeR1UKTubLwW2HJB26hNkBFWSYZwrVzsAxiDz3vrhxvxOw3C8o02wu3LZAItPV3aj6J
	 HKGIbwgZ5YkwP5qUoarYvADOSuzE8AmwCR+SNfJ5JDhWHnwBTeKwu8WIPGMCueyqL1kHH
	 f66lXdOBPz5+5VqeQcRG91zXyU0CVHGeeHR3TL/wcE4xeXVPLC4X6kH26mQIsYjWhKsZ2
	 en1kZXvwCHDkVi+4+8LQO8+aTSNVBxC/Z7KQ+Q0w/wV1YtUiaiSC4/8McmZoi9fKZIj7y
	 1E0dhIv9tomIBFtlXceBeS6tMvo86519Oa6xeWVf4mKNKMqvlbi+/+I2ZAK+unDSZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QPaQqQ74shodJQrWmMKPzgmUSogdrkG3GYfkKQmBTLk=;
	b=T+jChVS4NirTe3xslaIwHdF9Pms98m/N4qT+Alk5+q++YboGIHyASqbPI1/K3zzBfX1T
	 2YwfaUP5SrUpid2VkFH67RQk8x0lo4AIjhcwdfibnIGe7QAklWe2dVHjNqYV6Q4V9fYGL
	 Z3MVMTqoTveVL7gavZKSY8gWoLJw6TBk9smxMDqACrYyMPua6Rif1qrHYbh/b1JzUUWg1
	 6EE476m5E2CkJvS5JPg2kmV9aZACVL7GMbogmVpNapOyQd11P8PLFk8LoLsDmyjkC5QGI
	 KK5896+uVpa5c3+3VhhCN5UOURvzQzhDbo4RCk0QhhxQtcYlE8x/hKEglhwL0wJyNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgFMx0HN;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BBD606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgFMx0HN
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso1607950a91.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 00:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630856; x=1797235656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPaQqQ74shodJQrWmMKPzgmUSogdrkG3GYfkKQmBTLk=;
        b=ZgFMx0HN0vAKiL4sbc5HMxvFKt78fzl6JAmeI4zU+330JCv6pDvC9jbJY190+Phc9e
         qSQXcimixUMYjiwhqb6JY4Dc+Y9Ij6V3Wn+J/1+tSJsF4WOE/cjjylE3fomUuHvO+sWh
         s86a/jYCb7bR/++oxG/GOumPWQgXk14j0ueqO6xq1DMD93/SK7joN59m0szNsAuNfxQU
         S52FA008BG4bt5b8WuxLYTMUF/4jmgFIUxtJ6aAEfnZXOHSppYALMeaW482KaKArgKdy
         52gMnbBYO7GXV7lQjh4TiQg0WeSB3xuLfX04URGcotmYTOofm3aPeVuL1rLheT3E2Fbm
         Uhow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630856; x=1797235656;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPaQqQ74shodJQrWmMKPzgmUSogdrkG3GYfkKQmBTLk=;
        b=VbpCYbSPg4Ljgb6hsjz7/AkR6AaeHeOeLfWxNKyU9gDigqVY2OjrOWGlWzdpt08Iwf
         FElYiRJPcm0YesTTfKkpeFZsuitnwSYe3OXSJCx60nWs5A7JFUc98GikoTHeKZWmryu+
         390Q4SjE3ZcXfjVv5sJ4J3sFvhaM+cegbSam1YXB5z3DM1SEbvSbDcp3n9elMtxiuodb
         iTPGNaNtQAOcx+MSDZfOnBBJOb1pqdukMTGaTMVZ/DwcoEvEJwcn8EGNkLCxfZfDn/yO
         TZ1w6hGqN7V98boTsXWR5cFOJSg4/Nsl5dl+P4qCUbFPAdrJxdJqzmbkzx6fWbuwawuq
         Q6/g==
X-Forwarded-Encrypted: i=1; AL+hErFZBqkeors8LvV/LHqZt3Z2NyJOrw9IsayeUpu4vHWb8oZVqGPQZjoox32SuR1Ab8bT81WUPcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQa/QeDM9V2lZdPkhLeSAd68KI4g9Y7jijeBavkGDOIWm5On1M
	m8oHSN+PHJc0YRQKK6OBzR71EbUsgrcmS7J5j4Vbk1bYPU2EzAy4Z4hE
X-Gm-Gg: AZFdTZcUDCGMMVPPG0T79l8qa+xE3NmvuFni4oFBuQCypz2JNchB6ZsGIS2Ld0UQvt4
	xYHrrpZu8Vh5v6x7S3Kpc/hcJlAoWZrHUuK6ejDBTvK36oagQvloGsjVfKDB948JnDqozY+bl4l
	ffVzxcodh+ruwZTvk8m5vPvod9whEBlu7aV8MLXkDI+CT5yeh6ZNuh+mEyM8rAgg/48vIA8KzlT
	uhu9IISLwxhPxHuPjvtOgCR23OIpOOmbFlH4jRQnTgyBVectJGdn6l+AJVjLwQk67cevMD3Xxk6
	LM+7xQdtJvdCQSEDxmQ4WuOX6vipY3NBz2FkM3bZ/skKn3NOufiembPmrsJ1+QW5baJhveDOumT
	+yxd6D0wSadjTV32rGbRpE/wZor3Esp3bkD7VZaXUw03aQgl9RZHiOTysBmQQ1gjpZYQHocAlIZ
	E4xbPWNtsL/ZnCcuWR9yqKXfFqs6Pp899XILqv7WYJzjZsqhbBzoeMF7oVYEHlLLBs6QqiOKQDJ
	QjQdqXzrCvtLREx7wZPfu3DsoRNHRAfWWxVz2vlE2F8F5L1vaUt64i6qa6xEioC1bAQeGuktibD
	s4lNLTo8OkDm3hSVTMM6baZsJ/hxjAK0iNnLmAvdXXF7ndj/DrgI2w==
X-Received: by 2002:a17:90b:3c42:b0:3b4:f507:1f38 with SMTP id 98e67ed59e1d1-3b5cb638dc8mr8931705a91.6.1796630856383;
        Mon, 07 Dec 2026 00:07:36 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0cc88c543sm1865055b3a.39.2026.12.07.00.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:07:35 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mwifiex: fix skb double-free on TDLS frame error
Date: Mon,  7 Dec 2026 16:07:30 +0800
Message-ID: <20261207080730.3314967-1-0xbeac@gmail.com>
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

Both mwifiex_send_tdls_data_frame() and mwifiex_send_tdls_action_frame()
allocate a sole sk_buff reference and pass it to
mwifiex_prep_tdls_encap_data() or mwifiex_construct_tdls_action_frame(),
calling dev_kfree_skb_any(skb) if the helper returns non-zero.

However, the IE-construction failure branches in
mwifiex_prep_tdls_encap_data() and mwifiex_construct_tdls_action_frame()
also call dev_kfree_skb_any(skb) before returning non-zero, while the
default switch branch returns -EINVAL without freeing skb. On paths
such as WLAN_TDLS_SETUP_CONFIRM for a peer without an existing entry in
priv->sta_list, mwifiex_prep_tdls_encap_data() frees skb and returns -1,
causing mwifiex_send_tdls_data_frame() to free the already-freed skb a
second time:

  BUG: KASAN: slab-use-after-free in sk_skb_reason_drop
  Read of size 4
  Call Trace:
   sk_skb_reason_drop
   dev_kfree_skb_any_reason
   mwifiex_send_tdls_data_frame

Remove the redundant dev_kfree_skb_any(skb) calls from
mwifiex_prep_tdls_encap_data() and mwifiex_construct_tdls_action_frame()
so that skb ownership consistently stays with the callers on all error
paths.

Fixes: b23bce296568 ("mwifiex: add tdls_mgmt handler support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/wireless/marvell/mwifiex/tdls.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU
guest via mwifiex_send_tdls_data_frame() with WLAN_TDLS_SETUP_CONFIRM:
before this fix, KASAN reports slab-use-after-free / double-free in
sk_skb_reason_drop() via mwifiex_send_tdls_data_frame(); after this fix,
10/10 iterations unwind cleanly with -1 return and 0 KASAN, BUG, or
WARNING diagnostics.

 drivers/net/wireless/marvell/mwifiex/tdls.c | 48 ++++++---------------
 1 file changed, 12 insertions(+), 36 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/tdls.c b/drivers/net/wireless/marvell/mwifiex/tdls.c
index c71ffe839..41b140e4c 100644
--- a/drivers/net/wireless/marvell/mwifiex/tdls.c
+++ b/drivers/net/wireless/marvell/mwifiex/tdls.c
@@ -488,10 +488,8 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		tf->u.setup_req.dialog_token = dialog_token;
 		tf->u.setup_req.capability = cpu_to_le16(capab);
 		ret = mwifiex_tdls_append_rates_ie(priv, skb);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		pos = skb_put(skb, sizeof(struct ieee80211_ht_cap) + 2);
 		*pos++ = WLAN_EID_HT_CAPABILITY;
@@ -499,17 +497,13 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		ht_cap = (void *)pos;
 		radio = mwifiex_band_to_radio_type(priv->curr_bss_params.band);
 		ret = mwifiex_fill_cap_info(priv, radio, ht_cap);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_capab(priv, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			mwifiex_tdls_add_aid(priv, skb);
 		}
 
@@ -528,10 +522,8 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		tf->u.setup_resp.dialog_token = dialog_token;
 		tf->u.setup_resp.capability = cpu_to_le16(capab);
 		ret = mwifiex_tdls_append_rates_ie(priv, skb);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		pos = skb_put(skb, sizeof(struct ieee80211_ht_cap) + 2);
 		*pos++ = WLAN_EID_HT_CAPABILITY;
@@ -539,17 +531,13 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		ht_cap = (void *)pos;
 		radio = mwifiex_band_to_radio_type(priv->curr_bss_params.band);
 		ret = mwifiex_fill_cap_info(priv, radio, ht_cap);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_capab(priv, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			mwifiex_tdls_add_aid(priv, skb);
 		}
 
@@ -570,21 +558,15 @@ static int mwifiex_prep_tdls_encap_data(struct mwifiex_private *priv,
 		mwifiex_tdls_add_wmm_param_ie(priv, skb);
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_oper(priv, peer, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			ret = mwifiex_tdls_add_ht_oper(priv, peer, 1, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 		} else {
 			ret = mwifiex_tdls_add_ht_oper(priv, peer, 0, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 		}
 		break;
 
@@ -767,10 +749,8 @@ mwifiex_construct_tdls_action_frame(struct mwifiex_private *priv,
 		eth_broadcast_addr(pos);
 
 		ret = mwifiex_tdls_append_rates_ie(priv, skb);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		pos = skb_put(skb, sizeof(struct ieee80211_ht_cap) + 2);
 		*pos++ = WLAN_EID_HT_CAPABILITY;
@@ -778,17 +758,13 @@ mwifiex_construct_tdls_action_frame(struct mwifiex_private *priv,
 		ht_cap = (void *)pos;
 		radio = mwifiex_band_to_radio_type(priv->curr_bss_params.band);
 		ret = mwifiex_fill_cap_info(priv, radio, ht_cap);
-		if (ret) {
-			dev_kfree_skb_any(skb);
+		if (ret)
 			return ret;
-		}
 
 		if (priv->adapter->is_hw_11ac_capable) {
 			ret = mwifiex_tdls_add_vht_capab(priv, skb);
-			if (ret) {
-				dev_kfree_skb_any(skb);
+			if (ret)
 				return ret;
-			}
 			mwifiex_tdls_add_aid(priv, skb);
 		}
 

-- 
2.53.0
