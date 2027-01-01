Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790613;
	b=SpRdeQANObcfm2QsXbSUCOk9nmoBvDy7L+c15wykJAorflhEcEpDHQUh7G5D2hIC1Cf3
	 3grYP2elxVFERcR26vF+iPbLma7nUQ9BcZ+i6lFA0vTidXmorqtN//lxcjkSKflT67ElH
	 QXwUDsUwgZEgTytN1e+IpS66gJnI/LhVsH2uRTUB72Aq79Yo/LuHOMRNjcRn7thU1ZroM
	 Bey7Lifm3tZ9OvarHRscV9q4N37nIDJOnFrJxmuRG1pSAqG937j3UzXQKEQuSBKjEYY5s
	 Z/7j3PbAWiqPpFaLwsgo+zMjzj83sf8c8N7egPp+FbXgiAAeDR7C/iwjyhQxFi3kr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OlsvV7ZuFNpS798xF6C8RQVq3v7K9Xqflvf714MpxsQ=;
	b=fvquSTyj6E0pMI5hcxurpeb5JHdhWmeHxam0g6AgbrIxxiasETBuueQUPn1XCSraYKBg
	 uSlrd8de9rvk/QLKJwGfCImoUZjbD+xJASFPyMB18DtYGyWkk0dWvQ8VsvtM0bLvSgoVr
	 sUQ53NemABTBeD0LviiKmE9Be5AHiGtWu1WbVBZeg8xjjIr6lb9dDuie0KNx4h5xomy9J
	 8mkU2vCEvhQuWg/ne8UrrCKvq96U4S2hBGR4xSWUG+7YcahOiwTx98oLGXi3qRU/bUT4A
	 YsuzJvVbCYQOOVUFbSMowZ8wyI5VjrrX7ZtCKsmyNt6TP7DllPq+c4gbIgKKBXLPoTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UNPlz6t;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB1C606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB1C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UNPlz6t
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5a49171e3so6177021e87.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790611; x=1799395411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlsvV7ZuFNpS798xF6C8RQVq3v7K9Xqflvf714MpxsQ=;
        b=0UNPlz6txMG1xkfqU4aWPbaAozc9ql5SNZuo390aG15TH256gPFKXh1dsvVupXsiki
         1TnXys0KWHM3JNBc8ukxa6THJj1sVG4RvaGJIH0lnqEiEQmAQyDu9BIqmZuizDwl6UiT
         nJ5h/9iAeR2WVMshq1y/mYwqCQuJepujp4rBkUZmXBneKLD9vvGJnHJF3u2Uc6TFMPhO
         zP3AOhKDdg2JdKshdthCjPXbG8hbOZZbxy/+eGcjG1bYFuk2Tgs4mDt7s8oqxieLWVVa
         ayiWym4JMm5xtfjGXCoY4K++lw5m1CVcGyLWVajrcia7kn+IbC7ZiFmLHbeajQLfQ9xv
         9u6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790611; x=1799395411;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OlsvV7ZuFNpS798xF6C8RQVq3v7K9Xqflvf714MpxsQ=;
        b=JfjLPELWNhgqb0gMAjFQ+PFlZBT4WoI3dWXf4E+un56pAXFYgyFzV7+ySurrMMbpgJ
         hWvxJkD9N0YReopNF7fELUOSKigf3qw07YOU8G/ToJPfq5J2KkdIRMYE6syc4beSkgUd
         Z4p9FR/CyS/X7ACBpZckZQB3fYkASDbZ77e46vGk5QdgN0lwDsgA4y2uJzovioxAeBZ2
         zBV0qe+qd8baMvbJFbecGm/aaeFlUg8Q58lxKZlYKrybbjRIjyk5/2fQ0IuzlRvOsPg3
         4Wrzm6+r886/swOm1BraCuc+ZzWTHdCDdkw6R0w5mT9lnEOd9MydC/pU90dLrDSlOmdD
         lOtA==
X-Gm-Message-State: AB4q+uGmE9dgKpYlhyWDh+mlwWs3ogT4v/EBH/SQLxrshRxUMnn3Bl0i
	a1oZg5zWG+Dn3uf3/9iXX0qFKjqfFxSsNZABVCn6mjibLBAdQx01Qbe31iujpBWww2I//w==
