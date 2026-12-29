Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544768;
	b=Qkmzy+h2okke175qmbWeYH6X8xSJnSY9Qda5tTtwhIAUJjAZ2IzssSXJNSERx4tmhsZr
	 gf33TfKp42tpxWaBAqTqI+NxdKUPAG2zo7eXkNcnGJ3tYKHCGoUmoisHpONGGxLuhHT5g
	 C6cJ5fGYkmz1cM67WcpG5qN4XRK84GRLGJ7jsGWjxaz8xNlky+E8OIchAutA5FlCZse7A
	 yH1I6HSL2IHs1kzwkbpoCRvXX1MEVplux6vHIQjHEWmW7c9qUmWpSVxp546KHcvjRyT4P
	 K1KbqpLzGpQ1I34favX73fl95Qqj/JW+PfRkrTbkPTugmv4gDGBMS/npCNGdwrcwDdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544768;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=HLTGB6/Af4TpxGpYP/oeK+PCYhPs00SDR50WDUXJnrw=;
	b=kGnkdVT2AgddepPyEF3MFSDT2XTVvUl40ydE1ICCFk29HGfIydiDPD2e8Kv0Ssol3YXR
	 xevvK0hIWCYY6sJ+yQv20YQ2GsgZCr60gLIh2hcmHe3OZOla27Mv9sU9LLwFjV2/5N9AW
	 mHH+1NUd2SfUn9oyc9dZbPwqz1LH9qLRPHXqWlHNHEWNAPQcAMzG2LJKqKELWp1WKqlGk
	 dJl9lIwnqc5lho4IufOB4w/2nMxYckjqGob9lnxN2t/e1wtvgcQtvWVDRLf6R0l2zMDUL
	 mf8SeF8+RdyJI9YQCMCghVFII3vlw/xqvqW1AN9SYH/vhsRzIrx7SVcJMxJUle8VPVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=LF8VO7Xd;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF1F606A330;
	Tue, 29 Dec 2026 11:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF1F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=LF8VO7Xd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798544764; bh=/NkKN+EOH+fdOfthICGFrHsVnADmg97iK3FvrQsy6Y8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LF8VO7Xd3gJSI2wpayBCafT3N3yZ3FO6+0MAUODOL9pJtuHAHUJ6xq2oL5TOqts2s
	 Ll92Z1BwACTmhohv4A1NLdecENBq6wPdd1hiH/Br8jO7zoKKAgtAqaYGoEQnM39D69
	 vQrWfGHVjHfxJu5n72wjY7mtMKnFZaPYkaCDPCpoV/CQQpuaTGc+kapHHdTq+AySI5
	 4wQScKETueIFgcg5Q9qHyTFwC90iPflOKBEp/dtQc2zYsk6ob4GdI37r9Zte0z+NxV
	 ElrA6TCDuAh4TKS5Eh4up4diFb6XhgUBZ4T+kjZL1Uum4Z/wUZDIkrUcyxvdNTHNRR
	 eiaaf56D7W+4g==
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jzBHJ6ZMjz8PkS;
	Tue, 29 Dec 2026 12:46:04 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jzBHJ5rsKz4xqK;
	Tue, 29 Dec 2026 12:46:04 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzBHH5mJGz8sft;
	Tue, 29 Dec 2026 12:46:03 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 3BAC7802F4;
	Tue, 29 Dec 2026 12:45:56 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] soc: qcom: pd-mapper: Make room for the crash report
Date: Tue, 29 Dec 2026 12:45:16 +0100
Message-ID: <20261229114547.322819-2-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229114547.322819-1-kernel@phwe.de>
References: <20261229114547.322819-1-kernel@phwe.de>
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
X-PPP-Message-ID: <179854475649.2697614.417371722954563521@mxe95c.netcup.net>
X-Rspamd-Server: rspamd-worker-8402
X-Rspamd-Queue-Id: 3BAC7802F4
X-Rspamd-Action: no action
X-NC-CID: nOw4nisyqkrhL3anR0QrIo0UOdOg9mjpQ1ixVsAZtQ==

The receive buffer has the size of the longest request for a domain list.
SERVREG_LOC_PFR_REQ can be more than four times as long, since it contains
the reason of a crash with up to 256 characters. The end of a long report
is lost. As the decoder doesn't check the length, it reads beyond the end
of the buffer, and the driver prints this data:

  BUG: KASAN: slab-out-of-bounds in qmi_decode_basic_elem+0x81/0x200
  Read of size 1 at addr ffff88800341ccd1 by task kworker/u8:0/12
  Workqueue: qmi_msg_handler qmi_data_ready_work

Any local process can send such a message.

Use the size of the longest crash report for the buffer.

Fixes: 1ebcde047c54 ("soc: qcom: add pd-mapper implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Philipp Weber <kernel@phwe.de>
---
 drivers/soc/qcom/pdr_internal.h   | 1 +
 drivers/soc/qcom/qcom_pd_mapper.c | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pdr_internal.h b/drivers/soc/qcom/pdr_internal.h
index d867e9b5e973..48e0d62a42ce 100644
--- a/drivers/soc/qcom/pdr_internal.h
+++ b/drivers/soc/qcom/pdr_internal.h
@@ -19,6 +19,7 @@
 #define SERVREG_GET_DOMAIN_LIST_REQ_MAX_LEN		74
 #define SERVREG_STATE_UPDATED_IND_MAX_LEN		79
 #define SERVREG_GET_DOMAIN_LIST_RESP_MAX_LEN		2389
+#define SERVREG_LOC_PFR_REQ_MAX_LEN			326
 #define SERVREG_LOC_PFR_RESP_MAX_LEN			10
 
 struct servreg_location_entry {
diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..94f68a7d6a5b 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -736,7 +736,7 @@ static struct qcom_pdm_data *qcom_pdm_start(void)
 
 	INIT_LIST_HEAD(&data->services);
 
-	ret = qmi_handle_init(&data->handle, SERVREG_GET_DOMAIN_LIST_REQ_MAX_LEN,
+	ret = qmi_handle_init(&data->handle, SERVREG_LOC_PFR_REQ_MAX_LEN,
 			      NULL, qcom_pdm_msg_handlers);
 	if (ret) {
 		kfree(data);
-- 
2.53.0

