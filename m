Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616103;
	b=eydY/mIl7ZPkdHz2b/3tqvE6mkl1ySXLdUPNBRBks2VM8OkhMAI2U3WX3v+iBII6uqR2
	 Hbp0XHbEQLy3I18CCVuSPGm/Tk5NoXHA3p1e4WONtqBpPHW55RgEyl8PkpnzXZ5qzSgcA
	 YFi/LYMbf7J+0FwR+cmjbXDHspJ+evZ9bJb2npiucbpcW7J9k54M1z9+dE4BwJZ3mbVAj
	 qbP7xAmIYmZbqQXNfbmMTPmkcDgCiK1Yw56ltRYnqAiUFauI0hLvG5ElCjHcU7awgb0cN
	 v0k83IdsfR3V7TvfBPt5WyMaYkF8mrKGJa8wtiY169MliQmlYsqCFaj7joRL5zc5muw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616103;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=sTRSFvAgrN6/5b4z6bpVFAWvqCAPV5zRz3EQkQLj7sA2uNp+hmT0mUM1FCVOoNUanBdh
	 ggWzEvQWYDLCyyYpMTh1Xq2evpgJR9IHDoKfzRaObxPmEXY48JdK7d/glGv26OveNc9rF
	 09tD405Jk0IQ8P818JyKpycdRiY6yCQ2vBAZNoYdDGnk1/8dwb7nOqihFbmKU8hap3mGL
	 uzlW7ZGAipebMGQKS0IvlNwe8wCNT8GAdFy8xRnx2EyFoQxPmpZLynJoTO2d/oVn/7op5
	 L5f/VRvgiYKfpuP8Ra4qUjlrRSq/+c62mFKsT2mRM9xMPzkCg+sK4XqBL3I1gtVxN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ArJ0UGi+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T17WJRFq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F266606A33E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F266606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ArJ0UGi+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T17WJRFq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=ArJ0UGi+9gS9Qn50ECv2XRGDxkDdlisb/1UHTmeL2DsHK+bv5WOhvD07WTVjKqJ6xaO2Vp
	OvllZACCRiR4BigeHUmbtPTXCR8Io9quNHs+eHlqHbu0z7Cbb0j3+qm4z0mmVPBUvnSOB4
	IY9/34/9XhrTfxw8mb+QoaRuMHPSdH8=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-10-mSlls5AUP9ud7igfncD1Yw-1; Fri, 18 Dec 2026 17:48:19 +0000
X-MC-Unique: mSlls5AUP9ud7igfncD1Yw-1
X-Mimecast-MFC-AGG-ID: mSlls5AUP9ud7igfncD1Yw_1797616098
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5678551fbcso31592766b.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616098; x=1798220898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=T17WJRFqeG1g7c7WhSmJvAtcfEEvbsXkCAFSZ7eQ5tLy9P36JCqh7Ji7I84pCgJOgZ
         mWB+QJ6TWYX2dHf4K0I9R5IiXRZoxosAWyQaFs7F9pZeU1/QpmCxIRpU8E32DJnrM/5E
         FRf6poznsjujicoKN9fF8Iac9QHHRJSBKv7GdSZCypQ+1xEwF79ny4mtvEGEH1M5ipCq
         Z/K+xH5HSgCEcG26c5SSlJHBZ0mRG4Lh+/11SJ1G8SRPSyhOPFdw71O2TXTCimCAFByF
         JrhDcCf9TvA35EF0KP+jyDsuuNgMKa20vi2whR5IcrWwyI6ICspkjQE2be4ZOsAdPKbr
         YGmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616098; x=1798220898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=f/UYJpqBorkg9H1EhUI3ZXCYLv5OKlA1N0v8xSWyn8OhhRSoGQSXsF2RcQkP6vsoBK
         JC0U00jQC9i8m7Vffa3+Jt894s9Y3o3JvCfHiPCcgx1zusXK7qLIVehWwAVqZjlCD7ui
         sSjpcf7yvWh5Oo/YNetanHbqBAcaSDV1ewTgAJl8hKVefzZXVJ1vCV7p12RjckbhBZPF
         bhu5iCQCHSUg7O/0KXp0XVPinmSK3kV3l77TAARMdFEBH77wQmiL6wjehhjnEJRIsoMJ
         EbKfPfb3+dk1GKNd8v0Vo4z/y5PJoAQk4X6F4BI1bFJAbiwi9+XhqPlUcZ4nQ5Kuat3k
         gwpQ==
X-Forwarded-Encrypted: i=1; AL+hErE5sZe5dypn8b8wkTlqsNtfjNxE7j1glNFgQQDHL5JtHe3+E5EUwRHxeSVDAzUJKEFUHVoRJSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUWKVYO6AZmV3aLq6UC8JJGqJSGKvammTBRHkcQfZe7muZDrun
	OVd6+YefgiEfOnw1RnQDz5LHWROB64nx3JzA6SXOhHopsksSLCMk27yqmSOkhekoGve6wY6qP+4
	flPGAhe2xD6GIcfref8VhILPgHGIuqVoHjE7qoKnMs9p1uO+o1h+N2H+BGQ==
X-Gm-Gg: AZFdTZdjCcoluearwoT6lolOjldxn1xA0WDoH31rCMbszJB6vjAdiIjBbpwLRAhx3+P
	/lcVkM+XWU0z/ZQ2i0pQlj0z5sAIkQFAKJvYpCzVOVPfp/6rlGBrRYOc7uqjTmoSAlL06kosYTz
	RUtCCFX7ouW/tfu0nRI1+9kkRJ2d5zNzoNCA+vomaynJbM/BQKygo14Mr82hI2vHpT88DA7jCW6
	xQ6q+cSWuBGcOXUSSigc2BbSpdh0e2+Q64mL78EXvsf74UgfX1FlDoU71hwYV2Ci3OEE5ntBKhw
	cel7XxMAs1bq7O48Or893XX7MvD4tscVFSYXQK5BUsBjfeRITsNhpvDsEHeo+g5TD29yuRUsZey
	qPjcwRqh/NKY+HMM7bcPD5iTNpBwCJwx9iV2XcNyDiBNJ45ZuatB/03C8iTcn4Gfs3IWx2IdOf8
	tcrkmvH6YwEwlpRBnLWKqqCxvHJOFcbCBifh+yZUCmJTsPPgl0fU+fMxWGq1NZJrveKjdgwUvUA
	fCFWbI73CPTmvsrJ2aUhxC6YqHvlTCUZvAWZtgc6UJROhCxv+fwzbGrJ6taPbE=
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr223185766b.42.1797616097908;
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr223184666b.42.1797616097516;
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm284804766b.15.2026.12.18.09.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: fix xattr leak on decode error in __build_xattrs()
Date: Fri, 18 Dec 2026 17:48:15 +0000
Message-Id: <20261218174815.4046039-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214132807.227939-1-zihengw03@163.com>
References: <20261214132807.227939-1-zihengw03@163.com>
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

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
