Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015894;
	b=rDGWy3+G3fZsxUj/bTuByt+zGXHK5iLmYJd4yzwR7TOFEL/JRb7M2gLH74aEXhX6ZY9P
	 se4PmR80Pz0ry0V9HdsXNn+khjauA5unn9n9cH1Um3OY8Eq4Q/dANE8uj/5jeQWFsRWRn
	 IgCq3xMnuLOOhvVPu8weK/vIHb0phhnZC4oKG4/dJS16TZuwxQ6O33QEQsF0wokZEiayu
	 fcYhTxoX3st381H4Pm3Ebo0e7QkO5cLiIiwsgy/QX9Y+3ZTd97qhrcySS8KgOV+RfRAg6
	 xK/DIie6W1JWYQmhRQ8kMgv9r0cUT9LK1J/mQLET0m3Tlwuzsg7G1D37f+f9UZjzLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X92tW7qeJZaOKd8p7T66QT36ShbA1goCKb2iz+atcNc=;
	b=ylzJmKfIK9TXW4TnRCoqyLvAX+7jK/N3yo2/OmSstPfOtVcgglaMhPLRhF8KbcMwfD02
	 mhEbI+FYC2ycH6g/3Wfo6vDR01HwDll8T9R2Y+vitTMLhH59RFwEbh0ULzDndHpXTa4ol
	 T8pmlhxWSAVnfB5bbI4TVGnqIu0Hb0cHjVSkILjapyj5ShHE8isJB0WwARA5IgcUGCHnu
	 EcKtnErozG9Q7uFimrUI+MPf/4sc2dFQNrBsjZo/oxz6Qr4faBwHZXT5uRZn0Tp5wRQvu
	 1XBvEH0wKnTuIeg6+AnkQllTDg1ymcBdftVP6P3lYEfgZJ5tPVARMhU564zkugcZM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Do/3v91A";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9344A606A335
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 05:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9344A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Do/3v91A
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15dd124bbe7so16406043c88.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 21:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015894; x=1796620694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X92tW7qeJZaOKd8p7T66QT36ShbA1goCKb2iz+atcNc=;
        b=Do/3v91A5Xkau+fKaGE2g2A3eq0otG63jEnEY+PXHMbcLJ4wbkFNwNC07qAH5MFFdf
         HhAeMGTtacZgaEB9+PfkXdFLqCFpGpIIZOZEiwDX/5/ua7+yFNwvRgCFOL2WLX1NQ+/a
         f0m0x3ne72wr9/Jxv54b47UcBp3i5vi8h7VVj02EYFgZ8EmH3y+BSLEbSQ5/VDP+Ec+r
         wy2OyesS2FDm6/j1p1WLjnWWU69v2TqcP+uGceZnlwq2/d8GirBlCDOs5/YzJGnSnxf/
         6sFvJ24vuHpUo3vbe4n5suq/8O56V7yznwELEdiSOErTWO3d3GUPDxZGCzKp0noviOiu
         tfYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015894; x=1796620694;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X92tW7qeJZaOKd8p7T66QT36ShbA1goCKb2iz+atcNc=;
        b=Zug3qYhSBY0zymDFdPPnZRCGckoKnsDWJXZAX6tTY9np4clX3vQ0vyqcjqIn1aeH8Q
         z+NTfPs6xEXnSHodFKhzJdvnWLS0gbjnftb/RJ5eyOelyKDk8y45l7vq2LBft6nJYQCb
         HYbVTui/0H4Jopo6suYoaMFc4AzSbeIp44G4FcUPISasJMjjlUs70kpPvT0+kZRpjj48
         AG+28omeqv/0B5IF6lHeD8J/yu40aWqWMLIS1fVTpx/5jb/NYBEcEydTYPYWW99CnJjO
         C/PBN6C9zA97SB4DUlR1e0ac5fvVqARlFMzYiPZRfAcUo6PK8trusRNnlMHhwpeLo+PQ
         uFzg==
X-Forwarded-Encrypted: i=1; AL+hErFHh8yXCXn+3TVCWRs43POIsnGQ8UpWUkBwa7KN4P7+7RAsW+U97sWnrsARULiTkaHSuA9jKaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KbH/L2foJTsSrtY209Wo2XnyNabXPhH85bAAt7VdqTark4T6W
	CYymNg7f8BJXM0T8d0I7we5vFhcfFJHO56aW1oFbozO8BZHivRQxreyO
