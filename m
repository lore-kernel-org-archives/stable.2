Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662213;
	b=CtpbFKUhBjKWOngFu4AaugkNeA5Y37n0j3rHk3cfrb8nX1rO1ZdHfEpeMh8TxWPO5bBb
	 f+W/Em4bpE6W9j83RchQxgCz4/qludxYT58nTxDjKW3UeY3lTKn4QclDLZjWUPJEbAcDK
	 bfOGwjQ2LCWKjU4wsjM7JdsemBCQrDBnAId2HNbzGUD2Agrilpt3VJRMoLAHi1qdTT3Qu
	 zLj3tl8nFTU9GNWjdkprwltsAQSEqvjK8WZF7T5xtPdU+19eTvjaFR9ymU7tyDlkos5f8
	 +yUeNN+Sg/pS6URYsQoZabeI+0TaxI0r6Ufh08Jf9J4Ej4SZuTuoBVDG16Kmqweb3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YR96nlS7p3Sf33q+o5nzOIyWc1lFvpFwV39V1cW8SkE=;
	b=07AB7S//fQpukXpHi8N63QYst1uOyc2roQOoCL8LVYzEZatf2K31yVdlgHF0KsUER2iz
	 xQ4EJHbkvv0rm3TA1vJxaer1q+kOoFQmxjOxlbA5daoYxhRtf4aWDZHSwpGqmtHv74TUi
	 Y5vjjFXeNB5zhquw4l/kmcFx8gpO5/e16wajgDIYzWGOtJ6NA7MFgSFmWWRVlrrVkNcfM
	 rydTrri8qqdQPrPP4eGEwBpixaNCzhSXki7chKkBraQVWBEGn9m8DJ8KuiBEmsRhV4QFT
	 u6rLxTOqLIjs8mAoW4R5LqSNbvAQDa/I8pjBGhzfXzkjrZUXUtEdJSUPyGdoW4q1xlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Iy5R2A3/";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A38606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iy5R2A3/
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f052ae3c86so14325965ad.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662212; x=1798267012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YR96nlS7p3Sf33q+o5nzOIyWc1lFvpFwV39V1cW8SkE=;
        b=Iy5R2A3/vlMK+N7iMq0bH/NDHaaIvIHsk+p2Jr9shlDWmavenYkrs8hnW6qzW4JgU+
         FObKlZhACOhrv9NZSbgD1VT/tgpAQiuTiy1FIrvgGhctqo9o0kqGvrvIg7eKLcb0ZVrD
         r/Y8pl4RPY19Kvv2Cm9aTe+sodYjik82d9f7J40iEHIAsvfyFpF2SBt/+9bnHWiA+pxc
         ZoCmhj0Pfg0d5wkFDLxbDL6lBPYRlb6JHHe8syoDD9R4NOENKimlLJWncj4qz6tPOplA
         Wym58Dfi3vVTi0uLVXFQxif5Idi9KfxMbBXwPUn7Sifd2F+BnvnMsPq4eUG2tBzUyBpi
         ZjFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662212; x=1798267012;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YR96nlS7p3Sf33q+o5nzOIyWc1lFvpFwV39V1cW8SkE=;
        b=W2cbk8hdEQU5UfZpD5JWp4XijjkLXxwwwZFFC8yeeATkTe0XJAXnOnrXO0YMy8qobK
         L+v4TfaL0wydZQgUso5BuYRoTHXgBTaz0krN6cJRr4ehTUZFbAZwi9oQx0FtBs0SGtXw
         slwz8P/K1nqVUJTRQpXOSLNWXj7y0zLj/ZUE84xLcnEN+jrJ5HkwyuzdQcKyLBLKBQ8c
         ZxiK9vGHs5tyjwgDRaJBQqxbrDgHT4EDrmJIx3VRBGWXbeEJgbac8GeIpZOHCBSSJsaG
         Xp2bECdFa3Mq1ks/VB5S0UpzZ1RQ/pRAlRaJV4jpLqidGsVELA6fD7dcUEVxKgbpT9Qn
         Y/0Q==
X-Forwarded-Encrypted: i=1; AL+hErETw0KZp6x+7cJU+C51g15iJ36uycGLOJFEc7L/IRb7fHk9AO1XKY5kMO3jChBmYR5W3QsLaBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8cOgQ6CEEW2wO3eb2dCC1/3tQaConp19Iqw10EvyfrGGlEWPB
	cLeXT9AK0iNXKAFLnG18T4hOAZdkFSEBSS6ZCQer1CdDu5pxyyIE0F4=
