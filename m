Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861009;
	b=5iq6FNxzcL2AlyIILmOBlsycajVON3bmaS3bfJcFCnNYksIkLw27uOeFg6P0eNsoj59J
	 sN+M+wR/0giNat/cNTa4b5fck/a3bZdGb563zUkTs+dCCFlTrlqngTvtDhBQV7RgeaCZA
	 d5hw5lhknsuWMXFSqjgb2oJG383jOPps3LHf2+BB7kJ/4WHQcbACsXanMtcVtQdUaRGB4
	 x1n+ANw52d7Y1eRlRUQODqs4fd6k9eHxxA5jsy0ptUd8RF4szogrLgi5S0nb3kkxZprnP
	 3KufFgt1V8BN+Z2PRVgPKfctB13CQftFW4+MnNSyFhER97pR1HYF7/JQLevWewkAqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
	b=FMlmzZkVjnXbqHt7tDa8W9vmK8mZf+ggIgN4gcOBP5f7AzSZ8xSfSLYLGG8igt1mzouh
	 7s5rXaiNw8/HM5ACGM2c5Q8tNSvAKm8ho+FWGhfaYnHGo25J310EcfphhJ0EOw0MatkpI
	 BnCFERxMSnKaN5RcYlOPSdd8ubI97niRNNNQBJafOtOFWLBxpvqdXFRZdThqEwBN5nK/l
	 +F4hJrfl+vxlX5ES0RXXvAwV3Q3GuDC7H4Hum7DSpr+zVT2qSpWm4mpvupNrEdDFpXbb3
	 tUTILVBxUfyVA20pCDFsYNEZQ8aZUe4hZlsZFludJGYODXuBTQROJdAPP25LJWow6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wcy9KjF8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76493606A680
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76493606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wcy9KjF8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1390865e9.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861007; x=1798465807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
        b=Wcy9KjF8OCOqVmZwu03IrPZrDbmgAR+ZtrZC1akeOnD53F4vCIHx+zBe9V4entRlDE
         0C9GYr27W2PxyHhMR09MIMXy4fq41JeCLsh1ITAhPyxdogkAdhPYQyefjOcWuVpSrPTq
         subqP+0ojFavXf0rSUSnV+7dD5qkvG0Gw1n9vCCxfG4fH04Mmlk8e0WeEJF+VztGhzbV
         o8SheqQxayQEX1WHpEPd2sI0G2TwmzqeVNj3uKR287l28VmmEUMEwirqANau4991xCSc
         NhPhh5CyEJjORBbgySA+BkTweS2MJuS7GDvgbA56dyYmU0Tb1cB/HGBjMezLCr8K2hBN
         nZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861007; x=1798465807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
        b=jYhSZEx/7PtrVwJD97d1G8bvUsii2nHTz9c23Y8TMvoaOjWz8BD1MpLEp+4if9kVcR
         xsr6vAlcQfDNAqie79os+fbqZ0BjXsFsr0+5JSPFbAxMAdxog5nxPzE/ndtW1Dt/bmNb
         xpFKODVBez2HP2KlqZczh2VPspZG1nRxrnKw8dywDxIy9YF2gjXGxg0G9UWrEobm/BTl
         wzvCyWU7tQVPXtZpcULpea4Avrhl/ElcA1BhiSkxSuQBi82gQQtuCff+CWPC3td5akSL
         L7nPOf+uehw+lEFK9ZpTzikBVAd9A+V6YFd00z2zPiRmgJoiwoutT0QbcSRcWwFRJhLn
         RAEw==
X-Forwarded-Encrypted: i=1; AL+hErGamLqFe0729mCZfdZwQqnYXX5/dKtnAgzteHmyT+rUPlL6p2cZKrlNPbNBsN6b+GE6k+26hZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEyEX5MKWQP0i77zyHDVpNbOJWoWXAXOi29rCQdW1ZA+w7jihB
	chJglNwkmJIBhn60UMWYfcrd5sZ5op2qPPcVvMKKxv9pvceD926QoBRtwkeJhco5bKk=
X-Gm-Gg: AZFdTZfVnq/tyrNz24AiryaeVTeayEiWUSBKJHGhgpM/6wkVc0Ikreyt/GirrqMWAhk
	hylInXO8zyrTFyuqLVM2IkvT7JozzzBe3DUXJcftIYd+CQPbN+tcg9Tg6tTWJ/ymbWniJFm8cI5
	3gvQuo17mdLr/0Oso03NnRrR8iZF/d0nxmfr8LKv0LaPG2ONr3KMc0pFJk0DvkX1yC5AiL6wCw/
	TSKHWjm77FoRchHsY2dCe+NE7B4ol6WpRLdfyPWJ/tmDK1r8MOXdbJpIaubY3jMwB+yvUUQ/97s
	YGYRjqjSiDrvzAckfqIZO/GOAPW2/IY5CAeqxcmasjYPLXUIgrCPIT3s1zbs2MwNBegg9R6C9gt
	BtixYKTPoV26h4lRUfL5sP7tZgaNCmBETPCoSkpZs89tMSSy6uIo40f+aZyBxXb2mLi1Y2NC+lK
	eyrFyQc0r/C+RON3VfQd8PuVSo93pPR3rqFkL7UOFgkFRdgReEaY4i642ieqqEq+cwd1T5Xx/Dn
	tjq0CrYHrRaomcHvSEXxdi8iZylVYvYb+aNcI08nXdpG9WMRmFkRcklC18ROkbN1+H27fzw+03m
	813vFJDpEByKWMFoVEhauGIZYqB5HNba23j87tap+/dWIqe+YPZLfqbrFhwoJBUixtn1P8XQzZQ
	32N26+pEWaTZXsWCHNwMNabbp2hUgbbWedRrQMIJZPBIWVtz81SdBSgciN05UGi06G/ZJIZVkQw
	==
X-Received: by 2002:a05:600c:8594:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcce28f5emr655665e9.8.1797861006788;
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ceph: clamp the MDS result in ceph_async_create_cb()
Date: Mon, 21 Dec 2026 14:49:58 +0100
Message-ID: <20261221134958.810317-4-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

ceph_async_create_cb() passes the server-controlled head->result to
mapping_set_error() without a range check; values outside the errno
range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
like ceph_mdsc_wait_request() does.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..5aa7ea0e693c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -622,8 +622,7 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	struct dentry *dentry = req->r_dentry;
 	struct inode *dinode = d_inode(dentry);
 	struct inode *tinode = req->r_target_inode;
-	int result = req->r_err ? req->r_err :
-			le32_to_cpu(req->r_reply_info.head->result);
+	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
 
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-- 
2.53.0

