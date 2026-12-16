Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441167;
	b=i/zLH3Y1PmBjJiux7qXeZwQsaYRSJltyg4Yq6LY/Z4gwbXP/tPd9gsQOWJF/8XltT3XF
	 lXkoxJ3d/QcRMKxeEeVoubGbPxmI3ISCraNsBFoepzO4+bhvLa0ltdOT+kz6X/NuTNJUq
	 NsApJxpX5P2xsZI01MAIXEEbf3n1sNb/87Q0THalzfzXcoZI0YwB3mcavgeG+JTiyjI+5
	 mCVc3Azw1tNX8slO9j4nh8uJEUWjTvhaX2+6M3EXbbR4Wl4T7KsGOvsnbbPXY+5n1JdzB
	 VhnU2Ca6qhwrq8cHYxmOvUjO8fTSGPhAz3z8U4iiDxdYOjDoR9WrZxSgw0+9UZU2SGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
	b=fQ/o6WgnZGElwzvjf/BmAeC3rR6kb2RH9v3jWtr9jt7w2RU7qxFfCxLSQfQa6lbAAN77
	 HDyhdwzH1+e10uPyJ9Bjp5mQf8wRbhqwnEqqLgoJ3jHkVkyRIgRGKE9OMnXpNavjjlZR8
	 P0XBKRnu52OP2oe2dLC2z4Aht4rzvMLW0O2JcWR9Fsu3XfRM6qwP/BMgnlCLsN8xDC3QT
	 yKOJdatEdwm7a31oiqvmDUr7xMqR2Nr1OK6Nm9ilu9vLuo0MiEula83918LZH/NSJoGPn
	 2FR2Kum1ufWdTktkRZUBUW2JBabB2tllM3zilKW76v+dSDF8oN59jFrcxahtM54r3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ijIP+Oaq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C15606B75A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C15606B75A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ijIP+Oaq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18857075e9.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441165; x=1798045965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
        b=ijIP+OaqnBBFYNm4+VAYWePwqA3QAF8qrgiqKi46I7neHr+HOGdHHansUcrNUGE8CI
         OHzsdfgmzBRheEVvBZnS7BkHwCfPwmFtIyOJPxpn4NbkapWM/J5GBLEA1Ggr4GKMXCVW
         6TR42cNY5kDRtgusu+xKoOZSZBMUtSNwL/JqEK/RWkVr+r9DaHXfMbUI6BaWVILGOaX1
         v9H/KRNf6gRLQDU+/+OfCS5sC4u/nf0PfqwFX354QRMeFze5zk4L/s9QYB9WKPXExoXM
         hWXuUhutlj+nHlKYMlcq+bsXTSwMe60qpToZHm82SNGg78nzi5LOCien1VHrM+6XkA8J
         hM8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441165; x=1798045965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
        b=dfznG1HETkEHP4Bf02ZFYATVObbdYUrhlYOWd0wyryidBWnO5feWen8wGMZY2Z2CJm
         dV9jUhFueHBfyHLO2w0cKNnOKsw2iKIlw7PFgZrnpGqdf1Pd+YIH9BBhtfCszRfI183E
         vLltdt7Dc7HKRcacN8z+/aCiMRhIG+mLBbYsLObGHmpgI2xOEBWdPYiK66baKGCDR+o9
         2h+rEbUwMtiEgs/CJB/W2k7GraNzocpo5EX3ol/9SdZ0SC7cc7n1xWXlRcJJHcx0WWH6
         HCMtZcxltfG7HZqVixMEDteGDfGCo/vP9XA3IW/Kn86/mIysD9+TchyfaISGRTIKVi4f
         50Zw==
X-Forwarded-Encrypted: i=1; AL+hErEcFZPAxJxQbw2E8UmcIsCDOLgn5ssdliBh1ALBYy4zonjgm8zh1kBc5S4FBWDi27VwAcSZEc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG70olR05M2qV3jsGzfHXoF0mutnSIPXZdW45/wo4Fyiq8SphuL
	xVGpBOIG/qyt6ZNm3yhfMI1TwahKnxG/QT4Ks9uk0pJi+UDOF1VMFogXGhyHriJovfE=
X-Gm-Gg: AZFdTZdOdQSDxBdqeQxJuuSEc6xBCflLLNN4pNC3Tszpp+TBxRSiRHWtduQJ/Wy8WEr
	AlbwHWVOqp6bpXbKxl5UIyI9E/G6mcuVLlrcGPebffiXx2y2tnBiZWIKT6FCyAF4ceo6XQUOSHc
	WC2K9b3xlBrD+kzHCLDR+kbo5to+Zvw2WuYs1EBFOTkwLvzsY0f6nosRvpD4RheNpFrchFUwCyT
	6FGn7mQ4w/OgnhyHP6igg77xzo56sGMM6iEIHMnbm5muOEhnVNqcg7Y+GjsynvVd+TYocIhECiN
	SdrB31qsNW/fWZaf2tJ8OjMBC96758eIQfqpeVEYfCy3vJRd5wg7pUwdtGXmJoy/cRvv8iTXOgD
	FxESD2VcVVM661meWCsgl8MzukioPzUuBT1V2aPEyBTzxwhji5a6nelh3uVd8AbBV+pKGFHJTOf
	cu2LXJ9xXx4kz4tqmr6ODGm2N8QwFBANTDK/uiuGPERiyImtALjre+RQFN4HZQBhr0al0cheZPa
	i5qMGMdR7SpgMaDGvbHhqyBXmktAkq60XZ/m5Ym8uIBPInGc1h2azyEovytPIdqEN7bskh6kYtw
	aKLnp3hCgjP5kEV2rnaxt/9GZJm+b+dajyJGSveW2cLdgTYE8oXk6o/2imyBlS24tSv0NWDXvy9
	lnu4Lp7Scfl9CWpxftsr+p0WEb4nmv3pwHT+ykj/6d1TSkXzp1ZpNecvqnacKle8GWs7v9B4=
X-Received: by 2002:a05:600c:8584:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bd936c5d62mr49194035e9.24.1797441165616;
        Wed, 16 Dec 2026 09:12:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 15/16] ceph: put the split realm if the snap trace is bad
Date: Wed, 16 Dec 2026 18:12:23 +0100
Message-ID: <20261216171224.1546604-16-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index a3d44b8f38ef..d1fcc06284ac 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1175,6 +1175,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

