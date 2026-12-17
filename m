Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501039;
	b=r3tOAczI2Wl+UJqwDABpGUi0rMrQ4zTB4srCpYYYFdupICK4jlwB2knXsHtT97+nDrws
	 d/MQQCDbEKog5TYwDca/HQfM9v/mfixTeXZsq+YHqnmqmDMg9EBJZOnfh34zRivXz2Yi/
	 YeSlUmYIsgvWJjFzlAubJp61NCoFqwDlbtaP7HoUijsXl8hwhwG70JYkgV5G7g9U8GEYG
	 qlJNQusXdW/1FarafIP2YGbh0Iehepnzz41OTa7Ac2nocBrl5u6WWSreZyNij/XTUmgIl
	 fnTJ9AYO2CsKHK725Qysqy68ao1e0EcLS37t7JO7TTtDO3cm/iW+ZjK4zFKysJ4BJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501039;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
	b=UJfuqgSq5lMTVRvO3cTkPGHwBoMndTUVRm6IAg9qxhpqc9JJn1cVPffZM9DqBHiDj1Re
	 04xF2ZtjWxpMa+A01UgDrIbpeMOhN5YuyguA4Azaeqwp55MoX5zvBcsHNRWvw1roooj9N
	 v3zSFEBxt9LZA37XRXIJiyHQWnJxNRu/ua4PTRohkSLOzRvZv+PorM7RtXSxk0Q6LOQdR
	 HNInaAnQKNy0jxSXdRPCjVUdi2ShxSF0FFpR7GnAnGMfmG2J7ArU9aWtpMV3xEZQqV7TU
	 JTLpDt1nHEqkjKFXrY5aIbyHYxAeXVjHwoPJClGQz9ARgCJGXWupEZfOmNpq+MC5cRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNaAfhpk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYh8jroF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1796606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1796606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNaAfhpk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYh8jroF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797501037;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
	b=WNaAfhpk8Jp6XMOq2Ty5EEoWmGgC2MKQp+QhLHbEHeBhvTJcQQ7ZkWlKC/B9U5eszgEoNl
	mj/t0C7KA2+BmjSPewFd4FLcUmvcR/eLyvAHmVi3xwSrixJONRADUV1kZ8cLmWalXRIn4M
	V/AtdrZ5lp6OdN3iWPqZPIYJTnJO2H0=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-B1DXYpGXNp2wZqZ1f624cw-1; Thu, 17 Dec 2026 09:50:35 +0000
X-MC-Unique: B1DXYpGXNp2wZqZ1f624cw-1
X-Mimecast-MFC-AGG-ID: B1DXYpGXNp2wZqZ1f624cw_1797501035
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc2948c6a1so4119295e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797501034; x=1798105834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
        b=LYh8jroFnYbT3YnXd5uocb5KcbQtwSQ7D6Ubl4HYq6C24z2OK//7LNg8VEFq+qFiOi
         a6vvZKf1LLZXWlbtMcV2aPL5s6VgwY5f2JCImiF9aMLlE0gqR9HJ2WtAlw4ieEG12Rq7
         gh2M3rxT6Dhuq9c/GXO+QKnxBnmz4Bxw+6i3lKIuYGJPbYMAha822JfpV2FTc6iIyi3j
         nLUJKEsmlgohxUyOTa0P9T8+bmxPChkfXlhs0v8kQ8720k6m9Z85ebkWjWEKrkinR2Wm
         YOdmhwQyTeDm62Fm0fVyXYitYizQO296lOt+oreZ0U/BhDsObirbnCzj873bO0tWj+HW
         NIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501034; x=1798105834;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
        b=jXdj8tK3nYZdwWlNiH8+B0Jao2QpReZ6pujliC53s8GWZC5eRthQcQ2SBlDW3i9hi3
         1SwWJoOwPp+tuqKZpThLME/wXVNxN4N4MfR3ycPzTjugvEz/x21Qqyi/rjlD3GsSCYTZ
         vo0hiQqXtlf01ZEd41ZrdteiTR+dClc8ALbubb8GV4H9HEIndaKfOB0nHBOTPXU6Hphb
         vzOPfLiItm+3zeK8M4+nvHFlRryWRUiaZqHz/pnjp7VGX1f8QHL9jcweumfHHj9NZ+4L
         hfkKWyhVx/Fk4tbZNqGU4r4mwDOUpDmf8E3NW/XyriE+3o4atCRkQH+H5mUzz2IP2vlc
         /oeg==
X-Forwarded-Encrypted: i=1; AL+hErEqDPq1BDsqTmfE0hUizRpalbk96YTUiLokYrHhs5aLYxOiH7jGbCs7ACw6pbVX2ZWV5JEtZv/skuR05c7A@vger.kernel.org
X-Gm-Message-State: AB4q+uEPv8mrorKMmD4I6kt9nX4XWv5wnGKN3+Tw97LpKtv2eP7wDOJQ
	Mg5nCiNPWVk1LUtz5aWo4iVcuP0y9vDCiw54+WTU1iI/O1YkX2tAtrLp4UmWJJGbIgZXnqQj7IY
	BZDEfTtsTMbZw9wsL0Dh4D9gCnWhOayNQzoBW/S2iqiqyXuJDnOfg66KaTdKPpmXnEO4=
