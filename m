Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997911;
	b=iqElQCzKZJ64gtOZUt2mkMgWh6THh/NlCFSEi1qvJlkuH5wejrM+ZTp2IVe8ot3ahv+t
	 vYnaotTH0+SZKsXgK+4zQSiFRxKzuJxExt7NhdMlaAAofg/W5AnIDAmJa2OQjuE6PAOWX
	 DkkDMBfwPEPi4qRLhn7wwMIJChbj0FgBo7qvRyyF/hY4Yz1NSXF5OIc0NfBhz4qjcxWkq
	 WkmiLV6asfrpfJAViLDZJM7zvvTaNOfwa/Dri3w2xG4h93aLgGW3BHPA/PPtik82aeeKJ
	 JcSlT/2F7JfklHkvfL/pQd5s7ZCvsFGg/hvslgUTMpHn9e285vIwSqEG/Rzz8ssJ1kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQl0CmaE0/nqo3Fd8b6tW2iH8srnDbahGwaHv8RcJ/A=;
	b=fplbsGGJpvMoaMd0MY8vRm8rB9hCBoFkq+8UFHiSSVQpBWFE+IY13zT+P/oAGSlQpP0L
	 mVoCYslFYX3ouvv653xyqCmyhbphVRwP1QBGBWDiN3t6/AAduprA6zpm8yo0ifzOIavqO
	 9IS8fE0UVpysENlXTBERIFOLIq6f5J3sY8d0JEv10odZ1SpeW/+7Qny5P/kV4xeyN+XMz
	 28nCyk17Q8EHQbzzqKilEQkmbOuK7A5lQ5wYXfBgUjRPhQ4KMt90Zk1vGYlr428ICqmcW
	 KLHhnAFDPCK9qWhDnxA+mMSMX9JZZNB4/DLPmnTrwHO9PrKcJtYvAvCuTSoytJ9Uumw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcHDx8Et;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC32606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcHDx8Et
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso2655025c88.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997910; x=1798602710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQl0CmaE0/nqo3Fd8b6tW2iH8srnDbahGwaHv8RcJ/A=;
        b=zcHDx8Et37yZ4ICfyG/BnPNu+R6uTdKRjf/mIjddRhwKTp9RhPhc0nirpLYS0u1Uq9
         7qDVmCdOPXlJTzPQiVNgf2I3+RGVwqg6Nbfoc3leT79hYcV+SBrI1/fkHI1D84yjIDah
         WpGGqIeajd4tVM051QfwtPu/Clh2EpkIHmHEHieLNoFQ1QoUg4MYeA5RYwOgsNkQ33ur
         bxCNF7JVhCOUAuE2BQxGTBs0HK6x1+5lD2A5ysHcWKSw8PRq1PKQC3aSjY9l+yM9TxmX
         mkHuqo+CAdurRLPlQN4u+21Qvl/UtrHlVTQ/SPyMJfnFOOBHuYePlGAS6PIRbeo31un8
         eFAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997910; x=1798602710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQl0CmaE0/nqo3Fd8b6tW2iH8srnDbahGwaHv8RcJ/A=;
        b=eOb8bhoKwybq9Xp7sAmawIfGLowcvdnfI/fSuruwAi3Jj7/PRZroGRVcwF8rR/Xl+A
         LHvT+REbgRuxkK4Mlygd8trXprc7jr4hM01ViaWBI3SKXg+P7Li/pdxhnKWUsiEg2q1y
         ovz95ppci/YMP8i7Vl4VeTkVvlQgoTikl8sgfzeBdztfJWVqYcwsmePaFZlELItbOchW
         1WS28hpuIEvL+JMBV2LCzclBPdagolme1UXiLFfys8OwY0lRxGpfZmRaGD/bhI29cZT4
         Y7ltiNkzmTKIBhcRHOJEzjrvjOmwvFv5987hHyFDmXuDAW0LRslEjiGzXcY0QfP8BqmF
         CdDg==
