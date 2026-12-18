Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616790;
	b=Qu6N2SxcXIe6pgoejD2N//oAmAYCtMCkrFep4RzcTJoyyNawfJp0qtKsA4hkRJchbulh
	 GMDGj3uB9xLKeDn+Te4oMaY9afg8ertQnaw17OSI71reThPCiOYd6ZHpSvOk0s2MqMdFD
	 eUua7yNeCGDBtUMxwaRdy6PQP/YiRTKmXGcPhV16m/2bLynIIQhUPN9MjzJNwpI8usHaB
	 H5pPHt4ZrNDrvYk0Iy/HfvIiwsbQplXYLWQeA4gOCZUfMf7562w/rYVvSLhQW1vE0uVWx
	 CvyX45BZeoJ2zx4akLSrC7vgNkliw/RPPnwFkBhWe5QVhxzhN4QZLel2THNfMH7L5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616790;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
	b=Etg8zfVB50jM3hjOQilyA15EIncQlsioEVgHbqoQlv/8cOsfxxuh7iEhn+ByrnXgw7Qb
	 EpBHJzW07+lEkvBR5kh0cm2G/c6pD6Zr9h/EY6VM6+PBlPko/iXVYttzZ1pXonKwHf4ru
	 IqcnFc8gvaeZS+Gsnk2KIQsdNuDxOdKFDHF/jKYg2G3Td6nP6jlhKpXCn1rGy6IsZX2Hi
	 H+1NXe7FtqIC0HxY+slQP8oilu7z4rGC80jYkOu6OEgfYcHvym/JMGMrl3GN3bcRZrJUD
	 vFktO1ZcqCrpOlOr5jvQnKZ8aLtm+KbV/4e01IKwOnjz5LPPxAw136bxs4sA4DSFTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AUF7W3x8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZInWkkxq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F1B606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F1B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AUF7W3x8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZInWkkxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616789;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
	b=AUF7W3x8YWm6BXty1h2CLQXzrMlrX69UvdXJriMOBxhSlOgYNrtpZ0n7NHJo0EBdlXrKgn
	lhQq/JKACXgnAurHKRZb0BoXyOdBO8iLuVFJd53ooyINZMA1TVcnfi2/ik2Srki7v0u/6k
	gyajPu+QOV5p/iEaRnfIVL5qDyRV2xQ=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-295-QeBhank2Npa675SEk4GDeA-1; Fri, 18 Dec 2026 17:59:47 +0000
X-MC-Unique: QeBhank2Npa675SEk4GDeA-1
X-Mimecast-MFC-AGG-ID: QeBhank2Npa675SEk4GDeA_1797616786
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b5654ad27fso1922562a12.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616786; x=1798221586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
        b=ZInWkkxq2I+6iwv0B/LRU3z2mQRRGmYWb3U+UbMVsD3o9/DBClcjwyvmd0WBhVE7cx
         r+0HVON17MyZzT29gzSJ4JLQNPG6H+LAzH3UToGXqRm1ML+ZeDIzEqUdJPlm7YajAE/K
         ugWJ3vfDzSBfSPXjXs2yrfT1rbE1Lz1W42OEB22wkX+iM8LNBPXbI6EpVGbrN7MVWAxo
         6pEBh5LovvQCHmeaa7uQxJJrP0/MgsM4AfGsu+kE2w+UkzE9D31jYPXKkXJFqFIrbv91
         /QtJSdr71ph9rsSnIdvGyBwLu0eOODrU4a9j3ua5oGo3UsPQjEtKB4nONipUPr4zwpSB
         IDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616786; x=1798221586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
        b=vYX8gwFas2/DnDqKgKa+PDcBMT8CQTmiXmEzJI0IdmRU0yXRPkx/7ZsB8JO7N3rCEX
         X4koD6Tp92WxtUZdxKIiuOypd8tBgbVyN/z14Oa0oiLTiodh6OntN8mOba8uMozYdanP
         V6+odIZF4bPdKgQI9SORPnCrDFqE978VPEprM2cOzpqqKrv7+zcTCHHLJd4AOyuL8Wmb
         IUQfDbHuZL+gXVygM9OFtd1dUTs4ovjPHYj3ILdW02Szi3F7TD3cJLv+zLNddV60lttx
         aIXj5Kbq6nBzdCSGX4eZY4KBPSf8WS9k+AAUhRubFBOoBofYxK9oeHyFtooIHh6fU7IG
         d7jQ==
X-Forwarded-Encrypted: i=1; AL+hErH20+m3olyK91YSUxbOvYavgzy1NYl+P//1XjMWoB79QJVAbezjHvdtJLb4E54HpfWCG5LwOU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsluCkourWI+cEhcBsYDRYLZ8+Er1oJIH+yUmy2rbXUTNDgLgD
	m4nKvUfc1ZjdJvhb5ZoGPSG39DZVnzQ69DoXOnUQ5j2cMPZUOSc3mCcmvGdej8K0y0u8RON4QbZ
	6w5Th4XziTBCnvU3K8eR4S1tR51xEykTmv1rNlY9EraG4LkSyaSF5jjCh5g==
X-Gm-Gg: AZFdTZdr1tAGqwTdsh/uNLZTFPAoMw03Nc0kWnnoFO457PFX0zDteCaBioBxniehjZt
	n6wW851hBkD+VYHIZdXYhOQcBQ5h7UpTaMimypAEck/QpOK93lNPk9msxbuPwIvGGSYS0YMVsIy
	gSbRIGV9N3UDfbDjWOReTozdQjncwi4Uh/0lS+9/WE6CWRJEgCc3V/tEP0qluyYiISvWFYNYcmF
	IrKY5lFOH0DGIMsXjtc9Z6PNCcO+Zp1xebsAEgPCZYXUPKlm3IDVi6c/ODTblcUItRMEkhIcTzG
	JnDe1kjDVsw5f8hc1Bg5QR+KTepNCiZkAZvSMMDRg8gs9fMtBHCHiHZD3vEZ3FqvSIUTXcRVBno
	uT7MgfnDOQ5GDNea/pfr5tap8VYrOYGM1o16CMu2/rKHaYphPqkmbqbuZmUfaC+43qUpzDXpMVw
	nApWgd9TgoFsh2PJa2WnEl9wFYMuLnVlfuXAMl6PJxziEKUh36sJuNjgrbAOEBqJPiJOFj87nrb
	O1YVZX+q8Nsk6Eb50KuQMeOlsh3Catn+pjBoi3/1UKLhbEpOq3c22Apuzd9Jyc=
X-Received: by 2002:a05:6402:c70a:10b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6cb349b7aebmr2846942a12.9.1797616785980;
        Fri, 18 Dec 2026 09:59:45 -0800 (PST)
X-Received: by 2002:a05:6402:c70a:10b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6cb349b7aebmr2846931a12.9.1797616785649;
        Fri, 18 Dec 2026 09:59:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3426805a12.1.2026.12.18.09.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:59:44 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ceph: remove a closed session's caps before unregistering it
Date: Fri, 18 Dec 2026 17:59:42 +0000
Message-Id: <20261218175942.4048160-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
References: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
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

Thanks, Xiubo. For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
