Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839567;
	b=LYdxSY3dcKfxZ6GUFkYIiG3Xa86Mg+AYDRL4bz7WjoGspQoJphGQP5TlqOKox2NvK5oY
	 EKLGN7L1pbOZ48xeYfvn5uF4Ex27mw8JX1IK0tbtl6ELwUhQchjJtQXf45EpRnnTXdRuq
	 Qq0BRiV53WIA4hIRROvj3SnLJTXa07LMCcKMkeI9qd7jUewRfrzhgwj9kI6mngz93R4vR
	 DxBO0IKrL4i02Bk1zY6cBnRLM7mck5Yx+Fp4XAfr43Pqjp/G3PNCCRkfNIWmfyfpyZ7tI
	 vau2JMcuxOhilD3Mc9ZPNoCbRX4wqMNsPLnzahEyEiOz0QPQl6CWY7nT3jIh6s9hSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
	b=z6cVzpJAcvddwvESD5gHfh/PdC5ELgfQGPMLRwp4eYopSXNiuBQ1bpTMpkYzJHJ5XANn
	 8T8NfjJM9tB3+HarwJCy4UT4Ryrm/A/EOXFr23Q3Q/7rWVkkCmF9AUoGHhCd/ezdR0JcM
	 80/qI1ATHOZqdZzL/KyME+g76LI3dbUbArJH7l0HgLOBVEqzQB6KOnijUyQ5oRtAfkfys
	 iNOYtRYsGx1nPtTyfK+NSnftWlOKli0oG4uoiftQ2zcEi3fZnBZXSfkS2ll2RQ+GDjVNp
	 ib6ilbJhbw9X+mAsDwX7rx71LDwxbBVeqtwkIe9kGX5RFfsQQShfD1W7FRUtuG1ZNag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=VZl3s7Ku;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD0260A3824
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD0260A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=VZl3s7Ku
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso917327f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839565; x=1798444365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
        b=VZl3s7Ku9SPfDjizHVP4omKwGe9l1RW/PdXFxqJuoL5OL0SQXo2yypswVI5z04kGc0
         wq8816tE4hAD4oF6s9UNSFbVdAzT8XXK2ZbCjPUQj3BElADmIF9t9ni2+xpDJi7sWz8T
         Jxlq67UqWYjOgtcS7sUtl1eN4cxv67uLoodzdjIf1j3bmJBZwgdKmDo9oA5RiMFPgD04
         HvAfW4YJmZoNBnVVOA+OvNqQTOT3MKeXdpI+2Ogj67coCXtl1EU1w3e5KglFzgMy8Li+
         4AxEzGThuJnMNHJAaeEYwJxav875eRZguJOnNxGuBO+W4md93ZU+SUXlpCbs0mQXWaVx
         HKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839565; x=1798444365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
        b=s6YTfGZJfP2efyYeI+jsUybH2X2gVJUuXSPTwhUX4hTtDO5qGNowuw9BBsVlj/sn0n
         pJeDpfJD0el+wd9mxCMlae3homuY/Km7XmOBHm7P/lOqeikPl1CFINX5dK7peKk8q33C
         +Xrn+jSXUI07KOu70n/efDjfjeWZNXDJlDak01UFJxl35AVG0Wxq6tfBRUcO57oNC6sY
         ar8hpI3Pprp5Wtn1XAxVZ/LNJKY2n0TxE2u69Fu/DUDmSrGdZT+XNZ0Pn7gc3Hay5sF9
         X9JTXQOTtvK9JsIMIEGOtZqTkfdLFmYiK2Wxpu8d/I/T/jSnpYac172Nk85kOQlQVYOX
         adkA==
X-Forwarded-Encrypted: i=1; AL+hErFVHUDkp6x1CnrNngPQ+LtavvBTX2ofE4iDxPVQ3n76u32PEdA6tLwwFVOOqrF8KZI2lKoNsMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPbx11n2BNnM4kh4CAppDxX8ePmpWCLsjSKhOmNWFHlaiSF9GY
	/dJvHpVAaCTGSl/kswLxTP0Oo8jFBbp6XnqGhV/HQ4+t0uDhTvDLt3jFbEZXcyLJIEg=
