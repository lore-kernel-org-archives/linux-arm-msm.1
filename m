Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467834;
	b=QrE5tSv6UAKeiPI9xa8zr5J3RXIeYIHv3zi/DUFKoOIycjv++C+JHANqzkLqu4FADkHC
	 38VuNyoCOGdbrRUTX27t4FRayygamMc1P4ZsMIsKPF1IiMNQ809snkLmo7YnDVIT5Utb8
	 gPvLCV/f4ZpVxWWcyEl7UY/9GOPe4DMYYGg9QImhIQv5v1Itae6jSYhdb+hXKML6tco5I
	 qO+l3zay+Kg/V/ypBr/C9kvBUN/uJiCkOmnmQkIYVW9n5tvSJ8lG82EFW4hmd/hEm2fdG
	 OT1o1Hps6pion29XQgyodEDWIFh2X0QFDk2Q4YZFy/S56P251h9Q9yyBF5HhiiLkPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Om/GtWjpVUZIPTtqqPEfT0H2Q+QgMhglt4hXla1aUXY=;
	b=KwEgjJ3UhbSM6RJ2bzWfQ9iycNr1uSrMTiHXNSGDiQuxzonuwctO804J/Z+Epsp3BwGo
	 FmXUTP2PjhBgbEf/ykdCYzUNNE6WUVPNqg7vgoX+MPMfSJTUIdRM+CFw1rXzVyE5KAwW2
	 PO6/3OTzeWb6rl54I6Ng3Cm5/nPQJygYg6PIFB/vQr8lSfV7BjVE/8utAn9OExcSPLAXc
	 NuQsHTGfvNOo5Vfd5oAgHrdOuzuPCsq0UOrYVE99vBEr/sAyxNqR68t2JtzAm4ywvzqfT
	 3gXLHz+Crw+0CRFCMKaf1MrtXDH7W6QM6OvzYZ5eRvO5eieQWnJk9Je2qO8uYdo5v/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zYTkRqxS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A4F606A326
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A4F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zYTkRqxS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so410365eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797467833; x=1798072633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Om/GtWjpVUZIPTtqqPEfT0H2Q+QgMhglt4hXla1aUXY=;
        b=zYTkRqxSSN9EmWZgTGQ3hr4r04RN6OYkhsWv0B9047WnV9KZ89S5KAIJ2uXnb3my3M
         PDQSxSqpEdRIBkrxGd0PQJgtO3Y1MnH5xZPg3UBYUMXj07DPQDe1BzmvllscyS6dg0mh
         nZwKJbiQcs2iOC4Md0WxA703AGzP8nc2siSNKBwQN57krKBzMXi/58ReUzPbwrEPy7Pf
         RSD7kRt/9CMZ/+t97CVj9oW0gyik5dCF4kWcvHKIJhrUvxG3ATsEqURkQJyahmhbMGKm
         oeH03TEGRMkXLHRopc9Hd2U78gUTMnT4NI2GCBHQfs2qyItrw23udslEBHPDMZEYBTM0
         BEKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467833; x=1798072633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Om/GtWjpVUZIPTtqqPEfT0H2Q+QgMhglt4hXla1aUXY=;
        b=x+FKcgbMSyOmvCGoPkJf7LtfTZOk0ek4+lgf127LBcPTquEk2kZ+ubd3f3votaRt2q
         JvMxN344UdyXgq6tcmaYytDDArMSRZcicdLAkbZ50lO4hG1i9XGiPc690HBxBlgWk30C
         n1oETx8dqPhhTyQyV69BAp0cy7j1PHPdfYgK3fmaTo+ZdEBPusL/4NDpQeUC3FVzpHNl
         0J+BJPnuN067Akj9jcwmHt7XIQ1Z3TvDQ0UJ5Cm/6wl0qtTwtHClr27AcPTZH9KflW3d
         ViM8b6ByqwbCHD0LUBM67CeePi0RtDx7gSud2xJHLDEC5xH3jKuG6p49zfH9A1Tv3Id6
         DiTQ==
X-Gm-Message-State: AB4q+uEO2xktqd0T5LunIQtYLNP1gBhD+itEHLlVUaR0mugx1UAJ0h1N
	FDcVfmvInF/E4UlRlQlnLK7jZg8OWysAk+ksMV95+wAOfi0lR+NgsXX8PgGZPEr6WSQ=
X-Gm-Gg: AZFdTZfZdHmxNTheJq4otG7XHl/4Oy23R6sz6zy/82+M7qfUWUEUMOQBElUteixUCXy
	R3FCCdQMGl/hsoAlPtDIrB8i1+qKSSQaP+Z4tJJtrfMumBg/Vh0iuswTeqWHjTN+7VMmy1Y0cjG
	kABNgAEaxncaW8QKM/jLa86s+xyngiZXCe2jTbSaVe47tso697MFqUNOQlMZYfK9JIzwtvSa18p
	npha1B42QoDUOg0OtWNLlCohUX1Ct29EuwnsnbPaDfL3OmW8/v44AUC4KNsRvfV8nsE7pdYl6G0
	/TLP0Ye1xxbkuqNnrgAIhYsN+f/KUkhLNdeQvBmzc5Wrx8TKL6NFv0eUutpR/j/tRkzQ/JQbKQL
	JmV2ZK6Hcj0/wqFoEWhbiK/948uFxqfjsSYcKgwyrSteF7LHmKMk0lv//4VwgGbEDqDGg+ZYYps
	3WzohejtK7i6NgoEYtzUdQKhbOXHtMUTv8hAoSE5c0xlzKbtH9liwbSG3zi7hpr6KY/KRn+fYK2
	1PfhJz+PDRO8FGiH2n0p4usMqzThPoZfTD95KGxQ5NiYJlTGbcOdlbAnwNcksAg8ce9g1A8ojCf
	0DMlFD6h6dc0mtM4Dfi+vmq7etx+a+nND4wKwOolVdalyqvyKGvp605HTUryGYeqi83pF7bSURi
	vWWXYKTtVmPN1A37SopXx87/ECL3dW0fu1OqK2sk9IOcZtuy3Omhxtuo7GagqZ63J+xJXzKI=
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr23025eec.17.1797467832471;
        Wed, 16 Dec 2026 16:37:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm14873971eec.4.2026.12.16.16.37.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:37:11 -0800 (PST)
Message-ID: <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
Date: Wed, 16 Dec 2026 17:37:10 -0700
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
To: Willem de Bruijn <willemb@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <willemb.1fbaf954e4970@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <willemb.1fbaf954e4970@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 4:08 PM, Willem de Bruijn wrote:
> Jens Axboe wrote:
>> Hi,
>>
>> This makes the qrtr tun file usable for nonblocking IO that is asked
>> for per call, which is what io_uring and RWF_NOWAIT do, rather than
>> only with O_NONBLOCK set on the file.
>>
>> Patch 1 is a fix for an existing problem, poll never reports the file
>> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
>> for a read, and sets FMODE_NOWAIT.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
>> ---
>> Changes in v2:
>> - Add patch 1, report the file as writable in poll
>> - Note in the commit message that FMODE_NOWAIT covers writes as well,
>>   and why nothing is needed there (Sashiko)
>> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk
> 
> Patch 2 from v1 was already applied. Please resend patch 1 on its own.

I'm confused, the reply to this very thread was:

Here is the summary with links:
  - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
    (no matching commit)
  - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
    https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0

which I took to mean that patch 2/2 was applied from this thread, not
patch 1/2. Then I ask about patch 1/2, and you want it resent?!

-- 
Jens Axboe
