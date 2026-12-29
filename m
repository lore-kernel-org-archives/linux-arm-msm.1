Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585239;
	b=Tw3kO6HMPPEvsdLa6Uv5Y0aBYPaNKCgJcYTBFiP75QzCKqhZEnJGPUHPIjb9M6d5cjXF
	 CzTEaSChGb+ckjGtKp6l+sm/yDO7IYJLQiXlpCgHtwsMj0pZRN/VHzYiPe+Gb8w4CJ3I/
	 D24n1zfpdW4wvR4NEq6M2Hp27c7uWzHqf56f5/aTI2kIUrmdgm6J24YV7bB2HB//tbkV3
	 8JGimkfpe/xteoamJUPi3/jHq6ayxaEHstndxUy5whTAtb6kQOxxEhImqpHKB2z0weXUR
	 vx1n3Cev/4Ir7VNWH6peGOn8j9bpUinBt3NjXJv+2dsC4KmxAA54ipqSeiyoZkRG9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l7i9XmYsPpkDEss1r/P8bC/IeiJvmlDcD0+nLqFG4r8=;
	b=Rdnwm+FXXEUueZ4Uuj3iL6PPbc0J8GxRZ5nfp7OTJ9eE1nEkUv02ZOH4jV6Xc4rChOQ1
	 mitQlsK7FkXUD0XO6+SQmpGzr3wp6CchPYgRVJebRGbBlMGpNahUSAGk8Donwd76dfEXn
	 FxtdkBZyL5HciE1aOrIOUOzuPuzXux6iAGsubXGuca0TKXCdhJwTz+F4n7uFXVJ6baDRB
	 m54ewj/MVTPdH3O6sodt8Bblizt4WTm7MOqUJ3hmMDe8tSONROUI1ZFmYEuvOxiKmaXb9
	 /EUr7EzAQe2Nh+kP0MSlXkg4tF5/TKktMxzS1FTDXbR1AAuZQI2GwSFDtoU8ymJEJ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2tSvfN2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86F6606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 23:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86F6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2tSvfN2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4153567f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798585237; x=1799190037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7i9XmYsPpkDEss1r/P8bC/IeiJvmlDcD0+nLqFG4r8=;
        b=z2tSvfN2BsubUquTILBJtncC8YTxFmA+JsD0Hx3t1QhprHBtO8GlbmbgLdOWwDnnJO
         GcS5HJSOnRsRb1sxPY38qE5cQjhNSF46FusI1GXvQFxr4lTa0wzTBmuMKwt2+kHv8KtM
         roQBO7t0XHAb7wtI/vssUH2OSFRRyKFmOzjGAU/jw2eet4wrVrp62vqa6o4AtVCpE/4N
         BcXbp+9mZPnNGW2ETP6/GmufWokRe/ESRB8myScTkkTMGYo9r2CXHpueNu0QCrLdooip
         I8Ezp1T1xk/qgebBHe279aqtAjkvuoaYJnLayJLMNlPnXOMqIvxtTvKD4XlXlRYScbq2
         xtrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585237; x=1799190037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l7i9XmYsPpkDEss1r/P8bC/IeiJvmlDcD0+nLqFG4r8=;
        b=EMDTIW8THwwkNfRaEGmYpYvM0sI35rSCC3mkVpSomJvtUS6RqnPmCNjBjQuIGdngPH
         xn6hFtsPFkIrhOl4xAwMMRJafmvK/Aq8KO8bfl7AzOg8YvkHzCGNqLHbS61p2OA/V8A/
         z+hK9anyDZP8nYsQxsrmEKSeoQk6EJcl4MdGABosvwTcKttaDtP+IQ7H/wkxkfYU71j/
         cB6crS6bkCtNcSebsSHn7Z1A34ZG35znxH1jV3OFB3e8SoDjFgkgpXpKwfwK42TteBq0
         Eo4JXF/F1h+NHOWfuGE/cPGpmz5v6FhG7Ue6nfszewrlzbzWyZ87aF6saKUASMx12b81
         UyIA==
X-Forwarded-Encrypted: i=1; AL+hErE/JamRPbIU63bMeNLnfd6Iqx32VqAmlQQKEZEQuUhbzZhIv8BW5WUFKftZihXEc/gIxop18I+tJMO68zge@vger.kernel.org
X-Gm-Message-State: AB4q+uHOugwh4OlT7A39dpSra2xtJhm/R8FzZRjgK/McCjlYY6xRv7WC
	8XkRwqCWDfyCzp+fEeCm1+ypL8Gi2paNlKV64dM+uayYauebi/jbTikg
