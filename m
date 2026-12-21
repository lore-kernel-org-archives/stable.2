Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885660;
	b=ovU6oDB+u9RdhRkgOp4w3AdcJZPxeMZxRykTMG7m/oKM+YI7ASVuMWiIsT9qC57mllVa
	 LDy6vBQHbtPbPJJqsiBlqvKkpL+S3iCqB6ZbSm+paDP78fCLQzx8nDe5SBnxXk5dhSuN0
	 MvO9gHadOnjeqaG7aPIKP4q+cb3Vd8kQ8TgftFtKisoGxW42j9Xxl99zWnfei8Tj/A/Kr
	 0Li2Dnw1v4KETqvtfHlc9qYOVDEyfMdYSHCVYHX0qaGjbYVTmb597k8YNRtdM+E7eYaNc
	 QiQA44zd+UDrCGs8ELrBPFuugINhDo59R8+t2gyFZz48ub+p2ag3VZsrDMWgEkECGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
	b=eRgBodSUOo11S2WEnM6tfbZEZ2cAQh1pNc3YcIdjbS1FU/fPdXrvw7roZX9/AP6M00sL
	 Ba88As3/hhVh9jlHF7zR1xkkZ5gbvrCeT6zqp1OsVxqDxOURwgvqV/T6BwoojiLsjfD8N
	 GBacM/zilt13VqsToGmqpI+HnmCAHGPqWopNK8k6bRge9X4g/m/VjkpUydM6wA4HfThEM
	 aMLJe8yUTkKEBLBUWnhN7ku4opjOZqAjb09i/UJxWprVKy2bV3YnpoLGuvT0CSw2zZ6Iw
	 HnhYfJJkmPENhIAy8vOUQATmFE8tBwWQWPzbSGPNzClhx5dc90Tb8Dm5YBF4Ep3F7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rPEFQu/h";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D86C606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D86C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPEFQu/h
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff4679153so28991f8f.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 12:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797885658; x=1798490458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
        b=rPEFQu/hZnu615iJjKYDCF//bnLxMKB7Lf3kRSGKn841rvll0Fjpd6rRoqJ8UtYhaU
         x1bTkUNFxg4vvTIPHBLKObFAmYDYOfb4jg+uLQEyHVKXyJ57Vl/1ptXtW6GWWw6fs0E/
         ELrms3iws2jgOQctfJzd/DcolcY320ja5JJSflmHjLx/XaAiyv4EwQ8NCJ+kWJ1t7fwy
         PqyQ0q8vmXpfvK1fMvcUHwXXNUoftrB6h9MnXmUO1bleK49VBEfZpZJbt3ibeDXEPgPq
         ekKzGLIXUXNtnUQrkvYPDbPRXrEb+hJEuNnMWbhR74krVTD4OqRk0E+K4SWf4tDYesZF
         qHag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885658; x=1798490458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
        b=WDnR02znr15N4Tp4SKJd2VdyBdfdbvaWuQCTBMqxgD/fX8y+NsceDALHD/qBNqqmx0
         hitqnJKB/YKvFUDwle/wrGt99XiIGjvtnlmuiXWBrj4pPLwEH8iSLfxYWigq//7HXDJe
         brqsA4PKQbR8jgthH/+NBVMLke8XlU9e3u5SLfWjB+ySfmrkkpRpomppD3lxL3fYObXy
         vIw1f4f6PAgJrSD44fNgTME97TKHhZq2RQ/ZPp3rqZW7qyCRIzCPpYQ9h9vPVm8LflRp
         isMK2TL6CIxt+6vx1apZ9mheHNcUv+PVwwq/zWh9WFoBtHRDKMYVL+9Dz+TV2BSkCwlk
         GQiQ==
X-Forwarded-Encrypted: i=1; AL+hErH9aT67LpobiTtu4pG6d+lextk0c9gfhWBA6RTKUiEwqk95k4LjZym4zWjSrn7GoDSLYwGGGtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcmfjgTvvU5GkqaQFfPEQBUg/3fCmAbeORkJ5MqCZoVZyAnBRK
	dyjvDprB12hTExTiv/teXnHWVnAzSkX6WM0dLELl7R8drPW5jNa5NQL2
