Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117863;
	b=mb3s4/H4ysxD+dTEqmadfPRQRalNbzezTVmJHtLu8TlLhnOaw1o87ZFGulPbEbF+Qjrh
	 Nf1dIc3UzoxdNMj4pCodekGqK7Zfw453BrjbGAs1HvekCb+jP1nodH18WiW2LQwE98nRE
	 vS8MgmSGZyCy+KlDLS3cNI90mKsHfTB9kUaEcdGY+5nZ7NDGjdcjPePore4nLnKVe7taN
	 weFNTRlhBnDptDiB9ecXkHMk/YJzdgTEgJAhqM/FRVvEmYy082JIrPAWDUhlsTGYmmlAm
	 5tQprn/qSap2skriYWA6iBV3leRkhFi2AvjThgBzdd2l/tbLdEh5MKcxRATJLuWcAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
	b=MTyn9HZ5FMkBc3NCyy0CrsYxW3gQF/RvPK+fe0ecFg53VX8g/yoGeoiNTDxllU5WdUX+
	 qpWRctfLBq9rMtLDDC9g/aJOvvvLVX4lJBHGrAcmjlH1fIqkHCzSx/DaVUNWiaNp5+eaS
	 Xe1Dt6kOxF2JrK1B9dPb1Z4qyHuPdJCt13g8NztcRz0DVjLg1v4q+L4OlGCzbxGGUYMss
	 7Z0EzukILNcX01rNtCq9gdwgbzdVCFHQiospJSi0ioUYZDYa+tck5il0lCIf2icu6Tfmj
	 mQg2/gx0GMk5j06VNwwyKdkmEb4zQfnsqaoZ5KnRgkE5YLDMF3V2cXM/i0XwG1EXLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wr+dwuh4;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A76606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A76606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wr+dwuh4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50aaad19fbso329972666b.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117862; x=1798722662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
        b=Wr+dwuh44ZXW1iyrbx4nA5jd4pHFY5AiAyyi4pg7mgfYwj31a2Ea9XOapSbtzAMdAP
         oWU8sAgeNhl+3PzONaOX9UvnkCZGNfZbr5hBc7b8nOdK+GLH05pUEbJOqjHDVQnyJsH/
         7u5NniRfYoLCVy1Z+HwrerM+au/HpUNz/RthQMvVUv1yF0SQKLygE72g900tLaKRy22h
         /yt+TZAnLadqzZzjDnmAQz+0W9M9gI3sbHmclgnmk8mdIU8zGZjvqT4cEhLbGCJLW54O
         7bOdl9QXU7WC4kN9W2t86Vzx9QZj6w+NZ8NQHdUkc4nUHcX23isBL1+90fcIsQp86T2N
         mlQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117862; x=1798722662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
        b=doJnV860Viakjcs3hFsI795QSVYzfy4NOiX4f5rqWFOWvA3QsygneWzlQg6hEmYjvG
         DJoy92M9yGHfNBs6X25A0bffzSSZBhrdWksbKuI8NVpaiDecQDRNrS26WBBOCRfzRixy
         nxZG/cbD8DcmdMNCvmil1uq1xCL2cPQk/1xjJk9MNvJ+BV0Q2et7WiJE0WUdy2BsWqIC
         23jTOEhF4TDQ2KZDHBtAf1+uVoAEEDTySft/TRgAwke4wN7dWJkzHYQKZ3RAwSPZy9s9
         b3DMg/h4tLmgPSkjBOTAj9MJ1eYR2cZt1upFk/7xdiQMv3c1OR50revYAdGJ+iTD78VA
         qIqQ==
X-Forwarded-Encrypted: i=1; AL+hErF0bvY/TMqwwILLibBY9YrfJXZrtbsOQfi+GWvF+/DuVHMnFI78XgBm8/2+O5ds9Llha6BJniw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfUVfchmBkAOoQzq6VG1UM2cKmDgyiS73wG4aIwD0MWFWD54ER
	XRWxf/aMMK+SrRQanpUrYifjnZl4OftjS5qsIM+7kRpt+lYu4UEffL3L9Xicvw5Sx0s=