X-Gm-Gg: AZFdTZf0t9FmxqIth4mb2bsVNrmUBc1A5BPNDrvUtqz4qHjWb8WeeRe6mdeFTr2Z4hM
	S/okzUlrjCgsKK6mvqnntusu68HrcG66xpqENci72znxHRt52kMF0X3pb6FoZprwLbhevhgFQS4
	NnBWucaElDfhk4Zb8mmm6rgVx1F69ZLny0ryUxXGVlMoZclmb/PAmgwxsMecE2UozQU0WQVIVyD
	+RnViksZEdPR1QfoVPdy4y0DlrlwJUb+nnviGYaMNpxXa/SifLxtHiYFdyA6mUDRTzcpZvhVTl1
	i5om4Ss1tNBdVF6n0FZnsgs2ugDepqZR3/kVWBDer/7kDPFipKZHTuzTeaCB0IwtxVPatemylPy
	kRLCMGB4F67Lfl5NzMsUieGgrgflM1FCWvo65yMWJgYxzqE4p9AUjXuLnyPqOob74g88Inhgmms
	lrRVMNDyKv7EWSvoX8qPrIOzdG4aZCdgvg2ZcOJA8m3O3otjHY11gSSsmKfysKLpQJYZP1K2mQ+
	L1/oKd+8GxSuw6DwsNq9om3tB4sTQDa8w92CXXm0wErP9S9yTec3HqdKvOJgIHZey9UwTQ5DLzK
	RetG64ym7kXfiWA7wqWPStrRUL3wk3GJltgZXiWIbP9FFZZv8QjWzvBbUd2bvd43fFedqfdj/JA
	QUmXKWJaTX5ldVuE7TSv1CQchjQZTNK/G8I96sjeS8IlAHC2oMFyUu4WtTcCt
X-Received: by 2002:a05:6000:18a9:b0:4eb:8af3:f44b with SMTP id ffacd0b85a97d-4effe8b9774mr41391679f8f.6.1798585236769;
        Tue, 29 Dec 2026 15:00:36 -0800 (PST)
Received: from JakeStone ([72.251.215.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm68667218f8f.44.2026.12.29.15.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:00:36 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Philipp Weber <kernel@phwe.de>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] soc: qcom: qmi: Don't read beyond the end of a message
Date: Wed, 30 Dec 2026 01:00:06 +0200
Message-ID: <20261229230006.521523-1-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229114547.322819-1-kernel@phwe.de>
References: <20261229114547.322819-1-kernel@phwe.de>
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

Hi Philipp,

On Tue, 29 Dec 2026 12:45:15 +0100, Philipp Weber wrote:
> There was already a patch for the decoder on the list [2]. It only changes
> the decoder, not the buffers.

That patch is mine (I sent it under my user name), and you are right, it
misses the buffers. I can confirm the problem with the message tables from
mainline and the buffer sizes that qmi_handle_init() gives them: with my
patch or your patch 2 alone, pd-mapper rejects a crash report that doesn't
fit, and IPA rejects a request with four or five of its optional fields.
Today the decoder reads past the buffer in both cases, and the drivers
still answer. With your patch 1 and Christopher's patch, both are decoded
completely.

Bjorn, Konrad, so please don't apply my patch from 21 December on its own.

The order also matters for stable: if Christopher's patch doesn't get the
Cc: stable that you suggested, the decoder patch should name it as a
prerequisite.

> The buffers of the other QMI users in the kernel are large enough.

I get the same result for all drivers. The only other buffer that is too
small is in samples/qmi, where the longest data response is 7 bytes longer
than the buffer.

Two differences between patch 2 and mine matter, I think:

- Patch 2 always rejects a TLV with a length beyond the end of the message.
  The decoder skips optional TLVs that it doesn't know, so newer firmware
  can add some. If that makes a message longer than the receive buffer, it
  is cut, and patch 2 rejects all of it when the cut is in such a TLV. So
  far, everything before that TLV is still decoded. My patch keeps this,
  unless the cut is within the 3 bytes of the TLV header. I don't know of
  any firmware that sends such a long message today.

- The new log lines of patch 2 are not rate limited, as the bot has noted.
  Mine are, but the older ones in the decoder and "failed to decode
  incoming message" in qmi_interface.c are not. That can be a separate
  patch.

I suggest one decoder patch instead of two: your patch 1 first, then the
decoder, once Christopher's patch is merged. I have a v2 with the same code
and my real name, as the patch bot asked. Its description still has to name
the two buffer patches. If you agree that such cut messages should still be
decoded, I would send v2 and you could include it in place of patch 2. If
you or the maintainers prefer patch 2, that is fine with me, and I can
review the next version and run the same checks on it. I won't send v2
before this is decided.

The checks were done in userspace, not on hardware. An AI assistant
(Anthropic's Claude) ran them and drafted this mail.

Thanks,
Amit Bashan
