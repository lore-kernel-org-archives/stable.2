Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596761;
	b=PNTYKjGSZARnQvwd5B6NzAriSaIicu14mzlTvpKHkSSHSfOSSTpzyD1p/tmeEafMABiX
	 dC2YjKTAEi7XCn32ZzwcyiVAjg0PvHc9VkPE/EWSGR4JM+VjB1y2Po43znGTdcZzl3Jop
	 GOd5ICWgEHI7hyQj/HNs0hzJ3+Dnh6vNjfbXrTPWfFNYnSr6fS5BKaIYm/v5AcbSGKJSA
	 6Xj/u+WEcAfBq1Us+9Glm3uucraBwRiGL+76JT78ETRKYfie8IxGrgX0xKfX1qltG2iVn
	 BM1TipfBX19HvvUyOm2Go6KZMSdjKNDyNsl02+TDovzDAelzI99ERT2U3DjV2B244QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
	b=VKy1w6dubXkot9ybAXSZ+k3qyOFmNZIzeG7Yc4JeaXtTvAUoRjCL2KsWK2AuVLeBZEuB
	 suRnVDiTzgDXxx7w8YrKZANMrFsBYOsOKbIIubEy+QnynGRK9FSTaX2eueXlrvMo385VV
	 MaWH7/DZy4iliezBJD+T1KSnF+Auhe4MIr9lCPUwzNElkyXA/MGZ+RBiaeoWnqKYIt6vh
	 6LAL3TXx2tZJ7ZNbwgASJEnRpADK6mmSI/fSp+41mY0urrlWtm9SjaLcFB3cqc3C6v3Hv
	 SRzH0TvcOG6C+ziNSoepivfDQWuLJOzkq4+VteAA0ny8f9Taz12hzrZvYNJ1i2mbQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=g1d2i4iH;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D06606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D06606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=g1d2i4iH
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so13628945e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596759; x=1798201559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
        b=g1d2i4iHOuxHHYMC50q7OLMHnS8npzdn6xW++TaSklq78CP6Qv0GejYdTKEZuOwWbh
         /Vb5B386LVr5ZAbDiyQkLaRKL9ODpldSvNdJzlVeZQwS3j4IUuEHFPipsjvKriFA+7AS
         AUMmDluCrfGjLzPjGlLUfJ97V8bxV3UCCmZ5Un0vAeIZmJ6JQo36NUHwTUqs8J3qnfT5
         aGpGgGzkxbpCkXyk/INfKctkkQ7/wS1HIYPpY/h37IFZFW8WulWrIvtpeU3UGOthEFzZ
         28MiqXvhXif6nKez/p6ftAPIag0YJVGpPDG+7l7WYpytaLGj941X+8hSJAjqE7PPmqVO
         hqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596759; x=1798201559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
        b=Szm+3BWM8BnL04BpPK3s44qrg90AJG9Vs6fEbxSx6860qddgJ1MzVqkCyA8+XMEqgI
         OvChXr1pVIxxwKHXajv7Tt7E7RNxdK7k6Ezs8atylAIpcZH3BLXTJWCkq+2judbqXAFB
         hUaWFOIQg4fTQS+IeGHw1C4dQmDTHk+/5aP4vKpc1A3fG6gy8ISAouJ+ax4UIQGoyzH+
         A6ezXb8SFGWcbyUa3SK/8bVv78Z+McKY8N/K/h9UVVxolxtbNo4jjyuxUNgyE60leVT8
         VrHcvY+boQSIC4lnvg/pNB43VkKavGSo5xvPwpoFULB0c6QnszwuHD4pcBHgeKCBR2Jm
         3NzQ==
X-Forwarded-Encrypted: i=1; AL+hErEd1a32Bp2pRJeVma+b5NhIwzbW9e77NhkVOkVEXctL+OVqLUPNUplDDjKQtXsNOba/uV2ocfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQaqXjeRZcL9r466Zhpb44f+thhcMSfSD5a33/swYWdrB3IaI/
	FzAA+90AegrVEBfzq8ry5zhXWzF37FN9P8Ud0S3UY2ZS+ECKRZoKoBxBWxv15sss+h8=
X-Gm-Gg: AZFdTZcVUzKSZTRScxEfwqirYNo+jzO03cCNetImGlepYVX5h01PmzTzqwhKtf4fF8R
	AVzTs7JHilepFB2BNCe346ynHCuF15DPTJ/4CVmwQfej3IpW8C4JNEs9M1aOIfbVSTJWWOz5Gqv
	gc0rpp2smXDy+0JDih9Kj+jzhgJFj9i+4pVERo0lcrSbCnvzhpSFUj/XZgCK8RfC0el2fghETFJ
	BBrsZ/d2vHpwr+qGCBkSpx3fDJJL77eCohSX2pCwYv9IBVZlzmqEe3daur8n3mIxpo1z0+ssLkL
	XIcKJ9iSSjTL5AE50fpqe7v8Kzu869tjbmft4cBAC9pQnWvjZlDzUmVFX4he5nUPUnzbfjqVBIa
	9aD6pGCIm3QAg6zBtnGQ2sixqpOG0vCKG+YztfF4ufds8n7eAhx4vtLkTTNQrNLK7mK69IPkFiD
	Xj6tX1Aupz2CECp3CmPGfRumVQutFvzM15og/gMIooqgaYMXmgHxJ4R+TJTFDLZ24RCxHLdT7K0
	1faHvxLTu4I0zIwY2m6Ryn0qHgDfuBPrkBwQQKP5KXDPX8wm4LwAD4kyNenx1TtfJ0ihzuZioZN
	WAAsG44rgN9vsgH9raPc676IEkzqFuJUs9tC/zOp2OWVuHwG7BwTkOb+j2D07snK8jZYiRA+Cr8
	xAM13bpf05kP4uvQe/TzlPEYgQx0r3DC5laod7/HaPy4AIykuATA=
X-Received: by 2002:a05:600c:4f48:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bd9dee925dmr87465545e9.0.1797596759624;
        Fri, 18 Dec 2026 04:25:59 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:59 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 37/51] ceph: reject delegated inode ranges that wrap around
Date: Fri, 18 Dec 2026 13:25:11 +0100
Message-ID: <20261218122526.3429257-38-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_parse_deleg_inos() rejects a delegated range that starts below
CEPH_INO_SYSTEM_BASE, but not one that wraps past U64_MAX.  A range
starting just below U64_MAX then delegates 0, 1 and the other reserved
inode numbers, and async creates with them fail.

Reject such a range, too.

Fixes: d48464878708 ("ceph: decode interval_sets for delegated inos")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index ecae526ce541..10088bfe64da 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -695,7 +695,7 @@ static int ceph_parse_deleg_inos(void **p, void *end,
 		ceph_decode_64_safe(p, end, len, bad);
 
 		/* Don't accept a delegation of system inodes */
-		if (start < CEPH_INO_SYSTEM_BASE) {
+		if (start < CEPH_INO_SYSTEM_BASE || len > U64_MAX - start) {
 			pr_warn_ratelimited_client(cl,
 				"ignoring reserved inode range delegation (start=0x%llx len=0x%llx)\n",
 				start, len);
-- 
2.53.0

