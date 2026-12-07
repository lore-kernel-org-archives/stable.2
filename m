Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653206;
	b=nkId4lg6EuHQ3LbKMPmDFkmr2G08yQ+SB3vPmgdVSltqEnriJF8hcgsmB+40G7T5W1WB
	 g1fcmeX9Yez8Cb/QX9NIFBMAdU4SnE4cXTBvIaHqlu69ne+vJPsYFn6+KmqYRd8ya64WX
	 vtt1dQuYaCdW2gb8XOLKWX9x6DDEJuNKvDkBA0EOkxlt4b9D63zYytitVVv4xWKxlmmGT
	 5iN4CI8AsWchOBZ/BkFOXWkEx4+q/LuSAuhL82BRxFLHj+nGUoMmXk/IV7U0BAkvf8h5U
	 B0GUyD2sIdQtl3k49hH/9yKrPFXxMka1VoPX4IwsxT3qkyXPVqR15XXmGDsbfGvKU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653206;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
	b=H2F70l/XEJOSj7sVUPEhQuIujHnd51osMX5rhi36vJkJdlRi4rtjWK5BWkzugt80EH3j
	 nQ5JqwlUPgdzfIGUPiFUW/jJ63TAaPTZXTOnmfg5/5mt+AUNmr54RzPhJDi48zWzDZR5X
	 AKu5OLuHTI2kAaq6LLRXh4D0FDXqUHGYBv9f/xGhLFhuU6B7y+Pz2JJZlnHJy7v7cHIz6
	 5Xgx8aU2W7MpSrxOTZfmEsABvTda4fa6wcCcQj4KQ4yvvvPzDdmImdpCIqADTb6OuaEo8
	 m8IV3J6hELrXRV07eC32iP9bdgA2o7TB89BzGVwA9xAmmqkaMgFQF0s1F2K9m4jJCPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G8nltOa4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FhSe71op;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83FA606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G8nltOa4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FhSe71op
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796653205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
	b=G8nltOa4lwKWYER0ZGnBNfDYqZVMpZZZcBltNb4maNgrMnXrRuFzpKBNzMEpICbz4OdEc1
	wxGt+C/1JfVrLxmQ2pNWd81cD1lf53+UxHXdK17PVXbWHx/YuvfPldRqIZAAsf8P715jjC
	9ouvGtcQPhXFpRVMhAo5BxQkwdPHB9o=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-248-kbmywsHGOvmsVWyco62zQg-1; Mon, 7 Dec 2026 14:20:02 +0000
X-MC-Unique: kbmywsHGOvmsVWyco62zQg-1
X-Mimecast-MFC-AGG-ID: kbmywsHGOvmsVWyco62zQg_1796653201
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c526cd25a69so180036666b.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 06:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796653201; x=1797258001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
        b=FhSe71opVIjQvf6VBbU3LNjlnJ5vN4Pe47va9G6tHjbFfJCw2E8FuFpB2LZaGbjLdX
         H2o21bPKj68FTyVJgsymF7ClxZ8oLWbe0bQDKyQuq3HVbzrfc87M8Oxfw4IRrAkOjwBF
         IfNRWvIpSLD8fJ6nEgx3f7L0VjlLdO7EyqmcDmd1loIBfpSP9HN1si3zFkETjAooKD6o
         JSBPfPQV9Qk2syD5Cm7M3q43Zzr/thyMEVVuNOdhbNTgj5b/KnCsLHziTIVEKFTqlAEM
         3ayeg4GO/gFGgtC0TuqsyS55zlKrSnl2oEFipaqakS9it2ShM8SOBAHjh7eDthHwpvWD
         1FQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653201; x=1797258001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
        b=WsoQYur+UZ2bMsqw87SvXMck7a7Vdkg1eX87ZIFgrEKcjow83BGGjGNW8IwFnfOt/9
         ubck76UGsr8CwswO0LqEFONSRuVuhD8aLOiTQwijAprBbaZphdsln9Fq+AGzFSpogRs9
         krutVCmXxSy6AIZztiySuP/gn7oxtoeExvJ1VAvsIQE9XCfbR9+vwasGnkPr6r95x/lf
         Z9EQO5msWN0qmQVW5iq+RDiemf6lZTgWiONfWKTDk64FuFS3asoJE7kZBXYLnMPoO5dM
         wgEvPRGdHV2byx2QBidBcKML+pLDVCipkNJM7VJJ6XMki2qEtrPndtEL9nKQP/VoUa0H
         37jQ==
