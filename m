Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610696;
	b=tuf14BzbBMWhmkD1hko8KEnBfBg/p8mo7y3eX5r2NvN64gBryG+jc9WnK3wu+HOUBUVp
	 S+agdoIGuydIAtVRKDzF/1XiKRI2De2X2OQxv8T0ZD7HtLC9uFE30oEG/bLXLJip4iUGK
	 FJqwILgx3Wm806f4dJK9Y3Xp51YDNrLZSWfZEBU84oxduU70cbZ9VoUzURJRzSs5hTVQa
	 +uh0ElTTcoIE1BLRI3vSo/e8xtuM3nwd8EDEgLTCElCXUnjQFIbohU8Eli32OIYLTEvp+
	 8qFffD3GM3ncFuO11oU7GRKbs+nwcJYpWFfYKAQAln5j2rTFVbGMMG/c6b/KGR8CxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610696;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
	b=s6EuT0DBpdtvJucXTY9/Tmkh1VFQH0lWyXL7bfsgT5sJZ07tGDT5Oq1I9kmokPjfs8wT
	 V1wkq04vyjJEAOYSgMMZSh+SqgqwBARXi0pb97EzoYOP8J9qJuyWxfxY8vbgPD2RMlX95
	 1R6OuROUdaIHsWPYP4gATVT/4xSjj2B8W2CrKd5lcynZn+eDegvQ/Ay0ksHd+dwx/e0u1
	 Iojx0tDR6X2qJnQ6EbAm52ZYJFVsguXHfs2qzJxeligdYuJsTI4GAYHF9UG6GcqCQ1s1t
	 vSiUQQDIoTnosJnObEfPOxYPGqYSHMxfVlLbSh8eVBhNgL9YxJHt8SE9S8L4WsGjJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiaPCRDk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SJhF5lUM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6EA606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6EA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiaPCRDk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SJhF5lUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
	b=BiaPCRDkzYNe7GrQJIza2W4GmIazsqGSTnU/zOXXbnWQ26+HszIg6eq+UW+kfhxDunt1fp
	WptcVAMkj0cP8AapGJBrKgC6w13vreMjkhg+48QwuJhehnyKiYiOmguys3iNxNLKrDxQLJ
	Aq8MHcUdDJtjuaQsNHmik8+EKgy8+Jc=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-682-bH4veUGMPK-0HyVZc-xtNA-1; Fri, 18 Dec 2026 16:18:12 +0000
X-MC-Unique: bH4veUGMPK-0HyVZc-xtNA-1
X-Mimecast-MFC-AGG-ID: bH4veUGMPK-0HyVZc-xtNA_1797610692
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495dd0f07eso477526285a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610692; x=1798215492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
        b=SJhF5lUMS3PNDoF0ZV1gRe6YlNxD4hPPxzgm39sn9/7pNBG6IGPEuUSiPy1UZOUQIo
         vUY9B4y0GD1Ajv/j5o4labjP8rCvqGUGcz5ITslRiHsO5Cgpxd6udLVZd8MZCgcMm7hz
         hfyrQJG9J2FxQJi2czMio7EG7RFjp0PDwfvcJDxx8PSCDKxxG3PDeAobojoA2k3s9GW0
         O3i1cPaU2MalvJnLLo8vykhfFbqygrfUdf1TLmH+qbPXY3o55FEF4244jUIQUmoYC1km
         DaL+h3HGCF/15oI2XA2/x9pe06qeGzF4YAM6nhltzvGKhJbybMkNOK9XuIMAqNiG0J9g
         BpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610692; x=1798215492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
        b=dYlzHQj2xFY6Tiki9E1/6xZsx2Vq0+Q+Ylx8JBk4gPf89D3mc/f+7CTDz4Zo/+my4m
         u1C4NYIYQJF91FgN3dmcJ14mxLmIj96SeFR1YQJFQyWvVcxeDLr1exkvk05fy8pXxR7g
         mqRilTr5vQjWEo8P3lSyv0nxxNZlYeYKnnV+zoQ+1jwRfE9FndGPaVy4MGaoTeRf4RhA
         JW6U9jbjCEA5EhyiwdyBpA755w4va9eCVO46K0z8AcoqI3DQy87kBdJabSHyrOcbj6ii
         ytezWtldyFW+MEyROm+er0MuOoFICTzCUMWfmfHI30Xo6JtSkodhSQT2nEfqD+ts3nXD
         gqBg==
X-Forwarded-Encrypted: i=1; AL+hErHsZ1WKVVPxsUkg+KDfdQJFRfvd40khXpr1mza050ef84tGA8NyvMFjqbRXFBX3p3gfCnr3BrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG21Pc+Mc02CvBqZKrAkTVsHZ3G/9j3wmK+2qL0K3UPlhx1e1AD
	SFqSEhamavrsvtT0hS1wvZfA32HKUOnakYxRN3IGA9yoXXNEBS+SjSgPHhRFxAfjg3ZztyStk4b
	exaeeVEvrigTCGIpwzF1Af7ewuNri0YtQh2AH9HDS7hQdncQtOHOxa/FiF6XGI1O0gQ==
X-Gm-Gg: AZFdTZcb2Bt7vjz4ow7vrqUh/j9ARG1V0JIBjTGhzX4Rr+Wnk9hk2DaQT3uiUsCYFw5
	6gQ030rNrDGcNTife28wZK39VrZLte1lvlg88qRdpRrOb4GuJZufw3a5LKrFfsPKEQmtBczJnYo
	ywCjcLVUtyp4b5dHMzpfgsG5DM5TCNNs6om0GdC982At1mJS2c3LX3JAcgO4kpDQRuw4sc9dbyd
	OVsoEcw3iCcA92xtDiad5krDXO9QwBwcisjEPO1nQkJHOvOjiDogP1Nqf9xF+Dt+NsZBtGaMNpk
	hGQ7ET/ZZ8G0Iw33AxFy3oGOSCedNiP4gLSiWM6DOTlUlY7Xm6BJ2pri7kJQwK37iXwNtMO5gN2
	2xCe6JaU68M0McBBeKYf+rAFGI1EY40Z60FoMCzXtjiBsfXXVM8sHU408rYSDw4Tgk9xwzGaL8h
	IN5A8/7cKrV2lsMU8T97y4LYxXASuH9F8TTbvhtWj99Dk/SdNa8C6/76yqExS5oAXB485cJqt+V
	4lQ2o6m74wCz0EKPSsjvQRODoPdEGjObn8P/AkwNUvQkjGwZUjIXxWGYXqhnRM=
X-Received: by 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id af79cd13be357-94f11ff6d5dmr823056785a.29.1797610691501;
        Fri, 18 Dec 2026 08:18:11 -0800 (PST)
X-Received: by 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id af79cd13be357-94f11ff6d5dmr823048885a.29.1797610690699;
        Fri, 18 Dec 2026 08:18:10 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm74056576d6.11.2026.12.18.08.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:18:10 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] ceph: fix reconnecting snapshot file handles
Date: Fri, 18 Dec 2026 16:18:07 +0000
Message-Id: <20261218161807.4035867-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
References: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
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

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
