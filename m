Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547906;
	b=uijXLaxWN80A/1/YN/cbOzkL6GFm57l4XIDK5HoCUMoCDN+XOlrz5L9MCtXyyC+aXQbW
	 hyVStxbFjdS1snoVRyaoddo+R7IwSfC5hFvq4GjS8ot8lHD5sVDK8KXfj5xydXSP4+qs9
	 AdN8O3ZdyFen1UOKGVaE6OqiIFfv15MCdZ7V/Asd4dW6f7Lmglc72LFwXXD78HScqfg0M
	 VONK105fHaij42cSBgwmXJJ4w+kCSefliS2H+SMugYUqNyyj0FAfYJntrdRIz5oYaNp5B
	 DSWMeTw6qZ/mH9lOHYoWvAzT/wPExJfLox7mMHueOKm7EyzwxcblhAqs/XYdEvuWr8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7A1dVfn65k/KW83K0hOQgJf8DbOCXEXkJuhLRLJ0xjY=;
	b=dSD4kJA0anIIQlRKFO/k3XUSFzIhBceZ/nye/IQFW+N429HCu6nXcZk9QhdzwtPBoHV+
	 BZWpjVzX+J+N02rDBXeY0wh7jVZfGO1S7Tn6hPlZcMCauEW94+kGukykhk6j3stHx9v+r
	 r1jyGVRZKwPZBhpNHvqbhJXfbvru4O+pZHJ0KZyo8athFD4sTHgj6FyeLwPpCHqUai5h/
	 Weh/V4+qZO0NJxDMmQc4Sx3CXqJzcj8MmgyxEJekDAOCOjpTGDWdCl9drwQFG1xMBh2E3
	 rCv26LbBWWoVpMPinXKPdRXmuIpYJIlDWBhggp8V6LDQQzGnK84+I7fAegVHRk5wogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aRkP3tv8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0529A606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0529A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aRkP3tv8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso4491529f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798547904; x=1799152704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7A1dVfn65k/KW83K0hOQgJf8DbOCXEXkJuhLRLJ0xjY=;
        b=aRkP3tv8fC7AGRXgn5x+9KTThdfj2+QtnNan43JZp3CNO0Wd+Kx8DtOunLzX8Fn9bL
         iDAUB15WyLp86vRdF9zYT63Ex1zbzRZfoe7GFyMcTVOyJi6R2/jIHo4B8iB4S60ibT5e
         ocs259xoF411rKDC11/DHEl41EMcvR+KgVDr6BGbXxAvBOj8fmFeGVvMcgv7LQcm7XH/
         TKNaRGYeq/UzksYupIohYKLFY6xg3oMmcADE9n6InayngvWG6iddeR2rU75pywxZyk8A
         aaK0f+du7Vl/ppRE5cxMtik1QVsGEC+wFMmYw+Ujcdi5E124dik+I2nWDdS8NDwlwcYa
         11Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547904; x=1799152704;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7A1dVfn65k/KW83K0hOQgJf8DbOCXEXkJuhLRLJ0xjY=;
        b=ymi/RipIqYnUipHFh1N+cZwtrJnRwAizM+xbUgMiX9ki/lXLapIs2Sf+t2xLos9uK0
         6SrduCJWb7vtZzuO76MjNx9uKjL6c7BMsZE4lAQBwmseeGokt0Ak7DH/mFEW0yeXnxUY
         mJGD1VhQR557+I59DE1fgsNMteCeR1OWBM1oNJmq/ZqvtNOsG47QB8nyXe9esn/Z1bfy
         jvIYmoOYd29wFyJpIf6MsFyH8HeJbhqBhbY4qNq1wIYDDpPth0Co92AQamguDly1CveK
         TzMArhwGz+0E6KZ/KGI7xoZ63SqWI4tDQVR2+MaoOOhb1sA84wos7REhLKSPkf2wBMoO
         yBOQ==
X-Forwarded-Encrypted: i=1; AL+hErEpFMO+ukZ9iqwHA00lKEJmTCE4NvmPiDjkN7azjLtjUuG1sADbp2toqEcuUpPsaBPGdjKnGtuizVptgMzQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFPF01fRDN5DAox+ky0qDxH/KGTgc0zNobebu1J7ca/piPwSYPo
	VngbJAYwn3aqoVgVwyIbnuXfUYnnLMAEcbDdvj5osAj6EO1uqNDAvo0LVD6wu3Y4Rv4=
X-Gm-Gg: AZFdTZexkqsWMZE97zCqmChEYoiUR6h2jMfTC0T7d/96g4c+XEBFkONBHc0y60CRg/Q
	Ya/UulPZwXdzvk95NsD1m02+v8XhTWwqAg4eG+7QIKJhGLb9AVw2oNFWdiJZNGQ88/k8dA2faV4
	ccnwpVRmvZ2qKUXZdXIvBp45btCyt55edXBRmIjR+tOy4xU3ngOqWozJxMq52t+AYS3rH/wuL4+
	DwTnELnjtCbTGOAZCkzNFUnIe8BvEm6CZ2QfC+1Az1ole47fc1lqk4qqJ5z501r81XKBQqYcStQ
	DaMrrx6PoM7N/zHsCZaioW62KIgK70lmQp+aQvICkwNZvWzXcA1Z+cxFx9Uh6QysRW8ZKb93AQ5
	ORZHzw996e6NzQ+U6w4atAsedMvXTEQ60y5cc1a/CVdyuDDNsz49P+WXZnIJYBr2QuTMidkmGls
	h8CbslHdZMsyL3tUzg31TfMtx/J9Fdal57tmlqxlZ/YjYf0WQsW1FHNnh9CkPTLjCAxRgGWzdoe
	9nRteg84RQQUaKoxez0mO4lr1uskm//31hFF5vjr671tsa9XVkm9Z1sDCRq+CKhiSu2l1PqFTzM
	uoCO32Sjia681R2pzNJ5JkQUEiF7oBvBVUPFBNYarhaEM5mtVc69MzUB9FhYgT3P
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id ffacd0b85a97d-4f1670aeed5mr13304974f8f.1.1798547904326;
        Tue, 29 Dec 2026 04:38:24 -0800 (PST)
Received: from [192.168.0.167] ([109.77.140.252])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm33033421f8f.5.2026.12.29.04.38.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:38:23 -0800 (PST)
Message-ID: <c8ea5159-e68f-48fa-90bb-25238070ef17@linaro.org>
Date: Tue, 29 Dec 2026 12:38:23 +0000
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
Subject: Re: [PATCH v5 3/5] usb: typec: qcom-pmic-typec: start the PD PHY
 before the port
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
 <20261228084245.50421-4-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261228084245.50421-4-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/12/2026 08:43, Vladislav Poplavskiy wrote:
> probe() enables the port interrupts before it starts the PD PHY. If a
> cable is already attached, TCPM can enable RX first and
> qcom_pmic_typec_pdphy_start() then resets the PHY under it.

The second sentence still doesn't make sense. The Type-C IRQs can fire 
and signal tcpm_vbus_change() or tcpm_cc_change() ? I mean that's the 
conclusion I draw from the code change but, that's not what the log says 
so..

> Start the PHY before enabling the port interrupts. Stop them in the
> reverse order.

---
bod
