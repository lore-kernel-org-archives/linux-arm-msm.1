Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635010;
	b=g39BDqACSZkAcaHKzOq9zyqFxorxSDOK3+CyzeHK3+Zl/GH9a4RQtALlNhoh15O42fBZ
	 5LbHCuWioYkqh4DwmLvXej2N6EDfwtAYK9dTuCjvm/F4gLhmIPNWj6lbkyihV8sPbJupO
	 H3nHbo/H5aDWbh+qKSbVWlo6ac2ixZ8Az7mty9EY3qPojc73ViR1TsNOh8pW/4jvxjcBS
	 iJDxnOyuRoZLq382xMfk1Pa9l5iLhKrqueMiVXd/C+jWFCSQBZ0oZuC7sXnC7Uhax/a/0
	 yOQgNSzrnC+fdvIPE2FmysBerWClPi1Q5AQvv8AonkSUeXMq1Cx50dXNnqZCfGvG7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
	b=lBalqpGBxRC3o1g5i8+H6Xxs8amIVT7WqpOwKALpCWkW/OURr8hrHxnau+TQl1G/Vbuy
	 TSoZ5a+5DK2a9i4V+IloFs3o12o6hBiX74zl//X4AZ+mFydIylbukkk3myIm17EdqvKfn
	 0Gf6nIZmSdq7WD5mmvdG1MDBz0Ik2O1zH3G7ptpmofTmkv+3XwbiefMS5j7dpjB0Wh+Ki
	 zSRKGgBa6jxfNOpNp+JmncPWOiGU8UAAkggcDQvCKWRo3FvSJ8tAVRJMRBcmzsWstA8Ru
	 8Xj6F1z+dlmq+S7ShgnGbj/qT7IYV0zV+uixfjbniE/wgm0UPJ3eyoInh1yIyMu6m6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4KG6YN;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796F7606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 12:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796F7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4KG6YN
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6413896f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635008; x=1799239808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=Hn4KG6YN9YlROEX2g0Ry/EI5NAhg8Mj8BbtXUwIqzKzmzVG2JWjIgDhJLgqZ4M+I/8
         lSjqn7PqMzZKGX3HiN732FZPUw0urmEnt/svmyZKMl2zbKi/XduJ0aiIjB4bkyi4P0fu
         Wm41ffgWG0JTAyK0TukiXsOB+BIewy7mn3riZG+RDcdxrZ82DYlIyqpWwMLhPzDqLH+4
         qX/QqDpp8VP2ZrEoiuUWblHiDY/iTp/A22wY88NnhX7jZgDDIzarZRqtZAjmxKGoF95J
         FJVvcNPs7fMn6yYYYLrJKevvPMGiOCgtWlc5wOjcrETdg5vN9L97kajXMyJbRJmchhwJ
         VzNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635008; x=1799239808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=R58yOiI4GJMEMg9TZhfdQnstezUPMm+S+HkkcmCqPelBs6aIfKSwr2zqpyvuI/PYVH
         7yWwcjiA65otcDxPKfqynvdhvJSIveQrUcaR15YfhFbKGQt+OwIQe5mXK3lUTCfpJHun
         UyZ3r4tQp3B69Xjhkv4mBmdrXiWEuLAaWzSLNZcnMUQ95ZBiDEG8+j7adsMpyK6bYHie
         qANv3JXIkSa3tINdTyvyU5QCyqP8bIxge8xaQlijmvOKUcXa0LAc71cCF+JfZ4IP9XvS
         sMBBG+oSRWyhSAFsLEkJo/yZze5jJxbaaoz4r8NlMzsFfJ/q4DXq3C9nFGzfvf0IjN6b
         hZ8A==
X-Forwarded-Encrypted: i=1; AL+hErFOO4IV6kLFMHr2FmgZwsV3P+05zCDiThZK+AFqwcDizI54dBSHKwTBoGPlMhr/e5bSgci9jAHIQ8Y8W1f2@vger.kernel.org
X-Gm-Message-State: AB4q+uEvHrH1p3v5fPmHRo2nJNRekJM0V98IrWGkaM/QDSeHFnb76LvR
	orAkghcGKJ/JLRhQAHiBNmHFI1URAqmTp5vSheHCb06oveqhirLDpoXN
