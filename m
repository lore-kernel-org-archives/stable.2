Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417545;
	b=NPgl046YkZj+vhKpYfqleRPXNVEpkhpCaFyTdcX3IoURfnOwyoxrQYwme4fRaOofQski
	 gDaedpCz/Q9FkrD/YV6h4ntWUxFY3B81DHKftw/GxONs/Wu4aYmXi3oG9/59w57ravQRK
	 rYEp6QXOjCF8ekcI9ak0mjSfSuCGX+GV6k1/SPceArwlPbaXc0VEHFZGnucbYaIVzcY3e
	 FCZKjpFCsSO0K8doMQyg8/3wX5udhtc2pLKXz+Cf6h4Q1zMvb5MWEb1EnhspUSH37vDWc
	 MWMfCAsBTPkia1S4wDmWdGylxRI5ab4uygrsXZ899tgggCoh27zXsb1I72VEWXoA6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yt9CRR9EsS6q5nCYzF2XuO29NrTHxZw+AG2u5F2PYQE=;
	b=j8A1NP09CUiNRVesHiKs45ukOv+O6RHRBhGsNk+P9EZuTkMW0+OU8Ir1wmCtwSRrIu1w
	 Rca0DoX0/EbvCRF7eEofDB2XNlfa0QXIcpCyQSBcuVsLspPrqjaC1WskOrVKIqDrwcozU
	 pjX1mIK/HBaLrfeJ3iOx5x8966uV0Tr7dO3pVMaXVZKhBwHqrfpxYHzwWNmFAsR2cKNhc
	 94jcZ3auJBmUhxANe6bKWBlkS0EhQ8T9KIxcQM5AnnU6gISr6MFzROaQVkt54c74tsRdG
	 W3EQe4kl/dUTDFbk3DvdF1AvDtPxlVrQKObpcM5j99WcOJwjgJ4hn4w04NHX5m+si2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xI6m3Vgw;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E298F60A2601
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E298F60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xI6m3Vgw
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2314622c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417544; x=1798022344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt9CRR9EsS6q5nCYzF2XuO29NrTHxZw+AG2u5F2PYQE=;
        b=xI6m3VgwUabcCYtnDC01/gYrQ4W3IVPPQxi64KoDEdwPnfKpZTyR7p7U81gZc/IFD5
         fRTdya7wK6ifsr5+jfM+ayqXDOFI5T98kUW1VnUp4SmonjrN3fKKf249Wwbqa/qAMqni
         dbTTu0/4hwmFRpHp9249bRTHVX8FeJCWyXitd1IQa9jXW4RtSJJqUrbIgszSkldqCZ97
         kONJIF8KQXBN3Dbgwk68MtmcVWHBteESq0c5PmKLg9zApI4vp00w374AFM8QEEv18h4O
         HvkTtqEtpk8cih+59TCpu5+0Rjsi+wuU6giXkIn79kOFLtvnCwj5xLRdocVPx62JQJpH
         I+SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417544; x=1798022344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yt9CRR9EsS6q5nCYzF2XuO29NrTHxZw+AG2u5F2PYQE=;
        b=cJtEdSL6dOvFmTqw6ZtL22NKRJEDljN94Xsq84G31zCjbI4z+qdYLCvPYJZwKq39vC
         f3z1vl7eEx2+d/1jBcg6/U68go+hI5UAijCUnUoBUuiWQUwCMAOipo2gRyp+SspZjI2w
         ovvUkMlpUuCC5hGObNZrG7HYG0gSG5ejGB6XmsjXq0doXB/9ePP7RLP3MHIqMOTyOUAO
         7qGmSYPACBTxk2iAmWuOP1pobMVH94atDYt0T/zYNJ5mbBeXlP6ePeEl0eJwy8CXhQLt
         t0wAbMgE7ae2QnlvckmAS93go0Dq2qbQKfRNUATmbUmAjH9805T+UYw5vQyG8Y0V4tZt
         Y+FQ==
X-Forwarded-Encrypted: i=1; AL+hErFruYOTBMsI1FruzRZNb9hQ11dU+GnL5MUOROQ4hCcNEDlG07H5KNkDdeV03ARWt1w3h6EDuhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG88F8mY/NCKjFQpMnsh6uXvaEmpO6eUNJ4dMCm/9FtYvpn/3D0
	o+1wY8gm4WU6Ny/Mmu3YLdQP4qbAyP4PhlRcqTDVRKO3YUNXzkfcXNvtEJ92JmFq
