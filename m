Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899921;
	b=gL2FY/pcgJ+dmrscyQc/iFL/X0Iajt9RRXXBSLjF75YMF637DmWBZ4HkO7FL/j86uIz/
	 lTGJAX84PfV+Gd69gzKvXgnAECZFfxiU53sORbznUk30P0Scey/WI0NxPy3aFtFphs4We
	 j1Yl2li2VbaE4qZWHOsak1QEMGT3TI6F5DBFd6bj189ZiH1fijVPTKzhMYLm4/aNh/daa
	 U3fziOcX23pmLk/S1unkCrSI61XXfG6bT3sX0sb3yMAJzvQCZ9RLuoma4GDNtNtsQ5bRf
	 BL91S/y2hwQJRl0mjeucEYEwp1Cs8MOUS5cJpw5MGtIXk4z9i8wRp6CMXSEiSNtLo1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
	b=KWhjdRJE3SV9E4UbBVW5hmTeuYj9Rj8s64GyhfKK7xvRgTbZ8QWRZqtExlw1KQHlVdWu
	 FFiJpeU99tVG2lqSDwfZmikaYEMPuaC0j3WRzCm2zA6r+V2Ar3xw+lFP7Izo5WCcEGp7k
	 E/ea7CKqXsEju/MonJox4oDN1EzDIZvN91qV6zwpWlGb/GNM353twc39X3AMvOsEtQFnJ
	 6VBIRXfyJN4TOAXdKX1UyzDdnRKzWEVEAu4rYcys0KeD2xeRgCdeudEfiadd2Zn/Bdp9+
	 4PnQp21hlIskp8Gp0zYpQFEbFhFQhsnDkCXAewlyMpBnfoVOvWrnpVDrcqIyT6qf0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O7bRO638;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526E5606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O7bRO638
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso964314f8f.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899920; x=1797504720; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
        b=O7bRO638GSCwuRKqM7GxKuSa+t9ItmAh8hxqhMswVS96ZLD1Kj8fatmSW9gCfczB2Z
         GxvpzAJt5+kyPImYglpcpTo6avFY3FD/UhCTT8i+2ZbOMLFNPHt2IyXpVbuIIAdxV2u7
         EvGQQchsIp6eFdwmU3kdXl48DcU7hut5pTXe6cUbUCLsIATae6i4oC8nlFzQwzwGvT/w
         9hT0pOetovif/f9CejsUBx13Fqvd/nMZe1J408cx6L/iTrY6TwQcdrCFG9c/Z/HAkKzJ
         3Wqs1QpMchT5tJW2MnxEl7LRup6OrWnwp3o6K+fqyJebYsj9z2YR9EwPV745L4RpKhbf
         i3SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899920; x=1797504720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
        b=nxA44Tz2KtggvicPEPHHwWyDLxuRfnlGjq3QSXP/wlT8NcveoR4ipL+9kPi8Exil4K
         u4f8bcNyjPX8ir+A9TndDtzSdQlf5RL4qC2Uf8E5P6EVptsRbjvl3UsHgY50/DCEORo9
         oWv+ssGKhlmxWWpHxaD+x49K1S7H95r8mIC83HPjYhSDi+mWVEe0k+nsS+pcTt/JFcT4
         VAKeepiNYMm6MlSe7bLGSQEvianSospXphZyPqHMnYeg4Ltd6avUpH8WRQNDELfkVmme
         25hg9CKdI+0AZZco2C89bEdYuIoAM6jcDsYxKUSS/OFe6Pv2Y/qYxx8BQerLIwnkYPDU
         Q2pQ==
X-Forwarded-Encrypted: i=1; AL+hErHmUmgd2DIIjuB1jBe1hWMuacaN/oJOCSA91jSHo2s4UJtVUewXK9yNhBEq4f/YRNE5GBe7Y50=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk8AwW8VdVUWNZ52gl1P6bx/nqOaX2zr9hWS8bXjHnAnYUkqkv
	OFjaDMPpufQz7FFeC5BC3QbeFE5h7DhXGU73jDJONeKy4+McYi+CvtZ3dSc+xeNt/Q==
