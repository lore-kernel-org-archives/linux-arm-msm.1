Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949163;
	b=1UT+r4oFvQ0KgdKT5yNxz/WBoyu436Evor1FPneE+YwQ9L8KJ6g5qvE9pRCJTjQXuXqE
	 DCpr9mD9SVzdz5BUkJ4TFzQBOwfOdRoOdP3RxySVryZHA2yN7AMSmQIs+i+D1N92URveQ
	 oAo8hpjBqxAfEscF8idVeNRPM4c2U+e0awWL1uWrPdOloYM0j7wcZEUESPsND1sQleyXM
	 3XCYsvkiyKN2zEcu7x6fUn3ooF5MX3Ftx8jn+jZllNI8UWJPgAtM0Z+GRY7DROuvnpiPe
	 xPCaTgyTC3A0tpJZoIHvPas1gNGTLZEMLM2okG67I8iYjbsEf/vAFZV9EC88CGDfn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
	b=X79xm+P34+7GW/0stGwWD6eOokrN7NzZM3s1dw7gXcKVF/HudJIbMvLlxBgf5VAqsQ+P
	 LBUTAUIARnjpvlZSPiLHYT90vdR5elz8kCB8qwCrmOp8r5cpFxyN072yMzZLXRShcTyeS
	 RWDMDyggBJU+onbbgePl8r9GaXv/VYcdaz7H7llC0wXXelD8VM7O7cMTSdXjQB9uWplc/
	 tP8+3nqJBhLQNAzFLlqSfkYyqEmOJdKGiscENN6kBvTiqtQHTYMNGFtUfwlm4ydC+PLY5
	 7ooSGdSoBwuuBlUHBIxoxfR3VW5cpiwos/tNrx6gPHZVoQZPNTbAYO3lT8PEF/IAPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD42606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso1124565e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949161; x=1797553961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=PpD9FoGxKCHZq4z29BL40a6UBBwQCEfl6iZZA3reGN1qUe0IV8OUq+eAOOV9qZpkq4
         fWapW2f8zcaxXapWi3wP2797iQKyYMQ4NoLFvZMTLZmfGgDH7oWCjS3ABldZQbs4TdVh
         jLb/NQGmaHGLrFEnpWmRC2zK9YHoXv5d2sgZwFVU0Us8iQ20qay5Um8OIG9yHX/nyNXD
         sgsJW9i7PC3nAN8alG1nckzrbKoj46t3wUB/eSrKcfzeXzw5/pegwR+APzJ+h3qXUe44
         /mR7mOzBm13V/Rw2inmAwsdU1BjQ/TlEF8nk+DCPgBKdydcNUPL0DIFRahowTNHJcaTL
         Ki3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949161; x=1797553961;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=Gc2IosTZPBv7MtY7bt68xxJPFSuacNSC+XAGycZOEQVdDu6gtSow/9jbN/yL7rkg+I
         3bfInNI5cQF75WF3jS3Z9qfVJYDyvo/0E8iSO8vkCzQ/JqPD/gKBE1Er3NlsRoR8mGXl
         KQddsILxT6QOiL+iCgM8sPzm3DrGclvEhoXOcj6iAcW/mVYFlmHtQQiMmDU6s+BRYlyB
         KmDSeKu6tvrI9LGuR5//Cgbe+FbTRbBXsCjTNlQCx7UBspeuCtNqE3Qs7yCnMSvallJC
         3mZymLguUjBw5ohYLk6i5klV7I1JeZ8hjkkjz0qG5/l3KNrgck03oPPI+R5ct22e/lRh
         DFog==
X-Forwarded-Encrypted: i=1; AL+hErFaDhRWnpftN/wa5a05l2mU2PLe/+g2WtCmFHalgTLlA2XWzfWdADxRQC7F7qxNoCv2RaqCS1JqiO+mz1GD@vger.kernel.org
X-Gm-Message-State: APuU4Z8yhEyqsjcD8Ebgf28jgghbFWYTo9feIq7YIJ7dQ8uiCjRECg4C
	T4+txnTONkGxQ7guax26423tix7iw2wzRAkT/na97BiBz0Gc7m8E2eSXa2aV1X6X6lE=
X-Gm-Gg: AZFdTZcEiHeKzM82jICubjbfeCTzAyaqLqORAnSLAy/TTbM0WrPKshbj7eOC39G/+Su
	6INmb++XAg+zIdCzbySekrCnQT3BwSlbgO6b/KUVc4YGEnKqZx5djcss1T02vMYew2NVeG8dRjb
	IU9t3dXYm5S+/Z8KoEFcS8YrVYAuN6jeTVY/C1fE/822NBiXUbzdNaGflzXgOrDwzwGXlceeF5b
	B1FnFJOchENzjCMGDSIuYL095N6HG3TsXqkjz5rUdgSKkJKJv5OourQlTu3z9kfngEQlfY3pdii
	n8htFVS6AFbL7iFjgqLQktOgOQTr4BZwZ7lIUD3z5EkozNvM/bMn043ZwYTGcQ/Elw9o3S6i1ov
	YB0Q+GY2cPKfcYMmuj9B4EQaqMP0b1YqQv4MtteUwqIp6FbYFn8ilpRbFjeLjmTkw6MZMtwDBG9
	YkD9dzz1w48ToSTkNSzBLySnqCTSZwA1s+1W2Jv/pvmvuAwjnK7alNaigS5oYKrIeZh/MlSkvDU
	EzGoxk6CjZ7bZi8pADIJLCkIjTm7hkavygBfUb1eaVO7BqyFTAHVIW0nEi1oF0edbmtrkL3vzAR
	63zUi1MRoF6hzDJe05eKiEOWnvtf6MD2RyEFYS3f
X-Received: by 2002:a05:600d:11a:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bc279fd684mr12080785e9.11.1796949160838;
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm13771185e9.0.2026.12.10.16.32.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Message-ID: <3f01185e-90d2-4dc7-8cd3-4db849a12a89@linaro.org>
Date: Fri, 11 Dec 2026 00:32:38 +0000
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
Subject: Re: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> Creating the m2m device and context returns an ERR_PTR() carrying the
> reason for the failure, but open replaces it with -EINVAL. User space
> therefore cannot tell an out-of-memory condition from an invalid
> request, and may treat a transient failure as a programming error.
> 
> Neither function returns NULL, so use IS_ERR() instead of
> IS_ERR_OR_NULL() and return the error from the pointer.
> 
> Cc: stable@vger.kernel.org
> Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
