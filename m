Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981480;
	b=z0HsKF2jKi5hCgvPI80FHBBk41LFRjyaycAmVtzefQePXRXDRH12NQyW8HR+bG1XjqNo
	 vmhuJOsjheUE0GnDdeiMPZraSVKHi/tMMJWwKjPFElJHGcpZ/oeGDVgN0MqMuvOKYN4Qn
	 v87LZ6dC2jA0M9ZmJMOE+sp3OF7fqsStwSzdztdHQgXg40SNsPM5i5XYVGtzYlKWM/PqQ
	 tgduD/kEisuEYMcPRoCmVad9Mjce4uNDEW4Aas3TdKndqJGmjA1SyCggMz1QD0dDhaR+Y
	 lcruaDurjOza4V9jMcE6vgJOARpzN/0svCqMQWM0eKsECf9Z55l4/Dfqd9hee0NLMww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
	b=mTP41GVFD3RLNcO4IhyBv0xLz9kQzaFjKgKQ+KhCza4KqzeOTaOwcz3LxAykUZ9R0LeP
	 7m6kLQ0wS5WKzLUdHppbqdAWK158yseDrIIbba3jzfQC3JXdHp7YFhLa3kn50PSYybBvr
	 ToFocgjsbarkHV/qjEITML1UKo/yGtGixltgpXa53muUmOWIihFed3iM4hjObZTEWs4WY
	 sP5kXqspm22aeza1mUaENhIRRC/aOd6lFDbKJlBTPlUJ6eYjz8lWRRBYuKorUheVrv/vD
	 ln/T2cQms61S58pli4W/9uVktSR7oCXLRQVZ/2ACEoQIO+HMqzS1AN6r6/MB31uEuuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YZJ6b/FR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93D7606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZJ6b/FR
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so341747b6e.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981478; cv=none;
        d=google.com; s=arc-20260327;
        b=tCHInHQoO0YIw4N+lIIFnlFcZ2N8ZiRS0mO4VeVE86faospEvMbsWNplbQcApGwbHO
         qnQWcq7snBX4tXX1PA1RWWaRS3AQkU6532vL92ehTwmzkrxeltVm1JXZW8ugYZvQo70t
         0JHCHQSminWJ4EOztMZZ7oTtP/V1xE3ldMhMZ+jADQxGR+xQfiAlRmgN5AbJTeAnOJ5U
         9y3gE8eHXDA3BjCDjuIQmMNmicXY9W8XtTFPud7DH4r3sYdhylQpPxul+7KgYxUjTGkI
         /EhCU44zM3vLijUMoCsvrGpoy+M2pRt/8sZ+XU4QvxpmR+OJJm4KNiE7eJEwUVo2kga8
         IE0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
        fh=7A8I0JpHHG6O7Bwkx6IFSxRxevk8xj24Py0uv48y+Bw=;
        b=TkgW//4Qm2plisTntK/ynTAuSN+zTw9RipKlaft1/nnHnL9iXuwqV2+PtnjpA51ioh
         l0b0niicb+ngSAmki990rqGGQ3WHGNkg5TXZXevyWergbjKfIYmSR0UjGUQdrX2tQQVx
         DVyefQM+gAVfcB0W5ZzPYO9AgDvI1DhzlKHdIHQe2N9Ifa1+Ma8WhDvGO36cgdlE28q1
         a+phGEUmCzJlDgdRSCi+rlrkfL6ElfQg+foP0M0hIDSEdVbvWL2g63Rykf80echsRDUP
         XFdIPaGeK53QCoUG9NjKLg9ctzcCfIFVhDQcQuBK2NCudEpjOuVk72XgxdicU4otnMal
         lrXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981478; x=1797586278; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
        b=YZJ6b/FRqsr5XCRp2y1EvIXc+tXCm7yvg1XBWEVpOlGh1PbD+94BddSfsXybIbiDXB
         ARGtMIgDGkeupEmEfOhRgZZ58TiBKYF+PeTDFrrpu+Psukbc3mCbmpQo5d5Q9iwZ9rbv
         4Mcax9SWiZnCuZQ+JIkaa5mx+5cRT3pxYuUj3zRNZbMKqSRsQXFgN9ZPAN+cjTaNh69n
         RfjpiBu5o9AmjxW6e2PG+Qs0+QkAoWQPcFN7UjOb/92F44TyC90HjT9wj+8gDPj6J+sI
         LGFUMpXRGTwBPbMtfoebrFANXdBo0ljUR0klL3gk5NvHgf/wCSUXcwChOJox8HYB56Rz
         hdOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981478; x=1797586278;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
        b=0CeFmWWaFDDtKs6PFdfG2zFY7d7y6aqDG/AQitmIHMPdXy6k+UUELxkSddbi8YruuP
         JTYeabSojFC5px4LOCwRZYsfCunYCY/qH844xTmwBoEyDlolBdCGAooPwmjZSXMoe0zj
         QdAT7nB+1m3w3U1Ww+XFL6bB52mcSSPy5FjYb8QQ+L3mCV9+u/lDO4/rRJ32PMp5xpnP
         pGLJRjH1p0oOFpWLs9ChXnodAmqRzJA+kYOcYbA+IlArYROMDUGPgy/o15QxdY7VWz5/
         oH7APauk/CHqdATUuYecW4VcRKZl4PxffdGkFsE5ryiTkczDEEZuKvim/Bh9ujvqU3in
         6KjA==
