Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953813;
	b=bxmXPoRu1/1JrQ3fuampFarr89JiZEw1J1YYX1/+tOQNm5AZXpeEdLzfSQqM3FNwCDnj
	 XYvI0j/0kucjjyQ0OVlXNFlWfih/iWzbuvM66GG4YMHQXOkoIzGKBkzYIYc/s07AEQRQq
	 3hS3NvoKOr/ZideT2kXt5EzSGublKyWYJrOlnp/wNj/1I0sSu7/ZYHgR5cO9iLeWFPzhL
	 pjewvNJ9EvcsTb8BNPQ3ZeQCCFCRU6vZLOAfyR3m8X/sKQ05FTQzJdQRu93yqTujdYQpJ
	 7jDjW3M8gmfUaxI6w2mZQ8simmvjTf5X3SSkV+3zyx1xj8Jv70eCd3Znx65IEUq7zJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
	b=II9h9OX0qZUG0CzFBEWfjohnWMWLQ46NWKwFZbJ96U+PiOQa8P6tOFJZUx0VrynqvtZ9
	 Zz38McF6MLiHSBc/DFnjNt81F69Ccun8sFzQnDvYKj8p1g4eVOt9H76ObQsMh4lRKC4tp
	 +PRyL+ucvTUbSart6YxZFOuUpOs2ifs8iKpnot5A57tMWaAwsD2BbuVrLWTXTAfjmuZUU
	 J1gr7FDVx9Zx4U5LXNyV1MR8eXlU8PXFSDm8hgSPu62PwEw/Kh/WYk8gDun+4k6kYDx3O
	 SjrtFanCUL8fR8lO84DCnhusyOVZC+vsGxiENJ19ENF2KJldtvxj8IazPf+IhYoBnWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8dJwdJb;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84576606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84576606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8dJwdJb
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389abda70cbso278512eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953811; x=1797558611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
        b=g8dJwdJbEDFKzsYs049qrLe9C1FYFGXp34y6W22C9s68l6qYSGjNxQXIMSE1rLIUr4
         zssa96Er/MFjmjKYivPQMiItiTzvzwq04JA+czagzQf0EQ9QFBhhGv3Az0ib+LlLU2lL
         PoT9TUk8E14945lIiaIZVUuAB//02iVUrLbwZFVqtedW1JJQ8t4208Y7U4OR8HPExDLn
         ANNQ/ZYud80/gIzrv7NkWBPTjz1whVHynLuxpxT27Ktrm/FuxvD6EJNCtY1dCkgqamAv
         3RpwqLeZC+erLCzgAn4NySihRNGC6jGqtsVUG3hMZGY69CU2R1nJWfJtgmp0SopAHw02
         gDIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953811; x=1797558611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
        b=U/P4aIVkrloc9jQqCb98lPF0agnusnwhUpFj8zSAvZt9iUsj6G4stDdv6Kx4efH2jh
         CsLO0hxf8bh5OZb3arzF+R74NKqSwDifX1Ex/1ojLJ+bhzqU7taijcLrRnboW3NmVEa8
         fa2lJ4Aa30Oe1zWA6oczjtTSI3GfAGnfoWw/JFRx/7LelBtJ5My9SLV+swWiqybIQMAq
         Kw3+1OO31IS7ct4VnnMyhtLPGacagvlOQ38o+zH01fbTs7mU/F3X89s4c1bLTGvg7oG7
         XVDnp7OpyDXifK6tbO8BO7D9ANjD+KRhMhAxjHxOX8c6Y9MIH2qYJ06qQGzhcLWAi2lb
         mmww==
X-Forwarded-Encrypted: i=1; AL+hErErWL0PtW6nACMdPzs8DZy6kKKDx6U0RoMtVdKFxlVO1DT+oVVD4vru4bXOLO9Mc6SwJ0HK1qI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2FxhuCUhoATOZ9Pk8WfM+ZXN1nIV8pLf6QdkMZtu8XH+9qI3p
	AL15DQRRCSH6Si3L4vZMS6MLIjfoJqQAXqdiDeiB7RHRuCYVTnQdC6BD
