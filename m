Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485564;
	b=XdGvQ9rhzGznLWngwM9P9vVOdx0o5Sed+J2imAZDMw0cY6QsGPK9On2q4b5x6aBw2895
	 niPXlJD2RUTTos1x4RlkDUcBMq1iC9smO5boHDf4a0BKIglfSjSPKdCb96TATqitnMR1y
	 bNoqY8Tjv/8Iup+af5fwwuzbXxryaj5MshCRxiPLRdSfmq5rnlP/J+k/dFPr3cjvB0zSn
	 8MZ/UKL2BOe9/xdBuMPoekPIbcJcMWjm/jfEGRr4OE6eMnh8oi7EHjKcyWVZWKymnmaiZ
	 ZD++X6/YzOtIYfXS16bvtpSCbCC37+Gw3CTnW4NeoYHXDRCHKMHrMSl1v8WcDWC2dog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YcDGWt5XHcMXFuIudf4OdId7npNOPuHndhQGhTiZZAk=;
	b=bUYrYD1wQGQnKYQvUFQGXsChNvWNezDVgiwaavc5bjxkbtxO5dMGztTYWKm3nyqifszZ
	 CgK+zzbHTpdqdRFnOPzsiBoGzan5c196Gsk+JsokhUalJmpZdfjvF1EzXrE9yXuTJsD/K
	 /jXXGZV/ZFE/E+K0EFRlX8coF5peEQVBlWwqW/q2WDX7TXNjnhBgk39yWIMNfk8zKvi49
	 4r4o3kis1cEdPOe6iJNDulIXvb9mUNT7F/7dk+ulHB1L7oxCJ+iX+k661SW4Fi45UBTmT
	 C+lyXPbsAY7DKGSdfPSpYh7vjX2u4blQeR0Ow5iSgsvwl7aiAJFrnQ7dbRTfBuJwGqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2C7ISWa;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B684606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B684606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2C7ISWa
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so528018eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485564; x=1798090364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YcDGWt5XHcMXFuIudf4OdId7npNOPuHndhQGhTiZZAk=;
        b=M2C7ISWaXsWAYOCOHpMRPlDstbbrla1YNiLmJNRJjuvXITIxWNFey9BUboPFJO3v95
         5Bd4iG/moUZD530ZHC3G7dJJgLbdTGHkwpOKq3FOrv4vL178JehsG3yTKgqUUF9oZrhM
         Br2TX0F1IpXFFI1ejKcj22ewM0uyR+l12ddurrCS9UG5Cx83gaJ/G1Rma8j8hnPoMUQC
         V/1IWLwLWNt+AGokeraCpd3CaKl0xD61VGGTJU2iIhdayOdV0SGYNUZ4OKPDkYhRfUz2
         YT3yUhFRkpfIQjBet38h9RHxUxDkYNWcRvXJsLX8MnjsWVsKYQB2shPShJJTI5lMLyoa
         0tnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485564; x=1798090364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcDGWt5XHcMXFuIudf4OdId7npNOPuHndhQGhTiZZAk=;
        b=PtTukfCBPXzNwoLy4w9fdScq/q+2Fb44ik3UDVS+BrertJsovCSN6x/p+B2b5lduU+
         oCdpBrCR4MwTRaBhQAodCZm1gFDrsxgNPA9gJGkv9ic0PV3AR/KgNSCZ/m2K+/8Tl6lb
         WKg4+yVcrOP7gIQY3HevATbd24mEw9Hvdutg2DYcwR2X2kRydQuWg3m8nAbnNnK9Vk4X
         h8GMDmjIVtKEHlSDEjT361qidkc+oBr/NOuNZ0bgvPYiS93/OpdQz+c88oqtIc4kmxDd
         bKgOcarM/rX+ZbwyIJppSRPSWtJscm+tonD8QzC1D61Ktlc89OiEEKimsImheSPMMIyV
         UwqA==
X-Forwarded-Encrypted: i=1; AL+hErGp0Ik4Svo3RoxmWWsVp7th83/47qktHkXwlC8/1e6hRK17+FCXWlXxoVmvN0uFZTc+sbClI3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJJOEKy5gpvbKOXtXH5FPocdRKODgtekgfwPt9ZMkyVv6N5ho/
	PmNbY6LfiZFj+kzA7dt+kRdehwt/1BgZcI+U+Qk3vaoQyVfzC7dRco1o
X-Gm-Gg: AZFdTZdQlND+RWcZb2Nu7o1+gM7GaDvUIZfh4cqSsIjl004tRTbUjm6cdyP71NMe1XC
	HkvlpM7Q/8qWyT4AN75e6VuhRR11Weo0PDDHluqOQW4XKG8Ih7R1veW+DdKfbBjVCcB1AxBmjiK
	DILmjdy3CeRRoTsdXjrTjPkDlx4WBP7flDEh/HSsA1gBcMNeYx6lj2ffrEONdFvA8aq7KpSy6oB
	Sdih5zcZE45F/gtHo9O8mNrH8D2knyjz443wp3GdmIFAwMw9y9u9X7EmZeckHexF6nlB1GGhJgy
	kltvvu7VQYWEbCTASdaFJ1JLS9mi2mz/XjBm2RJ5IlnuCiekkwvwGdEBnOp75X9gCzYL2VQa/Bs
	MwOoCuf/PjnLXtxGl6TyM3DWLXvg3egLzlaru4nNuTeu6W3nIadnFud3mAIcGv4mPpCyExzQosZ
	fqZtNdGOIm51rplEtIP10qsR8lCY/3qeEzR3Kr0l6sGp31hsObs/LNZKDfwGPVbQD4n034M+/Em
	CwA1HYPUkPwXQzOGw3zczVr/oqfGD1/c6EN28atCXIY+UNy92B2OVJXUq6agnBidqAWcZ8/Jn+g
	yFrWix3+UGujtHMzeVV781mXuA3A+uKIx+8OyKpeocy5XDxsB5jT+QYwEsARq79g0cneLn8Rpd5
	O4Ov0qliO2lruX4BTuQ==
