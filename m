Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610599;
	b=N1xJmguluJVEqjc2i2iKJNopvEZql3NlhqfAEgH4NywiyRaCcSZ0FqQJZaUVBHeX2OjA
	 cawnblDrOEbQLKsseVIiVuOlggB8O/zHXuztYM0h0JZ7K/G8YlW6jPy0/Rr9DM5MuvpGy
	 pm/7xjka0JyORPRi6Ose95An++q8e67SjiLSr8GOyBTE1IjgXPs5a7s6pmgnSx3b60Hgp
	 sIUdBN1RhLpjkoRV58DJkxKNwkqlAuT1mhG0lAbjxzNZcRCows2fQARyureEa+Hg6+LXn
	 7qWnPYi3NMQAD6LMP5sohnjVbZBh42gzWTmOPwG0RkylHZabRwgtw/KPtg8J/h+/LIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610599;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
	b=THPom3hHk3n3vfgm0MBfxQXQR1j7+SMPTSK5z5LtNu/4oR2UZxomomfQJjzn19emcr0r
	 nKMTc1CExyhPu9GDT7B5/fuAPpKwNlyuc2eakGErCGiYnsfGYlCBUETnr8n0UjOnFTSii
	 OyzqKhD8lnlGP6WJZ1BSc002vzsTQQcqJLja10vKbfMItOd/1xTSixcbCb8M3ipbU5gC6
	 omuoWR0Ns+VFvtpH78EY4d4zIawYwlXhLDmPwSAOe0CnVieXQHY6ZMdLF7H6Sh6xwWOaH
	 Nb3tkUDBPf4PHk3An50+HVAufkBHMeP1HlM9q9MJ0mOg5r7H1vBdHzvUzQCOUYU4+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=djl006mO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbORX+4S;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A5E606A684
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A5E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=djl006mO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbORX+4S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610597;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
	b=djl006mO3y/J13o6aLNW43yNcd5dtWXZwK+Imfy7RRoX3df2cthq4Z6mDMZNn+oUsND6kD
	Uh8FsM6eHMyNCj5iLGdVUY5u5nx0PoEhhPJnxApsSB0yfVGM7EN/RmVZHOgsewQVstoOwp
	qS5kk6zbYR5Ke5IHUMfdh6ywJ/UKRLo=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-439-bpRJ7hGENOCzG0VLdnMq_g-1; Fri, 18 Dec 2026 16:16:33 +0000
X-MC-Unique: bpRJ7hGENOCzG0VLdnMq_g-1
X-Mimecast-MFC-AGG-ID: bpRJ7hGENOCzG0VLdnMq_g_1797610592
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c56131d881eso204421966b.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610592; x=1798215392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
        b=fbORX+4S897wkk1Fkns9lup2aFGQNX/n7rBDmKF0GvdfBcEvxtDYcrZEMWtPWEH8x9
         /dSg6Dg2Nqr6snT7UUdyAz7lYKql2y3ygzQfII9vo/beWpOIyYMqROhRzPUoH/3Hr8fs
         LS5l1V3adU9p+ACbOYk4EMeAvfgWBbr/jFYRPqJfe9WRoxFv58mGle4bR4+OsSDJ61y0
         QRyz+GTSiQWpf92TyzIGTHEKa/4IFaasWY8MoXTVlBhKlFS2NmWSkChJPw4eD5KVKkRi
         EHO0WPif8LTYAWstXjkjn7FU6fKx/rsNGWnRsPg+v4Ghkg209WbJYiYIkOYobAg/Q0OV
         BCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610592; x=1798215392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
        b=rWKezWVRgbaM4FBL/NdwQj1TmTXvIqv6JIsI0SSl/8+EsOQlswL0Z60RiIONrimhxH
         jTFMd78mrMdFedTWbybvmK/pcjnaJh6YUTX6aefuJefQ/LqQ3MAc3uAmrMVrVvmn06u0
         j88a2dj9KRLbpYHbd4S/Bj9OO4ozvqbDrU+mNd7puoPQzCeKY+eZB1+LK2KMyT18HbgS
         ZvQEzL1AFCUiSfvA3QrXcRM01BaVZXGsU9sT6Qk+Y/VXeZ8+Z6rIG8UF0qAC3mlGMC8Z
         Gduz0taifX+7XR8YHL2xjdS2fU2hzAyXXSncrQjL3RwS8Aq/AxD3qaz2uBGutDVec55M
         sbug==
