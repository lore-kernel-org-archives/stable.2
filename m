Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245594;
	b=QNThO3+y3XHaO8C8AYWGwqoNcFEZ70ENEJcmH5e0Loq/n+j8VBYUGDVE4W2l0pqcuQY7
	 tU1/0RVR3sxxjlGRkZPi1UO/yDFv2pmX5f9wLcbhKp9Op4F7xanfIKy8Vi0LTtOsYlk9O
	 jSvnA+3oP48w0mS3Oxj9wyadHkeiGbv9plY5JX8ruiTMtUd8FOGtJqxGIrfe0AAr5RYFh
	 +6DAZu+9jYxrQS3GP/WNV0DjCpRz/CLpkRBob9fydLDTexo70YrVu/HUsODulpz1rUgcv
	 MfomCEIXv2FkYeOZmkSmRkrySeCi2BdmOAHDJVbFQxhpGIfX87Gw/ZEbnoMjJQiG/lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
	b=lZpiRENqN8BHQHfEtahK4Qf+wXonV68FIVN2l+ye5C7H4+jz8cjBHSWJ56fP/j6DLYSx
	 fYjW4ZqjV77X7fm5f342DLGNnfYvk53oqmtfW2t8RHDGNFFscKZX5p0tAFSWE4hR5qDos
	 tLU5WTrFV/xen4YI/E2Z69slqxV+MDalTOnej95jYfWwAzvsLSxozMHyaZNWZiQcHa+QM
	 sdv8mNUfMKG2YGoMax3Dpqf5U1vVstO0V0Wj9MuZHY/vFxdK7qArmK0UGARP5AvNqiVhT
	 qEA5eTEQgmRGPRwg3rd8w9w7ZUz9XnGg7t3mdNkLHi3gpFi+gc8lZo0YPZhe8wbL7ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E02606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso6202913eec.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245594; x=1798850394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=H2mYXzfaQSueieczhP4UrgQmaaaCDr8P0eqZbTWJJsuYL57Myd+KZFZh7zQXRypIBu
         KvwDEgOqNP+BtQb6vbb1g+JHiPz9kAGdFU3Hwb7FdshbYVgaZLtxwvP8J9bfaNfo31Ks
         /VC1Dmy5CvA9uvodL00nvogfwYt0MvrOsIgBqOpDfykB41K8F0iave0wKEsRQcWADPT3
         LQZpkfPZepqvMStMvEk8w/R/b5KkYAhFcUcXPE+saFBOw/TkKTupU7JL+JwVUJ5H/rXN
         Zaz94dofAiGMVupztayxCP4l9r8uRsWpnopD+n1aLH7zjfCToKER64nLw0sFz4NlRI+Q
         iGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245594; x=1798850394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=k2EuElRKKgbQ8c4ouZZWOi3mC/17wAnjh9rUfQ3K54A5K7Jm1hRPAnvVV1+qjyLXa/
         BQnuij7+y+uXVReCEoWHwSBxxT2ZMKEtUKts17l3q72Gey/Z74qh+wndKeBjKZKS5TqB
         BED4pkqrSrnUNsNNl//jPtZvyQTUizXNE4i6O+klMkgIZ2McMo3+Mizi3ksscsZxHII2
         yL9OMSguJ6Dvc0yZFloB6z63Gy5AlOqsbfULNyeEwWbf+FaBLvJTRopmZa+SItwQ2A31
         3lT1jg5PDhDPUSlcZzEDa1MkqBsoI7AmHUrBqhBt21JdIpiU3mmacUxolNQT5g+dOlPj
         F03Q==
X-Forwarded-Encrypted: i=1; AL+hErHTPI4V1JiWC/Rqufh8c0D8S02bHoGTTkPojxpUY48I9o5b6AKim4FzZtiC+E2QeB8jGNDiqno=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPMVMdZWJf9eJUZ/COdlT5tKt4mk6Wd8FNgWLjPbJxb7G1s7Lh
	lOqpT+g5xrkGaqom5W8Pu/2Ue2MTrxFE5BGargE5KPxjz/8L52PiZu+F7aMG5fAP
