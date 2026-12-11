Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972037;
	b=tdbeTobJckZoQmQZrqzE8Xoeu9IA7Y+MyWZ6ETMoLKQ32WJ4nUM+W+dtE5Z7k5GiCIm0
	 qzEts6+VixlTr1Hfbjp8dvFdU679cafIaS4YT8MunhUD/tHIX40WOSPMy9kxsQ+GZ/O6n
	 GcQd4F3VV4fZq0kGpg7CVRDf56Q3oqYfQyKHhMj08VoN2NyjjNgDr8RPwBT4cDH7dsT9i
	 KgfKyKBksoYgHbiaCsZQvyMqs/vKCXcfU/+oba//XpIPTYBrV2hfyQaDgC+FU6UiY6DqP
	 QM7IseJOC/boEXteK5NoNs3VshBMCy7xS3qM0zPc3JLel+ghlji43r0pxk6ktPzu/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
	b=NGAbD5irmusfVel2IyJdQnYtGE51fUGXwMI6VMi6J+862s3Pwge9mDpdR60tEW2/nPV2
	 XF9JssZW6r3w04QrnQ8/QEUCN6eVmYqqUoWTwmnZ16dJg/6AT9sHU+cz8CbIXpBsj/WsE
	 vFTTxliKF9VhdZbrASYwAl9KSIHNucg4QCr/2DCvJFnsISQD6vwLUZuOmWQA4TGFqOSM7
	 gE/Azj9kqW5zzN4ivkyssO6Lx+6cWupf3AsIpH1orHcUgPSKVM5B/pKaJKdNA80dpf9xy
	 IcXLTQjnPPD8aBOzmupSkbv2CMSVKU6EQHnE/kiDHhQwBx/tfl/ykTGXEuteJb61I2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6dIhtM9;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B793B606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B793B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6dIhtM9
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso4517495ad.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796972036; x=1797576836; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
        b=j6dIhtM9slYN/uGWDrXE6iL8IZ6G8Wai2T5/6wdhxK3gTdkNlMpxn05rU3p1jM4lz6
         cYZT3byCEkYMZNkim4fyGoINg9TLNeWPdTC+uo6pRLak+Z7dPO3oub7y5Fl9nKp+xdlL
         CR38P7No+0ytHHIzOFyXJtyxPxxdDsgkQW8S258Egs+1u3YcfqABRwx/ka4mrH0eFRrh
         aVsWSc/LHeO8psQAj5H+VQmcwttwIjmfXP997IOVxNZD3RnevDJU59K9HRUcaTKj7xXY
         YAwKZtQimC4uX8+xYxdb9LQa4qyTCUiBx+AmO3YMFx/xqY1R25rkTAqQbkKI0gnOqge2
         ZAfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972036; x=1797576836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
        b=crpq0/vklrKLymnGKC1Ar9HbESB39uPjdIcw9stqhAZ+lb3yIceTdmUvx1xypv12IA
         qxQ8apOBTEyrQ/A5BdWgrGB8sbwVCsBEuXL0gXQH0cs8RRS8a3e4vRv1x3mkWt6eNndN
         M2pcasJSAP8ModR+K6Fh6JX1GNhmry58jpBdMbOKhSsO4pLKcduymj84uaWERF1jmH9A
         NymHfCWRTEcmj22zHOJE+0Dat7ftbCwEzZD/mha2HmQ3IIJlWvg+xFSWtWeYki47hae1
         Jq7droHUviV5Gml/9AoJOaw9B0xD3ifbFaQkFB+dinwV1JZMwTzkf54PTtmghDFmarN/
         3gHA==
X-Forwarded-Encrypted: i=1; AL+hErGPuWB8GrX1Y76ntoFhKYQDM4DbwwK59bbd1WjBTvEs3amHvO+0kZyXv/k2gzAfKN38/BimM/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ldPSvFSWduT+Z1bQLeUREkYmPIPHuHEki36I7hcyVYmudb+P
	mwZ39bw/OmhZyjzfZe5N+1MqS+tVwMDOzrNyHpxpjSD5forURbEVXoGX
