Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773886;
	b=W51gN7lIqZWYX/hmU/R1vRprv+I7l7H2YLyBEqzCmkl8t1LcTN01WX/vQcEWZeAN96mk
	 4NSvWvlLuGP93QBN22vzWjTVo/bOexCTCS6KUEgYbkCFOLVxQBO83tZs478D0L3C3vEo/
	 jaSQcAYlbH93nKHDXmjqetKXL+VNhAovNMqW4fctWyUrgsQ/kw1aax0B3/UoqkxGz/wGG
	 my++/chXYNZxyMR5ebe/qrt5NC/artRb6/q4Obgm7JwoKXE98TNeF022XzhtEcAAlxExh
	 4O2HIgG0y2C3pW/aksfDpMEPIV7GR3o3Iivj9ApQnHy/o9J+LVMmN4TOEKhXG7Ey2Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
	b=GMsszrMix/wzeBlE7xOCdkIComfRaZckH+dlnYhNwVSaYR0BCx8q8/NMVCwYq2xkyLAK
	 Kjk+fuLTf1EY7pj8tNnaUXDDMqDqnPPpqciJOTecHmJDdNBroUfjUBEhhC0XbcuvfbCw3
	 UPkXgOwsmVXLRyrqRE2drTERdU7p70YQfFKjixNKCLjgTbpKVomZMQaRniptkAS8+ASY/
	 MZRv1/wZurrTe26Q7yQJgd9VK1tLkZjzmKh6ALEobhG0aOS5DkXv4I4z1Y3vkp8Yslgb4
	 D808c2aaa2dF5srF5DHp8AHtsT0W4oRI0HeqvNNKASuzRAkxfs/8iG9jJbZ3IvB5OMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hLxew5o3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBB5606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hLxew5o3
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so489010a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773884; cv=none;
        d=google.com; s=arc-20260327;
        b=c6Solm2PRaUo6MadBvEPZpEEetCiOEiV5ud+L+MC9cBfmDAn7E5EYwwHlTVhbklIgi
         roO0pX8bJkWDCiYisruQuxZIiOsT9wWqQsu9smgz2hT8iigefitT/OMN3ZHSrbT4aDOW
         +wtt3EzF5LRiguU4FyEesRooBYAmYGmJsFnVfsRDS3qPFZpWggZzSNRh88Hi/w196M16
         6W5DcMqKkfF4bh7O/B7weptGkmxREoUNC/JiUD9X3r3L9Bym4Lhk3K6ucVFAszWmxobY
         HEL4uJhwpt4jL20VwxHWAmNJEBJBBL0thatpbnD8Ah/20U6LkFxBtaVxJP/Zp/LQtiv1
         8u2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        fh=tjM6K3zyTb3rGx7HvizvW1SC/SC2qQtWtfdEPZkiicQ=;
        b=m2/TC5r6ts1R049vWeVhCDajHHg+oaO0y2B3Syh3HygxkMwHPpAtrHDii5ykI8Mu4q
         kPA/gfy3XXJ25td/87Stamr9bwbWG3cJj552b0QACurwxLZKkUAv639RGtJaGMeG91iA
         Ud8hiTeLgHfVIddFJ1tlwpL+9qubUKEzaTUpILhaz5BqKhTs0MPMVDNA39apqh1gDTwi
         rHxP+1g6Coqc5U4A3t0Apa7CtNoeEvQLvoBRRLwUbo/LDYOu8/PqIM0BXAryc9mMVXA6
         YbMEWQitO4sWPXioi4qbHyafhy74HiCxJ48XiM8O3RdNIJrPHtrok5A4sGqcI/qQBIN6
         lvHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773884; x=1797378684; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        b=hLxew5o3PbPGgKFEHKLdWf9kAPKuD3UBjf2UxxHTWOG2pvjSTcpkmZoqZ1mAQDCirK
         gky8JuVswVVBVZ/COAetmLUlYEsX6tZljB2K+uo80S5DuL6iWhj9yJeqH9eTOtZMBRng
         judX762PB6gQNUgfyfSjitWzZ9KLhNT9ibFmRi//REPh0w42iVQ5MrICltOzQN6SMQu1
         1t+RMHtDc2Y9rGoq5rZOCUlGjBDr/MlcsZtr/b4R3Pw3/h38osmuYnBPQclgJSiwe3LU
         BGS1EwD/HwPl/f1RMwZjs90rNQ4zXwxHK5j6Qe/H5osZnhLqEtCrvfnVNA/IHZAhw+oe
         4K/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773884; x=1797378684;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        b=bto4s3STQAHMLaj2lFj2OlYUfJLPYYf8yH2GO03NOqcE2qEU9kwicfhm4z6GgRdA2l
         Euw03zCrOIYWb2wUjVGpFF5eAOkIgT57by4+R5WBmpOYN92Jwde2MT7+r2PabF7zvjZY
         +Ryo2PACam01oDsjY+LzdNfk1sOO1VqF7o+8/3dM7YMXoEAc/xYaOdyx/pPvnrv+rPvo
         nc9wPDRoNRo+5jGAIdTwpUFW761NVLcnkW4DQCGetUwzOBt3gY1n+GOFKtWQAMp/M8Cn
         aAmQxdD06/GlPmhzK0HhGXe8WUdWZJHubBxu1y3Rlca73KtUkYbnl1D4LBcHB+9ckpmL
         XnSA==
