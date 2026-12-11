Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964998;
	b=py2EE9P5Xli6t++TI7cTJJpVUX38OGgQTBfwcIm1AEtb1Uq4bojKrVMi2ZADZA/A1vug
	 DWncbKBUClPZw27E5QE69oJv6yr7+BdKtWG2NBw7QclGjA45l0DJCYw7MURuQk5CAYhav
	 li4EGGAirxOcRSZF1JeyanBECVuWmULxkrB+CSn/kFZSNn0LRd5qhThxIQIazdWPOkbHn
	 Ikl0VGUoAwNRRmRrujIuBFS7I0PtIAyom8A32n2Ay1hq03A/FNQVzy/18fujDMN2yeKL4
	 HV8mvez8I9a/LHYS5599QeUF4kc7OSJoV9n8ZE9PXR2vb/tN7F/JcaaWCEWaZt8Uqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
	b=A3RA1LrdoIKSj4xXNsYIIPQScIGGO0A+ijF6aEhCvGE7KQunT4qsqcqZmZNj3jvmWGvw
	 Tpji1Og+PtN7EXjZzeOu0FZly4iv7A8CBCSitzvAiUzDoeZplrSSwA7Xg8a4qciLEMNne
	 ZCaxFTbY2i3RZob4hYFCesl9ckH8Yus/LPf4ZWGMri07OdFCqPFFX3WJF6NkjZIciRKuC
	 2w+A2MWshOata6znELTGT51M2S6cCRP/WDON0m3sfE/CXUP/Vu9UbZ60G9Cur6r+WpCWH
	 JZxZhahvzqALTk5u6zxcYOQ6acVOJiG/HyD0ucofnfdhvq2PMSIqd1OBkFi9cIrWLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDJRmxHh;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73E7606A334
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73E7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDJRmxHh
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so3555285ad.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964996; x=1797569796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
        b=XDJRmxHh0lvlNXiLuntA76kNiU+eVtDc/kJ7vIMYI3lhLkcUDLtRHJs51IFFZKmsgv
         AoViLK09qC0lxsc6qss2z2lQ5DNiW6l1QqzWp9Su5sTuH8DnNxPnprs60KnTBtcH6fv0
         wEjo/Vxr2Ev7G7Eg/M3r5Dyz081ZLB1scEcektJ3g5hy4cwCHfpJQAjrU2Lk53kmPiJH
         aLUhWDQHITQsTIyXSPvYfFqd6c8vE5l/ZZBiFi287CFytZ/Dl6Szo2tHb5P9fbrOQ07D
         DBmybxI+AwvO+acOdfojbmy7007LrPFmgCn+B+YJHNN+sm4jPQXUHQPB+Yxmt1b6ElIm
         KJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964996; x=1797569796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
        b=k8EK/djorTFdKTHZue+/qfkpv5IBNYAJ9Rr5jlzn8baWusXs4hqmkdm3pkJz7hkcfD
         bxKrRSNMEQ7V+nuScIYKe1G57HDq5Jv0rREncgBKwhDx9RSGGvySfUTeNSOPeACrePz1
         JkpC4mcFvrP+trAd+yXVv3UtfUFiPB+Wv/OhRRHDAMt4r+awzvhw+TCdRlKPIVkvJhez
         9215sWT/PiPfcRnCZgDZoyC1lfeqLmfBZF7G7hhVB16gtabuqQDnzfiQUHSQtaZgXhrY
         xaApxIH9WUeRN2Swu2UL/sZQ11Oqrg/UvcZ9i0HlFT3RnWzMLCYvvylXcxB/6/NfwlLz
         Wg0Q==
X-Forwarded-Encrypted: i=1; AL+hErFRtSGfQA6WIEH7cXL401VZQZRDAFVU6057Z/2jeugJ0tbZAWnCV/0LqWMH1Cm656fEODQpF5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/30cUu4Eo7N0gzvKQpI6byrEGe0BlHFVqIt12ZkIVrWo/NhUV6
	2TdEiXurK7Tw0TudWuRZbP6trDJ2fF/PEQDJ8ZgZCYB4GdSWSq2Nalma
