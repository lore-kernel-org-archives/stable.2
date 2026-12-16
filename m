Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=QN9Al0wYEfoRf9afBxsyf3O15/H3vAHIQWoLLVFt+Ku3nab8o0fUTDFCG6No+y1HGy1a
	 q5Oqe0owajSb0gcPb9CjvmreGuoBCdjiv3HME/AX8rs9vnMUs5jm6Ey119gtxirtB9e4v
	 vTZiEwKXWqRnFunGepoEUSeNm/1TAYCj7GONiTWPFH11erFys6XkiiSBKRXroDptfN2wy
	 B174U9hr9heJKlPRumEc0ThPKqZjSQnnLZ9lqGbII6/xKUHty2KzOSJyOHqTAo6bAETj4
	 YENn79x2/Q8XzdrpRy11XzswS294XajvzanwrRVgJGbhuLJQKRhfsYG/MJCQp7hfPRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
	b=sJZGFgVnLGlwBUyMu71eutLEu9skOZMgxqA/VyZNdHKKaGunLZRe2K9qnvOVmQak8ERP
	 2Io2SkDzeB6aVFHH1TSKe1PjSJ5Mtd6eQjLaRkZg7hHaQvyoHRsXumme2OHvxap41wMZ6
	 2MNXjoe0O0nqKuUKVbtTJGkDMp2bufcvsTC2UcEgH9LxnJ84+JR56v8q85s5WmVJ4nRQa
	 lnUoDgk59IqOGIjAwsjMvI+E2SGN29lPGB/Q2lx0DoY+SuR6EDD2SPQ7k/7rJ8Zo9y28M
	 uLUL3evFD7APyiLrTmOn2mEA9FrvE/OEVPQPynpEgrsw0IlxKTe1jAgfB1QnsErcYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7A27FLb;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7167606A333
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7167606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7A27FLb
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so16665225e9.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441155; x=1798045955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
        b=a7A27FLbEefkLsp76UYAH/snMU/hrQMLyVJjyca8jL/vTcaz+i3RT8XMGhoDOhc6AP
         hoxdL8Jy24Lv8D1qTXJhqmZiSOmgR2N7Z/HdCa/12ttX0VDADr+1csHpGTORpp+FaJhc
         rZY6qr569DhEC9w3DUFCDvVe0d1ClGM0vGJxHejb6ayUSWuUOlb/viTd94XImRJPKRz1
         XbZufbPNL4ODC5f5DFNLGBO8sZRqSvRIoh0n0MCr0vdPipVGh3auwYLJAc++CRVcU4Oi
         PZX+ahwg/VLvHbHRp+XZrC53dZSJrVyt90Ojad+kuvEhDaxLgWkqBjjvZcwQoBbc2whl
         YIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441155; x=1798045955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
        b=xaYJs6D4N+hDqLMKgm47S6pDEbrzWgRvarq/LBoMmAbh81SRGxDpbfInbh4jk0KLDm
         OYnvwzcDIFlwOcVH6L2IJ/42QcPLLrgy7whibNrGeDKRw1tgOuTlCIrgMJfoO4goNvDW
         lO33lwjljhpFMEosVowITvg4XfPi4+K0vtv0edrmKfARhnpDroVQLGsCGKZ8ypHTOLUV
         BZDKO9jpejVQBcZJ2Qqx4hmzejCDia98yEdHbrpAFIAhYbadWFt2f2k67fvF131jl0XX
         yxScFCIi533D/CT2zMSr/5nNJAxhSOIreGj5tbC+ELXAXblAaTQiPQ0UybnVVPeJG71P
         Gw6Q==
X-Forwarded-Encrypted: i=1; AL+hErHM1akx+9PU0ss8iJBk+al+SED7LqFvZ69IStjygjjL/qdNONEo00JL/WCquxzqwKJ9T7BXSEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmFzOph0gmhuW8GUcMCLIOPCKMu/vvbddqJJP76c5PtqTOmHEL
	d5NyIQC/iWRGGozCa1i8HC0QtZNJ/N5HpxypzN0WSY5nyeXUN16Hig8BR9Ysf0m45k4=
X-Gm-Gg: AZFdTZe9Aaqg+vSJoYyQo+qZB/1aFGjFARsQKLQ1dezpxScTv5hGMXpcYnjasTiY9Ir
	W+SmI84OSK7dRXWOgfOpr2KtxC4CSPMlRA1h7QETu/5I8VPA+6yHSpu1NDQ3M8tVFq+eNzQiyjf
	SdO1+KfdWAu3nAekScCTwNkzO85mhSiMY1NPAgmGdSn9f4bPah2Q9MVCO8TNXAVlj3qaeeJGHUV
	9L2nmfsngKUN15/AHqixBse9KXRu+JA5a68Yn7vj3UmmVeczpc/OWlPKcIpxXABesSjizMA1u6o
	yb80tbRqiqGvyNBqcolfcLHtU9/tdrnnJBbiLRQ5F0A/lx5F1o4F41jxZEo15vjiQBvCeohurJt
	/0QSDBo0eI4gTxYOXTzc4O2KgKvfzqu+bLLUMgvMOIH8sVWvp9Vzei2xxUj4Vlp3tdG2KW7I/uk
	aE/jVOfrhnYQNY/rQlIdpOtPSCYDmnpfC+u4sZo93alvPov/+ByYAAEEj/ASpl1DE4RonYpFH/2
	vX2cNhKjj6pxT7093xgzdaySZzVeNYYFDGwBmJ6jeo0qpl7BJU+VrMUH72Na9mwIMAFeKJgxSV6
	vhVYY23jzysso9ktkpH2wo7P693L4mCWLUDctmwfyc2jP1a89N3IgwP928T0T02UrunzDkIZkof
	7KFpfvhSChD9AyqQYNllYvAtHTQLPXILpiB2S4JABm3N5OvAikg==
X-Received: by 2002:a05:600c:3d90:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd98d7bd8cmr16223955e9.24.1797441155189;
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 01/16] ceph: don't unregister a closed session twice
Date: Wed, 16 Dec 2026 18:12:09 +0100
Message-ID: <20261216171224.1546604-2-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If
ceph_mdsc_close_sessions() tears the session down meanwhile, a CLOSE
reply unregisters it a second time and triggers the BUG_ON() in
__unregister_session().

Check the registration again under mdsc->mutex, and drop the CLOSE
reply if the session is gone: handling it would reset and kick the
requests of its MDS rank, which may belong to a new session by then.

Fixes: 2600d2dd5085 ("ceph: drop messages on unregistered mds sessions; cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..af41d9b2a813 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4687,6 +4687,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* ceph_mdsc_close_sessions() may have torn it down */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

