Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634792;
	b=3tCrxqFVhDDRBn+hZYCMHT8MCk254giZ1KPwg4VbFHq7svO7ncIGf3DksFMxvGY3nI09
	 WguLNel3GXM1tDvQAzc8qSntS4FTEx09vI+GPNyQbuAkQXVdMyRo/jtA91bjSLPebnzi1
	 nimqjyfSaOV0qmpTlItMH5LpFnfUwRy0/ynRhLriePByHn0oIGov4hnEuzU8T+qeiWcMo
	 DNwOaqwM+GunNLeBJkROOS5B60asehLPqoiidupgeuPVtEmbKt8qCJqxefdIuILkuwXZK
	 X7ghm1wQq0KybLY9PVe2T7Vao+KHRxFi028gYo8iZqit06Eq9RzETmE7c6PfRkYg02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ijgWcLPRmTAjouOzXOwIHU1XtLlhwQX4fn4bjvurDlg=;
	b=Pyum6dGUOOFKXgz5X0dB/uHR75x1VRxNaBIY5iM2ZRNOkSkSQeerpFTE1QPXW4McqnW0
	 +VGAthCfK5T2Ne4FYb7NNNGgwrQLn48M75JxGsZMY/MZ5TSLCmtgoMNI9TaLbqzSebXRa
	 8waVh52J1tLayKxDsJifuBYDN1RqnfGB7yHG1tGov/4Dan5o0DaRpud7PjsHTC81VDyx+
	 IEMpGJmwCDf0sbDzkmzwaxkO9sIjalkyVRxlLUiDqGsGe8ffPN0I4A+2VQkYWWUJFghMR
	 9T+iyYNdlBMtP3y/E9/a/RliDZFhn8jMWIN64DDt6rQ4dODAphDy/C4LIBfV5XYuhsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBN7U72d;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E579606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E579606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBN7U72d
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so23967861fa.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634790; x=1798239590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ijgWcLPRmTAjouOzXOwIHU1XtLlhwQX4fn4bjvurDlg=;
        b=wBN7U72deo6dEqG5lDCosnRQBcgEMwhFITVmj2StvgPpPCJ9BRBDMzL4d1pweFeQyW
         2VaoHuSYXrqH2A5FvYn7/AOFTmOHmmre+KjyH1jrfVhCoyx7P7f3qzwlEU5Uypahm/u4
         dFB5fFMD7sh+iDDzSsTT4sZQcfOCv6c5hNWolqnZm0dof3boJAWFWTbhP6IwF5/fy0SI
         NvP9iyvX9N4KJQciokFD2cHxXXzTEOkb1Z3LgGVx7nSo/7O/ngRPmOizg01HJx/46sWL
         srq6yCh8v72bvAd97P3TV3qGq+2W1szKS8LbK9+3HgAP7paBJdvlgUVZblenSM7tviux
         8iEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634790; x=1798239590;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijgWcLPRmTAjouOzXOwIHU1XtLlhwQX4fn4bjvurDlg=;
        b=gMoSxoYJbYTcq9dTqw6aaIzR9xY366VRz9XPSg9ZYuipAATiH/zjAqs8S1mXvGIv3X
         /7Pqh31yc3w3JqxIkE2tDc9JjPKfXD7cjoGw7+ZgOEHApeKKyuSB94dENVcAw8uR4u/O
         Jv1Fns/Yf4RODNvMDtRLeIlKPjpwM+0YrQzHQMAkSrV38xR/2wnSpr23jh9dCInLPytL
         uRBmigikYVuPTm4Dzs4Rgfcy3Qy1CzDx/AgFhtTUUEWg3O4SIuf9xNsozZkIrhUtVaWa
         qGXtKYmhpLd2w9A85NvIHjcCea/HbZAk7gi5OiSeo3AbatN/tBgB1VSXQ1IlJU8CPf4M
         AUjA==
X-Forwarded-Encrypted: i=1; AL+hErHci44h5nJGTuDtLJ6uH50jIqCJo/kpma2vjHL5kgKJJp4smd7h9tA0CGNO2fGHg/X9JHgJdGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAg+U63pESBNbVQHqDmuWGOBIUR2TquYA5IkRkkFsWmtsoBsfq
	uNpKByf4zoiOVzJR8grqLT/iKK/tdAXp0Q47miY2HaSO8ClITe/qQUEVlwqeCoSbRjdipA==
X-Gm-Gg: AZFdTZd/nVLRNmsfFSgLuv4hGf1K+u3SwORXxWQ+6bv94wTOWxxz3c6OvTNM7UwFL48
	V2RgLk03eW954lvjrKlAD1MIug4aO1cRGo55rnQkPRRI6vmyE8CY1J5ClJrO2vbUNDg2Xi1UWxx
	GtXaDPYu+Owa0stN2iYkfW9ctT87bBABX0ZvXxosBBrBHI2QXLyYLWCje8QDn6j+ODPrjAP90Is
	vB2PdKH8cLz6l5LEwQ5BdtFNjJeHtnu2Y1PqtY9qO1EaWWtlgbXM590JlPsPCUdFUkP3VDm/lxa
	fAwnVbUo6LSazdKn0dswYI85+nNnt3I8B4MbaTydQdRp0C46HPWgY8m5M6Vk9115YiZ+rrZdLdH
	yfnjKpBV5EQcbs5v6f1+Uu//mOXYn2uabRirQMZqBm9OBQSIXpD8Kl+QmG9ITZXrekSesLGTyCc
	+go5+4NbHzUjts7sW+Ijn4vu3BGmmXh/EKcBcRKrXkHowg06YYsjSEE6Lkp1SXnfD/lvwlDPA+i
	SpQWAS8OsQBtxzThgn7pqNegWx7mL5lPO8SmkHs0g0jbHCMhwtgWxWTSCSd3AF2v/zJelgSLg/a
	W4OnDcFh6uTMjvjmIPAUCu59NF9N2sNq+0zeCwtAfFR61HADSrxYs+MkhySYFIjyXJbHac8grpw
	QXwIDby2MxSJeJXx/qLfShT9J+fyRnVjNEgjGSXIZfBE=
X-Received: by 2002:a05:6512:3b07:b0:5c5:7c50:995 with SMTP id 2adb3069b0e04-5c57c500aafmr97883e87.67.1797634789505;
        Fri, 18 Dec 2026 14:59:49 -0800 (PST)
Received: from VRLab ([91.247.76.18])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm455941fa.22.2026.12.18.14.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:59:48 -0800 (PST)
From: Heorhii Yakovenko <realbloodik@gmail.com>
To: broonie@kernel.org,
	Vijendar.Mukunda@amd.com
Cc: venkataprasad.potturu@amd.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	Heorhii Yakovenko <realbloodik@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10
Date: Sat, 19 Dec 2026 00:59:09 +0200
Message-ID: <20261218225909.8647-1-realbloodik@gmail.com>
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

The HP 255R G10 Notebook PC (board name 8D22) has an internal
digital microphone connected to the ACP, but the firmware does not
provide the AcpDmicConnected property, so the DMIC is not enabled
and no capture device is available.

Add a DMI quirk entry for this board to enable the internal
microphone.

Tested on kernel 7.0: the acp6x card is registered and the internal
microphone works.

Cc: stable@vger.kernel.org
Signed-off-by: Heorhii Yakovenko <realbloodik@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6fc..223591806 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -1026,6 +1026,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "GIGABYTE EAGLE 9MJ"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Hewlett-Packard"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D22"),
+		}
+	},
 	{}
 };
 
-- 
2.53.0