X-Gm-Gg: AZFdTZftRuCZ5M5anrSD0jbdKWefsNfvGvM5d1SzA2yBN70wrwf1PDlAjS1kSrgAUEV
	e+oxqMX7RjOS7+J1baBRZHf+3/EnhParxYsJ+xNmBSD1sckzkMtzURNefwGahXg9iqqs1Iuk8d5
	MRIGbbx+jhD9b45z39zk/VnZ77BJy8JpBxj9YWSQ+Ka2ikSd3aMsMQ6tPMYQTwfFlIdBzhFS1BZ
	JChmjM4lhPQq3CLAgIxGwoKIbj64HqiOvz9UUKn7op0UbVlIMaya6GX5e1ou1PCti9NjuUGGFQi
	iSELvge0ZajJ/X1H5Hhpbg3x5gcw88Q9f74ep4285qoG7AnTID+CaTzA513h5Xp0fs+CGXoEHqs
	Hfu/0A+qcrMONXTYPu0tXCuo5b8246CeJCe2NQG2YKhTU72jo95yz9I+PFoGLWJM/5tRh+pmxqk
	Kr8JV/XVVLLB+COxwWni4ytUTgWSyDLSCiip9gz71KrfUqPunsa1JOjcDdjqv06pZx5McVPByAL
	aGH8XM7+Ihp036nhHG+exMcPlEjlDfpH2iGvDwcGvlL6azNK38MZzF79fr/QPqFHlyWixIapjdQ
	z56HE6BGXsXGPVkl5EgSwc6OUK0yHmw1rbo1WhoASNx2GIu9HQcqw/EjSDGTChGzeFBmwk0OmMy
	99XtQa4gHyQ==
X-Received: by 2002:a05:701a:cc4a:10b0:1b6:2b65:a576 with SMTP id a92af1059eb24-1b8ebb08e90mr1837778c88.17.1797417543859;
        Wed, 16 Dec 2026 02:39:03 -0800 (PST)
Received: from Notebook35 (167-250-30-148.b3dns.com.br. [167.250.30.148])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm9645961c88.12.2026.12.16.02.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:39:03 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
Date: Wed, 16 Dec 2026 07:38:56 -0300
Message-ID: <20261216103857.52989-2-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216103857.52989-1-dfrancio@gmail.com>
References: <20261216103857.52989-1-dfrancio@gmail.com>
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

Add a quirk that makes ll_privacy_capable() return false for such
controllers, so that the resolving list and the related commands are
never used, mirroring what le_coded_capable() does for
HCI_QUIRK_BROKEN_LE_CODED.

Cc: stable@vger.kernel.org
Signed-off-by: Diego Francio <dfrancio@gmail.com>
---
 include/net/bluetooth/hci.h      | 8 ++++++++
 include/net/bluetooth/hci_core.h | 3 ++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 50ba26f77..a189f264d 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -392,6 +392,14 @@ enum {
 	 */
 	HCI_QUIRK_BROKEN_READ_PAGE_SCAN_TYPE,
 
+	/*
+	 * When this quirk is set, ll_privacy_capable() returns false even if the
+	 * controller reports LL Privacy support. Use it for controllers whose
+	 * firmware crashes, or does not resolve addresses, once the resolving
+	 * list is programmed.
+	 */
+	HCI_QUIRK_BROKEN_LL_PRIVACY,
+
 	__HCI_NUM_QUIRKS,
 };
 
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 41070da03..c3acafaae 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2113,7 +2113,8 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 #define scan_coded(dev) (((dev)->le_tx_def_phys & HCI_LE_SET_PHY_CODED) || \
 			 ((dev)->le_rx_def_phys & HCI_LE_SET_PHY_CODED))
 
-#define ll_privacy_capable(dev) ((dev)->le_features[0] & HCI_LE_LL_PRIVACY)
+#define ll_privacy_capable(dev) (((dev)->le_features[0] & HCI_LE_LL_PRIVACY) && \
+				 !hci_test_quirk((dev), HCI_QUIRK_BROKEN_LL_PRIVACY))
 #define ll_privacy_enabled(dev) (le_enabled(dev) && ll_privacy_capable(dev))
 
 #define privacy_mode_capable(dev) (ll_privacy_capable(dev) && \
-- 
2.53.0

