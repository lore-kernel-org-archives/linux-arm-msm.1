Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901962;
	b=EbU0rRfXCWU0A49TQbOkocousUqraYOxDDo2YupXmp3/5w14QiP8RfiU8J0n4skdUhTO
	 9XE9Y/ljCEp7yj2jDPv93KpOc726BWLJUxV78PQIvEjz6W965DMPPnFNbmDtfzZ+Am5mM
	 Wun7/USqx7OlKCp28en4Ch5KTZFhHvZxmiJYyUTiU3Uy01KbHNyaEd9wJy93G5sLFsjAC
	 hp8HnnCiIvYUNmdjUAKvKqY/ZU3IaAcMca+tngubJHQwzBYZOATV7izVTDOttwtEe9B77
	 jLS83oOUXBSkFxNKr7iNgn4etnsmCXpxSICj1b/IGOjM9VjtiYgtV78gIL9932Yv2TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S5EG9vT2tovQImCroeC3D9ra8mh8RWALHvwarw49xMA=;
	b=ULsnRkwTH23siVCBF2ImFKgCD208rgxqFW9Ws5LgUa4dhCd8lHgPG4u0OBdx7RQgZy6v
	 r4KK46Y1gpuSueiA4LmWg3vamya+9e4cC1xbDtMs23qaRAq2G9HuuTSqOy6do1SM1wRem
	 Y6Nn27uhxy8b2QPsBclWTZjhnasqqM9GHvbwOr4VQ4vpxFse6y0c/WfM67aE1TUjbgnr1
	 tnWEC+ZSUZvSPXmniznLI3HNq2AGaSvIviUMz0Q6whP+MHHAMR12koMvQg4/ewqq+vzJE
	 6Hs3STe2q7SmPcH3f1rICFG4wm7COylSQLJ7E/dYmCvj1/XDELV7UQH5BG3IH7ReZRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaQ1tmt0;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9223E606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9223E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaQ1tmt0
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso414843e87.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901961; x=1797506761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S5EG9vT2tovQImCroeC3D9ra8mh8RWALHvwarw49xMA=;
        b=QaQ1tmt0DYy71PFKvWPHT6pMK2KP52PF6FXIFRBdCITbdpqo8nnntN9L8texbffdXi
         RQUqAHhxu4PKNkQSRMTRadO2IUkVqtF2ox2KRlvoACdqCewsfME4M+PH0E7NkCM9l56r
         yiE+AA9b2mdq9hCPIBvEx5+DwfNiVfsQ9CyTADzGlkKIyjPAsECeRBL5G5DglclADdI3
         Hilhig38zdzJDg/SX+lS7DK/IdqQb0nFrH+FCcqQVHjCN+ZwbW+W5EWXbDaXV2yM6ODA
         mmuQhQEQOEfCDfnf/tnKTLJpvuhmn9GxoPS3BL0RdbzKnj3eZHIxJhnX1Nry0lHG0oEx
         tdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901961; x=1797506761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S5EG9vT2tovQImCroeC3D9ra8mh8RWALHvwarw49xMA=;
        b=BbCQXqC+LhunBkUq4RkXCdO1AabcFcdFL+qkldi3agGXhZJ61qfi2Xe0soaEhD9Y6i
         UyKff4e1+ejYrHNcwP104cZ4hbeL7TTsO5tlVJIcpzHszZXeWMYrf9k/ZhjSCv985dpp
         LMmG53zYJBx/JIKVGju0pU70rIoZU7orAMCkA55QBq6P/4k2xA2og6vm3P2/IIuAkJn6
         sN14vLzz/fdRNJWCndHBPGiPO17dDCnzBcYaIA6AlOUFKZe2TPqaHTIB+fnySuuuFeop
         CZr5Kg4RTp3YB4oF/R4FalIg7xebCk9yK0JwiQM407X5yTdhqNBkCj/c0SRc73zmsTLj
         ksYQ==
X-Forwarded-Encrypted: i=1; AL+hErHGyjObI28xxDMHM2I18wWuoGxAy7m4gxKkwZzLkqwbYxgbTu/SXYvV9l8F0BYzZEnh9+VgLtBq8OwucGbd@vger.kernel.org
X-Gm-Message-State: AB4q+uFFbtqdxV5yUdJXoFZE3Tny74nVExG+1qKpAy/bgwX/TpK66f1k
	nwyqIPGQvljdnVqzq17OYp6nDb+wOKLQ2T2o0G1V+/v+KUT5baxFKt1+
