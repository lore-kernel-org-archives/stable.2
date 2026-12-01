Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113602;
	b=YcyWGP4f38wFPvB6YkoQ8j8+oYWbgR9CMSHnn/j3rj/Y6gUfJ7Ls7lUGuPPnmbywYL4t
	 aMEUgyFoHJO1ayDol6GFXMjB4xPwL3e05GRdzOfmQnKdKHpejzkB8npaR6rkk7fq8EW0S
	 jGwFTYFX7Of6o7xPR4FGF5f6L2Vbg8GP8hmXMV2DWcV6GYnjkXL0rzGEvaZKMShXqSH8N
	 N21q2FX8jDOXRqb8bg2/tZXjZBm9F4cbOtq4jnSri0/2SIiGeP1O9+dTvZQtFMjvplbuQ
	 uBAE/MJWBdb2js6KRvj4+9+u5bTxYv9MdALXF4NlEfhazmyc+W5TAjhxHIoB3aiuVeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
	b=B97z3w8DkNWhexBDZWld/TraP/D1o4x7qhvic10cgBIkquvGYv43HA70idDWPmGciVuV
	 oklt2RwbAWH471V5JhEK9hM+QCrYLVnxkLgq5KBh/HQ94DnXQ5D8Efjm7ABN/7yGOLBLr
	 MXMR68sAcYr6tqscZm8984f/p3IS6okuG1DS2w86sRQcgX2lJQoKUUbqjqCGgiXW+Ko3X
	 aAU5Cevbl+UBCkJlxLLoEtiABvcfqLIjM47YVeJIb63U4AuddY5ogvHONhru+UW1bX7zZ
	 Q625ZRmTKrUKozO6LhQhAMD3llkrIadGr0dVAJnmz+MBaUp34P7Fjt0UK0NMIE1YaBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2GKPUen;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004B9606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2GKPUen
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso147397a12.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:26:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796113600; cv=none;
        d=google.com; s=arc-20260327;
        b=GSpGaF0G0Rn+lE5qGElRZ9Cp563wkX30cvwc6NoNJ4tH+oVnyqd8wKeT9dMVox6nXt
         iMLNGUzz5YbeENxdvp9hLyoST0Okl2tntqkNYAcvJDtUtIX8sKjNMwo497MX4l+bh40R
         Octi3IRRtvACmuToZG3su37kgyqv8bgKgnyCGDbdLQNv8zn5aB+LHMZ6/qgfgEy6xwlO
         DfL0CfdEwcrLbJ2fFLosfxt4ekgvAr7mQ6hbtrEB5FoJv+DDXhFrPFXJDrohyBpcRrHA
         qYGOIWh+veW4gRQnbnuHe/Lh/VzrmY8p2YoberYirf2psJf4+CGet9NX6OXrEWSbc2jT
         p0aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
        fh=ZaP7IRyU1Kp/PJAgoABpWt4tXkBrBYjKuftGVtUetlE=;
        b=deV39GlXXFs8Sse95ETjgsUddCKBov5IHmuMnu8Y3TO0XNv33JUPW5SoJihvQv3LNK
         udwvxfOe+6k2EaXUo8VtNzOCboNdtoxEe0sLt8rX0Gvf/L8Ggo7Kf4+fyj/8OWi5BPcE
         yk2x3ZJ6fdX8Ch/lMRcbPQaP1OjnCd8hWYK+Q1m7fN4PxtxOguUksGc0QG4ZXl/8aGev
         welI3kO6IMbNd5w11yGRplfnEP+tML29f0tbNKN8WVN7TIT1fPb7tbQEYCotsF9MnNhs
         nhUesVUuid4TLQ2pqEO91AjpvbOK5QzOztLft/jFtDu6HLlDEkojO7IoexVahb4Wcndq
         XmJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113600; x=1796718400; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
        b=P2GKPUen0/aTQ9eIJjxZT3uVqqk5gv4iInNF3hIID3JBMD9Z5ZkWpZKSUqvxrJXCoE
         4tIjGWuU89vs2uFtIJ8FuiCfnZrUyTZl+6+sm0FBZJFN/jzZ9a3F5aGjtTGmvnx+9k5s
         OIxThUbgNPHCgqUoiA76ElDUfU60/udHkcrjuuNvfdWNvOi21/wL/arwwmvFldWsiZAo
         vf57AGcIbeXIWPODeDuS4aQ/UnmVkpbqtGD9qoEyj8ig7qV/6QzzZhv0SkvSa/cBGtp0
         U5WrIpGWzVD8Mi6guS7gOjiVnU13JyEYlv0WO7jdf/FReYX4KxW4n6wXQFd0UnluenDY
         vnCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113600; x=1796718400;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
        b=VtWKv0mjdxt/I7UM6q6ALiC56eWebifLfi7RxzI58adtfuQsgCaLbm5EtWYgY/WiD4
         SK3DaS2/2FGmmEDdVEfJLazfMVAdkQT1WhqqO/zAE9qLmtXyq8Bq7hZBGEEPS0opKLjG
         GnfrAHgLcLLTf/VYIO0gYfIXKM/Oso3DOKKgRaqnLy6zZCEkblCNkd1+v4i4Zw30/Q1Y
         W28Cv51uKJxZScGwYci11a3+VuiVPGYX4MaGjF7w8256PnQCcHCTOmNhtCeGT4JbdfjI
         xy3umcgIaBj6wGSr5aqn3OMHDw6OJRLwuQ+iQwxkgqDAu+QagfbnaXGUi6PM5CLnQ40F
         lUEg==
