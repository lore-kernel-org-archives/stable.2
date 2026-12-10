Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899066;
	b=YkGtavdyFGBIjhiZvFzY35JLRXuir09TGVVshivkDRV11N1IHY+VVBIMT+ALnzcPAV0C
	 3w10RNyyTitBcApof+wiwuFyVq2XVwu1LXE6PHu33jWyq8DqPdj6PsiJmimVByh2kcyKZ
	 ErwyVL2XBALmVjkAocv3VsU2Q2xUMXkA3+xTj1wNp8f7HIvUKNJkbJw4xYddqzSUcEdPV
	 L44sYiM+yaP/3nJT9S6QzxgQ6PLvW6jQhzKfTJQAotQ6DJAJ3IZvgwuahEd4WaemJHWKO
	 ki9FMi2BKZ/z1fl5RSa+66BlyuKhNdgKGqyQxHIM2p5uH+j+zdg9oAHWD10nnTlhH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
	b=xseohHw5wPdWoIUiimgt5xMRJvqs2gctjUW4rn9TP+qL+CYh75D0TiV+fq8ZAFdDPBhC
	 d5mzzCUNxvxqIVy0Ylxe4zRWwgazrvKZMmCK5NhWSdub/+EXs/FVC4XZESQYatyd7uC+u
	 bCXWkLwFYHcCeWVSex8JNvGqaSXn6N2atNDojKUxRSRfjbE1r3fPoTPmns3p66HvaRJEc
	 C6KiHRduCYn1tmujTF0J16Q9fLVLboQDYS5+MgRBjvN7QW1DpQ/6+kA8auiO/x3e9ojqr
	 ijuigVDk2ipkb4ft49INW4BSpqibiywvt5SXYXy+BUVyo8Bf8vrkvqXfc5T5k/qh5Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jviz8OL+;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7453D606A339
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7453D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jviz8OL+
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862df509ccbso1170763a34.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899064; x=1797503864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=jviz8OL+IuKM579CbkbD+DC35OsrDyDoai2IL7i1TEfS0014v6he3ybpirb5Z1h5Xc
         1AFQcw3D7eCI0GPA25rpE9x4VK6GNZL3pVR1nyUdWUB3YrJBSC9gV4fRMKWomc/gM/cT
         pMFujO3DKndQgHyKFMzH9bQ9n9FSZoDvMBuGv8ihWHm0Q8kdOBWEeSW3oWJmzAqldvgA
         AJmysaeLT3kPX3ZHVeR3Yn1ytwvRNWP/lFFsy1E4VDpVx2ekOJs+Dv2jEcPUc+L94dFU
         bi89nyZvZUTQJwQ7P67FrksivrAkSmF9q46Wg16bNNQGydKmwH1Nh0McEDseGEwhecqJ
         gPfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899064; x=1797503864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=kZyc+rdAbkLofAB+QjhRRIBpsXb77C+gSY8QdOggko3OuWY/rOFjWHsBPFtjh8sDkA
         u7nGXPCef/uxXrnX92rXq32kfTMT/oqtjUy9fw45WvHXT+i/88Zj+xwfI9xYvX6/0F3r
         gzJEiEAX1bNfBBZwOCmb9C3+FBw2iYB62QAvjvD0JLYzbNk4ujz2RQOPhKJQ5sh46i6Q
         46BLRHYeNEIJVYzemVRwHK0Eu0bEY+Oimg7eh/UX2Whs2VHs2SzdCc43Kg3EbhpMYgZn
         uXnqwkL9Xem0/HAAEKtkuN1rHKLpjZfW80gvaHvvBSwGvTWTnBmF0q7I3ARkZJNgLx03
         zdLw==
X-Forwarded-Encrypted: i=1; AL+hErGyTUUr9yPLT8CQLfu9IAy4/M5mpftCrbccdJZRSQ/s26/ejqYOq9LK9FSRb/46+vY/CVlFqeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z916QFwE3nvckolRicCSU4eAQ1Wjo3HsCYyfhWNQ7praR1m1c8U
	9+SyjvBPGdMIxxs2aHFfxCQ4bvUvV8F+LCPjdI3FXgN4kHbZbBBLqu4Q
