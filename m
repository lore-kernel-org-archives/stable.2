Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272014;
	b=I8Elofv3mP7nzUeyCsbzBvXShhtc4dBjD9D+FZTPJaCg/ORxSVWB03q7/p0vIseBDE8R
	 rqotLJy568NlZVkzSD5UY8L93YrcYd3E62Dbfk3mli5zKsLbW/pBBsyYnSSoFVr90Fvlo
	 i60UwfKjnMRjXf2OXqZvSZZkfF16M0wW/s+cXIWoUb0LhQus40y2wPDf90OPLzkxvpHoU
	 ITSE64p0CuhsCBdBeL//6/JEp+a7FVU3hFaSG1bk+5RMniMbCZs3qQy9yIuIzNzEhJrAQ
	 puCk1DUZRIYJqACk+c66tBltFqQDusMW9SL6HuqQ88C25WZXyr0SAbw9nbAlCi+Ey8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=H7HpPQAI+09rYQ0Y2WWox7T904lSx38EoNgqi8fhVEA=;
	b=d+QLbhSBa5VNU0di/zmlLUZLA0WLwdzsTf5sAfmBGLJzoaQ3B8dYRyfSg7xRCjp87bCc
	 GSQju7hGLZk5rqn2UC2vADtTC4FunkyO1wEWfuCqqqGMt1ycEMbKZ+qurhz8e0m1Ll104
	 zgSp7l/Jwz8uno8vRZghtbY6E55vW+98L2rpwgksCbZSg6Z9MxC/pZQn9cA0skGGDpqWq
	 LWOR8UtGRypS/+oOOqxMKW129InW+36QxLt6s0HJVCjkvZD644nTsS0Ujv32f3WQv/uxI
	 91QxHCk8n1YpekTZYlEDWeNrCAa+zRv3ferL73AwjS4z3FqRkRoT5T3nLjiIxmGkCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NHAZhkrW;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336C1606A334
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336C1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NHAZhkrW
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3be03de8so272915eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272012; x=1797876812; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7HpPQAI+09rYQ0Y2WWox7T904lSx38EoNgqi8fhVEA=;
        b=NHAZhkrWLJIzyDmnfKdPdc/GF3aaqAewvaxxxKfV+h0Ry2LLGO9gISkgA4bQCMI/OB
         qu/GFGLgloeWeizZHzCC3y4Cpa6IKASFMPQ9AT/55i5vtwkggpIB67D0yBxGpEa2ENos
         JK/LkAe9TOR3JTV1CAhYHmNoUZQ6GjpHLSm6c9Qt20Ux4p0X2BqL/bGXoIjNiInWAtQD
         3m97Y1NanYTFJBbNLVYKONaQ7q8p4agwH3WxshzSQoD2PMxTGTyykIavwdue+N6+e8+i
         mazmhRbxA8oqAbEHo68uBHHBITTLt6D4nBWVQDQxQ9myqx2DdG1CRbO2cwVPont2trgo
         B/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272012; x=1797876812;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7HpPQAI+09rYQ0Y2WWox7T904lSx38EoNgqi8fhVEA=;
        b=StJ3f3lN2V1UrU4R4ynAuA/f1CMn38r6xNRYn7n1MdlF3Erljd4sejfhforo8yTVs3
         n+Qujbd71toI9j64MYRyyaeieE78lFbqCP3m84zEUYyo4TytVuzkKf7SonHmkYkZs5rk
         06kEd0ZuJ/BdKLdcSLimOql4a9wk4VLyySB+FaySIXhrWDP+qyVqfX2nOtJkpnsl28tO
         Vwnhhur7TkqcNEmPH+ssi1CDlNAZEwnEhhZpWlLX2ZGQAeZ762mSCIW9pejrfIyqraOJ
         OxGOjp4UHZF7IEZ8HTkiNL9C5G2qxfo5VBVbQtnOtYMfWtbbJs/YKzuDfUPmvi8VL8A/
         Zq8A==
X-Forwarded-Encrypted: i=1; AL+hErF4IUvEM1lTIj+yRNh1Gk0z/wC3szC7U+Xr49fCCnSF6u1htYVo+SHZgqOEtMXIDb9mg26gl10=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ7BJxwIh8zJsqQSsmevDhYlK/5icrSRbvl694zEzwiADnw63R
	rIzZFT2Kt4FnDLuhGMLFGoUXd/qeSvBXn36hWeyV5XzYqeVE6pBsjPGP6JvjLuNLSfBQu8tvxde
	aXFM5hpb5oA==