X-Forwarded-Encrypted: i=1; AL+hErEXlMXB/uMriN0w5C7EXYcVzch6Q59SP2TBwsUfd00Z6yCBBSc5XVIdvm9Bwcap/94wzwg2Wjk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XP3P5mvEVfkBIwKWaa9i5yP4qpTEGvipU+3fPTCxr79q8sao+
	qAgSnOdYGX547bJ8u2ni9cUwAWL3usKQ+t6lz1/Hkeh7xYIvKYuQ+CDQIyY4L3M5wEgMFegWOcu
	wyxnuzLKs5JzOSkWb7wefQqpEmrxLIG4=
X-Gm-Gg: AZFdTZd8IynZDPqDGGI1ZZeBPbB9bfdKYj5XdNmPG6RycLCUlB64rBxIwiNRINL8JRn
	LXym5+OEnyn81yU6RU0LZj48gUtO/+ip42OyNvaooKwGrQBKSq7aY+SKWarg6z8c8kek99eNMU5
	75RkLD4svRUKt108VhZzr0j0jyT08Qv3r0IwRhPjdeqVUIDUU7SA+4mYH9rMCFfLv/hHpZI8YNe
	ABIAUlkAioOgWJElVAkz/PjlisMRj33CAy5oSVduIYJd+wpMQ+k5X4quoKJtdh002jRtyg4ZGae
	phgyJ79fnw+Cl2XTauTfGyh8qm74qoxaD3Qv+rME2F19UHJhoJDF2Oi8tgLYJAgE1yDTBRpaNJt
	sLMQUsGNnx/O9QPr53swlM++uEc/a1XHvJOUa54e74CI3zVR8tfp6ZFAgXxlKMEwUOLJizmB0n3
	0MxgEZZrEeOob/EI9EcI042Whi9A6vm4Fm38lLEIBHctboU34lo/PLY6YJwA==
X-Received: by 2002:a05:6402:501c:b0:6b8:afbd:64e6 with SMTP id
 4fb4d7f45d1cf-6ba37edaf1cmr26324790a12.42.1796113600072; Tue, 01 Dec 2026
 00:26:40 -0800 (PST)
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:26:39 -0800
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:24:00 -0800
From: Mateo Amado Ares <mateoamadoares@gmail.com>
In-Reply-To: <97a0a9ae-454d-4aa1-b78b-6bfc7e549c72@amd.com>
References: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
 <20261130-isp4-start-stream-deadlock-v1-1-9bf5a6647ef9@gmail.com> <97a0a9ae-454d-4aa1-b78b-6bfc7e549c72@amd.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 00:26:39 -0800
X-Gm-Features: Aa3M54rgl2TEuWCE01hJ2QipdHUTZ4_fFaf_FbrnWUGozNqjFrTHyo3w68p02nM
Message-ID: <CAKpj6=i0S555MSfVRyLMGuFWOh+RNFyqkun5S6+52H0CaAvhgQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: amd: isp4: fix self-deadlock in
 isp4sd_start_stream() error path
To: Bin Du <Bin.Du@amd.com>
Cc: Nirujogi Pratap <pratap.nirujogi@amd.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mario Limonciello <superm1@kernel.org>, 
	"Li, King" <King.Li@amd.com>, "Chan, Benjamin (Koon Pan)" <Benjamin.Chan@amd.com>, 
	Caspar Adriani <caspar.adriani@proton.me>, linux-media@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/1/26 04:06, Bin Du wrote:
> Caspar Adriani submitted the same fix on October 28:
> https://lore.kernel.org/all/20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me/

Thanks, I missed it. Please drop this one.

Mateo
