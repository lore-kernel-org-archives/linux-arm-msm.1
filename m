Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518790;
	b=c7iZK3+q/DGc20Z8t0gaOrRiFv7gZMBngadVZRtIHmf5XTwDEWqlQ6OV2FagkaE1Z1/l
	 QQwdPiMWj7H+I5uJh2e7OR+ouR430aqGsAi/SMlozSEWbhNK3cIqy+T5OB62l3eK9IutG
	 YQZLanN3Rw1LiTn8xBKMYCAGFudkbPakGTa/wR0Q7QwMg96LGe+7bkW0WT++YPhweD/CD
	 dTZBnSDfTfELNU+zCoa4JmVKkn5EBqdhtHu/WbbP/uOMw7m+YEytr+0BpwR7d9nZpcwq4
	 CLBzL9OUmG29Q0fuMJfEgPbnY/9pJWnJr/OTz7orNwF/226YX+P1fiRTMVFKg0GNp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zq7MPTnd6aXGG80JEKcB7yhfQkSzKNi5iVqG/gDNLi4=;
	b=1/uvNqifyek4u2EqcxZ3bBK6xwg7LD7i59ZeGdjU6qnWYZ05ZntjhFv/toaOBgvD6/m7
	 Or+j3zNVb3f9s8Bc/RtaRCP5i1qrbpfAchpk2XMbtm+948MgxMWcPKMM5HpZqlI+EKN2H
	 4TMK5EFejCA7dLeFdWQKfHd7Cqdu+7Hp9wmjLIWcUhb6/1b0fXgcWDekrXKA2uYcxWnK0
	 bY8vcqLg5uhHh1es0uGBXRcwSqESHWk+9wvgqyLwADtFBI3ifaCvTl3AXqqZqDfrpS7OM
	 eVeSRVfzbeuVS3v5reYL3DzoO3KsWgG1dhYFWUPA1ZBFQfAZ2rJ7wiY2Jt3DLmw4QFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9jLn6NO;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7490C606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7490C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9jLn6NO
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso952101fa.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518789; x=1798123589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zq7MPTnd6aXGG80JEKcB7yhfQkSzKNi5iVqG/gDNLi4=;
        b=Y9jLn6NOX0KO97qIDqReQDetSNlDfgG4ijVFxPJQrLirPZpgUxeRS5fD0HMAwF84YI
         p50tTkBF6IrvfWDQnzivaTHHoOuR+1eUzyouvqkdux3ExeX87F3hadgkDzQJklAP0IMQ
         nV/yAgC0p8NXwQaBLX6Dw/ZerQ1GcwJwDZ2GteQJAKY9sOpm95twxeNh9g1KCqO50g/E
         6d3RmJ1ULuIotiXgtpaXjyHEhSFvW08bMHFzxxstr5UOxjF8++6xaDr++WpFm0zFYI+9
         laaGtEpnYU7ZuxUgUOoX53rTU3gPKJh/BEDrfsGkXjqZIfqOfDvxAWLizhsbw6QMu8Q/
         SvdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518789; x=1798123589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zq7MPTnd6aXGG80JEKcB7yhfQkSzKNi5iVqG/gDNLi4=;
        b=aPapGD+HSUt68IB2A5Y27bSZ27rgpWMZ+m4HWcQsEG6ipPXDVVDuQkeW1uc7wZsCei
         AQCt7KHAZbNmYP9xbpSdZj13Og1ZCvUz3p9PRhB2BnlVlO72LQIYmxJysXn+2vaLfdix
         oy3VKyaMoS9BDKYU6qQb+CC3oqw4oi2duZm4kQmtg3SJDZ0ee8O5Ix8QCKIKfJyRixy0
         Vt4o+KJ0FpWjzqiWw3fgv4Xph8MMgOXQoWC18k3rTAKNKnvI0R0gPpHaDNtXbeuJz0KA
         hkBThhTUegIuRflgfXQvK9Uh7BC+IKr6yO0jZr5U9xG6WyBZmLoYd9Udlw6F5tgKanxM
         tAjQ==