X-Gm-Gg: AZFdTZcqEUTZwC4RcIODw2VqkKktmIuQ0ySuJiRMTOztA6R1RIoKaglmiEGsrcGB9/J
	nCyo1LWFSjDPRhcUD6KMrkLujmmmvOEexGG2YoFQ8rINXkgTkL19wAUp7oEdNmo4ImmECZJw1k7
	loVG1tRimR22xmZCcyFh2KxdCN9equRKGYsVJJ+R1Hd5fyyLzHQvRhKg1Cw5Nxe15m4gznbLNSF
	QcNxGmNIeZ+jukeKDc1vN3GW/gHV1cV5Skd2Zc8cJll5DqtV5EtX71SdNhkQ/yBXBg+fm8aKyu8
	gBqwo7V5Bt5R93yhQq9Jc+vM4nKw/WNPW/OJq4KczZdKoytV7lZYTMwqN1L1sPMnGHO+btVQT/I
	ACM4dKx0drVUSZOvnLJWUSUA0eB4qeGjGIgG1lFNkgqaarVbeYfggtnd+AqZoLN9ZJwmpeEqjVI
	UvXdkwrmxWCBrac/x4S/qYOUCGZ30YWP9Yq800SkMFfD6HyAh0Pgq5hDh+f+ODqMeKP+0NMBPu6
	CqCTrYTpZKAqPEctT2YZwRBoTNQt8MQ6iZKRodK3cXg50eT1N+UtE1WDs7RQCkP6xB3AhDOx5Fv
	jOWN9OD/sVv1rcesv1pTepe/IhzHWgp3/3aW3BhxkqlCVHSSILZYmQZjT6czk67S3I9h4FIs8T6
	oiJq7pZh2GN/LccA/Qef2ZwT0ZwbDh3/bBAWIEQXcP+s=
X-Received: by 2002:a05:6000:4556:b0:4c7:d25a:640f with SMTP id ffacd0b85a97d-4e0453c7222mr6864526f8f.17.1796899919342;
        Thu, 10 Dec 2026 02:51:59 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm11254087f8f.0.2026.12.10.02.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:51:58 -0800 (PST)
Date: Thu, 10 Dec 2026 10:51:55 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
	mathieu.desnoyers@efficios.com, kernel-team@android.com,
	linux-kernel@vger.kernel.org, leitao@debian.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ring-buffer: Let the reader spin on head page
 update
Message-ID: <axqES92R6MrB5C3n@google.com>
References: <20261208154602.828769-1-vdonnefort@google.com>
 <20261208154602.828769-2-vdonnefort@google.com>
 <20261208165141.5016f74d@gandalf.local.home>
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
In-Reply-To: <20261208165141.5016f74d@gandalf.local.home>

On Tue, Dec 08, 2026 at 04:51:41PM -0500, Steven Rostedt wrote:
> On Tue,  8 Dec 2026 15:46:01 +0000
> Vincent Donnefort <vdonnefort@google.com> wrote:
> >  
> > +	/*
> > +	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
> > +	 * to HEAD, effectively releasing the reader.
> > +	 */
> > +	if (type == RB_PAGE_HEAD) {
> > +		struct buffer_page *prev_page = next_page;
> > +
> > +		do {
> 
> 
> I always get nervous with loops that can turn infinite.
> 
> 
> > +			/* Interrupts might have moved the head further  */
> > +			while (!rb_is_head_page(new_head, &prev_page->list)) {
> 
> There should be no update hit here too. We should probably add something here like:
> 
> > +				prev_page = new_head;
> > +				rb_inc_page(&new_head);
> 
> 				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
> 					return;
> 
> 
> > +			}
> > +
> > +			/* Try to release the reader */
> > +			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
> > +						    RB_PAGE_HEAD_UPDATE);
> 
> And here:
> 
> 			if (RB_WARN_ON(ret != RB_PAGE_NORMAL))
> 				return;
> 
> ?
> 
> > +		} while (ret != RB_PAGE_HEAD_UPDATE);
> > +	}
> > +

Ack. With the two RB_WARN_ON, we should never loop indefinitely.

-- 
Vincent
