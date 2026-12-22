Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983203;
	b=Bw+D9eCpgfSZZwGEVNAEJmW7s2kG7GUfyvUZul2fY3bEUN3Y6tmdioOM/x24eDjr7R6A
	 1mgS41mHdBHvSnorbfBRJxUb8l42P2j1qCKE5bUXGy1UUi54iLF/SgX6U35sERGTmZHmK
	 1aZkkwuB2Sf0N/Qz/5KqN9LGHlGRNINjb5g7vR4sFFwCaSdd2kNhndmNsiLO1OGom4i65
	 Gg1godlcQHWjWhAslzX8xyCroPNlB2SOJnBe+Yv37bZuWn3g6m8lSg9vaPGDJ/jbzWaHq
	 AZHLwJgett3c2JM9mnkEslJWqDEo/4WNgtewV5OqgOws74DMb2CQ4KSBgB7EFpON+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
	b=e54h5KKxG1AXRniK2xnz+xYDDFzC/22eTepYCafh2tv4RcaxQ/bnLVOI+oTHOFznBhu9
	 WtcknSxKNo69SRuN+QqbkKhMvNCmFn7eKvYhUUcYIeZpHUrpK3KVLNMojE/q40s29JrA7
	 ZUo85kQDSW6SRwXD7ggOH2YHC9Re/Pc67WSKcoxrFzcr4clQmavOk371mNe1QTT/80Qrk
	 oK6oW4YGUBksw7Cu7v496hOSnqR7Plsy8yCBPlYasB6GDmiZGhQDvrQwEL9REue74ddaW
	 A3D6uGpKyPV+grwgggFZfFVNX5Y60l2GqU492WAXHp03sZvwxOX/B0LLiIeqde9b5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB5A606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 23:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB5A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2559746eec.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983203; x=1798588003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=jWyLGXJrX2bJrJpQTHLZ7kRtt/rZaeRINEzEm6/igI8QppSq3yjhU7D9X8wpd7ycNb
         Eoqdn7OeL5TycxCQ4EH36qDHKlLDiFj4Wqlp/Q9DLfdAFjeitJSWYTELkJ2ZJu6gG81r
         WptjGGluiXdy7rcELNE+8xOXJbWlxvqq1rmHInwdaGFu8sIXNk2Mv3usJXR6xqmb0e0q
         iK/CFzcj3V3aT1c3go70U48nwJhion2zAblUWoGsX9FbYvYQ8vN0V8IVzRK7iUMK8d5n
         MPMQGq2rUWmdRBKebP3MLO9iXpFOo3LR7CtvVPqW9Y2czMeJD+qIPD1syelx1wk2ivw9
         1kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983203; x=1798588003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=vjeVuu/mYo/lkqt7dLaxNLK6IhCXJDTNfww5YNvA0yvWeIj4UBqsnXwFHHOfdHR0Y+
         wAEbqG49h4jQ6JTEuxn7G+Qrfs+Nib/cT327W32qAmT4X3kk7SfjEiJKNaz3GBQpgxZP
         pChR6VXVc7W0i4KVc74pgs7BK9kBxkMFaPQYaz5Jo91XGTAmslByI4B7e5o6ZLrKokpJ
         AJhYbrN5D3NTKB9R3Au5/DnFx+TR7B+uqd2K+G+oUX1QCG+Cxd0JJ9M+9HwujIWL09+v
         cRboIr5F8RyW93YV5kGz+iqzbJ/mqA7ciOKq+sIkPjJlKOyp2L7rVuaXcsSJ6t7zLi6T
         J94g==
X-Forwarded-Encrypted: i=1; AL+hErGRwXR6jKjR98VqAqlFpxirisFvXK3GL+c8JZ9wK/lySW3e28cr9uc/HU54PlK0pLXIL5HKhtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLPAlICOv+WiVqq8Ub4W/3E8l5i94l6rrKRTSaCgA1BELd53xs
	sk+AQbY0edSALVF4jM48b0fUC0uUwEvEBqLGClWN4DcGBUJ4u1dFvTlL
