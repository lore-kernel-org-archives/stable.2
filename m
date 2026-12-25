Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209497;
	b=gi0QZpdm+m5UZpquk/oSlm38kJlHqjckiiars78e5Dum+Pprny9d/eeceregiokkIaAu
	 /g9SL3RRiqgqtUAtK4Ho2zOlnsiksOSym34IahQtcdrpR84DDw8S57DrL8rXVeoc6zvPG
	 eZLiDobiwJVVDKVazDvHffmQ+M9n4zmdQLyjM1oHkD7Tw+MlROxJD0kRHzKp2YOsoF6v+
	 6MhNUZeORTFQ8lAV/V+DI85lTAngIIxeORDWyjcPv3WKMast1FLdS7He+0a1tKtG7z9cF
	 K4eY7U5mKT2UHN7+WkJkZAxWMaK6lpbBamYfcaCA7Xfhog9aDtu5Z0OuKQxn/cd0wsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C73Q+mkG6pjM6gifjvqkHNfsuOY3vRKBSdaUIuRlswc=;
	b=fz6JtOvhyjqKwcibSw6EhDk+SyE9rmEfdk8uADvOnNUZhZdEmdtJYKjB574lvnsXwPEZ
	 S1QMoWQy/QVAsRf+tBH78luJKQDpZ5Rqr5Vv/QyvaLTXTqy0YsWPvD5iQxvoTXfDCBzPQ
	 eOyazUsrbJyoiprwZ3cJfyuIfNOI7iMu37MzQRvLXjGt5haxJipniAfgUl4IkoADfH0hd
	 ABxqfGAE1e29mpgrv/3DyNVJu7aTrs14W7WLrTWYxgIMOMtkJOHrExB2casQdQdOKxe9F
	 haluwDCMFqlhmKE6bGjvHnhVMGiBbKyv/AcoXrMMMJUX1Tokpa0/MlfGqbgZQBHKBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwlKvdFu;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94249606A329
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 14:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94249606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwlKvdFu
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso24829695e9.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209496; x=1798814296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C73Q+mkG6pjM6gifjvqkHNfsuOY3vRKBSdaUIuRlswc=;
        b=MwlKvdFu1lzFmJrWOSTJLcTMgwm1UStKwcCAxJWpSFy+pPJXENVK7elgklHNI96ggv
         wZS+/tauozmARznIng34/aj0JxNTHxT3pFfhL20OVpWwBF0IjkUppW18h8pFUHCqwlyZ
         H49EVAE/to1X9Vr9QgPClr+MmhjYZHlTCCrixuCkrNkzL4Xy9fV8xxKCF7CnYvy/dZSV
         s3KY6h/B1UOJTk9e3qEygZZpZk72RWwDJUVO7FH05wWj9/rSfBmfQkXcA7OPUNCC2zis
         URsLn02gZLDK1hDz7nNWeYueY8zIHaCMFl823ekTSzeKlSDl116jPVZj0bqddth0iBon
         wo2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209496; x=1798814296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C73Q+mkG6pjM6gifjvqkHNfsuOY3vRKBSdaUIuRlswc=;
        b=k8T2hy28pJyiYSXkiigNkaq1sx9ohPaWiXPlo6r68oyatTqp6QbHFdTxJ8uHIW9nIA
         GfpiyzN3BfaOOvqErvD4dLvVO4O7AGkvQdQrNc37CM9cYnmXmlJTE1ROxO+dv3Z22eSJ
         z8Gk8Y5qKIkiTvNWkSZjQgvpmmMKnt5o21cAR6azWkObZpzZPBnQFpfd9K4rVjIOFPDk
         gtHObI2KS24EHJDtW04mmSIhLYaJNaBXpSBiwr3nTmvTJuTXyjKE5ik/0lpn+T0Q9cNZ
         Yq+x0OxaG2lEPMwVcLf/ZXxLtd8jU0TxrGS7Gw6VOH31sHPeyl0ZfwB8MgIJi+fA8f3U
         LgHQ==
X-Gm-Message-State: AB4q+uGrjJ8gawHyIt6L5XvyD8cjzP6LMaDnFkuL2jryllJNtfquFBWr
	vECVIi/qWYUjhitnCnXKwGkV7MpvnL3RVFUCKehdeF0lg8zyUqp7iwdZ9td3VgGyjjM=
