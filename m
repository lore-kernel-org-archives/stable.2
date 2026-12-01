Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092050;
	b=yS3f2axkIp2nMFO99v1iOLeOHym1ZGnUlwFcb6C416fuolr1cmY9hWKZR1+4QYhJOuon
	 uo5IK0oC+3g4xUWvy34cwsaUPFEohI45/09lIC7504IMBlJeyrceFSszgj1cwq8Ao7n20
	 NaL8rsTdM0l0tC2GpIZB3ld13SSC8K7QiQdaLAp0GK4Y+qbHZeKVSq5Kbi8LtJ1NFX91i
	 98NHDxWIf1/AGJIPgp/5roFkLIgI7Tw71Z2YFdaUFeI11WipemCBuOAZdzyzXmB2H5kZI
	 RmiddkqdEL1TJ096cjqVzH7xlOGDVlp8BiPOZopqzgggYmam+ehMND7IziIZCUp+r1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
	b=B04/dhsqF1Fv8PcFUyID/wSVx2DPgYHnLn3ecajAVfZn1imCgsf4xCmwjNfqOtKjw52d
	 saiuimxMxSAfHNnz3CbxrDH8mhg+QqGv/MxK6sjQCXMPkvXoPISVeaQFQBhLUp/eXXgTw
	 werpYanf3AqIC+HSQltW41ZZfCVYkViM3SSWfT7HKzerdR1kC8+Pa0dHxWKrkGFpsTNpL
	 +SoebPbNKidTqEaL6IqDy1mSzIj6MkeUOyqasWex48FUV22qVrktRmVrDndBg1U6Yuu3V
	 xYKDkw73pfpT+c2ZkikEFGSx7X3BLoVmhDROyI5H1PHsKFrrrcjnA105ooqfufeZPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9+5rbZz;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEB2606A33C
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEB2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9+5rbZz
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so4632366eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092049; x=1796696849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
        b=g9+5rbZzRRgYDtTP1UZ14i/MOd8n0v2R52q6JyX6RHaFup7z2qxrpxcJAHNrwEod+X
         1jkd2UbG5tW8Dea9ntUsCH7uiO+phEdTfpPZk8fKet898MdD4AIyxaAAGyyOVtYxoncc
         bvPHc0Du15yrHcfOUQOmbUN164n1LovnHaKuKlcK2kG6S87rzTPfpgNAzxsX/SbnzNP2
         Gw2U7FA+SxvSe01bo2IzhurwMFi71EXRAfiPMYPzSEmWdmmZYa4PK+fsX5LJmL+mRHVl
         MTE6QIucAD5gNrarZGvcisZrLr2ydpYm03SGTcUrsUBjU7NOuB4/Kl3iHc5ovdtlJvJQ
         zXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092049; x=1796696849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
        b=V7L/bMIA042c5T2hBQkW7/eJc2SLzOfarg012ZRHorPkrfiR9PR5DZWv9K3OgaDxSF
         rzlO0GZSwmVBrexgU0KmzWGsjV6wqhtuxGYjTJ/wjt2FIOh46eiMLbZ513f0i0ksPZHi
         7X8nwBxQz3P7VbJrOYThBjmkHd4XhCgUiPdhjdazrZ7ZuSxqR5OLDqdbqRJMRO+6jMdB
         K/ma6sgoHHFWw+MscRuzBmYi4zzr/d/N+IXwOV2FjSRkDQaKQX49rfRcOAHdnmijhdsW
         Oy0yCqXEq5sTaMlh21U1r96HKxWzGK9AyJRvgmnf2HEVN+dyF9mPIOQZ2JCK/qim8AwW
         cPxg==
X-Gm-Message-State: APuU4Z+bRDRiOLcsJDRteaaFpgBu6Gy46rKPe/A2qygM+iI/AhANoTCw
	x+n36H68ZUgMEOtxN6iNq6X9W08KanTFhb2T6X45eCcUfacLjbm+ceZmubsfxQ==
X-Gm-Gg: AZFdTZfq50zurKlKQYODJLs00rnEczvnc8y6z2cWQldcpW/2tCx7+HyG1HLJMNlUbIm
	peKQK/0sUVCgQRZQW1etn/wr/Rmi7kPLUcu7cuoa7RurbltQKgd0MU4DjRDwGn4TtrmVKXCMHyA
	zYemUMY7voIAZ16KBcANkhGhjmSf+iXQqYQdfjSzSuLg+OFYX7lQd5lEaU+aviztwbV6ANG9Rnw
	rFzQGcgesVDqCLDUlqyovqRTHABZxWLCp/ATXDSMLVkKtqFHhckuVtsREhcWf43xT9Jg6u+hTi4
	2WcfT3RmXqbugmOsfFheNCB8E+Ah1FgD1CQ0ULyDFamjywqKSTXYa1Hk0Ifrtvn4wG0HeigKLD1
	fWPDMc8Rwgz4QKKbancghf0zR86QhA2MtmNlpZl5zowKtJJYmZjuXYq3z8lD9xLozkFNmmo7VRD
	8bKKGkJMtyKW9txJwQvLVxAW8+S3n3waQJSmqYY4oh9PJzXmGIaT7g0OOTcCbvVuWMygPD2a70K
	IBYAIFbUtnfXhm9xlXLYHf23rhq/21oUZasuqnJADPFFgvJ/Vq1T9C5fvIEM4lptugcb55WT72q
	K1PDu7/FtPqogVtRbxrxb1/Th7nSSmarkEQyrbD5+4TPdXQ=
X-Received: by 2002:a05:7301:2e32:b0:387:11c7:1ff0 with SMTP id 5a478bee46e88-38711c72693mr3637479eec.15.1796092048944;
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116475958eec.24.2026.11.30.18.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.6.y 2/2] wifi: ath11k: modify the calculation of the average signal strength in station mode
Date: Mon, 30 Nov 2026 18:27:21 -0800
Message-Id: <14565cf0fb7f881262795e86f35580050ba2cd69.1795996800.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996800.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996800.git.henryzhang62@gmail.com>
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

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit aadeee47e9d7ae98f7116f63fa63fcceffffc65c upstream.

Currently, the calculation of the average signal strength in station mode
is incorrect.

This is because before calculating the average signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm, if the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.23

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240309121129.5379-1-quic_lingbok@quicinc.com
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 2661d2bc8..267daf287 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8544,8 +8544,11 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 		sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL);
 	}
 
-	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi) +
-		ATH11K_DEFAULT_NOISE_FLOOR;
+	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi);
+
+	if (!db2dbm)
+		sinfo->signal_avg += ATH11K_DEFAULT_NOISE_FLOOR;
+
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 }
 
-- 
2.34.1

