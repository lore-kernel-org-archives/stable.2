Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706643;
	b=z7fS2KI2XxQa3bX4J44iwbSK0Z4ZVOClPGISdyV1USovcKZ6YTAhnY7Yy/0ViVIFIGpK
	 4Zhuz6i4aQzWz47GvWlFZdk4aBJ3LgvBcgBlvTFcfyDuf2Sw54yqKS7kLTKBSwdaVhnNO
	 CKzQHpYlmZEZNIekNekV+J1N5FXh0c1jFRnfPC5tOwFDuXu8R80zpmuEU0yIrfMPAv3RD
	 J0xXrNZTZrs1LF0y+Fz4HybWePrI1azjxhxyhdNhK1Gtlc9w4HATcp8+cuONI75tLeFxB
	 66sfgkmVPF84iu9yOfKnDFTHF0kZtHHA63aqZD8Om1RbBbp3MstgXCYN+LPvvvfm68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9vipCrf2cmKY1ve6oW0H7p+zazsHh3C8R5JcObEKSgo=;
	b=KCU+qGbJsLnLG6JsfglRvuyb+SzRTquu0BZRUMIo6OOwvVt5365GNqBptrMMIrdN8uxO
	 fsBJ6XrKQ8/xsdUKoPaOFqsrpCSzItZwVtvhhyn1nKQXP6aNqIeRYwjuGtcsO8senNVvY
	 2dtO8EMDX4mz74rXTifUQPgXBAYE0PmORaKCFJX5lwc8vgYlmZPWWQjkWhv95VIyzNS/b
	 VmSMsAtUHRxOKiyvVEdnO4wQMY1BZGXFnduHGqhzqNUsECec0jSSvAgUpknMuK8jIOpGH
	 mTIbvgbLctElLmBtGjWVTQ8qKGWYvb6L1RxtE4y/HcokflbY8n2noE3Arf+D5fknekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEjopRR7;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C2B606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEjopRR7
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03f3631b2so25862275ad.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706642; x=1797311442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vipCrf2cmKY1ve6oW0H7p+zazsHh3C8R5JcObEKSgo=;
        b=oEjopRR78uYMwA3k2b5oLffxVgwJxgjYgMByJN4gHFGjqIdjKx4f/+qqY6N/+86lp0
         hyfxjP03BUwZAfxexUXEOotQUcJ0NWcg1X1mQdck7lEglxE6d0+7NzUPsPBvnTGYWXr5
         oPvFbX8TVDyx8ps867tuGKXINrLvoi/kCKRW5K9T1zNejgWL3UNJMYy63qJXjclkhE4i
         3Qrz9STvjntws6GzblhPV0jxtEgAd0glyJKCblYrAsxBWrcy+vVZF5r3LexsdCUGcoUG
         Lhms3zrCNf/iaqIhD4aq8E9uGOVU6Od4BtS4MqmXfnSDb/k8fJtlXorytx9g/JR/XPs8
         0roA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706642; x=1797311442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9vipCrf2cmKY1ve6oW0H7p+zazsHh3C8R5JcObEKSgo=;
        b=A9Ja8OALcqdj9O41vBJEOASB5Q2LlqndPwgNWP7wO8efdpM1ERVJ9vGJZbB+yPe9Ob
         Lp6fXA1cRJqvsdRsKX4gSHVhS5zVqPF9FEAvE+CBlPn+ayZ77fT9BXatNjlXtrMd23uh
         bKmR9hp5W6/T+rY2AZI3OL+rxQvmoVmaLnAb2FyP7X1WW4kd0MGtKaOjUIBTqfU0i4ta
         BbftZ+Su2i0Wy20x2j8dNhQsUsJgzfe7TZoJdmc2cKQ1qZwpY4osYX+pEaHlHVYIagXs
         ttMgkZd0N5WJomFF5rbECsfeDdg24dEyA17mzhjz5F7sZpbY8hg3tBIhkaUhRkOR43k2
         LVtA==
X-Forwarded-Encrypted: i=1; AL+hErEZ1rI8GDkcVuEE5fvcPzyaT8DO/d5R08KuDaVGVFocwRJiPD7etGTidjJqUUgrsCYF+BC7qhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvd+CQ4Eg3uj3092pWx8uaFlN0w2CpPPwQGzhtkR9v0lS8VNVG
	Ndu63U5qfZf21M65eSg0MfK/b5mnfjhVBmJtaOXTJuxFR6OGDlC6Diam7OM3
