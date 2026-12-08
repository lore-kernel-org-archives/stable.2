Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706630;
	b=XmBnS0jWqaEX9H3OeDs4bVPw1CmZobUP9mWwEm2kg4l68g+d0hT+jHELA2piPis9132A
	 tfGEZYvQ1VijtbYJuaJD9YdQPIla9mdwS4pCy82IU7bUasM4qAKToxFAN5SBVP1b4ivlR
	 0q6u8UalAbi8+P+SoMZjcnWcTMMZK4CDM6XCdMyua/faFO66O14ukzCfy61D1g5eB1ScW
	 6tpra3BmZPIhZhR6QU6M0qQal7BStqTrS3wuoYjnvjHpDf7Ko8GGRRhF4PtXHvU6a8ILL
	 bw4OGAZexfh5c2mBN5R4Jza9H0BRuumu27ILvz1Exwc+m9+DsWabu85Y4E5YUbZ2/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bEhxkPa4TQwgw7koUlYQ4XtghVmw7xw4Ot53i7nR0pY=;
	b=kOLsCeqmPxoGxu8IkCKpEVHpvIRAMBVDGvH990ZiWq03sf3CipbkCfyzBcKJuk2rj8YB
	 xtSd2mjoA0XHSXFtvxK37OZgfwY3Pf81EUUAfPpSHvoJuOh5NFiUl+pUTl7wwCLx2BKBF
	 +ij1TlCk4/R0aNis5obqc0D4yC4qXPW2t7kDaGKXxKF7n2Sc9zeVw5ETNtBc8/rIW76qE
	 R/JPqwCs5aVC2ZsLNa6z+R+iklpbVUT4HThY8J3MD7Qlb5GvUe5c2JsiM2VLJJ78tOjbe
	 Ej0sP/4FK6UvNvZR7yV13p0eg6aHay3fuS+fjRMSfVs/mFsjdpQbqVsCPgjg9Li11WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPhdcJra;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59994606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59994606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPhdcJra
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1788766a12.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706629; x=1797311429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bEhxkPa4TQwgw7koUlYQ4XtghVmw7xw4Ot53i7nR0pY=;
        b=IPhdcJraoK4fX4ax3rtVh/a6P0wdOw01I3AFdaQE7miZyahedu+sIaMeukZZtrc4PG
         Pn8XuvhKpBriO3bkBcbcWzVwOO9oOY43SUb9s3Da63iw4IPt6oQAnPoNap0QVPUAXKx8
         S2uzSsQrfAot4VybHEGIUOhPlRMTaK/H5IZ1paE/3l31VEko6KV/YVLn/KtmsDbZ/Mjy
         jhm+aj8biDG62z/+WN01hqLO6bzAqEyAGvHU2PdaDTfHf1Xs5uZmJ0QJ0BI0RejgdQpt
         qgserL/6zsKRYgbES1flsuIxl0wSq4O8TquPzi2Q6cPhejxshGmdthcBUPLEKV61Gwwo
         oZ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706629; x=1797311429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bEhxkPa4TQwgw7koUlYQ4XtghVmw7xw4Ot53i7nR0pY=;
        b=JLvhdpx4AWqyh03Jrclr7vLUY2PuqgEPOA5mOeZLKp/VFnFS362JBktalayV6dp+YP
         gfy8Nyhptzhhc3rbtBXmpL6aXhoU1BNlYP0AlEtzDKnJtmsEN+UwK2LBzeeAe8XuTVNv
         Aiyzdx9kN8xCheYuJKA46P2mjoVVEHbg29lI2R3A0wcsMCGZlUW4Mj7L55LpfCSrbFhi
         bliYtw0BfReeXocK+EYYo/wk1URzYNxY3ulXTg/Gw9noVdpGdu24RH8wMrthH67NEwo+
         YhWEUm5LiL8eKFi3rK5DyGVLQ3Hv66A9oQMUVdmEgQDDjH2KO5bEoEaUKfy4WN3U4UGL
         +Lkg==
X-Forwarded-Encrypted: i=1; AL+hErHfna5V+hXFjYXNoWY9xIjKc48c26W2rR+vth9RC8h5lb609ROc1sBMyV9Le2J2kuNdBnikW7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T575aM/KNEr74Nhzr58DMWHQvBEnwPZygAh//Mtve+Njb0u7e
	Cgjhdx6z1mCZycsgJGHYHxN6aei42veV/R1ENl6yTxsohJO/izbzIe0=
