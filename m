Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127117;
	b=NhC6+QbJBO5BulbljXtk5J0F7fjZqq4bOQItIs/czZI30P1up5xln9EvwL7ruFxMcRVh
	 u1XgPCcXmOxM66OvtDuPfiuJq6o2mo8PWDq5CNKROPUxD5lzlE+beaIuG7a+wB4mC18WK
	 ZN+IxauKbAp/hfsha1d3B8Pnte2FQYWb2BeLgCPVofBb5SnI8jKsPTB8R4p1F1DikJ2vh
	 6Cc14S/BeWFoHBcAjal/f8crTODJClC5XgbUb4i5XrlA/KOEOguGHlvzQGv8FRybGUec/
	 WChzMt2guHxYbsXX4HNeCCozxTgUPUSgX2KXe7s1RSG5KieAIK41TdVjvGquScnHEBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
	b=BNZ9MF0ZJN5h5IabpkDtei6p0bU/rIpw4U8x+BJy+PqPw1AeFiTc9OHwLHsAQl0S+ewV
	 3KmelksFVfShBDea9+KnXMhZpSnwTVdJmt9jAaHFLmzfbouKYjofhcmoYAPNzG5T4QYve
	 qmcomZRYcUNjuXjCPTaZIrNPGySygBicrbDpOkrpp4iF0ww7BhHSAAxsSY5B9rH+JRaPt
	 SwQZehEbKr3Z5TYThTrdj/yP/lyJF+t37hqJRSK+1zFDzScBL/QCnp8673EtyT/wRfftt
	 piFjo/jRluFBvvPkkfi5zKxxrSM1mENFbu2YyhpiNHuONbZx/qD52VvwmIP0OmI32lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I2it1z8x;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB01606A324
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB01606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I2it1z8x
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924a08243a5so18468216d6.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798127116; x=1798731916; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
        b=I2it1z8xuaHhOZgTdQi0PNZ5grJ1nDktZk9oeT0Sp/NM4B87qbG4uzF/Yy97zH5pYM
         dACo91tH+CmQb22kVU7ZLy4XAAoAQ8rKDL8T250oKcQMHTwX3kEMihfwBbkQ050BJ7eY
         b3Zl+jutFpsGtmv2izDSuxnpVxq+d5RKF4JGWTFGUWHjlZDcBUJEkGJ7ngoHpTDrEQ+u
         SYE8e39HXxpP3QMHKup2afJFF3yne32HJgZ4Rjo3ozGPHJ7d2zE57yqS88V2JVZ3ElxV
         hSwuj0YwWxYk5Z0hc5xAbA6tv+3gY6Lxh3RImI4sCM0igOlZU+WusoMvLBP8UWA9OUm2
         yfrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127116; x=1798731916;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
        b=m6hAspduxuYVvUOCRJiUunrAlOm2xn05xoLvJiRQeSfa1PFkeN9TQINgoNKozCIa0M
         B/tsgI5q/NN0h5Mq3O1vVP0pcL27tJpQvAkJhR4BxqCYwS+J/qsFthwmos3i+QGXQBG/
         +wE+IPDUTNynJCgurjmWZu0jRxWHUIOgF/ZCVJUDi/wZpy8rV67VAW/uz7E6Mxq8MbDR
         ZbKRN0AEdOmuG1Qxu8Wm03ZFdiMckAko7dPm3JzmiL3er3z3ecIT4VPpkslGlJ1hAhV/
         kSaauig4eEAovpsJPDTy6RiTehptmBPAD+aWvdqG3Shv8Bq8cuLA427gJVAHWW+7sgz4
         jbWw==
X-Forwarded-Encrypted: i=1; AL+hErHpc48NAVFPAwMExGDy7rS6QLz1kkikUjKJY6IwrfK9Ju9T8X8VhhRxwOzlEUIYbbKUByTBz4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT7wPDxxWMJWG5yPIZShot5TOr5/3GA2g6E1/iqmcnNIsh4u0B
	zG8XlYYv0qfMpDE5g2jbYmCLV/C1S0nGl3XRvROckNYUrTFwqmP7VeLubhPeGLnhMmyAjx7lai+
	LF7Kc/g==
X-Gm-Gg: AZFdTZfB2zSV7JwdBHmGVVkC5m+TqouxrLuHawmlTv6YcL8t/r4MzqB1a7HjYmxAIYR
	XRWWEs3XqVjuI1s60bdg7/R36YNxfIQWUp6tTm8iLi27hS2G/osVltJZs5Nn2SSPmGlXUnrYVAO
	ISAnfNAgwC4bJhaD4Lst56S3XfH3cghS9RQQxbwIBI1JmwzOw7Mk3LzuzS1G5iEknSJbFyJMRpO
	ZWuAq2w7wsRwWX6zr0PVkqFhXnW1lt42c6unPG6aSp+mAHV4zILBrq5LbhqJXMsOTKWROByoyN7
	6pxyKk2X1u+B+6h4XBYb97asJjL6PhFSkuw8fb3ulNpjivDOqqCrIVauX8/8WNkGQoxV/6X3VvX
	uw+YRuq1kiNKplCyC0CdLAi4dYBwfKnljhGuZ84HYQcNN+79d7RF+gyRU9EaWWLtK6uXRDDhDRa
	RdBwjZMcT5ucajBOm2MrQCr+ge2i60/pyZoSELpXHcQXuqt4klNrr0PMvBSSWVL77fECcAeyMOz
	5ajYwehVd8SZ90wi1LKDXeU+qCtwon0F0LhcnPDa3MYA038BTwGtFOdPEaWjHe1Xc5OrRPelPpf
	2lYOnLfYq95VfC/c1+bj0YbtzTi/NyKLFRJjjyG/uMde881k5BWNflqLHfW0OAfEYatlBN4j
X-Received: by 2002:a05:6214:240f:b0:924:8f7f:ea9a with SMTP id 6a1803df08f44-9249fe45a08mr181282216d6.21.1798127115792;
        Thu, 24 Dec 2026 07:45:15 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249e3907aesm77943776d6.45.2026.12.24.07.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:45:15 -0800 (PST)
Date: Thu, 24 Dec 2026 10:45:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through the
 const setup pointer
Message-ID: <e39a471b-ddcb-4d52-b780-a535ac085717@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
 <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>

On Thu, Dec 24, 2026 at 10:43:45AM -0500, Alan Stern wrote:
> Now that I've gone through the entire series, one thing sticks out: 
> Patch 2/6 (always allocate a separate buffer for control-IN data) is (or 
> maybe I should say, could be) rendered unnecessary by the later patch 
> 5/6.  Consider dropping it.
--^

Oops, I meant 4/6.  Sorry.

Alan Stern
