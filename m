Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410790;
	b=WKyt3oMT0NGBgwI+fHRjV58YBifDneKmFWqZg/VHUouktaGm/S25DrVee7Zv3wevbC1B
	 +9iOBPdZuuv42ISG8wsr/zI3VC3svx1iK585DsdDTJVPccn6bY0qZ3Npat2NjhMeCa7a5
	 8wrijOMkjLViY7roY4wDXngMP6jC4ZRrVO/k8HC366YPThiuUcs37Go7vxqawoFyN+wm6
	 uoU8eBnZH5eGjH2BJRWYYH3FRl0XKDl/z1+8n8SFIKND9dWev4rDW3Wo9XSXG7GxeJ2C0
	 lon6n0P1Dz95Yy02noISfHCgeQKFuoWNFLoy5cpT/bSquPRTTe2Rz++wvpNz/KY/BMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
	b=DLGk6iP3O57XoO9vL4kwFb7IWlFQ55i6lCIqP0dIayYbdQ5D/GFtkayZ8CIe+25QcOlt
	 /GiYa+/KUdKuq3xD9I2RTFNNAAhoQjA0Ijfp/WAznrathUasrFfFxHXwvj5D8FIx4tLRn
	 GiMOV7ncNRdQvXBFIJLhKkpwaSXuqsPDkSF4YtubDa1MUhBv1ClvPypn3Ekjntcs9z5uM
	 7qSgwJqQRbZQFYaQTs1Yp9fGL3/oyA9pK1rIj85PHN97w831WlytOJmzanAwYcV9JfQ6+
	 fGsMATW0U/pISm54B0VUV8BCwjbJCIf/M52WvdpUcSu2lZI6R1od9sltsYu8DXfp8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jnLMm6tk;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2C5606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jnLMm6tk
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13579065e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797410788; x=1798015588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
        b=jnLMm6tkxP3KAFYr+fFv90sHr1Jyg9ihSX4BxemNix8r417VooK/iXaWF+cU7tK33o
         H51dJ/YpHHrTOqlIQ6tYj80B3ytaaJwt8SoZExnNXL0J515de9DtVvUQUmaxKR9Ww7IV
         ZCRHZp7bTQ1lAZG5j2FKOMnucoGlRbB02HTF/mpT/W8+6VXkkdnEQnDxMQV+y+RuNzoY
         QjtgqNK9EC5K+B0EfHU3u1W6xmwuGmj16hnKuf6uKgNWAGBfCEJwWqLJ84ms4bBgqNOX
         eVZBTN1hQtIlN5dRj9JYIBI3kp6R/calRLkahWHLP8qNAff56fSJRlqPW31nfDF80qaP
         mxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410788; x=1798015588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
        b=VDWBuVT8WqTHqbfjVBiXBy9hneRvI7RXbXhpNtsdfcSl97IqFNeNgQKYVwnIPFtRWk
         2jOqzi6BTOLklExwXy3sDF+0PBuxJFQ7zw6CK/YQZjakg78KjexaIXp4RmX/bK7AceQ3
         mCbVGy4Je4Gp/WKPB1DKyAEf3mc3jq8CrtdhtLGkddb06jUlqeSXq5nEKfWv/Trn3v9g
         wn//Cmtw3srJ0xT/rUOP0xthNDrQvQzNn7jPRq8mxLen/f6WUWlL5tzIw+vOBVnRi0Hk
         qYsrnXrmSpXZBE+x6mwoqBwvSCi86L8SA9VjDm59JKSYyaQmLAgmt58pUr16mIFxjIBW
         mAKA==
X-Forwarded-Encrypted: i=1; AL+hErGSziU9jnSvgqT3v/G1Mk/iBXmx58opfnRo+RwE0y/cHVfcIqtuh3zkcZ2i8XgWN8MU4NfyzHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwmYO60VKkRJ8taYDHhY1+gKszfb3nwbPSCquiD3iyWnEIHUk+
	YxyA5YyAc97PkiJ5lEWnzBpMWGHsz6ONmj+OGZZVVryFhxhw4AbuAKvVcEqC0eOAxpY=
