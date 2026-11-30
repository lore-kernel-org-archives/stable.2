Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073880;
	b=3L5y0W2w79bGrSLU+LhFQf+3DPF5tCQcEOw1coASx4CPhtrxDGh5kZB0y4YMUJFNDe1F
	 pI8SAXQTt40WRVmI9aXQ8YDqnMj0grRbjfIpVYp+GvjuZGubMQKvdeG+idPEoFJwu8waT
	 8mp2Xc7l/9tXcrD0hEAA5xzHPZ8ewBSlnCBy41ulagLt5PXAGxf9GbfC77TKfsbDIsg7a
	 SfkHb2uytQpPShKYCIy7LilikJSqhGwPFyvkwAl+YkBS8m59W7r7aANH/YGTXDelxIFY6
	 xmS8mLJehLpT3dDDLN4MKiLRUgP5jYZHBvrcHFP4kR38XMUxUqrHC7gYuvNivevc7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
	b=V3VXog5G29A9ea4qPi6mCJEZPVUJLJs5CCuTAgLyYlTSr+DWjZeXxGhclz/wiK5Ivs1W
	 rooXcC35sl3ZOedswkM5GTVmSUe9Tc4H9MzxuzAXOUPhxaiXs+LqysWJ9Jd4wnH4kg3Z/
	 9rDkb30bayIFFFs//aUZgDvkJi0cOhjX9i1DohSOJQF7AlkmbIL6Y4+HXKe35lt/3h+tV
	 RQw9RbfLNfjP+fybTVs3hlEU05j3AYXnVfI8bcwGfxWL2dDtvfNcSvoHwMekEWuydYq8I
	 XPJ3bINR9ScQBLXlkNPj/tQVy3MWmmLIBMa+RUOt2YJN/V+Tvs2xIR3/sVRdvQGmsGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYP9StGN;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C140F606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C140F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYP9StGN
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3862803c88.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073879; x=1796678679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
        b=HYP9StGN6Tihf4gCMx+2d37b5Ftg1qHTDbH7tJTCqhDBLyS4atVFdukxkdbzQjvOXU
         JVo+Ma/ZnQKIrZlNQOAkwnWIBw+4Zcz3BfirEsIsnRvqfP09y4Cw/BZba97rpppBfLAf
         Lal8fapPPCB1/5RjT3+nMfCVXnHFh4p8iY/L4iw87FLGbAnl6/qB5n3AvoVKx7kEE91D
         163XIjyw8Vu/SR0eExw1Y/KDGrZVaW/p2piG5WJ4Yre82wchtT1NAzW4RaJz41mS/cFZ
         SMEU/9ZGFEqahTkrSss6V50MJJR+ACpVUwSRw47zJxEemGAVtVJN8b205FJpvPUvRnFp
         IsaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073879; x=1796678679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
        b=E3htvulW0QPijm873K7+w5uRa1+3yVxEZSvEDRE4TSHc8PHGLV6pprgoA7bgHHn4dV
         qgx4Yao/uZUxAJeLilm8+JhbPDkG/82Srto2JP85aIg4w40G85HgBWHPwNbp4mf9bkot
         S2xyyQqtVNrH+p4Q4OoHpjCSvUlLkIz19mNFTsqN9h+0AtqktH5nELMmM17jr7zIqT75
         0CXtEPfAx5gNQ8fxMjv4koOapAfmY2eqnaIzrvBUbaN9xAPQ6tWgy6mBL1VJuXkT9K8N
         KrLLGYu786fYmnvyWlhl2lZsXv6UyUZ/cuXGQpAHFK5WTM9mCAi1vTrgewjZGjRcXm7g
         603w==
X-Forwarded-Encrypted: i=1; AL+hErEYpPWsCf9uQwpWgKoWhUEUsmjrkM7R2RNxKS3MetjZt01YT20eHevLw7IbtgmfZdwuAzwvqUw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6zlFQln658YIupH12vRH/4UQq87RiZkVJ+CeWePC0V63x5pbG
	OGON643u5YEx7lU59+io6EBnD7hf7teoSI5lCo/2EWGDGyPRma0AGREs