X-Gm-Gg: AZFdTZeVxYSiTvS7qnhXgJA8JNYxQ/2tGNqEf/4if1MwzfHyi4Ffna6pyVs8xsyDsV5
	WVPjFlKVX8Ej4XCrzpvO2sWuvS971hYkbsKE3WmGzrzc8aNyJQUF2JCiT0O6siD4YWRMz9v3RTU
	IvZv+rV/Spfm4klspIjmhpnvmKS/viskr0xgZplJVzeJxlroah/QNL8zWeD4Z6DeXI2XTfNDX93
	vcYi03LpS7a4QjqueE0qKqk6kWawnbVhm5PuP3OZg7WaH0G8Xo6EnnhMnB9vpCLULZ0kmrP54qV
	hWIt2J+3Y/1qQ48T15MrZ4sFDbNYfNJgi/BT7MKNqV41iDcqDGZuq453KZMpHf5Y7aQEZcJAl3g
	Ijb1BuFFAoAg4HZkk7Ir+vHyQTri+IB7Ea8RSpvtEnaijCG+16/PUryEY9cJWhrkPNRea4vuySx
	hMUK07jnMg1eIfKTbxPVab24PjALgNaaS6/ZDZOc9ZfrMNuSvMLR8toV4=
X-Received: by 2002:a05:600c:46d0:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bda1a5ec8fmr5122905e9.29.1797501034602;
        Thu, 17 Dec 2026 01:50:34 -0800 (PST)
X-Received: by 2002:a05:600c:46d0:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bda1a5ec8fmr5122485e9.29.1797501034130;
        Thu, 17 Dec 2026 01:50:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm236876675e9.15.2026.12.17.01.50.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:50:33 -0800 (PST)
Message-ID: <d3c4d1ef-e142-4e49-94c4-58f9faf7f63e@redhat.com>
Date: Thu, 17 Dec 2026 10:50:31 +0100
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
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before
 probe has finished
To: Andrey Derkach <gabin278@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Kalle Valo <kvalo@kernel.org>, Marcel Holtmann <marcel@holtmann.org>,
 Murali Krishna <muralikrishna2444b@gmail.com>, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261210112606.345505-1-gabin278@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261210112606.345505-1-gabin278@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 12:26, Andrey Derkach wrote:
> The rpmsg core opens the channel before it calls qcom_smd_qrtr_probe(),
> and probe sets the driver data only after qrtr_endpoint_register(). A
> packet that arrives in between finds no driver data, and the callback
> returns -EAGAIN. SMD delivers such a packet again later, but GLINK
> ignores the return value, so the packet is lost. GLINK can also drop
> such a packet even earlier; that is fixed in a separate GLINK patch.
> 
> The first packet the modem sends is its QRTR HELLO. If it is lost, our
> name service never tells the modem about TFTP or the service locator.
> The modem then never loads its WLAN firmware and crashes 40 seconds
> later ("fatal error without message"). On two sdm636 phones (Lenovo S5
> Pro, Xiaomi Redmi Note 5 Pro), where udev loads qrtr-smd when the modem
> opens the channel, the HELLO is lost on some boots, here or in GLINK.
> With a 50 ms delay added to probe it is lost here on every boot. When
> qrtr-smd is built in or already loaded, probe runs in the GLINK worker,
> which answers the modem's request for a receive buffer only after probe,
> so nothing can arrive early.
> 
> Keep the packets that arrive during probe in a device resource and pass
> them on once the endpoint is registered. The driver data is set only
> when no held packet is left, so a packet that arrives in the meantime
> is held behind the others, and all of them go out before any packet
> that arrives later. If probe fails or the driver is unbound, the driver
> core frees whatever is still held.
> 
> On SMD such a packet is now held too, instead of being left in the FIFO
> for SMD to deliver again. At most 32 packets are held: usually only the
> remote's HELLO and a few NEW_SERVER messages arrive during probe, and
> with the 50 ms delay no more than 3 were held. Once 32 are held, the
> callback returns -EAGAIN as before, so SMD leaves the packet in its FIFO
> and reads it again after probe, and GLINK drops it. A packet with a
> length of zero or less is not held; it is dropped as an invalid packet.
> 
> Probe passes the held packets on under the lock, with interrupts
> disabled, as the SMD and GLINK interrupt handlers do, and sets the
> driver data in the same section once none is left. If a packet can't be
> passed on for lack of memory, probe drops the lock, sleeps for a moment
> and tries again, as SMD would have done. It sleeps at most 9 times in
> all; after that, a packet that still fails is dropped with a warning.
> While the lock is held nothing new can be held, so probe is done after
> at most 10 rounds of at most 32 packets. A packet that qrtr refuses is
> not tried again, but it is counted as dropped too.
> 
> Fixes: 5052de8deff5 ("soc: qcom: smd: Transition client drivers from smd to rpmsg")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>

FYI, it looks like that the issue addressed here is present since day-1 and this
patch is way too invasive for 'net' this late in the cycle, applying to net-next.

/P
