Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655272;
	b=xTT87pcSOZEZkdPq7/FXzQ/4qwQ5xFHehYNM2DRidznpEaYluNJA48W2rXGjIcZjIKOA
	 npVxphFN5kfYP+dgmR4ltKFPZywW57fjTSigM4yDdziT84pf+mxb/a7od7M8/ZYZ8cMi7
	 JY4VXYnzyAW3sC1XQUmQCl+f5fjFGoRS0ec1+qie0TXqYgN8gQ9cBOrfnJqhSHyQlpGqt
	 q77wQpGFRRkuAO0sDQYdYzTG5+fnJxzPNACEiUKgKdi5G6l8OAVDMOQ7YK1HCeOFAaWw1
	 fIoUWVFj1/47UTGNzSgmMMxhnvXDZkivjNv+HmVPAojiUbEPCVKjm0IrD/FnLM9YOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
	b=Icg8rH1ssqDFaFnVrPCfD9FFuGCTZ6XMbFD72MjFAJ0Y5212Vc3x1u/rrmXA/B+5XlLw
	 m/9Ee15HQvxnbXVMqlAXD2GBgvR7kPzJ7WYly3ilsNss5cYjjVXcQSfRVboIPoIRnO19I
	 43mE1woxF1CXpiylrgQUJrXehRHPMam5cGKM73UQoF++GriBDjLBsSgH2ydU+Bb3XaZHU
	 O0NAijU+7UIDTbRmRXIpnIFJSMUeh2G+BDJd5Suzh0ISWcuP89weZ3gV5aHNF2NXT77lE
	 GAP5uh2KKG6D5Cx/qujzmztgTa5ExhTfkiUMNkfoB4ex9Tzdh0kETaogIdfaUqTKlaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gcaRl/00";
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F358606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F358606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcaRl/00
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so9774455ad.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655272; x=1798260072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
        b=gcaRl/00nKTbqPnOxZ0pgqArEMJOJnO5BFIRHqGakmoGsSiRPy6yPDJ8zMTWQFwL+d
         o42wyKvMq0+jByK6qiTdFn+HoUbjvFh29hfcV0hT/UmasFD7cazw5ImVRDFhYAjtaz2V
         rKHPJzkE7MUZskg9DEUvacggDUQTGeJ14PRu8YWbjjlGO7AI5lMDGHAd6FiNRjbbZx62
         nu2Epxddgc9FDjjsNC0GPSO/zHV8bYtXlj+pyMH1WqVvD37PcmqUMedBfAzTuFbC6Y90
         gFcwVAakveHFK4RPIpxZeyklXNtPIZVKoCkHq6TML+++7fypf88wUhDuEaBXTUeQxIkZ
         4ifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655272; x=1798260072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ocI1bxHx8E/rkHLeTQGTVgA2CMET7FYyKCiegE3cSIU=;
        b=di47wiJKuxcAGR7AWGUJXujWmGtQBR3H7N0h6oPFjXEcixCA3ka98uAO0eTd4QR0em
         Cc7JZRGCjmdoaM+elTbp5K97YXBoK24YyOjpZpDGT6+cTtf3sZL37QNfwuXZWmqHjJNC
         81A9YltB+DBGSFv4aGFMH4snZX1fdiKoRKG1hm33wBX3sudt9V0uKmzZT5zdcvzsXRFY
         PJwhWZQtNx9hG3IhmkRHUwWa5TjspHet0j88fWRJ3uX/R2KcHgPV0qurWzgZ6bLnHdW8
         hUDYDP+dG4J023X/Esjiknnh04cjAS84jTDVeQnQF0ydT/JLE+RRN5JtpqpHXProoV70
         Ensg==
X-Forwarded-Encrypted: i=1; AL+hErEAsPjnjVK7KBmYmj/qR0puO5pk8TwQ3lIj8BJywcTyjrEmVzll2fd/l7Bu44E3cgSnn9Faffs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiwL9LwlH2QrYvdnsEN+5iNVjVr/MQyjXS5dD+clo9DBCQhaxf
	tjEowOvWF0IU4HODo3zMC8bjpiEKmRDGdzkf53yXAJ0Co+ywxD0xOMqP
X-Gm-Gg: AZFdTZfWErWKgloMZvK1UH9ENN34R3d+IZi824YGTYFFwrvtfAMUlZSNr362NySpOz3
	/ORV0Cb5tPsioFheIMeUxm8MydBNd8mYFrtqRuWsJSUSgHPiaK5v5zZ3M7Y+PxHFcbqIgkwY4Ja
	y7zNNw7OHYv7tWC4vXt0J0vB9qpkHwN0nC/sUlUtdEwhXat2PCQ2j8VryG9v2bYh6R9QZq7OxO2
	/4weB8Hc0wpxWFELIWSziwJAEi9Fu6+GCLr/Swxldek0B0Q6Q5Shqa5mlEiSUuWBfXe+xmoCiRJ
	wPscN0yxEYgW7/levGbvulWPVLFGGa8JFvwVKZwzsyMU2tilMcLKwH6Ipq60M/IaTEaearqnh22
	JHQqKRrhmIOtfmPs0Vf2/l6i5YKUJNQbRGgWrQRGA1FIjHkr34CoU5oo+9FD2hdq7KrKjDZlfs1
	ruV/7o42HaFnMLHTfitUB6hJnHq52TvhSSsT95BUQN+h1CgLTXdyyKJ6w3kPvu5/BR57hDujEf2
	HvZXpLaGAqI2nlc94NhRiSWsp01tZAdx3tBNY63BYeuMv1B686JhfVoPS5ZEBlATNWxjJPKjk8u
	CkwL47OWkz6GtdHv11LrKTFMuYHYKsCJ+ddJLIAUtEinO5e7OiKEdg+48Mo=
X-Received: by 2002:a17:903:3905:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f5910594e5mr3618695ad.59.1797655271538;
        Fri, 18 Dec 2026 20:41:11 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f456sm3487325ad.49.2026.12.18.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:41:10 -0800 (PST)
From: l1za0.sec@gmail.com
To: akiyano@amazon.com,
	darinzon@amazon.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: vadim.fedorenko@linux.dev,
	horms@kernel.org,
	itzko@amazon.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] net: ena: report a generic reason for unencodable resets
Date: Sat, 19 Dec 2026 12:40:56 +0800
Message-Id: <20261219044056.3893997-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The device control register has only four bits for a reset reason, but
RX_DESCRIPTOR_MALFORMED is 16. Shifting and masking that value reports a
normal reset to the device instead of an error.

Map reasons that do not fit the device field to the existing generic
reset reason. This retains a distinct driver-side reason while avoiding
an incorrect normal reset report, without inventing a device protocol
value.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descriptors consistency")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/ethernet/amazon/ena/ena_com.c
index 9b14cddf4432..9f644f29fe66 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.c
+++ b/drivers/net/ethernet/amazon/ena/ena_com.c
@@ -2381,6 +2381,11 @@
 		return -EINVAL;
 	}
 
+	/* The device reset reason field is only four bits wide. */
+	if (reset_reason > (ENA_REGS_DEV_CTL_RESET_REASON_MASK >>
+			    ENA_REGS_DEV_CTL_RESET_REASON_SHIFT))
+		reset_reason = ENA_REGS_RESET_GENERIC;
+
 	/* start reset */
 	reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
 	reset_val |= (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