X-Forwarded-Encrypted: i=1; AL+hErGbSjsNKmVgKgzdh+Vc02mJRnqDj7GW0QUllkxHp3waxfEscE2bo+yjlfI1N13Nb2UdpdA63go=@vger.kernel.org
X-Gm-Message-State: APuU4Z9U/7oZdFU9YCspNfS2H1IPG3i1SGJZCzZDAjKW2KuhslDLIRpN
	HS0GenjOn4z7gbsz5aDD00jkzKVYOBZyEmKvIRZRb6dZqquvkQVtLgMlpXGiGnn/G4SQHOpHSwE
	+eYiVirEzbTWhD8iNDlVAf8kbSWxBqD8=
X-Gm-Gg: AZFdTZcSmQqMGx8xFfTrD1ZWLmh5k3fhs7yKd96JWKG68SBQP2FTGb0Q34UqNd0zZu0
	p3CS0XBGCPgDocB702qNfmSy77jacijN9RAaxFGhL2hEJdpRur1EieNKPYgxjx5bPZeE8zWK9nA
	ES+VnZ7WGRsDWWFuguMCOBuR0iYxRR7sBWFaGkUXSDuXSErmbuMEEwKwNtWGjvlePjnONW4KzJm
	RmoyNCHiJSxnfAZGChXUo8YLyafxCoG54Aun/FjoBUQBIhA5jrv1nmDXFiLP/91RS6r57AFgPwD
	EmVt244udGTEYTH1OFrJ/A1GRLIq7jeOkvd1l18yrZyay2AJre7hoVc6g/MI5z8MZQNs1svHJGq
	jo/9fVfL1YC+MEiZZySe+2lImUqg/eLvG8e2/HXju1ttbVs+ynwcxGK+fFJ+Tgpa2HEBslvu/L4
	TzEW1X7uysYzgzMJTe/RISLutukz1/2e8FVSUnmKL81ldK4vgO+7Om
X-Received: by 2002:a05:6808:640a:b0:56a:dc07:f222 with SMTP id
 5614622812f47-57fc5d842a0mr2043174b6e.4.1796981478603; Fri, 11 Dec 2026
 01:31:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 01:31:07 -0800
X-Gm-Features: Aa3M54qExq-lkkGQwVlfPC1dVbd63S92srlKzyLxEi8XCadvWlbAq2xLk109dl0
Message-ID: <CAGEkeHdB0O3c1Vqhm5poSnehOtwFbeLP5aBPEruCMY09BsduGA@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: configfs: fix OOB read on ext_prop type toggle
To: ertanuj96@gmail.com
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 01 Dec 2026 02:54:59 +0530, Tanuj Sharma <ertanuj96@gmail.com> wrote:
> In ext_prop_type_store(), toggling the property type from BINARY to
> UNICODE doubles data_len without reallocating the data buffer. When
> ext_prop_data_show() subsequently reads data_len bytes from the
> original buffer, it reads past the allocation into adjacent slab data,
> leaking kernel heap contents to userspace via the configfs attribute
> read interface.

For USB_EXT_PROP_UNICODE, doesn't ext_prop_data_show() copy only
data_len / 2 bytes?  How did you hit this?

Thanks,
Hungyu