X-Gm-Gg: AZFdTZfzkuG7pILwCGTKFr5LLny97NrE34L5YDHx3btp18wr0sqhVdru0k4Xx0WFJ9V
	gFBhRFV9jgsjA/qIX2Jf1TXv5aHQ0dTzeCzx5gajv+j+MRt4vEOSF7ZlMH77I3lLOAMYNRWRrAO
	UK7TQT8mI2PCvkCfCObQmFY/7ljFN1Jd4S8rSfL/A33EB4SdC2znNw/J/9ieoJf8WGXrelZ1h9r
	CCVnDSvSe2Z0Hd65ISg9JitE/GIY7KLFknoSx1DP3G5stZnkACrxjM9DmnMlsx+7kQnQ2UQcscJ
	RCblChGk+ntR1FEClTMKYNxD3mFo4gG4Jryn40gvjZdYE0x6Slm4ljbWzpl359g0/Pqh6zvLQCZ
	Sgo48jNbZSCNVjuVdZ7B1Osu9AGgOazLhw+TAv8av4THxBYfZqPIg5YxRtaaSleDi6vjv4HBom8
	S/3qYwXJ2dlf+BtUPJPT5e459kY2ovooZW5Od/7eLSoNXteB3NoTpzf+n3pUaAJdimvLKt4KYx6
	vu+YvuUI+fiUMd1Rba7MVQ4ztkO37kp3A2UC+0jT3KYLC+YQ0IBXPhUxvmN9ttCZe7C3EL+3v2F
	JI/7R5iMEIkbaK7kT1dBO8AAElKgxcX/6NoAOTo7fhEPjluF8ANJgPuqFs+O4RVT0FcxH+XTq9O
	rN0mOJwSoSVt0H5gH7Ig+1AI3BOmj172qDHt/BKCZ
X-Received: by 2002:a5d:64c7:0:b0:4f1:625a:b64b with SMTP id ffacd0b85a97d-4f1625aba72mr25502480f8f.33.1798635008238;
        Wed, 30 Dec 2026 04:50:08 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm46290061f8f.39.2026.12.30.04.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:07 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: sfsarfe@gmail.com
Cc: srini@kernel.org,
	broonie@kernel.org,
	linux-sound@vger.kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
Date: Wed, 30 Dec 2026 14:49:58 +0200
Message-ID: <20261230124958.676-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com> <20261229212501.383-1-tvlad744@gmail.com> <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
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

Hi,

Thanks for the logs and for publishing the tree.

I think the silence comes from the wcd9320 driver in your tree, which
does not recover from an underrun. My commit makes that visible, because
the underrun is now detected. I have only read the code and the logs, so
this needs a test on your side.

xrun_counter is 1 and trigger_time is 63.70s, while the last playback
hw_params in dmesg is at 62.8s. So there was one xrun shortly after the
start, and the stream was restarted with prepare and start only. After
that Q6ASM looks fine: the trace has a period interrupt every 10 ms and
no further xrun.

On that path I see two problems in wcd9320.c:

1. wcd9320_prepare() writes 0x03 to WCD9320_CDC_CLK_RX_B1_CTL. This
   clears bit 6, the clock of "RX7 MIX2" used by the speaker. DAPM still
   has that widget powered up, so it does not set the bit again. The
   earpiece uses RX1, which is bit 0 and stays set.

2. wcd9320_trigger() disables the SLIMbus ports on STOP
   (disable_ports_on_stop), but only hw_params enables them again.
   Mainline's wcd9335 leaves them enabled.

With the old pointer calculation the underrun was probably missed, so
the stream was never stopped. aplay probably did not have an underrun.

Could you test this on the same 7.3.11 tree, with q6asm unmodified?

- Remove the WCD9320_CDC_CLK_RX_B1_CTL write from wcd9320_prepare().
  DAPM already controls these bits.
- Before starting playback, run:

  echo 0 > /sys/module/snd_soc_wcd9320/parameters/disable_ports_on_stop

If the speaker then keeps playing through PipeWire with xrun_counter
at 1 or more, please repeat it with disable_ports_on_stop back at 1, to
see if the second problem matters too. If it does, the ports could be
disabled in hw_free instead of on STOP.

If it still goes silent, please send a snd_pcm trace and dmesg that
cover the start of playback until the sound stops. The attached trace
starts at 108s, after the xrun.

xrun_counter while the earpiece plays would be useful too.

Thanks,
Vladyslav
