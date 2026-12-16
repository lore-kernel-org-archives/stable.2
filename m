Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397254;
	b=SmHLQSlFOV5kQPa+Q8yTBQgg0NBpvmfPqS1jpcGGVQR9wS8EU0M2aCKLNGI/eFPUSlvg
	 jplbC5BP0Wk0vr7XuPcMXmUJmI3jMoCG7rEnYX/S7zBt/L2YslPNDurtlM/Og6Sq4/77V
	 B31gdOEvFxyjF3hYz77hwCE8zeaZi6I+WF2ZbcXnum+S6lwxPWDaEoTdYcltV0QpicDki
	 o7nyeCs4/jNIKj2hh1D6dJHUInjl0Eujyx6P96LZ4wFjQMkDbN1yGiLtNPX4V3/D48fOB
	 CzrAusinWwAZznULHQlVdf41F3XCHM3vng0uFf073+OsrwA3QVzhTVKQpLEfyEgD0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
	b=bqBmBYdmZ0HYKspaaUeHKsTnvCqHchWqLfAcjrr1cgjGEiXnKNSsNNR2uod7YkHw/IEN
	 /Hn6t74uBm0Rz7W2Alc8fIZ0YHSterh1/0UXV+sg5R+FKzHWr/CJRBN9DRHEw2bG16JPQ
	 mnESRj7H7tTpPvKQHqdrvaf0wSRLf3YDvk2U4hNA/RyRpfEaT6MLUgNE4xfDV02QE5XPr
	 g0eL7fpFAywVMwpyqc1wqsqS80JvGtbfcuYLUOF3mIKNR8N9xhBsI/1BDoK/iQxNahvzT
	 dRrOT7dKG97LwUnZFb5YmA/LQjMfXYNNicrfBo72/rEDqowqyZ9VKCRbfC1c3UAhF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gEoFIQ+;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90A8606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gEoFIQ+
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1085763a34.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397253; x=1798002053; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=0gEoFIQ++wFRlnTg2BEC3yy+X6+P26wiKgvecvARdVpvhEtf5vpZo3ugzjC/5ipeVT
         caN5uhpTGs/rzX94N/PtEQYLzcnqIDqR/DoNB1OP4U4VQVEGtFH4HBacxbNnbFduq/KH
         JpIsp2UP3sfZc1iCR6a/neQkibQueyqRCvbSH7q3PwxtirQ+yviWrNSjIsE/0MPKKJ4Z
         Krdf+2EYjicg+X7k2ms88SKEP5gJ88rZ5+Fqy2LNCaRv2HTrYSFQyeb05vyTrvOXg6x4
         DJ8lerIZrnCVew6LfbefEl9KCFJP1J+fyMBx8lc0uemRM0VZ/T0e4KrqVwQuU9a8k6m4
         qTzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397253; x=1798002053;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=Lse46JcSLDYLJ/WfY8goTELPQ+NvFqAy2QGjW+oEdXDiv2ik/NzqCYAgcYf1o3n5u3
         9qpLPiXtM46AwWEjsIqFhcbDMrH8kYFMdQo+Pp2lnhn0H5bcG5wLdprdGFMleVUmCdjc
         MNoIg/L1+d3FuL3KuQHYNt2C9uAY+5DaD47NJJ1/ebHdVnhJdjXQppB6sLKa14BOTKk9
         Qaqx9xlFnYnZWV+e8hNQQQxp2Wgs/dfbE2y58z72NsR1378OAen8ddHdivGnyw1Ie5qD
         vqr5ICfPk3GJ7VsKMSBZdJJ+HWze6z9O8lQvSKUGgoGZQf835WHmp6vEP7xSlmvi8+yj
         8FGg==
X-Forwarded-Encrypted: i=1; AL+hErEh2gBrT/r4/NhOIyH7+vZrh7Dwie+v/vyPXOhx6aHgW/j8LGzupIw+jCKEIwnLwWTTCj9brQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8ocvdAAErSdIJTQPqUCCg3wVMYnmsm+9Oy+CIA101ljJ5xQTe
	AvZoQZ6J9ahhEXlIuo0bDgLf+ArbMCLP+U/CWWAq1Tt8TsVjYb2KcJk0
