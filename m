Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873992;
	b=t8nNnnnR93fzBrRxnCaGpCjqVRQkHkB4O0bsdOXKDRiOIkHRT/7FTsPy/iGiTRsCLwqM
	 hIdHI0zS4B+L62BRH6QNLqNdT0tlinb04vsEOUW0X+0gxWq/scdFoP15lVMveimQFLob0
	 smfHJdWdqtI2I8mLLX57KOI6jx6PncfYzOVDY+XbhatIth/JvsrX4xQzC9wIsfKiHzEfA
	 jN2V+//3rMnrGDqnJya8EVfoDf3aaZ+I12WM/n9vI/N+GeiQXadls3AgjUMMgSo70b6pA
	 EgP19HocNI8Qd2Q7WgWBkm94YXvFYjdXiDfLE0FdvrXT5x7I7hIFTNfT6WgbvjONF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873992;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=UwlwCsWwvA5sLrTF20xxfQh9NliDO2HZV4GQMOc2hyM=;
	b=XeWBUwNmU9uT4lViS9la9+FKRmobYIJDB2c+XQZs1Yzyj4cByDcK3fjJ8x+TJICjtaMy
	 uLC02KGbSAod2r/kr4TkQW+5GhulryZOJ8L+p6s02ycBVb80wm1dp83iTU5NLPBRC56mh
	 aKiQ4wgw3s0c6IMDkas2vRoLqHIKiwmTXp3Pfh9V0jjIcsXrZ830LS/MQN9gSwgz7zrpB
	 mcmGLPYb/lJyD4Cq4iP9WnGRqj7NTpoB6aNux7ndYXNH4+tVQZ/D/Kv7hUkDU8hv3idsV
	 y2DNPJ670kR46bJ1FdYPdeJ/XAXq/NEE2GzLz6C8uwy0/99sHKosBrcDQHAmLA6Ek1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XX4bjmiH;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B413D606BA61
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B413D606BA61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XX4bjmiH
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f5a104417eso222955ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873991; x=1798478791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwlwCsWwvA5sLrTF20xxfQh9NliDO2HZV4GQMOc2hyM=;
        b=dnBN4yRBhuLG0SQlvHd5NPCJSsdPXBWkOe9dbAt/iun80Xt9u3MAdO3tnf0UZseOFF
         /OUVS/cTuehQwB39hyhHsBvpBF6HbDV4+a7FvjOUSSXTcfAA9I2nEL08N9gDoQpL1ZcN
         mNk3hsjV9fIboQaEBnqJQMtwcGdZRzP4Ci+ibOaLP0z7Zg0drVQkaeno2+Ufc59AmciC
         V6edlo5tRoJs2vOV0zOjDcEqX8kr4/L7E9obY89klj31EtO/gJYFqY5VwNhqu6btVkt/
         aO34vPPgb8F2RjcKA8r9InV/diQcldRrXddWCeNqaQ64FFnEIUGre2H5jnmYfwR904Xy
         yFwQ==
X-Forwarded-Encrypted: i=1; AL+hErG99NE230JZmWO9j8lEmGA28tdrO6bRB3YIVkmLEbIXnHZZADCSHpPLmWCjnrdzObkPjOzilFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxvFrN8Rp6JP1SX9oxv6bGTBjtZ/eMVwMnRPsqtcL+9oVrKKX1
	H1DKoN26n4ch4LoW4QExTMvM9SNdOcnpGt588cIMLScnBrtz1668cD834uP3uIwPl2TEwcbA7tK
	+NYWm3c3GPzl92KBZC1SlCOewtDpVsnTuWVslWjhw2CBz8iRIgD2/HBnLEJYOPsMgSBIAkYW6Lv
	TPQ7+dmWwwhBHSOjje7UJPjgsIBS9ac2P1nX7M06MgbYVRKat+cNIOaaXv/X9QwfvsgkK2QyV0V
	jkeSYa6u+aOkg==
X-Gm-Gg: AZFdTZfobR7Rd5sIdb1zwThehmLC0Eenwc557Mc7iNJM8rLHtP03HQfVP8sBUAoYeH8
	HKeBU5+x8eZqd7Ki+cdI2Ln2a+8YDEwmRVByrzqIAJUfGbc/7X3iZB8w8Btr3NnncIkG8KyC9vA
	7X6u3lCcKKAvUr32zWZnhoQPU+LrkE47DTyt3teq6wggMxDpyuDYv6ZbvbOKDVtbpJLuUBYX4W1
	Ug+Anukr+zGFXvh9NWgo4nqqxJtAElcSE6ChnSC4WnQBzuNV29vXqgMyQQOD5qEZrUIx1/6hhhP
	HyLkWTdtdRnGj3DTBdCOs5DYKnyLV2t0FI7MxmMoCFUsmMd3ksn+ETgKAwKKObu8blcp9QPdrjW
	hRkv6F+mdJV1EjUotFNs16kWFDtalWhgan4egXHH08//V+Voo8jb/bcgVUhITcqQnEg1N3VK6KG
	RQ0V+7XNeUHci0DfRUBEEJ2mh00AtrGePmys2ATniWmDh8t/2NY18=
X-Received: by 2002:a17:902:e88f:b0:2f4:dceb:d726 with SMTP id d9443c01a7336-2f7654c6e42mr4310345ad.11.1797873991102;
        Mon, 21 Dec 2026 09:26:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f71b76e61csm2389045ad.32.2026.12.21.09.26.30
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9cf1534eso294916eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873990; x=1798478790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwlwCsWwvA5sLrTF20xxfQh9NliDO2HZV4GQMOc2hyM=;
        b=XX4bjmiHmElOiSAzETqYQzaFssPrEJTxKwlPoiqyptmZRt9HNKUqgYtsSO5Zeeczgl
         I0QU4yDj8PO8HtVADJYgM95ZgyrmorUbHKVPx3CJ4jIXKrCuYfTCp87KyUTCuZBYQSb7
         C1fERNGZBj87F/FpnlAX2V79iAXl/3fwh1Mp4=
X-Forwarded-Encrypted: i=1; AL+hErHbjEaAmOImGvuADE4nDsfNQGj8mO71+iI8MC1niHeoYt191nPdbh1oRDII6XCYblaKzxkjp+0=@vger.kernel.org
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr558242c88.11.1797873989341;
        Mon, 21 Dec 2026 09:26:29 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr558186c88.11.1797873988623;
        Mon, 21 Dec 2026 09:26:28 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:28 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 04/12] scsi: megaraid_sas: clamp SR-IOV VF affiliation memcpy to buffer size
Date: Tue, 22 Dec 2026 07:04:52 +0530
Message-ID: <20261222013500.1464892-5-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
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

The SR-IOV VF affiliation response is copied into a fixed-size buffer
using a firmware-supplied size field without checking it against the
buffer's capacity, so an oversized report overflows the buffer.

Clamp the copy length to the buffer size.

Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 78428929db23..17fbfacd68db 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -2627,10 +2627,13 @@ static int megasas_get_ld_vf_affiliation_12(struct megasas_instance *instance,
 	}
 out:
 	if (doscan) {
+		u32 copy_sz = min_t(u32, new_affiliation->size,
+				(MAX_LOGICAL_DRIVES + 1) *
+				sizeof(struct MR_LD_VF_AFFILIATION));
+
 		dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
 		       "affiliation for scsi%d\n", instance->host->host_no);
-		memcpy(instance->vf_affiliation, new_affiliation,
-		       new_affiliation->size);
+		memcpy(instance->vf_affiliation, new_affiliation, copy_sz);
 		retval = 1;
 	}
 