X-Gm-Gg: AZFdTZdxv7522lR1EIeyB1gXnv7awvo02549SmZwlIIGkYqSJymSO6wPVt6YPUSgmlf
	OYbp2qawoEXE8BCfHVjii2NHyPMF6TnDY0uPMO7MrTU1x/4FHridjDbyaglY/CMaBkhxgLqdYyt
	Q3SIWq9IgAnktn5Km+ShKazZWur9COsxRHNUUlhaRXfCTbsKwaKVhe8VHySyNBejKAgCGRyDZMe
	kJviKJabxFXuRI2s+UC8biG4n5PI4TF6+ypVY9n+rU+bw+cVvZLvKrCcTRv0DbvSzkjwBCHe0Yr
	yu+TUbv7wnmI/bBEKYSWh/m/v3SCNzWGUlhZaAVWNcJ85kte4IGRZ8dd3Z4DyQzq4qwxrlaw4BC
	RSMs3AL9edo+TLKbwBRtSlukU86eRNXoCeYWm6cY0QlzcQLHrMyXDpsP5daIBDxiKHMdVJ8XMI4
	3O3p6YmVjmyiC29BihSHplfAxVxWQH+W7QxZkS2LuT7fy4JA+W6XHErfTPDAxEILnEUdHoH7LjU
	H7l08BHltfZB2GJU3X7s0so4jn7knkbpMSfRWXTE9wRzVLD+647L4Q+ROGKMu4mKLu0J+NkFUp+
	eh11wJguT+/NyhRjiJRlZvgTLYY8cE0SWpOuuigyd3pw2GUUav1H/Y7y5JZROhef7OM5
X-Received: by 2002:a05:6a21:71c7:b0:3e2:95fb:8d03 with SMTP id adf61e73a8af0-4156281ecd8mr9316994637.69.1796706629510;
        Mon, 07 Dec 2026 21:10:29 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237fd92dsm6077710a12.27.2026.12.07.21.10.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:29 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Melissa Wen <mwen@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/v3d: Release out-syncs when extension parsing fails
Date: Tue,  8 Dec 2026 13:10:21 +0800
Message-ID: <20261208051021.17816-1-yigejiang86@gmail.com>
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
Content-Transfer-Encoding: 8bit

v3d_get_extensions() walks the extension chain of a submit ioctl. A
DRM_V3D_EXT_ID_MULTI_SYNC extension makes v3d_get_multisync_post_deps()
allocate se->out_syncs and take a reference on every out-sync syncobj.
If a later extension in the same chain is rejected, for instance because
its id is unknown, v3d_get_extensions() returns an error while se still
holds that array and those references.

v3d_submit_cpu_ioctl() releases them on that path through its error
labels, but v3d_submit_cl_ioctl(), v3d_submit_tfu_ioctl() and
v3d_submit_csd_ioctl() return the error directly. The array and the
syncobj references are leaked on every such call, so a render node
client can make the kernel leak memory without bound and keep the
referenced syncobjs alive forever.

Jump to the existing fail_submit label instead, so that
v3d_submit_put_post_deps() releases them. It only touches se->out_syncs
once se->out_sync_count has been set, which happens after the array is
fully populated, so this is also safe when the multisync extension
itself is the one that failed.

This was found by an LLM-assisted static analysis tool under
development, which reported it on the TFU path; the CL and CSD paths
were found by inspection. A reproducer confirmed the leak under QEMU
with no kernel change, and that this patch fixes it. Not tested on V3D
hardware.

Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed and tested them.
    
    A reproducer is available and will be sent to the maintainers
    privately, per Documentation/process/security-bugs.rst; it is not
    posted here.
    
    Testing (arm64, QEMU virt, device tree V3D 4.2 node backed by guest
    RAM, kmemleak enabled; 4096 failing SUBMIT_TFU calls made by an
    unprivileged process):
      v7.4-rc6 (292ac9b693fa), without this patch: unreclaimable slab
        +33428 kB; kmemleak: 4086 unreferenced objects allocated from
        v3d_get_extensions() <- v3d_submit_tfu_ioctl()
      v7.4-rc6 with this patch: +0 kB, no kmemleak reports
      v7.3.7 without this patch: +33408 kB, 4085 kmemleak reports
      Control run (same multisync extension, then an invalid BO handle so
      the ioctl fails later and goes through fail_submit): +164..172 kB,
      no kmemleak reports, with and without the patch.
    Not tested on V3D hardware.

 drivers/gpu/drm/v3d/v3d_submit.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
index fc85ad4defb7..d46ea20f06a0 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1105,7 +1105,7 @@ v3d_submit_cl_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
 		if (ret) {
 			drm_dbg(dev, "Failed to get extensions.\n");
-			return ret;
+			goto fail_submit;
 		}
 	}
 
@@ -1228,7 +1228,7 @@ v3d_submit_tfu_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
 		if (ret) {
 			drm_dbg(dev, "Failed to get extensions.\n");
-			return ret;
+			goto fail_submit;
 		}
 	}
 
@@ -1332,7 +1332,7 @@ v3d_submit_csd_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
 		if (ret) {
 			drm_dbg(dev, "Failed to get extensions.\n");
-			return ret;
+			goto fail_submit;
 		}
 	}
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