X-Gm-Gg: AZFdTZceSyJW+bOcF1cyPPJ6uv8rSDt/Fs5x7vOvx061frv3mEPxpiMGa+urewwzAj0
	QjK3WhlxIr4x4nZNgnZwWOWwleZuH3p+IitbVuN3LIUY9b6ky3vE2g6s3XhUTfYyjBuMJBu7uwO
	fhyF90p43zs47CWhwLkxhTBHwP53wucSvEWY7NOcy7goz9wDrWb/ElHUL0nMd8DPIq3ky7KZiBT
	a2DgDTnpjyFiP/CGMPA8Ct/PifCsYRqJn8xtWPf56K+kANMMJZ3y7uS24f4aTMYJGZgIWGjZ5xE
	nQ0P6iIqhQNcE8Y22J4lPYd77Ey7N215k6DjwTZAWun5nyadTmylldWrdW1SOsm1WzFesmxbT8B
	r3RyXYZdj0P9NQg75VLd/czF68TZ742n1eQ4mYJgCqveDs5fR4YcD9HgcigViPTLMfPhjlabAeF
	Pf9qrdvy2gXChHVsE0qjD2Yvcxxw/wtLF6cmnPJ7nndZrC2rWHMvKLVyVX6C+SQ796brO8AKjxY
	R4wtJ1C6PnZCLhyaDmdx2MROrvJF7AfCwclxxgJVYbtGypipNUkIuIWeeXteM776GmN9P8dY4Hj
	4EFZ76IEK+/JO2wb5Pxw7Ou6sUM6EREwimo7NqjsvZuF9kcg+k3TwuYgwV6sjuPdhpjjA0PM2RK
	at3GyGr7Zg6cXgQCA5A1TC8aSuFBzL/iVBEN5C58beLvASC9iqmuLXCja+xJ6ajv8KGKcsjTwiC
	WHGzDhFSw7KLtQOrsSHnRWsruWIWHiuWSBy3L/1mvi/OZ0D/zzRdTA
X-Received: by 2002:a05:6512:3d0b:b0:5c3:976b:7c17 with SMTP id 2adb3069b0e04-5c3b4ba91ccmr1474820e87.61.1796901960402;
        Thu, 10 Dec 2026 03:26:00 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045850e05sm11167651fa.14.2026.12.10.03.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:00 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v3] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Thu, 10 Dec 2026 13:25:07 +0200
Message-ID: <20261210112507.344709-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179686222103.3148.17843392689302248869@kernel.org>
References: <20261206002248.1636316-1-gabin278@gmail.com> <179686222103.3148.17843392689302248869@kernel.org>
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

On Thu, 10 Dec 2026 00:23:41 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Medium] Could this call trigger a lockdep "inconsistent lock state"
> report?

Agreed. In v4, probe passes the held packets on under
qrtr_smd_held_lock with interrupts disabled, as the SMD and GLINK
interrupt handlers do, so qrtr_tx_resume() takes the flow lock with
interrupts off again. With lockdep on a Redmi Note 5 Pro and a test
build that keeps the drain open for 1.2 s, so that the modem's
RESUME_TX arrives both through the drain and through the GLINK
interrupt, v3 gives this report on &flow->resume_tx and v4 doesn't.

> [Medium] Is there anything that bounds how long this while loop runs?

Agreed. In v4 the callback can't hold a new packet while probe holds
the lock, and probe drops the lock only to sleep after -ENOMEM. The
sleeps are counted for the whole drain, not per packet: at most 9 of
msleep(10), about 0.15 s at HZ=250. So the drain takes at most 10
rounds of at most 32 packets. After the last sleep, a packet that
still fails is dropped with a warning.

> [High] This isn't a bug introduced by this patch, but the new
> hold/publish scheme serializes drvdata against this callback only on
> the probe side.

Yes, this is older than this patch. Murali Krishna reproduced it and
will send the fix after this patch:
https://lore.kernel.org/r/20261207061625.364368-1-muralikrishna2444b@gmail.com/

pw-bot: cr
