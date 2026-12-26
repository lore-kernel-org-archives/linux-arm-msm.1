Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297767;
	b=VhophidD9blSBXvr9aAmZfqRRtuCWQp5w7vBMIRT3cnCqpR+KOvVp213ZrS7xjuZCw1I
	 uVmiakB8JjnswZH7h1X6VBQdAjVmrJKv3fh/pGb+fLBR+l397thmf+ExRWcdeZ4xzpk8U
	 9TDQBlnBnDQy7imIwcs8TJ5UsvqlYHHytDfKu7V3g/tnrLkiViKQrzoh54MYOYqBbTBxT
	 9tSKvInnXUv/ozVTgyGusBj05gO1vlNRRHOU7qIsu+RMMKkpCi/zqio5W+Je1CsrQ1Um9
	 f0DHR2qn2IdaDE5lpB4vsfqMJPfP7WHHSux8uid9SBY/wbTa/gJ54mgpqanJ9HYuiaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WD0GcGXaIoS7YyDbXZvkZuUgSAFBITXVuCd63HUmLVY=;
	b=KNMMccZip/ApkmgwSCUt9+9FHnSU42x8m2+R54D9SNhdQxPcILqzCA+cPDEw0WxmWMfk
	 +kBTuend7P3LKWAdG22zmRxIs6wi9as7x1WzgOYOXDoGwNG2mbreiaTRL7lqq4tDV0AYO
	 PoeoYgVt+hf9jvWq9LgghFmBnEAyvciaOAeVsnhBws4pqJ5UcbDbUdqEee5qcJe0Hqi2Q
	 otrcxXsLxW7zG9u1+ngwyVkhB4jnDqDnjtckyCXldUGOhJ9I+bLHRGxpU881ebLFE6gBE
	 L9P3Fb18tQEZ7cJ8WBVoA2Slw6iefeIxnvDafAwilT+pQOWyzzb8YmykwOlkLm4hJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m87F8oVj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813A1606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 15:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m87F8oVj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2995103f8f.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 07:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798297765; x=1798902565; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WD0GcGXaIoS7YyDbXZvkZuUgSAFBITXVuCd63HUmLVY=;
        b=m87F8oVjPba1TOjiC3I+9wnYWu3zXffXp5v5U0XGPbnvVDRhha144eRH7L0acN0jpG
         d3JQZ7jyXh/cVW0eoOWXsca8K86FVRuD7wZ7gVXYB8b//CCCo+JoDNqayxmO+USIO6Zp
         2y9YHOAakcAZY//PEgnvXlMVpFlMF4g1G05MjK1COIi59EUX1TJeYcLfEn41QnFUM1KB
         QBxaWR5AHZHyX6hT2XYCBX+J8kS6ijFQxjA8wWVF/J/NoZLHDG9zK+VBN+mGKReuU/Pg
         sFiku8ERJ39T30HRiaxn4pH6jvzFiaFV1kfFqRllUFrH1TFVrKTa6iq5AGxmMBsRzgBN
         HprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297765; x=1798902565;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WD0GcGXaIoS7YyDbXZvkZuUgSAFBITXVuCd63HUmLVY=;
        b=p972pQJ0JkXTT7k7gLpr5zApujB+SW7L1JI9AMIxhopptg8EP9UPQmpiF5ebNBFywt
         I/5r3qPsH19zytJfdzTcFwxVD1ybB3sP16aDvlo/O+NuZPnbrxSB+dzKnqA2BLraCZFP
         1crzvGkHrFbahUyWjdSnbhb3nS212F9cqEukQfxGtT9N1xrgK8XFojTul/hOe8kvM1sG
         TzRmJgR20eXWwqkmNDI7asuUFwXKUnK7GJvEiOtpp6Jt8yZx0Wou1e11iA7QtdbDmRv7
         VCLFALU2WoD/ph3DhUMdkn0VWlJYXYphDhyz8mP21+NOaVDDJyXS4ODzIX3BeBrhpSkM
         Ab7w==
X-Forwarded-Encrypted: i=1; AL+hErEts2oqFwvQjvkU0Ti/C3ScURmKogNpAuq6GNPs731ful1xeg+T9NMN9x3+jHZyp9p5C4+DcySolJabbXy6@vger.kernel.org
X-Gm-Message-State: AB4q+uFU2RIu8za6Qa5hSYNEeB6DIZzYRnvOaqXil9IZzkS/lfMVeqDc
	pU0HWBqSa+dgUKmQSJErn85TRL/y9QIpTgsRb1L+q/BwAWm6xTnBrReH
X-Gm-Gg: AZFdTZc36tDoYkYvtUqlPhD1mBzyfPAhspqMMaqCZxFxs2sagQh7UDrVBAueXFo07ej
	y4GnXvNo9bINxp1sSLDUO/zANb9PM0LPJP3iOYjjn3q01rMXRt3t7YflGKGjceMzh+P/P7tsdxC
	sh1ZgIxmz//kn+ZqoHPjd26P8+Swc76t0HXagD3M/CBnPv/Sc0yBlw6CZsEzcusYcLcf35LDSGk
	RM/TMr+u6MS0LW/Mju3CXEWNjkPJUE++3MbvPLV463TKLUcVDF+IafRogMf8gB96fe7s/yV+QHc
	1buKXm6nRJrBPB5k1gKIiv72E+n3jJQY616ys0Vk/+zHRguVH+Mpa3RH1dbiMziIv/5Rdme/h2Y
	bxgiCBBF3BhA8cULehMurZw+1Xvhtu0n83vQlKTDXpbVVkOZrZiAu7/UuaHLRYgbAhERAL2gbBY
	YQJmPtjGyyZOpHAxhMaG6OWjqRtGgVVJcJXRVGyB63WyuyONAbth4ZHJAFRq8Z6mWhEZEyekLTa
	2xSBXz4iVrzIxmbRZfsaHa5esXuIXz2v38DlUJOQvpWruWjpCdo0ru++8Xf3hhsURdRc2Rglusg
	GVpXojbsOp/WJ4UXzbEWKDZ2cI4mBldI4QhO8OoerIPWUSvq1XlYlBJatAw/PaISsysGbJuuAHh
	dCeHox3OUeZIy8L5yqWKp1OemRsKxezQXJo+Fmw==
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr231037235e9.33.1798297764767;
        Sat, 26 Dec 2026 07:09:24 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm47299302f8f.50.2026.12.26.07.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:09:23 -0800 (PST)
Message-ID: <7e0ec9acee5a403a8bc66bfec4cd64078a46e7b5.camel@gmail.com>
Subject: Re: [PATCH 0/2] ASoC: qcom: fix PCM streams on MSM8996
From: webholt@gmail.com
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Srinivas
 Kandagatla	 <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark
 Brown	 <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	 <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Date: Sat, 26 Dec 2026 15:09:21 +0000
In-Reply-To: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
References: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Dmitry,

I hit the same regression on a OnePlus 3T (MSM8996 Pro, stock ADSP
firmware) and was about to send a fix along the same lines, so I tested
yours instead.

Tested together with my not yet submitted OnePlus 3T sound changes.

With both patches, playback and capture work again: speaker, headphones
and microphone, in 16 and 24-bit.

Tested-by: Vladlen Grachev <webholt@gmail.com>
