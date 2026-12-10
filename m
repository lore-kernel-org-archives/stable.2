Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921317;
	b=NJMBdmAdEOFfueu2AYw7KB9HgSd+yifc9ZWu3Eu849aO106N8YxBdxAzCSoViGvhrio2
	 lqyWgvGFZPSxUZl0jYlsYctwQtq/0xGqPouFUibVwx+tQF+j3KZvJRIKWGPJ0K4ru6d48
	 awk0esDWCI3VuTxZhs8beE6nfEwBNuX90dQMA75f3ckYKRCna9h92qlHOIvvtIVPRpJPI
	 lIexwF0bgPSYXyaEL/P/0nvspfbNOxZTL0i1p+phn4xU0tO1al/8RWoNsjiiZHvyGPX9M
	 ynJdMTrL9jcGjX9RSeWUnKxm6RO/Xlkkmc0kHCJk7jScUwr/diDH03OQiKrZw7sjePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921317;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=pI1Hkxd351vcmmOgzEUlBqERoJgqcEvEq1O1+UIU0jU=;
	b=ZyRhkDoCDkMVtj+lqFB3e2TAhmmeQZf2eaHcbqcdxPOvO7ymx5Vc/3EIqcGZr1gQYGl6
	 nDu7u7uvyMRtjc92QSn8tUScX2eCIjUVMMPpr9FPKBgrr54sOj38vVxj7zsmisOaNRdA6
	 EFNEZtWSfyAkfw201pNh6cVeyojG6RWJISzuq1923Fc9ox3F2OUmn2N8dDmq0Ix8FwbC3
	 nB/mxPahQqk3TKh8MvOEP8/Moe7XYctgxtiDIebO7hs++V6XIwn3sfPlSIUblp5yAS/L/
	 rdr4vBgalPmwvwNM87j0zmYQXtqiwo1QhknRkQYAexw+Mi/W4OanyYX1Zl6CXJiqhRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fE98j8BO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xkLWXF2b;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12D0606A6A4;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12D0606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fE98j8BO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xkLWXF2b
Date: Thu, 10 Dec 2026 16:48:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921314;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pI1Hkxd351vcmmOgzEUlBqERoJgqcEvEq1O1+UIU0jU=;
	b=fE98j8BOSPluRj2EeFGNHqLI7ORPiOPGzdQcFGBxXblP8YAEuYsMCyAiIlX48a831D1Pf0
	Hu+d0Cdvb9HrPu0nxmTQHOLl5GcqrTzsHBnP7HX9utt+E8D9JXVdyW7LDPWu7cMHeZURfW
	mpGKET971IGun0KiEUfXucA94pH04ELyPbbHfAVXTgnde0LDGdqv4fAJG+Rg5rXJ2B7UKS
	incxCGAUnd5JtgVoLFhEHfeEZvyAzmMj79JNJlW0k6O7DytpdLwWQBrbnMi9KdTJpWz38R
	8VVuHCIPCkgG5vNMf9H7YkFYeUcHMAPXIupq9YnZQ8qwUstEi6qh05Kb70HYnw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921314;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pI1Hkxd351vcmmOgzEUlBqERoJgqcEvEq1O1+UIU0jU=;
	b=xkLWXF2bNjykJ+7h8DuXRjumgN4ryWDAg3rA+Sf5cTMmLFt8/ymL8AfXQmTHxynxhBXiSc
	XpvqS9hMogHFVWCg==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Invalidate ITS device cache before
 freeing ITT
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-7-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-7-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131358.3158169.9316918445291690274.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     c0ba6ad00c35bba95bfc668537c47f87c015630e
Gitweb:        https://git.kernel.org/tip/c0ba6ad00c35bba95bfc668537c47f87c01=
5630e
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:41:00=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:02 +01:00

irqchip/gic-v5: Invalidate ITS device cache before freeing ITT

A cached device table entry can still reference the ITT after its
memory is freed via kfree(), even if the DTE has been marked as
invalid. Once the memory has been released, it could be reallocated,
and it would be unfortunate for the hardware to interpret this as a
valid ITT.

Invalidate the device cache and wait for completion before freeing the
ITT during device teardown.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-7-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-its.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 8628de3..4de07bb 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -556,6 +556,7 @@ static int gicv5_its_device_unregister(struct gicv5_its_c=
hip_data *its,
 				       struct gicv5_its_dev *its_dev)
 {
 	__le64 *dte;
+	int ret;
=20
 	dte =3D gicv5_its_devtab_get_dte_ref(its, its_dev->device_id, false);
=20
@@ -568,9 +569,10 @@ static int gicv5_its_device_unregister(struct gicv5_its_=
chip_data *its,
 	/* Zero everything - make it clear that this is an invalid entry */
 	its_write_table_entry(its, dte, 0);
=20
+	ret =3D gicv5_its_device_cache_inv(its, its_dev);
 	gicv5_its_free_itt(its_dev);
=20
-	return gicv5_its_device_cache_inv(its, its_dev);
+	return ret;
 }
=20
 /*