X-Gm-Gg: AZFdTZfmH7E9gsXQZ8h8Wbz0E92HrOYgOLna5ELOLvYfSMa79kV63zjqd/mfrYNUyFK
	IfiXuoNi19vyLV1NW5oJMFg2ANBjRtezUX7QreK99YaHxuY2b82Eobo3qc6lHG2wgJeVVDjFuIj
	TqJ1WWgndbR7mIGCPMsu26D/iBIHeNKgpxPg4KJLiWhY3qmh2WwYxVyrs4VB3qDMyuAvXa086Ka
	Sc4zHzg5t0Yq40ucHYzjoWYfzkd2OwWJDVoa7aCwJ168v16DqD397Y777KplEhrcewYbZGojdt9
	/2R6I+CuuQYC8ACX+Q3kKa38uXZp/mwcmlIg3nVL4YVn/u4gqapu1CmAfvfJO5N3ikjXnq1GozT
	FJANgYOOhsC0Bxyj4OA5VG5+nu2rpK5r6Yk0g8GidddzOhZnO4tTZzRKdXT75oadfXgQVCzNH4y
	44aAl/6CB3MrTrcm8egK1a/ycV7Czuxr/tgdRUUzNg4ddMtBMDrCjXIbxzETZSSDfl4W/IH4f5q
	bmqTf+5VK6O6znzGOd3K2FSM0AhHwfsnzg94IMxm8yRxcjLya6gzmEDrW3GCsD/gL6i4EgfT0R3
	1Zw9rDafG7sJTWuLCGKXqHYz7jVqi/pp/Uv/WWrBMUmBf3Vx
X-Received: by 2002:a05:7300:c00d:10b0:386:fb5e:f660 with SMTP id 5a478bee46e88-386fb5ef7e8mr8645893eec.40.1796073878766;
        Mon, 30 Nov 2026 13:24:38 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28703355eec.27.2026.11.30.13.24.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:38 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] wifi: brcmfmac: validate ie_offset and ie_length in BSS info
Date: Tue,  1 Dec 2026 02:54:32 +0530
Message-ID: <20261130212432.85591-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In brcmf_inform_single_bss() and brcmf_inform_ibss(), the
firmware-provided ie_offset and ie_length fields from
brcmf_bss_info_le are used to compute a pointer and length for
Information Elements without bounds checking against the BSS info
buffer size. A crafted ie_offset past the buffer end or an ie_length
exceeding the remaining space causes an out-of-bounds read passed to
cfg80211_inform_bss_data() and exposed via nl80211 scan results.

Add validation ensuring ie_offset and ie_length fall within the
BSS info buffer before using them.

Fixes: e756af5b30b0 ("brcmfmac: add e-scan support.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 62d072b..7573171 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3392,6 +3392,12 @@ static s32 brcmf_inform_single_bss(struct brcmf_cfg80211_info *cfg,
 
 	notify_capability = le16_to_cpu(bi->capability);
 	notify_interval = le16_to_cpu(bi->beacon_period);
+	if (le16_to_cpu(bi->ie_offset) > le32_to_cpu(bi->length) ||
+	    le32_to_cpu(bi->ie_length) >
+	    le32_to_cpu(bi->length) - le16_to_cpu(bi->ie_offset)) {
+		bphy_err(drvr, "invalid ie_offset/ie_length in bss_info\n");
+		return -EINVAL;
+	}
 	notify_ie = (u8 *)bi + le16_to_cpu(bi->ie_offset);
 	notify_ielen = le32_to_cpu(bi->ie_length);
 	bss_data.signal = (s16)le16_to_cpu(bi->RSSI) * 100;
@@ -3503,6 +3509,12 @@ static s32 brcmf_inform_ibss(struct brcmf_cfg80211_info *cfg,
 
 	notify_capability = le16_to_cpu(bi->capability);
 	notify_interval = le16_to_cpu(bi->beacon_period);
+	if (le16_to_cpu(bi->ie_offset) > le32_to_cpu(bi->length) ||
+	    le32_to_cpu(bi->ie_length) >
+	    le32_to_cpu(bi->length) - le16_to_cpu(bi->ie_offset)) {
+		bphy_err(drvr, "invalid ie_offset/ie_length in bss_info\n");
+		return -EINVAL;
+	}
 	notify_ie = (u8 *)bi + le16_to_cpu(bi->ie_offset);
 	notify_ielen = le32_to_cpu(bi->ie_length);
 	notify_signal = (s16)le16_to_cpu(bi->RSSI) * 100;
-- 
2.43.0

