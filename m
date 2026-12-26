Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245857;
	b=5MwAncZniP5SUTf3H+tx/lp7qmeWaZAPcNfMQsIE4YWTuBSJoIiNhEFkl4wmuSMUXgGh
	 /jjDXtHVWQaAeDFGuKZDT9FM2uu+lb/YrLmF36O+yEAtLn63GYGrwur7csGKgoL+1Gwlg
	 SrV0ZMED+XQ95mayqkh06qna/XBtBGAaKAFLx6m+Hg66mSC5dUPEZ2OYqVDFHX2Sek0tC
	 XO/2SwKzXGVGj0fRZ3WXuVWAEv3951AUQ+XeA7DECuva2kgqVX4hY1e/zDDv3tB6HKQr7
	 rwSO8LCky8Fihpd58vBkfmnJurVu1irxIcJauZzoxQyF1kjIgAVvJtX0LO7j1RWnRwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n39E9kfJjTAafYrDVPjub0glSsCpDlK0aQghjUpqsZo=;
	b=lwCT9VwyfdXAn1eVzlBWE3RzD0c4+pmquasUz9Nqs5aTx90aU8RiyOvyu/x+gcQ7l4ik
	 CbuRlmkV0l/HBDtGRtZ2bIpb3X+HWvPAo0qMr6hvV/saoIvbhkp01YnYvSz1VXiDAf6X9
	 HF8tqGy0KISxS/7vZlJyphBhaS8Ahe5RvuSzQnVCenNst+9AC6Or4OE4uZ49EgTnXt7e+
	 iAx9Dn1cYTO+FiVbAZjHFXyPmvVE67msCyZsA6rgri+/WmdOemwQiD3TQAdxFz6+AtRBe
	 X2Zd2S7UyybM7sDSuctwn8TbVuW4HI7iwe4Ao4zq9IfJshBVNNGUR4p1b9hDj8qd1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lve0c3LY;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277C5606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lve0c3LY
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7321597eec.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245856; x=1798850656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n39E9kfJjTAafYrDVPjub0glSsCpDlK0aQghjUpqsZo=;
        b=Lve0c3LYS9cpfvd7CxDAHc3ptSpAMez0gCtGzxumI2QeVX1883UrhnKqF1cqC4ztRJ
         odL4WnGiN+0LtQor+9XAaNfdBE4ev/Tlu8Y76wKrVDRM4CWKCzXgtBzd2afFGh9R13Me
         2rZmNe8JzZCOU8I+hB7/DlCPFY3016fw35t/7Bj7CDYSCKox+itb1bZvjN9q/wta+AiD
         q1LvycFbzbL3MQkvohZp7CW19CGpwwAKBupj4o7Wnf4GArWxP+Dq/YvJo/X05Cew7U9B
         9vCVsDc5HtuhoW95eLQM1cb1RgQKTG4fYH41VNDY+4Zh75wI051aKbUpHVnzI0cOk13W
         2MJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245856; x=1798850656;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n39E9kfJjTAafYrDVPjub0glSsCpDlK0aQghjUpqsZo=;
        b=Dt50xc8FPeyzX2yOc61d3IqaKRhsOkmsWS9t9KvJ2pogK5EC2S9N1pcR+odDKwVyIW
         uIuU+kSnuAkejQIR/2be44jtot/NckwdQwh4Ue7F5PwkT4iib/1mzTmt9jaiGVCyERNU
         bixYHSLu/EaqCQ9f1JhBzfTjg31FsHTxMwhRY2w893sIdcKx5mN0UzB9N/kHMu/92prA
         tLOCRVWGa99qBWf1MnBAGCzVBTE/Mc1xbx5lLtw4im3CR6kmoWioLmpbfPGs9GXW47r0
         1EUm6wat0wHZ7x/UF3J8kvbGkddmFgrvmk1tSZ+NwNDzMjZLqiJ1CoG7rrt5DNgLTJgw
         dBrg==
X-Forwarded-Encrypted: i=1; AL+hErEeUVExCSNwlSLu2Hc7izhxVz9ZoWW3AMsOLH0UdBXTZf67ePDcv4pZ1Wy13q32C/BX4OnUly4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe7xO9qpwc1ivKJORmgvyMsLsS0PnK65NafPApOQjTKqj/HYeY
	Wwtj7mcQ//XLCzTnCdr9gTH+wNrx8nVIunUeCTL6x5/Ij+pimgRd/Acznn8ubZKup1CX
X-Gm-Gg: AZFdTZdWVm7sIhVIFDL4M/0M5guV9UJosERU5RFjwbmx468oWEJZaoWkh458HY4ek72
	zxuWqMo4//EThEyoUkcG8KeAeIvLMnl7+VwWYwpFFzvQMuzAZm9Zom1TkMdAgUcTsYU13H2d7OL
	gHSdwA3m7PeMYghx/11WnQ4Rg93HY1WI6OFE4tb+iqN6/Ju1cGD3rRgp8qDe4nITvCjd0ZwJvfy
	SIQtt3CHEsPUREo6WoxyPGiNaHEoWr+RMAqElf/gftKLD4KVvF1Z2vNZv8CGwdCOoLbmqOUOSzJ
	QIo14TVrxk5sldnVaHIqLtX/T9rh2U5w/Mh6Gedrg7peW7aLxTR3t2fvfldzqAb2Z71RTEcKN07
	bjGh1oWGw90gSzhjVgHNpa9+4N6eb0jnpzRJenb4O7iF52JxmqRuRFc1mhgx4qz8APL9QrPI4nr
	V0F72x8SHiYQO7pNeNgwLdpu1exdnRlac/MCzJH0yTWofoSb13WR3dUfX74FKBc2EsVub8BOlKm
	p0pueOwPSifE9jHYb4RLQEURB8sdiHRdqqzONRyz7oIBQxZagSo1U+iOwKqn3ya/uru8db87DX9
	qTp4erismgInjeihRSrnFv4OPxv+QoQixGT+2Vb4sUkTvA==
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr16260657eec.27.1798245856160;
        Fri, 25 Dec 2026 16:44:16 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm1764383eec.19.2026.12.25.16.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:44:15 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: f_printer: return the request to the free list on disable
Date: Sat, 26 Dec 2026 02:44:14 +0200
Message-ID: <1798245854.9348-1-zeroxjacks@gmail.com>
In-Reply-To: <sashiko-outbox-287452@kernel.org>
References: <20261224144037.1312-1-zeroxjacks@gmail.com> <sashiko-outbox-287452@kernel.org>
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

A four-patch series supersedes this patch: usb: gadget: f_printer: fix
the requests lost when the interface goes away.

Its first patch carries the same requeue.  Two things in it are not in
this patch: the wake of tx_wait after the requeue, and a teardown that
takes lock_printer_io and splices the lists out under dev->lock before
it frees them.

Both come from the review of this patch.  The High is why the teardown
changed, and Rohith's follow-up, which says his Tested-by does not cover
that interleaving, is why it is not deferred to a later change.

This patch should not be merged on its own.

Ibrahim Zein

