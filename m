Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073906;
	b=GYH6QkoxPwl+wZ9mGwpv0iN2+Kg55itnDil9bIxmRd6RCZ2Zv91d3ms5R2TJ8Wd79Dm4
	 Ay4f+Cv/mBYqVs/ZVinBQTeyvM7g+5wZ0arRBmCWroCB3LOeQbVWSYTiV4JJvUhWAInvC
	 v9/mUsr6uHW+Uq7/pAyTEITj3uCsHbHPxMbrPcsAbTHZQveOrrmnTNZHcQQ8UKhakftqL
	 Ij7gCM1DQgS/pufBwxCVEHXba8reDOlZmPw6Oj2icXrtLD5CoQqHYM47qmX3z8Q1EFAk7
	 U6Aqdueygc/RiNykkRoQYK8li1geUkZwrk1ojgDaJy/X/vo64ukqOaiTyjF0OVlUn4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WB97+jj+ZAJTVlF7NDMPNJV2T2O80NTyC5tAOEjZLkY=;
	b=1P0Jhi3zzl9kzKD3dBsX/lGvi5C5HtQfBz/JDl3pE7q/aIFWrBrjc+cKzA9/vIm5+jJr
	 I3lJbxeDtxwGtRnhVho1UCu1pseUga4qsfsqWJg1ZQ7Wc7a1XccBveG3967KJmsNbMIgn
	 S4tTrKAMJQ+xtRks0A4D/3pdSDicaHuJQHFcILgF3Qh7BKIjZpzsln/DjOTLAMFBAbf8p
	 BFwZZGUaZNde4q57DQnkFad8DKRCC8dd4A718TzJCby15IaGlEJbhmi6c08Aq/j8JyJ1h
	 BMfBKMejO1Dssw/Q+67PES7cbkG/YOrJMuV1o6YNzSmfcQIToag0t+QOiu3pAFq/NCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ssx+xxdO;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577AA606A31A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ssx+xxdO
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so3254755eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073905; x=1796678705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WB97+jj+ZAJTVlF7NDMPNJV2T2O80NTyC5tAOEjZLkY=;
        b=Ssx+xxdOkP7jxylR17oP/TagYPixCYV5HnkjxA3lu+G5ap+wde4h0iRiioJve9cclV
         u6Q9GHTDJD1xtClyvHmVZBAmURLfBvFwRuUl5WnZFWT+LoPdk5FkwVyn8y0EG8EeSfQa
         C4vNKHgG7KOIx1Ho45uiqIWrp4M6vRjOsfMu7KsvcHmTYgLy063olGR1kJeAhcUnUfnl
         xCfZjTeUkpOnR/SEVyw3FVGRh9KdLyfLm3pN0fsPvy8y5Ez5HEFN9wv6TyZi99T3bKBX
         +MvVllB1SEFSs0X4vpY8sENeSnICgLrI7zy6Jewonk0tkxEpOc/n/rSchbAV4eC7uViA
         ISHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073905; x=1796678705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WB97+jj+ZAJTVlF7NDMPNJV2T2O80NTyC5tAOEjZLkY=;
        b=nCjK8MLbijK8WXSyqBzTC1Rpeeeyi8Dw63f5Htgi/cqqOyIlR1YZ4kb4dOhOt70vk7
         86elqYs59r6OSdDInAcngL0EIpWVcG9/Imb8Bu9aPzhPP/ZCDv35RAmeZfAH+jgG+I7i
         sPw1fxYq9VXEW6qQhoGv5AbP+DWH+d/flxWuxKnuUxnQ6b0IecQSNGInCwGUtVEqmawh
         pRLyF6hgVebF2SCkUUAtVL035brSXfXiojGmBlXrtcQtsyIBpx04uPCdL4lnAelvMv8F
         0G/8zxjbzfKGUbytWlCpiVsY3Yjs8aDE8qe5OnWHcmYxykQIiLcrvXg241IXcCBSPDdz
         4q8g==
