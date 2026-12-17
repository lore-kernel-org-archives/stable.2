Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526838;
	b=2KE/w/P1XnQaG8JYfqkrG/PKydyeSRSFzMpregyAUj6PQWg88oAwewGcR1Nga4AbS09p
	 jIp4V0UudLcLNVSVa8VvDu8JPB+LAqXmCtz4YfkDbGGVSFbci/WcPtsoxXA2KBCYD0qdl
	 7kL3kqu8XS3WshQaMsBuIKdZQtCY/1kP+PN7yk7VBrEkKCRvxMfWo+DVvxirM4l8Ij6mQ
	 8BaE2dDVBAf+i8ZmIGR0DU1u2U38FqHkhcM5FeRKzsOLAjjZH6m3vPIo0HuJ0hBn6wPUz
	 VoKJMjY5zf2Eba/ctpbNoYHd7/2sbdVGaQ2KOlHtE+wOrN3W214HTQA3ImyS0yfE/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
	b=MX5mVzalgWAdtSf01hI+TIXUV1oSnvv0LNLf4ojFn+U2xrKudNmYqNr5uRpc2MqvGlpQ
	 MTms+hEV6Df7QNfFsgz5gil4X9JUsVR2xYFk57b9tE0m/xELa+qAgnOApGBteKd+UPqi+
	 olpL/hV/h5myCgSnGBqutWZZuJpusyEfiZaS6aE9qOjYqdnrJZCFSm+9K8FPDtqkm6qC2
	 0l/9IuSMoku6h8q/ANoVhxU/dbfjNWGlJLn4EKCF/c/6QBoKNJgPpQZuNgBWwr9e6JFWg
	 3CEyWmjf1M9mC+nlY4kW3eceUmcszP1/fN3UsnbauZH3sSZ01RURBZhsV1529kNVOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CU9SXNmY;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A839B606A698
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A839B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CU9SXNmY
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so681306f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526836; x=1798131636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=CU9SXNmYxRpIyH18kEcCqpI58vtBQlIBY8pEosFQLMfRoEMU3p2yB83omlDB++OAfG
         RhAavbhm/zSanVAi8uOTmGv7+0tj8NOwHtuBdqgWgZCbusi/hGGb0uTs6ke17peRjA1H
         i51zp1vXlPKojlR1I/3hy3zg5RoNFg0VuJWSCs4JM+c5DocD7blUfKeLO6SSsxU+fkud
         hs9qFOvth7kCxcDRalWnMqstPDoDece5Dsbowhoq9ZCbk1GZcNbxi1maRFe3SHWvebyZ
         Mommf3EFBNvYZIQdBvXulUPJeJUhDtqzcQeHUtA64bXIYjRfxdxrubfm+qGqEvx85oxc
         fI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526836; x=1798131636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=h2KQOgdATqFFwy2a35y42B8y4fllx+fVhtKf4Y/hho54uBXFAnjnw24mpccT4miFeG
         EvSsBAMiAP0hCWka1FuQ7cgdySlpuiFW5zwm53R7ZzNiYGxHhwTqTSzZvZ+S/hwNNMBJ
         b2ib8AEY55fktHJajgSDyg+rb8f+1kR9PMtwB248A6xEOngIALs+bnOqMwCwbSzmeuwV
         DDproMozJ4f/fVDibej8xHeS3CdrB0B7DTpn2X/+2Kk6Z5E+Q6mlRP8v+2B0iURzUtTG
         z0DvQqGNwhD6ELQv9MsWwV87jAApWRjv7idEubiOvzlVOdDlBWF4fFB2RJtvsEzXmXhh
         Sn/w==
X-Forwarded-Encrypted: i=1; AL+hErGghb2X6W+iqNCABMsdWrxxrH2FfFzY25GdF9nDR1kSXl2KxCgNy8VIY4HFoR9FHDcW6XX7UZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8PkBdPCjubF9p+7NjBLJGmFwILxA1KifhspuPq5g9EVRPpLjx
	QMTaoeDg/xA8Z4FggEo1vDuRTeXo65fZG3FlzffIHG1flcD5nIeXsE+MsEx86AfSq7M=
X-Gm-Gg: AZFdTZe+ndCOv/2xA7gvtZsmWyN1DifUthG8ZblFN9xofMJYF8iLfljJcnUu+dZZr76
	HbVgBFxAFtElexNfcXkzsmtzeWuylJPb/BiZGSGucxi1pGisDu5ncBzh2595qGBmhKmv2SOj6hY
	ZFLp+1PYDJg31w5dbq4F4DUxFgEMgbIwRSYlwPNTjcfozYlUpBuIju/HZ97U5tSmjF368KnqncY
	LicK4mKlyDs/LINfj/G+kjngYhnqE9yqj7xDNPFR/81zFDrLyJMkdZulxgTrGmxL95MoGjMGJhm
	mTY2vNtRgXLvIf7OAD8HhMAwYk1OvIqWn0MXjOKdWYBGYNw6XXnljitDVya5U/Go6mDqbbyRfwu
	23MTfZfrxFBcdrKrqYlcva6EH2tobD01Wi9L0BG2He3Ilrjw9/kTp2TSlqlbaaBRO3AXvZwgoJI
	Wjzb52zsnAMZoAJxVX0aqJ8+DpJCNjgyn6o5CbiglcW+mgJhD+eu5o/BgnX/g3adpgRZ/vcXHBK
	/ANdAoMVK6A+e2qKqlrgFcbiM7Szgr+38usB3O8SqEuG2fErlLEbJh19h9VOZSnCBPgFwri2WrK
	UHfY4rWLqAtgKSd/jtm+1A0Xvv00vc8s5zDo/h1lMRYREEEqgJGejjwyrFaO7lNdRyisuPlehzV
	rnoHFTMUHvmxYO2Bxi6reaBcxo4v0+Oit7YvF5wWHLqiaROr+WpU=
X-Received: by 2002:a5d:5d02:0:b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4ec1f584454mr4355692f8f.15.1797526836183;
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 41/43] ceph: fence the client if a split realm cannot be created
Date: Thu, 17 Dec 2026 17:59:53 +0100
Message-ID: <20261217165956.2732454-42-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9df597f16bf2..ce9e6597a47d 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1111,8 +1111,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

