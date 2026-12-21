Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816231;
	b=Otl6L9gtJZryxjkMkp+g+BJ+oNalRUWqhY7z9mxp100XiYhRsqWvkfBcDXxNF+eo1LCR
	 u12myV//z7OkehGxNMZNniDTsXQJqsTVuZnKPRyNQzLTYp69HU8meoiZxW9ePsmtheemU
	 qrJZOknPizXf5K9n8LjrpqlMVAbH4ILwPBYXSbDz+bAOPbb+HmUjcQyG32+OPgEHBC2AO
	 kanlpOrnyYA7Vwkp7KpAcaAAP9xkaIOqw11pcVwOZG2xstVOCJZraTVuw9+gkeACfGD82
	 tGORIdgT0+KMI/MCTQgO1+I/3Skayp4H3r1kvItkxMgEOV49aj35pdK/6UPtZtvCymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
	b=x3xtyJSlU7hTyNwrTDxpW3+uqBxlWgcYUzmP8qpkcNyp3+wJYIkTnJEs/s1FW0cJcLah
	 e1pGANFiAGl4e89sH0g08/uTqPBc/JUI9GQS63+e4eV7DIljWEjstlGb5nOuUVqBbBgMF
	 5F6zo7yMo/zGMVUI9AMoxFETBim6r+xPuzxeSYH3CEyBgcCMx5M/k9LQl6brGB0lfT35N
	 uFoEzyCn5/DZ/9Q6yYZ25bCQYAdQK1YEQDrDQTDr4KeW5z7wJrce9Gv1OC8hSZhInEjHo
	 rFCG7d7gpi3/42fRccXpc6XV+1niVCtLlpcLHitHX6qNn+WeG+jzA1m6Avblc40x1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMisrIyr;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A73606A33A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A73606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMisrIyr
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-924848d319bso7627736d6.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816230; x=1798421030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
        b=ZMisrIyrXX27lNm5kgs6AJ4zoC+yKl2W2cpJXgazJVVYcVz/9NZQher/vu31SnLIpV
         5eBvRShN0Rgain05U0hIhygCWrGtHxkkOdCBf/F1bIhyBeGOLiCa8mdCy+Z4gmUdQKlr
         7SQg9SoZsQGBTXIBM1DY4iDf2w9Xnx3ve0RfSRm8Wqu1xXjUJ3hBxbrjJLB5dY3mXP43
         YN3cGBYaQS0l2KximfJVjmhQ8X6MAEpU7k8jplu3ezJooDqR/ESm0s+MjhWyAe1lGSC4
         VuNdq9J024dGP/jDcpBlHt//Hxo/EjOglTWG5VEMDCmv9q01IRSzoBB0H4IiCQAsdHU1
         25wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816230; x=1798421030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
        b=m6P+RRjQBAzmSqKBY5Kmz/yJY5zt1iwmSsmuVOenQ3E8eEa7eDf6uU5kQIgYDN9CHc
         T3WbCPyjsQEaoiS15BS11yOeyfDGCmEV3UEBliZ78Ynt1Vru4Ki5tO1KXvoG/ezfgXky
         tGcG2JmufneL1iSPlJzWgFBEXylxn0aYGH1DehpSSjOQd1JbdZhEFKoGQP9ZETK9J1jj
         fujQTi7ORbD/aCos/kFpnG5DTJijoK/9ieITNkEL/8nqTvZNIXUHjoEC2iRKe9fwLul+
         EostSUGSGPAPpTitOEl0iDsyA+xiN7j7IDbEQ6iklqI4TpzxbbpNvmEgZnrm2nvUizMA
         Nhew==
X-Forwarded-Encrypted: i=1; AL+hErGOSnGyRS4VZBZ5pT3TQAMahfXsWkrL7aVSOATL6LerSXk/li2PMI5GTBH6bJ1NjXNWd7wJPzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP23KBTukEzcG95PB+YLgd3Zf27An1+O/zL9Zo4ZiAYExUezJp
	paDo7u6dqTn99OSUvbePezmSPWMf1eTXlaa3zuw+r2PAj0ofNf1+4d7l
