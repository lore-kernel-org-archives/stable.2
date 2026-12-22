Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972371;
	b=2gtgp3cJxKbkbBUaBRPZMmoLcGMul3bHZ8LhZ6EN3gpkK/fDIbkrNxc/sEIfoNccnCv3
	 PkgALlkU1GdXFnGjlR9JnUlCDrMG/B52gWv1j2/pvAz+F7el5t0NDY/XUUer4Ir7rH3D2
	 W768Xzyic5J0Poh+JHPNxe6YXBUdnNtnAZ5eeejhtzYrUCC1m+T9m4Rt6RrTwqg3AR+nr
	 T0wOdQBJUXCvSYtbS/EsCGnPCb2Go8N2yvAMqFTNFjHAn77/lCnuweOEBmnNVBiZJTnU4
	 SRSCyDrFj5pWpsY3tZOV78dpnE0H2hS+P+rSqcPHNY8IyiINrGIyeKzuoY/SbvF2VUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
	b=SbVZrmqOlm6eYiBUfFcaLlLUaRvnlADkVs5Q05lac8AgdOxRHp09dyI3bFtBqB/0nfFA
	 gM6DkZHIIpG2kpNzTm+PIZ3hydxKTEf2h+lDs4qdp7b99qaiuNOcLr/vxsdJMZX1bndCZ
	 FcZZcAQs1N2WckOcv6KGScaQH2RyXvg28LpLoRkuekxq/zBMy3NywVkVhOj4MoCUMhbk6
	 F93QytvKpdQbxTd1UCZ9izULL/7j/2R1Z7KMSMqhD1vuKAj+F+LWGusI3lvPiQ20d3pdo
	 uWQzjXh9JjQgTjJXHtEiX2r0cqacFP0aL/qKZ067WXESiJ2fJPDQt7rLsvFv4u/Lsow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ijnDQT/n";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BE5606A33D
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BE5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijnDQT/n
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b586179dso680541a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972370; x=1798577170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=ijnDQT/nbcl6oiU3K+zWpXCAnsUnliw4C4QrNtjm2Xj6z69Jh45fGTChmx2BQOwUcH
         n+arcXRi0kKyY1bZtp+VJ7arCVTMXUtRA03vx0jhGF/wEmTLZY4XsntYX8IlP/Fm6rho
         EjqJM+JSyPRzjHhDyfWi9gVPq3I/QbKP4fwpYJjoxcD2xEXzQKmPXuex+MQ6yptbqVnW
         PYemxxeenJlOknchVOKC6YZf/P1mFsivI4gyX3/kRBsaVROzExnA/Dw/xUsX8eGbIs2f
         cldMzSAg6WhohyT/1FnWTEtGqWUGJz3fKZlpPiVsh6XWFX8E6zv+slXIVd49LSy8QWOV
         AZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972370; x=1798577170;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=WLQ8nllrqfgndtDA14cRqOjBhvR8ooFfSbpmA5AuOClhYtYwUCxJsuRI/ubW9bFLRg
         uMF79HDY4RUx5gEhABMeTiB2SEGo2mCNQ1Uw3GuGanHNTDYJbmBwP8n9LrNnNnHtwhiU
         3HeDxYgkzs2mk5F2QibUTQSvY5CXCqxVJZD3GJZvoGOJ2zvvlfIhIBQG3LjEyrp31BuZ
         Y2NwG9Ofx4ciFbWH5FOx86e84Yb6PgJhuV+DKEPPXDfYJQrBqtqq/MRA1WtPWTXHIBS/
         WnumYnEtcYosXQfQ7xkbpkY7wD2zSUmmyaoariNSa/m87G6xz2kvZoyqlVmzGpR8T+mz
         cOUA==