X-Gm-Gg: AZFdTZcV1lwt8So8e0NW1gSlepxGxThkqjAuJFohloL/F84xgPtUj8fYV7053gQFzPd
	C08v1ny5ELb9K7hDLaU96qDq0u88jsuEgjV2HvnL8XAoFDU6oQb+ObJvE6tVOAcn0BAhZR1Fas7
	pVAwzNBoaY3wvu//N+W5pbqxraTBSzvFx2dkTKRIOAW+yJQwC4wDqqRCSRTXCBTUEP34wtqCMEq
	Dw1TJxBnA4kNTN7WaixSGYDGCUq1d1zqMKXFxT1hzPhaiWB5aG7Lh6BhoW7QcauWB2xdWpriwhI
	S9HDUBOP0fqkWArgrHih6PgSiVUZmp+Vq2ON285h58WvlyKYwjBMLsI7Ydt+BV5GIOIxekCUvcE
	mrEEbi9hlcRSVc5lRBFHxmudkwTssC8pzFTbPX0r6YR4TBhYmYKXYn0dIYiayandhDKBsX7aQC4
	ScXm4vnFqjzU8F9jYY+GN8XaSPea14atWKtocOaTFX0EBCASEGtR/wD7wC8osyQhcqZxUcTXrGN
	Ygdke8r/KkUakyXds4C3FOlltZph1k0jQIA+MfVkldwFQU4xAjU0nuZw/h0d1uf3nU66h9xWUwW
	dWklU+lPDLywcY+LodGsQthaLZgN6ocCzj+j12ozRwGqzeEowJPlH1DZoWHO1/SjrRBOLRAy7kR
	8lZsayLm+mmd1fYksOh0hYeyrtd540kJzEA/n49PG
X-Received: by 2002:a05:6a20:244a:b0:416:8d42:357b with SMTP id adf61e73a8af0-41f2ba4a7cbmr1662099637.0.1796964996019;
        Thu, 10 Dec 2026 20:56:36 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c5b8casm619627a12.8.2026.12.10.20.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:56:35 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Yingjie Wang <x-professor@outlook.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: configfs: update ext_prop_len on property type change
Date: Fri, 11 Dec 2026 04:55:58 +0000
Message-ID: <20261211045558.71072-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ext_prop_type_store() doubles or halves ext_prop->data_len when a
property changes between a binary and a Unicode type, but leaves the
interface total in desc->ext_prop_len as it was.  ext_prop_data_store()
and ext_prop_drop() later subtract the new data_len, so the total no
longer matches the properties and can go negative.  len_ext_prop()
returns it as the dwLength of the extended properties descriptor.

For example, writing type 3, 100 bytes of data, type 1 and then "hello"
to a new property first leaves dwLength 100 bytes short and then makes
the host read dwLength 4294967259 for a 63-byte descriptor.

Update desc->ext_prop_len around the data_len change, as
ext_prop_data_store() already does.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/usb/gadget/configfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index f3c03586cf1b..8ed43d8bc7f6 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1304,6 +1304,7 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	if (desc->opts_mutex)
 		mutex_lock(desc->opts_mutex);
 
+	desc->ext_prop_len -= ext_prop->data_len;
 	if ((ext_prop->type == USB_EXT_PROP_BINARY ||
 	    ext_prop->type == USB_EXT_PROP_LE32 ||
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
@@ -1318,6 +1319,7 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 		   type == USB_EXT_PROP_LE32 ||
 		   type == USB_EXT_PROP_BE32))
 		ext_prop->data_len >>= 1;
+	desc->ext_prop_len += ext_prop->data_len;
 	ext_prop->type = type;
 
 	if (desc->opts_mutex)

base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
-- 
2.43.0

