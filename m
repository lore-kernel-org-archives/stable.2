Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881173;
	b=WNjA4HmZXrQC1VckJZ3Lfl9gpn08IdUpqkaE3w2PIRAlSCiG9psDbF87XzYmSx7syv9x
	 hx9BIXh9FbQJvzRezSpleaVxTbybSbcmKvvzJj3vftIFAl0N7P08CzY8jyPZNdA/gWFsE
	 eyhxELKFY+vTqrOrtqG2t48NV3zmDuSWSNgQXoc33grdG9FmcJdV7LaG+ntrsUx1cDqt+
	 YXSTnOPQOj8AbvVZWoq3XD1Tl130OnogWezXDKRtNasLIz2v1j45LDNqMBex11T2qPIBq
	 BMnkl5GKJoToGuxWXGzOdKP/bcgIntOJkiSg1sqJ6fFp0O2ovH/fsZntykhs7WAX7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
	b=3pim2g26Tffxc6/FPUJKTo50lZuRqIF69yfFihO3uNkgUBH4uu/m1vXhOxGRuy3iKzL3
	 T0Zsgf7wRc10ssTxqoi2/2gMhB6ksQ9ZU+BLe+0NG2h6PT9sNC8tkA61f5HjuN+yxmxa4
	 mTi1usiQOht9CSi1wTIaroZfigcQ7QBd+Dio2SrzUGU657A2/fnD5wpyXfAhQBVe/yS7B
	 I58QHVHA3ukyH8YUPXpW3Vo48NEd/RUtSe+zkvcQHPm+b03KkYxU3gZmNGdSzh1xdW8g6
	 /UIO462pFdeZHzJVb/U1XJJxSbY+f1UIlAb76Ojmt/Bzr/63x9EiHIhU1SXVrriqjSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDpak321;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C436E606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C436E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDpak321
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so810465e9.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881171; x=1798485971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
        b=yDpak321uKtJWiDzyoL0QhiwEuT6mXqL9lX/XqUThTGOzndU5Mk7iqC6YgNzPa04x3
         vjMrA1I+CMtNu+OTpwMRrrudyxyYelnFC/t8/S3BqYvJUZc53+2M9LyRQUrLTZhHJvPa
         nyK8GZfgEfn9Chckc/CdQk4tPqRZmTaZpcAWHEiw8EK9s3pd94XgoF4rsfsf2nYN1UJg
         4tQ5OedSNWpwZm8nOpnJ8+D0JvLo9LPVf0Tmf35kwYUg/FnTcXSAd0YYOM6QdK+hjyWR
         pwn60rO6mEDVnOh1KgGvZgZ/DWfLISDnpv1zYeCivC6WjA1qd301XBRB68SpVcMYWq7o
         kv7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881171; x=1798485971;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
        b=J79xkrrUCtUELaPmPe2YTogqhTqFoVTVcLx4ryYasc2M6+ommMBLdEjqdYNc+Uhk0f
         cO756CR5C1dZemGAbAaCnOsuJdgNxPWjvfD6QZNp+A4dSeahMD4OQHY9XiIjaXXQDv8x
         CzrsMxC3FVf3HsIBzvhpNctkdqGnYPOsrPIKV4UVdOFAVUhtT6iBcVHjUeG5rFL4eEZD
         LBCZTtBDowcMwlNRYtnZ0lujxQOva24Iu60T+gp+v5xzlpgvOcHQL3Ho0wwlSe4tzUFQ
         kMfDvt1YmvqpdWjgStA3mjDOBFnvvVhG0lRuim9nbmDR8PuG8oKlMLnrs7wIyhCdUC6e
         sg2Q==
X-Forwarded-Encrypted: i=1; AL+hErEoUHl5IgQd3c/lViwbxnaokH2I48Mmon3DqBkq9pnAz4c/wcHw3Xti2tcASf0sNHcLfHZ9Rtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNV215VwHS2ivx8GtDFfJ+fVfSML+f0J69q7QmcNqSrKMjZRKG
	6k9N04RBeo+bR88VEfgZGWf4ECpsvtxT4ouL3TfMaOpr+9A7gCVDT4AV
X-Gm-Gg: AZFdTZexaK2+fQFPneoaY9Y9FZ80YlUZlec1+2PbZd3LgGqknk08NDYA3tiN27ngpyy
	TdZGhXdkLaHCABSmaGfIHR6Nlllgtf2J3PRzr83CVXIvJkSOmm8ApwxDRFr/A3cot9MUz44UoVo
	HPS+R/bD1LzmeBcZ2t8u4gngeDSfsBJ1Tll+g+mFeKOo/74JgFOeY8R7TsCESTX22C0wRAZ9jtN
	D9VzV0SGCn+tAqyzNXzSP3KCKrMwvsX7w68xF1tcA8jUnZGpQyQcuRD3kDwHHbS1n3dcQIatiYQ
	jhJ1WYNlbwTEYTtjVqSdiQaT04gI+HNSpKJHIqpLrVTO0JBRuaKFaHLvsri3yUwb0AimYQw8GFz
	m0p87bzfTmCoa/wkN0tvN6w+l943K1vJdhoCTggDfVVAShcUo75/BfmRwWYHkbfCDR2avd6vCtk
	kDPl2giPngLnnN+vfgmgTxUJK/f9QJKnaFT1NAMp0yFWVPGaYZwPdG0Q4TuXEKMUBWhqvhmVbqu
	qM1KqVEjjGDUiIQ7xA5Z6zKhH2OH2FloKCttWz6g+e2bX78dMMZhziaVbea8pr7Q4Oat1NYYEmV
	L+STBQJPnKCr+HoMz+Ji9Fpf0rRYCoZarYA475qLQV70DCsadAD9dm4uTIzyDaxc8Mj9gO8TBzS
	25/6Xp/Ngm32y5SznRTnxko1F7mdy0ii7MTJt6g==
X-Received: by 2002:a05:600c:8b66:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdb2533710mr134277985e9.7.1797881171117;
        Mon, 21 Dec 2026 11:26:11 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm16381354f8f.28.2026.12.21.11.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:09 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 20:25:46 +0100
Message-ID: <20261221192552.2467945-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221192552.2467945-1-megia.oscar@gmail.com>
References: <20261221192552.2467945-1-megia.oscar@gmail.com>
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

Fixes: 3628e0383dd3 ("Reapply "drm/qxl: simplify qxl_fence_wait"")
Cc: stable@vger.kernel.org # v6.9.0+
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

