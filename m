Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948762;
	b=U6PVj7X1YqrROC6t5hFbR3R/f3Wo5LsCnDswxQH9PJ/jqrDbbIys+d9WY5xgd4MvmxiK
	 PmrOwPPwcRhvxLIR9AzNGTGlXw6WeuxJPgCjXq8woBzw4PI1cr0TyoUkn/v5jo8Bc9jL/
	 UVOCJi/YGHkb7EbREbc0k2N2HfwesZEdyErgfIQ2BJ95rrx16OnDsWbTYVRnH/lDYCav6
	 xoVHbT4BcG7IRS+9u6vfRPeV3xXjTQ17inpVtzRG54bnPvWYfPms9QwsCd4++ZlCKC6DE
	 9y9jT2EO/oHSgULnfPXNo3CAjvInelR8QZKzoz83EShp/AeH+hdWS6osnU+wsyeP3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pXWlJXz5zPB/iO7vBKjnvgJ1n7I4krU7V9FrsTjF9lM=;
	b=EL6EQNVHeVuIL2Q+dNgJrzmdVisJcLkrZYXQsMt0Y3g3/urCk9K+xXQzwIm21eFoZTFH
	 MZi0AceGCfovRD0kfCDwSaH1Q04UKPoG9JEoStWQcgBaVjFLJisz8VvBvuh03V/ytAsck
	 AgycUrypgWYdpsLhTwLMilPnpRLpr5YENUMlKpxFOYxu0pYwfCVR83PH/GfaXm0GbVX1/
	 8sOjmtwsOygctRL+Igjkb8Jar/fWEY8FgqULNaE6EWX3f8TVcwU6LzuxeSRU4Dv1AJd/c
	 jbc1nsWc4Rlt02t1x6wSDbBcg/gnnxtQf5w9i8hRt24omi56OWx47Tze0zof8bCZM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFfVneNx;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D938606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D938606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFfVneNx
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so132601666b.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948760; x=1798553560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXWlJXz5zPB/iO7vBKjnvgJ1n7I4krU7V9FrsTjF9lM=;
        b=XFfVneNxZUPYuGBo/xuVic+QMo4E8epSCSY7+hwNT8FNYlUMJX7NVaNAPVITwq6cKa
         lafEaI5KYD6il66rsenovB9u8FLisQpq3Om0HyVwParVZow1pN7/tBDTEUUQhwjJXbSW
         576O/T4hNvMVDLQiGFLk7QOqP7fiDJDrSTCYYq3rsfzFMOW6pf0799LZ0+T+sKBoK+R/
         ZsuSCdv3Q6hVNryHFvJ2r+/srH7bdcntu1QfBn/ohb0K/mkZsdyx4CbJtMHCcpgLxLa+
         fJJyHL1VJauP5uP/TSsLIH/0HJw9jtOU9ch9AJwo8jziQe+fy9MgOoFVZT/OOsl4+5E0
         5bFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948760; x=1798553560;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pXWlJXz5zPB/iO7vBKjnvgJ1n7I4krU7V9FrsTjF9lM=;
        b=k8LzUbXtwGuds1OkEP+7gkEUWMz+/7krXAdLxHP1I06m3icL2Nq4TrdnXmSQ8h7nKf
         +YX+GyQzk6GtX1RX9gb8KykYXNCZ+2aBF6Dav4Py7bCgdp3K57NFZ5C4LrMTcsTUQ/ro
         /NEqwDGZuWxtvAKm1iodUj0jePl8VC+RBYsJEryepztEw09EwYHtFHu6RizkNxEfToHL
         KBYlI4qO9TUa+eOxmMOtJqwjAmOaemXOs3okjNi6seB4ZNfTQ2AH2m2NDb3EFu/zrVBv
         vrS0A26KhJUxU+tLbD59w9MGNGwKj9kmPSliG1n+nsnhuOuxW2BpcR8JblhtJrxDvz3G
         Q0+w==
X-Forwarded-Encrypted: i=1; AL+hErF2TXYtPK7ubehZfYabYs5JB81umRMJfxTAZ2gCiXf4Zy6ebIQkE3bwSLFwjf/H9YQp+J6xK5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu/H0HfMiKIJmwwUxADRWZML+N3MUl13NwsM2ihCJJGsUSgYzC
	IQSxX5xGbban5oS0gVI0FROjOpgmT4T+CSmwwE5lgyp5D7QXSxkIcpOo
