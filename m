Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906900;
	b=mwga0N/1Z9/l31+WdeX2O/NbqD+nZVfSE5GUfZ3Uk/LPArFs+WXtYOTZ+S+wtZwIAuaQ
	 Q73PPTxPe+Et5UfoUPTSpg8Ks6eeH5LXvcuTz/UbOYeTMQSRvpLApMXok6xqI042y2rT7
	 3qTCtLr8Zk9Jo0tbK1RFaRThOCWB9R9nek/pA2Ok09btw73obMI6ZpqY70K9Vh7Ro6pNo
	 bWDoLE//ah4feY99HjZPtcwqa7bOiJWD1DiB/3nbW+uO2qpk+RzU1sTlTQN8zWoZOKEcX
	 B5RVzD1RZi6ZDwU5S0SaK+6oAgATjMsFoKKkHdlhjkJV5dHIAVd6o8DJc4PfteUD7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906900;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=sR8JnsJJtlnCAn7Xl8REzOsKYcWX30G6YsP2KRSSeMXhmJ8qquuwMjfvA/sxerbuJ+gR
	 91YTaOIT0BzaXQ720z3imB7xKSUJbeVTOR4C9X3bHMUyLVjfZgNCsrUqm7tKivYW68ptw
	 YbfhULGiElBHkJ/QV/b+ZrLp5xZz2S2qi2uuwEYyGiMpnXL1q+hpDjdeH+1JeAfSTbiHt
	 +v75A5LAznskdnev01yNg1zYNjkEzTrtxsY7I6ddWCyIvvdARGduTj/N/s/RPwcIpoTzB
	 +miqBTXDRL03tHcz8z91YUt3kURRTbsaZjr/Qm7Aw7POW9IHt9p8fULcNzYP9kA1pFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z0hZbaVb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JmFNQ5N5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB6B606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z0hZbaVb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JmFNQ5N5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796906900;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=Z0hZbaVbAGi39E+9y5y+qatuO43L6et1eMfk9cdwpkY45CB1RndzEC/M3icHXqWwxDHPKE
	YImqtvc+D1lgNH5eygb5wTxG/TCwsQCLk/Lp/y5MWyozyGXEU+H47pV+iQPTioz3BVjX9r
	vuVc7a5bgCpYxApSOYce51os7gEGNA0=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-391-M-9zTIP6O_yHHUeJw3eEAw-1; Thu, 10 Dec 2026 12:48:17 +0000
X-MC-Unique: M-9zTIP6O_yHHUeJw3eEAw-1
X-Mimecast-MFC-AGG-ID: M-9zTIP6O_yHHUeJw3eEAw_1796906897
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so173212585a.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796906897; x=1797511697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=JmFNQ5N5582q/0QE34bKdRmalsBshkN11Q93CyltIVQ/HWvsmJnku8o+XuadueNHE+
         lEk5e1ohdB+/AHnI7ltajkIRtd3S1vyEZN/pxCyqhi4+9ZNoFCS4BUQD1XAIE5C5vJZC
         o8gjsG5Xc5owQ4ac24kXj0Z+ADVb0uHg6seId2osGm7YAzTWfIUgh7ZDEJzhOqpM6Bzx
         GaOsrQtYh8paRxb+Z+1llsWViiQlS6B9FPpdSGU3JqIVyRYJqxzvwpZpUWa+DS80sE+K
         6PcRzbedr2KIt/7oPDx9yINJlTv4BEECNscS5069vzW7lOMnn6KzH/2Te6eQ7V6Yq4J8
         vaYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906897; x=1797511697;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=fpX5ZxvfaZdaIfewoeS/sIupbow5jeDwOKryxatPuCmcMLlBVGy/V6VaZkboOx7dB8
         yqtuv6IDynUvflgqX60fuJCQNpGjkrobn6R7n9IxjdRpUHMinZojOTFTZNczuv80pyNi
         FjbSFgW56lmpCUVjQCTQh6mAlvAW1EwnQwPD+D3F2WoncTO8j5vvp9m+DniS1sE8cm7g
         4QgNbJ+vt66PVPjnu0Z6EYMQnP8UzZFAeRjEd5lEyfCDzMqbhS67qtsYILfSETcWmyxG
         XRX0u8Ujl6genhLlmUz6l4CbE21cahM4bYcajcWjYj9T4oWF2WgJaaaE/mpkwgl0/Rm8
         djAw==
X-Forwarded-Encrypted: i=1; AL+hErEuSeQBNPsgEec7CQS+kc1TSNA+wTd8SThM0JUpjA5aXsm7NHk3zyX5nFKwxW9hbfCl/QNudXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pUhn+ETgPLyEGh0a/vWo1/rgaxoIoVNzpnRGv+oYrlnLJ5xgs
	9we8OE8WoIHpn7rh3R5D/wnya8agxyv+pOasdFAgFTMsTfMrtia6Lgm/ZV44Z1P6NykrYK3SQ7I
	VEoeUeyncCFMVCXf+FJhy75UtsJCdz8Uc+1RerrezoqW1Pus6yPVh0L4DLw==
X-Gm-Gg: AZFdTZdLt6Si1p6u+OpFqNg64oOygQSxrkRzhBIrWqICvK/pl/jmollYXIBAWKKlgze
	rbdr4Uzi49NXnYqvFYaJIqYax8b6rR7Gsg3ckU/7DrpOf9XZPHdqQEKhpPXUtBSMV6h+S/yRYgZ
	KyHM54KGo9lfyPMGSNCFBdCbUmUMLjSiM/iqYxXqm2Xh2xUrLIwXHs/fKvFYQy8TonE/pfervZW
	0q0QXXTiU48sSrdvs4hyA4TzTheM/RGOlIIlSiRBn4srt8j8nwwAEAdTR92YpVwOCMUi4qgwLJX
	NaxN3YrNYzqkDb6Q/V2rsHB3hi7Gzm1CBKXdRUPuA/CPmp2AjxoYhMYynfqO/VMrWlnTM/qIa5m
	X4NSnAY3awq3H87I6kzMzh3o4KEBjcvQ+1imVnmflJMM/mqydDyVT/+rqj1wTJj8wZ3ukh71eeH
	g5s6rFUJSjbfAlt/l3DFBNXAS+TJu9pCBNSVVr1NPcWU/0erGbnHQpWw2RyeMXADeto2Sei3ONk
	u/+PeeCtkoMJgSDI8MDEAlyTuCLbCpMReKpyBivgCuIGNYrSQj0
X-Received: by 2002:a05:620a:17aa:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94ad2e00f6cmr372102085a.24.1796906896756;
        Thu, 10 Dec 2026 04:48:16 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94ad2e00f6cmr372099285a.24.1796906896279;
        Thu, 10 Dec 2026 04:48:16 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebecesm430320185a.13.2026.12.10.04.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:48:15 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: validate xattr blob presence in cap messages
Date: Thu, 10 Dec 2026 12:48:13 +0000
Message-Id: <20261210124813.3095801-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210044940.20-1-shxzhaosr@163.com>
References: <20261210044940.20-1-shxzhaosr@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acked-by: Alex Markuze <amarkuze@redhat.com>