X-Gm-Gg: AZFdTZcwxzoWFLkpIuEn9/CxiYKs+emJpGZnuYEEEAMkeJiIChXVUIBqVgDqgLewsO4
	nog44v8aKctacpL5NCsa9VGyrIrDdCjK+3T5UI1hmZvafwYfXRxaPMwJbf2zLuobRNDRYS7oc0U
	+GNFPevi7WxfuLlzJxfkyMlUbc8JVDw7+LBsQ4tZJsVTWlhZE27/iXUcjiBfUO9qqgDCSEnj2PU
	y874z6fA3Y5we+s46dFsBF3SZhK0DYRUs0CX1Cma8cZzDe5hjQU6H4uipUp2HciwsluFSQ3UfMw
	3XvO58wHW6Mvo0SRpqH+kMSVeeYhYuX3V+fSy1HY/GyFjPapX5D0fLk2nrV+m9wGBCqxrMsjOCP
	InB2oPW0RtUsoJ3zIFVh7GOiEVs5ezBBsWpM/Y6yhOfabVZ2kiExsLKzOh6EXQ6VG725c4pi0Kc
	LoPnSOMsbRwWGi+s9QXN1cEaYYXaqnO2eeQCTmYwN0q5bk2oEy0TFY8zj8ywIqR3QJV/gJaDJej
	py9pgk++DdWMneM5rGru3UUrgIcxg/kSIXwfZX8zn7vQQjmnVd9DVUbiW7g1sXgyUyJEj88FhZU
	4C94Thv0q2PbmMT1G6k3fyXVo0aVj1xG4C7JjNlkhsawQ4Rj9JGJL5BYUmdCUySHdxRaHFbivaz
	+B4KkyJhuYUwN6+A4l6suc15aH55uJ3JamREa7A==
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr119522445e9.26.1797885658048;
        Mon, 21 Dec 2026 12:40:58 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm184512185e9.0.2026.12.21.12.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:40:56 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 21:40:39 +0100
Message-ID: <20261221204041.2476024-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221204041.2476024-1-megia.oscar@gmail.com>
References: <20261221204041.2476024-1-megia.oscar@gmail.com>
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

After further investigation, I have discovered the root cause of the
stall, which manifests as the following error:

    [TTM] Buffer eviction failed

I observed that upon exiting qxl_garbage_collect()
—just before the error occurs— the state is as follows:

[   45.461983] qxl_garbage_collect gc end prod=3685 cons=3685
               notify_on_prod=3686
[   45.483887] qxl_garbage_collect gc end prod=3688 cons=3688
               notify_on_prod=3689
[   45.519273] qxl_garbage_collect gc end prod=3692 cons=3691
               notify_on_prod=3692
[   61.996800] [TTM] Buffer eviction failed

This indicates that the host has pushed new data after notify_on_prod
was assigned. However, this new data will not trigger
a notification, thereby breaking the notification chain.

If this occurs, the process must be repeated.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_cmd.c | 64 ++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
index 0be2c4334b74..75d04d204257 100644
--- a/drivers/gpu/drm/qxl/qxl_cmd.c
+++ b/drivers/gpu/drm/qxl/qxl_cmd.c
@@ -217,35 +217,45 @@ int qxl_garbage_collect(struct qxl_device *qdev)
 	int i = 0;
 	union qxl_release_info *info;
 
-	while (qxl_ring_pop(qdev->release_ring, &id)) {
-		DRM_DEBUG_DRIVER("popped %lld\n", id);
-		while (id) {
-			release = qxl_release_from_id_locked(qdev, id);
-			if (release == NULL)
-				break;
-
-			info = qxl_release_map(qdev, release);
-			next_id = info->next;
-			qxl_release_unmap(qdev, release, info);
-
-			DRM_DEBUG_DRIVER("popped %lld, next %lld\n", id,
-					 next_id);
-
-			switch (release->type) {
-			case QXL_RELEASE_DRAWABLE:
-			case QXL_RELEASE_SURFACE_CMD:
-			case QXL_RELEASE_CURSOR_CMD:
-				break;
-			default:
-				DRM_ERROR("unexpected release type\n");
-				break;
+	do {
+		while (qxl_ring_pop(qdev->release_ring, &id)) {
+			DRM_DEBUG_DRIVER("popped %lld\n", id);
+			while (id) {
+				release = qxl_release_from_id_locked(qdev, id);
+				if (release == NULL)
+					break;
+
+				info = qxl_release_map(qdev, release);
+				next_id = info->next;
+				qxl_release_unmap(qdev, release, info);
+
+				DRM_DEBUG_DRIVER("popped %lld, next %lld\n", id,
+								 next_id);
+
+				switch (release->type) {
+				case QXL_RELEASE_DRAWABLE:
+				case QXL_RELEASE_SURFACE_CMD:
+				case QXL_RELEASE_CURSOR_CMD:
+					break;
+				default:
+					DRM_ERROR("unexpected release type\n");
+					break;
+				}
+				id = next_id;
+
+				qxl_release_free(qdev, release);
+				++i;
 			}
-			id = next_id;
-
-			qxl_release_free(qdev, release);
-			++i;
 		}
-	}
+
+		/*
+		 * Order prior stores (such as ring consumption/state updates) before
+		 * re-checking release_ring_hdr prod/cons in the loop condition,
+		 * pairing with the host's ring producer writes.
+		 */
+		mb();
+	} while (READ_ONCE(qdev->ram_header->release_ring_hdr.prod) !=
+			 READ_ONCE(qdev->ram_header->release_ring_hdr.cons));
 
 	wake_up_all(&qdev->release_event);
 	DRM_DEBUG_DRIVER("%d\n", i);
-- 
2.56.1