X-Gm-Gg: AZFdTZcliRLXSS9lhpT0FeDSUR6S77LcYrmOABHoV5Zs1KUcy0nROqWaeeNhL9uZCoR
	vz3iD3h+0bOP6h72E4HOGYHUTPvxIu1Dz/WsgwjPjATPE+XV6DF8xebI96LOPeFgY5f2Gzj9Jqj
	7VeOFoqbUiJDhYNLQK6VZhfdBJiwFq/IJJxgScQntOk3KL4ekWgz3GSpCA+EKFFMv4XyMxakjvy
	bXlN9iOb4/M99Os11RwGs8Lf8ae/aI7aC0NX0P+Cbg3oz5dwLPRnNiSxLi3nrrDF3szPqUqPcdR
	TEWI5CG7oXaTeYo7D22ZXNnSJHVxduQYbgGlNt2aNjJzUQTm1R/SZhM6pLuq0BQlDbyNEAp7rYL
	g4Qi7psZccAvUSnRj8E1eDqiaAX4NoGqDmkoO72/cgdSnQoUcjGdoaI/voglVL2biNhzg8YGenp
	iA0GxxAfwnu/nR2l/bYc3As+YkKb6M33+2qWKKBcuyMQKYY9hyihEAHdL9VLh3lpylYa98mWtwg
	9DNR4HWCWPt0SOjZuvEoLlC0B9s4KnvmpvF5ymSRKyDwcP6FAGEGw7K5mjzOeRRzOTaXNff8HHH
	NqrvubgUFi+rMxzL1dbi1m8cWMiYoY0oht4E25jJU3HOvlj/nH/3y7GPTDdH+XU9fnnV5prDPAZ
	sKpRud7AeAMeT385CfUslnmUj+6XdaD6R0r1QAqdRdj8S8AnXgjLMHyiIdaWHx4eFhdnYkvqNGy
	lP5o2CmMkkadhZEJexeDjUHIQ4dn8kfRZiXdH23WJFll4yToRN1jPJqjDCHlyAy0hj1OchrEWml
	A==
X-Received: by 2002:a17:907:1ca2:b0:c56:561b:7f43 with SMTP id a640c23a62f3a-c59ea807d00mr161814666b.22.1797948759387;
        Tue, 22 Dec 2026 06:12:39 -0800 (PST)
Received: from x1carbon.lan ([2a02:a31a:20de:1400:b208:f138:ad29:cd27])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm251490766b.57.2026.12.22.06.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:12:38 -0800 (PST)
From: =?UTF-8?q?Dominik=20Brzezi=C5=84ski?= <kelloco2@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com,
	uma.shankar@intel.com,
	regressions@lists.linux.dev,
	=?UTF-8?q?Dominik=20Brzezi=C5=84ski?= <kelloco2@gmail.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/i915/cursor: Keep selective fetch area on legacy cursor update
Date: Tue, 22 Dec 2026 15:12:19 +0100
Message-ID: <20261222141219.80706-1-kelloco2@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The legacy cursor fastpath duplicates the plane state but never
recalculates psr2_sel_fetch_area. It relied on the area being copied from
the old state.

Since commit cbe565475988 ("drm/i915/psr: Clear selective fetch area when
duplicating plane state") the area is cleared on duplication, so every
fastpath cursor move turns selective fetch off for the cursor plane. With
PSR2 on Lunar Lake this shows up as a dotted vertical line flashing below
the cursor when it is moved quickly under Xorg.

Copy the area from the old plane state, as before.

Fixes: cbe565475988 ("drm/i915/psr: Clear selective fetch area when duplicating plane state")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9872
Cc: Jouni Högander <jouni.hogander@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Brzeziński <kelloco2@gmail.com>
---

Notes:
    Tested with the equivalent change on v7.3.6, ThinkPad X1 Carbon Gen 13
    (Lunar Lake, xe, PSR2 with selective fetch): the line is gone.
    
    v7.3.y and older need a small backport, which I can send.

 drivers/gpu/drm/i915/display/intel_cursor.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_cursor.c b/drivers/gpu/drm/i915/display/intel_cursor.c
index 2f33a05bc76e..e2dbbd57993c 100644
--- a/drivers/gpu/drm/i915/display/intel_cursor.c
+++ b/drivers/gpu/drm/i915/display/intel_cursor.c
@@ -969,6 +969,9 @@ intel_legacy_cursor_update(struct drm_plane *_plane,
 			goto out_free;
 		}
 
+		j->new_plane_state->psr2_sel_fetch_area =
+			j->old_plane_state->psr2_sel_fetch_area;
+
 		intel_cursor_fastpath_update_plane_state(j->new_plane_state,
 							 joined_pipe_state[0].new_plane_state,
 							 fb, pipe_crtc,

base-commit: a7b836958ac4e13950c8aa3bdac2c5780042c3b5
-- 
2.56.1

