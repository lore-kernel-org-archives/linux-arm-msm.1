Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627794;
	b=HYByEfRlFkeY2QKIpzMX74EiQg9ACEN8xlr16wtbldou+KeQQjFNiJtMNdQA2xQDcMyJ
	 ZaVTkDIT52dW3+i9xbuGlF/lcFKQ2eJmcFo9XReD7j9EC1b10TRkDg3IK4cXKVa25WIgw
	 z3OQ3WznZqg4UHWmikaK/wfXFc1F952VUeKAKQzsPovpEv1qGn+a5uXVxirfdncmpe3eQ
	 dIBh0kfUQNiTmnGD/nfM2fb5BPzoN5Iy/K5oxvutTVBtkCofSaT9mLxIkkqYuDxFjPVh/
	 14JpWFg3KG2LqRIuAH/w8/4NKkh9k6fWLZjFyrWs2HX50zfm5tGg4s3W5ruugjNonJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W9LR/1ZC8s+jnYhTOEKh1KbuGbfAxqapZbQHC9M/jgo=;
	b=nLjhlvVw5dwYFyZAOW9qm1FtBa4V42Pb9gJMXBamDGdOpYc+T9iSzUOmKEcRjypubz2a
	 9DZZ93uq04IQNF7DvLr3yzwIhDT3bCQGntseTMS3UiXvCnwLgMNGVABrLxwYLpj0dSTCM
	 LLZ8PMzx5joQ6YGtGRw05hDaZX8f6DF0ybfrk5f9u29aaQcwzJamFdNHXQp2HRcjPFqh0
	 8qJa+i7bQyWhfxQkPe7R8lGv08DAhvgbyqpSveP3E9sPA8ILoE1TUZQoZ3thw7+dgTuJG
	 DvwugdpHL4Ix2bmSwdlUQrFPlMt0hU9c166wV67YT6sMgbCNH0J6ezx+VLYvZMDCHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8rg+OUj;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA7D606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8rg+OUj
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56b64846dbso1268998866b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627792; x=1799232592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9LR/1ZC8s+jnYhTOEKh1KbuGbfAxqapZbQHC9M/jgo=;
        b=f8rg+OUj/3Y3olYTBHtcmgMY73Bs8cHzugAfsIBJyPEMuO1G4ZtXva/fAYPoDNAok5
         6ie7kE4yVZHlzRDyTfVHgTJXwxsN5vaVYgW+0wQdcDQ3mVvG/MzU2A2PF1v/aiitYqja
         TxzZ6oYIr4vP9Ej384D8ee/mqxBEREgGqv3gUz325T7Pvk/MvLzGfy5LuZKhzQrgnDNi
         vcWn7kgrMJNQpH5Lw0i5OCYTbGovHO6w4hdkVJb0xDNwLoYiOgcbgs67WVyRL31brDhT
         v516+McEGnISrim9cS1oJutpmdap4h9Heip0BJwdcX7zuiDWMzM7Jbul5ymBKiVYss6H
         vtzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627792; x=1799232592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W9LR/1ZC8s+jnYhTOEKh1KbuGbfAxqapZbQHC9M/jgo=;
        b=yp4flQhqbfHtjE2iGw/4HgjIleLrExHfNQ0oSSSSf4jmA0GmsdvNFtf40V/EjK1Vzv
         2zfqn1qAXO6xLAdhnZbOIUf0dERpU2c0/m/bUmJ4higjg8tN9UmYkCWSd+p9sV/+hA5K
         lp/+F/chi+q3Y1dY8C48rsciv3iFoGUMJEx2UPGIu6gben4Sg7Vzva/SLWZXGeDbIS6N
         OfWCPFD1ElJWS7mUIVdWq/MPi3DJPVeH2f3oREm1xLe6nfHiz6CPESKKKhWgvieBNsl/
         aYSj2IR8UOXcIxIlpp8EJiri2GNeUFHgTSyaGrP00Jl9WfC8tvgIZu1Ed3qmZOCHoQUX
         dI0A==
X-Forwarded-Encrypted: i=1; AL+hErGiHM1J6wPMBGoFnKLOtD7f7LW89jLv8wfSeVXfgVc0W5wRdGdGx0zYAm4r+8UVbjjAh5O7d7esbq12sEYv@vger.kernel.org
X-Gm-Message-State: AB4q+uH4HASRZKu8m7EEd+xmnn/XlERXPbZIQ8EliRkG6Qs3URHqoJ+T
	jOzZ/AfvkLalJY1SAMQieAU3k7ktAUD3lWFlnQF6uUuzcWxB89fk/Avt
X-Gm-Gg: AZFdTZdeDpzjB4UXPCDEItce7a+Za8JKuHiObhxcveR+CYq4T9+yaJrJDqHEY5xsARk
	vD2ZZoOS7Kz2j3vvDwdnGUfY8gs7UMJ3iPQ2L/WkaGxfuz6tuCTbIWyj1aL9xTcE3LwpWC/NC9e
	bvyY4u6JemMwWVJkdYMbso00mE+sCrTxTTdywto2eh0H+5nzmQCqGao7lVW/pjy6OUQF8Mf8v/F
	B+bvt5t7Wa/w9/+WO/yVlU5KUWyQcfJIR8k4WTsQrC6IYHzFDHg6wvvZyiA5GTWdf6YgahY+moz
	Yw+cG5O/HG6CwFnXdeIU9PqbsC6Dn4pU4KBIV36Mwfv9X9ayNaeQhS8eriFHrcAr/bEbkV2cw1v
	2+WpgHdtoGfAvRsje7bAmitIBM+F4BtVEUalr/Tge//yjptVP4/l/n7jIRqy9ce9h3Nfa0xQMZg
	GAelXyw6JpCWHcdEqBxHkpBuhyHHCzq0K94jYOTQtldgmVE9N9ivQ2WIwbkaMmuJQ93PYJYpVvt
	w4pJJEDk/iOhDA1qVwnXO7qJRa93+Ye9+v0jJG/NWqC48O9bKIbLCL/cUt8C83YKxmxKL4GOYe3
	4Yi8fyE/bzgdDW4ChFVmqyoO5b813m60HI1uNFrFq/Gwc/xb2CNZb/sRP5igWMCuKbXc5KXb8Bq
	Ngx32Ng==
X-Received: by 2002:a17:906:e111:10b0:c5a:9058:bf0a with SMTP id a640c23a62f3a-c5a9058bf88mr54467166b.23.1798627791891;
        Wed, 30 Dec 2026 02:49:51 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a62b8a92bsm260916466b.85.2026.12.30.02.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:49:51 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 3/5] usb: typec: qcom-pmic-typec: start the PD PHY before the port
Date: Wed, 30 Dec 2026 15:49:47 +0500
Message-ID: <20261230120000.61001-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <c8ea5159-e68f-48fa-90bb-25238070ef17@linaro.org>
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com> <20261228084245.50421-4-vladislav.poplavskiy2004@gmail.com> <c8ea5159-e68f-48fa-90bb-25238070ef17@linaro.org>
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

On 29/12/2026 12:38, Bryan O'Donoghue wrote:
> The second sentence still doesn't make sense. The Type-C IRQs can fire
> and signal tcpm_vbus_change() or tcpm_cc_change() ?

Yes. The port IRQ handler calls tcpm_cc_change() or tcpm_vbus_change().
If probe stalls after enabling those IRQs, the TCPM worker can finish
attachment and call set_pd_rx(true) before pdphy_start() resets the PHY.
I found this by inspection and haven't reproduced it on the tablet.

I'll put that path in the log in v6.