X-Gm-Gg: AZFdTZcHj3MTPNoKAxgCAc83M+7OqkDIaiigIAickP8aZRKb7w5jDR1ouHqRqF6XcSX
	5DHIPqmFa9cc7lV4V3qzbyK1gC86soFUlQlg/KGKqRhLx7YLTrSsHJLE/fUY6Eapr5XiyBxsicy
	wmcf/Px/l2duBkz+6Wk3bC/n6rYQ7NO4tK6p1EpeB2zGX0smiV5P39uaiRXqMHHVcVi6FZYwZDv
	pyL4mM6B7MejO0nPMAqHmbgnKItWgXdb8WHoPcLRl+J99yV4ifEBuDtc3uefzpZ9EthG4jeJB2v
	cHB/v+3uXy57zhbvWFaFFM9TfkbovCsaMtEeCzsP+Y03qwr9mCwXQmY2OvJ3ue1h0f+O+wUpd/t
	HTauejXBYtL9nMCo7itXpkPMd27YHnpCSBPgbHCgGyKmOiy8KIRq8ctdPpq/K40f2ulK56cl3Sk
	Fsypg8akr7lYMLf0iKpT+dv/8GYeK1A6WiaLoGkGcx8Y4bZvsrvFr4zGiZGJLqeG8t50pfBPnIw
	84qh7xZD0rFn3+YmNn1tsG4R+LU3xSW8xjzCvsOlY6XFaffj72MJpkEJjRylDIR6x00jXYSU1UX
	+O0zuMVasnKU6OwlObNFUDD0Yu/bh0aCsCSRpzVgrreTAyw8F+fgZYPLS8MrEvx8Xvc2fluH5qF
	wzzU2mr0/HUEkfjy0Eya2x1EMtQq2rpWCGW2jgAuaDrndiPBNAhI=
X-Received: by 2002:a05:6214:3202:b0:924:948e:9dcd with SMTP id 6a1803df08f44-924948eaaf0mr9695486d6.31.1797816230475;
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/5] slimbus: qcom-ngd-ctrl: Cancel ngd_up_work before removing the NGD
Date: Mon, 21 Dec 2026 01:23:34 +0000
Message-ID: <20261221012340.24138-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ngd_up_work is never cancelled, so qcom_slim_ngd_up_worker() can still
run after qcom_slim_ngd_ctrl_remove() has removed the NGD device, which
frees ctrl->ngd, and after ctrl itself or the module is gone. The probe
error path also removes the NGD device before releasing the PDR handle,
so a PDR callback can still run against it.

Cancel the work once the notifiers are unregistered. In the probe error
path, release the PDR handle and cancel the work before removing the
NGD device.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Fixes: 2a9d50e9ea40 ("slimbus: qcom-ngd-ctrl: Register callbacks after creating the ngd")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index bfd7084c8..1f07d49bd 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1758,7 +1758,11 @@ static int qcom_slim_ngd_ctrl_probe(struct platform_device *pdev)
 	return 0;
 
 err_unregister_ngd:
+	/* PDR callbacks may already be running and use the NGD */
+	pdr_handle_release(ctrl->pdr);
+	cancel_work_sync(&ctrl->ngd_up_work);
 	qcom_slim_ngd_unregister(ctrl);
+	goto err_destroy_mwq;
 err_pdr_release:
 	pdr_handle_release(ctrl->pdr);
 err_destroy_mwq:
@@ -1773,6 +1777,7 @@ static void qcom_slim_ngd_ctrl_remove(struct platform_device *pdev)
 
 	pdr_handle_release(ctrl->pdr);
 	qcom_unregister_ssr_notifier(ctrl->notifier, &ctrl->nb);
+	cancel_work_sync(&ctrl->ngd_up_work);
 
 	qcom_slim_ngd_unregister(ctrl);
 
-- 
2.34.1

