Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767953;
	b=4SxKdvBaS+37Bz8ySXLJ10gm5Gb61z/uZn95FAFh3ciICLKEaWPmkjRxdDjaZnRb3Zmk
	 1HsMkWaV7gn8iBgHg2D3tJy82Ez7rCwhCmy4qn0ABgMS6R3MfO35c7CQSfrLrTDTmdyLo
	 KjaTm4qol++GQEC/eomTaD3vmpIf0Ba0AtvNlygmD5e5Q6IgDwgHWl84iudlBxEdxx7Lq
	 Imb4v6qVjosZPahaMy5cOdgfqVx70+Vhkrb22Cmx7yZOoKCll5begnbSCxSs7o9Njg3/A
	 XgJc0c+DFGXJrcdQzLSf5F2jGgbQuP4g3vxAEgKIvNTHLLBavwS0zBoHZFsQDlEq9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
	b=q/Z01sEpb9oq60yv+iGuTjwWcosP57b2XXCjm3j/668ETjlMS+nhxhTwAQnuoY+t75e/
	 dh4nqpBBZGxTeargLgcbe86q9ZDLEtMWKBfJiPck7B8loati57sLi6m++sL3VXbaWxqqd
	 s6jQHLue+MxrYVblD/KuPkoh3PpjKwx1vUlUC2nFRZ3E0tR/14iOUWQeTjYmI8+oYEO1A
	 VVQBU6302g7bywIvyzSQM1IVKMYQhtMBHB3oGIFu6Qq+4Yt5t0h2I0aUKUTXnYV9UxyMf
	 wrest8FcQ5XrFSB3tiPJGL40xJx5mhPMNRRa3gyVc2Wqzxa9QNNBTnqksavIlcv9i5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU1v2yJP;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42558606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 01:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42558606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU1v2yJP
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94caa6bc4d1so1130493585a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 17:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798767952; x=1799372752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
        b=wU1v2yJPSTUPle/oX1ICm4XPmDUysLJbAbt9tk4H8gHcUnxHe2fK6auNklrD8efRVD
         6j9xLx/xm+NMG7AWBxkXiZJGAmQJ2OJNG53QcBP6vklRsX5/t1oxZWOlq/3PxflF24Hb
         8I4esGFRBLtPyAFRdz1cyYYBISjgq55to9q28lT2u+nsanqMjvY36h9sRjVyOYNHeqdf
         +s6pJ/nJL8U3eoa6aBt2T4xhV07/HP56SZjN57k9HLgCbDkFlAvoLfllRggAQgDjEvvd
         zArCJMrDEcF0sCQmAUnT4ICPFQRTFl7UpMmVOpOV0/gEtm5f2igsoXLEmrADGfMFHSph
         D02Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798767952; x=1799372752;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
        b=Z5gxvj2NXA7PMX9Y4CfW4JdMfdpxOwIXvc8frCwx1im3CS4RsmxBSutVLqeNrgjMdz
         /n7CZ2O6i1obYOvm/fPG2FqO3Fic215Afk17YV0KeoYjvfjmq5gUEvOgoVCAKsWLM43d
         ngKANr72gVs3S3vLq4n33aQuNvzob+FqkpZzjZvZlLiGMJi3lXrTN5XxTibZg92u+xt/
         jI+zAxrQeGyar7os7Ju4geYWnaKF6kFOyEiH36+8oqGaTFweJinutwVBe1lNdYbuiA8e
         yo7yeRq9puv08ujpy5LhOUDhiANTiZ6dI5SsoyejrHI2IR0S/v7C3h4efv/R29OVr4c8
         dKmA==
X-Forwarded-Encrypted: i=1; AL+hErGScFZjYHuJ/a54S2NIw5WpmPqgQDCsTlOumVnC6XpU5Rn4l7D0p3dYuCAKVVbPKdVLx/uxyYTCpHXkE2Jy@vger.kernel.org
X-Gm-Message-State: AB4q+uGNLmOCjblisl2m8NFQYjuACVa7MNWYktPFfbhMLHIhuKQTIcJk
	ChXWmrC3WjT6cQiMQShInEGEShe7ycTgUZ/GIONBCCHZ/BX6FlSMMMRd
X-Gm-Gg: AZFdTZcMaLVi6f5a7NwwKcZ/j2xKbe9HRZqDimVEP36n4PigRGPaMCJbmoWPT71zCi9
	U11gPeJiB3/sEJtpaYKlzlaLIKXusbH0xi/S9ueacjSQ5PhqZirDPffz+CrT/wW/nuVOLwrZ9E6
	x4tzCdue6/JlvNhZ+b7/vJOMyg2SzYIgk33RJKVcwGDjrVo6q0AeFe++8DJ0UA7t/vgsOmvUCBY
	sERKD5PJ7sX8JFgdCvq9fAIMs1RobDScSHcOGLTwYoTj0S7xnfF2S7uR873oP+AAkMhbt8NdYCU
	jRt67NyE0QXQxnRmBm7qHNIq2q+YmE4isIHiIfMfT8EqcdjUJUN1enapjtp3PyP/Hp6fYyZ+1nv
	pwcEGv1kGGyyY5usGEnNsS0HLv1epBApMEW2tlAJs195GJ+fBYOG73b4nxH+83+b+x4kamSMbmQ
	aw0jrLlt7UXizLNDPC70lyhZ0MjkNcymC4Gc7Q4JEA1rVV81yo5pYqz5CkrScOaxr6STa8YFpgX
	vTLamy/ONvYz00HprHVbBtm0oN+/IvHpIr9u006eWccg8M6tCCEzuLGribl/vQeoxjaBw6+gSp5
	DLz2wc41DgtmAsfJlVAuJlBspkmXQAarJaoUnA3CajWTPTNemFzGYcUPoZDvtLxIKzmZqlH9eRc
	+kwC4kwCq3kU0Fr3cSB+5MoeHht2hMMB1qQUH4kmWoeAlQg++Yh8jJC4b+nt7jseti7pVYgrSuL
	UGc0bFcNiX8mrweuOtbNUNPKTtC0+c0+S0H1o5eqJfqrXe/8LRLMgu
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id af79cd13be357-9562b5548f1mr6011571685a.27.1798767952152;
        Thu, 31 Dec 2026 17:45:52 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm2876436485a.21.2026.12.31.17.45.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 17:45:51 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <f9233949-f60b-4d7c-b193-441a410cf01e@gmail.com>
Date: Thu, 31 Dec 2026 20:45:19 -0500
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
 <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
 <VE1PR06MB70860622E0F44FCE258A62BB852FA@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <VE1PR06MB70860622E0F44FCE258A62BB852FA@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

> Could you reply to the message RAM patch with these numbers, and your
> Tested-by if you are happy with it?

Done, I replied there with the numbers and my Tested-by.

I have also proposed that patch, with you as the author, for the kernel
tree of Omamobile, the Linux distribution I run on this phone. It is
waiting for review there.

If you send a new version of it or of this series, I can test it on the
Galaxy S5 again.

Thanks for finding this bug, and Happy New Year!

Best regards,
Olivier
