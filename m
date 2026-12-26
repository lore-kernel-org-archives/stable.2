Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245599;
	b=IO0Tj7BcBEhvk9iIc4nxQStnBBpQngLRe/HUT+dvkcFOnExppnfqCUNNmfHcM92jJYlC
	 Gabl1n1U6siCvv8AW0EHZmsp2N4QvPaHIJiQPRVNtoVQFvt+5jN6ZrJxjDSbBk0wG9WKY
	 aNCMvSeg0V2JAZE8iz7R//swDnLWnpFr3xui9YK/ybU3UhZ9K4WxUP+Ka+w1T76ZGWWPr
	 HSxYsMpeR+vNKoCtsmx0TwV3W7YGaOy+bVz/S4mi8bHUBq4yRiEdjsHqRWj8CAmTD3MH2
	 EyLjrqRTIaKycJXlSSO7WomGOmYG6Fv0QUVoj1zBvT03N/JneIWBwIbUBPfD/5f5VUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
	b=Kd/FdkURBgZzg8+QMIV6IkMD6yPH+6Obd+s65pTYrmHkfVIh4WGSsYpX3h+/UuR5Aopu
	 knG5SAVrxxndzFR1wMfThgBLcRyI90K2u1L2ewPNZto3Gmp42LPQEjw7vVp689wg/Kz6R
	 EECRpE3u/1d+EWaaZZgkWvC8gPrvSF6Rqvvo8DXtNnWE67MetjvNTtJAeNGMO9aXcYHA1
	 sNUJskHTl4ddZsNwTP8fuit9JCBUKEBql/ogsy2JXggjqdAHEPPOaRqUfNFla2IBJ7M7Y
	 jql3vhj8CAmo17KUxYy+i6CLGg7asjUz/lKhT75h5a4SzB4SsysaQprk5s1Hzy3HFcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2C6606A322
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5353861c88.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245598; x=1798850398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=XjgWnQHZEUzwNLvb8w/00pdatRjlaoJMkJnZHpYFSyIZ5oHujJEd4ZfjBYIm1/+jLb
         bIFxwmT61S8ibC0QENk3OoyvSReV/LUP+Pa5905wKzmNbyy49yQNr4SpEAXM8gbXujuJ
         f13NjbcLAdm0q9KJ3o49LrWn8jiLcjgonjKrk5isSUQvzQQpcpSfagKQy0NxbQ4kLX2E
         huHYdD4kRnoX3wTcTO730WazpKD3/BSu6i7xZ69Z6mWb8j7fzzc1V9Q2e2FnkI0XWqZb
         du7rQPr+khJUDreCj6YL7H/N6nUNp/7VCqySt5dXgNcHvu2Y6+1R4OqxYW0iS5xTg73Q
         jNPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245598; x=1798850398;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=zVbzQd26z5/IXYmfHQkCslNtEggFybtW/Ke8v+CW8/HvMvY29RJq7mykFI+UgI4c57
         iiOC1Vc4Q11p+KV/v+v99QAQzd8EW8YJ2SGmSnmmoAWKsXLjqSZXiiLiwwFT9d7OEhVF
         7Fp/fl0rG7+9Tqiy8geSUGyYUTXzgCbMiS3RD7+8Guc0Lj9+m9etu9hcvlEfIqlT6YRJ
         W1f5b1Ty5nVESjasjVKndJOf5crANmgWn6tMR5DM7Ek26fN6UG64vXSG2QfLtAsU2j9N
         Cnw8S6ogcs4M/Rczb4YECOPHHfpLGWlXDKW1lgQIMYvnVORmyQ3ovZfbI4YMKqhAR/Fc
         2NNg==
X-Forwarded-Encrypted: i=1; AL+hErGds/WoOqLj++GonmsRFlXK9NqZZn/mslZXtiKzsR/mDWB1uot/K8NsX+EsvUi+Yo5cLnzBgYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdnP3mg7pH+2NHI+FHUrkxfgr8qSrAv1dFV0BnVPhi5x2xNftR
	k5eArMuJHO2i/5Sy7NqnrFQqrcp712BSJcFp2yEF22oB9z0vUJktKNl8tRvjnmwb
