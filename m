Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917207;
	b=bWWxcGmoPl0X1iHnelIQaS6sqNmekzreCy6oEqPk1hEKtj0vqBA2pph/iLBWR6/U3ddG
	 Y601QxRdHLWPJ9Zzlxgf0Kqyrl5nheCMNfuU4G+mBRjqmKK7EneEoBW4DbJWIkqksTGTX
	 /OFdYynLTiHMyeCOqgTZLC1Cg4s7uXGj4DIPZABu67btHqCba+H6hdmmzBPGxH+0zYcgF
	 E6h3zVG6LMPZ8PcEyYTwSCRzydP9dhrrxbitpPD9yhwLH1uAnFfhkRnfgbrMIRyt8zeN9
	 3EQ9cT7SNNaa4JP7+lLUjjl4XP3iQwALNLZJwSr8OLOMY/osQKU2od5o5LqKty0FriA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
	b=H0vUlPerNWxXMnDK5EZJa7/UHTIWqWIDe9TUBn5/P3a/dU3/lLbAW4ilTK0M7lui6dqj
	 7u4YfjIuo2JWYo9p1NNipnZJXzEdSPHp6FuHcS8gru5+G2dH/2N9QsJsGt8yYvh2RTDS0
	 A65AMSrzhzpye738+bqdtvfIkTf+947grsekC82UXPj9KroCbY4u9elDmIxw5TYHJaYC6
	 lIPtOY6JRuJlQNTqoulHDjdQC38EIPZee8p0XT0W4lQEEtM+HWjrR3fE0y8Lsl6Ja4C4Y
	 FhPEFDdGwT85tmQ4NRP2wGWbOGkecogrBp3todZoNjdO0H/+Z/lKRNixHexgyAcKjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B19B60A2634
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B19B60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3683088a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917206; x=1797522006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=vmoKS2pB78tETAF1sGwJH/FgzBKfXzq6Z9FYcFWh7HlASAdonKP2aLoujOj4Mw5HsO
         L4BQoDeUaA6OHPs4TeZ1mgNvHSTjNBBoNBwqerTypcEdsbbdmF3eYa+fjb8jo5eIQ3X2
         E/yeWG+diXmaFDB8AqFdjpdnh6WRYgnwUdhAJikaK7272QkDpNXiVCHBPmqm0boQgLYj
         FvECVRvCZQdnFaqiby2D/0lr+vSACp+ioek/q4eEBygGERiEotdfpcqIgC1Nvvsk01RI
         c2QIcHmrfEJQIG1CPvag6hRB3fzVwZWTQpxZAzocVuPErGpqm1GjB8HJ2JwROUJx5PeE
         5luw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917206; x=1797522006;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=unoP4WBQDdWIR1bYsSEBtEgPcamDmXUWURdqZpOVqH6Qa8o3DQeVE9zVQ+AJXR+J6u
         KE/7W77B1+LntIZDtq0bHDvj/naXK1jkKE4rKl5rt053Mz4d13bUih0CKzj8bVNT8Aj5
         Pa1fSxLMXZ5uh7HIxG39yYYH6UZFtq/nTVDKD5NYKu/PHyBlbnscIXPGSLaOils8NTxi
         ZZTB/FT1G6e46OtsxSlpEOVfCSZUGI0UWALpUZs8CUAqad35VwmSVW36G3UvCQMzOZz/
         2pI09Rbd7e1RXJda6XNi2/7PPd8sStz8W2WBSXRL1hXo71MZWm0IziQ9ZQAwyATx80Km
         qwow==
X-Gm-Message-State: AB4q+uGhJiuLALNsqMGje4Vlhf55FNByhWDapvDJuDI0VZSaB1Z/TGaU
	IoDo1NXfRiRW0JWykOkfZkaSJf/Qeqv6QvMBoDLf03hyIFESLCOz8mGr
X-Gm-Gg: AZFdTZc6+gICh6aN1cR4SEWgYfxsrlykdoEvRqJb2E3sCxhUZhPp473k6OxohpfTGj0
	71NIfCYolDIX0qYdSzIpkqpQxeUo2JZPHuRGQa4DsPG8GIpsYePFFzqXYi1GBP/nYIZOSHv6azA
	0XtsC2hH/ve7PnguDS0N0gUVJGU6ezTkVUlqeH675W3ulqffSu6eRP5+Lmwb9JMadBX5vmr2bTb
	8AUii6I6lfIVsOPhAJM+m3jm+Mq8LqtjY7P2juow3UdDpVaDGvo15ztCrYM0towIJICOVxq2OkA
	KCzV607EiEYA/YA66loyosEZmhgXQJKM+FOO+ilO19kO9oWNVwgOHrHySK2la2BMel8cwzIgRR1
	vV1j1N4QwqUT/bS59Iow8CPX7ek/vj+Nx/2U++cnzk8T1tjiLIFzJimWPdahJJOq8gynP/0W9PY
	Ht5M7Ttv1v/fHELzGHpRsD+syBU077kahId1Vh0Z5Vj8LTXK34cSYqggaX/acsyzmYUdyFPbvs7
	vdfDRZjcV95Gmm63iHVOml5C0WqDFLgqlnpFH5p8bYvysiA0LDXe7n9Od6Z8FQnrXRrj2nnbN6e
	bhlmaKDzhLjKO2d7JWrI0FSk9EvSRJg5wNZQVDJtl2vuvWkFpiKQYYPlhql6DQ==
X-Received: by 2002:a05:6402:1c1c:b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6be65e577c8mr3347296a12.36.1796917205458;
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Received: from [10.243.153.52] (m-37-0-165-148.cust.tele2.lt. [37.0.165.148])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm1810193a12.22.2026.12.10.07.40.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <1c9643b4-b5fc-4bc9-acdd-709358162375@gmail.com>
Date: Thu, 10 Dec 2026 17:40:02 +0200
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
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Erikas Bitovtas <erikas99876@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
 <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
From: Erikas Bitovtas <xerikasxx@gmail.com>
Content-Language: en-US
In-Reply-To: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 17:33, Konrad Dybcio wrote:
> On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
>> From: Vitalii Skorkin <nikroksm@mail.ru>
>>
>> Mark SC7180 as non-secure so user can run arbitrary programs in
>> non-secure contexts on it.
> 
> Have you tested that to work?
> 
> Konrad
I tested hexagonrpcd on Samsung Galaxy A72. Light and orientation report
correctly. The proximity sensor is virtual and doesn't seem to be reported.
I tried pointing the daemon to /dev/fastrpc-adsp-secure instead - didn't
work.
