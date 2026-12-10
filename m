Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911952;
	b=CS93inkAirn4LrGslXogdNczCvgZRGvNNg6ETMBw5oM5fsXtSK2SE6oK8Sw3f6gDTSPg
	 EdnakyctmB0PKSV3pMbKT9pkQV//plXES3MbVc2UFsMf9pQH83XGqvpuiqieXiHnUSVxQ
	 CqVAPlIcTiLQD8/RXGinRS8kmp5DmnWCQIhqnkhSopsCkrUAtNC4VDbCpXYx5S36I/H4e
	 QgKrlRErYRvFbK7fd9+c/Ueubuc+h6NdRpEOWqRuLbPUI0F5D0Vy2VjqnrPNHHheWnvLC
	 yGvRge9T4Z9mNQsoX1GQ30nZIB68ZfUpVhOuv9RuTLIueOXp5s/U6tCRXaa8vGwhKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=giyKzZiU3StBkCSfL8a6Yu4gdjE/4Iyi7vQmiXJR5tA=;
	b=k+qIv7LBvrmBgWgyPqSxJbbS5N9nCA/030L6m5fsDYrPKsA1sIq4+a6o4hsyRGD1m5FT
	 pwJe37bp5xVdn9/DalJmCmZX7v2eHzXgZFKhfrUXR08B/cKAUdepHm9h8W8KU/RW72Ak6
	 H3wg+6rIcb98A25yeANlNKqNEujYrHYHkzJcc5XLX95wm3XtpUeIBg+mGy0Ki89REJclM
	 NYaUy7SLOWa2OxJ/8j2hhGlhfQGJafMyOWhEVMksNAYJkYTLeRl+ob2gtomu4Gdtla++2
	 6qr/qlh/XTP0Bo0usqgG/s2aN28GrVkVKxukR8tjlKmQCQSDQxc3kL1dng4imRYN2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=W99Z0msr;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E09606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E09606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=W99Z0msr
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1783394c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796911950; x=1797516750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=giyKzZiU3StBkCSfL8a6Yu4gdjE/4Iyi7vQmiXJR5tA=;
        b=W99Z0msrYpOkDFeWGh9bxLWX5BvXV4oOvi/hUvxw1wvzj7fN79ZD/ivE0pVSVhyAC0
         ESsSh6n5yH1yQ8iTi8BeIA9xKfa7fk8vQfZzIk6FaHykRX2X2EH4quHLyomIlVqLGKeY
         5q4e1A8tTN2JMhFlzFR3vV58i9Zgt21vpti8d62gO2FFzsQCASIX7qM5ZYqqDX8xd+O8
         jxrhWGQVlxilmnvXKSEahFrSNsLzvZffwpW5nP09aPRNfCyDr5lT5+IwnsrB3dW7x/y/
         6vyO3JhitEEJ13gjWYMQVTkcNUzqc+Tc+ZTD3HR9gkJNi3XLiTFPGJ3YRCPgaAMZSj+B
         NOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911950; x=1797516750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giyKzZiU3StBkCSfL8a6Yu4gdjE/4Iyi7vQmiXJR5tA=;
        b=RD+NKNlZJHCOJsdV26jpaqQPxxYkpLWS9/TRthW0gPN1U29pJRPGYnXrpf2kXMnxNC
         yTokqgvMliPgTFU5KrtSJeNy0KPL1Ll6BuyWa9wfQc1kaD5WMPYI9tQ6Jq6Aewc/Vw0V
         O0KY+Z7Ye7ePqczEbqKIjKbJweH528TT1b27r9hPCnKqX6SZaRsVgXdX08hhkqwcG/s3
         Q6hjuNuKsuguOSaHpUhbEM3CBaAa+3ASK2Q6/P5kNvmINZ4Ir5Aebh9jJ7hFXHZVm7zk
         w9CrAxbsv3x+DaJB+B7vWnNqQ23V14X7/epUtnzdMLJ3Fi3hp34de16Ntc+ec5BACDcX
         iNMg==
X-Forwarded-Encrypted: i=1; AL+hErEYjKKZ6pH9wcPW+Kqqspd2oG0Skm8GXXNForuymawFCXFf7bbRdsH4e77j4LpKbTUMad1ly6ZUdPomepFx@vger.kernel.org
X-Gm-Message-State: APuU4Z9VHb+js2ROJSBvp4NLypReTB7S6uw1pYJNJgRyb4meemVbxqKJ
	xZX2juqVb8okmqaUwIcapiDUutTiiU7bsFsjMaBwaQXW7k7q2OhtyPOPeSmJmcsspEYj6syXuyO
	g7DO8s10=