X-Gm-Gg: AZFdTZelpAHZPsRGda3iHC9kGOZqODCes9Qyj8S1V+9e2KX0D9hgKWLgiEonNaQPz9p
	93Jr2kHdRMEGeBptVJSW+/qO3n5XT1gjvP3E3OWWp2izNyTZBSMOgtUY/2sADo+i3MVyu1Sx8vi
	wpRYOpgzLxh8TnqMcmhTDAQ1qoMLWerM8oyeskUDlIVDNV0+a8WaLeOarw/yTl81T+wm351g1Zn
	CiByrOB/GcYnMMX1mjAt44AC0Joeka9dfuDTzE6xgSGlPna22G7SaNXXZvHkoD7WHWs9SU+Yq+y
	taK1QCfIEc5fjSq84opnrNpSthQobfx6+yD+1Ftq3+A1XhrecrJ6HC1vmEyLEeq4u1wqPNRNohL
	/cW3rJOTuKuZtAoLs1PY5VmqLCQMMMvbwhM0NMBvBAkWEm410kDezuWKP7CLoUMmvN1vHbzNtmI
	fcnvDGYsTNMBbTOduDNDbCujqo4vHMups3HVZ8Gnkb5VJhp4P3l7d4MOBLVzne4PPlU/dXBExmZ
	3IDuSvrA7lQ1ZfaFoFC2opOQr6kPeECZ1yYh9bq1j886Hsxv1LjHVHwc8vuEqlAqRhoGq/Gl3Wg
	XHWggwPiwWZ7CA9aTO1fB7EKNFdHfqwFhdZMDziab2ZGBdq6MGwfoomNM41+HwhXJ32ihUeclcx
	74QdWuVTn55hRjgsUyZ8QRHJEBf2TP2wBIG9Qu3eyP+Yf9YaSfUNC4Ej04lqJZtpndZLsfRBtRF
	SRU/09dYMKD5gDhd+tNbBurX4WP4F/4Y7/p3XB
X-Received: by 2002:a05:6830:3483:b0:866:146c:ff85 with SMTP id 46e09a7af769-8661cf85450mr801942a34.25.1797397252831;
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm4405286a34.22.2026.12.15.21.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Date: Wed, 16 Dec 2026 06:00:45 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: =?iso-8859-1?Q?Fr=E9d=E9ric?= Nass <frederic.nass@clyso.com>
Cc: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>,
	linux-block@vger.kernel.org, regressions@lists.linux.dev,
	stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org,
	=?iso-8859-1?Q?Th=E9ophile?= Bastian <contact@tobast.fr>
Subject: Re: [REGRESSION] block: lseek()+read() on one block device is
 serialized across processes since c0e473a0d226
Message-ID: <ayIa_Vy0kAsRujRX@fedora-laptop>
References: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>

Hi Frédéric,

On Tue, Dec 15, 2026 at 11:40:08AM +0100, Frédéric Nass wrote:
> The lock looks like a leftover from the time block_llseek() open coded
> the f_pos update under i_mutex (before v3.11).

Yes, 5d48f3a2de56 ("block_dev: switch to fixed_size_llseek()") kept the
mutex when it removed the open coded update. I can reproduce the
regression on v7.4-rc6, and your diff fixes it.

The lock is not needed:

- the bdev inode size is written under bd_size_lock, and
  blkdev_read_iter() already reads it without i_rwsem
- generic_file_llseek_size() takes f_lock for SEEK_CUR, because bdev
  files have no FMODE_ATOMIC_POS
- llseek touches nothing that set_blocksize() changes

generic_file_llseek(), ext4, xfs and btrfs take no inode lock for
SEEK_SET/SEEK_CUR/SEEK_END either, and neither do the other
fixed_size_llseek() callers.

Please send it as a formal patch, following
Documentation/process/submitting-patches.rst:

- use git send-email or b4: the diff in this mail has its tabs replaced
  by spaces and does not apply
- add your Signed-off-by, Fixes: c0e473a0d226, Cc: stable, and
  Reported-by: for Théophile
- Cc Darrick and Christoph

With that:

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
Ming

