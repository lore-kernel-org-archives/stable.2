Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221220;
	b=rlUhr/V1yDbyJHvuYj3g7qq43/Ath6e6qu3Og24FSl/pjcT3rz/uapB4tnOV/hbSsBgY
	 V5aQ5MAvsqCTTqYHzr9VF1Eq08ZL54p3JIHWNeGLRMJw8Pu6tt9nveb5oQAA01PS94du3
	 xlNkEdlr2xtqLLUk9QrqljucK+W/6WUL2Ka8ivOloxK2WHk1kUbT6F618nfM8G4WxcfcD
	 2olJpivo1XJhAPN1w8laqgrtC64e1ymTZCTNo8sv7iVSBazYYEp4KIYp6AccoO0Ipabox
	 HS+YnLiIjRFXYfC6BX3CmjQVTBVJ/9VD/Xwu1ZS06HEGth9avxd9GJ46Tq2Wz+AcLFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7kqR1l/b5h7Wi99PaJcjcRUmORihko36wA+LNd1GnUE=;
	b=buHpJMcHvw+hneRvBOsCAkDw24/rAiMCj/DED2dmRliK8l6M8bUwjJUeIfPKHfozgZXK
	 YuVKqPmsDpZh7P2YWUJoPw/DL5cfOchJIUUss4GKBsuObc1QqTzQJxxvnuhoy7awssr4v
	 UNozPRHCAnDmvmxwKhoI3M2C9B74tFabN2ZqwxcTrusIrZkGtak3npAl9eFjv/agTKr08
	 AfyWTQWWSki0QJA1K73aj9ZuaSWhthgAtLTLyQgo6/XcEAjT4yuwiS8UVbdc3Mxb9+Imh
	 Qp3mOoTQjpvXZE0nQedD+rjTuJ+VM7qw8VKoSEVn+pcDGEL2qQhvb7jF8KWzoH2euPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuUASfqt;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01B2606A324
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01B2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuUASfqt
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923e1902276so29186746d6.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221219; x=1798826019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kqR1l/b5h7Wi99PaJcjcRUmORihko36wA+LNd1GnUE=;
        b=MuUASfqtlNfYJ1hE+Z0kMEAmqoUgSCuHlNPF+BsvjOVgBxDFYvYCcCYFbDeftjleOI
         K9fHonwPlyzrz83upDTeRphboCSySC+ICDYX6RVQfxqCEqiLHX61zwzDZE1uLKoHaG3r
         Lxw6GOhxvwUDMaY5QaVdepprLrHdfeSGhMGab7bmW/Z0WAhU4uRJWqqYOoGuKcYk7QMA
         d6Y54RjUyo9Zi70RQYW2YPYraboPBJJNRUAhaBn9HJBqm70V2nRB7fSVx9hhodJPx+ty
         EvqCyNCqstyAu733kon6x6Fr9NbiBd/wczM4+dP7IH3jRAfQUtCMPBVAJrFaYgv3osHM
         Im7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221219; x=1798826019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kqR1l/b5h7Wi99PaJcjcRUmORihko36wA+LNd1GnUE=;
        b=WYHzdMIgUDIPRTT9rftmpVEnWw2X/Ly/DPb86NOo4z4tLSOGT7UO3zyM7BR9SirWsY
         eirUDSLqtxnX0DfVMA+edqGiMfbnzO/+YWjrOGFkM02AjuhuBq6WPklVdlLJk4tsNcyW
         6jCCwqy20l4dZZcP3VGuklXpZ2D++dlnEqJbveD+o/FvpkPNbsG2fHk/FBCkOnS30Il7
         umsG4WsyVALnRSbvz60D5K9bRsovphc+WngL67QtocuWxV9+D376+EzHSOrVXn/Yee08
         D/apxbbztWMZpueQB9xS7RlUAePofBrQ0Jt3hJgbVMjtDK1zjclPr9ycOnnvUUtbFkDZ
         j3zQ==
X-Forwarded-Encrypted: i=1; AL+hErE36JnS8QVCS1MrdJrBuLwoxnfnm2JcHWCZlK6hYaSPC8YVBCUKNwvqUVtNvpaeXxIo4iP8oCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6DiHr41U0BM7x6rSljM53Zlq74mbTF/TZ5fBZpNvWD46/BlO9
	MDpY7IyIv2ZectcmnpLzcr/TQzpidQXdxAdDV9/pybxoiTuWjZxajRUTpkeRLg==