X-Gm-Gg: AZFdTZdNsZPmNy4HLA5zrl8LLUCDuZDac2ObNWb8s3LyRXBj38kqOKvI7WxWsP7Nvh3
	BYQIrk4et4A8AtnH2aIkJagbnmj30oaTpH3+CVbMkaccpUQPu8BqyZoNG0ukaMGbN0iZnY/YylH
	8t4v7C6/Th90o+Y1YdS0XaxJXPQg6MxwqH9ZnpEYOalLUS8zwbI5Aha0J/kXtJxXJa07t4NSdLx
	llN+ucLXTsq4GORKpHRa6nYx+Grp69w3jBGPFRlbkrJjWJw0FB7DOp7sUuwnbA0s60ycFUzGt0W
	aRxLr7JI2GvF1t0WG6DeSp83U1bdmK4MpDbICkLt06ToAcg/ed6JxMdpkSkfSuKFARzXzAxLPGB
	5CLHpoahnUCMLgRf6pVG8THeLeF1pgEMQe6CD2CTosTYkF3OYSJPX7LOZdEHoGZCokC2mnzDwh9
	zjL7J2JpMYwRi98f6s9VDpWyIp+5rADUuqv0vZB3L6vQ517D7kFXBMlP126Pom3fDpqKu77KLaK
	67oaKvNdD67oAooAMp/+God2qLihzZq3H4emHGZZ82Xh6YfdDrDIpu4Q7SZVdHHMTk4wE1uWuLx
	XcJyvPgwuFVlYDapx0DNL0Fc6N0QS3p7hP9/hBvhOecXEYsLsm96zBkmNNU1rM9F3VIGjr51y6C
	+yoFiiqbQr5KVhRE3VCyNbbdjpOhTaqaQfUjx71ADJDzuc83k
X-Received: by 2002:a05:7022:6191:b0:1b2:4da6:bccd with SMTP id a92af1059eb24-1b5fe8c61ccmr7564407c88.34.1796911949805;
        Thu, 10 Dec 2026 06:12:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm18626342c88.7.2026.12.10.06.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:12:29 -0800 (PST)
Message-ID: <4e99b0c7-6725-4ab0-8785-a06ec939f16b@kernel.dk>
Date: Thu, 10 Dec 2026 07:12:28 -0700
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
Subject: Re: [PATCH] net: qrtr: tun: honor IOCB_NOWAIT on read
To: netdev-bot+sashiko@kernel.org
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk>
 <179690625141.3148.968764633799709319@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <179690625141.3148.968764633799709319@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 5:37 AM, netdev-bot+sashiko@kernel.org wrote:
>> diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
>> index 9726db31fc7ef..b4e3b1f824bd2 100644
>> --- a/net/qrtr/tun.c
>> +++ b/net/qrtr/tun.c
>> @@ -43,6 +43,7 @@ static int qrtr_tun_open(struct inode *inode, struct file *filp)
>>  	tun->ep.xmit = qrtr_tun_send;
>>  
>>  	filp->private_data = tun;
>> +	filp->f_mode |= FMODE_NOWAIT;
> 
> [Severity: Medium]
> 
> FMODE_NOWAIT applies to the whole file, so it covers writes as well as
> reads. Only the read path was changed to honour IOCB_NOWAIT. Can writes
> now block while IOCB_NOWAIT is set?
> 
> qrtr_tun_write_iter() does not check IOCB_NOWAIT and always does a
> GFP_KERNEL allocation:
> 
> net/qrtr/tun.c:qrtr_tun_write_iter() {
>     ...
> 	if (len > KMALLOC_MAX_SIZE)
> 		return -ENOMEM;
> 
> 	kbuf = kzalloc(len, GFP_KERNEL);
> 	if (!kbuf)
> 		return -ENOMEM;
>     ...
> }

No in-kernel path deals with the allocator side for nonblock/nowait.
It is something on my radar to fix for later, but it's way beyond the
scope of this simple fix and would require extensive surgery in many
places to be fool proof on that side. So no it's fine as-is, with the
patch supplied.

-- 
Jens Axboe
