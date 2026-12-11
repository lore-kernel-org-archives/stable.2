Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953728;
	b=lqJlhohJ2nbJL0uu4+f2F/TNfAU1VFsjkPYBlKFIKNnHau8CAS7SC0+ytRJlXTNlfonZ
	 TrA8uhQ3MQG15z07YSSAB1ikfA2qPffQjkHFaXeJVmVifbt30SPyrwHxOExLmYbmw5ImG
	 NMqhV8K+6FkJ+HJXKT36Nc3c7hqyZCwcUiylFV2kCVmoqffWHnyuyM+d/y1qU7Rdew+Be
	 spqG3yYS7SQwPHM5KJURjR+4/OH2LhaIpjTfchmihJZh4gJMXgFYXi6vQ6XIB5jJ7WENa
	 HUFiOW5SVkwESnC+QdyV8NJ9RtOTE7REhqVyDuQze3ZQDBhwxYfsLq9pwKWu9dpyOqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BwWocDWPCLxqguCtOGjehQ98WVwBcZi+PcuLstQQxdc=;
	b=uNJTcltIZ+3j0LzPFP4SWJwthY5/ibFMzwEgsKqHyHgzaPzrLnw8e3utB4+iWdejPWqg
	 biEU9D2KDY79f3Fbi67hrQWYq50WC4Wu6QBSfDBZjanX7lwbep55sKpWEsjFyzFgAvdgx
	 n5wtFRrhMQ0ACEyOAZDyPermxD3rO6Qjuv4INQX3TrDaIDiFCCfDFy2MS76MJRm+Qmy7G
	 dgkVOCidmVFCA3Y1zpL4km9okxgFtY58cpYInUftaxh+rRAvf7h9JgoOgaFz/GTgBHFO/
	 +MAkbGEP5T1CuV5zmBIOKtBaQDXs8gEcmAyJrLww2t/fctalo8UV1l9lvbll07LSRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yT2uPxM2;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28E9606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yT2uPxM2
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1026795c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953727; x=1797558527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BwWocDWPCLxqguCtOGjehQ98WVwBcZi+PcuLstQQxdc=;
        b=yT2uPxM2slGNTz5kWOoydknHUrHu5ekPkeos/Rd/Jto+r5L9GbMKKMJRTypymR4phB
         TS/9f1e5Pveh6fupzdY313OsYc/jXWz/Terur7kixZYCMHRo1FyMBit7pvki0RF9hdWZ
         QnvmZeAA8nMNU9sEaKUN4oa9ITfLTNPoQ/K0Jo7jKL6EsqknCZdQTnjI6ehe6RBy9vg7
         LounyCHm44qJ9LPILP61IR9shI9hfn46SEARv36JBQNUzPNei/gBEKlf7zA8uNhtHoG7
         SjGCnCgzgDS3IK7bIjUiS6hy24BivR7VB1PF576Py+G1MX5TZ/qyoGck3/J/OvlKB5a5
         mVQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953727; x=1797558527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwWocDWPCLxqguCtOGjehQ98WVwBcZi+PcuLstQQxdc=;
        b=Y6BryShd4B8Z4Gy1Da3/QMieM2oIGvQBnlVUhRWEu1pszxnBkk+0RjhmBSeha7iHjX
         NKCVmWpXIwS2+RuY3Ehj5j3O+8qNziP5NOJZOOe6maOQxRSFB6bOIG0WLyxLPQJyqUKT
         VFupA+YZUTweSRpfSHAB0CEIvD+zIgavAvruk3sie0INNNEV6rR2YksWJ2SCJlzxmema
         EkIwXiuwfti39Z53YLYrRdOrhbQTWOMKCCINg8r+FwtqNdb9z04RN84TErs4DmaSV0Z5
         o0dFQsJwRya7BbmSiJds5rY8UtVhUf6Q18v1WB08bjbA0EF0qCf5CoNsvjJwJmwlETxV
         FKow==
X-Forwarded-Encrypted: i=1; AL+hErGu7eCc/Gbf26gt+ufP19E0KC3gob7sTj3mYQtM/flrpqNdNIpF7pB7wMjfQwAGyYXQy4T81qE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+hqAQnnRziiF/QVPq4odFILnXcT62Nfp0li6EO0UCEkGEDCf2
	jgM3mdCFtSbkCkZ5+0SJbQdwqBhYpLAZejSylMDBqbM9mjcpMbyDhwHXnNGvhQ==
X-Gm-Gg: AZFdTZcExmShsBCU3bPcPiKkW8uhiW8GO29P9xTl60baIvhhIqA+iVl3MLIPdtpHDZ6
	iH8uTdwH6grpWdt1TiJjqRd0qg6+U5dTvHFYK/IpBuu10oVuBcSe6guqNkBMz5PUbcnmuTI+qeM
	nvddCqzaGLzbrPsiL3TZghM4kTi7TXUonHmVAhQi29kSPHkrE3y5a1JiFkVvXLpntmnP83ZY4VH
	xQLOeo5HfvSGvE2qu6Fd2FpbWz5F0uYcKlbzLAJzY45d/U05ml+Z3P4bFK6FvYtUbQKgnPqDYDK
	zryZgvxr3ydJBVV/TsOKj7NuSC9cI1m9Z9fBfdEAeWKJwRss34WiKh6uAXHBLotzEn5lLYATvMl
	GrM+azsSBpjyG0PPbm7rnAvyAC4zq1dv+Nj5Dn0L0PM8Wd5hEkpFBh29WbZTeCoMBIiKMMCgOFv
	1fnjQD5JdazYCAh2d03QAQajjWoYF5Wl/jEZWIbyY30r5NQUJWOZwp2oovRYbC2UjAyrFAC0xDM
	143eDe9dUeWK5/3YgW5hxKKIVMY/wqexAtziVa+LBeMiT3vlKw4qMhTeo6eTtQja74CRgazmkkj
	IzpOtKhy+bzGg56ogSS9+ZskakidzZHSm8LZ0+UtsaevciL01v4zGMQx2A==
X-Received: by 2002:a05:701b:2906:b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b614df0203mr956555c88.38.1796953726833;
        Thu, 10 Dec 2026 17:48:46 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm487271c88.1.2026.12.10.17.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:48:46 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Peter Chiu <chui-hao.chiu@mediatek.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: use sta.mlo when selecting ADDBA buffer size
Date: Thu, 10 Dec 2026 17:48:42 -0800
Message-ID: <20261211014842.2956264-1-yyh94306@gmail.com>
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