X-Received: by 2002:a05:7300:cb85:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38a725f1210mr911834eec.22.1797485563487;
        Wed, 16 Dec 2026 21:32:43 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm7421996eec.16.2026.12.16.21.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:32:43 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: target: core: Remove DEF_PR_REG_ACTIVE
Date: Thu, 17 Dec 2026 02:31:19 -0300
Message-ID: <956a588e-2e9f-4bbc-a73e-1337590be237@gmail.com>
In-Reply-To: <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com> <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>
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

Since the previous patch core_scsi3_pr_seq_non_holder() looks up the
registration of the I_T nexus itself, and nothing reads DEF_PR_REG_ACTIVE
any more. It was the only bit in se_dev_entry->deve_flags.

Remove the flag and the field together with the places that set and
clear it: the two set_bit() calls in __core_scsi3_add_registration(), the
clear_bit() in core_disable_device_list_for_node(), and the RCU lookup of
the se_dev_entry in __core_scsi3_free_registration(), which existed only
to clear it. The se_dev_entry reference handling around those set_bit()
calls is unchanged.

No functional change.

Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_device.c |  1 -
 drivers/target/target_core_pr.c     | 10 ----------
 include/target/target_core_base.h   |  2 --
 3 files changed, 13 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a91f..069cb3d468 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -465,7 +465,6 @@ void core_disable_device_list_for_node(
 	core_scsi3_ua_release_all(orig);
 
 	hlist_del_rcu(&orig->link);
-	clear_bit(DEF_PR_REG_ACTIVE, &orig->deve_flags);
 	orig->lun_access_ro = false;
 	orig->creation_time = 0;
 	orig->attach_count--;
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index b8f8f41aef..d5f6fc7fdd 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1164,7 +1164,6 @@ static void __core_scsi3_add_registration(
 		rcu_read_lock();
 		deve = pr_reg_tmp->pr_reg_deve;
 		if (deve) {
-			set_bit(DEF_PR_REG_ACTIVE, &deve->deve_flags);
 			core_scsi3_lunacl_undepend_item(deve);
 			pr_reg_tmp->pr_reg_deve = NULL;
 		}
@@ -1177,7 +1176,6 @@ static void __core_scsi3_add_registration(
 	rcu_read_lock();
 	deve = pr_reg->pr_reg_deve;
 	if (deve) {
-		set_bit(DEF_PR_REG_ACTIVE, &deve->deve_flags);
 		kref_put(&deve->pr_kref, target_pr_kref_release);
 		pr_reg->pr_reg_deve = NULL;
 	}
@@ -1340,8 +1338,6 @@ static void __core_scsi3_free_registration(
 	const struct target_core_fabric_ops *tfo =
 			pr_reg->pr_reg_nacl->se_tpg->se_tpg_tfo;
 	struct t10_reservation *pr_tmpl = &dev->t10_pr;
-	struct se_node_acl *nacl = pr_reg->pr_reg_nacl;
-	struct se_dev_entry *deve;
 	char i_buf[PR_REG_ISID_ID_LEN] = { };
 
 	lockdep_assert_held(&pr_tmpl->registration_lock);
@@ -1370,12 +1366,6 @@ static void __core_scsi3_free_registration(
 		cpu_relax();
 	}
 
-	rcu_read_lock();
-	deve = target_nacl_find_deve(nacl, pr_reg->pr_res_mapped_lun);
-	if (deve)
-		clear_bit(DEF_PR_REG_ACTIVE, &deve->deve_flags);
-	rcu_read_unlock();
-
 	spin_lock(&pr_tmpl->registration_lock);
 	pr_debug("SPC-3 PR [%s] Service Action: UNREGISTER Initiator"
 		" Node: %s%s\n", tfo->fabric_name,
diff --git a/include/target/target_core_base.h b/include/target/target_core_base.h
index 002b0fc575..dbd6e872a7 100644
--- a/include/target/target_core_base.h
+++ b/include/target/target_core_base.h
@@ -700,8 +700,6 @@ struct se_dev_entry {
 	struct se_lun_acl	*se_lun_acl;
 	spinlock_t		ua_lock;
 	struct se_lun		*se_lun;
-#define DEF_PR_REG_ACTIVE		1
-	unsigned long		deve_flags;
 	struct list_head	alua_port_list;
 	struct list_head	lun_link;
 	struct list_head	ua_list;
-- 
2.55.0

