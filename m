Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552490;
	b=TRxjrs2nsRuo/Zq/YHU28+AI0uL8eAO9cEdpWdVgK3GnOV7yiBfCNUMf19r8VZrXG/7P
	 Y8l0BqSJHZEx1BiNKH7ohk3uv88PcDDl6bS7hcNdrkBYmz3ywkZnVp5JtFNTD5Fzwx18E
	 1xB2VHzGMm5BwOuNUQel9kTwpt9gl9JA9mMQwozK1dyN+NAgniabgiQ61c/T/lO/gSAi/
	 XYg0p7OYd6Cj8BmvJPI095q1xiKBDmgHXCz/g3uaoiR766dm9hR+hqygEViv7XK9P+RAH
	 D4rSolDUIlIfUFjxNZitUjqLCxWuU3JfI1uFLx7OeaXCczFhwlQpobHO1C5yBWt91Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AfTva0BWATQ9LBe7yJyAZHPohKTsqjsMdNJcs8E5x90=;
	b=mHPKuvzeOVCmJwjEfWmqzSaWNQuxzpHrhx276vX7RZz9iHzuqAFjQe7WXdd8kr52YrfP
	 jI6QqFkcTV1IGbfV5ziMtB8QKDZp93i6X5zNhYQ5Mb9hScQV1l2rpbBG5tiekqiitEnGg
	 6GVqyb44OE4G+uo6Dhovp4zmtf5v0ZK4/+0zozNeYNPRI7Oy+sVU4CWrl8jNsw+NceY5a
	 gsvL+S6KINhS1kKkFYr/kg1cvBuONPbOaGZWXCd5a2F7RKctY476iTNsxL7yPexbvrhO1
	 vdCy+L6UOQhLaa/JAsRdEn7tb0zwx8WmTjqWBWpaNhaL+x1MsTJWdj4RkrBG7QdsFjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VOrp3NJX;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2446B606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 10:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2446B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VOrp3NJX
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso3500459eec.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 02:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552489; x=1797157289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AfTva0BWATQ9LBe7yJyAZHPohKTsqjsMdNJcs8E5x90=;
        b=VOrp3NJXU9r8eopFTX0kv3ntHPZYbjOsEP+/vyQWvUxvWYAvFe707QM3ySrtxbFh2m
         rTBO/3Ov4kqHbuSD/JUWvdOA/ZdTY0LFCXj6HqR5EATbi9IoeU1vm1XTy/NGaDWuhhWR
         FkTbidIw7zqlHRZjOwEqkT06ez2BJa3NRiHrHx5ynYfrJ3vFkq91Ktq+r+TOhDuIBAxg
         xV+HMjsDI10o9w6H77fEffv2OFsHZQ9PAO4o7eMCCc6b8Of85eftlJev62nxXvsE9iXP
         2tg/kf3DgjynaEbcWPa9KCzlYet6DGa6VaFNlS2CGLSUpLTswA/a3Y51JSEpd7pBvp1z
         TIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552489; x=1797157289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AfTva0BWATQ9LBe7yJyAZHPohKTsqjsMdNJcs8E5x90=;
        b=L8UQT4ia6JIgSadfq9C89tfo75t6gFyQ9/+WBjq/TWYmy5vUdy9CAcClgdd/+TuPvJ
         VwGQUExazrvtDwTzB98ohqrA3RHU1pnz3/ZAcJ+5iMRCgw99NWC0sE1iwmXhzoS5OnXB
         IWo8vxPOX3RLNK9+uiWUl5bJpxyB7oNGp+n4+Aur+KeszVcsHe5fMJ+kgcwqtfnxFL2Y
         luK4JyrvwLgcvjw9CsMzPwR3pYsdz5MEhGb+xuaXzVmV91yPR5bGzR2wbma+ax98EGNU
         Yw7OgZb0N4bu2CcEuQUzeO76rNVzhYaPA0QrBbKSAzVaH6YogmU2wXbTLKU2TIVDmpnf
         9euw==
X-Forwarded-Encrypted: i=1; AL+hErGSY8nLdUFsNnDqBdNeKP0pI/V1cZO4FbxUQamz0C25YgoFtU8gs/47Wqov4fVg/UQuZiMDNrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFiWzFNy5yDDbxvIqCFUhuT7fu4cQ/Uu2+b4aoVa1gpIp894sd
	HeA8pkcrKWeCiZI3Xu1Cu3yV4g/OaYiKG6Ikw+qOCksmbK6rzdT1ojo=