X-Forwarded-Encrypted: i=1; AL+hErEqtInj0DjlHYbLgggqHl1UCy3+AlItO4zLBr5Ei4/qB88TFTfixTA3EQ12j/x5vyy0MCHbnZ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vHxG9E2lrk8e3EtUvGi7VeeSvNL7NeaQxzW3bWAadqw7P7ouC
	kKzu77YAyxvBvfZinQygBawOCOBAC9SFxUSMUgxhOtSdpgvUmjpumNWxPb30Y75tm2MWulDIiD6
	daXucP71+H/wGkluGZs8NhNxL1Y2eWw55jKuRQ5/fUBqFkLc/b7q6lYvyyw==
X-Gm-Gg: AZFdTZcrrLn6VxYpdjBsW4mKrvU7JauFO6zXWkcIvOQGHDVe7CJr6vSNyzGB3En/cWJ
	ikCBLj1ypKxBki6CuFYPIwl6nLBuO/5SjMKOTLtyvg8X8TxG8PMUTWKI/ILv5P3Jx1R7AztrdUR
	gsC6bRN9eYyPx6vzAmK8N9p6GwzoPfSQio4vdodGYKGH01VUENfzIgm0XeYu3WZEcAWOD9mYF0D
	EUdk8LHswhDwMO2Oe26ECcl+T4KcJRitxmKNvxVYDspurekJrPBv+JD88jN35bfqHbszYs1pym9
	sRAZYVaadTXYO8ylnH3hD1gHh3bR8G3aJ8Gkxlv22AnhgdHX5E2lHwzSwGqgJ4Rz60bgI4EgbYD
	NMYgs1LcyYzqqaNRAat8G4A6dVAr1Mz9aSHlu0Ec06DlAFup0ctn70GrRnX3HM3hwxrZB0CO/S4
	1dSawhxl7D/16/qNyHq0ndTR9rHYHx9oTypcXvvFj+YX5BoKUX4Ku8fKPuU1Jz501hZAzyej0OL
	o8vOswjNC/FVcM6EL9PmFtuD2azYv4qEtEZYWiTvYT++Vo1rAQD
X-Received: by 2002:a17:907:9454:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c5261ecbb98mr645889566b.1.1796653201604;
        Mon, 07 Dec 2026 06:20:01 -0800 (PST)
X-Received: by 2002:a17:907:9454:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c5261ecbb98mr645887866b.1.1796653201226;
        Mon, 07 Dec 2026 06:20:01 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2167sm3098801a12.11.2026.12.07.06.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:20:00 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	=?utf-8?q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] libceph: re-target OSD requests on PG merges
Date: Mon,  7 Dec 2026 14:19:57 +0000
Message-Id: <20261207141958.1560962-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com>
References: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com>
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

Hi Xiubo,

This can move an in-flight balanced read on a surviving merge target
from the primary to a replica. If the read uses a separate overlay
tier, a subsequent pending merge in that tier changes the PG interval
without changing pg_num. The replica can drop the older request, but
calc_target() checks the resend epoch only on the base pool, so it
doesn't resend for that tier-only transition. If the merge is
cancelled, the read can remain outstanding after the pool settles.

Please also account for the target tier's resend epoch while retaining
the base pool check, so reads are retried across pending-merge
transitions.

Thanks,
Alex