X-Gm-Gg: AZFdTZfFJ37/+6j3xehIdEl8GwOBMrLeluWKxIwNYSiKYuOW81Iiv+0rW2bP/Deqf9Z
	DjmG8xAF8nA4uwtEpEwpB5PQDxk+CPYwr0Kh8Js/yGM+i2jXRXT3lqB2znI6DGv8K7mHEACgSXO
	lJ1nq5E/P4cR/ONVJvT9YzShCa3WLJkZn5UHLoj4prrzwN5+0GW4isFuqptrpkcMmgddYkULd1f
	H9DvwFLYKs3x/TYYaE/lU3yiKfG7PJAc38Kblhu2ZcjH55NBnSVQHFNT/UO3+xe2Re5MIJ6r9p+
	Gc893+JJVBsUKWVbONBR/NBufl7mlymxBvHYeDYjr8kvJs23HoVJ5t7/cd+Of0hlKSORiiBwGqV
	CCAl7vaWX5Zm46wcHpoK8ls6KcVlmfqD3zmCNVxGqC0EbnvDCa7L95Q57APgKa/Ak0QH2DDmCrY
	gPr+mo+lBBrN75M06PyywZPrMubanw3Y+Rhtz1oOVTp/MrOUMN6nH3vMROm4aZFwKxhqCV0bxqN
	5IREVTYjp45qa1EAATX+YFg+NEUTiEnM5ERDM2qyZn6RBwQ6esQfeWzbd2BdWc0uPaUoefbSzpX
	ASzXfmFn/ZkmWJN9bm8bRl2BX/JWEeyriocYwxq/M9mHFIu5WWU=
X-Received: by 2002:a05:6512:3c8f:b0:5c5:50a0:1a13 with SMTP id 2adb3069b0e04-5c5a3cf7ffdmr6923064e87.19.1798790611243;
        Fri, 01 Jan 2027 00:03:31 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:30 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-staging@lists.linux.dev,
	me@cipherat.com,
	luka.gejak@linux.dev
Subject: [PATCH 6.1.y v2] staging: rtl8723bs: fix buffer over-read in rtw_update_protection
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.606-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: Salman Alghamdi <me@cipherat.com>

[ Upstream commit 514ab98364595007d4557ecc85d7e5f012c504d3 ]

rtw_update_protection() is called with a pointer offset into the
ies buffer but the full ie_length is passed, causing a potential
buffer over-read.

Fixes: e945c43df60b ("Staging: rtl8723bs: Delete dead code from update_current_network()")
Fixes: d3fcee1b78a5 ("staging: rtl8723bs: fix camel case in struct wlan_bssid_ex")
Reported-by: Luka Gejak <luka.gejak@linux.dev>
Closes: https://lore.kernel.org/linux-staging/DI2H39EAAFBZ.3KI5NWN02AQ2S@linux.dev
Cc: stable@vger.kernel.org
Signed-off-by: Salman Alghamdi <me@cipherat.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Link: https://patch.msgid.link/20260508222649.23989-1-me@cipherat.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

[ 6.1 backport: update_current_network() still has the old nested block
  removed by e945c43df60b upstream; correct both 6.1 callers in place. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
v1: https://lore.kernel.org/r/nh-e48c101b-64a9-4c00-8db7-4697b4a5e73f@google.com

 drivers/staging/rtl8723bs/core/rtw_mlme.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/rtl8723bs/core/rtw_mlme.c b/drivers/staging/rtl8723bs/core/rtw_mlme.c
index 8a83d1fedeac..9b7c33ada902 100644
--- a/drivers/staging/rtl8723bs/core/rtw_mlme.c
+++ b/drivers/staging/rtl8723bs/core/rtw_mlme.c
@@ -508,8 +508,11 @@ static void update_current_network(struct adapter *adapter, struct wlan_bssid_ex
 		/* if (pmlmepriv->cur_network.network.ie_length<= pnetwork->ie_length) */
 		{
 			update_network(&(pmlmepriv->cur_network.network), pnetwork, adapter, true);
+			if (pmlmepriv->cur_network.network.ie_length < sizeof(struct ndis_802_11_fix_ie))
+				return;
+
 			rtw_update_protection(adapter, (pmlmepriv->cur_network.network.ies) + sizeof(struct ndis_802_11_fix_ie),
-									pmlmepriv->cur_network.network.ie_length);
+									pmlmepriv->cur_network.network.ie_length - sizeof(struct ndis_802_11_fix_ie));
 		}
 	}
 }
@@ -1138,8 +1141,11 @@ static void rtw_joinbss_update_network(struct adapter *padapter, struct wlan_net
 			break;
 	}
 
+	if (cur_network->network.ie_length < sizeof(struct ndis_802_11_fix_ie))
+		return;
+
 	rtw_update_protection(padapter, (cur_network->network.ies) + sizeof(struct ndis_802_11_fix_ie),
-									(cur_network->network.ie_length));
+									(cur_network->network.ie_length - sizeof(struct ndis_802_11_fix_ie)));
 
 	rtw_update_ht_cap(padapter, cur_network->network.ies, cur_network->network.ie_length, (u8) cur_network->network.configuration.ds_config);
 }
-- 
2.34.1