X-Forwarded-Encrypted: i=1; AL+hErEkg9kuVDBklzRqG67DhaeIf3CdtTHDbDdjRw1ajpleg/p3OpdzuqyexOM/3YK+ZR6YksO43ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIy5BwbQStIz60Nut5lBuR5WfifY8o0y0EMSQRlYlfP4mZ6bAZ
	9oy/FZocO5XP7HXUmfWnU8j0G6py8dfdggl0scSljZtFAGKbMBAo1w8L
X-Gm-Gg: AZFdTZfqlLFn3Nw7w8gEA5Wtpi4mS057edD2koaJwh4OPBs7c4J+BDYEhiXYFTco3VT
	kNwXs65nONx2yInApbsQkQ5Dd0dSosgdL1X/Yxq6HUxpSmeKBjYrff7ky7xypMVqsKTWLLVGwNI
	g87DH+k9d/gd/LhZcCAcwwLtB8/OZH/KHXp9WNC9KjPPoitgyIBfIAPMbJKStL7Z5je4L0XE+jV
	sAgYwoJ8rHjA0Egthqvk2aoIkgZoeiC7q6EyyIJ6icTVo8zeX+yTyPtc0qudvIx6K/ZBNpy9G2Q
	gssEGH25+Z8lO35oAABUtlUutzLDwzrN9tyz+saTtpqv8YjOaODtDOucTdhZCa96Fho4/WRZqJ7
	feSPSKmyrGUlMdEoU6SpJqEHLgIta9ZxdQXGN4fkHBeG+FHmLPhz29LPp+BZfwBtP/GnS+bz5j7
	bI5mg2+Gc6RRL9msSJvkCg7ILyDEq2oHCLGy6ad1MB0fB2b15Y4gEp6Cpx1ZE9+e96EoWundR3t
	v//l5aVwHPU3YAsIvbBYZYYPuvfU0EvGbYyyz1OEHZ8jPB9xVv4aFDO3OMA11MNZ7liipmEGjX0
	Axtb1EJMm4wyHynHIMrhDVwi7Hj1PZ0WNzLN845RlZUzcr5uOHPsN+E=
X-Received: by 2002:a05:701a:6987:10b0:1b6:2b65:a590 with SMTP id a92af1059eb24-1c9b81886f8mr4404647c88.17.1797997910426;
        Tue, 22 Dec 2026 19:51:50 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm36455962c88.12.2026.12.22.19.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:51:50 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Miriam Rachel Korenblit <miriam.rachel.korenblit@intel.com>,
	Peter Chiu <chui-hao.chiu@mediatek.com>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH wireless RESEND] wifi: mac80211: use sta.mlo when selecting ADDBA buffer size
Date: Tue, 22 Dec 2026 19:51:44 -0800
Message-ID: <20261223035144.375786-1-yyh94306@gmail.com>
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

From: Peter Chiu <chui-hao.chiu@mediatek.com>

When a non-MLO HE station associates with an EHT MLD AP,
sta->sta.valid_links can be non-zero for the active link, causing
ieee80211_send_addba_with_timeout() to advertise an EHT-sized ADDBA
window that the HE station does not support.

Check sta->sta.mlo instead of sta->sta.valid_links when deciding whether
to use the full EHT/MLO aggregation window.

Fixes: 3979c8e6205b ("wifi: mac80211: aggregation: remove deflink accesses for MLO")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Chiu <chui-hao.chiu@mediatek.com>
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
RESEND: Add Miriam Rachel Korenblit (author of commit 3979c8e6205b) to Cc.

 net/mac80211/agg-tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/agg-tx.c b/net/mac80211/agg-tx.c
index f3ecdd860..e94ca3640 100644
--- a/net/mac80211/agg-tx.c
+++ b/net/mac80211/agg-tx.c
@@ -463,7 +463,7 @@ static void ieee80211_send_addba_with_timeout(struct sta_info *sta,
 	sta->ampdu_mlme.addba_req_num[tid]++;
 	spin_unlock_bh(&sta->lock);
 
-	if (sta->sta.valid_links ||
+	if (sta->sta.mlo ||
 	    sta->sta.deflink.eht_cap.has_eht ||
 	    ieee80211_hw_check(&local->hw, STRICT)) {
 		buf_size = local->hw.max_tx_aggregation_subframes;
-- 
2.43.0