X-Gm-Gg: AZFdTZdnlg4cD0pOmVBYwvom+Ee8Fu7qa+I43IEp5OjWscRZlyFzE7JQy7/owiA1EWb
	IaY8Ma5GnfIhnuC4QmXzxikfgInHGv1VXVZ6DYhxJaS/R9MVrAvJDRbZOkbHqF26rylPsbo8dnd
	wUJIzGZ9MbhAkRRqYqLyCkKdNAIT0QBElM3YqaCKijFNMLLW0Lh/vRXDChPTAL+OHMvu4TnUFbC
	cSDvwRq9DxM2cZcClI0rZtggN2XftB1N6kfMtl87udw1lTfDAGv/7g+9M/BC96nQP5lzmeMtmfq
	qha4leccIuCT6I8IJoVtxJHHsYeE+Bj7toavzKwinjnM5YpZn4NTSWRuyj9ksKDptiSSPGLlCHH
	Csd0cEMUbrLYjb6hrFjtx6JoQHA9dc5RecgH+H6ZC8hHC+yuWyJLnuZ5swrZUgqn52yBDSyBsK8
	uxtyZtmIX05JALkARrntOhaIaYxNXYToRSAaUcEyK2yCRB1pHVmhRDfjz/gK/aDVrB/ToqrvZaj
	0Y88qEe6ONgnXDVMrcSf6xdAjZ70MQmOha6/23kAqZC628cZEBA2UD8BRy1i2pwIOQG1245gx6O
	Wb26HLrQZ5t2sxOrGsfqo59/eiymnjfoA5qI9EYgU6AQx6a+LvBSRK9AXR4msreJXlNgW3UZtb+
	pVSBs+ZUmG3X3WXGJZBDt6ppRz6YPVknYt6b8pZnuop/acRATL5pnJCtVlVRqFkoO6OZDRjA0KP
	FndycSSm+LIhbJOk6i8zc+VqSPy0R+Hd6QXYDdqoqLb4zfMw==
X-Received: by 2002:a05:6214:27ec:b0:924:9382:1582 with SMTP id 6a1803df08f44-9249fb7c321mr238828556d6.1.1798221218498;
        Fri, 25 Dec 2026 09:53:38 -0800 (PST)
Received: from localhost.localdomain ([172.58.126.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm104564436d6.1.2026.12.25.09.53.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:53:38 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
X-Google-Original-From: Dongwon Shin <Dongwon.Shin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Dongwon Shin <Dongwon.Shin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next 1/3] wifi: rtlwifi: check RX buffer descriptor before reading the frame
Date: Fri, 25 Dec 2026 12:53:31 -0500
Message-ID: <20261225175333.40665-2-Dongwon.Shin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
References: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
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

rx_check_dma_ok() is meant to wait until the device has completed the RX
buffer descriptor. It is called only after the buffer has been unmapped
and query_rx_desc() has parsed the RX descriptor in it, which is too late
to protect either of them.

Call it before the buffer is unmapped. Only rtl8192ee uses this callback.

The problem was found and the patch was written with an AI assistant
(Claude Opus 5.6).

Fixes: 38506ecefab9 ("rtlwifi: rtl_pci: Start modification for new drivers")
Cc: stable@vger.kernel.org
Signed-off-by: Dongwon Shin <Dongwon.Shin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/pci.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/pci.c b/drivers/net/wireless/realtek/rtlwifi/pci.c
index 4c29d9596..269d22529 100644
--- a/drivers/net/wireless/realtek/rtlwifi/pci.c
+++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
@@ -714,6 +714,12 @@ static void _rtl_pci_rx_interrupt(struct ieee80211_hw *hw)
 				return;
 		}
 
+		/* Must come before the buffer is unmapped and read */
+		if (rtlpriv->use_new_trx_flow)
+			rtlpriv->cfg->ops->rx_check_dma_ok(hw,
+							   (u8 *)buffer_desc,
+							   hw_queue);
+
 		/* Reaching this point means: data is filled already
 		 * AAAAAAttention !!!
 		 * We can NOT access 'skb' before 'pci_unmap_single'
@@ -729,11 +735,6 @@ static void _rtl_pci_rx_interrupt(struct ieee80211_hw *hw)
 		rtlpriv->cfg->ops->query_rx_desc(hw, &stats,
 						 &rx_status, (u8 *)pdesc, skb);
 
-		if (rtlpriv->use_new_trx_flow)
-			rtlpriv->cfg->ops->rx_check_dma_ok(hw,
-							   (u8 *)buffer_desc,
-							   hw_queue);
-
 		len = rtlpriv->cfg->ops->get_desc(hw, (u8 *)pdesc, false,
 						  HW_DESC_RXPKT_LEN);
 
-- 
2.53.0

