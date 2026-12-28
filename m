Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477589;
	b=Kp/SJBn2gqETJH8XDN0HXffc6CnafE8qWQYz29z3YNtGInNezRToPSoj6/JMoKGBRvO0
	 hY2Vpd0ZzO3Qvo166SQ1SSnV125xEnktJ/3svrFlEDJV+twt3xo7vcU92ZquYxpFDAhME
	 vbVa1ucpa0SpKvAQEGAE5KI6xfvw9TJJkm3vOZPEQ14Pqprp38MzJX/SKnQOkLJLAv1zG
	 6iv7uYHDCxGtWkgSuYDWkk/qwBiFDeIy8/3F3Cxv+WJD7KBRXO+qYcRlKcZfjWvTU8az7
	 iLatQFZhlIexy4EbDvlBCVatyFywsKkF/qrHFk7SvRvnf6mTcMtLYaWEubbPxtSvN6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
	b=4O09b19a2bTJYxOg4Dj+Fp7iH1QSBRsnjYggAyI8CLRMu3OM+ZWR7pZByhSl8h879Bbv
	 uT/IpcSL6/lwpS7bJmr35wy8yzy6ZDOlKWOM884HBN3UmY4Q2g+J70UK+tnVnJrWUFqPa
	 GF8neGbOX2Jc7RhC5jx1+kxGrwz9+jTZoj3WIwEthwoMZgXVjn8OpPs+mDPNucvmcOLKP
	 ge5R3yan71jrg07ZZ3ouFMyCBZpT31+OV9/OGe59bMBjeoyBCu9IOOSymQ+vOYEoL4akm
	 0HFeQ4o1Cr8lzvFDofkfg0/KP6cZV5KKuSXBkNzvoWC9KchYriouxgDI6KXcj5MgzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8eeYdlU;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C6D606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C6D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8eeYdlU
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9247e3a4c23so38842136d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477588; x=1799082388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
        b=k8eeYdlUclRXjFWoM4Hkkdly9nUmMDsbCpL/FZFk/S+RAZqGYl53mw03DwyrtA/uDW
         26qDlhdU81T4EjnE9K0fJsrf4gJQ1gk8cjuPqOgeAj1EmyPLjXYy+igO0GUTlXkm5Myx
         P8/5cYo1V/uPMoCIreFp+hmmszKHhesXD6QkYE2OBenaHfxvsaReEouKugitW0Jt7QmW
         /lEMcMI0S69xO0djeMMsBmQPwExpwfPEvuBgQwGfPn0zXsLNVkzXMJo/9pJOID4vuTe8
         DRHK+cXk17XN1jWYiGfVaqCl1hFk8AVcXGvJ+V+IzVcftRJR6bDm+CdYXHH5CebEHY7s
         HomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477588; x=1799082388;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
        b=Gfhoxm8IfWYOUdRuMyYcRo3KwPbklciugQ9XaIcfTB10MulsscZkcIY3iG+Bj4Yp7F
         Z5Jih4slwtrlpo6AvTqPPa36IAC0KWSrpwv2iCuyZblUwFHuCskJTdgk8OFtTTxb/Sih
         uhjyT+8PvR3Ex1klIjIM2kGvw8ZIb76mneI/ZzSDPhRVGPog6E19Gxcoulks/NwDPzQC
         C8Xb5lUSvvtbVCSuXTlOqhva/UTAVddiELs4nn5cEbkAlLxWnqZB4Q81v4yA8jxub1Xh
         FUPB+vNTNUdcXwNAz4swRNc7/+ZiVo2JB4Ky0ljv2zo/l0c+p4y0uM82sydivOz9Vm0z
         ASjQ==
X-Forwarded-Encrypted: i=1; AL+hErFdkU/EceaLEnNFci3gxJeYbKELBujuNkbb1gGBOLQz1ssv2Fq7pcJTo602KjEJSfZVRXMQjvcHR3Ke4IU5@vger.kernel.org
X-Gm-Message-State: AB4q+uEscQSOUVfy1qmcjXjkyiSPA0/C7ivw3ExkaZmqhIf9d9rWOacU
	NqpwiO/LkJMJAGkquGGVFJybyTy22bFu3JnSgfNlZG8MhKh+wAensefd
X-Gm-Gg: AZFdTZchJiehqz1oA2QYe2rxCau1NyLTkCzL9FKHFaqVB8sk7m0nwCHYgr2NCkNHnP9
	YygkvOqj7Kc65n4amtuO6R07yJ+9oNHpa9xUHdL1Etti0cpsTa2s5eZ2mikXn6SBLxilDR4DLtc
	jbuYDMl9y43xWvROXBuOjrG6MTj4fD9qYJwSVh/ZHD1TZ35VfG5SV2aUGg3HROmSheFx9Rnz1Dj
	uPR4etlawVKkPRxBdfYaiJVN+Sd6AiWwSFqUMc1o+Qo1Wov+v66wjnhQnhwydC3vikY9dV9bYd+
	Vl/afoy00ST+4UF3jsfi40xp9I5v3e0oWJW8njUI+HoTDkmDhoTiPO2b+fK5IWXA82erYOiDW3h
	CgiOJAEZtfxoPJiB3wnTrzLNGTsJUqW8Jpc3B6uc+2jLfE6h6oan3PX/v12PF++Sc6HvPMMQNBK
	FoxPGFUYXqPQB0gn02MyxV+XNuUGi3yOrFr7NNFXEH5imPmmNWiaZGzMWTu2GNG4AyfgPqCrA5z
	HblXuPZF8FMGFyxCmdDE71SdHfkw8WErebnHIQxDimOZGA2kWPWcFJpHTOrY5rWTKC3ohx2QgW5
	AxogG4KAhGvpa4iAj0fXNpBX4tv2CbpcDTIhE3dhIBow7F4nl0tgGuBX7MFyDhcON+BPerUuG7R
	Q2hvpgfQaaQKFfR/9MKkpElGFt8umZO7gTBbFKMhunaS/ToIfJ/6h+niRs3/2+xr2Y/pkD1DRKg
	fkpwAdyjPz2NWevYzqUmyyyOMxBHJSVMU4T4gHMFliSTJafoNIspqO
X-Received: by 2002:a05:6214:4009:b0:926:4a4b:a6d4 with SMTP id 6a1803df08f44-9264a4ba839mr358538306d6.48.1798477588209;
        Mon, 28 Dec 2026 09:06:28 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm123760656d6.38.2026.12.28.09.06.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 09:06:27 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Date: Mon, 28 Dec 2026 12:05:55 -0500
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
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
 <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

I tested the series on the Galaxy S5 (SM-G900W8, MSM8974Pro), backported
to 7.3.10 together with my bounce buffer patch and your RPM message RAM
patch. The kernel also has other local changes for this phone.

Restarts that came back:

  all of the above, without my send fix:  45 of 45
  all of the above, with my send fix:     30 of 30

There were no RPM timeouts in the logs. Earlier kernels with neither your
patches nor my send fix froze in 3 of 43 restarts.

So your patches may well fix my boot problem too, but 45 restarts are not
enough to be sure, and I did not test which patch makes the difference.

The modem is not running on this phone yet, so this only covers the RPM
channel, not the GPS stalls or the large packets of patch 4.

Best regards,
Olivier