X-Gm-Gg: AZFdTZf1U3zAVhlDHUr/VvrLg4yDy7M2CoYepY+2rt86fuSsG1ysMrFdJk7nuGvQYex
	j7H2gn7amfH3qeWOawnF5DREcmONzurzSZmhQn6StqsssnUbPuY0Tt+5xNcpejOYjhQgOiGDLbr
	wVh0tFRtgU1yH/AdAszPVZnx3mUK/zgxZ2At6o6f/DQpQY/jcc2W7hAInM1pUF8fJRVTxgOyOxL
	RK3Jvc1CYhQntv6+9j7s/hGi5xtaZRt23AHMUiewHI9R/P/f7cbt6AxzrGqebdWP33sNm/pEDMp
	ZxyfAc0fLE3zVl/XBglNhiM0s8T/G+DLJyu4XF4xnD3/hyTeUDUXB2+Dcxe2hz+3b/gW0xdXhDy
	cMdNIgMZ5/O63l5je1mUtqiuvqYJpzfKvdmVgzU8xUl5do36tdcu61tMC71LpIAxj+KEp78EiBM
	lM6gUoTgNpwE0VtXVQnvSaDlK4jATN/YceNlPVTV4eFGcc5XwuQwwhOwYLE5gmFE57ggYUAvBBC
	DucV9+bRRFuuUSkvabiD9wSLduzZSvAQpK/Ra6YOCPsKXltCmHU1PUXi/3PYXLsxNNM2UnbknFw
	XbCKIjSFJttM0lqE0HicHCiOeJF1Id8rGUBY9gnHYlKI5Bqy/7tfEPNEhlC4dr51nyhutEXpIQ+
	dbtR8tscbQHM/eoEVxxzyHf7soGWH/IKxWY+2vFQisyQieZ59QJsk1Go/X0dc9xZOLvqwRKzfN/
	CFRzL7Hbc=
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr30633265e9.1.1797410787944;
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm1905337a12.24.2026.12.16.00.46.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Message-ID: <1358c6f7-f1af-415a-9570-92fcc9f276ee@clyso.com>
Date: Wed, 16 Dec 2026 09:46:21 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
 <20261215134443.3658249-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215134443.3658249-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 13:44:43 +0000, Alex Markuze wrote:
 > Please address the reply ordering and export target retry in the next
 > spin of the series.

Hi Alex,

Thanks, I reproduced both.  They are also there on the tree before
this series (the reply race gives the same cap_id WARN in
ceph_add_cap(), a failed target reconnect gets the client evicted),
but the fixes build on it, so I've posted them as a separate series
[1] on top of v3 [2].

 > Please mark a reply in flight under mdsc->mutex before changing the
 > request state and clear it after trace processing and result handling,
 > including error exits. Have reconnect defer to an accepted reply,
 > dropping both locks before waiting and rechecking the session and map
 > on retry. If reconnect wins, close the old connection before dropping
 > mdsc->mutex after the in-flight check so an old reply can't pass the
 > generation check.

Done that way in patch 2/2, except that the count is taken in
mds_dispatch() for every session message: snap, lease and quota have
the same gap, and it covers every exit of every handler.  With an
OPEN reply held across a failover, the reply is now applied before
the reconnect and the WARN is gone.

 > Please track the outstanding target reconnect separately from the
 > queued work bit. Set it when scheduling the target, retain it across
 > build failures and have delayed_work() retry while the rank is in
 > up:reconnect regardless of s_nr_caps. Clear it on success or when
 > the target reconnect no longer applies, preserving the open fallback
 > once the rank moves past up:reconnect.

Done in patch 1/2 (NEED_TARGET_RECONNECT); a deferred export's target
that couldn't be opened stays on pending_targets, which delayed_work()
retries too.  With the build failing after EImportStart, the client is
no longer evicted and reconnects within the timeout.

[1] 
https://lore.kernel.org/ceph-devel/20261216-wip-mdsmap-reconnect-fixes-v1-0-5b3f8291a6af@clyso.com/
[2] 
https://lore.kernel.org/ceph-devel/20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com/

Thanks,
Xiubo