X-Gm-Gg: AZFdTZdgIk7+NA/+u41KOU3oVGqsYw1CTrVj2xw0zKP7O/Lbcrb0JQkWpZJyao5r8zm
	380ud7RWuIGkBtvReixTU5octc2W3TAndypjkPqS4gYqguUEu5LiY9PswiJ67OrTgakg8DbrK1K
	MH/WlnPkHenGdeKcQh8K4x8E55/W7EoXlvyccCp7tJI426p9SC/HNQca02DPb1Q4bTL7Ad1wpfV
	Ke5CXDmBJTGdW1np2OWKordc8xYD+fD+9DmggA02fxx0z8Jz2AX2v0f+LI2wJF9mUbN8sdZuQMV
	eBF2Tfrde0ylw2eF0geueaRGePuduaH1bVG/x6MoZxnctzw/gLQ2kpUoGksdu6sftqoVnAFY2nK
	3o7j9k1BZpGSFB5tBUV351sW6AkYMEvNrBTgHF7UtBdA+5GXYnu+NbV8qW7UZ+BTsAPIWbWV0fz
	TwrgXflJkzsqUNZ2VlDH3nKxwLf7Okt7uVbmpSu3EIiFjzDQIe0U3aDaO+iBSKhXEO9mo0YSvHS
	fd0SwIzaJioMOLAhw7Oe+jNF/4N02qsSq8D2Rxrsu5gCvYgUQSlTFpVGUUXLyTZAbswBWXbh+kI
	vh24xZbUSrqgWukFt9Or03UQ5iZL/z9JlmDxMF45BIBBTafm/g==
X-Received: by 2002:a05:7301:7d0e:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-3875211c05fmr6790703eec.18.1796552489264;
        Sun, 06 Dec 2026 02:21:29 -0800 (PST)
Received: from DESKTOP-6A237H8.localdomain ([106.219.180.164])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm32452355eec.14.2026.12.06.02.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:21:28 -0800 (PST)
From: Harsh Parmar <kaii02ctf@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: christian.koenig@amd.com,
	alexander.deucher@amd.com,
	gregkh@linuxfoundation.org,
	security@kernel.org,
	Harsh Parmar <kaii02ctf@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: use disable_delayed_work_sync() for hang_detect_work teardown
Date: Sun,  6 Dec 2026 15:51:21 +0530
Message-ID: <20261206102121.403566-1-kaii02ctf@gmail.com>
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

amdgpu_userq_destroy() cancels hang_detect_work before detaching the
queue's doorbell from the IRQ-visible xarray.  A fence completion IRQ
firing in this window can find the queue via xa_load() and call
amdgpu_userq_start_hang_detect_work(), which re-queues the work via
queue_delayed_work().

The race window spans mutex_lock() (contention-dependent) and
amdgpu_userq_wait_for_last_fence() (blocks on DMA fence, potentially
seconds).  After kfree() the re-queued work fires and dereferences freed
memory.

Replace cancel_delayed_work_sync() with disable_delayed_work_sync()
which atomically prevents any future queueing, closing the window
without reordering teardown.

Fixes: 38f4fe785b5d ("drm/amdgpu: cancel hang_detect_work before taking userq_mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Harsh Parmar <kaii02ctf@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -556,9 +556,10 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr, struct amdgpu_usermode_qu

 	cancel_delayed_work_sync(&uq_mgr->resume_work);
-	/* Cancel before taking userq_mutex: cancel_delayed_work_sync() waits
-	 * for any running instance, which itself takes userq_mutex.
+	/* Disable before taking userq_mutex: disable_delayed_work_sync() waits
+	 * for any running instance, which itself takes userq_mutex, and
+	 * atomically prevents the IRQ handler from re-queueing the work.
 	 */
-	cancel_delayed_work_sync(&queue->hang_detect_work);
+	disable_delayed_work_sync(&queue->hang_detect_work);

 	mutex_lock(&uq_mgr->userq_mutex);
 	amdgpu_userq_wait_for_last_fence(queue);
--
2.47.0