X-Forwarded-Encrypted: i=1; AL+hErFgdTn6Qq4aXxtm+9ldSsOg83FzQ2y19WpD0z71IAKiijNIMSET8VymAVPnARVFH8V8wTbGZVMDy7aTDFnu@vger.kernel.org
X-Gm-Message-State: AB4q+uEbH0vbUDwPg7rIMukFvwTA2C9rOHd0DxkXczo1r+/nSwYySh6i
	xFvP59wQHFIFrf/tjpWTEa4Uiorz8nxhnOTPswZ+oft0mGxItbnK/4pc
X-Gm-Gg: AZFdTZdH+hyQ2+NZ4SbKeF3k+ynnMzJWjLLPzChc8twRc/cU0ZE7e5wu3qFI/kgI90E
	5hbG+Jzcb1gVKcS3jIBT1iIzeznXkIwcefcXtaFUzQNTefguGuppe9DsKRUHc+l5dmW9nWXZ8rf
	HXEIYgG2AqGK78qHXY635vPrc5U8EQ+34m0bEBHORdUZWkgmv/iQ83Ydq0+UTD9uBoYlB2fXILo
	1ZiAMx2VzEBPSZrA+gLJiLXtrpZCslAUJJOcxzDOT1NfbppJeQBTqmjAbxmIGcluvjZh4yULWTM
	5jTc3LUQXqiI+r1DlkZ8/MYQLIjRDlgV3aN5lth7oC5HCSGae422qKXZ0Krrv4UThxCMCsjUC8v
	PSk4wtnyb1j1qF0Qht3HkFcFWl74CygxBvETwvbkJ0R62/56pb/v0LCcn74x5RADTRWw8nlQ9Ld
	k5fke86DWwnh6uLS05ahViFujdiIKlz7FysbiBhzXPk9sxmRe18gjn9Y11KBeIu2Sa7eSIx8P0s
	UvHtVGtE7VePEEPUKGvcF7kT4A4ZcxrbmuRLUE5Y2ZGZ+rd3AnLb90ebJ+R1yErpzMI5xBNreuq
	lpaX0uohCzPe+W4Zl5gTazizpl+h0a2UVNF688d2jNP2MVWuduAbO17pRCq4cs591OaB8ttolRm
	yXbHz3PtDGBaKb6QDnk9mF7F563syW2BxC4vatE2nkTTK3j3juthXu5csN90O37jKOUrSEsoRx/
	L6DGf5YODH2NMZcjFsd7OKE/PBIhtZGe56oduRe3dwMHSeqxBtILkQND31jgA4taA/fxYidkkhD
	w==
X-Received: by 2002:a05:6512:6d0:b0:5c3:a1c5:cec3 with SMTP id 2adb3069b0e04-5c55af0a729mr650401e87.10.1797518788280;
        Thu, 17 Dec 2026 06:46:28 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c557fc4314sm452408e87.65.2026.12.17.06.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:46:28 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Thu, 17 Dec 2026 16:46:17 +0200
Message-ID: <20261217144617.1404992-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayO75NMQaQHwvegB@linaro.org>
References: <20261203170512.3597156-1-gabin278@gmail.com> <ayO75NMQaQHwvegB@linaro.org>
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

Hi Stephan,

thanks for looking at it.

The first point of the review at sashiko.dev is already covered by
e4a3ce840f78 ("rpmsg: char: Drop messages that arrive while the device
is closed"): rpmsg_char drops anything that arrives before the open has
finished, so nothing is queued.

The second point is right. When opening fails, v1 clears only the
callback. If a driver without .callback opened the endpoint after its
probe, removing that driver then sends a second CLOSE. I saw this with
rpmsg_ctrl on a modem channel, with the open made to fail in a test
build. v2 clears the whole endpoint, and no second CLOSE is sent:

https://lore.kernel.org/r/20261217144223.1402454-1-gabin278@gmail.com/

On the missing services: with your qrtr-smd fix and without this patch,
1 of 5 boots with an RT task slowing down probe still lost the modem's
HELLO in GLINK.
