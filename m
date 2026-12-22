Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961925;
	b=QIAP/60cdoEToxtn7Pn8j1Zn3x3gsyvZSgsRW+GvRRIaQMjOUrHHWjUD/m8ULLvOmHOq
	 +lyRytNAIkYb4aj9mDhm94gb/4hxR+siHmeIMGrNbogsfQ1jEjEw26wYOHvxQoLSahXaZ
	 vfkMmQgwzOuVmqOkYCvSuF/Mncgf/Jims5uE8un+uB+gMAbF9cEjLHATCiViD+iD7Kmgu
	 lQEASYxhdXlJzkiW+0iRStDDT1ZbBhlNuqgC14N4Gyj6F1oiF55Y9qdtEhgiFS1jHt2f2
	 gke9GYwgRop+gz+NWPeJf7T3+ZNCago+/gdl7xKKxy1VEQMy6F37//E9C7xrFUMG4ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
	b=5gQzqyvtxMbGG80qjxawfOvGBBivt+Ax2/t+RshLmidShd3Ush0lXv5MAHNorAkE5RJU
	 yFuLSOuiOLajNLgmSbqj54B1ej4aYieMmbGiUTEzVd+e9qbdqUpnFGEM1f4i9b1mKuGKx
	 j0wJH4JfkkMG/3K0BQR3SqYoXPEnv3fWWfIy9DYZBxodSMXN3f2cIiUaCyOFVZczQKUy/
	 GR28AbTQAh/PbJ+bZh5XpKpjDe9AWOg+LjLqxx52w7dROv+iAi4U0FWiDNRikUjsbcgbJ
	 IT1qY1752EIsaBHPdvjS/705yo/8fWLBnQNLtcAFl8AzI4UdmgRNPkU1ZIq6StH6bfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFyWxd6m;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55559606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55559606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFyWxd6m
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso571928eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961923; x=1798566723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
        b=KFyWxd6mdIADmZ6qnzATDYI/y+gwoRP83oQl5QF5b4Utd/BIeMxJN3L/e6UyYmULU9
         7KulMLmtCm4Jphd+yyGgvG8P9uALFaixUSi2fV6e3m4pvIxOwsZX0/Cn7N+rG4c27oqa
         A9aoAmqEpw/cshYWlMtwC5w05R+zDauVAxoLbidlNWsEgf+kMykZeFlwx5TKD0TxER7a
         p0lDKa4lG1wQWFL5Jr2OaSBy9O2w2s5wGhQeHzY5gw8RjCLFZezA2p4w4NW9AQZqg6V0
         KSMhD0WA/qDDd/xnlEDMEASyda64fuAb8VpoOU6ecUrKZhobOVhfkh4tbWjxWZ8S7XUt
         WkRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961923; x=1798566723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
        b=Yv1kBd7p4H065Qdt/O0NaHmpQhoQ8DeAJL46eBo1UgxoVLYzzBu+KQKjlbQhKtR//j
         5eATrnrZBeOKcH/KwgQMeLu4Fnyid7eWgKsFaiDr4gshTke5lELK2AMNTVLRYAXjT6pw
         rH+XQr1fwCYISC2Ya8GtBp3bfnDSndUy8HKJ0Bpu4Qilz7eBiKK2Pmyuv2v68KG0seb7
         iYQG4GsTR14GK+mogq9WYwxnp2qe9jjR1/2fzSGuYkKosGEcwbbHUor45r6CUciJLOkk
         FqpYR2OGvqeVFjqOryYoenBFLO6s2n8mn3Ys4VVf1bhYNZxa2FibwkExVkHYEusCQZp5
         ZO9g==
X-Forwarded-Encrypted: i=1; AL+hErHzd84Rgp6jbcQPJ/qVFTr0+M3i04iq532oWXGXirrQA+lB/Kxg2Q59zlypFiXOO99QTsHCfUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH9HVnctuQdl3AIE5iuNYGqZJ2ztfVDDgxsn+INN194oF3Vj8s
	GPjhk4/cqA+I++jFNnHG4VBi+hTrexUeTjEMtDQKjCcrIMabQMOqjME=
X-Gm-Gg: AZFdTZerNGdn1Lj8B3E9Ce2sLxN23IpM9yhRZY1/O81OE2Cx0tfu1lNW7uMqYYtA3jq
	hbFcK4SXqB8sHl1+QqQ/mT7xi1782d/cHak+Gm6EzLATnFYYLmH7TaiX17cJYEzhjPcOJdBULuY
	LgGbxiQxgoDvZ0eU7/0FXEf6VCQKONA+JLvzAjgBvQAUb9ye/fXlQ8zneXHacrc34CcOiZSz2ba
	717HVMVlUnnhBRd1BK0oc7xojrOI2b3vW1QX0hNeoG5BwBW0GjVGh54ZY/sNeFuxLOI22f7jDl0
	YnTR+cJeYErnyfjgjdxW1W+HnwRm3XJ8JMd45uiyRUaVr1gjn7+leU7JrCGVlQf2xDE4Nigjbe8
	orIvfNRWaWikyBGFY/WnQTMZPtwz9ZSZBH29ey0G2/Vjlfa5pNBo9zl085xFhU6GXJh8lZwd672
	c6rP94GMeyg/p90R0dLCGbzGTwgU+zPHnO5ArAM1HkvUPHJgXmbWtcznHiwRHASXryIyBEOu5Yk
	E5nIzDyB1pH0Jx0Rc3sY/zLaOJ0RPeWEqhL7VXwCwdxcZkoTx1ZsOf711NW2p3IWduFbBHFIecm
	RmUf/64m+Tk5diwfls1xtNtaZY4puKH6x7BzCJsuUQdpV2bZ4pdKMquC0JfgIo0=
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr3773176eec.10.1797961923410;
        Tue, 22 Dec 2026 09:52:03 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:52:03 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Hung <alex.hung@amd.com>,
	Takashi Iwai <tiwai@suse.de>,
	Fangzhi Zuo <Jerry.Zuo@amd.com>,
	Simon Ser <contact@emersion.fr>,
	Daniel Stone <daniels@collabora.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] drm/amd/display: Clean up the plane when color pipeline init fails
Date: Tue, 22 Dec 2026 23:19:25 +0530
Message-ID: <20261222175049.1212607-3-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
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

When dm_plane_init_colorops() fails, amdgpu_dm_plane_init() returns
without undoing drm_universal_plane_init(). initialize_plane() then frees
the plane while it is still on the device's plane list. The failed probe
later walks that list: drm_atomic_helper_shutdown() locks the freed
plane, and drm_mode_config_cleanup() calls its destroy hook. The latter
is what KUnit hits:

  BUG: KASAN: slab-use-after-free in drm_mode_config_cleanup+0x9db/0xb40

Call drm_plane_cleanup() on that path.

This needs an allocation failure while the driver loads. It was
reproduced in KUnit with failslab and KASAN. Not tested on AMD hardware.

Fixes: 71bcae3e7a8c ("drm/amd/display: Add bypass COLOR PIPELINE")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c73cfe01-2981-40a4-9f20-42eb58a1bc98
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
index db07b6d9110c7..4486d4234ce91 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
@@ -2324,8 +2324,10 @@ int amdgpu_dm_plane_init(struct amdgpu_display_manager *dm,
 	dm_atomic_plane_attach_color_mgmt_properties(dm, plane);
 #else
 	res = dm_plane_init_colorops(plane);
-	if (res)
+	if (res) {
+		drm_plane_cleanup(plane);
 		return res;
+	}
 #endif
 
 	/* Create (reset) the plane state */
-- 
2.43.0

