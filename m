Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020748;
	b=EE2Lbn2WTYxFPoazLFAwEI78hr8+/zOe5v3ffLboZQEMrba95psmY6Q32aVhBhYh4B9v
	 nvbrML6muCFqQpWa5y1tZ6aNkGcTMNIPtAt1CTtZg3cM7rRXSBokzN1Ih/KXwHXHPIrKy
	 50L5tKs9oUL/HskbnBzUjAzYrKLW0/hVJ0+wQuS77s8OojycVVltQJZJVcGlUfwAc/oGZ
	 /qw0icZtOcfkg8aizm168llrOetz8/xXZF4Gsdh0Sp69TR4WZilAzKbSLo7jUBDXfpSTc
	 6GVL2Q+xJVwEngMGEpau+iZxSAFelp3LtSyI6W08H5tTGp1NLU0SXXLU5Dxvdy/645A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020748;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TYgfMEl9SN1rsJtyUMFTKRmls/1+1tiCpXXeKl20GK0=;
	b=VtvCH07OIiF0BDwSp2knWdBsNdAYHRQdhIJghIR4fYebRnKZDN6EJgWSYG3FPCG9YDCb
	 lBJh/Oys0d/pgvLZoMyJkRDVmysLUF3FyNCn4j4ae8NSNhq4O866j/nBc9jGmzoFNkqnQ
	 sM6L7SnXfg45PHQZL6WE4KuyMgcDpm+S3WdrEb/xXL5/7BWNQqun5/NIW2iuNRHW2H212
	 tNPe5o6tQR733nSb5ySrmfG6bTEBmB34/GbwJDIbcZaUsotfYC58SyiAAoBtmKSh5rd1X
	 A6s52YHi7pExg7uQyk7ORtRVcJF8WUrWr/lSD8LVbN56iiJi3F0u5FN+iXnaGvMrVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P17E71ZX;
	arc=none smtp.remote-ip=209.85.217.97
