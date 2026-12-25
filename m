Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235809;
	b=w4KULhqLL5iBNfRB4YwZi6fBEhJb2k0JMWvhg09c1So4Rf45T/7q+R0l4At0dkrKhyF8
	 rlm6cy4XIeMD44zz5zIJ9CH1hsAdd5XSQo3Y8CLhfFuZ6IOwJjyqOVjv5XYgrd0+xCMan
	 kEJrdKDmT1s8D9E+atfw2OvWskmsvUSapMJMedikD974IlMmtMTvRY6jjG3LDjP8Bh1Jp
	 0tYuameetsU17R12lcEKa9xPLSzBCtfFYWRlvUQbnp6vngPREht9v0CUUFLX+Db+z38NZ
	 HQR3YKaifX8ilyFwWMEqocTLmRGSy3hmfnnYrq2q/3exlYph/OQW5i1ZtYiiaDyH7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
	b=xFtcW+rhQ9ERkZDJTeBnTxv9pfNr7Jzv4OjavGX8saSYAgfdO7Wdwt/vDGrWp9qNlFg9
	 cqCCqaMlOAPBYi3b8DRBBMBOBKAuxC8o9TQsI6jhK2IUq2CFXqxZ0aAE6Uxxjx38FAr99
	 sAx+1VBaRSNttyAf5cd1zilUUJr4bAAxze25xb4k/N3w/PzNek0qC4GSZqrJVbA8zOins
	 VsLyqVRALSVKC4ePRIKgi2b8vc0vYgoETvFr9zz+ZNs8w53MTmJJAdv+TR9uWvxNM86Ic
	 ya5r/0s8w1d41qLhY7JCOZn+8Z2VbWJTvbYlc5hvEo8By50bWGrJnpel/KFYHMvMMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EJ9j4l;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71A6606A321
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 21:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71A6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EJ9j4l
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so5900519eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235808; x=1798840608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
        b=o3EJ9j4lq+5tRQfib/Ad6G6ORNdd3lW+C0r9KKTupzCHxp3Ggqwt1BL/uRmjx8Vl8Y
         MmeuXs6/C6U43gmvBWtGDswu1x/We7pK7IUT94EdBtc91kA4PSESnXgHEM+fNNDEniZd
         0niS3mJ2o0qNdfviT+n2QKTo2R0TpiPrIF/tT1GM8UrpaCg3SCsqUUB5VJQhphQsYDnU
         n24OJ6lYsooU65znCfNJLir8efD3/5bLUdCvT2M9aqtKPG5uW5WQAHicB2G7qxImhlPI
         66d+/+G36PA6po2fSas4/ghMrW311So8GC8nVR8ly+7omdwEKPEe1njVDZVWn3nOqNMC
         Doqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235808; x=1798840608;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
        b=Yzy5WiIbAUEBXUCjdxBxDADHFc/ZBPhni6IBKQ7/ghCnG2x6nFeGQ8Ro77hkxt/03u
         ijfi0KBP6kdYoPezQ7jV7FNy+bh3ao1MaynUdYrbcNnjrFd1G4mbeyiEXCtzVW3g3AJ3
         PXzckY9jEVQR62AA2N0dp876050F2SL12OvqMX6cFntuT9kQ6YiPEIWDageJBfyo74pC
         D8KccxFwRJ01ys7KveyaoPY5jfUM1dMsO+znOS+3Q4f2MYDDyRAh365quEc9fyH25b5X
         P5MkpwwYAUPseZtdkLw1pgXgHCJCJcTskUpauni13EgrZ3sizvj/d56xo5OJG3i9iw+T
         Ja0Q==
X-Forwarded-Encrypted: i=1; AL+hErHZw8KdeNtQ8tRor2ZFN9Pgm3GQb1BRuuBIYFVXH/TVTJeD2M2aSv6/hE57Yv/1DiqUglyuLDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5orrp+JpIcltAVJt8/VF/YCabjxarlCodAXg0W9tnUW8bT+eP
	ht4611Oogm0MNQFD/qRjWRNrz1dCuGMJMcRQGdRnajK6CUDcUic2XbVIjzVRhejz
X-Gm-Gg: AZFdTZdRxlBkoJYSoc6KKzW2crcmrkboml9LkrCkP1JEUb1xyMYrO2VOIIv2JAdtIzZ
	QcKSnp2h6kbJo05RHnutNmQ3m+frva96B3HXxFFinsME4jgAPeUh/RBSbk/iCn2HVbUwI+2zbQU
	6LifzXWdjbxjV71p4wGdzt5xBb/6O3kFZ1u+tZvQZow9znvEUh/XaZsFge40YVmUSIyimUpPwl2
	BgBswQr2yx6+ZbirFU7EgrzkCGquL+QkoyvQa9ymzKDClqJCpYqlQyxtWaeUtWWZ76KO24xd5fV
	LazxH6tRnIBcSX8YiFvt/4/7obBJwvf3ePUgyUDf1FHU6XA5CTCpmwymu7vxss/cMGcYLbCR+2u
	VN+KK0sbawDNlAmYnBRFQZHmMNQC96llggZMq7uhHIOGuSUF2J4fYyeiMpRBmoEdATEmiry0bEb
	OM+T2t2bYuaOvQ+nUH9oqgBuZIBHQ8b/X4nIXNUSQfrA+QLFQr05xMP4KUJB6jyJ4l1krj6ePpk
	fT429oGL3biyQmzALrOwcZmBf/Wkmpn4/36tJGIz6Dfa0lGUIh3jurfdE3ag6rqJ3YMv1PP3oM2
	BCmFi19nL5odPuiKKQiYuNjXs8n95KQAlfE228010MGwVBYLGE7v2qlClYXLqe79HrdUUHlAuc7
	UYl6pxMbppIXA2gDX
X-Received: by 2002:a05:693c:a8cb:10b0:38d:2baa:fd58 with SMTP id 5a478bee46e88-38d2baaff7emr3610588eec.26.1798235807885;
        Fri, 25 Dec 2026 13:56:47 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm31670989eec.1.2026.12.25.13.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:47 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Fri, 25 Dec 2026 18:55:38 -0300
Message-ID: <c03d8043-c7b0-4001-be1b-d5540628c567@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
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

