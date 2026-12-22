Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983192;
	b=HNAQj/AeneejgTQ+xOKxJiDJGuMyi6MqEAx1Zq6gx3q13KyzNYaEdlrpst60vrucIpYW
	 J7VLv7OwTazTJB2cprUd3h63qzysSVCRoG5v2fMmmDXk+iV32zNT2X2hYVGGzMy+Ygwcc
	 f6Km+FZjj/2LzQ91HX/IbJNz0h28/SCRuxQ7cQ8bnInDkMQJv3DSqzE82jDpzKrvKMPMo
	 eSGKC+RbHbD96+eVIjKSCR7UNsy0YZnGDg+jQ1bPn4X6tnRkNJOHAZHqwueq1mniX7uW6
	 GqFT6CYzUEckq82Nu9AxezRjEmplscOyQp9VlSGV04Q76cmeEvLU64n+mkoNzeEiXRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
	b=vvDR9EIVMtpt9HWe5t/1QDIVmtUELQOUzAxklmzmkEOM6HgdeoQ9NTnE7a/MYwgpTVnR
	 wal9OOfVORQ38gRMQymSzKCEArVFvNacCQgnxX/hNZTDT5DzTUDaQXF3TVu81gxI135Ze
	 dcwTw5seJ8iq1wjsUA4tJLXsXGMqz0U4f7m/DYPHZasGKH7yjQGiz7HN/Hw5crsG5dTg3
	 yVPc4wWHISltKajMvnzIcX3kR/EHVyszXl/fMrmdVaAcgSIXP9Oz/lxlILFcryFPhoYoQ
	 GDBcHiJj9Sb5cgcwDKBsFzSGBurzAXa3s7kA744ul9U/SGZln+6Z35fBrNhdDk37Atw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pdKjO//K";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8F4606A339
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 23:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8F4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdKjO//K
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab327ff1bso819093eec.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983191; x=1798587991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=pdKjO//KNbJaXsT48Qt91H+b91kEwMt8LT4qYDrdE07wKNmhMvZqeMZvPp1gHDMLQ5
         XHYTBdp76nNcVX1DTjjwZfpiEBwvduepiofOC6wxkIxLmDsZQvEFma5pfZBrh/Jaj1HD
         qLhDUGZfQuS0fK86JMJQnUez0VvF52GIKJbKPwpXzWjRACLT2a90MIiugLbmuina8p1k
         fnkcX9ILMOP5wa/YZ44gg+ie0NSc1ydhNpgI1i1gh2NqtNpDYgJTi+d2vDKs0ZrGa5g3
         IGY8dTSbA9x1H8BQSiXH9FISflDbswh91LFUM1IJsfHaiKNU0W5I+xN3pcUDb2NJ6hVd
         1IXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983191; x=1798587991;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=be/GkotZlnQDOr+MHt26QAzl0G8FuJ0eppXb8DnOFiK6JMzxfB94W1xAfFrqa7FK6Q
         LIZSuAy7ut9fpvGYs6gNt1CYWRa3RKep0aMJxAUURoyAa4tFkM2CGnygJI/XGKuSXM2M
         XwFUjPnWDfFNzfeaNsicgLpoobl0DSLASMiXDmyWMGOGbpfUL0bI2Pgctvw6PWaB3h7P
         S9V7uNXE3OcwmjAlN7qfe5jjE4eaK2gHUqTHDiYBcrhX+4WjLPCT9V2Y2TzJQkvP30Tu
         UwqH8sCAkNItmQHM9wmVwXQpa7NZ/msE99kxcOreDCDLhz2YJ2Mk1dzejxf972NtrCrM
         S7bA==
X-Forwarded-Encrypted: i=1; AL+hErGdtrcUTQJTs+yc9U7F4yn2kGmyLwmz0BpRAr8X1t9wwdMZ5z4lOQPTLQ7qwS6tef/iHDrK48E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOcNZiA2sDLpihiYQ1sFb7aMdEVYvYuK8Wd/jHe6i3JlSXdKYE
	r/3L11m9dwKYUERp25ywppTTcFLjmo3HvjlOvtjUFLaJwoFirP9BMigL
X-Gm-Gg: AZFdTZcNi4Lna4Af/eNFW5lDrrc7uVEuLjbl6r1onmF73rwY9EwDo35RA/HHST7RPPW
	a2RCpEFe1puA3O+KfIvxDmQxVprSBRB6CCrTfZvQiQpzXwG9/QOFKsCjvnQSpVmQOyxm98f9AMf
	IXG1OAsh8v+wSl0fRr/i0rnezjzLJ3LwIb3Z/gOfqCcfpgptftFdeWN6Hr4No+MhslX+LnxhLOe
	rouhItTminf/IaiMfsNvSmwS1ge3lP9ldKatvc+lZ2gX++aqrmgzCqgfOlfk+uIGrRTIgx7kUd+
	skouAF3W+8zy4Fv+hLkQeOM+94XieTm9Nq/dfxawPrbsUF705BTL2IRB/2bIYPnQjISAbip5Pk3
	p67Ng7vPb9ThN3ZIxL909wsoCM7Hmm5HOHSeVlU0pco7bpT4MuH33Pl55YJq6XYA0xnN47VSWtG
	nqNbpxNIvee7d69awkLpSl4i77TshEghqx3sYY+R0QukZqz6OQN0l91VFCVgdUCpcf5NYbuSmj9
	HA+nwjhYl4eglLiOTL7JOd4sEWk+G4+SUBcJIIhtFOU2GGv1PSpmtcK5Q01FSmeP/EKsoH4tsiG
	GmzBXqwqt3TsfWY25MGNLsYsCH8RfE32pcnfHsWPWipOGKBLRZAgrT5+ge0AbDoV/hleIDQPr6W
	HXbIBBT8PRokUmgV0+g==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr5400313eec.3.1797983190765;
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm37179459eec.18.2026.12.22.15.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Tue, 22 Dec 2026 20:44:23 -0300
Message-ID: <65e24827-0578-40e6-91ac-e9b57459cbb6@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 479d075d42..7d024a49ee 100644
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

