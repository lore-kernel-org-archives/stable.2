Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762788;
	b=UjcZe3LJzEgVdv/ve7dKNFkd5UP2gHbqQkydL8RgljmWLl++W2a40LcgpXEJN5WesaSU
	 4mwJrBHvFqWD2FHZTMGsGVX3ZRlO2GCEo/Hgl2B2AZDwB8MBDKi6Jju/A3kG12pNC7JW1
	 4Q03C4dBrPtgyi68sXvDnzaQEYDPQPBsPpQt5MApykrC7rhaYzQqX7+uPkFxX1zRMXDZB
	 LgwyGrYvUrNnqSMPs1+J/qRJcDNl1P7RaFfNXZv9TcTh4PS5ivYHb1SKXzHnGBC9sznds
	 p6mdJLVkidiUAsaY3+CvTwPPlYLYm4CjrN824smhxlwo2MDiWSU+566e+hfqCtbqsoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vbcBgzDrfBqUDQ8+oGGqdc6PPtMyyVhrBliWxjg+vTc=;
	b=uDZIIN3a58VSRilXWivGpKB5Wv/Jm0b27uIknEgBJ7Xvq0yNuO3o37IEJ5B/CwhZ28gN
	 sfb8qi14m7FoqeyowtvAts5cOrNJev6rpIsLRlB1FrpkYZL12zp6pMQyx4E55/U6cWms3
	 u+qOm9Q2lH0E1z4OBnbh7Efvn0U9tROBitPKdcsRGa5ygpYaemn9t6DKM5hDKmlBwX7Ik
	 nGEM7JPI8pRfQbmic2zzTiTDihbPKOdHC+VauE9A13jbfHW3R8tdvZIIfOa1fpf+LE0jp
	 cDPW42CKC/VC2G521927188ATvIDJNghJW7oWdA6WT8n525h4xuEPxwop8j+4+IeiqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUiclDAY;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4394A606A68C
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4394A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUiclDAY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so12550095e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762787; x=1799367587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vbcBgzDrfBqUDQ8+oGGqdc6PPtMyyVhrBliWxjg+vTc=;
        b=KUiclDAYCHH+dSzLf4yQmrtv33ec2k1As10Eogf8avXKcfLSIyWbyvOiWg/fcBRxti
         tI2DjU0IKbKSpKbnA4Ejz+OYnymiS1IJw42aBjHCx8tSr2vhZpa+HFu+OzdOPyqDLWva
         N4JCSmoPu7/bi8cL0yALPacbD4zMJzB6k8YW/NBqGN0HFn3Sp8Qz51uBXYy+77QVl8bK
         aFEpYwSb3ItW2UfbQw9TcwggjVDpls1KHhIPT1sx8T38HmEsD/BAIusZHCJ4iQkwGIgi
         r2PYmkN8u+w8F7byzThEsjzkAAjmh4TTucMhIR+KHeaaarpz6FHHmRPH1uCC5Vg3cEEP
         A8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762787; x=1799367587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbcBgzDrfBqUDQ8+oGGqdc6PPtMyyVhrBliWxjg+vTc=;
        b=YaVsE5A3Y3ADbpCnOpJW5+kkYXMfWLICZM75R9vGdLcpTY43W9Ex/OIalXiv1vC9im
         YVwV0Wr2Pr0ylrETLktnzLNeGp5mwWo87PFyoD30pi6DuaILt70yCxTMqlSCoBccMUhu
         9E+Gvu63yEtm7NpqrXuor4Bjezhw2kIfdUUgz8Pg+yylC6DRQfX/EUaDvLQeyqpMb/7C
         or4Gni5RjtBrnzr5aSDu+vimzB8OdVFNLMz87N3ORB300nkJwJQtzDb90Zln/tlw1Jm5
         khepUIiyY5/YOGkIk7usNuZxmnzjcRpKqErOlvOV9CM/V9LJoAhc8g1oKRG5yMuMqgLR
         AbOQ==
X-Forwarded-Encrypted: i=1; AL+hErHo7z9Ptv8WJh2xmQKxby4VFVEeZtACfDHIslEXx/glVQUDLOTEebKv3qyG2ykUrEb8orj29KI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVgumFdXbY/hvhuyLNiFZtUQBSmDd2EFLUsuMTzK7ptjWNH/QM
	IPn9Ja19dQZ2y67J6eWbvJgsDMx2ivA6Aq12mn5elBqK+TK/G4reSfrg
