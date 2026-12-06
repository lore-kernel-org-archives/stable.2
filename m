Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544234;
	b=CYFYjvU8dGnruzxDZuZv/wzQBP8yHSNEDu4lu05W3ww3ZvjFEGoIIyFB5Mvz36doLcfN
	 49EyZlDf9hv+meN8a4hd6Kq5xP3qYrYo7699Ex2Anm+s+PcJU7Bn7pRpYnHWnEg7Afa5V
	 4/Ij/e3NMWSJBSTqXp/SPib1HUMYt5y3JrPQCcSSuUCr/aUqqDQ3wH6IADp+u+kIqWU2h
	 pcLHkRBCzs8rhmAhpF2+5fil9Jhmx11wZXlDg1DLFzYcBrBGB9jQoju1K60NKqpDR6zvM
	 Qo/X/Gx1fvDNbEvrTawk64lAgixEcR6i9FSm0Ugw33pNT7EY/uy9t7qGtr49fWWiweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544234;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5ky1EXY8GTR+61MVgDwq6UGMcMqEU+mOEwOrSn1IkyA=;
	b=GUISsPw6qdNCc1FGWLPJ5V2ToEfEpY+E+qt8n9vVJZi5/j3lTnXcm9HEIM1Alew7BBK+
	 GAyIE4otUrVuQ7/d6xIxtzKIF8i/Ar8DCk4axRy75JsecB+aI2mIOr35KcFiGMKEH+hcH
	 p5Iq0fQOhEJDfzdmvX9MX+gYyx5WB67xvf8kE1nbonXxvPQlMvuD78FSkbhEte83bGxpk
	 YWlZ/+wLow1i/I39EFxvrfYksJN5GSB3uOkJhrgqhRK4lFG0qUn/1Qfo2fOvKLk2WaI7Q
	 M8eTWFGriz5/iqvtUDQY8c1EtdUjVu1pa4Ruz6thF7u/COGptKHMQWDRbNUHykNjsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JQr4CSL4;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6E1606A31F;
	Sun,  6 Dec 2026 08:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A6E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JQr4CSL4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5k
	y1EXY8GTR+61MVgDwq6UGMcMqEU+mOEwOrSn1IkyA=; b=JQr4CSL4owuuGFU4B3
	PfmL/geK6s29vCIPfB/sNaTfr5dnyav9FAKprXpGBesRMaCYwEvlx62Gd+1TsxX8
	VtwCC+zV+BKnCF3IGMZsD8QzNqHIps95JCrnmMq56NSYIQmpP1LIHRr7lyVrbTqK
	6+u7VYAuaegx87xVULvHYHvZc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3d4zHFhVr6oHGMw--.27282S2;
	Sun, 06 Dec 2026 16:03:20 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/amd/display: use kvfree() to free kvcalloc() DTN log buffer
Date: Sun,  6 Dec 2026 16:03:18 +0800
Message-ID: <20261206080318.94419-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wD3d4zHFhVr6oHGMw--.27282S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFW3JFW5Cr4UurWftw17GFg_yoW8Cw4xpw
	s5Jr15XryUZFnFqa47C3WruFyUGa93XFWjkrWUCw1avw15Arn8J3s8C3y0gr9rWFZrCa13
	XFZrJay29Fyq9w7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j6CJPUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QjXKGsVFsi6fAAA38

dm_dtn_log_append_v() allocates log_ctx->buf with kvcalloc(), which may
fall back to vmalloc() for large DTN logs.  Both dm_dtn_log_append_v()
on reallocation and dtn_log_read() on completion free it with kfree()
instead of kvfree(), which corrupts allocator metadata if the buffer is
vmalloc-backed.

Use kvfree() in both places, matching amdgpu_dm_helpers_test.c.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 46659a83e466 ("drm/amd/display: Support reading hw state from debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 2 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 36f32ed4b..9c3346bd5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -4279,7 +4279,7 @@ static ssize_t dtn_log_read(
 		}
 	}
 
-	kfree(log_ctx.buf);
+	kvfree(log_ctx.buf);
 
 	return result;
 }
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 52c084f3b..5881cc0a6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -587,7 +587,7 @@ void dm_dtn_log_append_v(struct dc_context *ctx,
 
 		if (buf) {
 			memcpy(buf, log_ctx->buf, log_ctx->pos);
-			kfree(log_ctx->buf);
+			kvfree(log_ctx->buf);
 
 			log_ctx->buf = buf;
 			log_ctx->size = total;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

