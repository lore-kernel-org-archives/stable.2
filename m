Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515449;
	b=axAB6P5cRrhFoYtGBLpsGka071atUu+ls0IDTqqGsC59OPLhgtA6QX5J2o2tlZaQWqKw
	 EPIxSfVT5HpRa4AzPpsXx/XY5eJ2F4ufu5pGSXa4U1P/HUrLph96y+uFQj2P5pxLo2rww
	 tG+rnknJke725v/IgiNa/S4uvcOfpce6c6WgjGfrtcsIn6lRfwcPKKZBFZopKs53d1r9d
	 TAe2XVSZJSWRWKoUVoZOFCW+FFFpAoT1Pc9aBMslHeLt6hosXPSa7KA7/Q9Q9X0/Ta6bS
	 J/ZSAkFvqwDNOL3yHjJMghvsQEcTp+VpGc3Ln2DLoEDeCxbesSc5j7cqPetouZLM0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
	b=xfrHKscgzShYhfNgd25kdeaLmTZ4s+haZv2zBRztu9Vro0PlIizaWpe6uy+xAD9CS24Q
	 7PxyMk4SDEZnZDnOhBiND1wynAAmcKyC0kkReFv1wG3At9pFF6LHojCR+7cbImcCHYYw/
	 CqSTxyLYigiPoO2njwm3bZRE9nGkd6SwerV3FdMHCemnp4VPOAKg50geyPV/Gy90EJ1I/
	 DGY/Om+BWji2VpZFxHgEBzbWr6OwmX1A5cU8iiii4k7SiplaNo9+i6lE3wISam1s9qyaO
	 rlgvfolb7kJ+7Fywxt5IaGzzBJtsbp+Q7GMv2bUPq7Fcr4FyTLoX8DetqBlKSxFDD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="Us/aBOIQ";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F6B606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 03:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F6B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Us/aBOIQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3665250f8f.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798515447; x=1799120247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
        b=Us/aBOIQAVo1h6d01/uD4OjtchJDTdFBuAzzkc94GoAQzaZT40L5Tcpjktc0wJ8wMs
         pY7AMaE+5vYmMm2vbFeKUhYvMQX2CMbT/dhvUqJTmfSSrPcnX8CQZyBpuAu/iUr2HuQB
         FIkUh2VxYpjxBeFI2xMideU059jlVdkbRYnLXIH+ZSIXQd+JyoSGYPFeBsbkUw7C1Bbx
         LSh4yaGFshWE79ILmOIzZaeU24dqNtH/6S2WcauKwCq7qESpE51VOfkS16dAPNhAk083
         NAeqZnE1KguJQ5LaSH6rZsgu1O4ExTsTlOqYU6517mNc7KdzEE5STL20MnUFuqFBQrBM
         QNjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515447; x=1799120247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
        b=RC/IRFmv5HrIjTo0mfE7iyflu7XiI2GyZv5JST258pTq8keXwk+/nDIf+fzQCAIbDi
         Y35ZoySXtB4DPE1KswzTHSAnVBlb3+ReXxLeGOqPRyotUPA1vGiaEKUBOsLQ8Hkf4YvV
         3BYu5Cxppc0jlz/TxP0pGk6aP+3m4wi1ZQEmu5t7H5lTDv6D8zcdWufwAZCYpOWA2peJ
         mt1GTv5ojvyIwG3pxFbF6K7Qp0UI8dNqZ9uyz33i1cPaRet3bul1KmUvUrfgJmAmL1+V
         266DDBIu3gaMdsYqQOhfs/u6lyTHz+O4m0wCTDlpanyv3HRKsCKnZ7C+VmjIYgiuFNjD
         Bvmg==
