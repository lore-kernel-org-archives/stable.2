Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541758;
	b=fSpMCmDUhTkWDNPnEx3C0/n//m96yfgmh/+Y1HXZwhpqqOaYymaungEAKB+uBZCmxFQd
	 OGzwDFuZDpwwPWK83NgpGLdKYcqwb2is14RNyX1sFar5rgGmyEwueihnNsoGx0isOUfcM
	 yw+P6ikEGor59N05WhmfdCB47rw58f5WBW8gLL6b2D9oli4otJZjhfLc9g5Qp7SAwQj80
	 71UD08CeKSLDfMig5n5DiZWBDFUK7IFM+pfZAmOwXA7NHwCKZ5rtyJJD4jDWLwYAgE/Uc
	 soVkFwRcHxu81G4Ek5zJmudHkpj5qV4b0aFhPGI7RNw9uynEm74QvYPZt+DCMgYLVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
	b=hsRNsY+gRZ/Z3NOfH7VK4eIVYLBB/l0pjLxnPBl5p9s5GTX+Ux2bQaO5n0uGueLR/PpD
	 i0YzPWqIMUIy9iH7ebDwJpOct70vSEWrEDt1jVLVqvyQHlpy+x+5bTPPEa16a0B6RuuEQ
	 GwOplkOaUU4mE4v74E9aml1X5kcgx5LrbQGn76/XSxprWIr7SZVyA2nm8DaYSAyUrM456
	 hSJ3b1oVgTQpqNXj9lkCOe9TniJPw64ixaW2G+T6gpNbRwCSsmGs0I139ATZhyRwWbEFv
	 jX2FVNqV5fpTJgWO+ghvNNneVBQkhl2GtMuVqD0uzk6eKt56HBzdhjhCXXIt7wnYItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="CicMe3d/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C46E606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C46E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=CicMe3d/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so40524005e9.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798541755; x=1799146555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
        b=CicMe3d/vck9srC65mvdtZ4EW5jenBW3V8Sbb3bt71maoIx+XKO45tgpcNog3l2MOW
         3UOmGuhrkO53KX5QAWYDqMYhWj5IZ2KL7zxWuUOMgeC8xAXHSDOjIPvlFznhn5XvyKKM
         jmqxsSJ9v82kCzPv3z0SkuJ/JIxjbmo2iQkUJBWRrPY/JEIRy4thN/+cZgWkqUyNYZbe
         mUZr/cQPXZEqlQK9UBhWX9FSZ0c8A2wCue7ZoRXv4hLrIlvOEklQWRHblk1T7ckWX/3V
         D0DcdGo9MrT5TGM0K3Wff0mTyMD4rWdt+HA+I3RUXGRmqvTvSmgpq850h+sy72mnJosy
         S2lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541755; x=1799146555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
        b=QplFnA5RLuKLAtuohOuafU61FNGFUN4XSVaIDXnvju8EnFMUvwq5YwRk+kyx3MFrbI
         e9Hvv99b5iFIQ6cI3wGp/oIZvjlUspewoW2R/gnyIODcy/0rFqUc7r+os4gCbXjkvrPa
         eNA3rHYx6+CPASwoIpefB1pCViaHcLhwthirx+OkL8zF9XRa2+usPmNbcDZyCldPM5Vd
         u2U1o5ZEMbM1EKd7yaoREKxi2hUPZwQhIfZQDiiwJQ78G7wNnpBr/TMT5xRvh/3GcT6N
         HvSWRE7oN3U6DAxQyDuIL+U3AqSEpsR9xgjQyJpv6mTTEKN4FV3EZdWOOYB4iz+VEtQH
         TcKQ==
X-Forwarded-Encrypted: i=1; AL+hErFtGdX5FHwksMpqP28vLCc9T9fRZ/k38mfDAa32A2vJJMkow58LfiWDUu62ovKwSvUn0yUcp+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG21Ozt2S4tVhMJsJBcJZFG/jmRxvE76OWHYmZm24t5KDm9PEWe
	+BrUhq5LDinuwX6lwfIGnv+GwpQwqq7I2Lmm0aIUObdEMm44ptfYEq9IGiECUTePd6o=