X-Gm-Gg: AZFdTZdFoS2mkP5Y6JFAN3qVt7k6k2CI6PWTcbwZkdYSsXUAf2pdG9mRoMw89auWTJN
	xZZSB4rjWG3FDUoXx5xlWUpYGk3bUZ2MZflZDNaru21bqn7a2f/sKEkvuS9yWQKWwzL2d3j5aol
	1Qw/f0eNnSSVjSlQ2LtBY0LHgggyNifDR1n7Dq/fowPOWOZnZtW/HimHseAwpvI8vScxmL8H+Qq
	wTgS+70Fn8hrZIXs2XBKKIMf6LgG+MA7N91hifhlHNxfsuw/OUII05kjCHr86Fz76GyUY5mNDks
	bWoEOeABAHHZkqxlymSChgDa1wsajofnhn8e9b32A4hv7DahCio9pVx7F8FQJBh05x1ZnEZ9QJQ
	wYJOYEz216+9QGpX0KKKuwNfC7wrlPwtURqa0QAQ7XtMPcix/ZXjct2xKT8tAcVd3E0/Ldqt7QS
	iCFQI7PlZrXlrQqBqD+Hy75WA2SwXJ/JRqWFFJAtXtWIKSJctHOgbnR2aZKtGUaCjrFTDhVCLAI
	5T42ZLuxHe16kxEh5usaW22nJ3G43bsA6Gtdu4CSQi+manmNPSOit5a3SFFhkN4z8vaOlqE6Jha
	4jAVKhUHfsW0NfOhMgxv5IxsAyZPw0MmHFMsXFNz4HB6se9WlbUCEovEa+7NIqqLEvbTPuI3edg
	6JuCNVczAm+plc1LmvX9AUGyY84O71R/IAnWJwn7o30+h2HHbVCI8N0KJA0vt1XC7KEPDX5FpKP
	EtjliroECLWxhicj8nbJw8Twy7AU6S
X-Received: by 2002:a17:907:3f0a:b0:c56:79cf:1b13 with SMTP id a640c23a62f3a-c59ea801fcfmr585992966b.14.1798117861548;
        Thu, 24 Dec 2026 05:11:01 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm13141531b3a.0.2026.12.24.05.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:11:00 -0800 (PST)
Message-ID: <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Date: Thu, 24 Dec 2026 14:10:53 +0100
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
Subject: Re: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
To: Junwoong Doh <jdoh.kernel@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 7:27 AM, Junwoong Doh wrote:
> queue_realm_cap_snaps() walks realm->inodes_with_caps and takes a reference
> to each inode with igrab(). That reference is kept in lastinode and dropped
> only on the next iteration or after the loop. However, if the capsnap
> allocation fails, the function returns from inside the loop without
> dropping it, so the inode stays pinned and can never be evicted.
> 
> Fix this by adding iput(lastinode) to the early return path taken when the
> capsnap allocation fails.
> 
> Cc: stable@vger.kernel.org
> Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
> Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
> ---
>   fs/ceph/snap.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 895968ab6a1f..177efb218075 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -749,6 +749,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
>   				pr_err_client(cl,
>   					"ENOMEM allocating ceph_cap_snap on %p\n",
>   					inode);
> +				iput(lastinode);
>   				return;
>   			}
>   		}

Hi Junwoong,

The fix is correct. I tested it with an injected capsnap allocation
failure on a KASAN + lockdep kernel. Without the patch, umount reports
"Busy inodes after unmount" and then hits the BUG in
generic_shutdown_super(). With the patch, umount is clean, including the
case where this iput() drops the last reference.

The same return has a second problem from 1ab36c9dfa01. It skips all
the remaining inodes in the realm, not only the one that failed, so the
snapshot gets their post-snapshot data. I wrote 'A' to six files and
left them dirty, took a snapshot, then overwrote the files with 'B'.
When the first allocation failed, all six files read 'B' in the
snapshot.

Continuing the loop fixes both problems and restores the behaviour
before 1ab36c9dfa01, where only the failed inode is affected (1/6 in
the same test):

			if (!capsnap) {
				pr_err_client(cl,
					"ENOMEM allocating ceph_cap_snap on %p\n",
					inode);
				spin_lock(&realm->inodes_with_caps_lock);
				continue;
			}

Could you fix this at the same time in this patch.


Thanks,
- Xiubo

