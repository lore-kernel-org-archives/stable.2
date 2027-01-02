Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883665;
	b=XgsAK9BETmImpeiseHrSjq7K5yr5C3x/o+UKWzvRzAAJ93PqjeraGWI7Y97MK5PpOqPG
	 JNBRRXhQs8hA2i//RGfixW1JtPRW7Lyd/fseIYMdVvFVmiNRt/8rECah21uvRekKMksFx
	 LWVPb5CUFdfxPeYNa37EBIA7wPa0usu6cK5nEaXTJXs39qsIAMKOTzzK1jS8fYhcYKDvJ
	 9KJEiz6qy6DPGvNl9KGHWIOpRZbZlWgjKp/KGgwZXGBO6Mqfph1v4oXUhte2C5nOIDzrR
	 QvYJGcLPLql0DUkgPi+iiL404Sxv+gx6KI2E8VB95eOJU7E/X2ZsxQhNqBEUJWYcnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
	b=p52YXWJ5qBfn8EXe74rWBukHFrUAsC4yyVs41t+pxILtby0d+5jtZHoVmulZ3QsQ1TLg
	 ci9vXjb7LVG3zPlLr/eKkcTTdWdvIEC3/e4JsS/WkV/M1JJx4fAJ1H3ETbfv+RDEwF4bE
	 y0dUY6zN5mX33BZgED8+10rqoesyJeQtJHJZDZ869Hv5QMkBG7+VU2kWdZnRt3IlYjqMq
	 VtebL0KpMfZh5B+FU9/5Z7lJ1JRQE+h+AB86ucwN81nwMLWZfjNyAQLZoHO2WkYCNRgNv
	 1OAvjmQikwaeRtssHizNtb8tBER/IfKkoelribintUecvkRRgeESF6KQCioifiPA/FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C6C606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 09:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C6C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so66187785e9.2
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 01:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883663; x=1799488463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=MuNaFk4GyZXq3xMIYUcyKrkSv3WjJx84FVxjPXy4C3jqNl1KEdIWSJAYP76k8Pof4+
         bAqSpfV6+EVhdPn8dxE+6pIymh0C7rCirvAkY7z+5qihai52UnLwiOipgwLyAdPxMo1X
         dwaBtfVW7hTncKVOOdsaRdANxs/q43c4csYUljVRVx7/0KGjHK3VShf8nMAO4Aa/WzzF
         B+SFC9vS/EANZKWFWEH+XsauNsFLgCjjZCzL7zL1wAhQFvXkJmGuPCQKapy79LtY8Cem
         alkkEw2Pr+cDTA3dOMxz+y0YNPUVk22xxTSzOmKlduHxy/G/cF2RyADFaWKZRxl/7q5O
         T+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883663; x=1799488463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=Tf3FT2d+3pmnTyXRvQi+UWoclE5j7C+L4Edb5z0Y/uaCfIiz0Ji5WnDfOw2e5SsrRN
         XC4LgecA5wO7NDXem+VJeCCNM4LgI+mOAEppZygwnI/7M3zKY9GPX9Ld+91ZXAOejBla
         PhY+A/TN1w1m0173EsGrlU/XcINkhT4UbLNQGAwCalcBxnyPiiM5SU3pqMggrqq7oIuQ
         MbQ1sc+kzZHGR3AW9At+cfxx3cIMdLkB/TKZeCqCjyugXvfgnR3SxeF5L0TFlSN6P/Jo
         QHRIfdJc7cVkVzoPwcQ9DMY4MvIkb6dAZPyU+j0YVKFwAv15jnNfBUoiN555d/nzdnnQ
         kwdA==
X-Forwarded-Encrypted: i=1; AL+hErEjTkPKcHWcimMUo8SiuF5sYMg8El17FrKRN78/QXSBQqErI+QCOPB8fmxGbZj9mjUFUuJSddc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEix3nT5O7cNam5fmOyvsyi0s6Rek60Yn+mKrTTZYj3YHeeU/iB
	Y2GnJ1dLQ6SSrincqjeyZWlHbTwsbwuttVuWyFLs5yxTa5+hp0ViJ5kN
X-Gm-Gg: AZFdTZdbit/8Fm9fpDijLzId8mqP897cDmI6yLvXcnyVMF0OSAUGaXlaTNSXHEyX+Ln
	6TmxmYF6PLIyiGM3FclUhHat8jUDxwEsISjYCf+Q1MjjQ9N4e0LNWzjvYOUVtiG9R/kn3oeYTqI
	bSggoepBmEdE48EmbBHvdEGeZb+9t6BFtwoPqj8G+WtD6jTemADBx9I5L74WvCsDLCL46bHEgbd
	rO1AvHxIQg/cYZYI1p72U6yLNtNhU9SkE5tjwE1CAtGIJzSF7IQcUUWFYPvsb3RYRUmn98aKo9y
	dYIwy9ZhkJbt/aaL7xvXuOB84dCCcachXyqC+rHBpAsAlj5fJJbujKp9jANO3bkT727fBveyrqI
	kbjDRULKs+OHcMb2kx3rxqUAyrZJYSPHyPTSTjyMJjg+0MyckGzHMN3kwIbZmkTUVplM7Bh8Rtf
	J7C/balS8NEdFS+tfMZpRBVzir6ymoS63sIsvMSmthfIlf7uCrwA+ydewRPRlLln0dxwKrA4gK6
	f5mwesVvhcuF3iVUHr3UbgCVa8+2D0qNi6eohr7lOAYqLAP1LPjV52pWLnNfEj6MAlQKFiH5YSC
	qq1OIVdvdSgkst07JWsaVw7uqGkSgfLKhqxdJKGAj1ap5y1HXkjCgaRKDagEQhYeDTLl124UuDk
	1PWOUpA==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr544626505e9.16.1798883663216;
        Sat, 02 Jan 2027 01:54:23 -0800 (PST)
Received: from SheldonCooper ([185.4.35.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm695225285e9.0.2027.01.02.01.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:54:22 -0800 (PST)
From: Victor Carreras <vicajilau@gmail.com>
To: rafael@kernel.org
Cc: hdegoede@redhat.com,
	bhelgaas@google.com,
	lukas@wunner.de,
	mika.westerberg@linux.intel.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ACPI: x86: Disable wakeup on MSI MS-1592 and MS-1594 dGPU root port
Date: Sat,  2 Jan 2027 10:52:40 +0100
Message-ID: <20270102095240.11334-1-vicajilau@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261111063221.14478-1-vicajilau@gmail.com>
References: <20261024054711.21587-1-vicajilau@gmail.com> <20261111063221.14478-1-vicajilau@gmail.com>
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

Hi Rafael,

Gentle ping on v3. It addresses the Sashiko feedback on v2 by clearing
adev->wakeup.flags.valid from an early PCI fixup.

I retested it today on my MS-1594 without the SSDT workaround: with the
root port and the dGPU in D3cold, the touchpad keeps working.

It still applies cleanly on v7.4. Is there anything else you would like
me to change?

Thanks,
Victor