X-Gm-Gg: AZFdTZeWVLJp+Fiontd9N/scMD0TMEboqtqOOVnRCyWa5xkvNcXXa6KMbUSVe7KzYEA
	NDlnMM+H6IfeA1KzXl/Ki9Nu4fqQbXoCV7hyvyUdn6fWtipvkHuHbMxY6w4nha60Jq3pDjUZzLm
	mvfXOl+beaVbMSzCX5EWgC97fWLzTbz0v/waZSpSfipaZmQndDoO/H29h6tsKNMF6STfLRWOKjL
	MT2aK7XV5Yfv5I6WGj9J78ObXbPRgu97pZB1rw8XtQ+/6Dcaq5NXX8eFWx5C7tD8CDc4ZaDhW3Q
	YS+0uo3UMwjgUtaUoOmjqTV8vAhCfCDe5XS17UNvUT5pI1nStK7at+L4fd/w19YyIJ4xFLokN2v
	O0kFyP1dsVo9rA0tUe2D3IO0zF/zv4U5/ob8f4pmka/tAEP9PioTAt+ga0p8yNRE99+eCKz7uS/
	zZW/lshJq6BULydF7wQ8AeremjNgQ2kKyTIdlKkJ5SkXgNFG+X6tTIw2bcpYGDJ4yzypE23c5eA
	WM87mMS+7IMG5vq6tSkcnwZikRuEj/Jx59dzRprqYTb4rPz/cGHK504pkqQDZUGQS7itTinkI8c
	bJXBu8RR1J+/zW7qp2+yOJcpZ4oYclMCiTJJ4l46NaCKM8ZRo2hKRulsRw==
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr514545075e9.23.1798762786628;
        Thu, 31 Dec 2026 16:19:46 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm58929030f8f.41.2026.12.31.16.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:46 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:38 +0300
Subject: [PATCH 1/2] drm/imagination: Don't grow a free list past its
 maximum size
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-pvr-free-list-grow-v1-1-847827ac9784@gmail.com>
References: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
In-Reply-To: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762783; l=2327;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=1PDWA4WoqO0XGDUzUnBKHAa1wYR1UysuAQa4UZeLirg=;
 b=RypIIxNjy6pyJuyobCj1zZEI/CgUbZKlpLanWdD1notjr+cdiIZz03iDcp+WI0lSI3b63S6JK
 Rs58Obyhd3BAwy3W3pupTo1l/crQItm7zGzU7b7XS9OVvotM7Vd7Qc2
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

pvr_free_list_grow() places the new pages at

	start_page = max_pages - current_pages - num_pages

and writes their addresses into the free list buffer from there. The
buffer is only checked at creation time to hold max_pages entries.
Nothing checks that current_pages + num_pages stays within max_pages,
so a grow past the maximum makes start_page wrap around and
pvr_free_list_insert_pages_locked() writes page addresses outside the
vmapped free list buffer.

The initial grow from the create ioctl is bounded, but the grow the
firmware requests through pvr_free_list_process_grow_req() always adds
grow_pages, and the create ioctl only checks grow_num_pages against
max_num_pages. With max_num_pages = 1024, initial_num_pages = 512 and
grow_num_pages = 1024, for example, the first grow request already
wraps start_page. Unless the firmware itself refuses to ask for a grow
that doesn't fit, which the kernel shouldn't rely on, userspace can get
the kernel to write outside the buffer this way.

Refuse a grow that doesn't fit. The grow request is then answered with
delta_pages = 0, as on any other grow failure.

Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT create and destroy ioctls")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_free_list.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index 43b6829fe0..286b91cd14 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -307,6 +307,17 @@ pvr_free_list_grow(struct pvr_free_list *free_list, u32 num_pages)
 		goto err_unlock;
 	}
 
+	/*
+	 * The new pages are written below the ones already in the list, so
+	 * growing past max_pages would underflow the start page and write
+	 * outside the free list buffer. Don't rely on the firmware to only
+	 * ask for a grow when there is room left.
+	 */
+	if (num_pages > free_list->max_pages - free_list->current_pages) {
+		err = -ENOSPC;
+		goto err_unlock;
+	}
+
 	free_list_node = kzalloc_obj(*free_list_node);
 	if (!free_list_node) {
 		err = -ENOMEM;

-- 
2.98.0

