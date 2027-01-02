Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873462;
	b=a5MqD/D6/BABydV3FTNTPmZHTl2sPgMxMXXzEAyYiYm050K+NAdaMsN2P0gl06Af5kW2
	 kUU5/WYLHseyOzvEq6Md165cTpivefHwFBnVIX/LDPnlfcUquL1kjAQiO8mYHIex02O7T
	 yzHDAEFjGl0puhLxTZhs1GWRczZzX4T7eZ6YmpUNt3tNtpdkDXwdJFjzcbgTCJEmjXnL5
	 BqGXIKFkAei8dCVuvlW8n2HNxQLYSnkWVgQX9SlocMCuJHzfEgSj7xWqPhcLduGcMNNSe
	 bKF6eZqNCmznppc9N37WRB0/Poa6nGLHrkzm9hv+p5Q39hDp2oM3VN5giKNM+Z/n/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2EsuDf/FAIqpW+3HkgLarKrjFWL/+7PiMCxcxd/otN8=;
	b=yCPlFdKZXjOwuYlMOn0JERhhkG0tGG+tg4kXp4Hlep96sfqTy/LdxdOdRQGOcZnRJN/K
	 TTD3vE4AXk1B1PZIIlU1UexNcCg5Tj6BPA/Z5OJZntVDLpoqSPfSe88MrBVbNkVx+hgYs
	 qPFWAIFYVtBPCtvK0AOxbi97eO1bguSS+aH6t84du0UQj9fCsQgl95q76Ldhd8vhC/uFL
	 H8Y86ZTtQXHoRU9wvzjGy6NAvWiR+R8zkKHYBR/LDEMbpoJOrsFqqqahbluweDghUu8Ju
	 VaVRbjjhzS+YjFR9rPutVWLQAjlv5krFxsjRVmg6b23Hb8Rt8nw4VsruKgu1SxfwO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkhGssRD;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56552606A683
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 07:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56552606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkhGssRD
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9266fa1334fso60479446d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 23:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873461; x=1799478261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EsuDf/FAIqpW+3HkgLarKrjFWL/+7PiMCxcxd/otN8=;
        b=BkhGssRDySzZO1NfQYQdZ8i/ufIdTCcO4UlFeAN8d34dgMvuSrPikL6S7qKrLoEdWE
         CI0AEfwGLulmszWGrFCUNT/b/VsoO+tENQiCxjyGT9oNcO0sJ7aiIok1OjFjIGE7Psuj
         BKdbTWv53TM8zkrwJdb3PoDDJ4PWffbw1mQJCrQIcrR/7h0axiXgzMlyvwICvvjp74JY
         mN18svrqISOSECLMSB3vBXpwRFWPTrERPns33t0+HYeaCx8F2BqGFEVitLwrCM7WqA8y
         +f2TyPkuhQIqcRlzaVa8oojxjwTBz962fJF28bX4VNhTygETY5OvD21Qb1KcGqiy/Zln
         yO7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873461; x=1799478261;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2EsuDf/FAIqpW+3HkgLarKrjFWL/+7PiMCxcxd/otN8=;
        b=iFUu2+X74onJnt0J7EuUzNYeaTKNMAFMITGPThptqQ/wZWhUPbqqHO7JHd/RaHUy/s
         T3eSuEp4RWYzqY7FXkdoP6pWFF9H9vVh2F43kZhJP9Qs1FfqFK1qjU7y0zQ9wh1paxkJ
         zwVK2cyW8m6Kskqhvu02SmxD6ccAN+NvPtl99K8pIIuRLi+JEL1NQb0gXIJrQbv3QSi0
         alH5TcJPxyHGEUwH8JsXlRjuAlasgEznlUnBR0yq5xVAal0sRbZum8wl0PMLk7c02mG7
         5wLwZGKQPaC+incC8eXfdNIcolBlTj+YyxnO241yzWOjpYoCufYtea4iOjje7BHMdP3I
         VXWQ==
