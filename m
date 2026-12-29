Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573405;
	b=TZvdF3q1+D3J8qbxwsfSrzo7plxlaeyDkpx/nX45f4HegSDRO1CYibMaU+uo3/NhNMAl
	 T2LaisMndAlCXC/mZKjFee0TytfDiKPy+Mtr+adlGVUkyxinZRcZf4qbzp1KA/UDgAGYN
	 uEGtfzOeyLDDwM9q2oJ2HZgkXO84pjRbD3UBeFN174+9847R1TEuniTVSmOP8UNN+EmUf
	 VvEhOGrwtOIeZIblGxbHPu+fcmLfjyqRo+rpqQjosFOlhAaBTWipVtqrP7/IgtPSgQjP+
	 cpHVOJhed+tWeX+kYxQv0oD56lBU3azY4bM4hN4tVUDqtE57V+9IIIWC552cuHsu6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
	b=W7P3QL4gjhdY4O8xgijkEyvEHmyUR/Qdq/Nc43TkwQoQ9lhb1ir+zN/5TESSeYSEz8tt
	 fMsX20On8qePI+GNPWdxWvNjL1jPTAUpskrrrPITLfFTEcmwWZzZhoRtkB33y2GmynE/u
	 pkbnQxqCUQgEy9dl7DkbC31DNlrJ8T14WayzW6D4SMngY5V6AUJcRUYsqe2JgX01YwOFd
	 E3Pgp6mcmSyvvpMoXmYUt2OKzhq3oL2nTTHIx/Mfxqm7baIIKFjO5RSaCvsWY2jhfLI+K
	 ehanyZTgTL93NE2QI2dTcWo9uwHRyMkMMWwCqo93bxPSdXTtZuklAoOKFPw4zpTnilQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3G0GmU3;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC52E606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC52E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3G0GmU3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so1208409eec.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573404; x=1799178204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
        b=S3G0GmU3f7tA3R6C5xkW4f9ebb4ERQjX8xO3a5fvdkM4YCowDDPoYUYFvjFKmZLjnh
         fVuE+YMtBxog1nUuDCaDwvrdyX2/HIHBqfBXvB0LWKk3bQ7XwquNJPA4juRyhxML6MKu
         fyJtRj38ok9CGr53Nqcro734pbcDLjG9krX1+0GuTBs932NjIWsjvQxo76QlHkPxs1JU
         1sTiTnB6FcbnWQoNJK9+r8KePIMQCA5F6sYMbrSKbnzN84w7wxvZueEKUYqMZ2EOWIfM
         adDLxUL4w+Ju/ujYEIJz6pwcvLy2D11nzwVwcFleLhaph2WbtyKfeHmwsG4MT5MP6gzb
         pKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573404; x=1799178204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
        b=DMMW4YYOMZnbC47hQU1p1crR3xRWGiCK7ANTcEpd5fjwyaY8su7yc701luO0x7BRgn
         xz/qQN5n9xVmqmr2poePf+JUf+ajyyQY5MaY4Kasdfa0NNjjJT11OYex/3gFleV9S87B
         8GaWjzLhPd/A6c/2W/k9F2W+1KS+lID7ACgxMOpeDDMIcY+3Q03gj2SNBZvOaRErPSpv
         9FWwqwp4EGjQBol9TEJA9YuzHbJZ8IOakctr+BRylSz4LdW4Mgw0flqAitThB7ER6IPy
         kYwN/G9/gS+AZPB1+b3GZy7TmgqEhHDhSTO+l7UML3/BriMmkQ2ZmFU+KUCLlQhVWX0z
         oD5g==
X-Forwarded-Encrypted: i=1; AL+hErHPWh2In8l07aECqUyXlty9VGyuyiXbxNMap4yCe/3/y+Rc8GJMWuIn2cPOBEo4epmuXrq0tlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnGgST509bVtPv7gSgCQl6DBCb+qPUQtkB2ETg9ywy2IQYbPJg
	gd/E0scDYNeqo6SPKUjvh8Nse2yjrakvJs7svRZV/FHHTxo86e9aIPle
X-Gm-Gg: AZFdTZdm0B/CbghP8EYpPfwy4DgOVxHqBCPANO0lKCdKOwfYUh9WZEO2BuKbeJFeyWB
	9u+dFfnDzlQZ39XNOgvGU7r5n1ZCYJJCRiJkhY8FEtMLlFpXXBwfkxpWElnHaojYfv4w7XyLOUK
	EsnjjCIeiWc/O3w9EOHkmup8PUNzVFQIFxVnQBxg6p0EmmR5ZgAArYpRt9UUZ9/NFDoiybNoesY
	tF8WftZte2Bgcqa5eIUH0syB26uV0TaVixyH3aqEW6S3ysbBd67cNLE8ajnh6zx2dZG1df+nZLn
	eTVSypSxek0MTfKQ/UPcW3xkmcfiSAIuOkp68hCRrZKCiX5+uYsZ5ms2GorZDYP+j+csN8sHQJW
	aBSOb73QH3moyYGYx3qkovf7zkZ/GgiyIzmKw4OIHbwjLAMyWVF116JEVcUA7PPN2OIrJgjFhI8
	cljjJCdxrOpkIBzl+3jXte2I9f1qyyKcN4FRrJfbdv9EEX7rN5G+jla7PIoqtWuDshLDzYQmwBB
	0if0pf3OW6KgdoeVhbDdUV019FJ3jM7KT16wl/KUrpH3KLsSMuKNCDJzD8EX/sG5uYUK6q3Gn3j
	mEn9+zbIPqRUDaQ5Cx5iV8s84gEGBfwPpRVwi+7f+OuuIIOmlb7C+SZ7ooFbwtRG5eHpojlemz7
	3b6fuQQ5+Cv4E
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id 5a478bee46e88-38b182e03c7mr32934476eec.19.1798573403751;
        Tue, 29 Dec 2026 11:43:23 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:23 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 3/4] drm/atomic-helper: release the suspended state on shutdown
Date: Wed, 30 Dec 2026 01:12:58 +0530
Message-ID: <20261229194259.3341229-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A driver whose device
fails to resume does not get that far, so unbinding it leaves the
reference in place and the drm_device is never released. virtio-gpu does
this when it cannot set up its virtqueues again.

Drop the state in drm_atomic_helper_shutdown(), which drivers call when
they are unbound.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_atomic_helper.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d50..e0bffd56e79 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3694,6 +3694,15 @@ void drm_atomic_helper_shutdown(struct drm_device *dev)
 			ret);
 
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, ret);
+
+	/*
+	 * A device which is removed without having been resumed still has the
+	 * state saved by suspend, which holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 EXPORT_SYMBOL(drm_atomic_helper_shutdown);
 
-- 
2.56.1

