Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870540;
	b=aIxuaM08z33XsPUjrFPVP/sMp0ITq0srH/X1pinoJ6FtRc1qNoii5zGfutJpDKILLMPp
	 nkCk49g3Pe31VNfS3qYurGkkg494wBd6ZRNfreSxPSy20HP+vMtPOo+oHE5Ito+/XnknQ
	 XCvD1PNilnpNFkYZrrEMiCAq09ulM8E+34CCaG4T5Ez6GzcU84koqab7+mYkKiawolcyd
	 l8+P3H24FE9jT8elrizef6jmCgvZyoZKnTkTW+DSaXvYaCutbxPt2dMZPoGLJjxPZmpQZ
	 FFpNuRfeaaeenhnwh7aDZgaKNGE5hdsx8irwAXiT6/Xnu2DH//u+UY7xDhPx8Rg/QeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oa7K89jo5dlw6oWoYKpCkufoAkzQpVZBmqeYb7qw9lQ=;
	b=n9PgXNntqPT8VrAcRWMnG55ZVDYQpqXOVpfkSYxTW9GIygcZLWus8y+GVEiqf19+/JTt
	 cQBLgrl/y/+33KBPAQB7O6NXOH38FxJnE/i8UMWCUV9Gm9MyeHtr1nmyDOO6xLW69OzGA
	 9yj9CZIqiytyzr/uD5r+d2V0HiFT1I6BcTSBHSB6sSyg4lfi1cV+TZOEW/5LYH3teH40n
	 /CKBfc5iRMygtXb0oOtXOzwUk953h0ikMmnOfh9x3P6UGmIo3U1+4RJ+AryyIjYrRba4q
	 jb/2FOEhLvkzLEVVaPE6UgpRSW1y+8YLS2P8r6S8LI0yR2LwYS1EVLHX9h5vxhnHaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvSDTMVY;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543CE606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvSDTMVY
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55fc7e8596fso53976341cf.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870539; x=1798475339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oa7K89jo5dlw6oWoYKpCkufoAkzQpVZBmqeYb7qw9lQ=;
        b=cvSDTMVYIPjoa/Di1uV9wZDfW0X9gcbahuJbY9s1qyLAgI+gfHFEcphT8uUYo/7Y60
         8reNfDXfRlv3AcGFyaeGBZ7kizhm0nZeh+quDDBA7YoJ0aogdYN3jnFWC4MbpuqWKYUW
         JzxFfIyhyxIeOs8Pne1TYFmawT3qY72tnaY7yRah5rRDD6IAX0p5cNuC3tH4eT/xlP+3
         N2aRHNjni3f9LofoCcAIHy7AZEJ9u7Ya0U9vXQvOfVjXe2aRqy+SGqhRKuoOY2PsrGIl
         DFMFpiVsrbBOPEUAdYfZymBLpta7c1WDM2aU2YGfWGZnD4YKfhOyKyA+c2xz84Rx1fyC
         T++Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870539; x=1798475339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oa7K89jo5dlw6oWoYKpCkufoAkzQpVZBmqeYb7qw9lQ=;
        b=ZTD2koZenlK6qHNa1X7OOKZ+SPHBIOS69rBRfGpa1QlthkSRrk29E1GRUiECQulpZi
         cEue7Ue9dskbq0shLrcMNLqzJ4gL97CUrpADzdQ5zI/v1hysNUBn4jbk2U+NVMHMEN4k
         DeA6cyaQDxszaXIYdg4jENX/SlcW2hfRwWjuKUvWr9pYwHyDXODflDi/XUJ8KU1CAhjA
         /PlNst5BWFcJhNJrdKfg9jQfU8XZPypsGVra6/nfRnf1LTdEy1QCwntK5MRlSrVzhRaB
         /gFWW6pyZrE3klBzLkMIAgKWFhaiu/p8549L0IzI5N5IUuj4jyS7cCTB1GuxrkBQfZAB
         5cyw==
X-Forwarded-Encrypted: i=1; AL+hErEUp2hbJhxCDZaEl9kSlDA6ECSdKzT4YyqYjpD/lcOVgK52NZMbZVbxcfJxaFihatms7TeH1so=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmTrEfOXj7NJhEq5QhNi9hwjotrFCuegzQhKOxVdysv6rmtp7j
	UoE2+fVbnAuIa95Qlmp+9yZNSTcemBhZwyRaB+kmDwS/DkvdbE0AIDSp
X-Gm-Gg: AZFdTZe6kjRmkYk9dvPm9hsSfJ0JOaH5GTcfqHG/HbnmI0EsQfzUxysThjBt2J1YjJV
	YfBjaxaXskvf6/19ch/khpcMv++6/oOD2Rpma/wG6YA11CMjtd8BN0s46w7Fn+/yyMzWFFqF+pu
	yH3MnJDr9AUfdyn1eEqj+P0T7lAyr5sIThPodKoKGOzcCCsrPGvn9OeP66uBqZE2YDs1ouBWvZ0
	GxeQdB1d2tc8q6CYJX+1tv8H30ZwFVIxkzWcixFTjmR1tib03PghtCeXvEakCB9grU5UWP+ieNB
	8ocJwklmJoQBLaJwK4tTTmOee0KVkKfK/P4n8R+sz8pTuyVWe5SgLx/NULnmK1kVo21ljfUY8S8
	nFiPfSYf4qCxnyFW+p0xmvYRqW9CBLDeDqsNqGhmTw9ZRmZSjXUwFZveLF/MwIijvA6waPkK9J1
	rcIIPyZu4TPOzbTTOdK5fhwil5FxXCvU9jZ0jB1BDLMA4Z4uERrTDKtXR60B1Bt2nvKvd3GS7GN
	eHQP8R7Di3JeQTukWHZIqGfGqqKmoNQ2gB3Jj0bmzK3mQ94t3SOvemFxUIWMnfmLuLYhU90IKvb
	3C3xAAAZnA3uiLUZKOmKi/6Sy7OgLCsMAK/DbkGEUSFwJQK5Epag+fVzdPBJOKIprXprnGrVC5A
	UR8kP9V4r2FYv7xfY7MQRNZqc3LXslQ==
X-Received: by 2002:a05:622a:5c15:b0:537:af99:b562 with SMTP id d75a77b69052e-5606c4987damr113258131cf.47.1797870539184;
        Mon, 21 Dec 2026 08:28:59 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560813f7c3csm25805931cf.28.2026.12.21.08.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:28:58 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] misc: ibmvmc: serialize VMC_IOCTL_SETHMCID
Date: Mon, 21 Dec 2026 16:28:51 +0000
Message-ID: <20261221162853.16310-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026122100-elliptic-mandarin-fa67@gregkh>
References: <2026122100-elliptic-mandarin-fa67@gregkh>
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

Very sorry about that. Please do not apply this patch.

I have also followed up on all my other recent submissions
asking maintainers not to apply them.

Thanks,
Yifei