X-Gm-Gg: AZFdTZf2dNVtCNL3vcMtyqn9gDVYAGR6mAm0qezco2iRCaPRc0gtSBz7p3vCEoeBR/z
	rcVn6XAAhu7DkVAW8h5HTC1J3p9aqKUNNT3/qfmL8evsZUsEqc5U+6ioblVtuqCYqnUb53qv+Y+
	W/2JacrZiIah8692WKMWdtpE1hNBtn/oUKL7q3GqYw9CShJiD35FoKd7Z5tSA0sID/HsmmZ/zqG
	O2wXSjKNX0mdGtJC9zEQqHnCK7/57rN6LIJ5Rh52ijJQOUwEj5HxlO/wIWS+TZTwTRH1c9mM53U
	aUQkFXOhvnGumsoQG4rOvv/ryuMBu6YnowjIzsUzkxzJJZJCpQpNHmI4PGJZys3CG503lGKrAZL
	YSgo0/daC5BNjqN4UPvSamSLMRDSwcR7BjW8q2nAb6hM9pBriOVkpp7cz/A9o5vfuQG69U5HHBw
	X79CP6qKeio1LZzLzgQIVzC3OOEJjf68zqIMe35A02db6aeirksZS2W0JG3IUSVc0cp41FMtImu
	UNfLcA7XNnISEoJdEVVgYFMxZjStq8CXDt2Pkd0Zan/G9PBjMdjqJE1p/z4LzgW/mpq0N9MJBV8
	9IowktpwcS1NEXkXhYQpXFe3LAGBESQ4BEaYNnf7rjyeQ3ZoJMo2k9fRBXYjzBSSMHBe
X-Received: by 2002:a17:902:e74d:b0:2f2:93e:717c with SMTP id d9443c01a7336-2f2093e7427mr83307005ad.4.1796706642224;
        Mon, 07 Dec 2026 21:10:42 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e55sm60152075ad.12.2026.12.07.21.10.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:41 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/imagination: Destroy free list FW object on creation failure
Date: Tue,  8 Dec 2026 13:10:28 +0800
Message-ID: <20261208051029.17964-2-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208051029.17964-1-yigejiang86@gmail.com>
References: <20261208051029.17964-1-yigejiang86@gmail.com>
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

pvr_free_list_create() creates the firmware free list structure with
free_list_create_fw_structure() and then grows the free list to its
initial size. If pvr_free_list_grow() fails, the error path requests a
firmware cleanup of the structure and frees the free list, but never
destroys the FW object.

The FW object, its backing GEM object and its FW heap allocation are
leaked. The object also stays on the device's list of FW objects with
init_priv pointing to the freed free list: pvr_fw_hard_reset() later
passes that pointer to free_list_fw_init(), which reads the freed
structure and takes its mutex, and pvr_fw_fini() warns that the list is
not empty.

pvr_free_list_grow() fails for some arguments that the earlier checks
accept, not only under memory pressure. For instance, an
initial_num_pages of 0 passes free_list_create_kernel_structure() when
grow_num_pages is non-zero, and pvr_gem_object_create() then fails with
-EINVAL.

Call free_list_destroy_fw_structure() on that path, as
pvr_free_list_release() does. This is the free list counterpart of
commit 804817b9b4fb ("drm/imagination: Destroy the common FW object when
HWRT data setup fails").

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no PowerVR hardware was
available; the change was only compile-tested.

Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT create and destroy ioctls")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_free_list.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index faf5e586d8dc..76c1ad72545f 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -453,6 +453,7 @@ err_fw_struct_cleanup:
 	WARN_ON(pvr_fw_structure_cleanup(free_list->pvr_dev,
 					 ROGUE_FWIF_CLEANUP_FREELIST,
 					 free_list->fw_obj, 0));
+	free_list_destroy_fw_structure(free_list);
 
 err_free_fw_id:
 	xa_erase(&free_list->pvr_dev->free_list_ids, free_list->fw_id);
-- 
2.50.1 (Apple Git-155)

