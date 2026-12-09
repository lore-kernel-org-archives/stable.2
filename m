Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787086;
	b=ncooltAiLm3onnGz4dViZy/Sa+v3oTy6KLIvsvg7HO8PNmBJQPUz4RRJ0wgKDAItJ7Ih
	 CphUjiJlOVLNzC+rAFMwbzdYNtSEMWO+jf0RAiVrRiZsCjRYjNYpfXtDQCJTk080B6FaH
	 Ycr9WYw0S0udieYPg5qDCA1+j+4a2f0mtzGqBYKrySMMVIrzDCR5R2Whb5EqWP1HugIM7
	 WzCTRDCzFPtBueP0T6kNf2cSpp8wMjjirD8d0hw2EXfE7Cw9t/8h0jgXXtUu4ytKsIgyJ
	 GJlnTCuRAA0JsP/oiZC0nJfmrQ8y1T6wLPtZZSZGnSRn5fjZCPtMM3/2jg+eNKDqEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
	b=htsQBVTmvGJSPow513WPf1kYrXjzslP7dnj0lNaAC1wQsG85f9rOrWKqXv/dPxqf91Du
	 paFdeX9N2/ph/SXC8Q7+zFzTOak3nf5SRDNBaFckA72cU6d7njJA6dwuTVkqhcSr1KhYp
	 qXHcQGdiXirwVtdv5opgkmb5BoyNtn/08SABfP6OJVbGlARC+UiFdvMfo2cWNaRtK95bq
	 fH1T9BcHAkfDvbimkOzaHrLJsL7W72ErAmdTRPRFh/r27QOwfWnIVrBZDPnRKLqY8yrqQ
	 5iB2oOav2JT2o7MAWwl896cCTfmSwTVH3tPJq9FvntanUMIt+DBM4Wcf+SmanWvrkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGHIYD4K;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9126606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9126606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGHIYD4K
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso857501eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 19:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787085; x=1797391885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
        b=TGHIYD4KWIKgqwNKasymYCGT14AbnRIoO1A5wvffaRcN/4LEzDO4QmHUVJFYZuXFvx
         TtdjHiwoWjQFo7hqLM5aPIgrIJ5D4L/Jnj8UmO4hnzz1j2W6ueOJ4PfEeFT5A6BX4fwv
         Nf8t16Bvujmu/gEM+NKq4pVRcixuE6kUuyoPZujf2RczJKBoQd77nhpJQrUyt3EjR1Zp
         WxhO1oS6BL9XsPu56j10+wlsgSV+VJelpBzdTHbP99iD/TCeLl9X+zAZ8QyHjrStsds9
         oZlS6rS/1mfifsFioYQuhE49zrAi00bwxOlAMeqetdYh3X40LGi0jSq0Oyx7fjKvEyVL
         xSpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787085; x=1797391885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
        b=ungE1npwv8f+PDq5X/WcANDt/9m/MxPxpwBBerI33oVXSG/w6X6lYQ8FD1U2mN3zjU
         ZH7WABR40lmeV4Dl74ik1QpOJDtFMKe47nEZxMHahdAjxkJEyjCPAItsQqN92TIepXIy
         BIH88eMTEp8zQ8o4YLdvRXrTCq4bmmwCmTVbnnT39QSegs9ZJoga3k6/lng7MeGqmabO
         6d8SSRu+D8Ww6BLSK1YR5dQSU1hqemZcDbmWCp3lGPh56E7ByyWk2mtjhPiR3T/WGcBq
         0ANwE+zGAKZ2ZEh9h/VAzNAzrqFCH7CewVmUsPC8wfxnGDMlbLuOt7JSEMyd+sK8XnlZ
         +Fqg==
X-Forwarded-Encrypted: i=1; AL+hErFr1SuhEB7lb0ofui1O1Q66BHxw5ai0o6NxJabyWEQIHC4tsX7eF0wXM4kzVe9VWgARwifETN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwXlnafat5S9cRvE3i4twilBgneBg+EYnrf1kSfvQfMJz8LN/I
	AEUurnTJU4BFXFj2zmIZfL5tW7ye27YSfhm/TKTy4fTaqDNuS9PEM4Qb
X-Gm-Gg: AZFdTZdddWOVZsCwkG0BmYu5PDRiv0uBuNvHextw/jT0fPc6fDpfbQq2MMAxMkSJnKL
	LzhntMrLjxUCMw7AOgE4lRJaQjoU4gCJEIUrS1rw8Edk1SvqiJ+pGgXSMZ3lu1nNNBPiWMdB7il
	7KBuQNwqYokd5u6AwESk3Yo5lvV50MbjquRKtyCrqZJXRAT4hZU7/mlNQv3YlJGKW1EY3htXngQ
	BIy5EIVJgIWVhIZizTqlQm7c/0sTJwtENkIUct5mJtYC1oaBr2yekL4cN9aObptz0jiRfbuLfF7
	2E2qHmTE5hTdkoPYpJ9u0NEiqNOZJrecMk9HGx9M7zE4Ki33AFIkLcYMHRfFahQgfgRBBL0QGmm
	6izMFI/JNlPjO2RePZB0s2UwzLAQ9AYydfYU+TO1nfTAmHPuh+FwKAU4r06FuCF8cTJuReaRyLg
	sRRAF+3MoLARoDBhUe3QwYiE99cetN+p1vYhaJbsAC5pt8Jo4x/ozYBBpR80t4r3fmrA8pddQyr
	+1CW7v1j8zGj+zeVm5qg7P+KYV4EtfJta5wwXoFBFC7APUODWmm6/Bvg5asLJyImPmFbFHtEEmi
	l687DmBauLprx6NfGX+eOadQ4tN9dg==
X-Received: by 2002:a05:693c:310a:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389bc59b3ddmr2185178eec.27.1796787084751;
        Tue, 08 Dec 2026 19:31:24 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2636989eec.19.2026.12.08.19.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:31:24 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>
Cc: linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] configfs-tsm: Return zero for absent report blobs
Date: Tue,  8 Dec 2026 22:31:20 -0500
Message-ID: <20261209033120.45420-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A regenerated report can omit a previously populated optional blob,
leaving a NULL pointer with a stale nonzero length. Reading the blob
then passes a NULL source to memory_read_from_buffer().

Return zero for a NULL blob before answering the configfs size query.

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for attestation reports")
Suggested-by: Tom Lendacky <thomas.lendacky@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v3:
- Check for a NULL blob before the size query and drop the length resets.

 drivers/virt/coco/guest/report.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/coco/guest/report.c b/drivers/virt/coco/guest/report.c
index ad400fb..83f6532 100644
--- a/drivers/virt/coco/guest/report.c
+++ b/drivers/virt/coco/guest/report.c
@@ -250,6 +250,9 @@ static ssize_t __read_report(struct tsm_report *report, void *buf, size_t count,
 		len = report->auxblob_len;
 	}
 
+	if (!out)
+		return 0;
+
 	/*
 	 * Recall that a NULL @buf is configfs requesting the size of
 	 * the buffer.
-- 
2.56.1

