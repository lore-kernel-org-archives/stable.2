Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341658;
	b=oxRUArrJQ78YgvxPakd17228bNvhLfqVETT1vRg7Sqmfx/XrN0ZMqyOz5ugMRcAWnJPq
	 5FQuWGXgZRuMIj0AJuqVEOYuz28CWDvJhnmFfcGj8lqh2Eg/+nrs6JqV3mJ1QW494FPCU
	 J2U93XoLm30RyDYfJNf5V5zuOYx6+2v4OcU3Vd3YQ0buFMLf1l2WqZVFto/YVX66UdkRq
	 zGeY/5QYFN25+nWI7QBs4gPZ0d3LMZ7LmYZOCOefjSFhqGQzriPKT1Y7rV1jdMoUCWz4s
	 BG1JrT1nvgvHBaSzpTvyVPspTJK0PvUVNK5eeduoIkiY3PAeBVBmoiB1jwcefAu9UXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341658;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
	b=ScflyoT6isfDzCN2s/uAyb606AZbiZgxJytuMGkgwtux8TouEsokzIPmmyiPAjc++BPv
	 o0LeDwYu2JDnVqgqs/IS7mUHysH1aWtTKILnqlDm+fu85qXmoH9GIlq8+k/ezJTGxe7Mh
	 hHw+q3sht3clVp8VUrx4ZhgCyTvBr4HnidU5NsM2pgrPwJHK2JDR+bY+4HVOSSsm0r+oi
	 p2vf2UTukkFEsrlwwiB3S0yr+qpIwwV9Ww0sep+c1cPaA8Qy2SZBhpoFZ9+Rhp8ovwIXQ
	 Cd4PocqZ/lR1GIfPddxrcy3RtYccEgh74bVhNyAFbYHN0chLTCG1RZSFcQ2vkk6XEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAa+vn2r;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=blfCNus1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF58606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF58606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAa+vn2r;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=blfCNus1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
	b=hAa+vn2rKzqnij2NaCm0d0fnxlB+0vgpCgyyO3Tmusephczj0uGMOfB42pzaeAopcLi/1a
	ovogaPaZtxZ3kaRxRb0EV/msbRSWtXxieKrX1+4Xu/hcsA8+TSt6d72F6hptY1bPx5OBxU
	UGtS8vKjZwhgj8Iam/v43O9rowpJKqg=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-93-soYbrF70NxmMG9HB3JhYRg-1; Tue, 15 Dec 2026 13:34:14 +0000
X-MC-Unique: soYbrF70NxmMG9HB3JhYRg-1
X-Mimecast-MFC-AGG-ID: soYbrF70NxmMG9HB3JhYRg_1797341654
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so227812585a.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341654; x=1797946454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
        b=blfCNus1GVgFTVUBZlX8PhUSLJjd4qL8c6zRlQQxMZIBwBGC9zOnenFBRrXhR2Qi3N
         JlEK4g/PqYK2F7Sct/jd1EFi+5AP3cWpv6phiBZnimyM/0o6NgC8RXk4ReJJ586pQWQZ
         DbhuACpC8ftRoF5NKXY3nc1x1FGrLNVwIhzGQoPA63QdVz5xMpY/1asr+5jKV7sGLJ+M
         Y4M+S46pIlffvC4WpuePK01a/z+Z37sd9gwPZw3p/3lfoy+nAGc7Oki9dLVcMD6zpfn+
         2gwNgVhwSVG/v5x2Pfk354yv63z7vJEtwDskrY6Q/w8KiINgHxPQqcAqwWtrWBxylWN2
         Wg6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341654; x=1797946454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
        b=Z6vtB6D7D1MSUpmrnDEyV/3LGYifJNWr2caXpwHwiXiJmX2QuireI+0LaU+Pi0z0mO
         eGtRwmEC6lcazINDqYJl61GA7LTXt0FFUf+wfE9rqQsT6Ko2TkoL3a3EI8UQcolkDPqB
         +yDErtXJcW/NFB0e8q0atlebooxfQW5vg7dqjLIlHHhUuI2MiH6aROXwg6mzebzOAxYM
         koCqJGg9nf4Vve0Mue/EC3+xDam9oxShayqHDft9Id85NBwRXYbYlkxpA4KNNFWNAdyK
         qFjmPvfiFRrxnPBuNW0Em/AlbA3qrzhqVY8V9wCeZzOYa8qzpXI+vGtlwgIlcN/alHKr
         pWIQ==
X-Forwarded-Encrypted: i=1; AL+hErEwBRDgMFtuKwTbgfatcvueOuOjmRhoDTppeKrst0hMRDxqfpHgsW/x19/QB6DpAjj7HHk5x+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKnnS9SOXQ2l6xbccoQiJtEQgWB7bPLp4KgLJbHtEzidMhGAVw
	hEpvv2/PR0qLmg3H+nrdpsIxWoN9tV0s0YkaH0bVXqhrQd+w4519L1FRcfvXBscmVEgrnPd4El2
	lqDMunQvtEiU5vDNMKFZhgoF/wL3e2yzVUksdFGFhprrtcIQi3xEb1jU/mw==
X-Gm-Gg: AZFdTZcRlCOaBuYDb4X05CfkXzvDD4dhSAx4mfovXWxArtzsRuMGiSAXWPFiexmsDAs
	rMXDeSabRxpOev3BY77CGlze0UUPwlKF7w1Jcg+m2cuLPRuXvzRvKJuI/wbV9e11hDYXcfnOvqZ
	nVdQqN059hl9uLsDVDk4rOyH3pM06JSKkKN1/4MPqCNcdNJo3KPpkmJ/ccggoUdKZgT7H/GlApB
	181jiBZhggkHC17lUSzLcbRy7YSOn8nWsa1WoqxoYMKERBJ9HHakSrTb6RtUM/4yJzR/xTHpJ7y
	7K4/NwHN/f2T7cIGFI/st26TnFc9kkOqfMsAhgszVyy21WQ6RORxH62/4VNaD8ZIRZML8Y0XIV+
	4xd4qN9lhcaEpQ9bjVt2lIjuSR6SC3NtMw8AxsoC3XCfCybDuyCrBdW4SI7/f4D9ymdU0ApAkNq
	eyipf6utrAQxwMTvhBMucLalq43mx36KxT73kW+e50uPi5TsRQI7wSqCGimjX/QXQ1UqGyl80ud
	4NjKz89Qt/IRiiPiVKwd9Yd4emW8XXgxvasJrd9sf0QT0h9stNS
X-Received: by 2002:a05:620a:4626:b0:939:f49c:1b30 with SMTP id af79cd13be357-94b002d331fmr1827589885a.13.1797341654236;
        Tue, 15 Dec 2026 05:34:14 -0800 (PST)
X-Received: by 2002:a05:620a:4626:b0:939:f49c:1b30 with SMTP id af79cd13be357-94b002d331fmr1827585685a.13.1797341653862;
        Tue, 15 Dec 2026 05:34:13 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2b4d698sm120074585a.0.2026.12.15.05.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:13 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ceph: bound the split lists in a snap message before skipping them
Date: Tue, 15 Dec 2026 13:34:08 +0000
Message-Id: <20261215133408.3654392-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
References: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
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

Hi James,

Thanks for addressing my concern from v2. When the lists don't fit in
a non-split message, setting p to e makes ceph_update_snap_trace()
reject the trace, so the client still fences I/O and closes the MDS
sessions.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Alex