X-Gm-Gg: AZFdTZf2iHn7J9HcQFai12GD2e4OJURDgXdhUFR0dnVi6cD2dFcIGbjBOZK+FjyEmDw
	ijupdD7G0PvidshVq/Fz7vpAJbRJi9Vz7Xw/vjhUUc0K9sPmtRAKhsLNRott9CBGI+IwW7TVnQZ
	bnIgpIfY9jw5cv71D4wkSxNOLSv/Eumv/ZbSSjKjCRlC/0PS3hCllAcllQIb4KbZz73usb0berc
	fZHC4qZoR3ew7tdFbzPwsK/t7YsOPlzog35nxvXWkrN96HW+Gy49+W9SGLAreAKoe7IKXGk/WgW
	sGu5max/6BrcaL1RqqOkzCPMwlwjBuiDaNRH1h7yYoPC47QoaagZdr4aE/bONRbFAYib8aPK4kE
	Y7WmR1LuoGT+ssn8vplThDFIuVBPX50vcNIYku9S5TI+ZIHFkIpzTENAgNdGYe2J8DJC14a+Rwo
	m8Q1GgkdDOOBjuNjW0IFeYetEV5Kyl1yNLkToKg8ZPYFUgTKGghTWTUBRRdSoTlI+cxKKrhy85j
	1ogQiS0+zIJKgopTRx8+IFLYqp8gY8w1xWg6XVl9gCF1mvS5mhIJNm+vZQTfVbfX2zqzG1/HbEt
	S4AVCD66jlMljedlebX4r9QVBRtMJ0JRNBDXXCdACW8X
X-Received: by 2002:a17:902:ea12:b0:2f4:659:860d with SMTP id d9443c01a7336-2f47b9fb2cdmr19866305ad.22.1796972035914;
        Thu, 10 Dec 2026 22:53:55 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a94fcsm9398185ad.55.2026.12.10.22.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:53:55 -0800 (PST)
Date: Fri, 11 Dec 2026 14:53:49 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: david@kernel.org, muchun.song@linux.dev, osalvador@suse.de, 
	manfred@colorfullife.com, dave@stgolabs.net, nao.horiguchi@gmail.com, hannes@cmpxchg.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Vernon Yang <yanglincheng@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Message-ID: <5c16f4dc-025a-4f09-a978-9a4e7f671d70@gmail.com>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
 <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>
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
In-Reply-To: <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>

On Thu, Dec 10, 2026 at 09:57:02AM -0800, Andrew Morton wrote:
> On Thu, 10 Dec 2026 23:07:43 +0800 Vernon Yang <vernon2gm@gmail.com> wrote:
>
> > From: Vernon Yang <yanglincheng@kylinos.cn>
> >
> > Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> > allow shmget() to create invalid shared memory segments:
> >
> > 1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
> >    huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
> >    This creates an unattachable segment backed by a 0-byte inode with
> >    no reserved hugepages while charging ns->shm_tot.
> >
> > 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
> >    loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
> >    SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
> >    succeeds and leaves an inode with a negative i_size.
> >
> > So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
> > newseg(), returning -EINVAL for both.
>
> lgtm, thanks.  afaict these segments simply can't be attached because
> do_mmap() rejects both sizes and creating one needs CAP_IPC_LOCK or
> vm.hugetlb_shm_group.  If that's the worst effect then I don't think
> this needs -stable.  If there's some worse impact, please tell us and
> we'll add that info to the changelog.

Hi Andrew, Muchun,

Thank you for the explanation. I am resending V3[1] to remove cc
-stable, and adding a comment to make the code easier to understand.

[1] https://lore.kernel.org/linux-mm/20261211064748.759170-1-vernon2gm@gmail.com/

--
Cheers,
Vernon
