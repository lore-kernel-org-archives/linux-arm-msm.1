Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579513;
	b=EyRJc918BELF1EQ9C2FzjCe0wwEzTnWkX3pedUaDTs2cMp1IiLAZPmb2s5lHBi2j1Wvj
	 WWdjSdo8ZC+4GY8d3QxL/WpSlEQDGSaoEOg+FJ1162WzMVDwloh1/saZnLgupviYiLwlN
	 Nkis0EcKU/gEnRJXMZ/nffFM0RXVz9dfIiYerEX2OWSVbza93sZrRv10p6HZHV3kJZYS8
	 QJdKqQgZa35ElkTLsTOmZuIqDRLthhU5CZNoJuesyaP4BrvMmECawC+upeTFoDveRjl+6
	 UfMyDdiJcZV+fOhqsiLxmolDoE5Ms4MX5gLLotZZRzIco2R7Zz30/T1Jlw1MkIUuAqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
	b=pieiHx6VaBO0s8lS8reCztmkfWF4qlqRes+b6gQX80FOpeVY0EnO4fzbH7a5qGnhslgz
	 INmT+9aUzs1w4/Jk4qD1BSTKnCCsRPjw9g8ty4zIASBZJTBjHnBt4otP5Damlqh4KQiDu
	 CiCsa4X4j4kEIvqzrpMtNwyFQwQeJHo0n+ZDGDfdikxYPxaCA2+kjzwNd7nnRm+sXtQ54
	 q5oXBfPc6V9vf1Ipsbvp5AKS7iV2QlqE++iYyx5miLGzJwIO1IBJ2HMVcMvAXxB7936XJ
	 cKtsbJqR4BwfKFxDxZbS/bJInstYYZMqV7VPicsXyQNFpEZ9i+YlLMzZZAito5SyVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQqvraPl;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D24606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 21:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D24606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQqvraPl
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so41124885e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798579511; x=1799184311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=DQqvraPlA3LSBM7Y0oPNuuh8hkZfd5pAO98LgMenDzmGm/gE7KfzikVr8zhQ4X0RcB
         Uh8Iq6iiKeuNKm998ti6nt7L2F0SdeVjZlZm33+4rUsX1mCN0j4J5ISh9IvqZkpVT8n6
         N17cykGCeWssWUtJGyuUl0YsEFlbW7C2lH6xpyRKEXKfZ+/M2X+d32Rf9Czjutx3rV/E
         xYrrlMbgcO4JXcmAFkGVvwXLAbh3suiIUp+WdiS4wiFODiwsB2SPJfaY4uzMqLa/lahI
         99fF8VjO8WZfrLERoBrIUOUetZYNaqHbKdCE70oS1TJKfDtBP9vkbbie010OxQJGoCpe
         vfBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579511; x=1799184311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=0QKjva+rdMXmTYCw8OUQmDLIQN7pfStih7DnKrc17hJ244PqlN6uD8kPpXdJsHaunu
         pDQLO6Fz9NzAj6ud3jx8pAUnWYNgFz2ZeLGAaqgU72c8Fu8pHMY59fTQDyXzeB0L5RXD
         Ot6tDfLM5J5oo+9JYvgLfyqYU/RqBAxq9dxh1spHT/0wnba8zEH8xJHMGzeiqjAJveDG
         w7BobNd0hjpkrBTjcz2soVzGxbhZ/IpUlU03VndPNiNo2qPE9pq1s/Bn2eSzB8/xC+jQ
         wpV5wAI9RJ4nUmqPk91ShY2whAEHayUP4V12WovjvtoK4FXVb/wHNduBi9ZSGYWh0uLK
         /NDg==
X-Forwarded-Encrypted: i=1; AL+hErFH/IQHxeKZTrE6qnDNpQxGVsQ6GKJX14471+EfRY29PuHkio4zP93G8vvmHNg6Y1rZdKIJC34ovoXLSA2O@vger.kernel.org
X-Gm-Message-State: AB4q+uHd/JZiDzyZhlvieXeIJGk5d1UYm2b4JQlb1en13lUGmHflf2qN
	ezJBPNockMrlgmSmRpqf1f2EunQ4D6KHCUczmI0JQ2dBILhU9tW9lzwD
