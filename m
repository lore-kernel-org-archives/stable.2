Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596737;
	b=xXeDoUVHG1s0MSVvxCi7TW4VKGawHT7kU/diTjGhL5I8OOphpGuE3eXhozCziv4o+WNB
	 qF5AwYl4Cjww47Yzgk0tQPdbMpy4U3gxqRjC63mKARZsrOPwa1BagptmAEpR5+kkEcK0Y
	 GgNk4ojqdLBRMHcEMlc5loMNY+tbhM+XBe5iFB4W0MKTHF17uzRQBFUx5Z42hfus5+F01
	 eS6WxanCNd3LuE9L6JcjEROgF5yGyV5Sg0a3jZfzmEnkLu5OyWlSr+RqKWZPjeucO89HM
	 96EDOAW9fnXAptoOPTPbAbA0rQswjd6+S08xdjSb2+fMTgSB0u28xtuTrn2h2sczknw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
	b=Sl6Pwv5Sw+JCB0c+48GRvIF/2hND/7rL053AwbvK1ToUbTsB7y7o7Y5ydCAvlARjp5je
	 ek0jWoHfBR2dytUEb/7ToeOabKxzoC92Y0WO/GT5mzBjmujiDjwh/iY0UJFvEYgmROqGp
	 WH5kplHbGYisSXcoUEpmBkNs4UcNtGYUrMMdXdMo2F/6LCHB3IL9EogEtmYw8+8OVcTRd
	 OiI/saS+/Xt8VSgPAB3D0zBPUyhMeR91E9SVDwnU2NyI8IemJnKIpQ+124OOlrhRllsdI
	 4UNJKIFgr3iYpb7NTBtSRyoYIYqZ8hM3HaOc37LsNHBvMfrwNUgBESSOpQySi/KWLNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hkUlZKAx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C30606A688
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C30606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hkUlZKAx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5957055e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596735; x=1798201535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=hkUlZKAxkEDFRxz1qQ1U5oX9hbzTNUM+zSvmlXYWwqIsOfq2JiS4HLgsE3+xcL8O+o
         LEOyPA5yPXGzKnE6z3ibBmobLoK1gJnylRSUBXuwsYA+qDKl2z0f+jriXDFpfenjpq+9
         +poDBax5dx6aIb9DOaBg9Y3YYXibun6qLx59zvSyQsXBNAMgLjC4NhHPagSeFv7V5SDC
         8ncHqLoCxK9b7TcJurL+eEAZXyn/cEF/Ce85OVUC4i9j6NFzzA2cMTuVw19OYuYU+4JF
         yJuHpjdLizlSyyWQD8lYbCVSpXz/CfjXusWsECbysJAAvwUypRB5F/nYY89fPRuJvb46
         vDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596735; x=1798201535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=O8eXXTNJEd+sD5UysPgtpWOqpamneOs0Opzx3tUGy9njkqHpzItwqgD+7cHqlLEKE/
         YkENn2XxBauhEnyBdXno1IB9pWSDiALu4Bh5yMO8ol3gjXQPj3gnmRJ1TkI5+vyIHGL7
         bd+XqI1//OoThg8eonJ4BwSJKBB46992hzj09S/O4lEJk9qpdZ1/Nq5a9khnQwp+WjRd
         qFBpD7iy/1Fr8drUkI4WQvF8UNgchVbo3JQUQM7V3mkSG4zdhO2WUt9yHvL4J3VpwMjM
         0sQORWnmcg0eZ91Pz2zgUdF9ozDXfH8o99uN3gtcJXHk6eV/NATRISSq/37CKvpMSFsK
         sT/g==
X-Forwarded-Encrypted: i=1; AL+hErHtdb34R3FNFlw1OZ7MKMUrka8qjMhCDeiGur+LlVw/Kku8nUMgVgT1/5C+leG3NIk3WGADuHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCHkjU38YJ4gaCVzrJK3XI0RiNL+OALT7Vp1Ik3q59A53rzs0j
	aa3w40xestVvbjAybt5AluZhSvIBrPnQJOu/zpUdZCPfhT4EHcdF5uykSbOg6R0GBHc=
X-Gm-Gg: AZFdTZcic9ZtHQriAP/EQcBZPq5dSVnDyR8aV4EEzfcKl5sRJ/mkJ/hTR50Fo4bvABH
	c3skuV6oFLpqRbMA3vjcD1yy4UpZn+QqFUw2DRL7EDWmrWwe2YnDfQlL2mk4ZjotjpxnaRk6CAd
	25EL5Aj70+E16eVNoJ9H1sbPJ1c8TULcY7lAv87IMzCuWezcCMaEmu2nUYD2KECA9PxankCLim8
	jV8cG319KE7Vx9w2QroMsQBCJJ6Ylac32ZC4JZ+u91VLUoKo7GZrA5O0Z8T2coSBDazlYrsYE1E
	J3zL7P8SIN1MssYnqYdXj8Iuycw1DxcMDbTiVZUZeaToS56YTQwxwrFdQKOkY/+8y31qAcI+m4d
	Ge7UiinnEfsoUT+7D+/3RYMNuED4uq3aCUjTn/P9yjLa/bNl52ZFx8K4DR7HpjGVLJ0bfPhwN8t
	HrXtBrldO7crxHfUJVS3eSJI40CxnlV5vOoYVYUA7tsamRmRK1nKnnjiVkE3w04RJWQpxsVP4fC
	o7AbjkOm1mFtTtkT5GyYcn0y2n9IcSMbH4IlI5CkdkidZ/eU5WvwTLQViX9LLdLO/0+/v4spOcb
	6Il3rKufhpgtRJlt/0fW2vFKX/t45etIooKkr2wAr4/FRFa6/kC34zgYRJ/nGPvwNoRRgD917Kf
	iiHZK1YeVLgu2RtuzAKaZb1pzS0yJcRO9PP2iNcGlNt0dxn849CM=
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr93799885e9.6.1797596734894;
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 02/51] ceph: don't unregister a closed session twice
Date: Fri, 18 Dec 2026 13:24:36 +0100
Message-ID: <20261218122526.3429257-3-max.kellermann@ionos.com>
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
index 1e704151c675..63cfdc9a9846 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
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