X-Gm-Gg: AZFdTZc85MFFSOjZq3psTzt1VuDttj1W3vJCfnodrStRDZ1M2piVOm4UXzMfBKp/9YV
	LGM+17j8QB6zDQdW2LxBgGiOUMSiB+dVPVa5BrHL8OtVZF+/QOijHMW7opnl74UZ3dTyVWw4IEq
	Ax+SMWzYKYlntHamcMhjAMCrT2DRgIMKGSHk7e3COVm2KZ4GB5XjBYQ1+sNR3uWljZDhOi4nrV1
	xTr94+782HdG3fd4u9DcbcHkEoRoWJ/cKcpj6Xwq20W2C9sH+l86iPejf78pRPxuZ/ohpfPL8m6
	0kQLpoEAzjsVkmSQjYGexqwNy+IjJmNsuZPbbO9TN+E59du1LDfUUHEMe8CyDiP05rodz5Fd6C9
	VIQMXjQn689TxToPutXP1WM5JED4/b7JtRx4K7/T/YImRbpNsBr9nQvr9u4IF1HvHXY5uaNA8rH
	FsHX/KEPKBzQUg7z+TBjUHWZJO9JYVZYJsWhqEEWx3hE7IBxN1dPlxaC0z7MqX4mitssVImJdT5
	uq/z30Ufz0k5EaXt/55+uBWiCC6TxtL0JblY/pXp9qAAv/OsulBi2SwtRykQd3f/DblifKFZSjP
	iinnNLPr08859pvfQPa30NGtWOzJlZG8bzUj088nYGpi9EciXJAX07Tv6+BeVRyjJUO2aSWpeSB
	fGzZR7iG0P/BYa+nc2LPszcjiPdmNFvFlAH5eqrY=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr18659223eec.25.1798245593604;
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm42152627eec.15.2026.12.25.16.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 2/4] scsi: target: sbc: Reject UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 21:38:19 -0300
Message-ID: <495a9fc6-c06b-4c15-ad4c-05ba229126bf@gmail.com>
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

UNMAP takes its parameter list from a data-out buffer, and
target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. An UNMAP with a non-zero PARAMETER
LIST LENGTH is accepted with any data direction:

- Sent with no buffer (DMA_NONE, e.g. iSCSI with an expected data
  transfer length of 0), it reaches sbc_execute_unmap() with a data
  length of zero and completes with GOOD without unmapping anything.
- Sent with a data-in buffer, the parameter list is parsed from that
  buffer. Core zeroes the data-in buffer of a non-data command before
  execution, and over tcm_loop such an UNMAP unmapped nothing, but pages
  that a fabric passes through (vhost-scsi) can be rewritten by their
  owner after that. The command also passes a Write Exclusive
  reservation as a read.

Reject such an UNMAP with INVALID FIELD IN COMMAND INFORMATION UNIT, as
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
does for the opposite mismatch. Check while the CDB is parsed, before
core allocates or clears a data buffer for the command.

Sujal Tuladhar's "scsi: target: sbc: Reject WRITE SAME without a
data-out buffer" makes the same check for WRITE SAME:
https://lore.kernel.org/r/20261218120334.45074-2-sujaltuladhar1231@gmail.com

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index 48a9d98ab7..0cc04bc64a 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -1049,6 +1049,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_ops *ops)
 			return TCM_UNSUPPORTED_SCSI_OPCODE;
 		}
 		size = get_unaligned_be16(&cdb[7]);
+		/*
+		 * A parameter list must come from the initiator.  Check before
+		 * core sets up or clears a data buffer for the command.
+		 */
+		if (size && cmd->data_direction != DMA_TO_DEVICE) {
+			pr_warn_ratelimited("UNMAP without a data-out buffer\n");
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
+		}
 		cmd->execute_cmd = sbc_execute_unmap;
 		break;
 	case WRITE_SAME_16:
-- 
2.55.0