X-Forwarded-Encrypted: i=1; AL+hErHgVSXBNG6vIqAHFc5UVjdu5TUm4htn8IlwOUlOt+WV7KuEvbUGV4FjE1J5U5P/L0E54N8RphE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdwq1af5wnaKFkxJJ/IUBiShiHs1SqMLXz1TpIdYMk6thAcHdK
	75C0v8gEGnWMu4KiFGjjHY0TsZu3yxA9Aj8VgkGqgiaseifTSnYTrmQUSYbQYJqzaYk=
X-Gm-Gg: AZFdTZf3M4PNv/+sF370g9iQHmVwJ/Wni88SsYiroRviZqNyRIgotobmF/HhzdmJuo3
	hE+t/l0F7McgZUNFJozd6gj/hwPN1xztEtmGxrSUaPEgo8+bvD8/BzbPgMpl99opowSkCuMJhAD
	PBl64L0+pJOMJqm7Fh0bTWVDUBzztut3COGTepdvnqQ90CjO2MpmdS0H+nOmAJ5B7zbc6LDjogZ
	jC3DeUyZOcMDzPpvGefqZXXreSbIMkdjNWUuAkGBjrfR+MI778jwx92bFMrEG+wZ3P7ASoyWSnL
	p9OtUPmAvskeQiQbm2JD9+QdMBR9RfnitoTQ6C4lN5xyhrb6KknYSVkrjzbjXupXcH8eoxhVW4D
	HTTNOubfTxj1qB4Y3+HGEO4Djox5cEaC5IZJXED9iw8Hz8X025wOJcfYsTAIAnvaOB1Fag+7oZ2
	PvCBwM4PYjZNIu1atHRWQGGTmLWDsZ3Av5SHIw0I79dYx1vxxUR9aLrqJAqvrd0IX3PM6t1dBAj
	+VZTUXg15TypmPOuepyrDOL4Bzk9bsEpiIRKEPVkaC3j5nPnUelDCzoogKLJ6GgHktFK+kwf/1T
	beoajwLD9N/L4ThWylsaHNfF+GAgnY7BusKlKJNS0ETCIjHwp+VeRKVEPaHV8GLBYtg3vSRKHOG
	anUKxmnPIUQ27ayWheac6Jn8ZlvBTlaenJ0I2O5f1aK+dxrCnS2TQweb9QgZv/g1+JtQ+S7hhRr
	RPmfIq66Typkfp1PeBJhdxAmkZoQ==
X-Received: by 2002:a05:600c:37c8:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bdcf895613mr348944635e9.6.1798515446484;
        Mon, 28 Dec 2026 19:37:26 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm26006473a91.4.2026.12.28.19.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:37:25 -0800 (PST)
Message-ID: <725dfa82-f30b-49b6-8d70-ba368f8d1d8e@clyso.com>
Date: Tue, 29 Dec 2026 04:37:20 +0100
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
Subject: Re: [PATCH v2] ceph: fix early return in queue_realm_cap_snaps() if
 capsnap alloc fails
To: Junwoong Doh <jdoh.kernel@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Dec 25, 2026 at 11:47:06PM +0900, Junwoong Doh wrote:
 > Fix it by retaking the spinlock and continuing the loop instead of
 > returning. The reference is then dropped on the next iteration or after the
 > loop as usual, and only the inode with allocation failure is skipped, as
 > before the commit.

Hi Junwoong,

This version looks good to me.

I tested it on top of the testing branch with a KASAN + lockdep kernel,
making the ceph_cap_snap allocations fail with failslab. The test leaves
six files dirty with 'A', takes a snapshot and then overwrites them
with 'B'.

With one failed allocation at the start of the list, all six files read
'B' in the snapshot without the patch, and umount then hits "Busy inodes
after unmount" and the BUG in generic_shutdown_super(). With the patch
only the inode whose allocation failed is affected and umount is clean.

It is also clean when the allocation fails in the middle of the list,
at its end, or for every inode, when the iput() in or after the loop
drops the last reference, and in a snapshot create/delete stress with
30% of the allocations failing.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
