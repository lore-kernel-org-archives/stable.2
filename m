Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577493;
	b=vovBmlFuA1kRnZanUI1nDi58u0wBLAABmOs9Us7/rIDsyyMLZ2aHhYl7U+kBYEhpwiQp
	 A1QmGTnopCDbLWI3OSt4Jf8rIMCsBznfuM31QvP9FPjzIMaKd2q/cH3989OJqSvqcv45b
	 6t6WT1xoljlflzCABp4k0gEVVUL+KGYb6gXaMlBL+V6w6UT7yVCpMZamdg8S9m7XogIUp
	 UDY3WLUEHnRDW0njY9VwCrrDFgk+q5pxGpDFBgoeWjj7YtebFYA9U0NZ76uuDozY3ub9K
	 OsnOA0lMubB4tVxfDD0rF/uCddAgBfBhBIb89630vU+qzpprwtkWrCbV6CaYruppwXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
	b=ztzDRQ9oVkcumDfZsTmcYKj56OOTqKr7EOv5EfR1isT8+afGfNGW2S9+ipd7TLol4Bra
	 yj8DIe/AaHnnLAqUlfQscYiwnnCQHSPHUxL/CsAsDmEr5W2OcqHbGbHjiz1RLg3KeeQs0
	 RNDJA1U1lMjGHYOB6WtUqO9Yvrxa++jBMt4Rx25vgsy+2PBlZEktUUfYJUUSANJAowFrx
	 QATB755m/ADSCPIzBcdN4Mwld9CMqJyPpLeN8tdfTYzM2YvAeQG4xEXCgjsU53NTOGc3S
	 FYfUzso55XiPbakRNxCFaT7wams8mKfuPyit0RNsFDF6Kbv+zwtEwpJacqKAc3n+SAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFzR5SJN;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85069606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 20:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85069606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFzR5SJN
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so8677666eec.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577493; x=1799182293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
        b=pFzR5SJNhNQLi5DvXfHCrG+e+R+e7bfAep1O/8BUMqm5H8/V8acCUBn4ZxpW6uLVyY
         kmBQ9wDa3Hv6pbIUeTaMB59f87LXkhrw8ccaJ/+3BufppcznFy9jXX/usQ0UmW9K3K34
         mbX3u5RfHvIzz5SFDCYUvc1/G3/vMYMXJ2Unt6vqIoy1yQip3RHx0hZJVnYqteTfrZn6
         VhAJe4PQX8EgsAZ1hAFpSUwiFKC59YKlNEHbVXPowpMKhfw3hKSKzsUnAVOvct2j/j12
         QPFRTwVLIQ1nqU83ha4TH8PRVw14SUMH3i1fAWgBeDXYnsK4xfbnVXr+Ou/UuAmlciSg
         Oc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577493; x=1799182293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
        b=Uj2OzWPhsGNEYNQ1kf5HJ9TCgK05wpDOFdNCd5r/NkgKBJQwepnpKWnuJDegD3y6qO
         rCULfjGi9V4cD2t3gsChCPXdq+g3BQPgv1FBbqoOijihoe8JZiEw9HaIFaBgffHqK70l
         WAh19yvAUDUorHVmv2srwA5vQVIRSwLYW83Q4xr6WK+uBkgTt2tsCfxPTFgl8vkSx3VL
         RSLUl/RgwTMwQSx7/DCCBctayN9uURaU5NCt2mnMO5NN1L7mhJmKUvOyxTpky7+6kUuv
         KBGlwMXn2jF1BOEK21ZEyCdcM+nVJt5oBdhd/7ZFbfhv0o7lcIOHe58zZaouMdqtZIwZ
         nn8Q==
X-Forwarded-Encrypted: i=1; AL+hErF39O5UUQTnuZOdr2PYGaWY3oOsaDmYaT+ovrkU8pg3n5XLfIfKcVWfXjAn/CUraUMU3puEKPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uElWmst3z/cnQHU8t6D1yvvuge73q086so13b0/aMMrL45ADWDR
	MuoZPl4Jv7Xx9NRowIkW3W7pCwX5tiLu7JLRdxiwc2BY0yTKieL+hUzD
X-Gm-Gg: AZFdTZfmGfpK3+ToInYR5cCW/q+DzLMl5u8Zm3DBg4skwQR/dJZy7N8O2fpHXWgyCiY
	chXomHeyN2VHe/Ho7GN79eVIbARmTRZjuBRV+Z/GW4Avm8OkiSHtxO6GhTv5IWUG+8Gnfroes+b
	G0oaay/oQ2/XXf/NZzu2eFM09gFd/Tn0gyRHrYhCBjnHlb4wG7Ixo//bbF9gi1dXwgY0PiY3Nv6
	PpQfDZdFbSH2oJmeVeQFKQiUBiNdXZzZD83/fBXnMfqz6lYdvJkg2LTs62aoCsm4kHJS6ku5bm4
	h6i1pRXtdEeJNrvc/c/JZ+Nwg1/v1gyVnb/X5ee942XZpf3sBOvDlZ4BGrbRDS9RRYDOyoBGXH6
	D6xGWpi8t7wzmyqeMZefqoNuK4PHnV39eyBGZtY1XnWNgiMC0LTapDB5e1BBL5Ni/E9cVgNAyaN
	yiabGeKM6bj2bxlPixrblPnrSh4JzHxuibzxmQFXr84y3FyNdsk9RU2vYt14+UQV+xqURCepyqu
	I9P/7VLRra5TWxXN2RuQUi525ydqNA7hOyB7DsKgsuOemMeLPwN47Sg1+LMPQhIwid7X9d8IuOP
	OZvSR0Lp428IVSq4C6M03eve9OmEzGQQDLYjLyyAOLSKqXnN9+z6pR7WAr5RZjFsg6lyw+nUEK4
	t8CL/HyXi7R20
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr28570734eec.12.1798577492501;
        Tue, 29 Dec 2026 12:51:32 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:51:32 -0800 (PST)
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
Subject: [PATCH v7 3/4] drm: release the suspended state when the device is unregistered
Date: Wed, 30 Dec 2026 02:21:05 +0530
Message-ID: <20261229205106.3376485-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229205106.3376485-1-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so the
reference stays and the drm_device is never released. virtio-gpu does this
when it cannot set up its virtqueues again.

Drop the state in drm_modeset_unregister_all(). Both drm_dev_unregister()
and drm_dev_unplug() get there, so this also covers drivers which do not
call drm_atomic_helper_shutdown() when they are removed.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..c7680061ffd 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -76,6 +76,15 @@ void drm_modeset_unregister_all(struct drm_device *dev)
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 
 /**
-- 
2.56.1

