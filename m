Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870176;
	b=ZCHqx59LIEq6rYBD8faR0kp6/qEoMJB3BFBcVZfwmmy/NbbbTDkU+9LB1ms3gfa0X01B
	 23yywZ7V6/5tssPJSYoB9zD8WXu3xNyF4uZQq1GIZ/Eid7BCdHr6FVHZzKnxYmDvBgNdm
	 +myjcZy8DU5VD8EYF0/APvVdY5EHa1i6HsyWKI163FoHqMRqW8UjcGKRsrTVYjAms+NAY
	 hLLGWpFTVqIREzdBZsa3Kjk91gaN3JagYT07UbKd8iJ/MRfrg4wmggXrnRXTow/0uGqUB
	 DmEg8UQ8MD5PFxLBmq8CMMjNZG4olwT1VOMET4FrhP5X3Adq2fGLTUPYDnUKK1FZhTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=vCzsRFgigLnArai/kn9rBB/XnYbYrykkbngJen3J09e5rls+OKx1r2afATMUflGIRcqa
	 +5mZZplZ8RW8prvWQCR1DNV25yGI+FDR4aCa62ZPm+5fDjy2WjL04bbJvGu5CtCfEz2kK
	 rGBg0HKLs50klVoRTEwJm2Mk0WojTWjBeStH5yAdjeB9vPe7CB1xKWRnXi/xZxtQ2bPtr
	 B1ntWMYSDzvTb14R4KjO5Go9E6roTa5wNtRMXYP1zHCoOg2f1xT4boc1skdbxhLnPkDcE
	 v6P8DbF5uWWaKDiVcRAeP1A4tl3gWWNmaLnsNYu3+2/6MsixrQ3zITig1v3FfkwVKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ou/IBcUf";
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDC3606A339
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDC3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou/IBcUf
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56078cd1033so16275191cf.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870175; x=1798474975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=Ou/IBcUfd5etsd2p+XSWf48/ltrx5ocXxujYL5vlUQXXRH5t+nYDjVFts42E9zGL6x
         OyC8fuYYnAcRTqey+r9eN6nHqohwO/STfskPDAzISNv4+caAJOM97ahud8sj2lUXupSs
         m8ilp7YRi6XQLhwOShSLDiHxy05/4hoZmbFNI095EOuoIU/XmxZb+6LqZNFuw4+H0nZN
         wdWt0de1q7fo/gS48GYChV650tTASzOM0al6IT8MWVNGo6lMXODA/hEsXjJQ8gpWyqlD
         spDYRYPlTA/R5KTBcmowvNqDmGlMcNxtzQOlX7mYYjMiT8yDrnmrxYqNoJYptUkkJoeW
         6zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870175; x=1798474975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=nAik5D9U06nSyeMzXdUfoKKMK0sxkAnJ+SS8EOBdD5CLX2fdeLDhcnz0upp3HGyhQI
         XAuwNNCNez38UIQNDjaFAVKKgO3MJOdg9usW7pmGLSHjFsUbs/hdd5xel5fnq+TBUl9w
         wG4tIkuyU+lpM5k/j4qV3RwVMHOIYsi7wKpOrup8uwY3HcXSwg26ekT/gsYtGMp3RBg6
         dG8TY2MglV47PFRNIb0lalOUb73TSjV5GOdU1NCTiJgX+dIvi8QI0GyKZTo/MTnYJUyC
         yr6+UFwA7sBH5g8ovqLHoF0YZ4YX/AcK8YB0ksvgNxRge0LZgg/002l7z8/t45Q70ubY
         iktg==
X-Forwarded-Encrypted: i=1; AL+hErGbzzVR57ZKEG6Frm2ul5ft9Yi8FU5M2voaWGlxwGrb93h0xSprzhc4noZ54pPrFsBcaHzGTHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Ah1bZY7KfPmTo6sv7SnNWRukhrT2TCxDqEEdTBKE7ck7ytsG
	7QTUZ8LomBBt731ql1JKNsjm/RDMf3S67MeuJovQoyu8RuTnXhHJrQTN
X-Gm-Gg: AZFdTZe6Jb0Twj5eX3rUEAaoO/T4oSn2IwLfQmGhlS/L1JxmZXZsm83IAcgNkY7Qcdi
	3DG3Yk4DCOp7prE1eApYK4GKtpuHmKBW7g/mqHPPLalwxjZM25K9Ms1Wal8i0LpHk+VUikDUct0
	g3M6IHZJgEw9j2wDE9hO64htbQhrDScmqBKFVkhKFmOPtwuqZnJOxu8xe1Rs4yoUCS/AatgLaIr
	jTevQ4ffjJk6ugClh1h9q01AHBemlIeZRFo34NdmfFB9oVK6c85jRnCV/Q8SucU91/RnvJxuBlC
	VjufkAGBY0Rejdi9oaMn2N0f0EfeXlLvOl0pBETzp635jqAgfs6XIkO4bM0Bnq7uUJBuqvA6prq
	VnTshKkXqhPnQWIT34A3EeYIIAhLipeMx2ERmXkwGdcRJoX0ZRKdzOuGh4IZt2ceLTEjn6Fo01C
	4EefOTQhqbZckJha86/P+EtgCuaxxVtOl5KCWBLgOljaUWSNw+birYZmZ4ON+FRG4+/22HVM/+t
	quTAOOoc8MFH3/oyFUqKg13HqYLTw+3jokD4PEQARj578qOaAmQG7X0k0wzB1C6yD4jTOLLushN
	3iU0UGgg2Pej3Ik8ZsmFwtBtLTlQjgWVGveuEy77lXm2aeMTzPYG9EYqAQeQgrEEH0eqxjPVs88
	VqhHFk6unrlUWlkb6vcPrfi+plvi2wQ==
X-Received: by 2002:a05:622a:7a13:b0:560:247e:af62 with SMTP id d75a77b69052e-5606c4ad2f4mr105268011cf.74.1797870175350;
        Mon, 21 Dec 2026 08:22:55 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm68192801cf.27.2026.12.21.08.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:22:55 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: tegra-vde: Fix m2m device use-after-free on unbind
Date: Mon, 21 Dec 2026 16:22:50 +0000
Message-ID: <20261221162252.10242-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012253.23359-1-gyf161023@gmail.com>
References: <20261221012253.23359-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