X-Gm-Gg: AZFdTZdFMDPyN0YBmdjh5A2Nndy+5ryHH8NNrgey5fwUh67xusSzL8jbLTBfQ5AfA9P
	54M9+XJ75IYGrf620kN3qkUmssiTxsZBl8ORxulb60D/P0mOerP5Ch9NVjCVQ98wZQHxQIArBZ4
	+Vjjv0XG9QvR8S6Dkc+m3/i8TgmUIdWJ7k5P/jJ78Pir30wfGw2qDLHcQTSwVSUgcxp6/3LHUAo
	UckZxKddYU+Z7kx2g8Ym+Kee/IaLD/OJZzB/sc527MfIrY/daQFehtyvpraY+6Ra/p2f4attsWQ
	nCia9mBFT4MEd6qgrCbXVxMLzm0E1pwoluKVXrjznPQjm9/ndKe8aFGr7fjM7RE2skEmHKwlBjQ
	iPZSQLSAwuc8QA/rpUv2XnFqaol2iK918rSE7qCbJvh4mNCO8nqKbssbJIFH7v+7KWTX0NzVmcG
	2SXWF9xP+pO/nO646ixGW7dSRBiKEC6iQsGJbRfvlJ4IoCsQhQjaG58kZQq/ni4GqYfDmIxUcbC
	Kqx2ACb/gOyIKO5TngY/8jmb808+evmQ9XpATO3ZgEgQXfdal++U7IXbcXcXsLtOIQvh2V+yEci
	K3AMzoakJMe/jFJzHKtCO03Qy5MneSyHo8cl/orF4hmP8g0IQf4MWBez3cUcTQ71sOGGci362pg
	QmPKRAXU+oOrcbqUo+DE=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr411899145e9.13.1798579511264;
        Tue, 29 Dec 2026 13:25:11 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm810063555e9.5.2026.12.29.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:25:10 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: sfsarfe@gmail.com
Cc: srini@kernel.org,
	broonie@kernel.org,
	linux-sound@vger.kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
Date: Tue, 29 Dec 2026 23:25:01 +0200
Message-ID: <20261229212501.383-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the report and for testing the changes one by one. That
commit is mine. I have no Q6ASM hardware, so it was only compile-tested,
and I can't reproduce this here.

> - New hardware pointer calculation only: playback stalls.

I may have an explanation for this case. Before the commit, the position
stopped one frame short of the queued data, so the buffer never looked
empty after an underrun. Now it does, and userspace can recover by
preparing the stream again. Without the queue_ptr reset, queue_ptr stays
ahead of the new appl_ptr. Both are unsigned, so this in q6asm_dai_ack()

	avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;

underflows, and the quotient becomes a large positive int on 32-bit. The
driver then keeps queuing writes until the SMD channel is full and
qcom_smd returns -EAGAIN (-11 in your log). The ALSA core then restores
the old appl_ptr, but queue_ptr is not rolled back, so the following
writes can fail the same way.

That does not explain what starts the stall on unmodified 7.3.11, where
prepare resets queue_ptr. Could you please send, from that kernel:

- Whether it prints the -11 error too, or only goes silent.
- The full dmesg from the start of playback.
- hw_params, sw_params and status from /proc/asound/card*/pcm*p/sub*/,
  with status read a few times after the sound stops.
- If CONFIG_SND_PCM_XRUN_DEBUG is enabled, a trace of the snd_pcm events
  (/sys/kernel/tracing/events/snd_pcm) from the start of playback until
  it stalls.
- Whether plain aplay on the hw device, without a sound server, stalls
  too.

If the -11 error is there, it would also help to print appl_ptr,
queue_ptr, avail_periods and i next to the "Error queuing playback
buffer" message in q6asm_dai_ack().

A link to your kernel source would be useful as well.

Thanks,
Vladyslav
