Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468318;
	b=hWK0WqQSIeSlXsXAWdr/VYz5rJgmlqSFrC7yOBbhf8eJ4dp9OsZJ7/y+PqAGFarWNImd
	 zCHqDgZ9OLNFbgo/nNqaR576BP03tidaL9fGl/kPr/jNT378nxBt1NM/zTJt2kYEnIkJb
	 AIqszIUMHTVidqYZTSeD9w+OZKEDvgyuxkHc+QM9Z4Lbsc/WxkAErwQ83FW9iDZSPpEZ9
	 eFbQ+Uet+HQUrRzn66Zf1uxjYAyPOJls+NGilxtkwdcZA4nfishz3qaDqD1KF58YwM4Vn
	 RwijsRsECdCXJdUXd2UVTBmqN9OhShRbN4ba51fRs0wF2Ao4En6SH4MlmULlRg28nhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xcgf7Yb6foMXxQUDQdfKoUxzRVbvUpYdAOzWZj0INvk=;
	b=FEgVsgGVEEtXnHEp/8DAAtzOvXtlobfZHyXK5fP+I5VlRIG0Af3hFlbPeBHaol96icNN
	 U9VWZB9GZGuQvgmHtHmudNdvwvGr2yArlTer8l10uXye1N1Dw8Aef6ADcF1sbbwQKjroy
	 d2qzLbm9x4XMVmuT/O7ljoeqPCjuiJ979Z9w/aE+mYcqnHgMyD8anAqYJ6Tn74nHjYJV4
	 CMbqW5r3SbKObxwy1XJuQGlg7KtAOVI4QhADeElEhIEfuB5wx9sa9tGadPwFICR1Oj6z9
	 4GuMFx/gfvmn868wewgpehukQ79NpSfR9L55qTVdjbxpDyCB1oLVnL04Ac74IBYb4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TKiv5Shv;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D370E606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 10:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D370E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TKiv5Shv
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e3b22e971so879709f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 02:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796468316; x=1797073116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xcgf7Yb6foMXxQUDQdfKoUxzRVbvUpYdAOzWZj0INvk=;
        b=TKiv5ShvNGy4zCPa8g9t/lonD1RGoMpHoydStdA6MaW5mNTHPyWehRuXlY+43mpUlC
         iHyJDxmxu5xb4rWkcCYlptJ7pLoKbtr1/pOGebLnIEGZVjVZ0jU3czi0Inw1vR8+2Gvx
         70yh+pJ0b1k+R40hfhtBl/ULMzoNalS2Xzy9cq4DqqV8rMKoYZMc6foxcG1Yzzu5SMa6
         X/kgAE1Qu0mwzwetNsVKy4rIMrkEFYv0e4aifl4jyEhLpeOsjhcdxpVGJyylQANdTcD5
         O34nUsJaAL8ZmBdKiNWRzpmdbwdhKqMvseTnRVy0cFAKofmoavBkcZduWbEMpGDDqPO9
         mJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468316; x=1797073116;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcgf7Yb6foMXxQUDQdfKoUxzRVbvUpYdAOzWZj0INvk=;
        b=QffVzobULoJcw1Y1PfAA8asLermhrRBY1JtHRX2Ntob2GnNEJG0HFuMS5O1TnUA2Ih
         q+udKbrO7YmWa05ECoyjZ/BTW7xdR2Lu9VUEuuovpeWIizmYe5px3G3ebyhyU5Ci6ITG
         O5okimtFcPu5zmIu9I9bLCvXrkvmRfgsHttvPZprZaqFYfYNnlTBHzb9yqOej2dcyVaF
         app2YLkN5gqROekDTWB0IyALd5AQADrV2hKyYz8/T49cd0KnJW/nuQ2NORVNyuBQG1/S
         2BDHoW9Rwh+dBPL1I9kjY6cYMJz6oX6CtmvC3cIn1Qh8V+Abot24qqLjmdIBHTZGs5Sl
         12Pw==
