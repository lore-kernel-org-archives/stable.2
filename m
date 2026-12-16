Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441162;
	b=dH+k1Ri+eesjm2+OSVmOHhbybLLclF83daDcAx6nMtZx7KhrxgTaH7ZKDtYVFq/ooJhz
	 EU53YArRvAN8HzQeKmaneA/rvcw8f33ud5p6ew/8Yb5JtroaHPaxtQPU2JL61w1ON8jig
	 89WZX/nTn2BpFV/KLeKXJzQyQbK4WU1Dgjyn3Z0IKI/QGP5vP7IbZZXVW+tRFPs62D1Y1
	 WigYpScNk6TWbkd1bsgBS3iuEOifa9We4YIRdE0zfqg72r18a69KTxCtkpsHIriDGhgNb
	 U9D+tYghoccYgL5GLTSwYgZn14iGd6KdnhdTjon35rLDn22/rxmNl4PkquikI1MqxGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
	b=26AreTaaytEY9yUcUPIyQu8BS8+xJ7Yc1EqwoPhOvgSJrcj33h4XUehjN8+6Z4qI8QX6
	 cvyLAQD7r90S9iXHwcezTdMWeJVrJs3Cjg0dg6fBxzpDKsCTAqapb3B5K8uuT2pnmU53B
	 D7Ow5cKDSgpWN/Dj7TB8Q3NFh/lPai7bz3wJAVvE6pzRQ2/SvbKRB/Voyasb1g9CDsSpG
	 oLM/NPGvLtI303cymFM130TgW6sQT679c0rdq2ulOjdu4z8+U0KQrmyoX+QG3m2oUpVwm
	 2rwA7sbjZaND7ARcXkm9f4f9h+jOSh9K3kfweEAkP9icX2bvy48tb60NmaF/UQAqq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QiYKOJ+4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CA2606A68B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CA2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QiYKOJ+4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1798751f8f.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441160; x=1798045960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
        b=QiYKOJ+4rCLKSx/3Qa0GeWdBTMRExGEqNb00nIo7zWG098un5zIEZ2cZ//aeI4WaZ9
         so+1MFZPvj49kxr/SjmOItGdTiW12NvoAc+31pwj94LL+3cCUWlKevoDps6W9rpNgUFD
         H0ZXjIHM0nib0wjns5tREC+XSqiOBIxbC0Nzfda0MskQCBqtt3iUGsfOyGtiiCcC5Lkn
         KdMwOeO6FXtfm0P+4Uj0DknxQbrEVMzbfbosr/cI2D0MEv5w/ZDqNH1r0THzPMHqejMQ
         sUMW2qMpYeg1dWAx5wTrjYLfUG8HLIDLnZ9GOua/gbGGNnEs6lZIur5fXvyEMjFdmKhw
         UO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441160; x=1798045960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
        b=DKIxvRPaqcEqxw+2gylRNtqH5cG/3xSdKWedSUawWZyrE+vBnHn7eibjyd1p2L6nms
         T6KQxipHNdDBN3dsGN/h0+qfGx4mDlbIacbgigZEKHyUnsQNWpYOYxp31ISDfgrBi+0E
         1nT3xORbd0v7YQNhuQUdc/hv0IGpaIR149hkYSkaSXQ7mV1gmHIR9XHfOizLMMLONSHu
         fSkekpvqL5otybTanMH7mwLvSRGm2R8h88SjZqUpNwUdTOsW7pZowW9KCxmcZbBSEk24
         WJo7wRlLtj5vwilULxj5NcQjLwUoaa+aY6r2XiYtUGqWBo6VbuY1DGkNwkO9IHIZV1MZ
         DAVA==
X-Forwarded-Encrypted: i=1; AL+hErEkUkz0fX9xrHj1Z7JMYW/x83facyZuzVye7ZsNSqJb8sxcSoD9h/2piybLgJYSom8+w1QMBY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcFzM5nD5CncloVI1szkOuf9PW8Tyfpoh9UIVFWRjyA/UK3FSQ
	AYpDzm1ya9VNf5c0sTrjpufI3gBcf0Nzt78XZJQlur6QA5GCxyIQf/svem0qKOenV9AIW+VeDfp
	WJ+12VLI=
X-Gm-Gg: AZFdTZdO4Riy2MJ2kHMydSG3RsAK5P+wlnOOIuoa1dMT4ZwN4gXWhcmW0mYG9SBQJHV
	gQcF+vz94dvh2c5m6unI7qXDtzU3eeV3oXCtOghBxHLZNa64wjeIa1xxYNUmFemN/a+kNTE0gM+
	T33U5dOzdx2R7U5ohgx1IeKFOVNASm3wsOYrf2+2+JN+a0FG0n+joUUJAl9W3nvy2eV6hqbIK0x
	nF1EeREy5ogCwvEiGm7lSCF4h0/bjrC/n9+RByLZ2eybmI+k5NrD7jUr/fKkmyYBEUTQMcAGapL
	cH0R4Xt6LHf6D6SeR2Mrn57hgv7khZrA1dtZzBax8GASum55N7JupgE3HR6aG2vIe/1LLIGuS80
	OfLLtoxkrv36qIpKLTV6rQua9R/IF3qNX9F3D6nNbM/rpRtq7lkYt/2oktsD+4a0urMmaNDrYZ/
	iCIWdLjz3p1at2LPPprnAZIiTgWV7PhHtWg8EsY0rEjwqjGFqNAKrYD07wHPlz4IPWd36A791rJ
	t/U4QIxjzq+rz8w1z33Cw7ZUXd53EWq/ekrHHf+XLJufoaaiOuFSMA8ifbRPMF3jhe8DY592DQ6
	d/TTTTJ0VosDNtS4sfNLrqqtTpOWqeFeyEsSYnRdVxtlpOkZAkluN00f8LFhKdOeYV6PDqOWa8M
	R82j5jW1oO7Bd950Zm6SMZGR/8P8DRxg8a3strJaPJDtvMLJzjQ==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bd93488a84mr56173385e9.1.1797441160259;
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 07/16] ceph: fail the requests of sessions that are torn down
Date: Wed, 16 Dec 2026 18:12:15 +0100
Message-ID: <20261216171224.1546604-8-max.kellermann@ionos.com>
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

When ceph_mdsc_close_sessions() stops waiting and tears down the
remaining sessions, it removes their caps but leaves their requests
alone.  Unlike after a CLOSE reply, nothing resends or fails them, and
with the connection closed, no reply arrives, so the callers wait
forever unless the request has a timeout.  Since commit a68e564adcaa
("ceph: blocklist the kclient when receiving corrupted snap trace"),
this also happens while the filesystem is in use.

Do what handle_session() does for a CLOSE reply: clean up the
session's requests, then wake and kick them, so they are resent or,
with the client fenced, fail with -EIO.  Wake the requests waiting
for an MDS map as well, like ceph_mdsc_force_umount() does, as they
have no session.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 62be4288e109..16e30179505d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6987,12 +6987,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			cleanup_session_requests(mdsc, session);
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
-			ceph_put_mds_session(session);
 			mutex_lock(&mdsc->mutex);
+			/* like for a CLOSE reply */
+			__wake_requests(mdsc, &session->s_waiting);
+			kick_requests(mdsc, i);
+			ceph_put_mds_session(session);
 		}
 	}
+	/* these have no session */
+	__wake_requests(mdsc, &mdsc->waiting_for_map);
 	WARN_ON(!list_empty(&mdsc->cap_delay_list));
 	WARN_ON(!list_empty(&mdsc->cap_idle_delay_list));
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

