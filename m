Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983207;
	b=iql21o/vrbSuh/TDeXUHF8d1dBp2tZSHq1nZINJ0zrbXstnCIFJ81Q0TKd6b/vfUylJS
	 Ag7YyPShDvCDvL1GCOr+F416ovBERhk+PI5McUPkgrq5aUJqlHBkI0yP1TEwC5QCU6gSx
	 UaqQbuekvIHHiL52LHcvb762OGc1CTRuepNfdXzjBs0kmircg20rZ6W1UeW0EwdTm1zrF
	 BCa3Zzy6Fjz/CliRTJ9zyQ8SIqqu2g4LSG5sZozTFxCqPrDATj4KEuIbkGc/RMOwBQPvl
	 IY49jeuLcVXMC4Ql53XEuFWs3yZzKE5/D6LzoSzSOmRBZcHggpwXjr37jrPTAtPeF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
	b=FFMxx974jutpc5oc3DQ7sSXwwmi2ZscmbtucWVA1IKkoxUBI9KkpkoM32ngVxoIZuuKT
	 eVBXZeW8JO0/gwtTztH636bAvfmz6KTNT0WyIY/oSrcfh+IOLLZB2VdgqaoNqJwkEeHTm
	 B0ytx5q7BR9frqDXGlj9iK2MAPSnHhr2xD1NQAhmOQfj16b2GQVHF4Pabp4ivtsZ7YIaG
	 5kHC6Qjo4BFoTV559/Iqa4Wyke7yc3eAYVkaef19S+G8ARclkx+ErpDIVvV1BqGn7ZdXX
	 +2UPv9yhWipVTyUZP7Sy1rhzY1gQvFgxCEa7xpEXXKGjcSsz2YSxUeC9LR1JG8UjrCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106DB606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 23:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106DB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3026353eec.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983206; x=1798588006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=drr1FQht2g1AG1MrdYTO4wrN9u4RnTkMkavMn1dMzyygn9gPj/AhHQgc7AbKKPXZCN
         6AyYq0jaN2AG+UHqLhE9BwnvdFpqIlhsd5ssKbAM5KGPKZCnoaswQcAHivq0ORd56RTx
         PnCdObZGMlqzovSfNS6IYv5QdbvKWoGWkuStbKaWO5E0Sk1mQybclRv0zmcc8b0x4auu
         ZrDNsr1C8U6TKv7yBJW6XqWPeKj21I/BuVVMJE7ZNBlse/NLB654zURjiIfvg+J8XM7F
         Aq93Fsd67oRj9okjRRcCrvamozWZ94zlhkBE1gM2BJEPADr5EdM7vGQmPby15PCZlWac
         /fgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983206; x=1798588006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=vokn6d4splFukiiz28zR1QNE2aDLg7ci0SD22iAjYHGMdzynm2Nay8mc6CirWDvaqI
         muJV0mZS9RPSQusA3VneoO7ohm79eWI66JmFfDfHNSkjtr7GWTO+N8rTdU7yPYdpXDBM
         IUZ+C6HDSMMz+JHov9o+Ck0au5N5qaw15dxj7stWhVhY2apIxLVkSK4v6m5f6JyuMYfE
         9RDPn1HJKVMRMEvUDgpbqMf8KStAtivfk+b+Xt4wvdYIpCqWtg5cvTlKQr8gSqNlO7M/
         lg6eSwyEZh+vMGxZ2w9bjt1ZBKoojSufg5kzYxQHn/UI7t2FtsQ1Y2mgASlAHKhSDlmX
         8Wag==
X-Forwarded-Encrypted: i=1; AL+hErFkEkPOffp7Z8iPzavJOCBaU7T/+ebbcSvIm2/H1+44IYtdsyymGx8AXjcgIM4O1ZlgTh9o/B0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCPNTBzWCcHYh3IjUawllzdG6VtPLBxskiG8wwxLb2ZxsGuLXF
	ZFk02Ed5X001mitU38COirLcBE+UOBVTxsibrW5ydK6kBkJQWUIg4UHl4fbu+CP99Ob6Bg==