X-Forwarded-Encrypted: i=1; AL+hErGC0P05MRrRl4KUl2T4i02r1oxC5Q44CFczOoeR30f6fwVDgBtJY4krauCJDlP46xRGE93KYbWbW72YC3kV@vger.kernel.org
X-Gm-Message-State: AB4q+uEdb14y7lDYvLMHUNqVrwcVBXXl0CjCwuy3AFXBvXtaXAmbezTF
	abBoqSNdjy7oyDOaT7CY86yfsM+I8IF7Bq4vrOvuvByvD28JlNaBpaoj
X-Gm-Gg: AZFdTZfbaP8x4KUCr06u5eMdMRmZS9f1RfWe9jXeP8jzfQ15w/zv7Hau/h2AVLLd9KP
	vmATVLkiCC+Hudl5WqPrf3aLK7NqE8+Q+Z9vOG0KA8yVYhPq69WM+UAOM4S666pqSkCWsVVBAhn
	LQz17mwfkRk/KuZHP9/+e3qmii+mJz9BfOOzEd0WX3mUXyG/2mil+V6OHJY56XRV5TDOlYxn/BZ
	5kqVzWq4t9/1m/jM2Grv6vEEN9jUTzNoXweOuL+cV++JDxUufr3BaZWxu3HTF2p2TBhOcedFGfQ
	T+NZOu5LUjD4F7YAVvRJpmpOaVCYkSfi/NC/QQGHabOQXVqMXUca8u8aiAXelfsSOFNSWCxd5as
	Yx/QMpJIbekIhuurziq0dQK6hT2cxxkv9vB2p6gUu8SZ/5xz5ur6A5dSgqtsKH1K5ZfGHxXfpO6
	+VMXR0j+F7eIV/ZL87DvgrUTQKCMOmKjjA+m0XC7fWuVUMvygjkmt3PT6mQkg68KFvHmAPeYVGQ
	nTv/X/VjPlFpcfoTk0o5oD3XqajEBiukjuXBzuYQEMlS3MvjOKKKReKrw0BGTUwO7tYt5Fj0lwB
	QnG6fy9OYXPq6tzv40iQ+v7WJxUXVtGyrPuP7VgT+3svfOmHIggcc1VzmkPXiSimSJ08p/rWQPW
	b016EmbsiTqZM24xkGdlolWWsjdxwjQcNSCYMM5q0VIG2C+7cUUeFZOhbYrtkv4/XN3gt8T+gfX
	UPgxXiVHJFz/FfVtgZAwFLUKRVILOViD/5ACwt0bsEIx/eqjQtDjo=
X-Received: by 2002:ad4:5aa2:0:b0:924:7a2a:e37b with SMTP id 6a1803df08f44-9249fcd0b21mr650177516d6.42.1798873461175;
        Fri, 01 Jan 2027 23:04:21 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm347184056d6.0.2027.01.01.23.04.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 23:04:20 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <00a64738-93fb-4724-8bc1-63d4f785fb6b@gmail.com>
Date: Sat, 2 Jan 2027 02:03:49 -0500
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
Subject: Re: [PATCH] interconnect: qcom: msm8974: Don't send RPM votes that
 are refused
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Georgi Djakov <djakov@kernel.org>, Brian Masney <bmasney@redhat.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
Content-Language: en-US
In-Reply-To: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

The same votes are refused on a Samsung Galaxy S5 (SM-G900W8,
MSM8974Pro), and this patch gets rid of all the errors there.

Without it, each start logs 16 lines, two for each of these:

  mas 2, 6, 8, 55, 56
  slv 16, 78, 79

With it there are none. The display, GPU, Wi-Fi and the bandwidth votes
of the other nodes still work.

I tested on 7.3-rc6 with your RPM message RAM and PNoC route patches,
version 3 of Dmitry's IOMMU series and my other local changes for this
phone. One of those also gives the CPUs a route, so mas_ampss_m0 was
voted on too.

Tested-by: Olivier Pinard <OlivierPinard92@gmail.com> # Samsung Galaxy S5

Best regards,
Olivier
