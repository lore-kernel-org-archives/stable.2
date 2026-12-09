Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776338;
	b=yWeMLVFzOeaRhZ9j+ZLXOR55dMywAXoM1az/ixbZQmqFS1yYHsdgWn2NPlx097q1tbwD
	 UJpw0ysxujsE54vSTL+UAeod0e8YQoADUb12Yf0Pz6abneGhQv/q4zfESsI9XerORSs+6
	 KdszgSY82r4ENfZ3wV2JvxKaXod080/1AxL9aHoL/iI+o0pbNVbR1aOsOIPKQ1SN59qt1
	 aeKqF+yViCyEGgOgGOi7vWMgOa0fOACqokKYZtsxHv/q02Vv0ZsLzySJe/RNs8NaogzHM
	 S9aHbMN2WpWLNhbXu1GwZCa92G14V3Qxy+tlQ+4znYjQbyPWkUlAHVRVUJXpA+NDkoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
	b=AAtLLB4H2YqFzcoXu0I23y1jhn3kMKlD2LYYf0ke+cGlL5s5OJJ3nhP9HSn9VHM3oUE6
	 gs0yTheyJmi71yVKgiZkzooHtjiFtdAExyd8r1X4njKhwrBOXibWZkcPS7qet76sqj/V0
	 pqQXSukbEWTTD/aF2pGCijrJ13b3J9tBdMiLTAxMIHxyoCF62KiZlkyxbkphZETHnTyjc
	 DJtSIG7pqmpc4HuU25X9WMFNxat6LJfN5OyxNewvzJzMSoIaZkkW9Q5XspK69+HBXDsIH
	 FluE9VJyM5ZdgAm7W9XUtdhH1TxEHUyYzrmmOA4JAUapef/HZ3DlGq9/rvgqoti0tRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="hgH/iCNt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CF2606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 00:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hgH/iCNt
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so258430a12.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 16:32:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776336; cv=none;
        d=google.com; s=arc-20260327;
        b=m/ffJ2tj5pVIhzdel9VlA18oUOfmY8EM7dfIuKb5OnRaQMg6iWHVcQF6ULOShh3q27
         Xfw7IE8pcIgQFC3Sh9Y6DDoied+eeYH3K+gkTvke5fkOFhltCL+SWj8pzvzVEI+PYuMo
         NjfzjzwgW+Bc+toNWjPO22fJvwW2lF0RDobs3XmurA7Y4ARiw52R7uTR9mWVkDKdRFXy
         xhgM7h0C+Nle/h/cZlk1Qj+ly0DLH11+r0OxU7oNzmrIt3A/bStaOJwRguEXkSejTJ22
         L7BplLCkJICEiCqXR8B9ckLJwOMPhDaudBZz//IfZMJUJSCHxcKEEVx/vaG8s6g26BTK
         pung==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        fh=o5Tyfy2V2gzL7kTWFHVOhVRH8tzHRj+7VtRF8lS395s=;
        b=ru/S/Sw60IubMuHGTE0BYH41+FAVkUpNfV1tWt0ijVJurSm0/K9NXlraFjsTZy2uM2
         RDY05UnWbOasFzYAYzJHgAGd0D1wlSK5v+yMVxQy/s3AI3sgZ4znpwzdlxZv0Z5um+m4
         ExzwpkHe1GEISq1k8asNn6skd8zClCrxVq53s4s2fGkOyH3jNZVRoBqX5iZ08dWiBJDa
         MlBx/nrQyHHTT7O0wI745bLZSj5V9WVBU+N9iZAg8hyX2LvoauTLgYrtqWZBoZussQJS
         KNEafDVjfp7JF57OGl+xv9cqpNw+fiY7PvKQSlUgpzZTlJP55xtUWqfMxnRBLtkpnLrf
         tZ/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776336; x=1797381136; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        b=hgH/iCNt9xZw8qmkAoBoWf39Xjlf3ULHtA4JxUWm0KbwZQzaNjzf5+RPwKNyacms52
         1JFcf9R9hRRh5s3MGPPEALL4lCGrtm8HJmwxiUTEbNU1+DQ9LtRdUqhWK4djjKkgDDvG
         G744sANHGaQDGPluWLVTw/8OyBC4+amHgKB02Bew2d73fmYbYMcLu+Ekdub1ZxiBnlXX
         JCA/ZUDD1phvkUZY039pnfYWJFeGNmYvseHTWTVvrKE2myHu1/KUm0O9fkKl+RczRvZu
         dx6cxCCTkoHw0XVhJqZAB/lqL5DTD6QHHxrdTF/ArcEM3k81jjo0rTjDBP6pN5SzET7w
         xAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776336; x=1797381136;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        b=QEzipzLSLj22pI2lrlN3Ev+qWJtmNM89jTn2/Uu+ljm9h0+AppP0rvhMVnruvsEGqi
         ZYL/P6Z6r1XLhMvvTw5h7dENErlS+YbClRZDeUYI/WJaGEcj1gFXm8y2O/mnZS7E0u2J
         EtaPXM+r6y26cO4qY2zTNaxb7zpVBqSC82rVIVNdRqrNdFTQyfbKg5am9QMCj4L/2v70
         LgClLrQIOXHtVDTsp8zlylGgvTwISZDsWGunQG+zm5zVOy5F23dimTyO23Q2Mz7019jy
         EW20FybgJq87IggPVgu+NAwTITvNPPUkbR7Pz5YPZFTeSxaYPS7JL9mdnYoQhdlEerVA
         NICQ==
