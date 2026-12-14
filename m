Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246625;
	b=d4Mw1p9K5ua3J8lJAhHn0na81D+dAR4yha8PKzP2hQKMFsfGNJnJ6PVIp1sOlpAYP+Ma
	 nVHlJPtkdw2OVVbF8D9DGFc1/3BcFmn2L64pIQyGoAwf/uK4h/T3f5RTKOJmDckRRZq8b
	 doFCtuxfVpV2ETcpLxQ/ICetMj0jwYWsG13lPOIF3UHEU31SMpwvhlSPTD1W8VtN11Ohf
	 qvlUEXCXFer9mucuuBl9uSXlnBVK2oSzTUQ6j6sc8aprUhP32FeAbUwPHnuhr9TdCHDCg
	 iVPa0Pcg9idVdFC/5oT2qa18Crs67VLHoir0Vb0xOVjQazacI4KWb87YR4wbMWQzi5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
	b=4mHmOmAFRiSSjYZcHcK6VLtGViEWrSi/LyZf3eR1TgJAmNHB+ZAy5ZOLbWFJikY/hXbD
	 2dEmqhEHr8bxh/1wXpzNwb+3qfj8Fdb6RTvIVKM1v8A/SmOGZl+aVv1YkXw6ARIi8iZxq
	 AVFVLLEAs2NFHOU19OU0kz2tJdpmsGYC5QCVka+orpoavm3AuIPQLU59le1dcpfnlISCT
	 JExaiXdVeB5TulcmwJGTAg7rcOggEm+BQAuR+KkJQBL/DK55/pPxxjHybAYfXxOqzMdRJ
	 mXIIpxxvyfQkcq+mjt5CqJTFeg67sXpJdksk/7UGDG7bSdtBmNYsPbNij1mxEDmCDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1765D606B0E0
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1765D606B0E0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so3284729a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246621; x=1797851421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=YWx6lvAPPwauTv9A8CNfuvSMVyHLYkcFlKSYmwg26cWOOTkomBQd7CrsIT7G2xo+gN
         8cqdWjKqa/BzZpMt6JBOq/BI7OdQc8q+WtyJjMDhzbhmSW5acJkTs0FQdQ2slz8Onv8e
         XJ99bgWLeekozru4YGpxJWEGALPCW+SWOl9oZKLYrEENgWHnrBzzfaCT1yv4QKEvtU/7
         vVBI2cWj/PIM2ejqKWr5xkpugEJBewJAi7f1ER3jt6u4IeZcftnITZX7iRNxoisG69aF
         NKu8uTAUmsjFMWQZ0B0/lwRZJSbWdicLl9hL9Pf/gL/xWlxGMdgbyhm90esDikvZRpml
         v2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246621; x=1797851421;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=UPXQOe/6P2+p/k6Cd08QauU1JcGl4PsB4TvSEG6iRJiYucquuzlGdNSEz7KYUE3mrz
         6efqZTATFSGYXB5HTlZbF8FsteLJ9EH2Tlnce8BXfnz0M3s7RMEqhenHA08BYzcS+YV+
         hkRrrZD2ZsN/zVH4oqW7hS8Lf/qVY7svwN9qWafzSUxq9CO636JFrnD3nfb42ZOU0F5B
         VI9TkHB8liRi5xSbK/9O/E5H3DPNZzXur9T0xngLzFgKbxbBFsfLjnTlCB3prPBdL6Kq
         BCvqpSKqN0BKLevtiTktmFtNCaesZYr1BVVEX/75URiCrXNbBVGDcxtx02FKjG6ZBZ0l
         o9aQ==
X-Forwarded-Encrypted: i=1; AL+hErGn8CthBjuKeCkPOqDz2h9lDoeWqJoAodNEBHjWLOBlvcijD4KF5M0xA9dLQdicZre26WOkAV6IyUGTgaWX@vger.kernel.org
X-Gm-Message-State: AB4q+uEzNr3yAuG6GObqrtfvXiMjAPQ0dmd8IVFYj/HhzNbhjStSyVY1
	E/OcpUpJmXzFBxK2FKymw35F0Xg2knp3CFJQu2GppgjSDbQtEhLdEqieJfUByvsgVwk=
X-Gm-Gg: AZFdTZclb68ywvxGM+1RRVluXOg+ltWY3t/ZPrUjNOMgXmL1aES0E0cyquwnRC7w04t
	14hUXO9r1VcrMLg425EJDNXX9s+0ufhi0jWViDjYAgVdpcPmk/UKMcNFXlOXDiAmdgM1o3UIyGz
	Vcwxz2RJDgRlLny8/H9RSlTnon+2PyQdsZZT1tKZLEXWNOZVXZc502EyZU3CAGv+mziCMn7c6hY
	Na4Z6Vc+Sp1O5MWlMXdv/PUNi9eUhbWrvGif83wK9+W17CgYPqzMzc27T+kiNgJlVbzYxEHGPXy
	6MLP+ioNEMXufKdEzd08oOQM+AlPD6efEC0GJl4Drgw719L8iN0/3p8qTaYBzT72xhdQgVZzM23
	d1ORIiUSWxdy3XI6r70H74LO86nRNXZwRE0+wsutsJc6UwZLbg2qsD2KIhSzcM4GZmOAaIpPmHH
	phtiNLpY+do5UQ77OlniKCC46zNqjZpjqyDGydCP4BEzBZ+8kihHtZsgHr9Gz1xTTzXSPMmCV5I
	PFTiNC6nARnm663tP+DneoLYmBzrZHVVyjYE3b7ToFmuYXl1EedhbmMUGmEM3tR2d1JZTJJgU99
	DjwONP/j+zqEZpynwMK7jiQGRHDgXLWWoSYbAKWxpw==
X-Received: by 2002:a05:6402:1592:b0:6c6:e89e:ad1a with SMTP id 4fb4d7f45d1cf-6c6e89eaf9fmr547346a12.23.1797246621417;
        Mon, 14 Dec 2026 03:10:21 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f4fdsm1900157a12.22.2026.12.14.03.10.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:10:20 -0800 (PST)
Message-ID: <7f2b2857-66bd-465f-930c-89b16ca17c9d@linaro.org>
Date: Mon, 14 Dec 2026 11:10:16 +0000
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
Subject: Re: [PATCH 2/4] media: qcom: iris: Drop PD_FLAG_DEV_LINK_ON from OPP
 power domains
To: gollusciolorenzo@gmail.com,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <3kohBtzXggM9M9VMu1xoctc9V_FNvTZR20WLRI0lc9zrD2GxvXBrO7x8wa6qePWFl9XDuwnFQRtL4AQVJLKjwg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_init_power_domains() attaches the OPP power domains with
> PD_FLAG_DEV_LINK_ON, which passes DL_FLAG_RPM_ACTIVE to device_link_add()
> and immediately powers on the supplier domains (such as MMCX/MX) during
> probe.
> 
> iris_probe() never accesses VPU hardware and enables runtime PM with the
> device in RPM_SUSPENDED state. Because the device never transitions from
> active to suspended until a video device is opened and later closed, the
> OPP power domains remain active from boot and across s2idle.
> 
> Drop PD_FLAG_DEV_LINK_ON so the DL_FLAG_PM_RUNTIME device links keep the
> OPP power domains suspended until runtime PM resumes the Iris device.
> 
> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

