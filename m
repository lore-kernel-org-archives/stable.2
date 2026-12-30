Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653490;
	b=FxOFAUpKWGyR1t+5piD7EaaKvZdwe7lUCWnIPDoaupzJcMQl1eh+vrpU4B9wL3ontYBD
	 poFuINjlOQhBUD3K7EdfGnyZQ8cnTOg0nKT17cOK8Q3t9K3f92JfJzKw3tMv1HQX4KPg1
	 W7HHnD1xqdq7Ex58ShO/bUgETqG5PchE6XhJXZ2Hdx/3PAMR//TrARWzXencvaYrtu1GE
	 EgMargjIwYvKE6O6NI2SKD2/X1zR3KMKuVJqCUSkIbhqPYm77qh6gyi6zr5McGBaKuSYn
	 TUx9ShWre9clb0xbzbpZFHq/GCaKthBCIPdM/lTqWW8L2siphCGx0EyYa9nbi0K4apA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=12ZLCEFP/JDC3f6165vk4xHaeWOsichz7ihTLWOBY/s=;
	b=vNqIsI5SYgxjKcO5xZkFIPXwwf5FdOiQjDh0zvcqa/wLrrptf/IXc2ZSnoBFrMc62yUF
	 7PQwMpjCfk8/9q129xOAnfBNBirncVdHI1ZJAMkTefzrj7K002m1e11eKsAgJ+9L3Ljsh
	 kVhUyjNdPdo/rKRgScRl1UNMUoavCWTUa/s2PNOG+B0+ldbESXWdofluwa18sIUukKl0j
	 CrDDlNDhcq1196mGpBqUpxkgNrqYuAbcMl9nCxptEnr99vSs7OCj8QcerGvG0AW+0MPoz
	 RKzYsrl7DbsTV/ADnds0uIXw2wl9KYoNz1bbT65YQDxj15VSCWo/DfMhPtm9/j0A5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HErFANsu;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC8B606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HErFANsu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5157589f8f.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653488; x=1799258288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=12ZLCEFP/JDC3f6165vk4xHaeWOsichz7ihTLWOBY/s=;
        b=HErFANsu8QKQdFrj30HqtKeUAVlJM9vFhyR36WdT6KALYw8lg9DpPZKfuO/mmvw4wb
         dVZDammsDq6SXVe+L+FrOTczT/4DcoeRdxHyd4NU9BxSUWUE6RVf+kgcYOyx2fiIdAmp
         c5Mh5gp0gcAV5sIhMUJb371q7Sj9Hip0HLLxtiZ+BTlsWoZlSdb5Ft3hLM8O5eenQapC
         jBiHXH+fbx7siMkLBXjKC/VK7jAjs40WIPIwJOlHWlfQov0saWLiK/xrVkp4Q6sB7g4N
         VpkuUJJh0Bw3Pf5DWUJ+Q79q/IhAo503NzhPT1DYFNDc95zewnhP2XjfyCQVGWXy8jhZ
         +SpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653488; x=1799258288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12ZLCEFP/JDC3f6165vk4xHaeWOsichz7ihTLWOBY/s=;
        b=hLBbjhYPQ8VA623nU9HIDh7M1tTdn1Edvxk+8w6YS/YuvbO01xfe1CAFFviwwaW46g
         E9INZB//3YYezC9HHkXQZX6GOb7x4O+waV8i7yvQ2UgRXPxUL41JhNTGHKZ84CuxOy89
         IKE7qJD9h9+eGZjW+407bcFeSmO/WYHEjKxZw1pEFdLw6yra54lnKy9FvynMKTqWaVDc
         HKDHj0UgIuaIcgeQzgqvNPLB2ZYMCwZ4R1aJrAO1Xnv1gqAOrbBlXzExIe1F5MpTrNwN
         4Y50qdWcFc5e8zKWhPxp703WEnErAsUBP42yWIgdl/6p9ziRn2/2uFI1/h6gbS5IGC9n
         giKg==
X-Forwarded-Encrypted: i=1; AL+hErGYLgFN9RIFa0FdSSKVN7UlKFKPpdpopRJuHbXHDCpKqnHucLh+mV98Y/+vGwZqmgOz8kBANEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqk+PXsLkD6e8kcvQP2zIozzvI2/Cna+kQVh9t4UiwgGtn69qO
	1XAOrEOfgNJ0QGtHerxsiMJOx+WOVOAJIH3P+m/+IEtfV7Q6sVJ2Z2MY
X-Gm-Gg: AZFdTZcbLYFC+tdG4qgt4WkIBgcODBeDzHsrWTlyPiA9ed/ENgwwyUzwDeVtbVHRgde
	uoD2E1udrJ29pi2Ql7HE5YBdEboYuxgEfZdQGLeve0cuJXzs3XKpR1dz34BtePsaGyDlcCYh+1X
	BMWXb/eA4nqJmJMWt2ZfQ3isNrs94c3me5zt6rkaW0dNHCAz06P8vY/V7NUXtJMU0epMcAsv01I
	oQVYYWBfUrGhWgT+vF/lTFgiXIFVYDXbMya2NYgKOnjwX6eHuWCbi7L7widhn4JVOgCE0UNyX1E
	iEv4SxOlJHorMV/rIVRbuP3G/aO4QVpm5PAENaPYSnSmdb58fmVZHgK7fp3JBtSZqwrhxjknxl7
	EH1InXnfzNcQN/ADeKJEaRGo2O7riAMX1IFtXm043NvrkrCjnW8FBCcl7j1eIJf6U1pcgk4IrHa
	TTQG7mv30S3n3Oz57Pdi/CYMEPQx85haXUFRj0Y1Zi05xMDEv7NaSQ411pXFN7BkrNSvBVfP3xq
	jQ3sVi6YxbGKPBe5SIIAeD0tPKsnYsPf2GiTS3eGfxWHGPs0crYL6wvLHIA6l6oub6kVEo38WTh
	s4ZafWJG6MaP08pqi+Nz226QekkbkVfuNWpeZfKkyOoNJLpjOUsfD9u9EhDxqz8NA00anKH+jNS
	qTGfjZx1J/B4ALRJhCBtgQWlc0MC9u/RsGg==
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr402932255e9.25.1798653487980;
        Wed, 30 Dec 2026 09:58:07 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:58:07 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Vitaly Prosyak <vitaly.prosyak@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/3] drm/amdgpu: fix three userptr races in amdgpu_cs
Date: Wed, 30 Dec 2026 18:57:35 +0100
Message-ID: <20261230175738.261074-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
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

v2 could put old pages back into ttm->pages, Sashiko found this. That's
fixed in 2/3. 1/3 is the same as in v2 and 3/3 is new.

I tested this on an RX 6900 XT in a VM with KASAN and lockdep. The oops
and the stale page reads I got without the patches are gone. I tested 3/3
separately on top of v2, the results are in its notes.

v2: https://lore.kernel.org/r/20261230152754.8294-1-gyula.sbk@gmail.com
v1: https://lore.kernel.org/r/20261225032700.373286-1-gyula.sbk@gmail.com

Gyula Sebok (3):
  drm/amdgpu: keep the hmm ranges in the CS parser
  drm/amdgpu: compare the userptr pages with the BO locked
  drm/amdgpu: invalidate stale userptr mappings when a CS fails

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |   2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 135 ++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h      |   4 +
 3 files changed, 84 insertions(+), 57 deletions(-)

-- 
2.56.1