X-Forwarded-Encrypted: i=1; AL+hErHD6gQdbM9RJQx6OcQ/QeNkbLTnJ3NR+Cvl4LgpBKfXG5o+esOdV5h3yVmlV18srJ6m/6sEQoI8yQSlJ18K@vger.kernel.org
X-Gm-Message-State: AB4q+uHjZyzDkGecZ/pebgmNV7am81FFZbpmy2T/T/ZUXGUjQ097LkOy
	/4bHnI+M8wI8YlLRYrw2JLKZnGRXahHwNh4O9brwpXYkhv5ymFbaoQkS8I6yESrro98=
X-Gm-Gg: AZFdTZdGaPjIwRowaOxIhaCEruzC+7/yZUQz/rsw5qLKHltEgT07rv/zohhhb9P6Xb1
	fTK5l4bkjdia/g4Tcbnx6DyjRHvdZIGwXdQeF+sDpb0QM6dKBafLmhxyMU7MnP7D+oRbgVqBumk
	ISUw6wdvYgBAaMed4irkEZonyHUzPVHDooVxUlpYbFLPPA5UsPFCksGl9dp2CPGZXDR4/xbGgyX
	rVWiKXQFrAM4eM4EnRD1bDJCiDOzFDWdz2KbyIbObPM7/gKHnv/o4MOsk4x8X48KwW7/zqaq95R
	8c6UrX/ktnqCH+MRNOA1zaCWavsuZvIY2gl3Um0O2ea8s3L03Ra2K3MJHtDD9y/hP9SinVk4jmj
	RudW57/wOQOQWjBlYbUZupXtpLruaNoSgbrzcZt+hPH2qCypW2bvsSQF+BtgzrM4TVG3uqPIJV7
	CrkOXE7opoXCMbq1lE5C984XaEH0+rT2mCySoAiJlnwMw3RsP2f3FY7UwKpwU2hg7mtsJEshRjU
	auyS+ia4u0+eVJuD5hSQNHUgE4m7WDvmBwkfZMP/mBwDBCCeW89ZpVA1rFRywBk6RbMUmB6D4Ac
	vSs0JIpp9RguutEZcxQpuAfhLcVNpoYGnWZbymPS
X-Received: by 2002:a05:6000:2907:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4d1e291c0ebmr8966889f8f.7.1796468315990;
        Sat, 05 Dec 2026 02:58:35 -0800 (PST)
Received: from [192.168.0.167] ([51.37.159.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm10939931f8f.51.2026.12.05.02.58.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 02:58:35 -0800 (PST)
Message-ID: <bb1afd91-5cb0-4d7a-8f71-ffd6b41bc7e9@linaro.org>
Date: Sat, 5 Dec 2026 10:58:33 +0000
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
Subject: Re: [PATCH] media: venus: prevent OF node refcount underflow after
 unload
To: Val Packett <val@packett.cool>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
 Stanimir Varbanov <stanimir.k.varbanov@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261205075529.450472-1-val@packett.cool>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261205075529.450472-1-val@packett.cool>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 07:55, Val Packett wrote:
> of_find_node_by_name calls of_node_put on the parent node, which results
> in a refcount underflow warning after the 2nd load-unload cycle:
> 
>      OF: ERROR: next of_node_put() on this node will result in a kobject warning 'refcount_t: underflow; use-after-free.'
> 
> Use of_get_child_by_name instead to prevent the underflow.
> 
> Fixes: 687bfbba5a1c ("media: venus: Add support for static video encoder/decoder declarations")
> Signed-off-by: Val Packett <val@packett.cool>
> ---
>   drivers/media/platform/qcom/venus/core.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
> index ad10d9746d1d..710dded3bef4 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -306,7 +306,7 @@ static int venus_add_video_core(struct venus_core *core, const char *node_name,
>   	if (!node_name)
>   		return 0;
>   
> -	enp = of_find_node_by_name(dev->of_node, node_name);
> +	enp = of_get_child_by_name(dev->of_node, node_name);
>   	if (enp) {
>   		of_node_put(enp);
>   		return 0;

https://lore.kernel.org/linux-media/20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz/


