Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441166;
	b=V94S7BfLfa9TWVooHbxLufm5+1oBj87G3ZIqcXyHQQx+Lvinb7ynpCjhvUQvq3+8ENqe
	 m+ngl2LJgWGGf/s+9cA2bC6+wPtxrK0DvrmLpxWOKCr+Eiq+1lZYZ3P20BuD0U0eStO2d
	 XVsBGOqvK0L5RGTFYNj6/hm0PQUKjOUhKIN4HcLXoQZogm/JGMIZgiyEHgTT0tEHNEu8u
	 3jTtgDSQv54HNCW3gw3s/QSxPP7lWAhoSHaGmR96gRH8pf4sXwS+1Bq5zw6tIvO6stg7x
	 Zv4qr7ahZFvt2lq1Uxx5Y9Ysx1Mx20NXqXcHuXR/U6I/L1AX28SNSK0jx+K4kyx6Gyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
	b=vGoSC8WjM63YohMrBd5m7KAcLKmsdsmUQeAcCAFxg/bw5hpXChUjkg1XwtfEyZ30HwnT
	 qW3j0SbsvmXca+0VU1xsrEt85jEsqwdyyG2tK/sgtkJkdL7n0HNdEa6Ll1jU1iBU+xgbk
	 ibiGFug4X8nKsYIYViuv2oyrs0Llu06Fze/Pu/SsE4WkbNXxWm9Ll68Q5OoUZANFNTXXb
	 32g/ThWcpwNkNgx3QoJudT24v6qRGjwdBI3qslW1QE3ZmX3N0TQjW4RyGyeuObuN0AXMU
	 g2qNQcsLQIoJhGSx601PusMUk6iOiowpdgjt/WR019Ew4idFe0HbY5hmvqk0/NFSgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c2QAuu++;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23E060A6F5B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23E060A6F5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c2QAuu++
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc28257948so21739595e9.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441164; x=1798045964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
        b=c2QAuu++QCn698S6yZQNiuZH5BzMlPpwpn5smePvJdhkPxtfkWIzIBX42clHjrdPOy
         /DqvuRSGKKukV2P1w9VR87OdNlElE4UwaqidgvVfm/V+3rPjntU1ga+0EfIYE0T96eUV
         h4oP4YElTp75/Rz0cCEOA4gHbzT/svBDVBWnARkTyxEIkY3b0jskxGxBgC/judydk8P8
         U9xSESaO1Vmy8iZ46NmKtuS4vh8aeBiJWUglINA+UjT58tKnQedazNt5Yy73R/0e8z4r
         Wu5ZJer+283GNyyPu9xSxOxPs2vTWRaTRKao3ekswSnBK6OsELMkt8KOch0DfcWcxmlp
         nAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441164; x=1798045964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
        b=JyoY8y83KSKfx9uCQDNmoEAYvn3GTgCGID6mnIQ3e7pNmRXmisVXbgBE8SBvzMoOLN
         iFFfY0wO6GWrcE6SwL2Z/KnGlK1wno7K7w86lx4t3fSHYiuEBi0wstcOzRI2CwN/gjAW
         uB3GPY/uoE8B6DGiE42j9tVCPAbo5eFY0Fodo2OJJynLgoWVf7oMZQBS7f0HtryRYK8L
         9Wc3hgWt9A1hBAKkoPkoU3zzljJ6Vtr/HAsKKWsQStZhYXJNLRpG7uHh1k/Dx4fg/56L
         rFtBtylUm5vPt8oiB8vD52TJPvu2xHfZKESh5aiPUhJvRu3xiTTDGdeMjm5SeaAKM92A
         y/ww==
X-Forwarded-Encrypted: i=1; AL+hErEIk13Z688rjo6NWXAcKnTr8n8/sxvvoJTMQm8GPQNlR8ZjHtGHnpfeuQXU/qNPetQxZug5T/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLQi1iR1QJ1tG4tU/GTg21DTffKFNUTDEtBP3cmyB2FXfsO2EV
	XfXXvVff08+ah2pyvGpt3V3Wc2lzfge/sgAr1wQ3HowNGQR79IYL5CzwC8LAoiLqDgN3L4bvAG7
	bDNWsLQA=
X-Gm-Gg: AZFdTZeO8atCsQapp6EbeZ+Rl6BpFHm4QZP/Cg0fqSmHt7vs7JKcqILT7dD2aGOlqLy
	LDYt2Xf0OqtnkaEzO3qx6TRzGkf0bX0IHuHiByzKMejMGbLeyNwayNbFfnSM8BkC0wHZhzbxXZS
	ngtiXEao46JVdZCbFcD0IxM8fPoyMynAcC59iWMfsRiRZ3HOL4qN6x2P1QoqMfJMCOWu2hLBut0
	L3LeRXx6Pv6oISBWEc9bkRbaX1gJurVmAiey8wPlwIXNPPDi94uQDi9GWrPEiV3lmbq/qiWuV3o
	9xlbPZdDTNW8xoEauBRFS+PTBbSbL9GIzZhKlo2PZA8PZChZ+u7/+aKOQma+oyZvkyCYT6awaXF
	bqxhu6tPQ5epainejXlg7CXros/d1aaLYuC1Mx63Tt8L/BI9wkVcPhw0pos/iWM1bdH9ff1LMa6
	aR3+8YRb1huphCnKX0Gkb7AJbdIXsawl8S186gWE1JxjWLKmrqLDGklBUXrUglm62MiCHK8B41r
	XG1GhfFzqi//GJRnppW6rTWIAekANo7Hz7wF7U0k67Xy3pOH9Kh8NTH4VhyFCUR5z+gmQMXHeqb
	UKN0tmXgMtHmQhhxcYG63E7NYhxjT6wFojTToTn66A5uhpYdNNsVsMBvdVr+ytQ6dtK50AV1qZE
	NcsOgR4/x+tqVpDPOB3jlWQMk8cV2eFewMt+XePHkWwci8rD0Fr8=
X-Received: by 2002:a05:600c:6209:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd92d3d67cmr63518335e9.12.1797441164322;
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 13/16] ceph: check the trace length of snap messages
Date: Wed, 16 Dec 2026 18:12:21 +0100
Message-ID: <20261216171224.1546604-14-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 7374ae8d70f4..e71843704536 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1038,7 +1038,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1064,7 +1064,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1080,6 +1080,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