X-Gm-Gg: AZFdTZdN14vE424L5KafPMbxm1wSL0X1LOoWZKqc4ihmVxpSUMElRDQD3rGGiTFC7H1
	gXo4BSA10A4mqRVt7XkrtF060DaEApn8LW+WaWST5DlNNWX7jo5U9+1jmTY2Fb0b01iYHQgjVd4
	r43NpW3KSgZ5n7KrO9eK+AWlpw+t86Wt/VEL6PSJSOZMDfGcnl678GkLhr++431OvyMOOUm0dya
	5Fqv/cOp+OsDjpF/+cLUJGn9cPtpCChIHFtZ0LeJrRqvrOa+geYeKwNyHDX/YUZ/fQUc9Dq+ogx
	hvTR8mJB9or0gADlQRuDN9dUMscqmffZwG9UYFk5W0MJyPi4vomoIa7sf64lqpGyGT07AQ/LPrG
	AiKUL7oNQXRWfDRQXgVE4XZS8ihTw+HxZ+nOECZINYUswflAQemZXxMk6+lI0XmyX9Q1Xmk3WR5
	ksIvulWxqOhWcBf1MuVtl0YUUQ1nQySKYhCyboDXALpO6Oqo+c0SlrKM509fgfh82ZivT0AR5RF
	gMpjsytN2DZfWN4l2WE/FGgunhz7hznbEWmvA1JT+sMWGQTDKhHMVSwfsCNdqGefGdlDpeb2WRv
	cS1z/VR2uV6xYCGgpQAVcjls6Ro+yVvVLEbkqWwAHyN00uqBCZrA4AxGYI4oDmJrBu9b0teH0Oj
	L0rE8oGrVGZMEPLSvTiAu47b3jRemm0mFeFAii+flseUyWiuJEuc8iZJDhvAycZSapKLx7AJ00g
	nYVDoFuH5VCEjb1bL2q0flY1hwQe49wse+FV0uxqGmNM0k+aL/QAwpCk712g7HHYemeBdsEPzzn
	WgC
X-Received: by 2002:a05:6000:2381:b0:4ef:9d48:1176 with SMTP id ffacd0b85a97d-4effb7b54dcmr19361088f8f.1.1798209495953;
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: [PATCH 6.12.y 2/4] wifi: rtw88: Handle C2H_ADAPTIVITY in rtw_fw_c2h_cmd_handle()
Date: Fri, 25 Dec 2026 15:38:11 +0100
Message-ID: <20261225143813.23176-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

From: Bitterblue Smith <rtl8821cerfe2@gmail.com>

commit 13221be72034d1c34630ab124c43438aefe7e656 upstream.

The firmware message C2H_ADAPTIVITY is currently handled in
rtw_fw_c2h_cmd_rx_irqsafe(), which runs in the RX workqueue, but it's
not "irqsafe" with USB because it sleeps (reads hardware registers).
This becomes a problem after the next patch, which will create the RX
workqueue with the flag WQ_BH.

To avoid sleeping when it's not allowed, handle C2H_ADAPTIVITY in
rtw_fw_c2h_cmd_handle(), which runs in the c2h workqueue.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/96e52b03-be8d-4050-ae71-bfdb478ff42f@gmail.com
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/fw.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index fd3bcb4..50eea85 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -326,6 +326,9 @@ void rtw_fw_c2h_cmd_handle(struct rtw_dev *rtwdev, struct sk_buff *skb)
 	case C2H_RA_RPT:
 		rtw_fw_ra_report_handle(rtwdev, c2h->payload, len);
 		break;
+	case C2H_ADAPTIVITY:
+		rtw_fw_adaptivity_result(rtwdev, c2h->payload, len);
+		break;
 	default:
 		rtw_dbg(rtwdev, RTW_DBG_FW, "C2H 0x%x isn't handled\n", c2h->id);
 		break;
@@ -361,10 +364,6 @@ void rtw_fw_c2h_cmd_rx_irqsafe(struct rtw_dev *rtwdev, u32 pkt_offset,
 		rtw_fw_scan_result(rtwdev, c2h->payload, len);
 		dev_kfree_skb_any(skb);
 		break;
-	case C2H_ADAPTIVITY:
-		rtw_fw_adaptivity_result(rtwdev, c2h->payload, len);
-		dev_kfree_skb_any(skb);
-		break;
 	default:
 		/* pass offset for further operation */
 		*((u32 *)skb->cb) = pkt_offset;
-- 
2.54.0 (Apple Git-157)

