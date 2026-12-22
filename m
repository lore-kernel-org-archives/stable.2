Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923252;
	b=nDC/ZMk0FwJChk9BWir+EcI2owI90DC8ol+4lRNWu8FcpJxDnypT1Sa/tQiZn+uolZMq
	 vpl8Df8tFXgp2tQLwft0FdwN/pCbdep7ToOQzI/X6Fe9ApZ1INJSqBJLOhSmJJtoXypP4
	 jXeEazfnl3lND+Gy2AoiU1zFmE1UmopuaHSu9ICH2M1Vtap0HsCl+Pl/EDDNpd6e8Ulyk
	 gZ4aG2LNJqF+Jp4uRUWYJDch8PamRvLmuCeLP1Hal8ZP9xxOEmta8meboR9qeayYgf9DG
	 PcJgDC1gH5O+K3L442x99NhH6QfGonxxtbGdekT1IVV8ttIopGXjrPFNsV+VJQ2DC4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
	b=21u4L2RsIeHoXOceb6l4Gb7Ga/v+5JGtiqBUIMV5sw8seS591W26VkAo5rYZrxBV4yW/
	 jGrlam+uBzYvYmzc4OEdHqqhnF3oW3LrdcdgXgtKwCnulxzhnlYjlquUxLb9tsib/96pX
	 iR1K3gd55Cqt9PWLZYtRpjsY9PDf0aKxoPD+aPKjwgMNagIhOrvodfsVwPLk/N7guV7IW
	 DTrTBviGM6lPUep+HDevRJXOoHrjCppFd1tC8Okgtgo3pj7qic0G/2ybGL7ydsXH+8V+n
	 dTkKp1XqFGYbvHrII7AqPx7/QJ4t3uuizBww1R19XhDytYdbSwXeeQiU0CmwxcwetWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482A1606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd7870927so318048b3a.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923252; x=1798528052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=HYDn0qDAJ2P6ClxTZ/P3EA4RQklCZP+1Sh3yza7/wlqr98mS/4FxXAjUyc4EsDrSfg
         6O9sY7epyYXyMKc3T3hgoJnisC1uLXFcYFMxtieyD5QPcLwuNVS+kaZA+Qj9TfA0ieZu
         /MnhNQBlLv77FlGsVk1L9GYQERI8fohD4/bsrJiwVpLeUonqZxhI+xxv17EEB4uNhrT/
         Ca6PzSsEXM2xrdeZTsVlJua8LbgY8eZtpnRXXp3MaSCqPrlkluq8BR7g9t8XhqyMUVuv
         aVMkdaAot7+haHjzEPaZWkRbAoZAmDkJC8K4sJfEerPCWBjpBEikU9dbbtyU8FhumAJw
         vmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923252; x=1798528052;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=LYHUMheL9WIHtkkC1Gk4m+xdnqARwjJGvCANcv0W5sxJd6CM9yJKIo1NudQb5vIw84
         /hdtO7LS3jPiFGbH7OOmN/ccwm10fO+65ZdppoJwxwQHiSGgUIinUsc+J6mMqVztIv2i
         gaCZWk6m5NS0qKwk9UqtR9CCgL+ow5Fz4MnRJJsR2pz8EnjBOjaRkB+ndZ4geJv0TsQT
         +9wyLhLebtE9MMtXNnAkTJdBR+jTrC8i9mFxF660IYu4lWOBRyfnEZ2e2TU1XjmUh8QQ
         ASOkKv3ZfiX5ZPBgO1I8/OUKnaxC4HJR0fDhWUeTmN3k3OzwYSgsEni7RMODINfXhCzd
         tvBw==
X-Forwarded-Encrypted: i=1; AL+hErESyZXWYGTlyA+OtPDNhlnpgQOxLMWTq2x/G6A2NLEUA0q3l3uw1VFAstfs74guPk+Ki1BZpZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcswqDxQUB0wf3AApT0gex3KggV74Itu8qo4Kw9yoLS4DSLvlb
	jjabeAOCCZDyEURH/nLntg41JTBQBy5eE2tawlW2bMk6L4hTEhKue7i21jSTqEVEKt8=
