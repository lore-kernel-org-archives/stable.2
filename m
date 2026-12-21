Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839549;
	b=SWL0+DfGtBTWFiFiJmo3yFwmWho/4QbkXMEVfUrYLNNAEsEsBGLlspnBco34JSLMWSj4
	 ZhHKpcq8oVeO+qoZgPSUpjek33/S/Rjtd7aItox5/PIHHck6uAKaEaSR8rTCGI3qrs0ar
	 PTutbIIpVSiKSZkEE2laBrMuxMhucY5z3BRq2WtVOM173v+5OAHKXlEISx7a1f5+LILrO
	 e9O1GQ0eIvNVhUuNyN34P6Kmel9q5aMG7V0of48CJGpZZwLNCwSqmrcTp4eVT/Ei54vwB
	 1s5TOLZx7svY5dp0yfe8rynXWflam4MkjxJ2WWXX5n9/2J7YBiy7T0bQkcIsfMKLIlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
	b=4yyWILpc+r/YTzL+vlLLpXIeciK+O5sOQRZUCJt9O4wPmfVZfRQY/rckn/uFffUg5ZCJ
	 uwUECBLYkSGmgeXEuD0SAIsEnLmOcyItCnp7lss6oZZkq2CYUNi3jTG+f31+MkOqFJ7tX
	 Y5O93YRTSQF6O0/u/W0W1V66gbJjkFv1w7PeimiphjIUNIrpPVtBAIxfwiuFratQIprg1
	 DtvzghvLHQJ27cwQGK9vAdIo44qlX8qzAHLaHpFtBXdam6Zaw2QG9ZBDo0nSklO9SskoL
	 qQPbRDNH40bkzvwBohEczROIMYbU5ubU5FAPfsaKZR8BipAt+ArIofJd55VVFhFT7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F5Rkj77X;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C752A606A33C
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C752A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F5Rkj77X
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efdb556955so272426f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839547; x=1798444347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
        b=F5Rkj77XJBWcYzbdifd/5co9mM1DCRDYr1bkL5XnIjVoBMe6rs9H7yW6+Go4lDQyi0
         s6DbFSZ3uoORDf/pnwOWrn1lhd/wEb67nU0arSpOJuBsjg7HEFnL7QRkM8np86icUKdu
         GONREBjDlpuSmk/PbT4UgiAUJOKk4DvPDYS6rc7Y89lohqDS/qxfKsk1uiLECcaKp9j9
         s8yUcDhw5Tm6xC2KaeOzJkanNzsYZBPWe73JUWZFmZNIZZaSS056+lweZaFeSa+YnuDA
         JuiOUL2MAfn3KsO8U7wMHQreb1JJF0Dab7Bw+S5e+0X3JCB7qx6zhBbP1XZ/w3RKswJX
         diLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839547; x=1798444347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
        b=Rv5W9C54g9M3uxI0nEnTjhIUB9S6p6Wnw8NsSAZQpsnIn9CnUa+k0W3z48nuwlNdaw
         hfE+bYn3gpG//mFjn+ELADFnGQ2cnDe+eJrY8suBn79ob8Vgxi2Jy//U5ii29mEOoBU5
         P8RcfAyj0yXKjhZ4l7QDsvSpEpUEQt9e+nbrICThAZcIHFu+DWaMLUGLEoO3DfYJ8lxj
         MGDfKpfMxWYjobfzio/CwdHGLS9kkUHNMah+rh/PNH5qFaiqnGy85/yH6V2DHyua+MTw
         EPfRfL9mhPCoRpGNLjrC6yBKYtbF5nCsj9j6wI37l+qT6i/anjH1maRMmFi2D+17zY5X
         Znxg==
X-Forwarded-Encrypted: i=1; AL+hErEPRwEwgbKVV4VZJJkG6auiQcgonO29KwdeJ334dSw7/qbdfKxtJAyr3H4ib/RMOULxoBHE1Ts=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWTxNjcW3zjJko7HouwjgY4SrEJV45hluvAyDWNLBRQBCLShgA
	xBVrcjooBmMhHVHyeSWgOALeoaEEPwc/F+3LMGVtIAUxKCo6f1aN84x9XJkFkZq5W54=
X-Gm-Gg: AZFdTZcMlij4hQuvzVEx2afEkyfa2dmO6mnR6V7G1I+FArLOZ78PLf6kYNagBAkdAA7
	V7adD1IejwGNMnSC2z5pHvjFJY6+60spjssxu7Nz0OpG3N+v0TeZ5KVZd5C8JZcSnDJpnQfH11R
	sgYZHAHSxWc3LJ94Qsfu5aWsw/8eoDvJzWEPeH6gv/fAIuyLRIZwcNU+iI3Q3ntyT6LAOl3qCok
	VucOPNNzbd7H+Di2yZfN2bxPKPmBkPtfQgXz5s29+L2fjoLAkHsYkAxIZArC1n7MU9JJZGU4IQQ
	B4P162Pd9/QGMrFcFxhYEPlCuuUa1BwN+1ihS4Cp12IB2X4JSAEjIvydL7Kfn71rCZPz7SIq4Fn
	h5+IpzsYSGuMnV/RscEUqhCv90X0mMqoNyG9akUMpCXuB5t5ong7sCsnX/GxP/m1FHB33Qk8BrZ
	No46nBEAXrn3LK7hnosXGLqKrwMCpEvmZVoKihPuIZaP9sl5e9IoeRGgu8N0bElfEHfJ2IaM2zI
	l3gOpQLfPPB9LxMEyin4UuvKHcTbCQoc+aq6oJlseY8bXjefDgi4CAdI8d1/k61CKmlrmgIdQ2n
	4pcqpP1SXQR+MRg1SPp8uThNoIvDmvAxoFN/MCCFPFLCQYqS/2dD3cQZgLklc6PJvLdpbis16wY
	gCloQgf+xGKGjMKRW0i5DbjdqgVC24jHtfvBjdtWZUTlpVTOiPA==
X-Received: by 2002:a05:6000:41d9:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4ef75642939mr8090876f8f.54.1797839547290;
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 02/64] ceph: don't unregister a closed session twice
Date: Mon, 21 Dec 2026 08:51:07 +0100
Message-ID: <20261221075220.308494-3-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If the session is
unregistered meanwhile, e.g. by ceph_mdsc_close_sessions(),
check_new_map() or a client reset, a CLOSE reply unregisters it a
second time and triggers the BUG_ON() in __unregister_session().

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
index 1e704151c675..6f9c555ef229 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* may have been unregistered since mds_dispatch() checked */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

