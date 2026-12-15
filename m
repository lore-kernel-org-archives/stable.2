Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353724;
	b=2IfgbNSphLRM4qNe2ns3Tw++xq5e2paifYzgWUd2P09VqUaQc7dR5tVJqGdzRBBeqAVd
	 3MK7Cn/Q5RVHYh8pLtI5ZSW83pDNvglcqQCL6SJs0rWkNyAsXyvJ62R1t3rN+E5ssXZ8V
	 Jf+VGaN9x8SssFdDaJb+MvkNtZs2srqleHVr/m/dfJvaoB+3+lC8JJrrGz60LdwMA/bTk
	 UnYQzCyN1F2rzRcX640nefmREvsLyhdKE2MqvVGGjpbOHnEANCiemgKrSOWzRfXp3j8fy
	 6CygwCrJ/GAdpnBkqSSNwOP7HF4tch57NLytaN9GPVvGMIH+Q0rCATsYFnT+dlJ/ynA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353724;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pxHUsQZ7EculBz1iUJFXDASi/1tpdCUWQehI0mqpCCM=;
	b=wQpgkJf6F4SI0vF5We9x6vGzcJa9zoVLRPrk417PG19eGfJxUTQPmbytiaNIaduoMwAr
	 GYCVtWLo9soJ0R4uIYjEwI6R5ddlXTgaeFaLsrhiZJRIXaQKsJsjfIVdKJZNccp7kmzOB
	 QR7MWuzYaAcwAs3h5gc3SK9vH4jYFDatfo0xg+NLBgPNlPhcduzAEcqICCiAxQ82BYp4F
	 rLwo7jxSd2bPns7uulBVvePvnzqVdOWKxQjnDRqwPwVWSl8cbTWN9hgGBJyfxulqntkTa
	 EWBtSyASeJEHfo4k9dJMqAXnUB1NKg+SmiKAO9yX6/fzhFJ3ihHnvsTRzkDc+Cwe3pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=M4fZDu9O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC7F606A31D;
	Tue, 15 Dec 2026 16:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=M4fZDu9O
Received: from pengutronix.de (p20030102af17cb0001c2620096965fa7.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:1c2:6200:9696:5fa7])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5CD92205A9F;
	Tue, 15 Dec 2026 17:55:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353718;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pxHUsQZ7EculBz1iUJFXDASi/1tpdCUWQehI0mqpCCM=;
	b=M4fZDu9OEjM1zDmrcRQxmAwMCyBMqO2TzOSOWBQ7hLNtvibip77QpRKTO5NGavkb0IBZr5
	2IxWdrcyBsU9EfMkbLXrOjCeo5xbYzK/ybrplq3oZG+Acq7fOeFLpgUS9qc52DP7i3cCxk
	utd3MAOY74TSIIUF0S7DOxKcComQ/i9RlTBUvl83PETjrukMltYfYNEMkERg+06UEUQQqD
	aVTaaz5mpy5qN29CiDfBXg0onqtZ0KNmUI7BxMtn4u1axt/hqNP8sbclhApYVaWOTwhIyd
	/g53TrxJdwLx5ewLbyXs61L/c6UnPqZfFkvqNCS2R6pWNk6DniI0kjFFhmxKSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353718;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pxHUsQZ7EculBz1iUJFXDASi/1tpdCUWQehI0mqpCCM=;
	b=Ls6c7FFIvojp3Ow9BGCLxOuBIbubXQ+gOJfbND4W+kQLYen8wpT82femqZ9V8uZezDqkMz
	m8jXTY764GNEMMw+3wqOI7EOgktNK3YRYXRjJOg9geOYahLN5xVaTlSNJ3Jj8DL2ABU4KM
	jek9uSEkl0t2aWHwYi3O0BWq3SFfp6xk+C9CcsrRFOrDplfOuXfg8XgurN/pzwxRKSMqlh
	buwArEjDruLm14MqAyriA5mgqBvRi5uDoYy4oc4g86E5sWReXUCfP+6/ZblKSXUtPfDgVE
	3tfPYt1NJXWpfg22tlbwe0tsYJsDw8bGhF/3AnZRcF4S3HHXF64xUMrzB23+rA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797353718; a=rsa-sha256;
	cv=none;
	b=ZpD4I5PAAM4iJcusSdOn0NjRLqp0UdZfFsTMXRwF+uUTiNp5sRb5TwOWCa1foa7ZquVqFH
	PtNqRYAnzStRx8bIJemghNYcKOZRXPBOkwvAGvJNu9KF8gP6CA6b9v2q5ZU6jGBEM7BKB3
	h28LnLg7AcTATXJKS5h8zGCK+g0zCkpJMuOrie6wdB4eVW8SkGSpFDezou1i3JjIebMq/v
	ASt/fXKbimQ6jnu5gXqurCTcO1l9ym9YyGzGjIdfGJKQgaaDD687GERB9E21OWFEDvPUf8
	P9h5vA1BAFArDTx7y7/IlwpVu1nj0I9BCWjakRAz1KfMGClxoL8MuO3Dvln5pg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 17:54:55 +0100
Subject: [PATCH next 3/3] siox: siox_master_unregister(): fix potential
 polling thread leak on master unregister
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-siox-fixes-v1-3-dd1090dfb875@pengutronix.de>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
In-Reply-To: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
To: Thorsten Scherer <t.scherer@eckelmann.de>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Gavin Schenk <g.schenk@eckelmann.de>
Cc: kernel@pengutronix.de, linux-kernel@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=7ljOKNwJRmKrU2gIzF58xMSasR/eQef5aKDE5fvAZVU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWLHgesjXmXRkvB8vx30rfN895YP6NbZODvlXa62VuC
 4+rq6871lHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJvDvC8L9aw3/Bnb6pPhaJ
 ZpNEP557vfNYYeI+kVenrzn2v1ZjEdZn+B+1oJDTufzsjCxd72dzwtnElFd+0eV+OXH6dDFhs+9
 AOwE=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

siox_master_unregister() stops transfers but leaves the polling thread
running. The thread retains its reference to the master and prevents
the master from being released.

Stop the thread after dropping the master lock, which the thread also
takes, and before dropping the registration reference.

This issue was found by our static analysis tool under development.

Fixes: bbecb07fa0af ("siox: new driver framework for eckelmann SIOX")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/siox/siox-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/siox/siox-core.c b/drivers/siox/siox-core.c
index bd50ee9bfce9..f9f677711761 100644
--- a/drivers/siox/siox-core.c
+++ b/drivers/siox/siox-core.c
@@ -799,6 +799,7 @@ void siox_master_unregister(struct siox_master *smaster)
 
 	siox_master_unlock(smaster);
 
+	kthread_stop(smaster->poll_thread);
 	put_device(&smaster->dev);
 }
 EXPORT_SYMBOL_GPL(siox_master_unregister);

-- 
2.53.0