X-Gm-Gg: AZFdTZcC+ATxO53Jm9KFO0E+1nZ1J1Yj1P1O6oGx7rPea2f8K3hxXFGLvFtr65HVgKx
	SORW6xaDi41LO3nGiGMmtlG9B+cUgvlG8V0WPa+bH3J+FO2AaHJ3fhFyLAZgLqkO/nXjH3CIkhU
	FC+FIXFpWBetjFIBtbg1VHVtE5QS6B+JdskjiFF65IuT88DoACZA1+hi9yLUk/ahx5e++KcB9OY
	ticC/NpcmNuFW4Puf1DWTRu3rVdz498tZu+P52VoJ0qFX0LQMjJqIHpL3RQS971PeDSnR5Ej3ov
	uWBKAaPekXQLXC9OvR5S2oBTAypBRVeZNpjL6LhGi0tpNMl6H8JUENxfDf6M7Ilbv51SVJTU4Cu
	D0x0znpucs7pRwEr0OircKXaVTnIy2esYxsGjr/0ncb7G1eJJJ/dPefa6U4+5e7m3ED/rVmj2uH
	aNTJbhQ3YQlspVB9OaKGddGNPGHecBvMOpmweGIt6aaAkS0CMvwPUbd8UD/BS9Dyx/DWTPOKlsW
	4vCQmWdjl6WZGzRq1DELBGdSDRNwlxhzLFMZjklOism7XAqLX+szppzjmVPHqRcjXDwGGh1B2JW
	noh6zdo49D9fkPrOM6tHcSmL6abg0ha9cRVtE5a3C3URrNbZdxU/34co16LBWmICOqWw+jZG71T
	fBPoYkIYtjVqtdtpkHDU=
X-Received: by 2002:a05:7022:b149:20b0:1c8:99ea:9d02 with SMTP id a92af1059eb24-1c9b76f8f9fmr3346552c88.10.1797983202355;
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm35176367c88.9.2026.12.22.15.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Fix pr_kref leak on ALL_TG_PT registration failure
Date: Tue, 22 Dec 2026 20:44:54 -0300
Message-ID: <f859568c-c236-41ce-ac11-6581c2c2add9@gmail.com>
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

When __core_scsi3_alloc_registration() is called without a se_dev_entry,
__core_scsi3_do_alloc_registration() looks up the entry of the I_T nexus
that received the command and takes a pr_kref on it. That reference is
normally dropped by __core_scsi3_add_registration().

With ALL_TG_PT=1 the function then allocates a registration for every
other target port where the same initiator has the device mapped. If
one of those allocations or configfs dependencies fails, the error path
releases the registrations already allocated for the other ports and
frees the main registration, but does not drop the pr_kref taken for it.
Removing that mapped LUN then blocks forever in
core_disable_device_list_for_node() waiting for pr_comp.

A REGISTER or REGISTER AND IGNORE EXISTING KEY with ALL_TG_PT=1, and a
SPEC_I_PT REGISTER with ALL_TG_PT=1 for its own I_T nexus, reach this
path with a NULL se_dev_entry. The other callers pass in an entry they
hold a reference on and drop it themselves on failure.

Drop the reference in the error path when it was taken by
__core_scsi3_do_alloc_registration().

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 059ba8a452..1b2d100c7c 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -854,6 +854,12 @@ static struct t10_pr_registration *__core_scsi3_alloc_registration(
 		core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
 		kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
 	}
+	/*
+	 * Drop the pr_kref taken by __core_scsi3_do_alloc_registration(). A
+	 * caller that passed in @deve drops its own reference.
+	 */
+	if (!deve)
+		kref_put(&pr_reg->pr_reg_deve->pr_kref, target_pr_kref_release);
 	kmem_cache_free(t10_pr_reg_cache, pr_reg);
 	return NULL;
 }
-- 
2.55.0