X-Gm-Gg: AZFdTZe0XVUGXaCUEQVicf0V6dBWo8x7kjCm35DS2MHhfUJ8ZxWzE2NLDADFnOc0mu/
	CVo7mEl3yJeBuzgPbxTDo6Hlb8tMUC9iJuRV039JQCtPb6qNRp68kECKHtLKq8CSjUsTAN0HDGo
	jB5kGuwxZJjO6U9xs9HOc6f7ULXVCslIQsd5c+HhW6U/fsiBz2RS4OS35CFYQYwmKYfypjeIKK+
	CMQvfaN/NEoypC6/B05g+/0uZoQ0V8aRK/6rrnbQT5u2qQunv6Y8JM2OMI0OoUz7jXJWo355/87
	osdZCOKfpYQeW0AX0dlLctebFOXa9jv871FYIpCr/g4ghYAP0NivyBpRyZ4KfAKRFpi62SKDrrQ
	OafQnhlogBOxTkaPqm/Ccrek+/AtOJ7FKvQxPL1QH3pe0KSwnnCTPgEkFJij4EX64DJ5No7+fgp
	yYKFA2LWhUDVO/3Py+Y6mHsB7qNT1lPBXq0wGcLcxy8rdBThvQImCgTgiePyPcpkrINKojVyWDU
	1mMn+T8vCMK2J/UxHF6uHlHgjHO+bdVKnLuAz+aHdAA+Vd9+u3mr5pztKIZp/7kqmOAdNFFXrjk
	RKuqlIV0mLUIogJw2HzWs6IlxGG7hYUKTdQQ
X-Received: by 2002:a05:7300:5346:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389e3652b89mr1153088eec.24.1796953810570;
        Thu, 10 Dec 2026 17:50:10 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm393213eec.23.2026.12.10.17.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:10 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7915: validate bandwidth before shift loop in fixed_rate
Date: Thu, 10 Dec 2026 17:50:05 -0800
Message-ID: <20261211015005.2959184-1-yyh94306@gmail.com>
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

mt7915_sta_fixed_rate_set() parses phy.bw with %hhu and loops
`for (i = 0; i <= phy.bw; i++)` with a u8 loop counter `i`. Passing 255
wraps `i` infinitely, and any value above CMD_CBW_160MHZ (3) shifts `gi`
and `he_ltf` past their valid bit widths.

Read the complete bandwidth token into a full-line buffer (%99s, so an
overlong token cannot be split into the next conversion), validate it
with kstrtouint() against CMD_CBW_160MHZ, and return -EINVAL on invalid
values while preserving the existing incomplete-input RATE_PARAM_AUTO
behavior.

Fixes: 9a93364d6595 ("mt76: mt7915: rework debugfs fixed-rate knob")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
index 14a800b..90a83bd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
@@ -1376,9 +1376,9 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 	struct mt7915_dev *dev = msta->vif->phy->dev;
 	struct ieee80211_vif *vif;
 	struct sta_phy phy = {};
-	char buf[100];
+	char buf[100], bw_str[sizeof(buf)];
 	int ret;
-	u32 field;
+	u32 field, bw;
 	u8 i, gi, he_ltf;
 
 	if (count >= sizeof(buf))
@@ -1401,8 +1401,8 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 	 * stbc - off: 0, on: 1
 	 * he_ltf - 1xltf: 0, 2xltf: 1, 4xltf: 2
 	 */
-	if (sscanf(buf, "%hhu %hhu %hhu %hhu %hhu %hhu %hhu %hhu",
-		   &phy.type, &phy.bw, &phy.nss, &phy.mcs, &gi,
+	if (sscanf(buf, "%hhu %99s %hhu %hhu %hhu %hhu %hhu %hhu",
+		   &phy.type, bw_str, &phy.nss, &phy.mcs, &gi,
 		   &phy.ldpc, &phy.stbc, &he_ltf) != 8) {
 		dev_warn(dev->mt76.dev,
 			 "format: Mode BW NSS MCS (HE)GI LDPC STBC HE_LTF\n");
@@ -1410,6 +1410,10 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 		goto out;
 	}
 
+	if (kstrtouint(bw_str, 10, &bw) || bw > CMD_CBW_160MHZ)
+		return -EINVAL;
+
+	phy.bw = bw;
 	phy.ldpc = (phy.bw || phy.ldpc) * GENMASK(2, 0);
 	for (i = 0; i <= phy.bw; i++) {
 		phy.sgi |= gi << (i << sta->deflink.he_cap.has_he);
-- 
2.43.0

