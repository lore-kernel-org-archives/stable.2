Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983184;
	b=e8+YBI/qHM9Y9PIJiSvk5z98fdo70/y8eRwwaG5ccw0C+he83k6UKgFTMeLZRqYMsEy+
	 KEKUM9kapWpMPwK9Mf0Y/4SnXvWg0eA8abpJ1GADfWYelVEW92xtLzaJHWm4Hhg+271bJ
	 tixSvjnbwcL38DCPo5tGgPZhL5djFUOLHla+jh0YWlzeJJ8sWwUpovhIdowkdl2IzMydu
	 p2SmGZANnoQXUrC32b6Yuf+RDmJsjSH+/fUlPT51AQ+hwYqDpFnk8kN590EYAFMwJ3/gC
	 G/sXajsMrBDxq8nUUp9UUl5MCLQMEWmSTmGQWdWFJXZ+kj5IMwjBNM905BrIilQjVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5iONRoE8ylZqYDUrdFQ8NKM0VaVlIPbEy0JRcPXWiKs=;
	b=CijnG6tnV4RLNFGCUaO5fmNhNKOdHqzgPbVFKTN6/QEllBJakhvuhFBkC07qzekNdImw
	 2gquViBu5bmvcTnReXrlixxMbspiWUTZtgffK7ElEGy3fQRtJEbcXDBx+TXEDT7APv5sZ
	 JUkYKwRmd7a3YWW9LtXAcM50GAp5WNmPBEkflc+/xBKL8wkTGvC/lHsBNg2UBv8Zl16jM
	 hetiqsowo4e0XbWgX1mvf163Z3YNWHYcdFx4fhsQUwheit6dAB/ZgXHl++aOQJxUuOpvS
	 bvUMp5siKmz9WMAYmWr2v9YDRGxSm5bbAp++BTl0k7r58punveyHDNUoyrzxKtPGZ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yc2LkJyS;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97259606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 23:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97259606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yc2LkJyS
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso2395192eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983183; x=1798587983; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5iONRoE8ylZqYDUrdFQ8NKM0VaVlIPbEy0JRcPXWiKs=;
        b=yc2LkJyScT7hlbuWue7APtX9Wf9FLtU5eoFWKy+Amkumm9dI+V2rJcwC3o5+8m8Ewl
         27lflnLvf4siB6EkyGlbhIHUH87k8wZCLaRWKMdTM1zXACTIZG6Nk9HcxpkT4zId1TSx
         7GUjkwAeU/X5xGnZqnHM4ySsfSOBpMO7YjThEO/p/Ah6wHPyOdj5ZYnlJMit1IeiDdMI
         ITzBicE99coQIodLnbWgNrlKrhg1k0oK8nZgAfFlsthW/86nUnRG89is3SrS4mwbNDht
         PxAtyWFDgRwzhLz3QjV9YtJ3WPfoApudhaLpucAUnvI/BQHvdzXNoUko/AzKC56HCmIy
         QjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983183; x=1798587983;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iONRoE8ylZqYDUrdFQ8NKM0VaVlIPbEy0JRcPXWiKs=;
        b=L2R+VXrQYM1Xg5hZth+4h9tvohNm1Y0m7jIkwBbLiiQKIiFRy0dSk8y+uR+T43b7ZQ
         wO4Ch7ZkAeZMyZ/sGlVUjWdg5fgQii0UB6Iw7zAyTBMvhgnmmsGYQihJQoZ5brclFu/s
         mv/eJ6zKiyvWNVwPkG3zLir95YP9/kniu/zRg36rNAiZzTidS/n7oL1T+Pv8Jpidu7gV
         YrhmqHPGN+rd8RChL3JOOYTQl+lx13fUFyblWap4iHNA5nlCT/YmcyO+ewYHd5zfPYQA
         wc7ara446MszQtvb43w5CQRKiaZ8DD8n6VnzBYJ24zvjQ086Q3mmkUik5sUuiUpzNjhY
         817g==
X-Forwarded-Encrypted: i=1; AL+hErG3p9QcQHzPm+/66Dgw4NW/41EPYgEZud5lyeXhE+X2hgGJAQAQWFPTjzzoCS0pNQeY6GtNl/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3a5yQfcPdLX0qdkqr036/c3QfBWPh25uCyBuFVf99mY1GTDez
	tnCX+18oENquzjBgYVBz575eSNjiYyEtsSkLWSRhYIJU3tpFnUwmrGYq
X-Gm-Gg: AZFdTZdvguNDLq6x3wAx8aUmJnx/fLxXtrUPS86WWEigvwcPgMD2GnxJ8ZvLjvWV/nA
	FLZi7u6Wm1gXbTr1z9HrAmfwk4LGmkgIhvMIwtzBzkuWyu631HBAyHAIkZt0vZrEsObyyqPVrZE
	Roin+DAqznAiAJF3B2js3LLoHHCkdMQUGmVHwIrhwip2Kbpwri9gOS9py8uYvZg8SAuznjg3zho
	+m8avxsowzjwaJckeoBnpOLU73m8FKE6M2knwUQ+gN6HXyoWjmrDCDwt1n+k9L0hUyauRpmE2yJ
	S/aaCJejFycDZpOeyxJNgo+QFS0nHjXqvVsk+24M5bBeXAN/c2TXcaP4Xrnvrw4kA+0Vd5IPqcB
	uVp0OYj1VvKyUb6MTBG9SzGg59npL7ZrLXbWEqE4DAJGj2kfCDpa0mQTgXei1f9jO7AmB9OLRCR
	kAHr/IE+INQ4hc6Z8B3JR7yRpqxgiLvNpgkUOQ9LnjhswRZqcV8v4QU+h2PZ4X7GyHjZvqEbVDO
	InE4lvtZZF/z8e6XK/+zCIBaI7SbK77lunwuggIl7HqLuZ3pyxyn1/sR5IcOctysa5erHqiMD3N
	4G2obq/M49S+zw1kjrdUGONCEJ5zMecGyBfcYD99QBa9D25rmitCSNBSs+a+yas6pOoiJhBo5er
	cLo/2TSb0HFI1ZYr4dA==