Received: from mail-vs1-f97.google.com (mail-vs1-f97.google.com [209.85.217.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CA3606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P17E71ZX
Received: by mail-vs1-f97.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso434491137.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020747; x=1798625547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYgfMEl9SN1rsJtyUMFTKRmls/1+1tiCpXXeKl20GK0=;
        b=ymLl/oBxOZG1TgNe7BrJQ8w94JbnC4cELRGOeFnOph7NeFRT9KLQWVyNEkCrTI/gjl
         rCKi1TUqaBN2C4yv92XzuObaYDdi+PyGqCkyjf4UlWET0xe7jM0ElOLfNpQHCCSN+sxX
         p8dEaB2fGJWBADl9yhMORW2kf1eJEiGtUW1w9/u7G+tViMrn8/8HTjDatKru88ksD64+
         vYydkrshbLeth2v9HEhCRFlkXncSrrbmVvj/H/YwZz5AnDZM0j90Tg0h1hwv/vI9UK+5
         U/WkDA8/mlkx2DjRI0X/ZzRwSSmwHGAKVlpkuaZDwjLRhoHyN7u3Rw4r+Q4CnIqxpqSg
         RtSw==
X-Forwarded-Encrypted: i=1; AL+hErFN0DwEqyx0PAao1jHERMz8ZCGriEsxXKonadfTbjLvK+7ixVhN2o2kMkgRNRXruW39sKk0Eqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHayCEP1I9RgMQXMZ5tf8GAoqb5GLr+EnVQBHhR4TXJTWFqKISg
	Y8F2wPv08/rYUnvOsCryfe1WXePjJGPu4hZcfL1RFdeFOAznNDlVjbooZDY4Jzi+iz6Y4mMqV8a
	FvBpnUlqB6L0tpUo1ePUL0MxsDDtzL/VEBtgJcsjKk3xY9jb3GbO4zdNiaIuO77jwnMYqwF/22a
	GCcy5vcLcYz0UCQWkL7qv3pM3kTcoNkeRdT4Wcw/CRsK+S4colnNbo+aXEdmUVPsjKKpb8P5R2a
	xAfweenXxBkDQ==
X-Gm-Gg: AZFdTZdLkEAGQYZ/pFQgt3YzYF5fJDBpPyXIZz9wEbo3zCmwIUfdgRB121L3oRduXrR
	/1JwzgaIb1MaDJF1o4qMUomRa040O8XJt+CBmPXDJlj/jzxjxkUF0kpKCZVl/3zD9kLYuaiGp7v
	M3Mxre6+UZ2EIHq/DjfxTv1NSIg3LWquaEiJXHrywM4JynsMkFp2FTJlIi3rd/dUGUwzACE1PH5
	yWEcFi0yusi4AdodBWrlE0xGam/d0iGkSUEe6DrPaCJSAOhDj0lRUPUXlV1tfiHPYxVSnoR2whG
	4jlfrXM+QmsnT0WJN5jYfvGhebWO1keHtO0uAIhM8VphEACKCH8hPAF3XXDndiDEM0OqMfqQLHX
	GlM8QNuNRxyoUdMV2elQ/OOPJQudsJxu8sgnePogzdionjjXxU0RSNV9SDYcUkNs6gr5YqMKrXh
	WprKAVuUZbKY2hXb+pxNheuxlkcv8r3Awih+izHRlrTYTq2jOkAjo=
X-Received: by 2002:a05:6102:3f46:b0:7dd:783a:8d09 with SMTP id ada2fe7eead31-7ddbfe5c5a2mr1630282137.3.1798020746753;
        Wed, 23 Dec 2026 02:12:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a35925b9c3sm647802241.9.2026.12.23.02.12.26
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f59742e5d1so16652195ad.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020745; x=1798625545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYgfMEl9SN1rsJtyUMFTKRmls/1+1tiCpXXeKl20GK0=;
        b=P17E71ZX4tAYCDjT4h+zBuMDNqt1o3jgiJqazmCmgoJfXXnWyC+pE68B47eHX5cLB2
         R64+ZgAXwx63r9Urm8CGmqdzasmIMrk37BN5dbE76zuE0jSS3h/OqEXUDqT4PUTrtiJ5
         RUPIXXf9jx4fpVUtFik2NTN8LvYf398DlevIg=
X-Forwarded-Encrypted: i=1; AL+hErEazO5T9cFW4cAoMATwns/Nw5ezCX6GWtSIR4zW8iv81EctzwkFM1vxHE35U4lLxZ9iIhdpJTU=@vger.kernel.org
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr52078145ad.39.1798020745622;
        Wed, 23 Dec 2026 02:12:25 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr52077905ad.39.1798020745096;
        Wed, 23 Dec 2026 02:12:25 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:24 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 04/12] scsi: megaraid_sas: validate SR-IOV VF affiliation size before copying
Date: Wed, 23 Dec 2026 23:52:08 +0530
Message-ID: <20261223182216.16251-5-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The SR-IOV VF affiliation response is parsed and then copied into a
fixed-size buffer using a firmware-supplied size and entry count,
without checking them against the buffer's capacity, so an oversized
report overflows the buffer.

Reject a response whose size or LD count exceeds what the buffer can
hold, and request a rescan instead, as is done when the DCMD fails.
Copy the validated response and zero the remainder of the buffer so no
stale entries from a previous, larger response are left behind.

Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Reject a response whose size or ldCount exceeds the buffer instead
   of clamping the copy, so a truncated map with an unclamped size or
   ldCount is never stored. Zero the rest of the buffer after the copy.

 drivers/scsi/megaraid/megaraid_sas_base.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index b88ee4daef48..7b5e3f196116 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -2560,6 +2560,17 @@ static int megasas_get_ld_vf_affiliation_12(struct megasas_instance *instance,
 	}
 
 	if (!initial) {
+		if (new_affiliation->size > (MAX_LOGICAL_DRIVES + 1) *
+					    sizeof(struct MR_LD_VF_AFFILIATION) ||
+		    new_affiliation->ldCount > MAX_LOGICAL_DRIVES) {
+			dev_warn_ratelimited(&instance->pdev->dev,
+					     "SR-IOV: Invalid LD/VF affiliation (size %u, ldCount %u) for scsi%d\n",
+					     new_affiliation->size,
+					     new_affiliation->ldCount,
+					     instance->host->host_no);
+			retval = 1;
+			goto out;
+		}
 		if (!new_affiliation->ldCount) {
 			dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
 			       "affiliation for passive path for scsi%d\n",
@@ -2627,10 +2638,16 @@ static int megasas_get_ld_vf_affiliation_12(struct megasas_instance *instance,
 	}
 out:
 	if (doscan) {
+		u32 buf_sz = (MAX_LOGICAL_DRIVES + 1) *
+			     sizeof(struct MR_LD_VF_AFFILIATION);
+
 		dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
 		       "affiliation for scsi%d\n", instance->host->host_no);
+		/* new_affiliation->size was validated against buf_sz above */
 		memcpy(instance->vf_affiliation, new_affiliation,
 		       new_affiliation->size);
+		memset((u8 *)instance->vf_affiliation + new_affiliation->size,
+		       0, buf_sz - new_affiliation->size);
 		retval = 1;
 	}
 
-- 
2.52.1