X-Forwarded-Encrypted: i=1; AL+hErERUbZgy+Bo4MHeYQKc7Kfs1EB+5dAQ3QBhJ8Hlu60ZDVBMyP4xyXabZdhz2xLAPfBIbDVRrB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KO0HK5nvHRMh9bE4h+fGeewGF3z1vzMv517OxbFHa1T21mn4s
	vjCbEW/3woDqZPdbrkA4asYDo9dwIUysswsZR4Jm5EoLH2EI64MSbyJk
X-Gm-Gg: AZFdTZfjr3zzr4tCqYEL+APwNlcsdXFHpecQKJTNThkiuj57bUgKSumB3ZVb0J3gqNs
	WpSEtRYl3Qx6Vb7qqi4Ybg9Zlrv/nCKqucPnGBuMAmu6z1T2VJd7SzHIl3+vR7WUxezwXL2RIb/
	MhAYaFxxwuy+uCdUnRKGWZRo4iyYR2Dlue3lAB3n4DvmItJnjnNmwYIvy6XbxM4lSIzSyUvJ+dc
	Jt2lnfD/XRsmpFrMonVPcMdBeKQsX0kZ1LmJx8a5S5Ra8ThpNMm3qBCEp2i8IbKgFK74Xb8JsOx
	ueiYrNUOdKRWLLlKmcOhKBtLQ3+1XCRQnMrV7Yv78lhI8sMRQX19DfY39Nq8syPXEaK85uew/74
	EBxW2NUY/2uphiu3lK5z3VhOaSdESPp1daFGlNpAVjTWUP41fv7CTw2bCUGI336WLLv0V7Uojq+
	vUmDbwzZXlB2KywLOxo4bUNYiRMw926yZ2SK3mwrZyVO+0Tsk40qJgwi6pwN1P922fS/c3gvpXR
	7QXlZgJ/cbQPZh52LI+tRaqaN0KoKQL4ZIBGh1cbQAtZHBpsJ+EsaPxWo7hQ5GOPVCQFnvtazDI
	XGvjlokQUNpk+HARLar6fO2o2Eh+BKkqVxa/60KB/leQjsWp
X-Received: by 2002:a05:693c:80ce:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-3856f254a24mr35770326eec.20.1796073905247;
        Mon, 30 Nov 2026 13:25:05 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm17843315eec.22.2026.11.30.13.25.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:25:04 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: configfs: fix OOB read on ext_prop type toggle
Date: Tue,  1 Dec 2026 02:54:59 +0530
Message-ID: <20261130212459.85640-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In ext_prop_type_store(), toggling the property type from BINARY to
UNICODE doubles data_len without reallocating the data buffer. When
ext_prop_data_show() subsequently reads data_len bytes from the
original buffer, it reads past the allocation into adjacent slab data,
leaking kernel heap contents to userspace via the configfs attribute
read interface.

Fix this by reallocating the data buffer with krealloc when the type
change requires a larger buffer. Zero-fill the newly allocated space to
prevent information leaks. The halving path (UNICODE to BINARY) is safe
as it reads fewer bytes than allocated.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/usb/gadget/configfs.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 51df6d1..1fcc010 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1311,9 +1311,24 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
 	    (type == USB_EXT_PROP_UNICODE ||
 	    type == USB_EXT_PROP_UNICODE_ENV ||
-	    type == USB_EXT_PROP_UNICODE_LINK))
+	    type == USB_EXT_PROP_UNICODE_LINK)) {
+		if (ext_prop->data) {
+			char *new_data;
+			size_t new_len = ext_prop->data_len << 1;
+
+			new_data = krealloc(ext_prop->data, new_len,
+					    GFP_KERNEL);
+			if (!new_data) {
+				if (desc->opts_mutex)
+					mutex_unlock(desc->opts_mutex);
+				return -ENOMEM;
+			}
+			memset(new_data + ext_prop->data_len, 0,
+			       ext_prop->data_len);
+			ext_prop->data = new_data;
+		}
 		ext_prop->data_len <<= 1;
-	else if ((ext_prop->type == USB_EXT_PROP_UNICODE ||
+	} else if ((ext_prop->type == USB_EXT_PROP_UNICODE ||
 		   ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
 		   ext_prop->type == USB_EXT_PROP_UNICODE_LINK) &&
 		   (type == USB_EXT_PROP_BINARY ||
-- 
2.43.0

