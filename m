Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953393;
	b=ygtzKzj+LlyhFzodFiGq0t/U/IDKmr/EGDWQf5EGnMRTr3R8JvByToE/MzMuv+L4N8BL
	 YwQnWCOQJFF4+bOXpzaeA2isQC0/FoMd6W9cfdnaYKvsk++oMRIS3rBYFwrGgeJOJ8oML
	 PPFD3tnZC/GiyIWijIcJ2cCk43JCJeKMRVGkmthl229S+rZClf+4EXhO9WuhxWQp1Crju
	 YZWqE6vRjjhCKXwuZv7kiB9yESxljddCrM35YlbnAFLFN5Ta1xBbYGKoa5cdGlY2kpTh2
	 vVOwz48aWCQpbBkpfWoBG+ig4plO7XqVJKKgSW8MssmFzuk3Ca9xgBLuKIqBwc4bByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QmJVT3uVK9KMY0T7+n5iVqPGz+hyv+r+JB3jb1tf9Jw=;
	b=gViyaPNqnXemQLam3scHuUyq4OPuM2aV0jPfWkWKBwZgZU0NiikdzChIJ5ADZa+Y5lsq
	 iBx1g0osh/BMKo7CDqa2VZeA67tY1yH8o33frDNdj40gSO9/2ne2P3PnBsmq5LrMhX2VP
	 tYZGt1o9rO1JMqf5RJ3HxBVMQF3yrDRtXJmKZrakPl7Aq6McMa/NQZeUXswcXJ65PYe4l
	 imc7ZORFm+OEqMpVJ7cr9Z/V8XgqdN7dElkss7FKRBF3qBPmo9ObnuQz0Tfflb+2eInE2
	 vw7DRNN5OQJgYNp7Wu0u9A4Vuyu6tZWQKTFDAid+iwoSQsOzvseCi11NfvmMcYl0ACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tSeJvOd;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B949F606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B949F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tSeJvOd
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so479495a12.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953392; x=1798558192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmJVT3uVK9KMY0T7+n5iVqPGz+hyv+r+JB3jb1tf9Jw=;
        b=0tSeJvOdWoGh51R8cU3NGDJifJDIyHu5IV84AjC57DvODcztBJskLHLntZm0iw1G1U
         NnzCqYTqMmkLj1ETKVF5gXC5nDgl/xIgtk4VX1BxTiDC9+BOMsbI+4WiPJe9RtSWNO2n
         TCydbX1h7disAfKGf9X6wplwV6c0+QvJbsnl5lTrrEMcNv9shkrPpz6hNIpMDScMB55a
         DPvbnxSMrNCLAYi40i08HQbkTu1nP314dH6NyDF3YZwrdulJPThgzWTQ/2LbgEX/Oufu
         xbNB+oj5dPv9DaXzHQmCX91403pMWt0FPX9255Pcw3ibmKaWWxhwd6ygJkewZ94+xGZ/
         gQ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953392; x=1798558192;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmJVT3uVK9KMY0T7+n5iVqPGz+hyv+r+JB3jb1tf9Jw=;
        b=gvtKrYIMd5KKvXp6cnVGsz7/nj0/OGIQKJkuTFXuqOaYjVCuUhrrQ2GqeNj4kmmAT7
         aUUqQHvhUfssTLYh08LcG6/Mr5Ew03DPM+hP2lBdRHk7R+IjeIzXd5irG1EZFLuNjluR
         Jm/zI9m5TRCMMtxBdwO6OYXoNJVSbCq/jeDE/ZIxaFVVpLx2maRSMMhZ8VWvCVK2Z8ex
         8FyDRHIKcewKe4BuoKrikuBlLulawD238H6Kh0iuwKi2aWksiLxaDE9sxVuJddZNi5mv
         kGS0MK5kWtV9EyAhCin9/L8zRNZ1Ak2834hZQVIpClDpvTs+4XUAizbxqWKpmvCzsm3Y
         a7fQ==
X-Gm-Message-State: AB4q+uGszDUjJM00LHrmaYf4NQABPKKWnIp5Bqq/TZKRwoRw7rDJ5u4d
	Up2FKIPq01hZtT7Beqv3LDPnRfojNP957RzNbRje4n7qIOyPEcGDPRBoNUFAEQ==
X-Gm-Gg: AZFdTZfDHodnBLyBSw+FmlcokWi8g6Qu8n/KCkK29vsp0N5+36upfJr9l1IvUWNwD9W
	uqjtUBUb3RQVXaYD51OcQ1uLzdUXUp5DGfkhaOa85ObCsW8ArB5Ob60t4pkI12UULpzkuq+Zurt
	Nn8Bq4bFsdfNIrKwbPP6Ymh8RETnr0ze8ne+0oEfP3nj0FwjQvzFC8gsJ5CDkdYNJioOHu75je0
	zIkMBfamc2QOeXSrPCVSIFBVC0gnrGo/RUFlVuRHZRdx5DC3JYD09j2duXMamnrsBbgtZh125ko
	8igepaxuWVbhJqFTXOOf4pe57DB6X3P6Icu2nA1cj8fVuBSEUs3Mn0mpLOUDwCznmxTpzHjpPhW
	WKBRNvCNA3+J9hTBRLwcBesCG7slwif2HUD064UhGkJEHGveyZI5GKwjzR0RPiv/i6k2GJNpiAp
	M+Y0m5GmsIjAbRS1sXWwBmSwSnGDJKF8pep/kPBAY57D1TnXUu8KJH8xkoN0svxheRcmTCOtVZ8
	ClaqGg3lAUNdgcvr3+A7P604dNmWAej7REKKlux4ORsgs8tkgvqalRwjAEN2K4st9k14oLGlFva
	7n5QIQYKgdKTzfmhFUvVcuwnK3wonufZq6YZp7YV6C5TpDx6I9Zz
X-Received: by 2002:a05:6a21:ed12:b0:3e2:4c65:5905 with SMTP id adf61e73a8af0-430dd91fd39mr2585657637.60.1797953391904;
        Tue, 22 Dec 2026 07:29:51 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:fef5:5818:5c20:cc5c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fbcfsm9000100a12.25.2026.12.22.07.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:29:51 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org,
	Allen Pais <allen.lkml@gmail.com>
Subject: [PATCH] quilt-mail: Update Allen Pais's email address
Date: Tue, 22 Dec 2026 07:29:41 -0800
Message-ID: <20261222152941.1645221-1-allen.lkml@gmail.com>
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

Replace hargar@microsoft.com with allen.lkml@gmail.com in the
stable review announcement CC list.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>

---
 scripts/quilt-mail | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/quilt-mail b/scripts/quilt-mail
--- a/scripts/quilt-mail
+++ b/scripts/quilt-mail
@@ -179,7 +179,7 @@
 	  "sudipm\.mukherjee@gmail\.com"
 	  "rwarsow@gmx\.de"
 	  "conor@kernel\.org"
-	  "hargar@microsoft\.com"
+	  "allen\.lkml@gmail\.com"
 	  "broonie@kernel\.org"
 	  "achill@achill\.org"
 	  "sr@sladewatkins\.com")
