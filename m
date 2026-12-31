Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749067;
	b=d1xxN7tpTuLnDBwMjMO5sTU/pSxBVfhaoKl2g9IXQyfMW8vlMMeV7NsZJiINf7wrvJKT
	 tGnupeQrdhnFCQGizBl+o9qqfyw3She0zVHwC46QXzhvrqLjWjQ6P3H47lTsAaz9RENFT
	 CpKfRmAYVXk5azWw3djM/Jpivig/29GhSzR4DrC6IcqNe/V8Ra22Ims6RbZZLfEoSYavD
	 AVriD2SwRGzdiONkEJMZ09mUjjVLyHJiGdycqARiTi/cnGOr1OnKcLPu5imZd3jet18PS
	 PGQeUTJ24Ui1b3fGj45g5zIRFCIzscc35Cp0zNS5szWXrWGjOnzUqH4+SDUs+9sQEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FZRbrfpNEUNbBYA/jYu06zuV0m3wxjuozDYPYoPtUOI=;
	b=iBpcDgbHugvZ40ZWXdqzU4X48xgOmwqD0Pl82k113M3PGXKbAFrCLo4cuGw85hQlANu9
	 7GM3HMYbiytGEz5i/hOH8slwxAYmSXrSrGEhpuNx/znZYteWMziGK+FJihhwNak1+uDEd
	 FZBrhk1m0PaSYOndXYW5QmGy2Javw8ikYBrl2Fx4la9yt2jt+h/k4uVr60m1gd3Qpnwdz
	 gztFLhu+QPEfDg1DYfTr20ubvxonF1WjyxJk4PCQ5Sr7SES1ZhNYwROLI/8B6Y0eHTaTp
	 a4MzSasq+qEfLOnvhoaei7noSnZ1Tx6jvi4usxS7VjiOBS/OeU4RCTAWzSRoov/UK5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06r+teHC;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA934606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA934606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06r+teHC
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5199588b3a.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749066; x=1799353866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZRbrfpNEUNbBYA/jYu06zuV0m3wxjuozDYPYoPtUOI=;
        b=06r+teHCYIzE1/j2Si0B1VjqzPUEW9mVjQBB7WQsatMS61yS4qQFlMKncaX2gkVT/Q
         yL4+uBLxbTIo96b1notDlnpTVwXb0QjGxnOzaHiO8Fqaaxhi4Lw/KaAzlkpfW7SznI0u
         rj1H2WmGble5Fb37vujUnm90GINUX6Nxxn9qBn5jBw2gAB2VPN8xCd791k3nhqllwe7b
         2u91x5GNxCswykongo7U8HihsGakpn+FND3NLRCIc1PpNjBtdRG8/Oq97sXNZJVD4LWl
         5BBNn9ubniaC+bmZycGLlMDcACA4ee/lsE/ZK4TRkx/PIBleCzIoowmDKWgFLER7/aJi
         87Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749066; x=1799353866;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZRbrfpNEUNbBYA/jYu06zuV0m3wxjuozDYPYoPtUOI=;
        b=glunP7CQfyTUS1/MTLENu0R68vn5OlvOEt5tqgAlUdDDW7ZEJQGYZhV6/zradtnj1F
         7mp7xyb7XqPrtn/v+QVR15sbnXPp58Ou1hyIt47AQHbFOw9p8qMQfkZaenbdXnOQR9Uk
         gNipwLvNU9HNrJrEELrqKlR6u0gsgWLh8tmCFqBT0OXg/jcOttzi21Ujf6iimoffe4JD
         C6TQBWjBumK0eopQN5Akz8aWAfv7Ht7JsB2hD73YrTD7wbdYNpAxxeHvSFQvknG1QAj6
         7E4CtEzlaldc/tpUVUjP2imvCENyOzRyRyxpkEJ7+3Nll1iP0cDTA94fvyv18v0b7vwI
         fp5Q==
X-Forwarded-Encrypted: i=1; AL+hErHLE0l5zjAM4g/38ZtJpVS3OloE8SauvH4H64aUIwchtlgMBsS+3DeEi2+gQtw0d7kkgNnedsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIXHtV1Guo8QaQXMmgDgj9deJP5/lpNWPsTGvu9wleiogcqLTS
	vMEb9+PdNwfmVASzUWBVJj2fvuNN67esJ5tTICG7y8oe653oG549G2VzXNCFFTXjlas=
X-Gm-Gg: AZFdTZdIuZF0AR/TgkSK+qSijYFp1wqEgpT/0pkswZjV9eWP02IJKcV9rehJabhHMD2
	nyPPmc1+qBTp7RuHBhmnKw8/DhEmMqE6Wnt1HRaNQz5aO67Lls7HxhOrq2T4dTBWIo00iRCDwYL
	MjtH32kEYSnTfwmp6NoZQzJotFInEMSNEXRXfiQU5OmbWReoEg4RwCcX4uvbQq3Vszb8wWavWvZ
	W42DeYRSsGcGta29ngy0FQlXORT0JTexBpdixtXJVKEMkBJn0fPGkjH2Uz9Ads4zN1Kg4U3Wuyj
	DtfmUddHnI7dgGZc42C/kDHiOU6frsNMoQ0YxLxkh6b1GWdpsdA86wufPpIDaiLcfU19s4GstS+
	jtPPyEVBIGHPzpQu968UBE2Y+uNl42jApPdQWKxxk2SZbyqksHkC6NanDxL1kB7xDsWBz2xiI8P
	6aChTriFRu4IB3Z4rIVCGr6AWANrJBOm8fZOE17t6iN2Y1SQNbEzFiEaMSeX1657WxR4uUyvK3j
	sR9k4fqsYyZanql2+SvyFPatuMRaIaPBXWutNhyHC3CuA+3oU1lzNwMdhsuMjxiqGLzi1pLbYKw
	29J0nqURELgd2eHQx/G2le6QqX+9eeax8a4=
X-Received: by 2002:a05:6a00:aa0b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8f26f675997mr18188930b3a.3.1798749066226;
        Thu, 31 Dec 2026 12:31:06 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm27321382b3a.32.2026.12.31.12.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:05 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: oe-linux-nfc@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] NFC: pn544: i2c: free the IRQ before cancelling fw_work
Date: Fri,  1 Jan 2027 04:31:02 +0800
Message-ID: <20261231203102.3228021-1-0xbeac@gmail.com>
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

pn544_hci_i2c_remove() cancels fw_work but leaves the devm IRQ
registered until devres teardown.  The IRQ handler can schedule fw_work
again after the cancellation, so the work runs after the phy has been
freed.

Free the IRQ before cancelling fw_work.

Fixes: 06c660340f1e ("NFC: pn544: i2c: Add firmware download implementation for pn544")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/nfc/pn544/i2c.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nfc/pn544/i2c.c b/drivers/nfc/pn544/i2c.c
index fcb0c7e..617f859 100644
--- a/drivers/nfc/pn544/i2c.c
+++ b/drivers/nfc/pn544/i2c.c
@@ -926,6 +926,8 @@ static void pn544_hci_i2c_remove(struct i2c_client *client)
 {
 	struct pn544_i2c_phy *phy = i2c_get_clientdata(client);
 
+	if (client->irq)
+		devm_free_irq(&client->dev, client->irq, phy);
 	cancel_work_sync(&phy->fw_work);
 	if (phy->fw_work_state != FW_WORK_STATE_IDLE)
 		pn544_hci_i2c_fw_work_complete(phy, -ENODEV);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