X-Gm-Gg: AZFdTZePgphVsr5rl/E1StO3LB08BYvSz+zRJA1kmofW5V209KaOvZZWPjcVFHFfzWR
	exQiz2SPjVm10rS4Ogn7r0fNlR43POKQ7ZzaFW+NFF3K4B2WcigCr81necxxZ5XjnoXCNgFVBTk
	4WZnvHUHj6/Ekf+3FPNgp2tsK01i4wJUpWrQe1J7xBfJ9pyd/1fdrVdyLEheNdcL8R1IZpbqLnG
	5Ark7q5lqu1HtjD5iXk78ZF6YviST9YwwpILdaX/vgr71ZFgeqj9E8c8aVOpBljFTBfq52LM8ik
	hCN4j4x8G65yg/sPXTn2TNHFuuJGO9uW7rgI3JJSZamX4QhJWGKVkgT4AkCE4ECHkSqX9RxbIJZ
	UBNsuLLMdJUti7GU61+iZyO3naWd5Gv1jlKYtM1EotLhv/g9b4nQisAx4AmXP+/tc2k9ZLbYziW
	oJT6fOzHkhsnvHdLjRiTh0tUMG3haHEftr5TRjb3IqzOPfEEHjG6qifXc2Q3lzAjQO0QDIhMvH+
	FwIW++AU3esjyQI3gRiirQirCUzEAq/uwORbBluzEi1GcdqvK49JqQMU/V7klJT2seZPO/uNFaK
	7WI6puC2P3mUgZGVzHJDoKX9RQc3PjdI6n5IH7IJUNHTCg/mqSr2TqjEpI0n/v7Q63bA308Et7B
	i8blf6wM41SGakWvk6Q==
X-Received: by 2002:a17:902:e5c3:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f7722f96ecmr9362505ad.20.1797923251640;
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm47747245ad.58.2026.12.21.23.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/2] scsi: target: core: Fix no-data commands from Write Exclusive registrants
Date: Tue, 22 Dec 2026 04:06:41 -0300
Message-ID: <7f0c044e-0b69-46c6-ba39-a5b325a80806@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides commands that are not listed in
its switch by data direction. Under a Write Exclusive reservation, a
non-holder I_T nexus that is not registered gets every such command
except DMA_TO_DEVICE ones, but a registered non-holder only gets the
DMA_FROM_DEVICE ones. A no-data command such as VERIFY with BYTCHK=0 or
START STOP UNIT with START=1 therefore completes with GOOD from an
unregistered nexus and with RESERVATION CONFLICT once that nexus
registers.

For the ordinary commands decided by this direction-based fallback,
Write Exclusive (type 1h) gives registrants no access that other
non-holders lack; there, registration only matters for the Registrants
Only and All Registrants types. Commit 1ecc75869226 ("target: Allow Write
Exclusive non-reservation holders to READ") added the registered case
for reads only. Refuse only DMA_TO_DEVICE commands from a registered
non-holder, as is already done for an unregistered one.

This also lets registrants issue SYNCHRONIZE CACHE and SEEK under Write
Exclusive, which unregistered non-holders can already do. Whether those
commands should pass a Write Exclusive reservation at all is a separate
question that applies to both.

Reproduced on an iSCSI ramdisk LUN, initiator A holding a Write
Exclusive reservation and initiator B issuing commands. VERIFY(10),
START STOP UNIT (START=1, IMMED=1), SYNCHRONIZE CACHE(10) and SEEK(10)
from B return RESERVATION CONFLICT once B is registered and GOOD while
it is not. With this patch they return GOOD in both cases. READ(10) is
allowed and WRITE(10) conflicts in both cases, before and after, and
the results for the other reservation types do not change.

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..37562b903e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -578,18 +578,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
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
+	} else if (we && registered_nexus) {
+		/*
+		 * Write Exclusive does not distinguish registered from
+		 * unregistered I_T nexuses: refuse only commands that
+		 * transfer data to the device, as for an unregistered one.
+		 */
+		if (cmd->data_direction != DMA_TO_DEVICE) {
+			pr_debug("Allowing implicit CDB: 0x%02x for %s reservation\n",
+				 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+			return 0;
+		}
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