X-Received: from dyblf44.prod.google.com ([2002:a05:7301:a2c:b0:383:2afa:b742])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2153:b0:387:4332:d3d1
 with SMTP id 5a478bee46e88-389fc99044bmr9278576eec.41.1797272012056; Mon, 14
 Dec 2026 10:13:32 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:23 -0800
In-Reply-To: <20261214181323.531178-1-irogers@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214181323.531178-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181323.531178-3-irogers@google.com>
Subject: [PATCH 2/2] scsi: libfc: Include FDMI-2 attribute headers in
 fc_ct_ms_fill() length
From: Ian Rogers <irogers@google.com>
To: Hannes Reinecke <hare@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In fc_ct_ms_fill(), `len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN)`
is computed before the `if (fc_host->fdmi_version == FDMI_V2)` block
that adds 7 HBA attributes (RHBA) or 10 port attributes (RPA) to
`numattrs`. Unlike fc_lport_enter_ms() in fc_lport.c, which adds the
attribute header bytes after the `FDMI_V2` check, fc_ct_ms_fill() passes
a length that is 28 bytes (RHBA) or 40 bytes (RPA) too short to
fc_ct_hdr_fill(), leaving the last 28 (RHBA) or 40 (RPA) bytes of the
frame payload unzeroed (which for RHBA V2 includes string attributes
whose trailing bytes are not cleared by fc_ct_ms_fill_attr() when
empty).

Move `len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);` after the
`FDMI_V2` block in both `FC_FDMI_RHBA` and `FC_FDMI_RPA`, matching
fc_lport_enter_ms().

Fixes: 82897fefab68 ("scsi: libfc: Add FDMI-2 attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by code inspection while auditing the GCC 15.2 -Wstringop-overflow
warning in fc_encode.h; Gemini helped audit the issue and draft the
patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
driving fc_lport_enter_ms() + fc_ct_ms_fill() on an 0xAA-poisoned frame
buffer: before the patch, RHBA v2 left 12 unzeroed 0xAA bytes inside the
outgoing payload; after the patch, zero 0xAA bytes remain across all
four RHBA/RPA v1/v2 cases.

 drivers/scsi/libfc/fc_encode.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/libfc/fc_encode.h b/drivers/scsi/libfc/fc_encode.h
index b87e15622b1e..babc33ef1dcd 100644
--- a/drivers/scsi/libfc/fc_encode.h
+++ b/drivers/scsi/libfc/fc_encode.h
@@ -200,7 +200,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
 	case FC_FDMI_RHBA:
 		numattrs = 11;
 		len = sizeof(struct fc_fdmi_rhba);
-		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
 		len += FC_FDMI_HBA_ATTR_NODENAME_LEN;
 		len += FC_FDMI_HBA_ATTR_MANUFACTURER_LEN;
 		len += FC_FDMI_HBA_ATTR_SERIALNUMBER_LEN;
@@ -224,6 +223,8 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
 			len += FC_FDMI_HBA_ATTR_VENDORIDENTIFIER_LEN;
 		}
 
+		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
+
 		ct = fc_ct_hdr_fill(fp, op, len, FC_FST_MGMT,
 				FC_FDMI_SUBTYPE);
 
@@ -456,7 +457,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
 	case FC_FDMI_RPA:
 		numattrs = 6;
 		len = sizeof(struct fc_fdmi_rpa);
-		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
 		len += FC_FDMI_PORT_ATTR_FC4TYPES_LEN;
 		len += FC_FDMI_PORT_ATTR_SUPPORTEDSPEED_LEN;
 		len += FC_FDMI_PORT_ATTR_CURRENTPORTSPEED_LEN;
@@ -464,7 +464,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
 		len += FC_FDMI_PORT_ATTR_OSDEVICENAME_LEN;
 		len += FC_FDMI_PORT_ATTR_HOSTNAME_LEN;
 
-
 		if (fc_host->fdmi_version == FDMI_V2) {
 			numattrs += 10;
 
@@ -478,9 +477,10 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
 			len += FC_FDMI_PORT_ATTR_PORTSTATE_LEN;
 			len += FC_FDMI_PORT_ATTR_DISCOVEREDPORTS_LEN;
 			len += FC_FDMI_PORT_ATTR_PORTID_LEN;
-
 		}
 
+		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
+
 		ct = fc_ct_hdr_fill(fp, op, len, FC_FST_MGMT,
 				    FC_FDMI_SUBTYPE);
 
-- 
2.56.1.987.g2ec0ab4260-goog