X-Forwarded-Encrypted: i=1; AL+hErFNLGItW4SnR/VWYD393h/1ScwnJD57UN47UBq7oCf9y1kUAjCVaUPXCgkrvDT48YjwrTkFwW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9+tohwK44dAqpG1vPwFzjJUPXfeGJ4EtwT70HEY1vfezj9hfp
	pCEvdlkBouG2epTjRK2a3u4qgnDivjGZKy548+cOToezFKn02mbjcGn8HLAgfJSu024MpQ==
X-Gm-Gg: AZFdTZeIBuV/vYciB1o1vgonr24iJ5Ri+T20TWEWS1CIAMYqMhZKSYGNBSrA7KFkusf
	CpBwB1O/DlU0RO1v2cTREk8tUArX43PzW7ShFqZzxuP8hURuh3ngw3UpjUe8TODvktqX2/ga8hS
	JjK20MzJgCPcuEV2/q0Faet+kbWMmaUloDQrGcARNw1q915155+pHvqga2qOCwOOy/SftClLx90
	3GdLMV46Xp8UM5rpaSrJrnQo2OgvdNgQ6swd/lkDlZncJ/x/AtVvnbIm3OTxfOS/khnbFAR23nh
	jJbco02+GMoQgvIMyMkrEApJ+tQtqLCTHejj8slEW+VPwnWNgV+2haT64saQ2ibPKk4WbhfNguL
	JpQBdm9OYm/BC0AAYKFeGrD9tznXL+yH1LfappI5ypYwl2VjF5wtVB3xOde5o0k8fvMqUr2RIUd
	xAg/leseZ2/uoWnZyDUOzeb/oD3c/G96KB+/2jXcqjYJe0pUqUqk1bvZpzHfYHti1QD83rdoAWp
	ZfOTMZmTqi2sWP8ssfJkMq95RDINjtAoZw2tERxeRlxHu6fsECWtaBxO6dh/9QYiE55Ot+Hyfak
	niR2BPlAd5Y03rjjYHOqr9yHsmw4fXFRTT9zRET7dsnPqD+Q8wpKg4OB400Dd8uJkfh7rnM75n3
	VMilN3bVyUd1raRN+AdVza8HlmbeQW4OBS17IVbs=
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr2088417a91.4.1797972370291;
        Tue, 22 Dec 2026 12:46:10 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm17271962a91.12.2026.12.22.12.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:09 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Report INSUFFICIENT REGISTRATION RESOURCES sense
Date: Tue, 22 Dec 2026 17:45:06 -0300
Message-ID: <3a55c949-fc4d-4059-bcb1-0e1299eb3858@gmail.com>
In-Reply-To: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
References: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION
RESOURCES") made the PERSISTENT RESERVE OUT registration paths return
TCM_INSUFFICIENT_REGISTRATION_RESOURCES and added an entry for it to
sense_info_table[] (ILLEGAL REQUEST, ASC/ASCQ 55h/04h), but it did not
add the new reason to the switch in transport_generic_request_failure().

The reason therefore takes the default branch, which logs "Unknown
transport error for CDB 0x5f: 29" and replaces it with
TCM_UNSUPPORTED_SCSI_OPCODE. A REGISTER, REGISTER AND IGNORE EXISTING
KEY or REGISTER AND MOVE that fails for lack of resources completes with
ILLEGAL REQUEST / INVALID COMMAND OPERATION CODE, telling the initiator
that PERSISTENT RESERVE OUT is not supported at all. Before that commit
these paths returned reasons that were in the switch.

Add the reason to the list of sense reasons that are sent as is.

Fixes: 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION RESOURCES")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_transport.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..1d83388953 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2129,6 +2129,7 @@ void transport_generic_request_failure(struct se_cmd *cmd,
 	case TCM_ALUA_TG_PT_UNAVAILABLE:
 	case TCM_ALUA_STATE_TRANSITION:
 	case TCM_ALUA_OFFLINE:
+	case TCM_INSUFFICIENT_REGISTRATION_RESOURCES:
 		break;
 	case TCM_OUT_OF_RESOURCES:
 		cmd->scsi_status = SAM_STAT_TASK_SET_FULL;
-- 
2.55.0