X-Gm-Gg: AZFdTZdhCqSiK+SVurc5gUmPmbgZPqDIFT1fXgQQIWffgPgfNzqF+5kwUkD68G0Px9K
	F9P9tsy7epTo2HX9fC7K4cmfbrlR0M35QIxy0HWOlr82U9/BNF1SO1cZQFVbMiLcZH8+llzCv0C
	+nf/BU/UKzJLab9OzdEurKl9OYY0AV4OV/xZIvZlAsOfwqodb1l8zlVPANAJV6CockdXowY5aTZ
	DwQCm6So60FFi35SiKiMtSUNMIIKNiyhIo1d3AAh/oxRwkmsDJyblRMQvDiZNaAx/bxXIP25oI6
	r1yCML058ODROZ2/h0VuzcB0Dxr2Yut+l77rwN/1A7IpqMahVoNk+xS7ppI0eSY+5h9l1ELxJtI
	Ilial6pH5MT/21L/raa63lEO+LLRkj2H/0IKohiH3DA1wvp4bVvcvnD+F2PVEtZVrxpAPEG21a5
	PuPVjFuk9v4te+PCnLoZdCKJQyinPlgZVi1MkHkw5EEcxl5L2WKYtzB+IDfSGpx72eelEqI8sfl
	qTRKYj3TJSiQf0GibphJI8UCc5gPvTs/6fi5rowAvVL8Mr/RYWhzPuBHGPleK2ja5moOyI04gjO
	7yIT8lw70QLe51NHiy/ZH8MHzgSpsqKxJgmEqTidNrKk04qVYQQagLVXA3vFEO2+X3oVHyJrtKH
	Z/rnS9MwJKryp7/8lCJ0OSZywXLlm/bCCf+ET6UGASdFqeTxqYDMlpQr2w3zMUb6NmU+5cSqs6t
	i5lAzj
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr349622875e9.25.1798541755644;
        Tue, 29 Dec 2026 02:55:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f84fadcdeesm14985995ad.71.2026.12.29.02.55.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:55:54 -0800 (PST)
Message-ID: <353fc8fa-0e4c-4e16-a91d-a503ba8d3b7c@clyso.com>
Date: Tue, 29 Dec 2026 11:55:50 +0100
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
Subject: Re: [PATCH] ceph: invalidate fscache on writeback failure
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the patch.  I tested it on top of ceph-client testing
(a4e6d643554f) with KASAN and lockdep.  While the file is open it works in
both places: after a failed write (-ENOSPC from a pool quota, or -ETIMEDOUT
from osd_request_timeout) the local client reads the old data again, the
same as another client.  Without the patch it keeps reading the unwritten
data from the cache.  One case is still open:

On 12/28/26 09:18, Daolong Zhang wrote:
 > @@ -1297,6 +1298,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 >  	if (rc < 0) {
 >  		mapping_set_error(mapping, rc);
 >  		ceph_set_error_write(ci);
 > +		ceph_fscache_invalidate(inode, false);

If the file was closed and the write fails more than 10 seconds later, this
does nothing and the unwritten data still comes back from the cache.

Nothing keeps the cookie in use while the OSD request is in flight: once no
folio is dirty any more, ceph_write_inode() drops the use that was taken when
the folios were dirtied.  10 seconds later fscache commits the object to disk
and the cookie becomes quiescent.  __fscache_invalidate() does not touch the
object in that state, and the next open() finds it valid.

To reproduce, with "-o fsc,osd_request_timeout=15" and a file that already
has a cache object: "ceph osd pause", make sure the client has seen the new
osdmap, overwrite the first 8 pages, close() and let the flusher write them.
/proc/fs/fscache/cookies shows the cookie going from A to - after about 11
seconds, and the write fails after about 20.  Then unpause, open the file
again, drop its page cache with POSIX_FADV_DONTNEED and read it:

   this client     new data in the first 8 pages
   other client    old data

I got this in both runs with your patch.  Taking a use of the cookie around
the invalidation, as ceph_fscache_resize() does, fixed it in both runs:

		ceph_fscache_use_cookie(inode, true);
		ceph_fscache_invalidate(inode, false);
		ceph_fscache_unuse_cookie(inode, true);

I used the same three lines in write_folio_nounlock(), and the cases that
already worked with your patch still pass.  Could you send a v2 with that,
maybe as a small helper in cache.c?

Thanks,
Xiubo