X-Gm-Gg: AZFdTZdYqIRnL5AEFp9H50aszmz5jKw167ukRthMkk901iaP/lbXXsm1tQPP5Dlkt/o
	jgXmLzvZ74LotJl8QkaiHJ/jG3cfyZUJBss0KWWiqJBJKcHsz/VocE85UkjsrZleFWXzFTLEpct
	7R2TG5XgC4ZT3hEzz0Kdcx5AGNXdYnx+xaU3hK4tWM8SnLVKnEm04xPmqs8ijVm1Tz5nkSeXJFj
	/0kgz7EsProRcwxGdtxDM02RqsF1MnrDB/VeOXgjVaGNQnC/dGOeuUbz7tTcpz4QKOvpCeKpFlH
	6acfVTn/ldvm0yOTlBrADwApe+vmsFjp1JUHAlmg7evhyhtK//J8hnk6A3bzDeBjVGjp+KJXUZq
	onn0Mre6VYa5mEdfisvziooOWiv1cW9MtWO+Gf2WgxIa0zl+2Ct4i73lcNWhSB7s/hhTNN4Vj50
	m5oUgaPMP9KY2FzL6hZMCqAEW/6PbmLYTg2HPs912dbHEscoXMZFKFbaVGnACBLxl1fM84IR8S9
	37+9d5vNkFu/H3HnObKcPrqtMxLDxLpsxIA7QvNVeaZOvkFbV3eGUuRPs0Cm5Cfe0cjcDrBd5PZ
	DMJvTZLyy664NJ83Ny5kZXAm8vMf8Y9Yr66tXpEKr+K7UfUIeCd8U+7iTEAsQIIYWIkZGqlq34f
	kSZ3TRAmHnxlIiFWewQxGaFt4dQ48OoeU+ztdS381MREz3aGyVEU=
X-Received: by 2002:a05:6000:26c1:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4eee00d16edmr10025937f8f.6.1797839565098;
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 27/64] ceph: ignore stale OPEN replies
Date: Mon, 21 Dec 2026 08:51:32 +0100
Message-ID: <20261221075220.308494-28-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

handle_session() marks the session open on any OPEN reply that is not
a duplicate, even if the session was unregistered, closed, rejected or
is restarting meanwhile, and wakes its requests.

Accept it only for a registered session that is opening, reconnecting
or closing, and check and change the state under mdsc->mutex, which
guards the state changes that don't take s_mutex.  The cap auths,
features and TTL are still updated before that.  A later patch relies
on this to admit caps again only after a valid OPEN reply.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 39688c5f22a2..b7a5697bfbcf 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4595,6 +4595,23 @@ static int __decode_session_metadata(void **p, void *end,
 	return -1;
 }
 
+/*
+ * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
+ * expected, i.e. the session is registered and opening, reconnecting or
+ * closing.
+ */
+static bool __session_open_expected(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s)
+{
+	lockdep_assert_held(&s->s_mutex);
+	lockdep_assert_held(&mdsc->mutex);
+
+	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
+		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
+		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+	       !__verify_registered_session(mdsc, s);
+}
+
 /*
  * handle a mds session control message
  */
@@ -4801,7 +4818,15 @@ static void handle_session(struct ceph_mds_session *session,
 			pr_notice_client(cl, "mds%d is already opened\n",
 					 session->s_mds);
 		} else {
+			mutex_lock(&mdsc->mutex);
+			if (!__session_open_expected(mdsc, session)) {
+				mutex_unlock(&mdsc->mutex);
+				doutc(cl, "mds%d stale open ignored\n",
+				      session->s_mds);
+				break;
+			}
 			session->s_state = CEPH_MDS_SESSION_OPEN;
+			mutex_unlock(&mdsc->mutex);
 			renewed_caps(mdsc, session, 0);
 			if (test_bit(CEPHFS_FEATURE_METRIC_COLLECT,
 				     &session->s_features))
-- 
2.53.0