X-Gm-Gg: AZFdTZd5Pk7svHFvD8i2oKyLNjqd5gF4kBnxnfFrt/2zNUEmGfrsvVf9qZNsy0H4zy+
	Bbexd5hdsJv7oGNxhYqdSMzaJqYghAB3NtR98Z1+i93RGcE5xR6kg8zytT3u0/LQiCpzLydTj+/
	ofFz8DG/tDitJZEGFz09SfgvM8ou22Ohix45fibdOPKKnHmyYpi8qQ7O6Aj66t+0w2dVAstruKS
	CS3Rg51arUmTpNsk4XU0I+yl1OnhrTz1qY/bIB+Dca6W2r8Re8YRWcP0VvD39kF0BM5dUDQ3SSw
	L1DngfeSjFt2o9hAGHsuAQ0GVA8+SqzD35rGkUAcKtxc8tXZrQV4+e12LZ3nNcCrG3R31pA4C0n
	kUEzs4aNxDgfOAPspLvEkL5OIVUd7XDaIGj3xTxHY1TKEFbQo5QDlPySj/AA8iFEs+OHT0UQBIa
	FfJhioBIkj54y6QpuPrgijwi4RpeDHm8U8MNnSCIxw+gNDMq3wus/NUZzD0fnoxjtddnA6J7Ck9
	TLy47+jJdxXtCZxj5CaTzIj2IGqjVXc1FhRAuhV4Za6kugTRDWgCtWjfc5UNc+2YnYb0kSCn0K1
	jaKnODW3debh0DCN69+2jLmQRnKysIpP/rng+4EVRKqm7A8afQ4pamc4MBRud6zk093n7cPyzh/
	6BD6M4Tp4Z9oqS2DFAQ==
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr3540794eec.20.1797983206068;
        Tue, 22 Dec 2026 15:46:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm11322573eec.15.2026.12.22.15.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:45 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/3] scsi: target: core: Release ALL_TG_PT registrations on SPEC_I_PT failure
Date: Tue, 22 Dec 2026 20:44:55 -0300
Message-ID: <71411351-4cc8-4a07-ba79-6e41575c569f@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

For a SPEC_I_PT REGISTER with ALL_TG_PT=1, the registration of the I_T
nexus that received the command comes back from
__core_scsi3_alloc_registration() with a list of registrations for the
other target ports of the same initiator. Each of those holds a pr_kref
on its se_dev_entry and, for an explicit mapped LUN, a configfs
dependency on its se_lun_acl.

If core_scsi3_lunacl_depend_item() then fails for the receiving I_T
nexus, core_scsi3_decode_spec_i_port() drops the pr_kref of the main
registration and frees it, but leaks the registrations on its
pr_reg_atp_list together with their references. The mapped LUNs of the
initiator on the other ports can then no longer be removed: rmdir of
the lun_acl fails with -EBUSY, and target_core_mod cannot be unloaded.

Release the ALL_TG_PT registrations the same way as the error path at
the end of the function does.

Fixes: f32ba612ef0f ("scsi: target: Fix crash during SPEC_I_PT handling")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 1b2d100c7c..40b919e78e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1556,6 +1556,13 @@ core_scsi3_decode_spec_i_port(
 
 	if (core_scsi3_lunacl_depend_item(local_pr_reg->pr_reg_deve)) {
 		kfree(tidh_new);
+		list_for_each_entry_safe(pr_reg_tmp, pr_reg_tmp_safe,
+					 &local_pr_reg->pr_reg_atp_list,
+					 pr_reg_atp_mem_list) {
+			list_del(&pr_reg_tmp->pr_reg_atp_mem_list);
+			core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
+			kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
+		}
 		kref_put(&local_pr_reg->pr_reg_deve->pr_kref,
 			 target_pr_kref_release);
 		kmem_cache_free(t10_pr_reg_cache, local_pr_reg);
-- 
2.55.0