X-Gm-Gg: AZFdTZdI4T10Qoj7XncwUfUTz+n7OWGHH5IcQcUdnEIqRYzGLt2DKkuBizdeVUTmy4q
	sZvb2S5VpuYMc8wWtSpGBHw5vKFc64dTPEp9ojDOXh8qGCCvLVKvO4iuV4yYbdPhHKbA7E+v8PG
	kjFRrt4doNY41v/wosHuC9t3EE9Mm/XJmnSeSvg++pQDTQB7AivdnGNbUBo4Cd5rT5MFl8wz3Er
	9pcppCSwHPKpJHtOChO8TLkc6Zc4ekrew2yQb2xal5YfRmfzyS80ZWVeiCmR7/rwfHM7eV8gOAj
	UZjyAzC3zwQlxlvhiLSPw2NXkfDV19A8yppL7rrgESi0wJm+sjIUZ7IF+lKOS7QEEbdrmi4WQ0T
	XO3H3uHzCSrvUBKjz85uv7KLtOOCgONKeb2D16bLeS1K0ZBB/tEi2Lll6AxrPxRr6UC+z5vnlDu
	lJAR0RlbTY+IZR3rFhUMbVRd7NxA0QEAgrnldyo0ltOhSvftgEnIxrckZHEyZmmr1dK9LaPcTqA
	NFYlglFxRufyB0ArwexT8YcDcBCZI9t8tlGdRK/g7IagkRqZrUkz09GGBdLjjSdGi9lOsZBWNGl
	t2ZRhB80wolrnt5LAfrwXpwN9UZApHAo9HzZeDKgGuZBSeIGeow00PvXT6PPizolmKqHZK3dHKn
	SiqBpJtjWjH9a
X-Received: by 2002:a17:903:8c7:b0:2df:8382:918b with SMTP id d9443c01a7336-2f58eb0eecfmr7091115ad.0.1797662212313;
        Fri, 18 Dec 2026 22:36:52 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:9de1:1db:352e:5666])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7afsm5188095ad.35.2026.12.18.22.36.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 22:36:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: mcanal@igalia.com,
	mwen@igalia.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	xuanzheyu6@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2] drm/v3d: Release out-syncs when extension parsing fails
Date: Sat, 19 Dec 2026 14:36:44 +0800
Message-ID: <20261219063644.44294-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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
Content-Transfer-Encoding: quoted-printable

From: Xuanzhe Yu <xuanzheyu6@gmail.com>

A MULTI_SYNC extension can allocate an output syncobj array and take a
reference to each syncobj in it. If parsing a later extension fails, the
CL, TFU and CSD submission ioctls return without freeing the array or
dropping the references.

Release the output dependencies when v3d_get_extensions() fails. Clear
the array pointer and count so the CPU submission ioctl can still run
its existing cleanup path without releasing the same resources twice.

Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Move out-sync cleanup into v3d_get_extensions(), as suggested by
  Ma=C3=ADra Canal. Clear the pointer and count for the CPU error path.
- Resend as a standalone patch with intact diff whitespace.
- v1: https://lore.kernel.org/r/20261208051021.17816-1-yigejiang86@gmail.com

The LLM-assisted refchecker static analyzer flagged the TFU path.
Source inspection identified CL and CSD. OpenAI Codex assisted with
reviewing the ownership paths and preparing the v2 patch.

 drivers/gpu/drm/v3d/v3d_submit.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_sub=
mit.c
index fc85ad4..f8fb48a 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1025,7 +1025,8 @@ v3d_get_extensions(struct drm_file *file_priv,
=20
 		if (copy_from_user(&ext, user_ext, sizeof(ext))) {
 			drm_dbg(&v3d->drm, "Failed to copy submit extension\n");
-			return -EFAULT;
+			ret =3D -EFAULT;
+			goto fail;
 		}
=20
 		switch (ext.id) {
@@ -1052,16 +1053,24 @@ v3d_get_extensions(struct drm_file *file_priv,
 			break;
 		default:
 			drm_dbg(&v3d->drm, "Unknown V3D extension ID: %d\n", ext.id);
-			return -EINVAL;
+			ret =3D -EINVAL;
+			goto fail;
 		}
=20
 		if (ret)
-			return ret;
+			goto fail;
=20
 		user_ext =3D u64_to_user_ptr(ext.next);
 	}
=20
 	return 0;
+
+fail:
+	v3d_submit_put_post_deps(NULL, se);
+	se->out_syncs =3D NULL;
+	se->out_sync_count =3D 0;
+
+	return ret;
 }
=20
 /**

base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
