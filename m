Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920183;
	b=p8Qg6MEWREFYO743HZkoBTc/Hsc7IvBXot29zsN8y+6mSD4/NWRn7DVXXIkipBpmqGW1
	 7b2XqBgrecqwOhBFFflQdL4iqUfHUIjrsg149k3ZtX9dYXVPFAMWWKeDn7b30OCt1nD9h
	 KwNtRnWlTCwqi+g+msKGrk+MPlNPDrOdTK7TXBqpuGN/U7Fs5OjHWaWkEWSiu30BK8l5x
	 he7WJpH1dbVrI++J0+4ET0v2sKweT5HWbNr3GHS8L/50LxOal0SC2A1nzsIQYoh+rKhGU
	 MoJL0gCK/pBB5Gd9Xzt3kD2hwQVNtBtv6PVWpDdguUTIvyQbv37J14Zsuw+k0Yw5ksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
	b=Q1Cn1zGIUTKGtqE1OtbjatyEDV/ex6J9wL9QeiTC1xPYo+sp8TiTSI90Lw5omEhjHXak
	 GmgJtcyBX00pilxsE1brnvMaesy4iQWHc3meb9kCwfY5Uy80Wul7dkCPHyGWH/egZWwCw
	 Y/hvJy8fOiqEBR3sXrPciCxJ4GrJWQ1ElDqhfW+ETHMGDrOdOvlV7O31UGwGkt1iULs7E
	 U8KmQYj1F1a6cK7RTgDjZD09WRAidSfRYItP0eqxQLEsLGL8c6ETR+morLCs77mV3ThcX
	 0ej1OOQQdO3CAni0JXdh503buJ9k98cSwJ8zv3vebrIUy3CeFkcl1ejjrSBoFqaHntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWurPnqd;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54208606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54208606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWurPnqd
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8dd58ed59so4252487b3.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920182; x=1798524982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=gWurPnqdkWXWebs2dhNcbjvSTLs7J7aK2/sbPZ19aVXp5+Fu4+zsXBOZMti+eDCaP8
         4bwG8QNOT8b10Eql9txuhDn55oA573Ofgz2IHaUlSzpcV50yHMMSmkT1X6b5GifaJY5O
         saKxUE77v5bH18zFzqbq1fRx9J9abOtp7oZP65rAXoqGiR10XnotHvVHIrroX5JdEaCS
         kbeW5B/vztt2r/rcsvDQxbAkr56MviLxdIyTy9I48XgaSvEoMjMMYmtiakFYCNMMomIR
         d5pj2cgr4GCXgcTIXw/90MMr5re0nJSciAp084LGDUDemp8iUQp7nchOeOzz4v66Z0iE
         f9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920182; x=1798524982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=YcpeCcjuejdMsEVdzuUqxwlrA/9eGpA21j6etL93IW1v76yhYcuxwXBgFdPj7oj45T
         w0fZ+tEuZae3O3CLELXX6pBxN5zUOJ16ezAAMj936rhOtYU4LrfxIjiPgab15+gHDaYl
         d51urVDf7F5J++JMwDLhp+IPpkmYpGCfot/zYFabA3p/hOXhA/TsKtd0hpYCGk8Js8Kn
         MukKvKpQzkrSChew6eWWwVtAECwsTdTVv6HHiqJ27c9kBkY6dU4WjUBkvFaGnEMkP92/
         Kl0Y3ROlUxJaCJxxIMDMXKO98ogEgYATwtu/+VZxclD/+Ik9hVnoGYsfEZFjOcZeZidH
         O/EA==
X-Gm-Message-State: AB4q+uF20GetKevVJ/a9NNrHBMq7BZHfIWaICVkD/x7EgwsBfEHw05Gb
	mvIcI0xnpl0HHgIxNcflBcv2NWdKqRou6CQUtZbcLWCrUsiZOj+1Z7oj
X-Gm-Gg: AZFdTZfKTQ60o+vCGAbtq1IkBp4nvGnhXdInL+G/D4bSpPvUjsDIJyJ/AUBEZFL5YUA
	kqudxbSEKH4/hhsF997ywxL/GBkVom15+CAqtNQeVl13Ro9KCW6z71Df1FNXHhstZj220Y+Tx1L
	Fa40SrFqTx8ZtViNJLITTUQy7Fnlmu62STLRt88ppU9HtIU8NsnpyqjDhNWg2SdySsctEca8Oz0
	OQ8armxWdtNUTDDJX2gY5BLFgL482ZTNhA3enLjrmWD9MW143i1ST+QuyVpBoVycCYbTS1mgY0O
	LLr/ilS1qNncmF3vkYaS1pZOlwA3X5O8z1aPFGVL++A9NtiRagHGLolo8M+pFjHy4dFXRLDt8uG
	Ioqa/TlWmPbwc9anj7HLbCC/gPz4SSvA83TGnH4I9Li0A43HRFco+RgK1qp25p3iNjVy4FeFzX6
	YWoIcugKpZ4Jx3EF50NbFTgsfBr9oMm5FnFJKw8SPPVWjchauz28VdOG8rmE9FLFLTegofoL+2Y
	A/OslG3Fx5sG8bZ1ZrQgpZlXitWs8ztsxJTzVvFG09klnJxkiRayXAbGyjih+423284iFlM9AJR
	6JtsTvuNI3Gvcfb77KKJ/vLKGAogn0Vf6E29wBUc7MXzu+6+9QiE6GA=
X-Received: by 2002:a05:690c:f93:b0:8b7:e4b3:cf1f with SMTP id 00721157ae682-8b919363619mr3427397b3.56.1797920182253;
        Mon, 21 Dec 2026 22:16:22 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ebf518e4sm37983337b3.9.2026.12.21.22.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:16:21 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: jdoh.kernel@gmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
Date: Tue, 22 Dec 2026 15:15:36 +0900
Message-Id: <20261222061536.1903269-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

queue_realm_cap_snaps() walks realm->inodes_with_caps and takes a reference
to each inode with igrab(). That reference is kept in lastinode and dropped
only on the next iteration or after the loop. However, if the capsnap
allocation fails, the function returns from inside the loop without
dropping it, so the inode stays pinned and can never be evicted.

Fix this by adding iput(lastinode) to the early return path taken when the
capsnap allocation fails.

Cc: stable@vger.kernel.org
Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 fs/ceph/snap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..177efb218075 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -749,6 +749,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 				pr_err_client(cl,
 					"ENOMEM allocating ceph_cap_snap on %p\n",
 					inode);
+				iput(lastinode);
 				return;
 			}
 		}
-- 
2.34.1