X-Received: by 2002:a05:7301:3e1b:b0:386:b429:fe0 with SMTP id 5a478bee46e88-38b18358707mr4753207eec.16.1797983182562;
        Tue, 22 Dec 2026 15:46:22 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm35337324c88.15.2026.12.22.15.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:22 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Tue, 22 Dec 2026 20:44:21 -0300
Message-ID: <72d1a948-bd56-4c8a-b727-7f1b618c2c33@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides the commands that its switch does
not list by the data direction that the fabric driver reports. Under a
Write Exclusive reservation it lets a non-holder that is not registered
issue every such command that does not transfer data to the device. That
includes commands without a data transfer that change the medium, and
DMA_BIDIRECTIONAL ones, which the ramdisk and fileio backends execute as
writes. With TCMU, such commands (MOVE MEDIUM, ERASE, FORMAT UNIT, ...)
go to the userspace handler unchanged.

Reproduced on an iSCSI fileio LUN with emulate_tpws=1: initiator A writes
a pattern and takes a Write Exclusive reservation; initiator B, not
registered, sends WRITE SAME(16) or WRITE SAME(10) with UNMAP=1 over that
range and no data-out buffer (expected data transfer length 0, so
DMA_NONE). Both complete with GOOD, A reads the range back as zeros and
the backing file no longer has those blocks allocated.

The fallback also runs for the commands that the switch has already
refused (ret = 1), such as PERSISTENT RESERVE OUT with RESERVE or
REGISTER AND MOVE, because only an explicit allow returns early. A
request of that kind without data-out from an unregistered non-holder
passes the check and fails later with a different error.

Use the direction only for the commands that the switch leaves to it,
and treat only DMA_FROM_DEVICE as a read, for registered and unregistered
non-holders alike. Registered non-holders already get only
DMA_FROM_DEVICE commands through this path, and the Registrants Only and
All Registrants types keep allowing everything from registrants.

No-data commands that the switch does not list (VERIFY, START STOP UNIT,
SYNCHRONIZE CACHE, ...) now get RESERVATION CONFLICT from unregistered
non-holders, as they already do from registered ones; a later patch
allows the ones that do not change the medium.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 62 ++++++++-------------------------
 1 file changed, 14 insertions(+), 48 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..479d075d42 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -530,42 +530,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 		return ret;
 	}
-	/*
-	 * Check if write exclusive initiator ports *NOT* holding the
-	 * WRITE_EXCLUSIVE_* reservation.
-	 */
-	if (we && !registered_nexus) {
-		if (cmd->data_direction == DMA_TO_DEVICE) {
-			/*
-			 * Conflict for write exclusive
-			 */
-			pr_debug("%s Conflict for unregistered nexus"
-				" %s CDB: 0x%02x to %s reservation\n",
-				transport_dump_cmd_direction(cmd),
-				se_sess->se_node_acl->initiatorname, cdb[0],
-				core_scsi3_pr_dump_type(pr_reg_type));
-			return 1;
-		} else {
-			/*
-			 * Allow non WRITE CDBs for all Write Exclusive
-			 * PR TYPEs to pass for registered and
-			 * non-registered_nexuxes NOT holding the reservation.
-			 *
-			 * We only make noise for the unregisterd nexuses,
-			 * as we expect registered non-reservation holding
-			 * nexuses to issue CDBs.
-			 */
-
-			if (!registered_nexus) {
-				pr_debug("Allowing implicit CDB: 0x%02x"
-					" for %s reservation on unregistered"
-					" nexus\n", cdb[0],
-					core_scsi3_pr_dump_type(pr_reg_type));
-			}
-
-			return 0;
-		}
-	} else if ((reg_only) || (all_reg)) {
+	if ((reg_only) || (all_reg)) {
 		if (registered_nexus) {
 			/*
 			 * For PR_*_REG_ONLY and PR_*_ALL_REG reservations,
@@ -578,18 +543,19 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	}
+	/*
+	 * Write Exclusive non-holders may read.  Only the commands that the
+	 * switch above does not decide are judged by data direction, and
+	 * only DMA_FROM_DEVICE counts as a read: a command without a data
+	 * transfer, such as WRITE SAME with UNMAP=1, ERASE or MOVE MEDIUM,
+	 * can still change the medium.
+	 */
+	if (we && other_cdb && cmd->data_direction == DMA_FROM_DEVICE) {
+		pr_debug("Allowing READ CDB: 0x%02x for %s reservation\n",
+			 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+		return 0;
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