X-Gm-Gg: AZFdTZfj3r/Rn/tXup8nrCthaz7MExMAO4Rp9OdKWe3JX2GvCcs1mKchJIz1e6OWdHn
	HX9EWwAp0zojlmfPkcqSobs+Yel6jV3hO5aZ9O/WVHPPQiZKiKooAtxaQqiqwkUEHbXdTW4mMDE
	a4Gis5wFKWUe72Dr2AgG8XZln74n1m/wy29ag8l1mXHpgOcR5tEzX2Fbmhy2xx3W0ZFcZit8qkm
	Sm1wuuBr/fOr+2PATcNyKftBOOOeaosUFc9vOL2O8ezC9rAKFM2T8SF9jb+7z0T/naZ44TcddYl
	457WrsmHz1JjnE7P3DMy0CLfIqVwIoxpEJHwGbs1RJPdlQ/dKyvcReIpZH9JQ351vNvafXD940p
	960JJy72GpkXUzE5hYvsZqkD6l9kVKaoxVEC0VKpp4/0/V51vKUr7OHjUZKMFwobaaUoaKYE7T/
	GjTTAU5ix7cxQCgeTELt5jrefUox8aUV5NnX25PfzavqpDdtxwr0gUDIB/UothodgL3pvQu2tOJ
	oXgGcKhkxydHNFXSwBaj/xQ85bDYYLPODLSaFHjr11xKbeLp+iiOR4ciGkiQAsTYzQqtmBSYSoP
	Y3h1Q2cjonWYhQ415faVEQ9LmH9n6/tTCbtQ6tnQlw84JZL70g9s5lgfQqxAlJBJ3Lt8l62ye9D
	zascU08+s+qSuPQCX4E93B0az4kWzAAOjYx32yV21ZW5vGPcpJGurTjyeS0kZvZWP1n/iwUZBAo
	sD/6lEGBmXHFS1sDhb4Znhu81Ei2PYBly6wrt7skfa2i3U3ynxRNUFszbgdg0keiBe5wllyZ7F/
	lg=
X-Received: by 2002:a05:6830:2644:b0:863:a0e2:399b with SMTP id 46e09a7af769-8643c1c11d0mr4540358a34.8.1796899064383;
        Thu, 10 Dec 2026 02:37:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:36 -0700
Subject: [PATCH v5 2/7] nvmem: core: bound sysfs reads to the cell contents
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-2-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A U-Boot environment variable with an empty value can expose a
zero-length NVMEM cell. For a binary attribute with size zero, sysfs
leaves the read bounds to the driver. At a nonzero offset the cell
reader subtracts the offset from zero and can copy beyond the buffer
instead of returning EOF.

Use memory_read_from_buffer() to check the offset before subtracting it
and limit each read to the remaining bytes. Return EOF for an empty
cell without reading the provider.

Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0ac27a13b43e..df1dbfc6d08c 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -20,6 +20,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 
 #include "internals.h"
 
@@ -369,8 +370,12 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
 {
 	struct nvmem_cell_entry *entry;
 	struct nvmem_cell *cell = NULL;
-	size_t cell_sz, read_len;
+	size_t cell_sz;
 	void *content;
+	ssize_t ret;
+
+	if (!attr->size)
+		return 0;
 
 	entry = attr->private;
 	cell = nvmem_create_cell(entry, entry->name, 0);
@@ -382,19 +387,18 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
 
 	content = nvmem_cell_read(cell, &cell_sz);
 	if (IS_ERR(content)) {
-		read_len = PTR_ERR(content);
+		ret = PTR_ERR(content);
 		goto destroy_cell;
 	}
 
-	read_len = min_t(unsigned int, cell_sz - pos, count);
-	memcpy(buf, content + pos, read_len);
+	ret = memory_read_from_buffer(buf, count, &pos, content, cell_sz);
 	kfree(content);
 
 destroy_cell:
 	kfree_const(cell->id);
 	kfree(cell);
 
-	return read_len;
+	return ret;
 }
 
 /* default read/write permissions */

-- 
2.53.0