X-Forwarded-Encrypted: i=1; AL+hErG8IPddhcoKk/zvJPtJqWKY/Kjz1DYwSEm9C2VqEjLxi7VrFN6oaX92haaCJ5OhQPGv1uyOXZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPXsB8P5A4jLmkRL7fbdKosTajI8rGXPpTSRmw7GOwhDCjWT2E
	k8RFkErNZ0zbHoamzWrPxYWldAxRi4R98064ym/8kZBF7i+ku79j4a7UNTHx6GTnzwaRdatb8GB
	YHS4ads+4y9KxmSYDpSKg0Jcn3/7MMqg4XKBpT95L7w==
X-Gm-Gg: AZFdTZfekSqP7e4vdvzc0KWi6jIe62i9/bky6rhdaMgZX7gwLczzb99+Pe6gDTgahFK
	GvVfuGTW7PSMgfxFexfeBFK3OGAQr62Ohri4AefhSpEMQT8MUkW14paQymspooLkfcPYcy77oZR
	wEnp9S+e9xvw7G6T3EDOxKRxPUpfy22sSJQ9uoiLpZWUqVCSVMrc26pAp477jypHgnXun1HJjBq
	BYHGpZiHvSZrZ84S3LVYo+6cB6Qa0/yGD2s4dM7DPJIB3QTfq3E7c16YKoGvPKmOYqQXw+7veDK
	Lb9QLyoorTPBPERUxWkLyGK3Q0jzRjGAjDUyAxUsdzdFBNHRA0aCWd4KA/mMMZEjjyB6pP+BoBl
	OJcR/gKLvQ++dp5wyOF2roHKuKrT4lJnX7Gb2poTPb5RrEf8XD8hOtXnXTXbm/v+kPJ0395ImeY
	HVQcwlpWnVmeZNW20wDGSHO+i/1Bmntzrf6psxsDTOCPSfxdd2
X-Received: by 2002:a05:6402:90d:b0:6bd:69a:6276 with SMTP id
 4fb4d7f45d1cf-6be5d5c6379mr476115a12.0.1796773883730; Tue, 08 Dec 2026
 15:51:23 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:51:13 +0100
X-Gm-Features: Aa3M54r0y2xmELvCLlM4NkvEC-pltnGwmtCCbnGMpjyhwNbcv4t_BrOeW9FbH3Y
Message-ID: <CAOJNxRLhP-367sxk1uuKyP5E=uZb7wMhmmC_Wtcsppn1bUxBGA@mail.gmail.com>
Subject: Re: [PATCH 0/8] libceph: fix receiving a reply that is revoked or
 finished elsewhere
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 00:03, Alex Ainscow via B4 Relay
<devnull+aainscow.uk.ibm.com@kernel.org> wrote:
>
> These patches fix what libceph does when the message a connection is
> receiving is revoked, because its request was cancelled by a killed
> reader, aborted, timed out or sent elsewhere, and when an OSD session's
> sparse read state is reset by someone other than the connection's
> worker.

Hi Alex,

Thanks for the series and for the detailed reproduction notes.  I went
through all 8 patches and re-ran most of the reproducers independently;
the per-patch results are in my replies to each patch.

In short:

  - patches 1, 3, 4, 6 and 7: reproduced on the base and fixed by the
    series;
  - patch 3: the stale in_sr_kvec also gives KASAN-reported *writes* of
    several KiB into the freed extent array, worth saying in its commit
    message;
  - patch 5: fixes your reproducer, but the handover state on struct
    ceph_msg races with a resend to another OSD (zhuyiming's report,
    reproduced here); a fix that keeps the state on the connection is
    in my reply to zhuyiming;
  - patches 2 and 8: windows not opened here, the changes look right.

None of the runs with the whole series, on crc, legacy and secure,
slow replies included, logged a BUG, KASAN, lockdep or WARNING line or
returned wrong data.

Thanks,
- Xiubo