X-Gm-Gg: AZFdTZePvfDIz18ZENRmvy+taGCUoUOhEtKhM8VEwgt7sDsfmBD60n6eGEx70AVUdOX
	LCrKlOgAJqLt+cB/iPUvwWqpGTQOxAgRcgJ+OOZhFkmpR/KgXc7+eRMkVdIMon3dG4RyKBX6MQz
	fzsYLvT1TYvF8IMtcr67pmqQPyYn1kEML1+J+CuJ6y0cIKUp8L++mJBl4xgymCDopQIx1e5hUBu
	xVKn6TeOPxOtt9KqbYzEQAGACjHP69CjsBeGmmzeRU5AYkj3DVkA0pe1xV5Oj0BRsRaxlB+1dwx
	RXvDpEHFbZ7ykMBooOj/YxKNGPyJuZ0joOovckPgMw9fAOlaRRFNd0rm1Cj61i74T66nZH48yZj
	ZdDeCDIkowlUC+CCpPxVMi6tK0yjC864NgR1XNtrxNIPuoOtP2ttv3KP74Y6USqGKcXFisS/IwG
	UTGGNcwuM5gs3icdfXRJpaUr6ZfwV16riZo2YufizOPCBw2ObaK5wOl8LfYYD9ZldcIIBWxynPJ
	A/ELBUdaM4k5Hh/a1E4wC8Bl0IseIgiPauNt2iY+k3OXI42BkgUNuR6EAMNJE8ne04KyIhgdvfC
	Kh/UxNyvPRk4zg8tUCLhk6XOoRMET+avT0UYy0JeCGYl2XksqdEvPIaezib2KoepG6Z2lPON+nD
	oy82IKg1PT2FcwGPqNw==
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr12012474c88.13.1798245598184;
        Fri, 25 Dec 2026 16:39:58 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm61708765c88.14.2026.12.25.16.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Fri, 25 Dec 2026 21:38:20 -0300
Message-ID: <87b215a3-a769-4fc6-8c6e-d4eb85413c55@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

core_scsi3_pr_seq_non_holder() leaves VERIFY and START STOP UNIT to its
data direction fallback, which lets Write Exclusive non-holders issue
only DMA_FROM_DEVICE commands. Both are normally sent without data, so a
registered non-holder gets RESERVATION CONFLICT for them under Write
Exclusive, and now that the fallback treats unregistered non-holders the
same way, so does an unregistered one.

The table of SBC commands allowed in the presence of reservations
(T10/98-164r1, Table 3) allows VERIFY under Write Exclusive like READ,
and START STOP UNIT with START=1 and POWER CONDITION 0h under every
reservation type. Linux sd, for instance, sends the latter when it spins
up a disk. Commit 1ecc75869226 ("target: Allow Write Exclusive
non-reservation holders to READ") let registrants read under Write
Exclusive, but by data direction, which does not cover these.

List the commands explicitly, for the backends that use the SBC
emulation: it completes VERIFY without reading the medium and accepts
START STOP UNIT only with START=1, IMMED=1 and no load or eject. A
passthrough backend (TCMU) may use the opcodes for something else, such
as LOAD UNLOAD on a tape drive, so its commands keep going through the
fallback. Other no-data commands stay refused: the same table lets
non-holders issue SYNCHRONIZE CACHE and SEEK only under the Registrants
Only types.

Reproduced on an iSCSI fileio LUN, initiator A holding a Write Exclusive
reservation: VERIFY(10) and START STOP UNIT (START=1, IMMED=1) from
initiator B return RESERVATION CONFLICT whether B is registered or not.
With this patch they return GOOD in both cases, and START STOP UNIT with
START=0 still conflicts.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 0d8452a2f8..27885d0a2b 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -470,6 +470,25 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case TEST_UNIT_READY:
 		ret = (legacy) ? 1 : 0; /* Conflict for legacy */
 		break;
+	case START_STOP:
+	case VERIFY:
+	case VERIFY_16:
+		/*
+		 * Decide these only for the SBC emulation, which completes
+		 * VERIFY without touching the medium and START STOP UNIT only
+		 * with START=1 and POWER CONDITION 0h.  A passthrough backend
+		 * may give the opcodes another meaning (LOAD UNLOAD on a tape
+		 * drive), so leave them to the checks below there.
+		 */
+		if (cmd->se_dev->transport_flags & TRANSPORT_FLAG_PASSTHROUGH) {
+			other_cdb = 1;
+			break;
+		}
+		if (cdb[0] == START_STOP)
+			ret = ((cdb[4] & 0xf1) == 0x01) ? 0 : 1;
+		else
+			ret = (we) ? 0 : 1; /* Allowed Write Exclusive */
+		break;
 	case MAINTENANCE_IN:
 		switch (cdb[1] & 0x1f) {
 		case MI_MANAGEMENT_PROTOCOL_IN:
-- 
2.55.0