X-Gm-Gg: AZFdTZfaWajG9JO5I8921iRVS6Ztluw62N4GucVT946tsbfB7jSVwAQ6aDJDlEC1bjd
	XgJnofiK9wTHUeP9+V9r/OKopw4kkvXh5at8cA162500ok52gkAAouQFujww72r5q2APJjo4p/2
	vvdH85OOyfcEJN0A1o88bcGfjB1gklA9WokH8jjo5tVafsEYGOyrDL27f5yV7JvjFiRZYYK1QcQ
	HlmX4c6s6vBfbKxm8ZpiVnZYHigCWzAnivk8IJcFqKZ7qcRgW2i1na108llW0lCzTGXNN/K0QNB
	Kml7KyIa+2NNulqPDfmWJYIlPy4mcYLJq65e+o60WV6CIo5KyX9KEREvuCC7pTFkbewIi6Xnglr
	aT8856Xv8PcGjojHMBtwk5dOFEnJRySS8XiXeQx/zGs6xUi1tmXkIt6ozeqsnyaecEklma5uaD/
	2tB1ouXqDEoEQygXBD567kJ1nT6X3iDPq+JBVUQnsmOBMcWwz7t/iowkXfDw/J1k4oOQ2bBQFjI
	CjgUnwkuHTeIOhAWV4T6yK7VOmcQ772MI10YVHwAjqQZdbEM0vTQUl0b9JshOndpT/xy2r7Y9my
	9QL3rYPZe0odu2i2Y2STHHg6Cu76Y7pUbu0vRe4yMCg6Z3GkRU0KVt/qjJMiQSePsX4Y5KZ3vwf
	/KP8evFMmMxZOyQ==
X-Received: by 2002:a05:7022:b0c8:b0:1b2:6855:998a with SMTP id a92af1059eb24-1b556911007mr27884452c88.34.1796015893645;
        Sun, 29 Nov 2026 21:18:13 -0800 (PST)
Received: from youngkk-vm.localdomain (67.216.200.102.16clouds.com. [67.216.200.102])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm74831029c88.8.2026.11.29.21.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:18:13 -0800 (PST)
From: Cheng Yongkang <teel4res@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] NFS: keep in-flight slots when shrinking the session slot table
Date: Sun, 29 Nov 2026 21:18:05 -0800
Message-Id: <20261130051805.3469379-1-teel4res@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1ea6f3606dc3c3caaed3e013a1a51a4b2c78d909.camel@kernel.org>
References: <20261026105215.1149970-1-teel4res@gmail.com> <1ea6f3606dc3c3caaed3e013a1a51a4b2c78d909.camel@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 2026-11-28 at 19:56 -0500, Trond Myklebust wrote:
> NACK. nfs4_reset_slot_table() is never called on a session table that
> is in use. It is called as part of the create_session workflow, and as
> part of the NFSv4.0 client initialisation.

The case I hit is the create_session workflow run from
nfs4_reset_session().  The drain there does not keep the table empty
until nfs4_proc_create_session() runs.  nfs4_drain_slot_tbl() returns
once highest_used_slotid is NFS4_NO_SLOT, but nfs4_setup_sequence() and
nfs41_assign_slot() still give slots to privileged RPCs while
NFS4_SLOT_TBL_DRAINING is set.  Since commit dfe1fe75e00e ("NFSv4: Fix
deadlock between nfs4_evict_inode() and nfs4_opendata_get_inode()"), the
DELEGRETURN sent from nfs4_evict_inode() is privileged once
nfs_igrab_and_active() fails, so it can take a slot after the drain:

  state manager                        inode eviction
  nfs4_reset_session()
    nfs4_begin_drain_session()
      table empty, returns
    nfs4_proc_destroy_session()
                                       nfs4_evict_inode()
                                         DELEGRETURN (privileged)
                                           nfs4_setup_sequence()
                                             takes slot 1
    nfs4_proc_create_session()
      server returns max_reqs = 1
      nfs4_setup_session_slot_tables()
        nfs4_realloc_slot_table()
          nfs4_reset_slot_table()
            nfs4_shrink_slot_table()
              kfree(slot 1)
                                       DELEGRETURN reply
                                         decode_sequence()
                                           reads the freed slot

I reproduced it on 7.3 with a test server that answers a GETATTR
compound with NFS4ERR_BADSESSION, delays the DESTROY_SESSION and
DELEGRETURN replies, and returns max_reqs = 1 instead of 4 in the new
session:

 BUG: KASAN: slab-use-after-free in decode_sequence+0xb3/0x690
 Read of size 8 at addr ... by task kworker/u8:1/13
 Workqueue: rpciod rpc_async_schedule
  decode_sequence+0xb3/0x690
  nfs4_xdr_dec_delegreturn+0x54/0x380
  call_decode+0x522/0x930
  __rpc_execute+0x520/0x1270
  rpc_async_schedule+0x52/0xa0
 Freed by task ...:
  kfree
  nfs4_realloc_slot_table+0x597
  nfs4_setup_session_slot_tables
  nfs4_proc_create_session
  nfs4_run_state_manager

The delays only widen the window.  RFC 8881 lets a server destroy a
session while fore channel requests are outstanding (section 18.37.3
only allows it to refuse for unanswered CB_COMPOUNDs), and lets it
change ca_maxrequests for the fore channel in CREATE_SESSION (section
18.36).

v2 keeps the slots that are still in use when the table is shrunk.  If
you would rather keep the privileged DELEGRETURN off the slot table
during a session reset, or wait for it before
nfs4_proc_create_session(), I can rework it that way.

Thanks,
Cheng
