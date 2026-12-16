Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462523;
	b=dwTtdEQR4bYqth81mQFWX37QEHyh9OgQ65f+clVW5A5S9kq3Mw0EkpIarTwcxtQQAAX/
	 lTUIkmZpKYQACIIZPSvX0Z5kzp9N4MwIlwU//SJi6l7SLhxmtAT7Ovf95vmfX4n6+x2I3
	 6Ygz1Emn1TATqK5SdtSuWH06uE1pumIrHF/3+kuZpz/Oi/W5TysHTXH2cUaP7xd06Kell
	 xP/c0p5n7/TUdvS9Mqcc0v0PL08CJ9NJ08hsUjcHjE/v6vMyDsO2gK9RFGOFrH4OdT1Xr
	 oc9I+uIloK+AYBa7ShhW66mrC7Svopjov9AuagkF7sbhelHAd3AlizKkKH6Wi8potJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=T1sy1MTWHRvRX8lWQkcmr7R78jNomi5A4se4RckCUSI=;
	b=n27OimeA8ZL2Hq0qkXZebBlrQWXfewO+ekrDQQhwIOOCj2AkYbRO4iOgC3qUOFB6lBWv
	 kflcOE49yNyR28eqax84NNXVtZRqypGg7UfSYvOSKOCUGyEHw/DfLB9UsuawrDQ9COnst
	 CEIrXpOuyuGxneFrt0t7gyLam/vjHBqcm+UT9CfMt+pnKWbTRhLQwOD1AkFqBs5rdDNTZ
	 PINQlImjU69wO9uJbOlZqjsf+CFKezr7PRW3+f1IIyE9aM0YWefK3TdI3NTBKurUD0kNy
	 Yhvu0dhrRqmjjWFZqCkucUpXWIYqnU4iUA9IHaDEPrq87FLTvnTuJ71cmZ8QM+VHg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fyTppHkv;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BEC606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fyTppHkv
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso42879385a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797462517; x=1798067317; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1sy1MTWHRvRX8lWQkcmr7R78jNomi5A4se4RckCUSI=;
        b=fyTppHkvEaeEC6U7LyrA5duEK2VyJ1eQa0fixarWn/gCTZFD0k+rH5IFfiDWfiIJBA
         rjbJhYjnivtTFA+hDLI7ipuGYbbiY+rwonTPbz2MR1l48mqB1z9KIBTpGr4zBD4fGd/Q
         AGuT9PeyiFnJVDz/ll82qUqnQkVx+/vDqpXKH1VOZDJtOCNpoTFke+yGYZd63NtulK1Y
         BAFQRQUIiTa/6+duv8qpkV/LdWqxe1l0r3TMnnffJxsnq0S69GD8r1X+uMf6ulO2j4Mf
         K6uCq97eUatXTwaQYVgXtHIp7rV8gmq21Ap1NBCpB9b/zLrhs1rzyt954KlTTrQDl6WR
         SLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462517; x=1798067317;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1sy1MTWHRvRX8lWQkcmr7R78jNomi5A4se4RckCUSI=;
        b=nDVXnhWp1+sLwWJjx1+XiIBlyOurQqSaU0GWvpzFiEsK1tWG/OMsLnAXltaNlypXMY
         FHk/T3WuypZOYwzIRlmYSpm4YVnx6OtFHAlEDlCrXUs+QW4ZSpe5waSFtM55/y2WQVUL
         fidgEGSyIAmqlpNrdBjZEDt4KupWBkzEh+MC+/EwXdJAxWy/RpMhvycrbBv7Lb29EVHb
         j9lv7zQjAabFJNmUs7ZtnHwcR6iVeakd/BkbWbeV1bLwfTovGbRU0HVua6RPEyUZ+4Tt
         s8iMnNq8NbWyhC+D5dm94dJeZobyqlPFe39EWchOaDpuFWCb59qRJ+pt5IxRQNsF8pwn
         RPPw==
X-Forwarded-Encrypted: i=1; AL+hErH5KNXVnAtu8Yy9kCKYezsGcc6Ngs2cvgUNESf48i00JnudhRVKC+GbxiDl5gvCtZLMggBPt9712Cy+ynyp@vger.kernel.org
X-Gm-Message-State: AB4q+uGiDTj3Nr8fyJXpj6OWSQK2BpfVMWo6yKzCr+tzgbRbxmB2Q9yo
	E5X17gktXVUAstszkIWYDdC3ppRCLPNf8GZ5vHDu+/BKfGzVYLrRw9lZWcH9g/wWYVZIeh4I+hH
	BQ37ePlwMiA==
X-Received: from qkjs2.prod.google.com ([2002:a05:620a:1202:b0:94c:a27:a657])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4556:b0:94c:8eb6:d52d
 with SMTP id af79cd13be357-94d7fc5ebe4mr682181285a.14.1797462517051; Wed, 16
 Dec 2026 15:08:37 -0800 (PST)
Date: Wed, 16 Dec 2026 18:08:36 -0500
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
Message-ID: <willemb.1fbaf954e4970@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
From: Willem de Bruijn <willemb@google.com>
To: Jens Axboe <axboe@kernel.dk>, Manivannan Sadhasivam <mani@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Jens Axboe wrote:
> Hi,
> 
> This makes the qrtr tun file usable for nonblocking IO that is asked
> for per call, which is what io_uring and RWF_NOWAIT do, rather than
> only with O_NONBLOCK set on the file.
> 
> Patch 1 is a fix for an existing problem, poll never reports the file
> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
> for a read, and sets FMODE_NOWAIT.
> 
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> ---
> Changes in v2:
> - Add patch 1, report the file as writable in poll
> - Note in the commit message that FMODE_NOWAIT covers writes as well,
>   and why nothing is needed there (Sashiko)
> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk

Patch 2 from v1 was already applied. Please resend patch 1 on its own.

pw-bot: cr
