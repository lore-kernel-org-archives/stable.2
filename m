Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681476;
	b=Vfmp9iZ8oJcxyqNfdsW0oH5gA4u58J/DXiZ7zPziuCtgWPxW8+tMNGNCw1cGi2+FlIlJ
	 IHaZilqwkriWk2QbJ2+Q0YJobFfDHCS0NZzMmFGfK++yp0Wjm5gtk9Xw395djbaRZEtMn
	 vHa44sSRD/2GGQrOBelYZP1wjeMta1lULNI+4rCk4/K2rnJQZtygxPLTS6UFJErbgqkjQ
	 fZP6TcGOqJtM91wiX2QVkhzf2JKkqNkMhdxj+1FVckq6MY1RtC7TLFaIr/2wPKRyJQurp
	 w7xb5a/n7sz2VY5wYLWUdYfjR+VC+/Bndol6lpMaFDdTGrQfEhclc0vqU50u4XOYu6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
	b=ZzTNxZ/jgzrOtAUzvUgxAfZwZXSIDVWBFBr+1g7lGD2ndfyBJsrRJsKDHY+ggDUyYabg
	 jhk5vWhKAecgMfTkgBhEnOLyCVoFutgmNTKly5ClOcj5KBOPh/6uPq+6q3aZ9r23VGRaU
	 4y/hQ/QF6V6fBC8mE8Lp0U3n2VQzDyahkx5Vqf8TbUY4oEwKSwVwDg4IALgo0v5/VfHlD
	 IqWoglWjgOEPA/x8Xom/cae2aoHUseKOG8qJoDdL8y3MO8g3yY0E3+3Lb+OSv0jO94HgU
	 jvq/YYUiN5nkdLygC6DIsVK92O6Mio2oMtVU9WD3FGXtA/oHVPX3KqLrn8rEgAp8ZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udYMiCX7;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBA1606A6AE
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 22:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBA1606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udYMiCX7
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-6ddef424972so3360696eaf.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 14:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681475; x=1797286275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
        b=udYMiCX7fpUa36IfjaZ9tzEiDlLeHns5NMwErtit1FH5PKGYdeFCQySrfbZDbAQ0FS
         vzlRVyKe8QEtd84c96xOMmUCcqVf4PaK3U82G/i93Cg/AJep+tUtzlMrCIcLmd/qwyUV
         Yg37Mi7MEdYBYxupIq/V/VInYvvc8TdC5z2CT2TJ/viYbv13Kmcz+t4vfyoam5u8jHhC
         41yPG53uWSg5W8/mb6gyGW0U0zItN4cC9GgrDyn4m4ElcUsnKIVUHjrVXexrMaKWK97e
         5qPi6OxMVc/+QxersuwT2d/H8c8jZlWCjcCn53p/1bqt1O29XJJRw4k7mljI0IAjvSil
         WD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681475; x=1797286275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
        b=XPk7SGCeUoVRlUudCL3jeeYyfYrT0gWMt5xM2o8u2V8jqFk+qVlPJrjgUZgLzQ1Vbk
         0QkwkLCLFx2Yn45dVstxqLW7xwgPUhV+0UiGaKxNexeRy5ZGvKoEF8dfF6EGAdemeS//
         cGEH5gIWr6TUEkNKFSx0xFscNawn29Ndwe0MTS7rPYC8F4qtDD4SrbRD0htmtqGhViw2
         qNwuGyb82mhTO5xkLVcaa5Mr+gGNlvcAxdh4MI1GnqKwBay0SY6mvfytUcsi78D9K0Wi
         HvXAU7v+6sF6uNsoHBdPi/9a/2VjxvsTcs0ZxcpEoyFhzlK4vJmW1xy29lsgi6QHEYUf
         OJ7A==
X-Forwarded-Encrypted: i=1; AL+hErElEbxoQjUCliedaPiIHKTxkPtms8NRGNWjmtLX5OKsAEbrXheXQhnQK0aQEgWp92bKAfk1rLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9boLo73qTMoN/bBXUIjmY/JtNWaXuMrmKPAEAtnyTeEs2D+l/8
	zDyn+t+fIM2I9rBAbTmF7Jb/yFFez67GZGCE4R7T9krgIHJQrZ+AJ5tg
X-Gm-Gg: AZFdTZd3J0SOtAM0wOPixdExAhwS1sZY+eswkJM2ZBY8w4/ek9Os0AAytWX9BwllEsM
	PNMC8u836n+IOpQrJeadrXYVutge1EIK8mE94C/7nU7iNu34ejwdnHGmmwDzywX1UfFAmmjKuk0
	IeAj9ErrXq8ZTvLmg/BCB1tgGbArBy0G5qZpRRSIr9wrnnLpdmbZHEkRlTzDSHffYrCZMscfN2B
	9d15C8vBO+IoJCTS0DTGEKkYnMjd4bA6/hPQIZI78GCqkXTH+f/cKWBHeJYa9TcdclzLHYJEQxO
	6YzzSneBwptSdw/Wcu1qUibE8Y/H1pxcDatK0EZCsSI49x7S3gLYSUB9dwWWS3FpTe+XoNY31nQ
	6VEuU5AQn7UxvRMS8jzcVUusDeTBoWHbfCrGtdMlNyUKdCA6S7M9TcPPj/yiWe0Qa0IysW3nO0Q
	m1ORjpEHO0lIECGrgrgw/q0jihrvWSNwY6NSLxboKa2LM7vZLDU3W1xYgah2Thj5zawkBvLSSF0
	f0ECo07Kg/CYvOdzSLOnhuGa8QJVvHnech7Th9+yeqYoGG6m+Wx1sEhC95mwOdiLmYoVXsXHVdC
	v/ITw6Vzc29c6M80KNNPy7b/7nTR1XNz3Kf7YlwaqsZcpXJrvXigqay3hV/PbwQyfd0wRX7xCGY
	02tckhzL5jRedZwUJuG+FKX9ONfZcIr7PD5ruHSmbyvwO5hFKpkSsbhdyMlx/z2O91yMBnP/faf
	JMB9MFuBdxEHRNijs3ZF0qWedMpNxkoVVe2xfRrh0d7G3wTQ2UDq57WOw=
X-Received: by 2002:a05:6820:f003:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71bf1acf6bdmr9714598eaf.5.1796681475157;
        Mon, 07 Dec 2026 14:11:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:02 -0700
Subject: [PATCH v4 2/7] nvmem: core: bound sysfs reads to the cell contents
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
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-2-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
index 6f51805deced..fa00a03f6534 100644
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

