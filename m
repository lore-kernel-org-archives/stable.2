Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243300;
	b=CmPgDh9aiUjzBsmKrPdeGjrND7/zdSFas/8cS2BolNGiX3eRpaaL8mjw7tOcJARYXZVc
	 mb0ejUrcwd1Jfjbc4Cm1c3qjLOKsxQAwjav0XGF7DBigwBKG4l4XDx1kEenO7EiGS16PC
	 RGkyzZ4WPDtA9PEBtUkT8aPcybGG6jcKiymGOoiIfyLO/Bpl6RQoxMqQ5Mi09eRyL16p0
	 dZorj3N3bYbn6Z/39M6efETjnWdui0FVMu/YBNi9V90PYAuSQXSNQBB5NKkJEITBKp13H
	 WkFJDtRxnanoD5mGwlLEK89TQzBER9jDLqPf/CLLTqTJFCRjFspBoOCGz5BBlgiaZ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
	b=X/xY9bFZH6XukhVNQrlOL7aKGD2XXBo/iTGE2pWb4Tg4jrgAyvU21GoygOA5K58mrpRD
	 kTEEo0sxSlQo40nxnyOjBnLIRnAmA6pVEsj34ySbwZ94irsB234HnsIrQpl+pzxyMtcZr
	 apd9SMf6O6tHjb0kppZdtKJlt47ux28ZyQqbb3tPOYglY+JpIBGjHzRSVj5ab3/Pfw9Si
	 DsygwA1G0mfJweNeoqPNwSazMQfjoo+78nKnfhlHdkqKaZnkxhYrJaNNS3J+/ro54qcxA
	 H7e+oW11UD7FOJVwaDK3vjK6Vr60bStn6SAjub2l99lOheH7/ON9PaZwUphVe9M+i+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erS5TNnu;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64408606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64408606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erS5TNnu
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-843cf077f10so4120776a34.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243298; x=1797848098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=erS5TNnu3JRz3MYqB8/ZxomMZoVzvhzK9dxo1ZA375SiPIK8DyMj1oyvkKjZTXAO0z
         RSA/X3k1MYW47Eu8rfsiXCYv0f1sqjCa7Hra8dPLaAIc5fILc1oqSjjamgDgu3qHTBPP
         5Tl2W0XsXzquRk2Z5G+9W7FaZizaHGRWWinP28gQGtZy4Sw9QQcLHggaFHQx5PszjICj
         G4hYSNTM3ncTGUnXSZ6i52J5rZRhrrztunI4S7jMkYip2Pi5dXugQG7/AsfKkkmlkPfv
         y3Lg91lm15cuDHSbLbtRDtz1vBBLLKCXjYeUBdWSLiJLMuzFgYgAriZsruwuZl6v9Z/E
         6elw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243298; x=1797848098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=j+XLmqIJZwtkUC5qb+MOHWBJYCw865GhPAEedq5H0plZcOo3Y7rq598k1coS1KvvNC
         kcR45a5VNr23NgFDkjl5NB9EKW8Q4vsuybraXa8tzGT973OY92u14nBUNAlsaGRF/9kE
         H7cS7VYebhi57lLZ5A3tFyN+Znkr67qZNUD5CosDx7ypGApdRRbk6lrTD0aR9a+M/Vm7
         l+Zad87LFfMjZsoLwUhU8o52CfFxC+MAHRdbVLnlVcKkF1V2BTxbxIe5cPDWVm32KKTm
         yKTGBxPb2mfdxKQjvGdPR3iqqxFSZaP8xJ6mjzENWX3R91pzvCwLTHLntwPwMmh4zk0y
         5yaQ==
X-Forwarded-Encrypted: i=1; AL+hErFC4QSX2/C6J6jQj75TxVj3UeO4esqanNySWAXdiQxab5qBTz6NNXRbcholfq2ezDm4xm1FnSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jHTzBIo1eNxO4Eb+hb336/g6+Qfvo6fUCPr9G7pMEuprnmtzE
	tTGyNo/kmV8pHa1mxd6nah8OVuX7TpmcTJE/gAQ4eZ3CPnbnV0biKXMY
X-Gm-Gg: AZFdTZdgDjEjNTtt8z98tX7iQgxZ2qc4gWcF/HeVlADP+td5cn1ScA0w49kh4iUV0an
	ypZZFlxvVGJfnxa4Cv/Co9HKRcBHFB9I8A3YAOC1rfXzCbjffzN3vW9MonK0nMv0ISkii0Xc2L1
	4S2Hdi5QKU2Xu8W0Q4gRCIH0+xRhV6bMQbvf39EZbtx7DbXgwgTfjgggHAjwoCXE4ZDGPb4czYi
	MnTG5OaYYCO8m4N4phVBDObXDOV914KPbU5Mmzt2xzjFmVTdgSbw9TEF/4e6/YBAG3FVIjCX5oe
	fPV83eqIoDjaj3QHswlm4DGZIvUvkIBsUDjjCjzzB57SAIt49lTlF/6nRoPuUe6Z3NV+HvusIiK
	NrY94bwt1kzytOX2tn2M+GTB5GOqfV/ar9LFKBqK1GSt3lghroxWn2G5Gwugz7xXMsZYMl7Iu9z
	mgMxpnhSL96o6GWEWYmf+X8dR19KpaIrz6f051iQTSylyBBMh+vrcvE8BoHsCkYNeLGL47TZ9S9
	6dJ5O6P0VO9ZbMxSjN6waC3KeYSwAioCuILp2SEi0h88sU4F4hR/xwUfQoq3oGzvIG1BKcjOsxy
	Se946p4kYQ+GoZ8rCbUKyvXu9POWcIfi6hlo6U9aDGMSOusfWrllufh6oWzAHkXFpwrrVRfhy54
	a1uF2obiN0ufp87u7SBO9g9w5caIV5ZVUzcu0JIgLEBGiYCu/e8CFWHwPO75kSgqrqAs00YxHpB
	1pNFA9X539GhtYsUnAa4JlsT5Btu8b0Gfl8Ug6MNl3hUnJ/FY5h69P98y4RUB0eFly3l6UUoMK2
	ln4
X-Received: by 2002:a05:6830:4ac5:b0:864:4f17:868b with SMTP id 46e09a7af769-86474e5d2c5mr6633585a34.1.1797243298325;
        Mon, 14 Dec 2026 02:14:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:49 -0700
Subject: [PATCH v6 2/7] nvmem: core: bound sysfs reads to the cell contents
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
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-2-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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

