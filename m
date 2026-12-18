Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596761;
	b=s78rq6SmTGQOE8GoN8Z+Ycd2VT95uroYYZoGw0gwVTRh21DDpFZiBNnQafYCVIRHqZcb
	 +hbmCLdpcyDUESE8dkmGM9EYsns/ffR3+AMfH6aV8esfHi770gbIsh3pQwuUz93pUQpT9
	 NgVPRauHg89CbCb9l8mtZUThdduWO4s19olsPLYEEban7UwTyF/DSNrF/SY5hfG/hVJc+
	 o2Oo2R4jvZvI3VGha4TBjndBtiCLG3ANJTzUak3iuqbRfnwQeD+LuAn9fNFDsfp2EwuDj
	 IlfXGSg55nx27TNav0DzSrA/JdegNaws29rCt9hW54uSbflkgIQXzw5pODcTlUvWFLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
	b=jIhkUKYKzC+ZsCOgI7zT1AyPlX470Vl4crVGPxUAgIyy2y/qvzPpAAZljj2itnbc+qTL
	 lvHPyHFn/iy8rSMHVXC2BUaXs2ra5VXzIeYF+AyLqqgwPeV/hE9TKOYuUqplUqpB68/iD
	 rWZ1wHg7qu7tFfvZ/bEZx9nA31cC/YVif0nOVBovMadyxiytMLw8wPMvLLd1Do8fMpDCw
	 TsWPyFFtdqxpknhg+4KHr3gTcXv6ODPC+h7gDfPzJyQCdMsYhAgITQ5FHfz8kydB49Bgw
	 O3nHrbpVxKIXLCxcfRqurWZqNVSZ28a4yh5MNjPsyWGVHa3es13KOV5C9m9eOG+6f0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TGRQHprd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6766F60705CA
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6766F60705CA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TGRQHprd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so380319f8f.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596759; x=1798201559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
        b=TGRQHprd7QVpJb/aH4CxIzgUt0+eE0paxy4v/zJyO9y1Z7AfgLs8TBcMpSmgj6TgsM
         M4gtSoPAKKIry07zBYMQmJja6IzHAA+u7Fik82tZbBwoi8REh1FLqZbc80XgTbHVEv/8
         SyRDWG8Xs1iqUmN4EA4DWlEGCzabGv3gPdCLMaezRuNBwArzamEJc7AQmKf45sAr1Yix
         epEgSCEpbZMGl2OFul9JPGUbZjYA6kNOKy2m9gffJQFYPUe0qGtCGjoY8/A+tRPj8iSS
         s3LkgHUdEzQpekRhLZOWtePNpmAgQRk3yozAVL2lOrQal33GlRxLYMODKb51EwSRoDpT
         ikPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596759; x=1798201559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
        b=AeLbRQDzuQs16+WIKp2yE4If9a53DmupjeOTIHoMTLT6N8WHX9QbYx3fMCu2Onz09k
         wGU+IZUcmBd0Mpskx/Zv8SMhHQDFoKtGsFrrKHjzCzoLKnXzMGgk1App16PrRwCN0qoX
         pyC7OrSwpFqXDkZs28UsDvay4XuaOWFW6OHyU68wq/+IyXFaRpWE60NosPgf44UYYwXf
         HXo9/38Wuq95Mdfu0WpFzqp+ye5vEva0jpNWCdY739yIUlL3cljXR8Wkm8LlLtDRh03W
         hNHYLWNYVhUieN1ANTNHQAuBhYzcgDbJ/RpFzLS24zT2R9/nZg8eGKdtzM2ZhqYRwpgR
         VkoQ==
X-Forwarded-Encrypted: i=1; AL+hErFDd1junTXgqZgLKv2cseUPT+lWv6GD/6p3C6MXBimVXlWh13s/4rvTCD8BlUY8oXhEjMN32V8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuf5mxe1q9CH0IAzwrWK4UYE5LyAM4l7kwTbnZ0oUgCQKIJnWL
	6U31GrjuvwigZYaQ675P6cd3V/M1LnAjeHa1wd5myi3ZUtPE4TayXXYMC08r1Wv9wBYNGvkG/K0
	0L6uaMIQ=
X-Gm-Gg: AZFdTZf47Lnb9JQfCv49xACwgjH3lICvSQo3yWpgfeOq6seGMJgPmLDo3uvYUN2Dt8Z
	LfmVIzwSxnFRkkKWZjCfJvjA2UeQRHU3CTzTNbah43gdThGjk1mx5vhSWFIUkBSZ56Rr09sKm9a
	72f+UjnTUkUKS5DvkAj8GbLxgSMljBcFQb68lEY9p6ZSSp4wr+r1yNSQLezrs1q/GxouFOQroXt
	AQRFTKH1pXoOdKRGPYXMl+yqxdKwqlbStqyBw1aS9qtQ5j7PkPkkOWT2CHube4Q4OmW0sWsf0vP
	gKCayrnz/TOdqqrb5EN3IOQ9v4kcGX+bIkMRuM5hz3OWP8D1I5e8xHEfRAnKpye93tWhtdNRBBc
	uR7Dvz7Ix5+LgecvUIq06nLUxxBUrQ+jF3gk0HwqkQJ3AGPADpeKH8xdlOHj3WYAHvh/QOs8tfv
	JRxi1jCwdwaBYczeJ80mH9vquLhW/M5wcCh/cG8s4GDhSoaOT5LxeB4te/D+ntXfkNwLPV2Ehd7
	PCieYyls7Hx0O4SPrdcXrzvZJtHTwc5/V597MqgWxdhYtxaxz3AwY5kNx8MGCTvKBekCBnh7Y6m
	x74ezI4mUONbcsdEI3kK3usxeqdYtKMueN5DrEziOrLM9F8oLjioi7pb3rVEM2Mt73DkHOXQZRy
	rifchJPBM22OO0uQnmL/ouxSjh9AcB1OKLvNc005x7abiSjm0Ixo=
X-Received: by 2002:a05:600c:828a:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd9e0b122cmr84112585e9.7.1797596758976;
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 36/51] ceph: fail async unlinks that get -EJUKEBOX after the submission
Date: Fri, 18 Dec 2026 13:25:10 +0100
Message-ID: <20261218122526.3429257-37-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() skips a request that completed with -EJUKEBOX,
as ceph_unlink() resubmits it synchronously.  But __do_request() also
fails an async request with -EJUKEBOX if it is forwarded or kicked to
an MDS that is not active or whose session is not open.  Then nobody
resubmits it: ceph_unlink() has already returned success and deleted
the dentry, but the MDS never unlinks the file, and no error is
recorded.

Skip the request only if it was never sent, and fail the unlink with
-EIO otherwise.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..34483e745cd2 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1286,8 +1286,13 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 
 	synchronize_rcu();
 
-	if (result == -EJUKEBOX)
-		goto out;
+	if (result == -EJUKEBOX) {
+		/* never sent: ceph_unlink() resubmits it */
+		if (!req->r_request)
+			goto out;
+		/* the MDS changed after the submission, nobody resubmits */
+		result = -EIO;
+	}
 
 	/* If op failed, mark everyone involved for errors */
 	if (result) {
-- 
2.53.0

