Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890385;
	b=E+3OYueVDOgvZoicPMb9ZwZ4dYURoEOHxNQc00a5j2Gld4KmRAAaczPQ2SCyRekimoV1
	 +lR9R/xf43Jm0s7ihpbs2i9pGlIPWprXvPEJBhAr/3k24qUPj1Ontw9o9JBK1MCS1n3oS
	 22eSl9aOdjl6koOMz1bwat5hDk99WBh+HomaEKRYWfOJ+5M7EclxN80CwnjI+US57/pKn
	 ow9hnIdQYZ6zexd44OqHxLQPAZ1DvBfMGYbWtvUeGEZL2q7gke6AH7/pyYhLQ4etUBEHg
	 dUi3l5Op4RN8ocubQsgJ+q7K5/xacCoA1DUV7XJl+j32pCrwSeAuZ4vdeJeGebZoGDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lqoiakvRu0E66i4udE+HeNy1ogQZ6Bjk0EW2Fid7PFI=;
	b=uXwqU+uD+JZtZs8c0chgcoVRtO2AT3spufEjvhYJonCQafmo3LcWpHbiWIW/RGRWOZPN
	 I0HtyOzJ6gNjGM2Gq1yK1+yVIWr4LdSB1xXy7wWggm4ZlGGnZILCvLPfyD07lsPIUjodE
	 1dlqRxpT25BBLKfg8X1m6B4MBDfmsBg2T8P/xhL8kleQf5nwmi8WTWZZTJ8lP1IHylLyh
	 NctC4TWQtdwbCU18KdEB39ZaDa3iUTqel0zz9Jp2NZT8Xfnax9FDzEe0RJ4dCHy5UZqa1
	 TR7SrLAZyeiEdel7/04DJFaSaUD+LtanQmzxXhKIujxAGS48+Hkdu0sBhtj1fDIRAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQWm169F;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1D8606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQWm169F
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efa726c156so15182f8f.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890383; x=1798495183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqoiakvRu0E66i4udE+HeNy1ogQZ6Bjk0EW2Fid7PFI=;
        b=xQWm169F99mLCKQqtm2jpR5R3VQHmSbPG42K710D6hdDLx6RqUkY5Ft0zm17s2rxBL
         7j2QKZtSyUDNYK6SXUvavtz7naBFdnyeWNePVxQ/a+XPFxjmPlnDeaECxSWAlfYJChFc
         Y/+jdKAzW2uWUSQ77XHE8lDLapObVuWpIZvqywMKmgbzcJm9OSbAu83jK74nQeeO08iX
         T5om/RrtfiuS/NcPSyrMAS6eErZ1ox0XqDU8y/hv2OiMDtGXTioxjoWG7aDnYuLjv0OJ
         kbSNBgCVZnuB1w4JBHUgoJfDv1IRE/G8vngmfgDT8bZbaVOl8v0tFkF7VrlEyftTo+Qk
         dVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890383; x=1798495183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqoiakvRu0E66i4udE+HeNy1ogQZ6Bjk0EW2Fid7PFI=;
        b=fRa47qNVNTNq1loR+7hdI3gIRFhuxsdrmr1Ei/h09aWWL+Ez3Ox7FgzPyqFcrh9n4v
         6bkQAwFgpM11WnNQ0EZz4Em+2vWvz7csAU9sUWfh8hejyxyybpCzCKl9eZSBDG9oXGFD
         D3cD/BmQcz54StdR1ImuvBY6FmyAyay3ve5c4XB4uag0w5579o8b39pHNNt3VHRj2FNO
         qFvg+6V6oR6nUszBmM1MHaNdSCSA9/Jt35tttf/gOSHaevISzKnhvISeTXHj+ryNECcc
         yiQx3DNnQx0Mz9elWJXf0hQSge9VoSy4vtRh3xY41rMCQ2npJSnMNtyaiMsCAXtxPPij
         XfQg==
X-Forwarded-Encrypted: i=1; AL+hErFCqX3rUJMNDmKylP38qYXdhP9ZassjPsSGYsqYeIyUSN7/y4wK46E/rcP/OvQTctWxcT5Pv0+kIIBHBSr4@vger.kernel.org
X-Gm-Message-State: AB4q+uF6dTIMhMEfaylUCGb/ibLmopQbErpyGRiSnKTzHmMHuFT7rtS0
	uvowN3UoxkUZDRNwaVck5zvdElv5dyf40AuwBDzT8GpO4fV+syw9mNwGojeRsA==
X-Gm-Gg: AZFdTZf163l8+3PancPEsuYt4Af9B4HdtgpP3NJbpBkXEYRovQrgjlE1oq/3rWTZtvt
	prLoPz5lF06ImSar8B0IpM8qWio1lztjxQbRGuvtEimFvBbngiNMSS4sANGsbHWM+e+mUQEUn/S
	24zLWtfnv9NOwIHEjXTDu2x/VEZbDWWavWWKWGpFTOTRyM2JX1QI3TePPWTNZyf36mL1iXwJuAv
	b8nzIM5euAvbqxUbz1K8QAvEcsBYTYbEXDZA8PZvA3/a0fMaVFoVBaewSBXuJEgLIghTb8TTxnQ
	C3/ac3fmZdV6AlRs4JZO13DYwyBeBMXyhjAqPfYnOx8zl7XvOKHQBxV5qI1/wipc362hviiN21A
	r9WjKmstE6F165QRxtQq0T9dujXR0qSG5iMq4qpKXYKWiULOMxvdpGe/bY9n2r+m8Vjgdb3QXDd
	iN7SLJANxm/iEx6NipV/+402/lc+0lNu9CzL5e9uKwkEswdNEddS2AQSiV3hteONadhNl+/YFC9
	aSyVSl49aAF1Z3P/78Ox9QjqZ6pGxFLNx4rHPshmPrpqY8AMNd7Nen6O+0nukeqaVP+SqPSv5zP
	3v2V3yfGZhlQmujch9+xiUjd/5n61/7SpYfkUeHLWZhvJuxdNXt/vsdMLqNPLSrDnEAQnyObdam
	/GtpfrOaLIxmc8/HXe2d80ghAAGPLaVorlA0=
X-Received: by 2002:a05:6000:26c1:b0:4ef:dfb5:d650 with SMTP id ffacd0b85a97d-4effbb95867mr68459f8f.2.1797890383205;
        Mon, 21 Dec 2026 13:59:43 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm265070f8f.41.2026.12.21.13.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:59:42 -0800 (PST)
Message-ID: <677752c3-6b9a-4c9e-a232-82d39c91be31@gmail.com>
Date: Mon, 21 Dec 2026 23:59:41 +0200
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
Subject: Re: [PATCH] power: supply: qcom_battmgr: Report charge capacity on
 SM8350 and SM8550
To: Sebastian Reichel <sre@kernel.org>, Bjorn Andersson
 <andersson@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261220-fix-battmgr-units-v1-1-91214a32205f@gmail.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261220-fix-battmgr-units-v1-1-91214a32205f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This duplicates an earlier patch by Alexandru Andrieș, which I missed:
https://lore.kernel.org/r/20261119-upstream-qcom-battmgr-fixes-v1-v1-1-ca83700c08c1@gmail.com

Please ignore this one. I replied there with my test result.