X-Forwarded-Encrypted: i=1; AL+hErG3P/+FNcZoA4qY7EWpD45+xJ3KDd37ZUdo4M9ji7R0/v963WznX/6vy5lfvI1Sr1YUFJ79fZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AQpBnehoisuV9LlaeXI09yIFzMFJ8uOoeVSgMPoD34tzkf66Y
	uU227LY2uJLeYOJ25pUl18y8YdJTFTLdm8Kr1FST7PkSg94d3AsgSHefgYXf4DS1X2taZblaVw6
	DAN3sF7iHxspO9ykHDpy78eYVZTzwOgXPSkDCuDhK1+fa+xZ8pzWpfuomJQ==
X-Gm-Gg: AZFdTZeSJTe0fhaog1/lJYc7C2Ec0FSEIeJGzANHI5ZUC+9wscXYSlQwTKA3eUlDuWe
	Gd6pfc52m3EDIe8X0KoXLL32exbN52cF+gHZ2gEpccJ3TUCmdmOO3rr9LNDUjKJu2oIlIaWy1PB
	tdxpanEtqfGg1/cMp3715H6AaXtk/q1Z9NKF1O0e6f4u908RKM1iA79WvHgskHPJqWy6cvGQ0ID
	M3KayWriwrR58z99/xufWDbGMTiHhlzF7qKGp/8l5D32FOcO26W/jenwj0PtXqcyyL649nqflTp
	f8kxHrhyJLITBtp1EqklOKyz1yP+vA7azlh1Jo1c23/uc6vaSUZdm/12Huk7Pebntqiq4bkHb0w
	GNs5oB6LZ0y0WSwebXJ9EwL900zHHO1XfPIXKHJEcygn2mF4H2LOkGi6ihHs4oVK7xhSXc6O1aF
	jPVuld0midP39rcebIUo/9aY86Ssc=
X-Received: by 2002:a17:906:7314:b0:c55:7292:d6e5 with SMTP id
 a640c23a62f3a-c55966f8529mr71723566b.46.1796776336596; Tue, 08 Dec 2026
 16:32:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-7-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-7-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:32:05 +0100
X-Gm-Features: Aa3M54r_lNN9yOaHw6MMD577MXQSYlN0k_iwYlF1diB4fdXG5jwcqzpaF6n3RCE
Message-ID: <CAOJNxRLwQk5W9FxovKaKkjUu-c_VVt4UikUfbzy1tGB60QKD=Q@mail.gmail.com>
Subject: Re: [PATCH 7/8] libceph: revoke a request's reply before unlinking it
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> For a sparse read the connection's
> worker looks the request up at each op of the reply
> (prep_next_sparse_read()); it doesn't find it, fails the connection with
> -EBADR, and the session is reset with every request on it sent again.

Reproduced.  With slow replies on ms_mode=legacy, base + patches 3, 4, 5
and 6 (only this one missing) logged 174 (1-byte writes) and 202
(64-byte writes) "socket error on read" faults with no errno per 2
minute run.  They aren't the injected resets, which log -ECONNRESET or
-EPIPE, and there were no garbage tags, so they aren't patch 4's either;
each one reset the session.  With the whole series: 0 and 0.

I also checked the lock order this adds (osdc->lock -> osd->lock ->
con->mutex): get_reply() already takes them in that order, and lockdep
stayed quiet in all the runs.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