X-Forwarded-Encrypted: i=1; AL+hErHDQS6hViG+eJDrxj+wYOR4CGu2mSXRUSh8x67Mf0pgK2m+H/LE0wHFozHrhMjewfg2C8yvcpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVzsq1eGUl3wRq/sPxxn935FUhAEub/wPF23D8fIB6kzEC7b1Q
	4iDpqXAyvDIxlSYhhFzmMMFk/XkKbxGJkAeGApobLXYnrn/i0PVU3FB0nfVcna4V4veeFhOsikI
	dR2skTK1PaydDyQyX/Ga6ZpL7w+xiJDKGAxWkfv3j4wzqqY1f92T8zJiQkIsm5jEIKw==
X-Gm-Gg: AZFdTZfW+eISLeLvq6p440sdAs/cJ9CPzQr38gv+2PPMBYHTgugvyBAsDazuJ61RXcS
	UIbL/It1Ll5VKDJ84VGt/5NOLWgMpwad+SPhUWNl8g4NzclIBLDdV3dm6vZJjWh9O3D65VXXsDg
	jlLvdaiFaonzoZkxmBhPL06pFRTbb02EPm//kiNHC1DTcJETR88r5ZTmcCrUdgirSIFX/En71jc
	fr9Mr6m45exCo27AzM1/pj04uDHLrdNRKgcc6RzZcqdm9hM0z5PiKb4fp4ISNkzry+U7LH1I8d/
	g+Unxl+PQ8Mxc6de6p0jFDdCu63LGQJAm7uf2tZAByDqhQmAB4CBQHNWCJLixtFaGq1LMXxZ51+
	w2QioEu00k+Nl5yJNo6/YahpALe6A7HzlaiLSMujUKNWiiO2jI8HNY6yCK8STrfdnZep3V54zmS
	q9Pf2nGw6ouSANAnE5QsAy8rYq22QwoUkyDx8Ho2bk6MB6Kgpn85X7jKo79gu2lyJpH9fhg1lib
	5FncE2FTl4fCI5b2JXWoaeyGFqQtm413N0nb41/QD7FaJPeGZjZEKrW43Wgilk=
X-Received: by 2002:a05:6402:c46:b0:6bd:37e2:d0f9 with SMTP id 4fb4d7f45d1cf-6ccac9c3339mr1692168a12.1.1797610592513;
        Fri, 18 Dec 2026 08:16:32 -0800 (PST)
X-Received: by 2002:a05:6402:c46:b0:6bd:37e2:d0f9 with SMTP id 4fb4d7f45d1cf-6ccac9c3339mr1692137a12.1.1797610592126;
        Fri, 18 Dec 2026 08:16:32 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb1fc01302sm1911878a12.2.2026.12.18.08.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:16:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ceph: fixes for session teardown and request resend
Date: Fri, 18 Dec 2026 16:16:29 +0000
Message-Id: <20261218161629.4034173-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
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

Hi Xiubo,

In 3/4, handle_forward() drops mdsc->mutex before logging
req->r_session->s_mds on a session mismatch. A reset can move the
request to a new session while the old forward is in dispatch. The
request reference doesn't pin that new session against another reset,
so the debug print can dereference freed memory. Please move the
doutc() before the unlock, as handle_reply() does for a mismatch.

The closed-session case you mention in 4/4 can still leave the syscall
waiting even after the peer responds. If CLOSE aborts a request waiting
for a remote xlock, request_start() drops the same-rank retry while the
old request is still active. The lock ack then lets the MDS clean up
the aborted request without replying to either attempt.

Please pair 4/4 with an MDS fix that queues the retry until the
detached, aborted request finishes, and document that dependency in
the resend patch.

Thanks,
Alex
