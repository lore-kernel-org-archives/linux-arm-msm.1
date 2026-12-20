Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783364;
	b=oKoPvxCnRNzfvDz9eQvfzkJkZI2lYPm29oWzqsz7fxnIRzyAUdlC6WWDsqYig6/svyrk
	 UUD+YkWWHVTDVS4z0mrk+ZKT+svOeMGooUzfN1Adq+ldalRZtryEEPBP2RuEf9GcQSaDO
	 0bmUSYQ9ZADniaxEgkqAZpQdtgsjTCjMKKWEVA/2wpJf7TbD7iqviUqU+RAEqLQxfS5oX
	 Q9LWd2vdmsZwuC8ssWlGwDRKbKwrMdgQroGzuWhXWngQiDNVaZzwbZjLxX9TjxzCAPVFW
	 VL7k7iHwFOWg3aGyMMrOzD7akqfy5qbldbbZBpCkQGk4dOwlKiDZn43U0285KUpfX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
	b=lFR7/VrOjisJqf7jJlrd6BDQzrwzC7o63ZlHD1KhgXXFkhomMSbu8YXSJsrZ0jL7jCQ4
	 TkmIxrxIY0tfkVAwZFYLs2TCj7F1zBd3+BzjRRc3bTbTrGc5lMMMkhENwTcIsT/A3GMMp
	 rf0DE4oUSPaUO3eCDK6YPyKGJS2DPETO+ft5g2aYZpHeOUjmGSOHRsavJ83rjJF3ovXRb
	 fbx2Hs8yyr4WVdkmIIxkViH9G3I7eIh1QeKLwPCDrAhnesOe6Nb3Vlb7yiLrUcfDL2MEE
	 IPyko3EOIGqg5XA8gBmY4y9UmlPUNEJxkrfVwE+cB87Ud/rtmugXQE7kNzfZ1WDS7Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfjo1gtG;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FED606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfjo1gtG
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so500371f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783363; x=1798388163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
        b=bfjo1gtGxOgkJ7/9+xBqt0D4MRM2l3m7+71ZOhfD301/sBAFXkvw7cEkJAfCWrKpiY
         JkKs03C2IC960SmVdk0hVLO48nfKo6m9E5V43bKli2sDPcrino15C7z/dTXEy5XH9U4d
         F9suvk3Iw3akYIbhRq8A0tSmPHIY38jyZNf/VKd98pwEv9HjBwzopxuBQdWIhrggAUvu
         QXEDm785bWo2IsvO6osDGU/zyKB+SD4akxUBD0orQwVAQ1ufE7EvRMajCL5ayM8N+Ike
         wAl/0jBt13kRTBnmQNv0Chb4dYL1YGMGbEIr0pJvw+TQp5ZB+zC9BifXFZU/LEWlGZ57
         VF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783363; x=1798388163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
        b=G8z+hWUTC2gJjQuMGrehD7EhTrSco+MmY2A7vpkcyWBE4kxLCAuSAtgfYRf4aR2ukc
         XKgVzMIz/i4j/fzfMrjdFbt896EP+qNQtGW5hhTPFvbIG8evxaPAI1e2/h5xJsBVvbV0
         jLJD9nKEEAplEUDWmSIaUPJIWfRiFPZVRfRK1cixpgceXpJ2S7GVtEcvgspdPuFVNJQJ
         n7rp+5mHNownjTXAnHsLoFgUeGTeyh9QyWC04MVho0EwRm0ursS/0kpnZyZ+j+TREpRk
         K5gZi634Gp15cDVdTc8eUBELKGGRY5JKYL0mVfvQwBuyxi/uFx+cff6yT0nsoRrJhlcS
         mvuQ==
X-Gm-Message-State: AB4q+uEHhtltxA1/azWgbSCnVTyavdN2kFCbQHARgAX8zDhOiOXqyDPl
	dOI8bNJTpeFS9yBdy28Zkn3jhVeJkWiCIM1UIdKWDL2EDXbBUGCuZrpTWPXCktro
X-Gm-Gg: AZFdTZda3NHr7Ff9WDATJclADz+rFNV5iWq0TuLSmkT5EZGFhj0nfGl9qiFastNlp89
	Uz+9TLyyEbKk8TJjsvMeqOBEt0U8+/bG1vr9+wFPFfvvLtLPeIxPK2VgT+Am23CgIkRDC2I6e7W
	DFhdy6xI88WcZMX5mzsyq6SEHkIMeYW4uxpoqHud0Mgx9Ho8JzbHEff+BePwuGq9A65tOnFFcZy
	Z1hWhWaEClPCmSxrwzbFKRR0r8KvcQtD/kmuj6P2/AApET0d7YLBJYvDTdyjIt5eQNCV28wnLN0
	9W+IOtqHotx0LI0q6jxvfFWikpr+E0fY1A5EyMe/SNFoFVXDcNCsVPRUhYkeU7Abp/IG9jMFuCd
	bpttpKIVcupZfMkZSdaHgK6bc8xpZpSoi39LqesAS8K935RzZ/JsMIm0iP/X434PVMiyAQzrN3/
	PCcc7jKNebpo+Qkkv+YRydEKpoy8QjRrrFMROyKj7R6Il+RMlAiKzh8A89yi7B/4Ub7TsvQdKlL
	kHnMvcSQn9S3ZGFu7q5DZFswe20FsZNcqx2K6Eox6Xo0FytAcSTnQufLlT41MFGk87P/TQhqEQQ
	VZml4EufQSF/Bkx8Gw6Hw5/t0FQ7LqcqSARUq6q6latiNXGu6jDFHQJw3Tg50UkSas6L7lyxDa/
	xWiEmVf8lyC43vxW2CMezTeX5te1rpSZHEOU=
X-Received: by 2002:a05:600c:3e16:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdb2539ea0mr81326775e9.1.1797783362737;
        Sun, 20 Dec 2026 08:16:02 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm4716853f8f.12.2026.12.20.08.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:16:02 -0800 (PST)
Message-ID: <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Date: Sun, 20 Dec 2026 18:16:01 +0200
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
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): all providers probe, and UFS,
USB, the BWMONs and the remoteprocs place their votes (visible in
interconnect_summary). The phone boots from UFS,suspends and resumes.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
